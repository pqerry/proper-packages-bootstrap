function(proper_packages_bootstrap git_repository_url git_tag)
    string(SHA256 proper_packages_cache_hash "${git_repository_url}|${git_tag}")
    set(PROPER_PACKAGES_CACHE_ROOT "$ENV{HOME}/.properpackages/cache")
    file(MAKE_DIRECTORY "${PROPER_PACKAGES_CACHE_ROOT}")
    set(PROPER_PACKAGES_CACHE_PATH "${PROPER_PACKAGES_CACHE_ROOT}/${proper_packages_cache_hash}")

    if(EXISTS "${PROPER_PACKAGES_CACHE_PATH}")
        message(STATUS "[ProperPackages] Using cache at ${PROPER_PACKAGES_CACHE_PATH}")
        list(APPEND CMAKE_MODULE_PATH "${PROPER_PACKAGES_CACHE_PATH}/cmake")
    else()
        include(FetchContent)
        FetchContent_Declare(ProperPackages
            GIT_REPOSITORY ${git_repository_url}
            GIT_TAG ${git_tag}
        )

        FetchContent_MakeAvailable(ProperPackages)

        file(COPY "${properpackages_SOURCE_DIR}/." DESTINATION "${PROPER_PACKAGES_CACHE_PATH}")
        message(STATUS "[ProperPackages] Cached ${name} at ${PROPER_PACKAGES_CACHE_PATH}")

        list(APPEND CMAKE_MODULE_PATH "${properpackages_SOURCE_DIR}/cmake")
    endif()
    include(ProperPackages)
endfunction()