# - Returns a version string from Git
#
# These functions force a re-configure on each git commit so that you can
# trust the values of the variables in your build system.
#
# Original Author: Ryan Pavlik <rylie@ryliepavlik.com>
# Copyright 2009-2013, Iowa State University.
# Copyright 2013-2020, Rylie Pavlik and contributors.
# SPDX-License-Identifier: BSL-1.0
# Distributed under the Boost Software License, Version 1.0.

if(__get_git_revision_description)
    return()
endif()
set(__get_git_revision_description YES)

get_filename_component(_gitdescmoddir ${CMAKE_CURRENT_LIST_FILE} PATH)

function(_git_find_closest_git_dir _start_dir _git_dir_var)
    set(cur_dir "${_start_dir}")
    set(git_dir "${_start_dir}/.git")
    while(NOT EXISTS "${git_dir}")
        set(git_previous_parent "${cur_dir}")
        get_filename_component(cur_dir "${cur_dir}" DIRECTORY)
        if(cur_dir STREQUAL git_previous_parent)
            set(${_git_dir_var} "" PARENT_SCOPE)
            return()
        endif()
        set(git_dir "${cur_dir}/.git")
    endwhile()
    set(${_git_dir_var} "${git_dir}" PARENT_SCOPE)
endfunction()

function(get_git_head_revision _refspecvar _hashvar)
    _git_find_closest_git_dir("${CMAKE_CURRENT_SOURCE_DIR}" GIT_DIR)
    if(NOT "${GIT_DIR}" STREQUAL "")
        file(RELATIVE_PATH _relative_to_source_dir "${CMAKE_SOURCE_DIR}" "${GIT_DIR}")
        if("${_relative_to_source_dir}" MATCHES "[.][.]")
            set(GIT_DIR "")
        endif()
    endif()
    if("${GIT_DIR}" STREQUAL "")
        set(${_refspecvar} "GITDIR-NOTFOUND" PARENT_SCOPE)
        set(${_hashvar} "GITDIR-NOTFOUND" PARENT_SCOPE)
        return()
    endif()

    if(NOT IS_DIRECTORY ${GIT_DIR})
        file(READ ${GIT_DIR} worktree_ref)
        string(REGEX REPLACE "gitdir: (.*)$" "\\1" git_worktree_dir "${worktree_ref}")
        string(STRIP "${git_worktree_dir}" git_worktree_dir)
        get_filename_component(GIT_DIR "${git_worktree_dir}" ABSOLUTE)
        set(HEAD_SOURCE_FILE "${GIT_DIR}/HEAD")
    else()
        set(HEAD_SOURCE_FILE "${GIT_DIR}/HEAD")
    endif()

    set(GIT_DATA "${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/git-data")
    file(MAKE_DIRECTORY "${GIT_DATA}")
    if(NOT EXISTS "${HEAD_SOURCE_FILE}")
        return()
    endif()
    set(HEAD_FILE "${GIT_DATA}/HEAD")
    configure_file("${HEAD_SOURCE_FILE}" "${HEAD_FILE}" COPYONLY)
    configure_file("${_gitdescmoddir}/GetGitRevisionDescription.cmake.in"
                   "${GIT_DATA}/grabRef.cmake" @ONLY)
    include("${GIT_DATA}/grabRef.cmake")
    set(${_refspecvar} "${HEAD_REF}" PARENT_SCOPE)
    set(${_hashvar} "${HEAD_HASH}" PARENT_SCOPE)
endfunction()

function(git_describe _var)
    find_package(Git QUIET)
    get_git_head_revision(refspec hash)
    if(NOT GIT_FOUND OR NOT hash)
        set(${_var} "GIT-NOTFOUND" PARENT_SCOPE)
        return()
    endif()
    execute_process(COMMAND "${GIT_EXECUTABLE}" describe --tags --always ${hash} ${ARGN}
                    WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}"
                    RESULT_VARIABLE res OUTPUT_VARIABLE out ERROR_QUIET
                    OUTPUT_STRIP_TRAILING_WHITESPACE)
    if(NOT res EQUAL 0)
        set(out "GIT-DESCRIBE-NOTFOUND")
    endif()
    set(${_var} "${out}" PARENT_SCOPE)
endfunction()

function(git_describe_working_tree _var)
    find_package(Git QUIET)
    if(NOT GIT_FOUND)
        set(${_var} "GIT-NOTFOUND" PARENT_SCOPE)
        return()
    endif()
    execute_process(COMMAND "${GIT_EXECUTABLE}" describe --dirty ${ARGN}
                    WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}"
                    RESULT_VARIABLE res OUTPUT_VARIABLE out ERROR_QUIET
                    OUTPUT_STRIP_TRAILING_WHITESPACE)
    if(NOT res EQUAL 0)
        set(out "GIT-DESCRIBE-NOTFOUND")
    endif()
    set(${_var} "${out}" PARENT_SCOPE)
endfunction()

function(git_get_exact_tag _var)
    git_describe(out --exact-match ${ARGN})
    set(${_var} "${out}" PARENT_SCOPE)
endfunction()

function(git_local_changes _var)
    find_package(Git QUIET)
    if(NOT GIT_FOUND)
        set(${_var} "GIT-NOTFOUND" PARENT_SCOPE)
        return()
    endif()
    execute_process(COMMAND "${GIT_EXECUTABLE}" diff-index --quiet HEAD --
                    WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}"
                    RESULT_VARIABLE res ERROR_QUIET)
    if(res EQUAL 0)
        set(${_var} "CLEAN" PARENT_SCOPE)
    else()
        set(${_var} "DIRTY" PARENT_SCOPE)
    endif()
endfunction()
