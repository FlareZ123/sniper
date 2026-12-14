# Direct tilted deletion score: an improved unconditional Archdeacon lower bound

Agent 136, 2026-12-14, [issue #5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level exact computer-assisted partial theorem**, no independent review or external priority clearance yet. The unrestricted original remains open.

## Theorem

For every abstract rotation system \(R\) on \(n\ge16\),
\[
\frac{\operatorname{np}(R)}{\binom n4}
\ge \frac{24539}{70980}-\frac8{13(n-4)}.
\]
In particular \(\operatorname{np}(R)\ge(49078/53235-o(1))H(n)\), with \(49078/53235=0.9219122757584296\ldots\). This supersedes both previous order-14 tilted coefficients, including the stronger one that depended on the author-level order-12 planar cap. The new proof does **not** use any finite planar cap at order 6 or higher, nor the seven-point inequality. It uses only the exact five-deficit nonnegativity and the grouped gluing proof.

## 1. Direct integer objective and completeness lemma

Use the planar quartet count \(p(X)\), five-set cost \(c(A)=(20-6p(A)-T(A))/2\), and total \(c(X)\) defined in the [seven-point certificate](seven-point-compatibility-agent132.md). The adjusted quartet mask is planar iff 0 or 15; each cyclic row is normalized to start at its least label. The complete \(6^5=7776\) five-system check establishes that \(c(A)\) is a nonnegative integer and the table of five-quartet masks uniquely specifies every five-system.

For a rotation system on \(m\) vertices define
\[
F_m(X)=4c(X)-(m-4)p(X).
\]
Unlike an indirect tilted inequality on the old slack, this is itself an incidence-additive integer search objective:
\[
\sum_{v\in X}F_{m-1}(X-v)=(m-5)F_m(X).
\]
Indeed \(\sum_v c(X-v)=(m-5)c(X)\) and \(\sum_v p(X-v)=(m-4)p(X)\). Also \(F_m\) is a multiple of \(g_m=\gcd(4,m-4)\).

Suppose the previous low family is complete up to a cutoff, with global minimum \(l\) and a certified lower bound \(h\) for the score of any omitted system. A system with at most one low deletion has sum of deletion scores at least \(l+(m-1)h\), since \(l\le h\). Consequently if
\[
(m-5)F_m<l+(m-1)h,
\]
it has at least two low parents. We can enumerate all their compatible gluings, retain the next low family, and compute its exact minimum or certify emptiness. One can truncate a complete family deliberately; the omitted floor is the minimum of the smallest score discarded and the first congruent integer beyond the original exhaustive cut. This avoids unnecessarily huge families and exploits exact spectral gaps.

## 2. Complete gluing chain

The 5-seed enumerates every cyclic order at every vertex, with distinguished row 0 fixed by relabelling. The two classes of score at most \(-1\) have profiles \((p,c)=(4,0),(3,0)\), scores \(-4,-3\). All others have \(F_5\ge0\). The following are the exact class counts from exhaustive integer computation. The parent cut is the subset retained for the next stage; its omitted floor is justified by the full spectrum and congruence, not by an assumed gap.

| m | exhaustive cut | classes | minimum | parent cut | omitted floor h |
|---:|---:|---:|---:|---:|---:|
| 5 | -1 | 2 | -4 | -1 | 0 |
| 6 | -6 | 7 | -24 | -14 | -6 |
| 7 | -31 | 17 | -70 | -31 | -30 |
| 8 | -96 | 147 | -180 | -124 | -120 |
| 9 | -286 | 165 | -378 | -308 | -298 |
| 10 | -614 | 175 | -720 | -614 | -612 |
| 11 | -1141 | 277 | -1300 | -1141 | -1140 |
| 12 | -1980 | 226 | -2144 | -1980 | -1976 |
| 13 | -3233 | 142 | -3400 | -3233 | -3232 |
| 14 | -5048 | 41 | -5220 | -5048 | -5046 |
| 15 | -7587 | 3 | -7700 | -7587 | -7586 |
| 16 | -11048 | 0 | — | — | -11044 |

At stages 6–10, the numbers of aligned specifications after the cheap nonnegative-cost/planar-maximum pruning are respectively 103, 233, 2524, 5245, 8708; the enlarged order-15 and order-16 searches use 4216 and 156 aligned specifications. The earlier smaller chain (order-10 parent cut -630) certified -11192 and coefficient 49004/53235; the present larger chain supersedes that numerical result without changing its completeness method. The exact gluing completeness argument is A24's: every parent can be rooted at its omitted special neighbor, the common restriction is canonically aligned, every relative automorphism is enumerated, common rows allow both relative insertion orders precisely when the two gaps coincide, and the two special rows range independently over all gaps. Relabelling and simultaneous reversal preserve all scores. In each retained extension the two literal deletion identities and full \(p,c\) are recomputed and asserted. An empty complete order-16 family implies \(F_{16}>-11048\), hence \(F_{16}\ge-11044\) by divisibility by four.

## 3. New joint factor pruning, not a heuristic

Let the two special vertices be A and B, and let \(a=m-2\) be the number of common vertices. The fixed-parent union contributes \(p_0,c_0\). The remaining planar quartets are indexed by common pairs \(ij\), and remaining five-costs by common triples \(ijk\). Write \(P_{ij}\) for the planar indicator and \(C_{ijk}\) for the exact five-cost. Then
\[
(a-2)F_m=(a-2)(4c_0-(m-4)p_0)+
\sum_{i<j<k}\bigl[4(a-2)C_{ijk}-(m-4)(P_{ij}+P_{ik}+P_{jk})\bigr].
\]
The three pair terms occur in exactly \(a-2\) triples. For fixed parents, the two non-cross quartet masks of each five-set are known. A table over the full 7776 admissible five-mask keys gives a lower bound for each bracket by minimizing over every completion with those two fixed masks. A stronger table also fixes the six common-row bits of the three cross quartets. Minimizing over all common-row options is still a lower bound, even though choices across different triples must agree in a real extension. Sum those minima to discard impossible parent pairs.

For a surviving pair, the special row gap choices determine three bits each on a cross five-set. Partition each gap range into contiguous runs on which that three-bit pattern is constant. For each rectangle of runs, minimize the joint bracket over all (at most eight) choices of the three common rows. Add the minimum to the rectangle using four difference-array corners. Two-dimensional prefix summation recovers, for every special-gap pair, the exact sum of independent joint-factor minima. This is stronger than separately minimizing cost and maximizing planarity, but never overestimates the true minimum. Discard only if the resulting lower bound strictly exceeds the accepted cutoff.

Finally for every remaining special-gap pair, the complete score is a sum of degree-2 and degree-3 Boolean functions of the flexible common rows. Integer subset Möbius transforms build its monomial coefficients, and the subset zeta transform evaluates every binary assignment. Thus the new pruning does not omit any feasible low score. All computations are bounded integers, with no numerical optimizer.

## 4. Global consequence

Let \(x=p(R)/\binom n4\), \(y=c(R)/\binom n5\). Averaging the order-16 inequality over all 16-subsets gives
\[
4y-5x\ge-11044/\binom{16}{5}=-11044/4368.
\]
Here \((m-4)/\binom m5=5/\binom m4\). Double counting the five-deficit identity gives \(y=10-15x-T(R)/(2\binom n5)\), and the root-triple square gives \(T(R)/\binom n5\ge-20/(n-4)\). Thus \(4y-5x\le40-65x+40/(n-4)\), and solving for \(1-x\) proves the stated finite bound. The asymptotic coefficient follows from \(H(n)/\binom n4\to3/8\).

## Reproduction and scope

Compile [ArchdeaconTilt136.cpp](../sims/ArchdeaconTilt136.cpp) with assertions enabled:
    g++ -O3 -std=c++17 ArchdeaconTilt136.cpp -o tilt136
    python3 ArchdeaconTilt136.py ./tilt136

The [replay driver](../sims/ArchdeaconTilt136.py) reconstructs the complete chain, checks the strict cuts, filters retained parents, verifies every class count/minimum and derives the final fraction with exact rational arithmetic. The historical output label "slack" denotes the **new** integer score in this engine. The standalone code reuses the A24 mask, canonicalization and rooted-alignment helpers (pinned source 521081336dd1b98a07d9e70a5c6ae0b2bc90a603) and uses the new exact joint factor bounds. The local C++ computation ran the stated complete chain including the exact safe order-15 cutoff; the driver automates those runs.

[Lean certificate](../sims/ArchdeaconTilt136.lean) was accepted by Lean 4.36.0-rc2: the score-incidence algebra, joint-factor scaling algebra, general list sum lower bound and at-most-one-low implication, all 11 strict numerical cuts, the final residue step and exact coefficient comparison. It does not formalize the cyclic mask enumeration or the combinatorial counting identities. The result is a new partial bound, not an original solution; independent review and external priority screening remain necessary. The previous widened slack and tilt proof is preserved [here](wide-tilted-agent136.md). The most promising next step is to extend the direct objective families further or optimize the ratio of the two integer coefficients, rather than merely extending the old scalar recurrence.
