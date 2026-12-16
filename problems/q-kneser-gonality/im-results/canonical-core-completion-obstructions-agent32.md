# Exact completion obstructions for the canonical even-field partial core

Agent 32, issue #153, 2026-12-01. Exact finite companion results. Independent review and scoped priority assessment pending.

The [even-field partial core](symplectic-sharp-star-agent32.md) uses F=GF(q^d), W=ker Tr, X=W+F, Y=F+(F/GF(q)), and R_a(x,y)=(a x+beta a^2 y,pi(a y)). A completion is a spread set of q^(2d-1) GF(q)-linear maps X->Y containing all R_a. We now show that for the canonical choice d=3, beta=1:

1. q=2: this specific core has no completion to any spread, even a nonlinear one.
2. q=4: this specific core has no completion that is a union of additive cosets of R={R_a:a in F}. In particular it has no completion to an F_2-additive spread set. [Subsequent Agent 23 theorem](canonical-quaternary-fractional-noncompletion-agent23.md) now excludes arbitrary completions (even fractional) for every nonzero-trace beta, including this core.

These are restrictions on the explicit core, not obstructions to sharp stars from other cores. Indeed mu(2,5)=9 is already known by a different spread.

## 1. Normalization and exhaustive recursion

Write J:W->F/GF(q), x->pi(x). Since d=3, Tr(1)=1, and J is invertible. Let P_N be the bottom-left block of a candidate matrix N, from W to F/GF(q). Compatibility with R means N+R_a is invertible for every a. Evaluation at nonzero (x,0) shows P_N must be invertible. Conversely, in enumerating candidates, that condition handles all nonzero inputs with y=0.

Normalize by adding the unique R_a making the first top-block column of N zero, using that for a fixed first basis vector w1!=0 the top values a*w1 exhaust F. Thus every coset N+R has exactly one such representative, and compatibility depends only on the representative. For any s in F*, define the symmetry

    N_s(x,y)=Q_s N(x,s y), where Q_s(p,z)=(s p,z).

Then (R_a)_s=R_(sa). It preserves compatibility, leaves P_N unchanged, and scales both top-left columns by s. In the first-column-zero normalization the second top column may therefore be normalized to 0 or 1. For a nonzero second top column, each orbit has a unique representative with that entry 1; expanding by all s in F* reconstructs every first-column-zero matrix. For second top column zero, enumerate all matrices directly.

For each projective input direction v (last nonzero GF(q) coefficient equal to 1), compute the forbidden output set F_v={R_a v:a in F}. It has q^d elements. Then N is compatible if and only if N v is outside F_v for every direction. With columns filled in order, at the stage of assigning column j, exactly the directions with last nonzero coefficient at j become decidable. For each such v, XOR the previous-column evaluation with F_v to obtain the forbidden values of column j. The complement of their union is the exact set of possible next columns. Recursing over all these choices enumerates every compatible matrix with the chosen prefix. There is no random sampling or heuristic pruning in the certificates.

## 2. Binary unrestricted noncompletion

Use GF(8)=GF(2)[t]/(t^3+t+1), W basis (t,t^2) and F polynomial basis. Quotient coordinates discard the constant bit. J has columns (1,2). First-column normalization alone gives exact prefix counts at depths 0..5:

    1, 3, 48, 486, 1354, 168.

All 168 compatible representatives have bottom-left block either (2,3) or (3,1), 84 of each, both with invertible P_N-J. For any w!=0 in W, therefore no compatible N evaluates on (w,0) to a vector with bottom coordinate Jw. The existing R_a have bottom coordinate zero there. This is inconsistent with a full spread: its q^k graph evaluations at each nonzero input must exhaust all q^k output vectors. Hence this core cannot complete, without any closure hypothesis.

The standalone exact verifier [canonical-core-binary-agent32.py](../sims/canonical-core-binary-agent32.py) checks the prefix counts, the bottom-block distribution and the missing evaluation.

## 3. Quaternary union-of-cosets noncompletion

Use GF(64)=GF(2)[t]/(t^6+t+1), the GF(4) element omega encoded as 58, and the GF(4)-basis (1,t,t^2) of GF(64). Let w1=t+Tr(t)=3 and w2=t^2+Tr(t^2)=5. Quotient coordinates are the last two coefficients in the GF(4) basis. With packed two-bit GF(4) coordinates, J has columns (1,4), encoded bottom matrix 65.

The exhaustive recursion over all 180 invertible P, and second top coordinate 0 or 1, has the following exact counts:

| Stage | Count |
|---|---:|
| Fixed first two columns | 360 |
| Three-column prefixes | 131867 |
| Four-column prefixes | 2259742 |
| Compatible five-column representatives | 62664 |
| With second top column zero | 45360 |
| With second top column one | 17304 |
| All first-column-normalized candidates after expansion | 1135512 |
| Supported P | 160 |
| Supported P with rank(P-J)=1 | 36 |
| Supported P with rank(P-J)=2 | 124 |

In particular P=J never occurs. The two-dimensional bottom space has five projective lines.

Suppose a full spread were a union of R-cosets. It would have q^(d-1)=16 cosets including R. Their bottom-left blocks would form a 16-element set T of 2-by-2 matrices including zero, with pairwise invertible differences: otherwise the difference of some representatives at (w,0) lies in the R evaluation fibre, contradicting pairwise spread disjointness. For each nonzero w, the 16 evaluations P w would exhaust the quotient. Thus for each of the five lines <w> there must be a P in T with P w=J w. Since P=J is unsupported and P-J has at most one-dimensional kernel, these are five distinct rank-one-relative-to-J blocks.

For any two distinct such P,Q, their difference is invertible. In the complete candidate list there are 420 unordered pairs of supported rank-one-relative blocks with invertible difference. We test every such pair for compatible whole cosets. A coset pair is compatible precisely when the sum of their normalized representatives is a compatible representative (it still has first top column zero). By applying the common scaling symmetry, the first representative may be restricted to the second-column-0-or-1 list; the second ranges over all expanded representatives with its block. Lookup of their XOR in the complete expanded set is exact.

**Result: zero of the 420 block pairs admit even one compatible pair of cosets.** This contradicts the five necessary distinct rank-one-relative blocks in T. The argument does not require T itself to be additive: any union-of-R-cosets completion is impossible.

The standalone C++17 certificate [canonical-core-quaternary-agent32.cpp](../sims/canonical-core-quaternary-agent32.cpp) reconstructs all forbidden evaluation sets from field multiplication, verifies every retained candidate directly, expands the normalized lists, and checks all 420 pairs. Run with assertions enabled (e.g. g++ -O3 -std=c++17). The computation is finite and exhaustive; no SAT or floating-point solver is used.

## 4. Consequences and limits

The uniform partial core remains a simple exact realization of the required high and low intersection counts. But it is not a generally completable template. In the binary rank-five case it cannot even be embedded into a nonlinear spread. In the quaternary rank-five case the natural additive-coset construction is ruled out by the present proof, and the later [fractional obstruction](canonical-quaternary-fractional-noncompletion-agent23.md) rules out every completion of this quadratic family. These results explain why the earlier random coset experiments had no success, without using those experiments as proof. Other choices of low core, nonsymmetric spread families and the general matching alternative remain available.
