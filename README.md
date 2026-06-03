# 🪪 Egyptian National ID OCR — MATLAB

A computer vision pipeline that detects and recognizes the **14-digit Egyptian National ID number** from a photo of an ID card. Built entirely in MATLAB using image processing, morphology, and machine learning.

---

## 🔍 How It Works

```
Input Image
    ↓
1. Card Detection     — segmentation + morphology + region properties
2. Rotation Correction — Hough transform to fix tilt
3. Region Cropping    — extract ID number area using relative coordinates
4. Preprocessing      — grayscale → histogram equalization → adaptive threshold → morphology
5. Digit Segmentation — connected components + region properties
6. Recognition        — CNN model → template matching → MATLAB OCR (fallback chain)
    ↓
Output: 14-digit ID string
```

---

## ✨ Features

- **3-tier recognition fallback**: trained CNN → template matching → MATLAB OCR engine
- **GUI application** with browse, batch processing, and live camera capture
- **Rotation correction** using Hough transform
- **Arabic digit support** on Egyptian ID cards
- **Batch processing** — run all seen test cases and export CSV results

---

## 📁 Project Structure

```
NationalID_OCR_Project/
├── main.m                    # Run single image through full pipeline
├── processNationalID.m       # Core pipeline (detection → recognition)
├── detectCard.m              # Card segmentation and detection
├── extractIDRegion.m         # Crop the ID number region
├── preprocessIDRegion.m      # Grayscale, threshold, morphology
├── segmentDigits.m           # Connected-component digit segmentation
├── recognizeDigitsModel.m    # CNN-based recognition
├── recognizeDigitsTemplate.m # Template matching recognition
├── recognizeDigitsOCR.m      # MATLAB OCR fallback
├── trainDigitModel.m         # Train the CNN on your dataset
├── augmentDigitDataset.m     # Data augmentation
├── appGUI.m                  # Full GUI application
└── runAllSeenCases.m         # Batch test runner
```

---

## 🚀 How to Run

### Single image
```matlab
main
```

### GUI
```matlab
appGUI
```

### Batch test all cases
```matlab
runAllSeenCases
% Results saved to results/seen_results.csv
```

---

## 🏋️ Train Your Own Model

```matlab
% 1. Create dataset from seen cases
createDigitDatasetFromSeen

% 2. Augment for more training data
augmentDigitDataset

% 3. Train CNN
trainDigitModel
% Saves trainedDigitNet.mat
```

Dataset structure required:
```
dataset/
├── 0/*.png
├── 1/*.png
...
└── 9/*.png
```

---

## 🛠️ Tech Stack

- **MATLAB** — Image Processing Toolbox, Computer Vision Toolbox, Deep Learning Toolbox
- **CNN** — custom digit classifier trained on segmented ID digits
- **Hough Transform** — rotation correction
- **Adaptive Thresholding** — robust binarization

---

## 👤 Author

**Zeyad Aymen** — [github.com/zeyad12112](https://github.com/zeyad12112)
