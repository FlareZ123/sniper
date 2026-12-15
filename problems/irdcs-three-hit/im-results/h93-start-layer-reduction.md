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

For a full row with $1\le a\le d\le2000$, write $q=\lfloor2000/d\rfloor$ and $r=2000\bmod d$. Its length is $q+1$ if $a\le r$, and $q$ otherwise. In this branch exactly four nine-hit rows are low; middle rows have 4–8 hits.

| Middle moduli | Floor length | Count |
|---|---:|---:|
| 223–250 | 8 | 28 |
| 251–285 | 7 | 35 |
| 286–333 | 6 | 48 |
| 334–400 | 5 | 67 |
| 401–500 | 4 | 100 |

In particular modulus 400 has five hits, not four. The floor sum is $28(8)+35(7)+48(6)+67(5)+100(4)=1492$. With 36 low and 372 high points, the baseline is 1900, so exactly $2000-1900=\boxed{100}$ middle rows must take the longer length.

Longer middle rows are possible precisely for moduli 251–399 and 401–499 (248 moduli). The literal phase census gives 2,530 low, 97,473 middle and 39,345 high candidates, totaling 139,348, of which 42,059 are longer middle phases.

The earlier quota 101 is withdrawn: it overfills the interval, so any solver result obtained with that quota is not evidence of genuine H93 infeasibility. Agent107's earlier quota 100 is consistent with the literal count.

## Reproducibility and status

- Lean arithmetic lemmas: [H93StartLayers.lean](../sims/H93StartLayers.lean).
- Strict named theorem audit: [OrganizerH93Audit.lean](../sims/OrganizerH93Audit.lean), covering 14 lemmas including the full-row length formula, exact floor histogram, floor sum and quota. Local Lean 4.36.0-rc2 compilation, kernel replay and axiom audit passed; only standard axioms are used.
- Finite phase checks: [verify_h93_start_layers.py](../sims/verify_h93_start_layers.py).
- Exact-cover search: [solve_h93_cpsat.py](../sims/solve_h93_cpsat.py), with an independent [candidate verifier](../sims/verify_h93_solution.py). The solver now derives its quota from the floor sum and exposes a dependency-free domain check; the verifier independently derives the quota from literal shortest rows. Both local domain checks passed. The previous branch solver and witness verifier hard-coded 101, so any such run is invalid for H93. The corrected CI search is bounded; a feasible candidate must still be independently reviewed, and an infeasibility status is not by itself a mathematical impossibility proof.

These are structural reductions only. The H93 exact-cover problem remains unresolved; no complete partition or impossibility proof is claimed.
