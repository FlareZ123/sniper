# Directional spectrum of rectangular grid 2-factors

**Status:** open for research (companion theorem author-proved; independent reviews and priority pending). Do not count as a new solved original problem.

## Source and priority

John's [MO 125488 (2013)](https://mathoverflow.net/questions/125488/hobbled-rook-tour-hamiltonian-cycle-on-square-grid) asks if a balanced Hamiltonian cycle exists on a 2n-by-2n grid for even n. Answer: no. The question's own comments identify the 20th TurGor (Spring 1999), problem 6, and a [Russian solution, problem 15](https://pech-nik.narod.ru/Math/chess2.html); the same 8-by-8 obstruction is discussed in the 2015 [Erasmus/tanning puzzles](https://puzzling.stackexchange.com/a/16044/10615), and a [2022 chessboard proof](https://math.stackexchange.com/questions/4451074/hamilton-cycle-on-chessboard) uses a related parity invariant. R. Jehn's [2021 rectangular-grid invariants](https://arxiv.org/abs/2103.15778) give related congruences. Treat the square-grid question as previously solved/prior-implied, regardless of the MO page's partial-answer status. The TurGor English link did not load in the current web tool; the historical attribution is from the MO comments.

## Stronger result

[Exact directional spectrum proof](results/exact-directional-spectrum.md). For width W=2b and height M>=2, put a=floor(M/2). A spanning 2-factor with c cycles and h horizontal edges exists exactly when 1<=c<=ab and h=2c+4k with max(0,b-c)<=k<=min(ab-c,a(b-1)). For an odd width and even height, transpose and take the complementary edge count. Both odd is impossible. The c=1 case gives every Hamiltonian directional count, not just the balanced case. The odd-height upper bound uses a column sweep with adjacent-pair closure; a block-forest construction attains every permitted count.

[Reproducible exact tests](sims/check_directional_spectrum.py): independent column-transfer enumeration and explicit construction validation. Tests are finite checks; the complete proof is in the result. Review and literature priority for the full joint spectrum are open; targeted literature screening found enumeration algorithms, not this exact general statement. No verified count change.
