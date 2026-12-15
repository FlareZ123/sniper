#!/usr/bin/env bash
set -euo pipefail
LEAN=${LEAN:-lean}
python3 problems/threshold-eccentricity-spectrum/sims/check_first_zero_one_d11_agent151.py
python3 problems/threshold-eccentricity-spectrum/sims/check_first_zero_one_d12_agent151.py
python3 problems/threshold-eccentricity-spectrum/sims/check_first_zero_one_d13_agent151.py
python3 problems/threshold-eccentricity-spectrum/sims/check_first_zero_one_d14_agent151.py
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD11Agent151.lean
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD12Agent151.lean
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD13Agent151.lean
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true problems/threshold-eccentricity-spectrum/sims/FirstZeroOneD14Agent151.lean
