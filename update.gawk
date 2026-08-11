#!/usr/bin/env -S gawk -f

BEGIN {
    template_ship_id_regex = @/^\s*<template id="([^"]+)".*$/
    linear_regex = @/^\s*<linear ([^/]+)\/>.*$/
    xyz_regex = @/x="([^"]+)"\s*y="([^"]+)"\s*z="([^"]+)"/

    replace_angular = "<replace sel=\"/camerasettings/follow/templates/template[@id='%s']/angular\">\n"
    replace_linear = "<replace sel=\"/camerasettings/follow/templates/template[@id='%s']/linear\">\n"
    default_angular = "  <angular x=\"0.01\" y=\"0.01\" z=\"0.01\"/>\n"
    replace_end = "</replace>\n"

    linear_factor = 0.25
}

BEGINFILE {
    delete all_ship_ids
    delete linear_xyz
    all_ship_ids[1] = ""
}

match($0, template_ship_id_regex, group) {
    current_ship_id = group[1]
    if (all_ship_ids[1] == "") {
        all_ship_ids[1] = current_ship_id
    }
    else {
        all_ship_ids[length(all_ship_ids)+1] = current_ship_id
    }
}

match($0, linear_regex, group) {
    linear_xyz[current_ship_id] = group[1]
}

ENDFILE {
    printf("<!-- %s -->\n\n", FILENAME)
    for (i in all_ship_ids) {
        ship_id = all_ship_ids[i]

        printf(replace_angular, ship_id)
        printf(default_angular)
        printf(replace_end)

        linear = linear_xyz[ship_id]
        if (linear != "") {
            if (match(linear, xyz_regex, group)) {
                printf(replace_linear, ship_id)
                printf("  <linear x=\"%s\" y=\"%s\" z=\"%s\"/>\n", linear_factor * group[1], linear_factor * group[2], linear_factor * group[3])
                printf("  <!-- Original: ")
                printf("<linear x=\"%s\" y=\"%s\" z=\"%s\"/>", group[1], group[2], group[3])
                printf(" -->\n")
                printf(replace_end)
            }
        }

        printf("\n")
    }
}
