# Synthetic ECG QRS detector

An independent slope-energy detector for educational ECG signal processing. It removes slow baseline drift, smooths the signal, squares its slope, integrates the energy and updates a threshold. A refractory interval limits duplicate detections.

## Run
Add `src` to the path and run `demo`. Run `run_tests` for synthetic detection, one-to-one matching and input checks.

The scorer reports sensitivity, precision and timing errors against supplied peak indices. The demo uses synthetic waveforms only.

## Limits
The implementation is an offline educational experiment. Threshold initialization uses the first two seconds. It has no clinical validation and must not be used for diagnosis or patient monitoring.

## Reference and licensing
[Tatsuo5/PanTompkins_algorithm_MATLAB](https://github.com/Tatsuo5/PanTompkins_algorithm_MATLAB) contains an MIT license. This project implements its own slope-energy pipeline and synthetic generator. No source code or dataset was copied.
