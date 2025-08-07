# Gemma_chat

This is a implementation project of Mobile apps + AI, different methods of implementing AI/ML specifically LLM using different approacehs in flutter.



## Getting Started
The first approach is just for testing to host ai model locally, so they work without need of internet. 

### Approaches
1. Using the `assets/models/` folder, download the Gemma 2B model specifically in `.bin` format. You can obtain it from [Kaggle](https://www.kaggle.com/models/google/gemma-2) or Hugging Face. 

2. **Add Dependencies**

    Add the following to your `pubspec.yaml` to include the required plugins:

    ```yaml
    dependencies:
      provider: ^6.0.5
      flutter_gemma: ^0.1.0
    ```

    Run `flutter pub get` to install the dependencies.

3. > **Note:** It is highly recommended to run the base implementation on a **real device** rather than an emulator or simulator for optimal compatibility and performance.

---

## 🚀 What's Next?

4. **Future Branches:**  
    Upcoming branches will explore:
    - Integrating additional LLMs (e.g., **Llama**, **Mistral**) using various formats or APIs.
    - Running models via on-device inference engines (e.g., **tflite**, **ggml**, or custom Rust/C++ backends).
    - Connecting to remote inference endpoints for hybrid online/offline support.

---


2. Future branches will explore:

## Working with the Current Project

- Ensure you have Flutter installed and set up on your system.
- Clone the repository and use the `master` branch for the base implementation.
- Add the `provider` and `flutter_gemma` plugins to your `pubspec.yaml` for state management and Gemma model integration.
- Place required model files in `assets/models/` as described above.
- Use `flutter run` to launch the app for development or testing.

## Versioning and Branching

- For each new approach or major feature, create a new branch from `master` (e.g., `llama-support`, `remote-inference`).
- Use clear branch names that reflect the feature or model being added.
- Merge improvements or bug fixes back into `master` via pull requests.
- Tag releases (e.g., `v1.0.0`, `v2.0.0-beta`) to mark stable versions or milestones.
- Keep the `master` branch stable; experimental work should be done in feature branches.
- Document changes in a `CHANGELOG.md` file for each release.
    - Integrating other LLMs (e.g., Llama, Mistral) using different formats or APIs.
    - Running models via on-device inference engines (e.g., tflite, ggml, or custom Rust/C++ backends).
    - Connecting to remote inference endpoints for hybrid online/offline support.

### Project Structure
- `lib/` — Main Flutter app code.
- `assets/models/` — Place for local AI model files.
- `docs/` — Documentation and usage guides.

### How to Run
1. Clone the repo and switch to the desired branch.
2. Download the required model files and place them in `assets/models/`.
3. Run `flutter pub get` to fetch dependencies.
4. Launch the app on your device/emulator.


