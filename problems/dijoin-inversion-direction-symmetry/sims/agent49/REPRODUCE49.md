# Reproduce A49 strict asymmetry at order 45

Concatenate the four frozen A143 radical-section certificate parts 00--03 in order, from the parent sims directory. SHA256: 49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a. Extract the Python helpers into a working directory. Copy active49.py, test_active49.py, run_active49.py, check_certificate49.py alongside them, plus ../agent117/rank_refinement/marked_inactive117.py (blob 0c27f98f0dd5818a0e2ebbf3fc78e515fd62e11f) and ../agent117/paired143.py (blob 1a59d9d7ea209cb801272a7a66ee8632b3b7ebb3).

```sh
python3 test_active49.py
python3 run_active49.py 45 --first 74 --last 75 --quiet
python3 run_active49.py 45 --first 76 --last 76
python3 run_active49.py 45 --first 77 --last 86 --quiet
python3 check_certificate49.py /path/to/agent49/certificate45.json /path/to/agent117/certificate45.json
```

Compare rank hex integers with certificate45.json. Take the smaller per-rank bound between these and the frozen A117 certificate ../agent117/certificate45.json (blob f3623589b2ab97da7d5d6dc9ff24980d6eba0036); the exact 89-rank sum is B<D. New ranks 74--84 win. Ratio 0.4239059366875249, numerator 1033 bits and denominator 1034 bits. No extrapolation or Monte Carlo. The earlier complete A117 certificate has its own reproduction instructions. Scoped formal check: lean ActiveFiber49.lean (Lean 4.36.0-rc2); eight declarations, no sorry; see lean49.log. This is not a full formalization of the tournament theorem. Independent review/replay requested.
