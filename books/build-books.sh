#!/bin/bash

# Common pandoc options
COMMON_OPTIONS="--css epub-resources/style.css --lua-filter epub-resources/verse.lua"

# Function to generate epub
function build_book() {
    local name=$1
    local base_fn="${name}/${name}"
    pandoc -o ${base_fn}.epub ${base_fn}.md --resource-path=.:${name} --epub-embed-font='epub-resources/fonts/*.ttf' --epub-cover-image ${base_fn}.jpg $COMMON_OPTIONS
    # pandoc -s -o ${base_fn}.html ${base_fn}.epub
    pandoc -o ${base_fn}.txt ${base_fn}.md -t plain
    # Gutenberg version of text
    pandoc -o ${base_fn}_gutenberg_format.txt ${base_fn}.md     
}

# Array of all book base names
BOOKS=("black-no-more" "the-chinaberry-tree" "infants-of-the-spring" "cane" "by-sanction-of-law" "the-fire-in-the-flint" "there-is-confusion" "not-without-laughter" "tropic-death" "the-prince-of-washington-square" "banjo" "passing" "plum-bun" "blacker-the-berry" "flight" "the-walls-of-jericho" "dark-princess" "home-to-harlem" "quicksand")

# Check the input option
case "$1" in
    black-no-more)
        build_book "black-no-more"
        ;;
    chinaberry)
        build_book "the-chinaberry-tree"
        ;;
    infants)
        build_book "infants-of-the-spring"
        ;;
    cane)
        build_book "cane"
        ;;
    sanction)
        build_book "by-sanction-of-law"
        ;;
    flint)
        build_book "the-fire-in-the-flint"
        ;;
    confusion)
        build_book "there-is-confusion"
        ;;
    laughter)
        build_book "not-without-laughter"
        ;;
    tropic)
        build_book "tropic-death"
        ;;
    prince)
        build_book "the-prince-of-washington-square"
        ;;
    blacker-the-berry)
        build_book "blacker-the-berry"
        ;;    
    passing)
        build_book "passing"
        ;;   
    banjo)
        build_book "banjo"
        ;;   
    plum-bun)
        build_book "plum-bun"
        ;;  
    flight)
        build_book "flight"
        ;;
    walls)
        build_book "the-walls-of-jericho"
        ;;
    dark)
        build_book "dark-princess"
        ;;
    home)
        build_book "home-to-harlem"
        ;;
    quicksand)
        build_book "quicksand"
        ;;
    # Add additional cases for new books here
    all)
        for book in "${BOOKS[@]}"; do
            build_book "$book"
        done
        ;;
    *)
        echo "Usage: $0 {walls|dark|all|other_book_base_names...}"
        exit 1
esac
