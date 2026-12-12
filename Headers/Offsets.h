#pragma once
#include <cstdint>

// Reference-only address catalog.
// Values are intentionally not wired to memory modification.
namespace YWPOffsets {
    struct Entry {
        const char *name;
        std::uintptr_t value;
    };

    const Entry *all(std::size_t &count);
}
