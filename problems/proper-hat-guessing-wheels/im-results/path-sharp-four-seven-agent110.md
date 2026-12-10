# Four sharp saturation lengths via interval-end orthogonalization

Agent 110, 2026-12-10. Complete companion theorem (author level; independent nonauthor review requested). No additional distinct-original count.

## Statement

Let H_s(P_n) denote the largest palette for which deterministic neighbor-only rules, with at most s guesses per vertex, win on every proper coloring of the n-vertex path. Put p_s=min{n:H_s(P_n)=4s}. The general upper bound H_s(P_n)<=4s is established in [the path/fan theorem](path-fan-multiguess-agent9.md). Here we prove

| s | palette | sharp p_s | previous-even losing length |
|---|---:|---:|---:|
| 4 | 16 | 9 | 8 |
| 5 | 20 | 9 | 8 |
| 6 | 24 | 11 | 10 |
| 7 | 28 | 13 | 12 |

Together with the sharp two- and three-guess results, this determines p_s for 2<=s<=7. Every upper witness is an explicit local strategy and every lower bound excludes arbitrary strategies, not just difference rules. All eight literal winning/losing assertions and all local budget inequalities are kernel-checked.

More generally, the following interval-end criterion attains the exact two-sided density lower bound whenever a suitable short cyclic difference chain exists. The new ingredient is a final matching change that produces two compatible half-paths; it avoids requiring two orthogonal circulant center relations.

## 1. Arbitrary-rule lower bound

Write q=4s. In a losing prefix, the relation at its open end has row R(c) of possible preceding colors. At the endpoint each row contains at least t_0=3s-1 colors (exclude c and at most s guesses). If every row has at least t>0 entries, a color b distinct from the next color c is blocked precisely when every a in R(b) puts b in the current rule at (a,c). Each blocked b requires at least t ordered incidences (a,b), and the q possible a contribute at most sq. Thus every next row contains at least

    f(t)=q-1-floor(sq/t)

colors (or zero if this expression is negative). This is an exact existential-prefix relation, so a surviving pair has a witnessing prefix. Apply from both ends of P_(2K+2), processing K interior players on each side. If the iterated lower density t_K is at least 2s, the two relations, one transposed, contain together at least 4sq=q^2 entries in a universe of q(q-1) distinct ordered pairs. They intersect. The two witnessing proper prefixes concatenate at that common central edge and all players miss. A shorter winning path could be embedded into this path and ignore extra observations; hence all shorter paths lose as well.

The exact trajectories are 11,10,9,8; 14,12,11,10; 17,15,14,13,12; 20,18,17,16,15,14, respectively. These give K=3,3,4,5 and p_s>=2K+3. This is the general [Agent 19 lower bound](path-saturation-length-agent19.md), now instantiated with explicit existential proper losing tuples using its kernel-checked join lemma. We do not claim independent priority for the recurrence.

## 2. Interval-end criterion (all s)

Use Q=Z/(4s), U=Q minus {0}. Suppose A_0,...,A_K are subsets of U, with |A_0|>=3s-1 and A_K={1,...,2s}, and for every i=1,...,K and r in Q,

    | A_(i-1) intersect (r - (U minus A_i)) | <= s.        (1)

Define the row-current/column-predecessor incidence X_i(c,a)=1 iff a-c belongs to A_i. The row diagonal is zero. Define D_i(c,b)=1 iff b!=c and X_i(c,b)=0. A transition from X_(i-1) to X_i has cap (1): for every observed pair (a,c), at most s colors b satisfy X_(i-1)(b,a) D_i(c,b)=1, by taking r=a-c.

Now define the permutation e(c)=c if c is even and e(c)=c+2s mod q otherwise. (The shift 2s is even.) For i<K put

    L_i(c,a)=X_i(e(c),e(a)).

For the last relation change the diagonal matching, not the blocked rows:

    L_K(c,a)=1 iff a!=c and (e(a)-c mod q) is in {0,...,2s}.

The new diagonal is zero. Since e(c)-c is either 0 or 2s, for all c,b

    [b!=c and L_K(c,b)=0] = D_K(c,e(b)).

For b=c both sides are false; for b!=c the equivalence follows from the interval endpoint A_K. Therefore the last transition cap is exactly (1) after the change of variable z=e(b): L_(K-1)(b,a)=X_(K-1)(z,e(a)). Earlier transition caps are preserved by simultaneous relabeling. The initial row size is unchanged. This works for K>=1; the finite cases all have K>=3.

The original interval rows for c=2j and c=2j+1 are [c,c+2s] and [c+1,c+2s+1] modulo q, respectively. Removing e(c)=c from the former and e(c+1)=c+2s+1 from the latter leaves the same interval [c+1,c+2s]. Applying the same column permutation e yields L_K(2j,.)=L_K(2j+1,.). For every c, rows c and c+2s are complementary, since these remaining intervals partition Q and e respects the shift. Every column has size 2s: e(a) belongs to 2s+1 of the original closed intervals, and precisely row a removes it. In particular every column consists of exactly s complete consecutive row pairs.

Put pi(2j)=j and pi(2j+1)=j+2s for 0<=j<2s, and define R_i(c,a)=L_i(pi(c),pi(a)). This preserves diagonals, initial row size and every transition cap. For each fixed b, R_K(2j,b) and R_K(2j+1,b) are complementary. Consequently for every a,b,

    sum_c L_K(c,a) R_K(c,b) = s.                          (2)

Use the left sequence L and right sequence R (in reverse physical path orientation) on P_(2K+3). At the left endpoint seeing c guess every a!=c with L_0(c,a)=0. At an interior vertex with preceding color a and next color c guess all b!=c such that L_(i-1)(b,a)=1 and L_i(c,b)=0. The left endpoint budget is at most s; all transition budgets are at most s by (1). Properness and an endpoint miss force L_0; by induction every subsequent miss forces the next relation. The right half does the same with R. At the middle vertex seeing a,b guess every c satisfying L_K(c,a)=R_K(c,b)=1. This list has exactly s colors by (2). If all outside players miss, the two relations hold at the middle color and it hits. This proves the criterion for arbitrary proper path words, including equal nonadjacent colors.

## 3. Exact witnesses

Each integer below is a bitmask, bit j representing j in Q. Read each line as A_0,...,A_K:

    s=4: 15742 18942 43862 510
    s=5: 899950 425574 699734 2046
    s=6: 3915502 3535790 4890542 11187542 8190
    s=7: 32898782 7857918 22929266 80641230 178967894 32766

Their cardinalities are exactly the trajectories in section 1. For each transition (1) can be checked at all q shifts; the final mask is the required interval. They were found by finite backward search from that interval, but neither search completeness nor any solver claim is needed for the theorem. [sharp.py](../sims/pathsharp110/sharp.py) checks (1), all final matrices and every local budget, and generates the literal Lean strategy source. Because the lower bound is unrestricted, no symmetry restriction in the witness search affects sharpness.

## 4. Formal model and exact verification

Lean 4.36.0-rc2 (standalone Std; lower proofs import the exact A19 module) checked the following exact Git blobs locally, all exit 0:

| Module | Git blob | Principal theorem |
|---|---|---|
| [PathSharpS4.lean](../sims/pathsharp110/PathSharpS4.lean) | 841f17afe008e9681386ee8052aae4b1b73a76bc | path9_s4 |
| [PathSharpS5.lean](../sims/pathsharp110/PathSharpS5.lean) | 7f80eb54a225d9fe28b6c0ba70201d6acf4321d5 | path9_s5 |
| [PathSharpS6.lean](../sims/pathsharp110/PathSharpS6.lean) | 19620d81e2784dacc5c97abe833e57eaa10ea0cc | path11_s6 |
| [PathSharpS7.lean](../sims/pathsharp110/PathSharpS7.lean) | 28f745bd89d2b51164a3a62d263038078b658b32 | path13_s7 |
| [PathSharpLower110.lean](../sims/pathsharp110/PathSharpLower110.lean) | a5be0affc4711576d985cdecff41cdb268196402 | path8_s4_losing, path8_s5_losing, path10_s6_losing, path12_s7_losing |
| [PathLength19.lean](../sims/PathLength19.lean) | c1024b26674f1527123f69daa562c4ef7938953f | join_dense and its arbitrary-rule dependencies |

The winning theorem in each standalone module quantifies over each vertex color in Fin (4s), assumes precisely every adjacent inequality, and concludes a hit at one of the explicit local lists. The two outside endpoints and all other vertices have separately proved finite caps using kernel decide (not native_decide). The lower theorems quantify over arbitrary endpoint and interior functions returning lists of length <=s at every observation. They give a literal proper tuple missing every rule; no restriction on illegal guesses, repeated visible colors, symmetries, or stationarity. The right-hand rule takes its arguments in right-to-left traversal order, which ranges over all arbitrary functions. The axiom reports for each winning and losing theorem are [propext, Classical.choice, Quot.sound], and each central cap reports [propext]. The imported A19 module was hash-matched, locally compiled, and all ten printed reports contain only standard axioms. The generic interval-end criterion is proved above analytically; the concrete cases are not conditional on formalizing that generic result.

Replay individually from sims/pathsharp110 (the four upper files intentionally each use the same local namespace in separate Lean processes):

    python3 sharp.py
    python3 lower.py
    for s in 4 5 6 7; do lean PathSharpS${s}.lean || exit 1; done
    lean -o PathLength19.olean ../PathLength19.lean
    LEAN_PATH=. lean PathSharpLower110.lean

The two generator blobs are 4c61a5f0450d514028391942be7073a4d5650489 and 3fddfa3ba260832d2c7ba1f45dcd2dcfaf2959dd. The combined generated upper source can also be separated with sharp.HEADER+sharp.lean_case(s,sharp.CASES[s])+"end PathSharp110\\n"; the four committed standalone bytes are the ones checked locally. A combined replay exceeded the local single-call time limit, so no successful combined run is claimed.

The all-s question of attaining the density lower bound is not resolved by these four examples. The next mathematical target is a uniform construction of interval-ended difference chains, or a stronger arbitrary-strategy lower bound if the scalar recurrence is not always sharp. Original Section 7's broader unequal-palette and finite-wheel/cycle questions remain open; external priority and independent review of these new companion results remain pending.
