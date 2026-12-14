# Olson additive-basis boundary: \(C_5\oplus C_{245}\)

**Status:** active open problem. Unconditional structural reduction, all one- and two-large-length-direction cases and exactly two occupied directions are closed; the complete original is not solved.

## Exact target

For a finite abelian group \(G\), let \(c_0(G)\) be the least integer \(t\) such that every regular sequence \(S\) over \(G\), with \(|S|\ge t\), is an additive basis (its nonempty subsequence sums cover \(G\)). Regular means \(|S_H|\le |H|-1\) for every proper subgroup \(H<G\).

Determine
\[
\boxed{c_0(C_5\oplus C_{245})\stackrel{?}=252.}
\]
Here \(|G|=1225\), its smallest prime divisor is 5, and the standard lower-bound construction gives
\[
c_0(C_5\oplus C_{5n})\ge 5n+2\cdot5-3;
\quad n=49\implies c_0(G)\ge252.
\]
The unresolved obligation is the upper bound: prove every regular sequence of length 252 in this group is an additive basis, or exhibit a regular nonbasis of that length.

## Source and open-status evidence

Weidong Gao and Hanbin Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), especially Conjecture 1.1, the definition of \(m(G)\) in (1.1), Corollary 1.6, and Sections 7–8: https://arxiv.org/abs/2610.37136.

Their Conjecture 1.1 is \(c_0(G)=m(G)\), with
\[
m(C_p\oplus C_{pn})=pn+2p-3\quad(n\ge2).
\]
Their abstract and Corollary 1.6 state that the remaining possible exceptions are precisely groups \(C_p\oplus C_{pn}\) with \(p\ge5\). Their Theorems 1.3–1.5 settle other rank-two families, while Theorem 1.7 settles the boundary family for \(p=3\). The instance \(C_5\oplus C_{245}\) is not among those settled cases: \(n=49\) is not prime (so it is not the special rank-two case in Theorems 1.3–1.4), and the group does not meet the \(a\ge2\) hypothesis in Theorem 1.5. The source therefore explicitly leaves this target unresolved as of its v1 dated 27 October 2026. A current search for the exact group and boundary family found no later resolution; recheck literature before promoting any candidate.

## Quotient reduction and established partial result

Set
\[
K=5G=\langle(0,5)\rangle\cong C_{49},\qquad
V=G/K\cong\mathbb F_5^2.
\]
The six one-dimensional subspaces of \(V\) have representatives
\[
v_0=(1,0),\ v_1=(0,1),\ v_2=(1,1),\ v_3=(1,2),\
v_4=(1,3),\ v_5=(1,4).
\]
These are pairwise nonparallel. The p=5 case lies in the range \(n\ge2p-1\) treated by Gao–Zhang's Section 7. Their Lemma 7.2 gives \(z=|S_K|\le p-3=2\) for a hypothetical regular nonbasis \(S\) of the critical length.

**Finite six-direction covering lemma (exact and sharp).** For nonempty subsets \(A_i\subseteq\mathbb F_5\), define
\[
A_0v_0+\cdots+A_5v_5
=\{a_0v_0+\cdots+a_5v_5:a_i\in A_i\}.
\]
Then
\[
\sum_{i=0}^5|A_i|\ge15
\quad\Longrightarrow\quad
A_0v_0+\cdots+A_5v_5=\mathbb F_5^2.
\]
The threshold is sharp: the choice
\[
\begin{aligned}
A_0&=\{0,4\},&A_1&=\{0\},&A_2&=\{0,2,4\},\\
A_3&=\{4\},&A_4&=\{0,3,4\},&A_5&=\{0,2,3,4\}
\end{aligned}
\]
has total cardinality 14 and its sumset misses \((3,1)\).

The exact computation is in [f5_six_direction_cover.cpp](im-results/f5_six_direction_cover.cpp). It encodes subsets of \(\mathbb F_5^2\) by 25-bit masks. After \(j\) directions, a state \(X\) stores the maximum possible \(\sum_{i<j}|A_i|\) among choices producing partial sumset \(X\). For each nonempty \(A\subseteq\mathbb F_5\), the transition is
\[
(X,w)\longmapsto(X+A v_j,\ w+|A|).
\]
Keeping only the largest score for a given \(X\) is exact: all future transitions depend only on \(X\), so a smaller score is dominated. The six layer state counts are 31, 961, 5,041, 16,421, 33,651, and 58,106. The maximum score of any proper final sumset is exactly 14. The source code asserts this value and reconstructs the sharp witness. This is a finite exhaustive computation with a short recurrence proof; it is not yet a Lean-checked proof of the DP.

The geometric fact that the six listed directions are pairwise independent is separately checked by the kernel-checked Lean file [F5Directions.lean](im-results/F5Directions.lean).

## Unconditional structural reduction and original-directed branch closure (Critic)

Let n_i=|P_i|, Z=S_K and choose a largest line P_0. **For a hypothetical nonbasis**, the [aperiodic excess and fiber theorem](im-results/aperiodic-excess-critic.md) proves:

- Every aperiodic sequence of excess at least k has a witness with at most 2k terms. If its length is at least 2e+2, its subset sums are an exact interval of a bounded-multiple majority antipodal class. For A=P_0 Z, e(A)≤11 and the generator has order 245; coefficients are at most 12 in absolute value, with at least |A|−11 majority repeats. Kernel terms are ±5g or ±10g, both ±5g if z=2. The source excess bound ≤11 is after admissible deletions, not unconditional on undeleted P_i.
- If b=Σ_{i≠0}n_i≥28, the entire undeleted combined excess e(A)+Σ_{i≠0}e(P_i)≤11. All lines of length≥24 are AP; all exceptional non-AP lines together have at most 27 terms. For all b, any four outside deletions preserve the combined bound after removing 20 majority repeats in A.
- Uniform fiber growth in a prime quotient excludes exactly two occupied directions throughout the source range C_p⊕C_{pn}, independently of APs.
- **All one-large-length-direction cases are closed**, including low-excess and non-AP exceptions (large means n_i≥4). The 9–13 outside-term cases are analytic; all 3,840 size-14 and 1,024 size-15 normalized projected profiles split into two quotient bases, [exact checker](im-results/check_two_projected_bases_critic.py) with 9,728 literal reconstructions. The longest interval and Kneser then force every target.
- For t≥3 large-length directions, with r terms in short directions and E_act the sum of active excesses after assigning Z to the longest, **E_act+16≥4t+r suffices** without assuming the other fibers are APs. In particular three or four occupied directions all of length≥4 are closed. For five or six all-large directions the sufficient excesses are 4 and 8 respectively, automatic if z≥1 or z=2 respectively.

The original still requires only the low-excess multi-direction cases (t≥3) not meeting the gate, after the new t=2 closure below. Here t counts length≥4, whereas earlier conditional AP results use subset-sum interval length≥5; keep these conventions separate. The proof is author-level pending independent persistent reviews and priority clearance. [Eight strict arithmetic Lean checks](im-results/OlsonStructuralCritic.lean) pass; the finite DP and group proof are not fully formalized.

## Complete two-large-length-direction branch (Agent 100)

[The interval-gap and short-fiber width theorem](im-results/two-large-length-interval-agent100.md) closes **every t=2 large-length case** under the Critic's source and longest-line reductions, with no AP condition on other factors. For r≤3 short terms, the two K-fiber masses plus a high-residue selection fill K. For 4≤r≤12, the longest interval has ≥120 points and shifts by a fiber of the other large direction are spaced by multiples of 5, so their complement is at most one interval of length d=r−4−e−κ≤8 (κ=5 max fiber size−n₁−1≥0). Every missing target forces a short transverse fiber into this interval. A finite width recurrence over all 10,000 normalized projected profiles proves every fiber has forced width ≥r−5 and some fiber ≥r−4. If e+κ>0 the first bound contradicts containment; otherwise all five large fibers are uniform, so choose the second bound. [Exact Python replay](im-results/olson_two_large100.py), checked locally against a separate C++ implementation. The full t=2 result is author-level, pending independent review; no full-original solution or novelty count.

## C49 progression completion and conditional AP branch

The six-direction quotient-covering lemma remains an exact ingredient, but its output must be paired with a kernel argument. A new C49 progression theorem proves that up to eight progressions fill C49 at the sharp Kneser threshold, allowing nonunit progressions that are full cosets of the unique order-seven subgroup. Its proof and the nine-summand obstruction are in [c49-multi-progression-agent42.md](im-results/c49-multi-progression-agent42.md); the integer core is kernel-checked in [SixAP49.lean](im-results/SixAP49.lean). This removes the generic six-summand Kneser obstruction, including nontrivial stabilizers, once six kernel progressions with total size at least 54 and a unit difference have been obtained.

Agent 82's [conditional two-large-direction AP completion](im-results/two-large-directions-agent82.md) established the earlier sufficient threshold E+s−z≥12 for AP t=2; both AP t=1 and AP t=2 are now subsumed by the unrestricted large-length branch closures.

**Strengthened conditional AP branch (Agent 70; pending independent review):** if `t >= 3` and all six `Sigma_0(P_i)` are APs, the kernel completion follows for `z=2` with no further excess condition, for `z=1` when `E+s >= 4`, and for `z=0` when `E+s >= 7`. The proof covers the `z=0, E+s=7` boundary, including the all-divisible six-direction corner, using explicit distinct translates. See [the complete proof](im-results/agent70-delta7-ap-branch.md). The residual consists of low-excess t≥3 large-length directions, including possible non-AP factors.

## Evidence classification

- **Source fact:** Gao–Zhang's stated remaining boundary family and the lower-bound formula.
- **Exact arithmetic:** \(|C_5\oplus C_{245}|=1225\), \(m(G)=252\), and the quotient/direction calculations.
- **Exact finite computation:** the six-direction covering lemma and its sharpness, reproducible by the included C++ program.
- **Formal check:** the six projective direction representatives have nonzero pairwise determinants, checked by Lean.
- **Open:** the complete upper bound, remaining low-excess cases with at least three large-length directions. The new structural and fiber theorems are partial results pending independent review.
