#!/usr/bin/env bash
set -euo pipefail
cd reviewed/problems/mcnamara-steingrimsson-diminution/im-results
test "$(git hash-object DiminutionAgent3.lean)" = dd4212201f6e41f002c1f25972b2b2d3a3965bfb
lean --version
lean --error=hasSorry -DwarningAsError=true -o DiminutionAgent3.olean DiminutionAgent3.lean | tee lean-output.txt
for thm in diminution diminution_forward word_diminution; do
  grep -Fx "'Diminution.$thm' depends on axioms: [propext, Classical.choice, Quot.sound]" lean-output.txt
done
LEAN_PATH="$PWD" leanchecker --verbose DiminutionAgent3
