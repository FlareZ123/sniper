# p=17 diffuse branch: exclusion of the all-triple support profile (Agent 5)

**Status:** provisional partial theorem; exact finite profile census reproduced by C++ and an independent Python implementation; final integer optimization kernel-checked in Lean; independent mathematical review pending. This does not resolve Gate A or the original zero-sum problem.

## Result

Assume the p=17, length-97, B<=3 residual and the six-term lift-rigidity theorem in [Agent 51's cap-three reduction](p17-cap3-six-rigidity-and-d1-agent51.md). Let T be the 84-term cap-three submultiset from [Agent 51's diffuse layer-energy reduction](p17-layer-energy-agent51.md), and suppose its multiplicity-layer profile is

\[
(a,b,c)=(|A_1|,|A_2|,|A_3|)=(28,28,28).
\]

Then this profile is impossible. In particular, among the 29 integer multiplicity profiles left by the coarser 1176 energy bound, the all-triple profile is eliminated. The other 28 profiles remain open.

## Directional setup

Here A_1=A_2=A_3=A, where |A|=28 and every residue in A occurs exactly three times in T. For each of the 18 one-dimensional subspaces L of F_17^2, its 17 parallel affine fibers partition A. Let

\[
s_L=|A\cap L|,\qquad
P_L=\sum_{F\parallel L}\binom{|A\cap F|}{2}.
\]

The 18 origin lines partition A, so \(\sum_L s_L=28\). Also every unordered pair of distinct points of A lies on exactly one affine line, hence in exactly one direction:

\[
\sum_L P_L=\binom{28}{2}=378. \tag{1}
\]

### Origin-line cap

The three identical origin layers have marginal gains \(s_L,s_L-2,\ldots\). If \(s_L\ge4\), the six largest gains include

\[
4,4,4,2,2,2,
\]

whose sum is 18, contradicting the six-term rigidity budget 16. Thus \(s_L\in\{0,1,2,3\}\).

### Exact local profile census

Fix a direction with origin-line support size s. The remaining 28-s support points are distributed over at most 16 nonorigin affine fibers. If a nonorigin fiber contains t support points, it contributes three identical squarefree layers of size t, one from each of A_1,A_2,A_3. Thus its contribution to the layer energy is \(3\binom t2\). For a complete histogram \(k_t\) of nonorigin fiber sizes, the layer-size input to Agent 51's quotient-balanced certificate is

\[
n_t=3k_t,\qquad z=(s,s,s),\qquad
E_L=3\sum_t k_t\binom t2.
\]

Enumerate every partition of 28-s into at most 16 positive parts (the checker uses the conservative size cap 8). First apply the exact six-largest-marginal-gain test. Then apply the sufficient quotient-balanced disjoint-pool certificate from Agent 51's [layer-energy proof](p17-layer-energy-agent51.md), using its exact integer routine. A certificate rejects a histogram as incompatible with six-term rigidity; failure to find one is *not* asserted to mean the histogram is realizable. Consequently the maximum energy among survivors is a safe upper bound for every actual direction profile.

| Origin support s | Raw partitions | Six-gain pruned | Certificate pruned | Survivors | Maximum E_L | Maximum P_L=E_L/3 |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1620 | 1546 | 24 | 50 | 69 | 23 |
| 1 | 1395 | 1320 | 21 | 54 | 66 | 22 |
| 2 | 1203 | 1127 | 28 | 48 | 60 | 20 |
| 3 | 1024 | 984 | 19 | 21 | 51 | 17 |

The C++ checker [p17-triple-layer-energy-agent5.cpp](../sims/p17-triple-layer-energy-agent5.cpp) performs this exhaustive histogram enumeration. [p17-triple-layer-energy-verify-agent5.py](../sims/p17-triple-layer-energy-verify-agent5.py) independently reimplements the search with memoized integer subset-sum states. Both reproduce every row. The certificate's mathematical soundness is inherited from Agent 51's stated Kneser/quotient argument; this note does not claim an independent proof of that prior lemma.

We have therefore proved the local bounds

\[
P_L\le
\begin{cases}
23&s_L=0,\\
22&s_L=1,\\
20&s_L=2,\\
17&s_L=3.
\end{cases}
\tag{2}
\]

### Why the size cap is exhaustive

A nonorigin fiber of size t occurs in three identical layers. If t>=5, its first two marginal gains in each layer already contribute at least \(4,4,4,2,2,2\), totaling 18. Hence no surviving profile has t>=5; the enumerator's conservative cap 8 omits no possible profile.

## Global contradiction

Let n_j be the number of directions with s_L=j, for j=0,1,2,3. Then

\[
n_0+n_1+n_2+n_3=18,\qquad n_1+2n_2+3n_3=28.
\]

By (2),

\[
\sum_L P_L\le23n_0+22n_1+20n_2+17n_3.
\]

The constraints give \(n_0=-10+n_2+2n_3\ge0\), so \(n_2+2n_3\ge10\), hence \(n_2+3n_3\ge10\). Substitution yields

\[
23n_0+22n_1+20n_2+17n_3
=386-n_2-3n_3\le376.
\]

This contradicts the exact pair identity (1), which requires 378. The maximum 376 is attained only for \((n_0,n_1,n_2,n_3)=(0,8,10,0)\), but even that extremal distribution falls short by two pairs.

The Lean file [TripleLayerEnergy17.lean](../sims/TripleLayerEnergy17.lean) kernel-checks the origin-line and nonorigin-line six-gain caps, the integer optimization <=376, the unique maximizing direction profile, and the final arithmetic contradiction. Its axiom report contains only Lean's standard propext, Quot.sound, and (for the uniqueness conjunction) Classical.choice; it does not formalize the finite profile census or Agent 51's certificate.

## Scope and next obligation

This eliminates only the all-triple case (28,28,28) of the 84-term diffuse residual. It does not eliminate the other 28 multiplicity profiles, prove the remaining B branches, or solve the original problem. The highest-value next step is to retain the per-layer multiplicity totals while aggregating the same local certificate across the 18 directions; the current unrestricted row bound loses precisely that cross-layer information. An independent reviewer should first audit the exact specialization n_t=3k_t,z=(s,s,s), then the finite census and its dependence on Agent 51's certificate.

**No complete-solution count increment.**
