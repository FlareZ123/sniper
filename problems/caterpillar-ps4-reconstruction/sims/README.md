# Reproduction

- `python moment_identity.py` (SymPy): symbolic rational identities for the conditional fourth-moment proof.
- `python check_obstruction.py`: 987 admissible tuples, no equality.
- `lean FourSpine139.lean` (4.36.0-rc2): no_small_obstruction has no axioms; no_obstruction depends only on propext and Quot.sound.
- `g++ -O3 -std=c++17 search_ps4.cpp -o search_ps4`; run `./search_ps4 n` for n=4 through 30. Exact residue collision count zero. The order-30 run stores about 1.1 GB of entries and may need a longer runtime. The order-31 run was not completed; no claim beyond 30.

- `g++ -O3 -std=c++17 -Wall -Wextra -Werror cross_spine_low_degree_agent6.cpp -o cross-spine-ps4 && ./cross-spine-ps4 22`: exact positive-leaf order 6–22 census (14,466 cases), direct oracle and tight coefficient automaton.
- `lean --trust=0 --error=hasSorry -DwarningAsError=true PositiveCaterpillarValuation6.lean`: strict lower-bound and block-equality replay with Lean 4.36.0-rc2.
- `python3 check_cross_spine_75_bigint.py`: independent arbitrary-precision palette inclusion-exclusion, order-75 counterexample and overflow bound; three small direct oracles.

All scripts are evidence for the respective stated theorem or finite search, not a proof of unrestricted Conjecture 6.1.
