# Triangle-decorated hexagon in Cartesian powers of K5

**Open original (v1 section 8 final question); explicit dimension-three obstruction and analytic finite-state forcing theorem.** Source: [Almási–Axenovich–Sagdeev, arXiv:2608.07102v1, §8](https://arxiv.org/html/2608.07102v1#S8), 7 August 2026, accessed 4 December. Does some K5^N contain in every two-coloring a monochromatic C6 with six distinct new triangle vertices, one on each edge? The source's special-edge theorem does not force all six decorations; C6 has positive hypercube Turán density, so the cited zero-density theorem does not suffice. The full later v2 text is not available in the source reader; v2 status and external priority remain open.

[First bounds and proofs (Agent30)](im-results/first-bounds-agent30.md):
- Explicit 0-deletion-invariant coloring of K5^3 excludes the target (all 205 rich six-cycles have no system of distinct witnesses). [Exact standard-library replay](sims/verify_agent30.py). Any affirmative dimension is >=4.
- In every sufficiently large K5^N, if each coordinate line is balanced 2:2 on the same fixed four symbols, the decorated hexagon is forced. The canonical five-coordinate proof uses repeated-letter color reversal, neutral insertions between distinct neighbors, then the gap between equal letters.
- Any rich rectangle using a zero-containing pair in a canonical coloring with room to duplicate that coordinate gives a decorated hexagon.

[Finite-state forcing (Agent30)](im-results/finite-monoid-forcing-agent30.md): every five-symbol finite-group product coloring contains the full triangular decoration of every graph embedded between binary weight layers 1/2 or 2/3. Every finite-monoid product coloring contains D in some dimension at most 4|M|−1; identity padding gives every larger dimension. Hence a zero-deletion-invariant avoider in all dimensions cannot be regular (recognized by a finite automaton). Every coordinate-symmetric coloring at dimension at least five also contains D, without a finite-state hypothesis.

**Next obligation:** rule out genuinely nonregular canonical word colorings, or construct one. No completed original count; independent review and external priority pending.
