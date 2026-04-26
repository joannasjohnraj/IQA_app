![Python](https://img.shields.io/badge/python-3.10%2B-blue)
![Streamlit](https://img.shields.io/badge/streamlit-1.56.0-red)
![Status](https://img.shields.io/badge/status-active-green)

# Image Quality Assessment Tool (KonFiG-IQA)

Interactive Streamlit-based tool for perceptual image quality assessment using the KonFiG-IQA dataset. Supports controlled human evaluation experiments including triplet comparison, sequential comparison, and flicker-based testing.

## Features
- Triplet Comparison Mode: Compare two distorted images against a reference and select the closer match.
- Sequential Comparison Mode: Step-by-step evaluation (Source vs A → Source vs B → final decision).
- Flicker Mode: Rapid alternation between reference and distorted images to test perceptual sensitivity.
- Hierarchical dataset navigation: Part → Source → Distortion → Levels.
- Result logging with CSV export.

## Screenshots

### Triplet Comparison Mode
![Triplet Mode](assets/triplet.png)

### Sequential Comparison Mode
![Sequential Mode](assets/sequential.png)

### Flicker Mode
![Flicker Mode](assets/flicker.png)

## Dataset Structure
```
IMAGES/
├── PartA/
│   ├── Source/
│   │   ├── DistortionType/
│   │   │   ├── image_level_X.png
├── PartB/
```

## Run locally
```bash
streamlit run app.py
```

## Requirements
```
streamlit==1.56.0
pandas
pillow
```

## Output
The tool exports experiment results as a CSV file containing:
- mode (Triplet / Sequential / Flicker)
- source
- distortion type
- distortion levels
- user choice

## Purpose
Designed for human perceptual image quality studies, distortion sensitivity analysis, and research in visual quality assessment (IQA).