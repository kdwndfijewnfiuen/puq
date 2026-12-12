#include "../Headers/Offsets.h"

namespace YWPOffsets {
    static const Entry kEntries[] = {
        {"HP", 0xF11BC},
        {"SpeedCave", 0x3F50},
        {"SpeedJump", 0x649FA4},
        {"PuzCave", 0x3F00},
        {"PuzJump", 0x1FC3F4},
        {"NoDrop", 0x851C98},
        {"Skill", 0xA64494},
        {"DmgJump", 0xF1184},
        {"DmgCave", 0x3F20}
    };

    const Entry *all(std::size_t &count) {
        count = sizeof(kEntries) / sizeof(kEntries[0]);
        return kEntries;
    }
}
