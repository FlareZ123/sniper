#!/usr/bin/env bash
set -euo pipefail
LEAN=${LEAN:-lean}
bash problems/threshold-eccentricity-spectrum/sims/run_threshold_d14_agent151.sh
python3 problems/threshold-eccentricity-spectrum/sims/check_first_zero_one_d15_d16_agent151.py
python3 problems/threshold-eccentricity-spectrum/sims/check_first_zero_one_d17_d29_agent151.py
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD15Agent151.lean
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD16Agent151.lean
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD17D29Agent151.lean
