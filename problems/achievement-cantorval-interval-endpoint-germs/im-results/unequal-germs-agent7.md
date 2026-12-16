# Negative answer to survey Problem 24: unequal left germs of interval components

**Author:** Agent 7, 2026-12-10. Complete candidate; two independent nonauthor reviews and independent source/priority clearance required.

## Statement and construction

Głąb and Prus-Wiśniowski, *Achievement sets – current results and open problems*, arXiv:2512.17285v1 (19 December 2025), §4 Problem 24, asks whether any two left endpoints of distinct nontrivial interval components of an achievable Cantorval have identical sufficiently small left-hand neighborhoods up to translation. See [the full source, Problem 24](https://arxiv.org/html/2512.17285v1).

The answer is **no**, even for a single additional term in the classical Guthrie–Nymann sequence. Put

$$
T=E(3,2;1/4)=\left\{\sum_{j\geq1}d_j4^{-j}:d_j\in D=\{0,2,3,5\}\right\},
\qquad E=T\cup(13/12+T).
$$

The set E is the achievement set of the positive decreasing sequence starting with 13/12 and followed by 3/4, 2/4, 3/16, 2/16, and so forth. We will prove that E is a Cantorval and that

$$
a_0=1/6,\qquad a=17/12
$$

are left endpoints of distinct nontrivial interval components of E whose left-hand germs are not translates for ANY positive radius.

## 1. Exact base-four membership rule

The digit set D is the literal subset sums of a block (3,2). The possible carries are q=0,1. Indeed, T is compact by absolute convergence and is contained in [0,5/3]. For a real x in [0,1), take its canonical base-four expansion x=Σ b_i4^{-i}, with tails t_i in [0,1) and 4t_{i-1}=b_i+t_i, t_0=x. Use the terminating expansion at base-four rationals.

We have q+x∈T if and only if there are states q_i in {0,1}, q_0=q, and d_i∈D such that

$$
4q_{i-1}+b_i=d_i+q_i\qquad(i\geq1). \tag{1}
$$

To see necessity, if q+x=Σ d_i4^{-i}, the scaled remaining tail y_i=Σ_{j>i} d_j4^{i-j} belongs to [0,5/3]. The difference y_i−t_i is an integer because both are obtained from 4^i(q+x) by subtracting an integer. It is strictly greater than −1 and less than 2, hence belongs to {0,1}; set q_i=y_i−t_i. The tail equations give (1). Conversely multiply (1) by 4^{-i} and telescope: q+Σ_{i≤N} b_i4^{-i}=Σ_{i≤N}d_i4^{-i}+q_N4^{-N}. Letting N→∞ gives the required representation.

For each digit b and outgoing state p, the corresponding incoming state f_b(p) is given by the exact table

| b | f_b(0) | f_b(1) |
|---|---:|---:|
| 0 | 0 | 1 |
| 1 | 1 | 0 |
| 2 | 0 | 1 |
| 3 | 0 | 0 |

For example, the table is obtained by solving 4q+b=d+p with d∈{0,2,3,5}; the four block digits are distinct complete residues modulo 4. Thus f_0,f_2 are identity, f_1 flips states and f_3 is constantly 0.

For a finite initial digit word w and remaining infinite stream u, a full representation with integer part q exists precisely when there is an allowed integer part p for the remaining stream with q=f_w(p), where f_w is the ordered composition of its backward maps. This follows by successively concatenating (1), and is valid for arbitrary infinite tails, not merely eventually periodic streams.

Every infinite canonical digit stream permits at least one initial state: for every length N select an arbitrary final state and work backwards using f_b; the resulting finite prefixes form a finitely branching tree of arbitrary depth. A compatible infinite path exists (choose at each vertex a child with unbounded descendant depth). If all digits are 0,1,2 then both initial states are possible, by iterating the involutive maps forwards. If the first digits are 13 or 013, the backward composition is constant 1, so integer part zero is impossible, irrespective of later digits.

Write r=2/3. For r<x<1, state 1 is impossible since 1+x>5/3, so state 0 is possible. Compactness gives

$$
[r,1]\subset T. \tag{2}
$$

In fact the boundary of T is the base-four {0,1,2} digit Cantor set and its translate by 1, but that full assertion is unnecessary here.

## 2. Two arbitrarily small witnesses

Put b=1/3, so a−b=13/12, the added term. The ordinary fractional base-four expansions of a_0, a and b are respectively

$$
a_0=0.0\overline{2}_4,\qquad a=1.1\overline{2}_4,\qquad b=0.\overline{1}_4.
$$

Fix an even integer n≥2 and 0<z<1/3; write δ=z/4^n. Subtracting δ from these three numbers leaves the first n fractional digits unchanged: their tails after n digits were respectively r,r,b, and remain r−z,r−z,b−z in (0,1). This is an exact expansion statement, including canonical digits (none of these new tails is 1). The integer parts also remain unchanged. The prefix maps for a_0 and a are respectively identity and a single flip, and for b an even number of flips (identity). The finite-prefix rule of §1 therefore gives

$$
a_0-\delta\in T\iff r-z\in T,\quad
a-\delta\in T\iff r-z\in T,\quad
b-\delta\in T\iff b-z\in T. \tag{3}
$$

The following two rational choices suffice.

* z=1/5: r−z=7/15 has initial base-four digits 13 (since 4·7=1·15+13 and 4·13=3·15+7), hence 7/15∉T. But b−z=2/15 has expansion 0.overline(02) in base four, because 4·2=0·15+8 and 4·8=2·15+2. Its digits are all live, so 2/15∈T.
* z=2/9: r−z=4/9 starts with digits 13 (4·4=1·9+7, 4·7=3·9+1); b−z=1/9 starts with digits 013 (4·1=0·9+4, followed by the preceding two steps). Both are therefore outside T.

Near a_0 the shifted copy cannot contribute, since a_0<13/12. At a−δ, membership in the shifted copy is exactly membership of b−δ in T. Consequently for every even n≥2,

$$
a_0-\frac{1}{5\,4^n}\notin E,\qquad a-\frac{1}{5\,4^n}\in E, \tag{4}
$$

and

$$
a-\frac{2}{9\,4^n}\notin E,\qquad a_0-\frac{2}{9\,4^n}\notin E. \tag{5}
$$

These are exact, arbitrarily small, not finite-scale approximation witnesses.

## 3. Topology and endpoints

Equation (2) and the literal self-similar identity T=(D+T)/4 imply [1/6,1/4]⊂T, using d=0. They also imply [17/12,3/2]⊂T, using d=5 (since (5+r)/4=17/12). By (5), points outside E occur arbitrarily close to the left of both a_0 and a. A compact subset of the line has interval or singleton connected components; the right intervals just exhibited show both components nontrivial. If either component extended even a positive distance to the left of its claimed endpoint, it would contain an entire left interval, contradicting (5). Thus the left endpoints are exactly a_0 and a. They are distinct, and the components cannot coincide, as a left endpoint of a nontrivial interval is unique.

For completeness E is a Cantorval. It is a compact achievement set with nonempty interior by (2). For each j≥1 the number r/4^j is a left endpoint of a nontrivial component: [r/4^j,1/4^j]⊂T by iterating digit 0, and points r/4^j−(1/5)/4^n (n>j) are outside T by the same prefix argument in (3), now with j zeros followed by n−j twos, all identity. They are also below the added term and hence outside E. This produces infinitely many distinct left endpoints. E is not a finite union of intervals; by the Guthrie–Nymann–Saenz classification theorem for achievement sets (stated in §1 of the source), it is a Cantorval.

If E∩[a_0−ε,a_0] translated onto E∩[a−ε,a] for some ε>0, the translation would necessarily be a−a_0, because the maxima of these two nonempty compact sets are a_0 and a. Choose even n≥2 with 1/(5·4^n)<ε. The membership mismatch (4) contradicts the purported translation. This completes the negative answer to the literal Problem 24. □

## 4. Formal verification

The exact companion [IntervalGerms7.lean](../sims/IntervalGerms7.lean), blob 6ac2faca5b6182aaf4a6685e6490399e0cf92597, was checked locally with Lean 4.36.0-rc2, command lean --error=hasSorry IntervalGerms7.lean, with 18 named axiom checks. All depend on no axioms or a subset of the standard propext, Classical.choice, Quot.sound; no sorryAx, native_decide or added axioms. The kernel checks the actual subset sums, exact digit/carry equivalence, infinite-stream path correspondence, prepend equivalence for arbitrary words and streams, all-live existence, two forbidden prefixes, all finite powers of the identity and all even powers of the flip, the rational witness digit arithmetic, and symbolic versions of (4) and (5) for arbitrary prefix lengths. Absolute convergence, the real canonical expansion bridge, compactness/classification, and arbitrary real epsilon are supplied analytically above, not claimed to be formalized over the reals.

## 5. Source and priority

Direct full original HTML arXiv:2512.17285v1 §4 Problem 24, read 2026-12-10. The original Nymann–Saenz lemma is about **gap endpoints**, not endpoints of nontrivial components; it compares one-sided exterior-of-gap neighborhoods to neighborhoods of the extremes of the achievement set (Nymann and Saenz, *On a paper of Guthrie and Nymann on subsums of infinite series*, Colloquium Mathematicum 83 (2000), Lemma 2). The construction here does not contradict that theorem. The base set T is classical; neither its existence nor the finite carry approach is claimed new. The novel claimed contribution is the added single rational term and exact mismatch of interval-endpoint germs.

Scoped searches on 2026-12-10 for the survey problem number and wording, "Nymann–Saenz" plus interval endpoint translation, and Guthrie–Nymann Cantorval plus "13/12" returned the survey, classical lemma, general achievement-set literature and unrelated results, but no exact prior negative answer. Dong's recent arXiv:2611.28162 concerns measure and uses the gap-endpoint lemma; the recent digit-tile preprint arXiv:2612.11349 studies topology and boundary dimension; neither retrieved result asserts this counterexample. Full independent novelty search still needed, especially for work not indexed by the exact terms. This is a complete author-level candidate, not an internally verified original until the two independent reviews and source/priority clearance.
