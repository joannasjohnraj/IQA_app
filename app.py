import streamlit as st
import os, re, time
import pandas as pd

# -----------------------
# SESSION STATE
# -----------------------
if "flicker_running" not in st.session_state:
    st.session_state.flicker_running = False

if "results" not in st.session_state:
    st.session_state.results = []

# -----------------------
# CONFIGURATION
# -----------------------
BASE_DIR = os.path.join(os.path.dirname(__file__), "KonFiG-IQA", "IMAGES")

reference_path = os.path.join(BASE_DIR, "reference_images")

# VERIFY BASE_DIR EXISTS
if not os.path.exists(BASE_DIR):
    st.error(f"Folder not found: {BASE_DIR}")
    st.stop()

# -----------------------
# HELPER FUNCTIONS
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

def get_reference_image(img_name):
        for f in os.listdir(reference_path):
            if img_name in f:
                return os.path.join(reference_path, f)
        return None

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

# -----------------------
# DATA SELECTION PIPELINE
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

# -----------------------
# EXPERIMENT MODE SELECTION
# -----------------------
mode = st.radio("Mode", ["Triplet", "Sequential", "Flicker"])

# -----------------------
# TRIPLET COMPARISON MODE
# -----------------------
if mode == "Triplet":

    ref_path = get_reference_image(source)

    level_A = st.select_slider("Distortion A", options=levels, key="trip_A")
    level_B = st.select_slider("Distortion B", options=levels, key="trip_B")

    img_A = get_image_path(distortion_path, level_A)
    img_B = get_image_path(distortion_path, level_B)

    if not ref_path or not img_A or not img_B:
        st.error("Missing images")
        st.stop()

    col1, col2, col3 = st.columns(3)

    col1.image(img_A, caption=f"A (Level {level_A})")
    col2.image(ref_path, caption="Source")
    col3.image(img_B, caption=f"B (Level {level_B})")

    choice = st.radio("Which is closer to source?", ["A", "B"], horizontal=True)

    if st.button("Submit"):

        st.session_state.results.append({
            "mode": "Triplet",
            "source": source,
            "distortion": distortion,
            "level_A": level_A,
            "level_B": level_B,
            "choice": choice
        })

        st.success("Response recorded")

# -----------------------
# SEQUENTIAL COMPARISON MODE
# -----------------------
elif mode == "Sequential":

    ref_path = get_reference_image(source)

    level_A = st.select_slider("Distortion A", options=levels, key="seqA")
    level_B = st.select_slider("Distortion B", options=levels, key="seqB")

    img_A = get_image_path(distortion_path, level_A)
    img_B = get_image_path(distortion_path, level_B)

    if not ref_path or not img_A or not img_B:
        st.error("Missing images")
        st.stop()

    # initialize state
    if "seq_step" not in st.session_state:
        st.session_state.seq_step = 0

    # -------------------
    # STEP 1: Source vs A
    # -------------------
    if st.session_state.seq_step == 0:

        st.write("Step 1: Source vs A")

        col1, col2 = st.columns(2)
        col1.image(ref_path, caption="Source")
        col2.image(img_A, caption=f"A (Level {level_A})")

        if st.button("Next"):
            st.session_state.seq_step = 1
            st.rerun()

    # -------------------
    # STEP 2: Source vs B
    # -------------------
    elif st.session_state.seq_step == 1:

        st.write("Step 2: Source vs B")

        col1, col2 = st.columns(2)
        col1.image(ref_path, caption="Source")
        col2.image(img_B, caption=f"B (Level {level_B})")

        if st.button("Next (Decision)"):
            st.session_state.seq_step = 2
            st.rerun()

    # -------------------
    # STEP 3: Decision
    # -------------------
    else:

        st.write("Final decision")

        # initialize persistent choice
        if "seq_choice" not in st.session_state:
            st.session_state.seq_choice = None

        st.session_state.seq_choice = st.radio(
            "Which is closer to the source?",
            ["A", "B"],
            horizontal=True,
            key="seq_radio"
        )

        if st.button("Submit"):

            st.session_state.results.append({
                "mode": "Sequential",
                "source": source,
                "distortion": distortion,
                "level_A": level_A,
                "level_B": level_B,
                "choice": st.session_state.seq_choice
            })

            st.success("Response recorded")

            time.sleep(0.8)

            # RESET properly
            st.session_state.seq_step = 0
            st.session_state.seq_choice = None

            st.rerun()

# -----------------------
# FLICKER COMPARISON MODE
# -----------------------
elif mode == "Flicker":

    level = st.select_slider("Distortion Level", options=levels)

    ref_path = get_reference_image(source)
    dist_path = get_image_path(distortion_path, level)

    if not ref_path or not dist_path:
        st.error("Reference or distorted image not found")
        st.stop()

    speed = st.slider("Flicker Speed (ms)", 100, 1000, 300)

    st.write("⚠️ Flicker mode runs continuously while active")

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

# -----------------------
# RESULTS STORAGE & EXPORT
# -----------------------
st.write("### Export Data")

if st.button("Download CSV"):

    df = pd.DataFrame(st.session_state.results)
    csv = df.to_csv(index=False)

    st.download_button(
        label="Download results file",
        data=csv,
        file_name="iqa_results.csv",
        mime="text/csv"
    )