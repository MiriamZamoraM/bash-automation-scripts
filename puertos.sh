#!/bin/bash
ss -tulnp | awk 'NR>1 {
    split($5, a, ":")
    port = a[length(a)]
    split($NF, b, "\"")
    print port, b[2]
}' | sort -un
