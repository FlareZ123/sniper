# Class 129 — inversion sequence triple avoidance

**Status: open; exact first-class enumeration.** Original Callan–Jelínek–Mansour (2023) [Conj. 2(2)](https://doi.org/10.37236/11603): I(100,110,201) and I(100,120,210) conjecturally equinumerous for every length. Published equivalences reduce to I(101,110,201) and I(110,120,210).

- [New exact first-side formal OGF and kernel reduction](im-results/kernel-series-agent19.md), including exact zero-splitting tree, independent literal first-side stack tree, and comparison to second-side kernel. The formula is an all-length enumeration for one class only, not a complete solution.
- [Exact replay](sims/class129_verify.py): standard-library checker, three compressed recurrences and formula (13) agree through n=60; four literal classes and left/stack label distributions through n=8. Run python3 sims/class129_verify.py 60 8.
- Remaining obligation: prove that formula (13) equals F(1) of the B kernel (14), or give counterexample. Both share the same ternary root and Möbius map, but the multipliers differ. Independent review and scoped novelty assessment pending.
