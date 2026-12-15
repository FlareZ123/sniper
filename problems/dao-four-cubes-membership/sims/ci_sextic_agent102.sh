#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
lean --version
test "$(git hash-object problems/dao-four-cubes-membership/sims/DaoSextic102.lean)" = "260e09d1766d8c364443a0de7b385774fb839a57"
test "$(git hash-object problems/dao-four-cubes-membership/sims/dao_sextic102.py)" = "cbf48538c697237cbd796c6839c66522a058bd3a"
lean problems/dao-four-cubes-membership/sims/DaoSextic102.lean
python3 problems/dao-four-cubes-membership/sims/dao_sextic102.py
test "$(git hash-object problems/dao-four-cubes-membership/sims/DaoSexticBase102.lean)" = "3ba79120bcef4d025935f7ad63aea33bd0d8e352"
lean problems/dao-four-cubes-membership/sims/DaoSexticBase102.lean
test "$(git hash-object problems/dao-four-cubes-membership/sims/DaoSeptic102.lean)" = "4bd2f8c5324a9154fce931e139baf0b50c38818b"
lean problems/dao-four-cubes-membership/sims/DaoSeptic102.lean
