# Egyptian National ID OCR - MATLAB Project

## Goal
Detect and recognize the 14-digit Egyptian national ID number from an ID-card image.

## Main pipeline
1. Detect card using segmentation + morphology + region properties.
2. Correct small rotation using Hough transform.
3. Crop the national-ID number region using relative card coordinates.
4. Preprocess using grayscale, histogram equalization, adaptive thresholding, morphology.
5. Segment digits using connected components and region properties.
6. Recognize digits using:
   - trained CNN model if `trainedDigitNet.mat` exists,
   - otherwise handcrafted template matching if templates exist,
   - otherwise MATLAB OCR fallback.
7. Show result in GUI.

## How to run
### Single image test
Open MATLAB in this folder and run:
```matlab
main
```

### All seen cases
```matlab
runAllSeenCases
```
Results are saved in `results/seen_results.csv`.

### GUI
```matlab
appGUI
```

## GUI buttons
1. BROWSE single image
2. BROWSE ALL SEEN cases
3. ACQUIRE image from camera

## Templates folder
Put one binary image for each digit:
```text
templates/0.png ... templates/9.png
```
Use `makeTemplatesFromImage.m` to manually crop templates from a clear card image.

## Dataset folder for data-driven model
Structure:
```text
dataset/0/*.png
dataset/1/*.png
...
dataset/9/*.png
```
Use:
```matlab
createDigitDatasetFromSeen
augmentDigitDataset
trainDigitModel
```

## Important note
For best data-driven results, label real segmented digits from your card images, augment them, then train the CNN.
