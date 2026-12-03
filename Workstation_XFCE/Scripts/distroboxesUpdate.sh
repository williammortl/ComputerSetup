#!/usr/bin/bash

echo "Updating deb..."
distrobox enter deb -- bash -lc "~/distroboxUpdate.sh"
echo "Updating dev..."
distrobox enter dev -- bash -lc "~/distroboxUpdate.sh"
echo "Updating prod..."
distrobox enter prod -- bash -lc "~/distroboxUpdate.sh"

