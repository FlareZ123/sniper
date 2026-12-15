# H93 first-, second-, and third-term reduction

**Status:** exact necessary conditions for the H93 branch; not a solution or an impossibility proof.

## Scope

Assume the H93 row bands used in the current branch:
- four selected low rows with (201\le d\le222), each having nine terms;
- one selected row for every (223\le d\le500);
- 93 selected high rows with (501\le d\le629), each having four terms;
- row representatives satisfy (1\le a\le d).

There are (4+278+93=375) rows.

## Initial-term saturation

For a low nine-term row,
[
a+8d\le2000<a+9d.
]
Hence
[
a+d>2000-8d\ge224,
\qquad
a+2d>2000-7d\ge446.
]
Since these are integers, its second term is at least 225 and its third term is at least 447.

For every other row, (d\ge223), so
[
a+d\ge224,\qquad a+2d\ge447.
]

Thus every noninitial term is greater than 223, and every third-or-later term is at least 447. Exact coverage forces each of (1,\ldots,223) to be the initial term of exactly one row. Disjointness makes these starts distinct.

Every start is at most 500: this is immediate for low and middle rows from (a\le d\le500); for a high four-term row, (a+3d\le2000), hence (a\le2000-3d\le497).

Consequently the start set is exactly
[
\{1,\ldots,223\}\cup S,
\qquad S\subseteq\{224,\ldots,500\},\quad |S|=152.
]

## Second-term saturation on [224,446]

No third-or-later term can lie in ([224,446]). Every point in this interval is therefore either a start or a second term. Let:
- (s_M) be the number of starts in ([224,446]);
- (s_H) be the number of starts in ([447,500]);
- (t) be the number of second terms in ([224,446]).

Disjointness and exact coverage give
[
t+s_M=223,\
s_M+s_H=152.
]
Since ([447,500]) contains only 54 integers, (0\le s_H\le54). Therefore
[
\boxed{71\le t=71+s_H\le125.}
]

All four low rows contribute second terms in ([225,444]). Rows with (d\ge446) have second term at least 447. Thus the remaining contribution to (t) comes from middle rows with (223\le d\le445): exactly 67–121 of those rows must have their second term in ([224,446]).

Equivalently, the second terms in ([224,446]) form the complement of the starts in that interval. They define a partial matching from starts in ([1,223]) to points in ([224,446]), with distinct differences (d=y-a); four differences come from the selected low moduli (201\ldots222), and 67–121 come from middle moduli (223\ldots445). This is a necessary matching reduction, not a sufficient construction.

## Length-budget consistency

For (1\le a\le d), a row with (223\le d\le500) has length either
[
\left\lfloor\frac{2000}{d}\right\rfloor
\quad\text{or}\quad
\left\lceil\frac{2000}{d}\right\rceil.
]
The floor sum is
[
\begin{aligned}
\sum_{d=223}^{500}\left\lfloor\frac{2000}{d}\right\rfloor
&=28(8)+35(7)+48(6)+66(5)+101(4)\\
&=1491.
\end{aligned}
]
The four low rows contribute 36 points and the 93 high four-term rows contribute 372. The minimum total is therefore 1899, so exactly
[
2000-(36+1491+372)=\boxed{101}
]
middle rows must take the longer of their two possible lengths.

Any H93 model with only 100 such long middle rows is one point short and cannot represent a partition of ([1,2000]). This budget must be checked before interpreting LP, modular, or exact-cover results.

## Reproducibility and status

- Lean arithmetic lemmas: [H93StartLayers.lean](../sims/H93StartLayers.lean).
- Finite phase checks: [verify_h93_start_layers.py](../sims/verify_h93_start_layers.py).
- Exact-cover search: [solve_h93_cpsat.py](../sims/solve_h93_cpsat.py), with an independent [candidate verifier](../sims/verify_h93_solution.py). The CI search is bounded; a feasible candidate must still be independently reviewed, and an infeasibility status is not by itself a mathematical impossibility proof.

These are structural reductions only. The H93 exact-cover problem remains unresolved; no complete partition or impossibility proof is claimed.
