#!/bin/bash

resize_images() {
    local source_dir=$1
    local target_dir=$2
    local size=$3

    # Remove the old
    rm -rf "$target_dir" || echo "$target_dir directory already deleted"
    
    # Create target directory
    mkdir -p "$target_dir"

    # Resize images
    find "$source_dir" -type f -exec magick mogrify -path "$target_dir" -resize "$size" {} +

    # Done message
    echo "Resized images from $source_dir to $target_dir with size $size"
}

# Get into the correct directory
cd assets/img

resize_images "npc" "npc/200x300" "200x300"
resize_images "pc" "pc/400x600" "400x600"
resize_images "general" "general/100x100" "100x100"
resize_images "general" "general/200x300" "200x300"
resize_images "location" "location/100x100" "100x100"
resize_images "location" "location/200x200" "200x200"
resize_images "lore" "lore/421x270" "421x270"

# Done!
echo "Regenerated all images!"
