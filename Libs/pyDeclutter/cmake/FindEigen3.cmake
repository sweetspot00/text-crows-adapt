# cmake/FindEigen3.cmake

# 搜索 Eigen 头文件所在的目录（注意顺序）
set(_EIGEN3_SEARCH_DIRS
    "$ENV{HOME}/.local-eigen-3.3.9/include/eigen3"  # ✅ 新装的 3.3.9
    "$ENV{HOME}/.local/include/eigen3"              # 之前装的（有冲突那套）
    "/usr/include/eigen3"
    "/usr/local/include/eigen3"
)

foreach(_dir IN LISTS _EIGEN3_SEARCH_DIRS)
    if (EXISTS "${_dir}/Eigen/Core")
        set(EIGEN3_INCLUDE_DIR "${_dir}")
        break()
    endif()
endforeach()

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(Eigen3
    REQUIRED_VARS EIGEN3_INCLUDE_DIR
)

if (EIGEN3_FOUND)
    set(EIGEN3_INCLUDE_DIRS "${EIGEN3_INCLUDE_DIR}")

    if (NOT TARGET Eigen3::Eigen)
        add_library(Eigen3::Eigen INTERFACE IMPORTED)
        set_target_properties(Eigen3::Eigen PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${EIGEN3_INCLUDE_DIR}")
    endif()
endif()

