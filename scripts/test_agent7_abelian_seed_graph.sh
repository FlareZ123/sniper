#!/usr/bin/env bash
set -euo pipefail

src="problems/online-abelian-thue-game/sims/seed_graph33.cpp"
verify="problems/online-abelian-thue-game/sims/verify_seed_graph33.py"
g++ -O3 -std=c++17 -Wall -Wextra -Werror "$src" -o seed_graph33
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/online-abelian-thue-game/sims/PathMatchingAgent7.lean
python3 problems/online-abelian-thue-game/sims/test_block_cut_bound_agent7.py

# Try to improve Agent33's published 116-move upper bound using the
# first-exit component plus matching refinement (mode 5). A 115 certificate
# is accepted only after the independent literal verifier checks every node.
if ./seed_graph33 7 15 115 5 > seed115.cert; then
  python3 "$verify" seed115.cert 7 15 115 --mode 5
  echo "STRICT RESULT: q=7 forcing horizon <=115 (improves 116)."
else
  echo "No depth-15 mode-5 certificate at target 115; verify target 116."
  ./seed_graph33 7 15 116 5 > seed116.cert
  python3 "$verify" seed116.cert 7 15 116 --mode 5
  echo "STRICT RESULT: q=7 forcing horizon <=116; mode-5 certificate verified."
fi
