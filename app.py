import streamlit as st
import os, re, time

# -----------------------
# SESSION STATE (ADD HERE)
# -----------------------
if "flicker_running" not in st.session_state:
    st.session_state.flicker_running = False

# -----------------------
# CONFIG
# -----------------------
BASE_DIR = os.path.join(os.path.dirname(__file__), "KonFiG-IQA", "IMAGES")
st.write("BASE_DIR:", BASE_DIR)
st.write("Exists?", os.path.exists(BASE_DIR))

reference_path = os.path.join(BASE_DIR, "reference_images")

# -----------------------
# HELPERS
# -----------------------
def get_image_path(folder, level):
    """Find exact image for a given distortion level."""
    for f in os.listdir(folder):
        if f.endswith(".png") or f.endswith(".jpg"):
            try:
                lvl = int(f.split("_")[-1].split(".")[0])
                if lvl == level:
                    return os.path.join(folder, f)
            except:
                pass
    return None

def get_available_levels(folder):
    """Extract available distortion levels from filenames."""
    levels = []

    for f in os.listdir(folder):
        if f.endswith(".png") or f.endswith(".jpg"):
            try:
                level = int(f.split("_")[-1].split(".")[0])
                levels.append(level)
            except:
                pass

    return sorted(set(levels))

# -----------------------
# VERIFY BASE_DIR
# -----------------------
if not os.path.exists(BASE_DIR):
    st.error(f"Folder not found: {BASE_DIR}")
    st.stop()

# -----------------------
# UI
# -----------------------
st.title("Artifact Visibility Explorer")

# Only include directories in the image list
# -----------------------
# NEW DATA SELECTION
# -----------------------

# Level 1: Part (e.g., PartA)
parts = [p for p in ["PartA", "PartB"]
         if os.path.exists(os.path.join(BASE_DIR, p))]

part = st.selectbox("Select Part", parts, key="part")

part_path = os.path.join(BASE_DIR, part)

# Level 2: Source (e.g., SRC01)
sources = sorted([d for d in os.listdir(part_path)
                  if os.path.isdir(os.path.join(part_path, d))])

if not sources:
    st.warning("No sources found")
    st.stop()

source = st.selectbox("Select Source", sources, key="source")
source_path = os.path.join(part_path, source)

# Level 3: Distortion (e.g., colordiffusion)
distortions = sorted([d for d in os.listdir(source_path)
                      if os.path.isdir(os.path.join(source_path, d))])

if not distortions:
    st.warning("No distortions found")
    st.stop()

distortion = st.selectbox("Select Distortion", distortions, key="distortion")
distortion_path = os.path.join(source_path, distortion)
levels = get_available_levels(distortion_path)
st.write("Available levels:", levels)

st.write("Selected folder:", distortion_path)
st.write("Files:", os.listdir(distortion_path)[:5])

mode = st.radio("Mode", ["Side-by-Side", "Flicker"])

# -----------------------
# SIDE-BY-SIDE MODE
# -----------------------
if mode == "Side-by-Side":

    col1, col2 = st.columns(2)

    level_left = col1.select_slider("Left Distortion", options=levels)
    level_right = col2.select_slider("Right Distortion", options=levels)

    img_left = get_image_path(distortion_path, level_left)
    img_right = get_image_path(distortion_path, level_right)

    if img_left:
        col1.image(img_left, caption=f"Level {level_left}")
    else:
        col1.warning("Image not found")

    if img_right:
        col2.image(img_right, caption=f"Level {level_right}")
    else:
        col2.warning("Image not found")

# -----------------------
# FLICKER MODE (FIXED)
# -----------------------
else:
    level = st.select_slider("Distortion Level", options=levels)

    def get_reference_image(img_name):
        for f in os.listdir(reference_path):
            if img_name in f:
                return os.path.join(reference_path, f)
        return None

    ref_path = get_reference_image(source)
    dist_path = get_image_path(distortion_path, level)

    if not ref_path or not dist_path:
        st.error("Reference or distorted image not found")
        st.stop()

    speed = st.slider("Flicker Speed (ms)", 100, 1000, 300)

    col1, col2 = st.columns(2)

    start = col1.button("Start Flicker")
    stop = col2.button("Stop Flicker")

    if start:
        st.session_state.flicker_running = True

    if stop:
        st.session_state.flicker_running = False

    placeholder = st.empty()

    if "flicker_index" not in st.session_state:
        st.session_state.flicker_index = 0

    if st.session_state.flicker_running:
        if st.session_state.flicker_index % 2 == 0:
            placeholder.image(ref_path)
        else:
            placeholder.image(dist_path)

        time.sleep(speed / 1000)
        st.session_state.flicker_index += 1
        st.rerun()