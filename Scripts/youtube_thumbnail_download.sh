#!/usr/bin/env bash

# YouTube Max Resolution Thumbnail Downloader

echo "======================================"
echo "   YouTube Thumbnail Downloader"
echo "======================================"
echo

# Ask for YouTube URL
read -rp "Enter YouTube video URL: " youtube_url

# Extract YouTube video ID
video_id=""

if [[ "$youtube_url" =~ (youtu\.be/|youtube\.com/(watch\?v=|embed/|shorts/|live/))([^&?/#]+) ]]; then
    video_id="${BASH_REMATCH[3]}"
fi

# Validate extracted ID
if [[ -z "$video_id" ]]; then
    echo "Error: Could not extract a YouTube video ID."
    exit 1
fi

# Construct thumbnail URL
thumbnail_url="https://i.ytimg.com/vi/${video_id}/maxresdefault.jpg"

echo
echo "Video ID: $video_id"
echo "Thumbnail URL: $thumbnail_url"
echo

# Ask for output filename
read -rp "Enter filename: " filename

# Validate filename
if [[ -z "$filename" ]]; then
    echo "Error: No filename provided."
    exit 1
fi

# Automatically append .jpg if missing
if [[ "${filename,,}" != *.jpg ]]; then
    filename="${filename}.jpg"
fi

echo
echo "Downloading thumbnail..."
echo

# Download using curl
if curl -fL --progress-bar "$thumbnail_url" -o "$filename"; then
    echo
    echo "======================================"
    echo "Download successful!"
    echo "Saved as: $filename"
    echo "======================================"
else
    echo
    echo "Error: Could not download thumbnail."
    echo "The video may not have a max-resolution thumbnail."
    rm -f -- "$filename"
    exit 1
fi

