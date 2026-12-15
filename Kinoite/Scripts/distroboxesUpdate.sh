#!/usr/bin/bash

echo "Updating ubnt..."
distrobox enter ubnt -- bash -lc "~/distroboxUpdate.sh"
echo "Updating dev..."
distrobox enter dev -- bash -lc "~/distroboxUpdate.sh"
echo "Updating prod..."
distrobox enter prod -- bash -lc "~/distroboxUpdate.sh"

