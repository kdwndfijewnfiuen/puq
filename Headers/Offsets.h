
#pragma once

#include <cstddef>

// Native-side offset/configuration module interface.
// Address values are intentionally not included in this scaffold.

namespace YWPOffsets {

    struct Entry {
        const char *name;
    };

    const Entry *all(std::size_t &count);

}
