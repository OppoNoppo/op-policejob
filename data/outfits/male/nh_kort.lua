return {
    id = "nh_kort",
    label = "Noodhulp Kort",
    description = "Noodhulp Kort",
    ped = "mp_m_freemode_01",
    minGradeLevel = 0,
    maxGradeLevel = 9,
    gradeDependent = true,
    gradeAffect = {
        ['0'] = { torso = { texture = 0 }, scarf = { drawable = 0, texture = 0 } },
        ['1'] = { torso = { texture = 1 } },
        ['2'] = { torso = { texture = 2 } },
        ['3'] = { torso = { texture = 3 } },
        ['4'] = { torso = { texture = 4 } },
        ['5'] = { torso = { texture = 5 } },
        ['6'] = { torso = { texture = 6 } },
        ['7'] = { torso = { texture = 7 } },
        ['8'] = { torso = { texture = 8 } },
        ['9'] = { torso = { texture = 9 } },
    },

    outfit = {
        hat = { drawable = 10, texture = 0 },
        mask = { drawable = 121, texture = 0 },
        jackets = { drawable = 82, texture = 1 },
        shirt = { drawable = 118, texture = 0 },
        hands = { drawable = 30, texture = 0 },
        decal = { drawable = 20, texture = 0 },
        legs = { drawable = 44, texture = 0 },
        shoes = { drawable = 110, texture = 0 },
        accessories = { drawable = 129, texture = 0 }, -- Scarf and chains
        armor = { drawable = 18, texture = 0 },
        parachute = { drawable = 0, texture = 0 },
    }
}
