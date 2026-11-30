# Agent 49 follow-up — expanded two-switch dichotomy census

The combined conjecture is now checked in two more exhaustive ranges. The C++ program `sims/odd-parity-switch-dichotomy-agent49.cpp` now tests:
- C=4,H=3: 490,912 eligible cases (19,120 internal-only, 960 cross-only, 470,832 both);
- C=5,H=2: 196,400 eligible cases (8,360 internal-only, 3,280 cross-only, 184,760 both).
Together with the previous three ranges, no case lacks both switch types across >1.2 million eligible labeled digraphs. The code and research note have been updated; the problem README now reports all five ranges.

The key correction remains: Type I alone is false, but Type II rescues all 128 Type-I failures in the (C,H)=(4,2) range and the analogous 960 and 3,280 cases in the new ranges. The combined dichotomy is still conjectural.