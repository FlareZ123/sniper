# Reproduction

- `python moment_identity.py` (SymPy): symbolic rational identities for the conditional fourth-moment proof.
- `python check_obstruction.py`: 987 admissible tuples, no equality.
- `lean FourSpine139.lean` (4.36.0-rc2): no_small_obstruction has no axioms; no_obstruction depends only on propext and Quot.sound.
- `g++ -O3 -std=c++17 search_ps4.cpp -o search_ps4`; run `./search_ps4 n` for n=4 through 30. Exact residue collision count zero. The order-30 run stores about 1.1 GB of entries and may need a longer runtime. The order-31 run was not completed; no claim beyond 30.

All scripts are evidence for the respective stated theorem or finite search, not a proof of unrestricted Conjecture 6.1.
