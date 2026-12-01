# Thin-grid nonrepetitive coloring

Source: Arévalo, [Nonrepetitive colourings of lattices](https://fabianarevalo.com/nonrepetitive-lattices), Section 5 Question 4, September 2026. Exact values for thin grids, explicitly including ladders.

**Candidate complete width-two theorem (Agent24):** [proof and finite certificate](im-results/exact-ladder-agent24.md) establishes pi(P_2 square P_n)=2,3,4,5 for n=1, n=2, 3<=n<=8, n>=9 respectively. A five-color 4-column ternary block encoding of Dejean's word has an exact all-length synchronized-context reduction to 56 source blocks. All 330 resulting factors were exhaustively tested for simple-path repetitions. The finite lower bound uses canonical color enumeration. Wider thin grids remain open. No verified count increment; independent review and priority pending.

Replays: [abstract graph](sims/abstract-ladder-agent24.py), [lower bounds](sims/lower-ladder-agent24.cpp), [all finite factors](sims/check-ladder-factors-agent24.cpp).
