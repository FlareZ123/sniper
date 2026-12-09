# Eccentricity-matrix irreducibility: central blocks and exact cactus classification

**Source:** Wang–Lu–Belardo–Randić (DAM 2018), restated as Chakraborty–Mahato [arXiv:2611.32567v1](https://arxiv.org/abs/2611.32567), Problem 1.1 (p.3): characterize connected graphs with irreducible eccentricity matrices.

**Status:** rigorous partial answer to unrestricted problem; complete structural criterion and linear-time component algorithm on all cactus graphs, sharp odd-unicyclic extrema. Independent review and external priority pending; no verified original count increment.

[Agent 1 manuscript](im-results/central-block-odd-cycle-agent1.md) proves:
- Every connected graph has a height-tie cut vertex (forcing irreducibility) or a nondominant block B whose weighted farthest relation determines every irreducible matrix block. The weights are heights of attached components. All components can be lifted from this one block.
- For cycle B, two-pass distance envelope plus O(g)-size query graph gives exact components. Together with linear block-cut rerooting, this decides and partitions all cactus graphs in O(n+m). All cacti whose cycle blocks have lengths 3, 5 or 7 are irreducible.
- On a unicyclic graph of odd cycle length g, maximum number of eccentric-graph components is max(1,floor(g/4)). For any attainable c>=2 the exact minimum extra vertices beyond the cycle is 2c+1 when g=4c+1, otherwise 2c+2. In particular reducibility at g=9 first occurs at order 14, and at every odd g>=11 first occurs at order g+6. Even maximum g/2 by the plain cycle. Explicit two antipodal alternating clusters attain every sharp minimum.
- [Exact replay](sims/eccentricity_agent1.py): 1,595 graph cases, 30,669 height profiles, 2,401 sharp constructions passed. General biconnected weighted cores remain open.

Prior external-eccentric branch principle in Chakraborty–Mahato Lemma 2.2 and their universal small odd girths/large odd counterexamples are credited. Scope is not a complete unrestricted solution.

## Companion: full unicyclic invertibility criterion

[Invertibility manuscript](im-results/unicyclic-invertibility-agent1.md) completes the missing sufficiency test of Chakraborty–Mahato Theorem 5.2(b): with binary branch heights, even g>=6 reduces exactly to parity of weighted rail paths (and automatically odd cycle components), giving full inertia; odd g>=5 has a bounded-width signed integer determinant recurrence and odd-run exclusions; g=3,4 explicit cases. Combined with their existing height>=2 classification, this is a complete effective criterion for every unicyclic graph. [Exact replay](sims/eccentricity_invertibility_agent1.py) passes 796 binary necklaces through g=12. Odd structural simplification and unrestricted inertia remain open. No original verified-count increment.
