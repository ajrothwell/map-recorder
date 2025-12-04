# Map Recorder

A complete workflow for creating side-by-side videos of Insta360 footage with synchronized GPS map overlays.

## Overview

This project helps you combine Insta360 camera footage with a GPS-tracked map animation to create professional side-by-side videos for Adobe Premiere Elements.

**Final Output**: 16:9 video with 1:1 camera footage on one side and 7:9 map animation on the other.

## Prerequisites

### Required Software
- **ExifTool** - Extracts GPS data from INSV files
  - Location: `C:\Users\rothw\Tools\exiftool-13.42_64\exiftool.exe`
  - Download from: https://exiftool.org/

- **Insta360 Studio** - For editing and exporting INSV files
  - Export format: MP4 (1:1 aspect ratio)

- **FFmpeg** - Converts WebM to MP4
  - Location: `C:\Users\rothw\Tools\ffmpeg\bin\ffmpeg.exe`
  - Download from: https://ffmpeg.org/

- **Adobe Premiere Elements** - Final video composition

- **Modern Web Browser** - For running the map recorder (Chrome/Edge recommended for large window support)

### Files Included
- `map-recorder.html` - GPS map video recorder web application
- `extract-gps.bat` - Batch file to extract GPS data from INSV files
- `convert-to-mp4.bat` - Batch file to convert WebM to MP4

## Complete Workflow

### Step 1: Extract GPS Data from INSV Files

1. Place your `.insv` files in a working directory
2. Drag and drop one or more `.insv` files onto `extract-gps.bat`
3. The script will create `.txt` files containing GPS data for each INSV file

**What it does:**
- Runs ExifTool to extract GPS data: `exiftool -ee -n -GPS* vid3.insv > gps3.txt`
- If no GPS data found, tries deeper extraction with `-ee3` flag
- Creates text files with all GPS coordinates and timestamps

### Step 2: Edit Video in Insta360 Studio

1. Open your `.insv` file in Insta360 Studio
2. Edit as desired
3. Export as MP4 with **1:1 aspect ratio**
4. Save the exported MP4

### Step 3: Create Map Video

1. Open `map-recorder.html` in a web browser
2. **Important**: Use a large browser window for best quality (7:9 aspect ratio output)
3. Load the GPS text file created in Step 1
4. Configure the map settings (zoom, speed, style, etc.)
5. Record the map animation as it plays back the GPS track
6. Download the recording as a `.webm` file

### Step 4: Convert WebM to MP4

1. Drag and drop the `.webm` file onto `convert-to-mp4.bat`
2. An MP4 version will be created in the same directory
3. This MP4 is compatible with Adobe Premiere Elements

**Conversion settings:**
- Video codec: H.264 (libx264)
- Quality: CRF 23 (medium preset)
- Audio codec: AAC at 192k bitrate

### Step 5: Combine in Adobe Premiere Elements

1. Import both MP4 files:
   - Camera footage (1:1)
   - Map video (7:9)
2. Arrange side-by-side to create 16:9 composition
3. Ensure sync is maintained

**Pro Tip**: If you need to speed up or slow down the video:
1. First export the side-by-side combo as a single MP4
2. Create your final project using these pre-combined MP4s
3. This prevents sync issues between the camera and map

## Technical Details

### GPS Data Format
The extracted `.txt` files contain:
- GPS coordinates (latitude, longitude)
- Elevation data
- Timestamps
- Other GPS metadata from the INSV file

### Aspect Ratios
- **Camera export**: 1:1 (square)
- **Map video**: 7:9 (portrait-ish)
- **Final output**: 16:9 (standard widescreen)

### File Locations
- ExifTool: `C:\Users\rothw\Tools\exiftool-13.42_64\`
- FFmpeg: `C:\Users\rothw\Tools\ffmpeg\bin\`
- Work with INSV files in the same folder as the batch scripts for convenience

## Troubleshooting

**No GPS data extracted:**
- The script automatically tries `-ee3` flag if initial extraction is empty
- Ensure your INSV file actually contains GPS data
- Check that ExifTool path is correct in `extract-gps.bat`

**WebM won't import to Premiere:**
- Always use `convert-to-mp4.bat` to convert to MP4 first
- Premiere Elements doesn't support WebM format

**Map video quality is poor:**
- Use the largest browser window possible when recording
- The recording resolution matches your browser window size

**Videos lose sync:**
- Export the combined side-by-side as one MP4 before applying speed changes
- This locks the sync between camera and map

## License

Open source - feel free to use and modify as needed.
