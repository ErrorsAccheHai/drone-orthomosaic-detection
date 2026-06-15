# Drone Mapping AI Pipeline (YOLOv8 + WebODM)

## 📌 Overview

This project demonstrates a complete **Drone Mapping AI workflow**:

Drone Images → Photogrammetry (WebODM) → Orthomosaic → YOLOv8 Detection

The system detects **buildings** from drone-captured aerial imagery
using a trained YOLOv8 model.

------------------------------------------------------------------------

## 🧱 Project Structure

    NG2/
    ├── train/
    │   ├── images/
    │   └── labels/
    ├── valid/
    │   ├── images/
    │   └── labels/
    ├── runs/
    ├── Drone-orthophoto.jpg
    ├── data.yaml
    └── README.md

------------------------------------------------------------------------

## ⚙️ Requirements

-   Python 3.10+
-   Ultralytics YOLOv8
-   WebODM (for orthomosaic generation)
-   Linux / WSL / Kali (recommended)

Install dependencies:

    python3 -m venv yolo-env
    source yolo-env/bin/activate
    pip install ultralytics pillow

------------------------------------------------------------------------

## 🚁 Step 1 --- Photogrammetry (WebODM)

1.  Upload drone images into WebODM
2.  Process project
3.  Download **Orthophoto**
4.  Convert `.tif` → `.jpg`

```{=html}
<!-- -->
```
    python3 - <<EOF
    from PIL import Image
    img = Image.open("Drone-orthophoto.tif")
    img.convert("RGB").save("Drone-orthophoto.jpg")
    EOF

------------------------------------------------------------------------

## 🤖 Step 2 --- Train YOLOv8 Model

Dataset exported from Roboflow (YOLOv8 format).

    yolo detect train model=yolov8n.pt data=data.yaml epochs=50 imgsz=640

Output model:

    runs/detect/train2/weights/best.pt

------------------------------------------------------------------------

## 🔎 Step 3 --- Run Detection on Orthomosaic

    yolo detect predict model=runs/detect/train2/weights/best.pt source=Drone-orthophoto.jpg imgsz=1024 save_txt=True

Results saved to:

    runs/detect/predict/

------------------------------------------------------------------------

## 📊 Output Files

-   `Drone-orthophoto.jpg` → Image with detected buildings
-   `labels/*.txt` → Bounding box coordinates

------------------------------------------------------------------------

## 🧠 Pipeline Summary

    Drone Flight
       ↓
    WebODM Photogrammetry
       ↓
    Orthomosaic Map
       ↓
    YOLOv8 Building Detection

------------------------------------------------------------------------

## 🚀 Future Improvements

-   Enable GPU inference (CUDA)
-   Tile-based orthomosaic processing
-   Convert detections to GIS polygons
-   Real-time drone analytics

------------------------------------------------------------------------

## 📄 License

For educational and research purposes.
