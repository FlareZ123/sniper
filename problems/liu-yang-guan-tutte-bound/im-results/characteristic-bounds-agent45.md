# Characteristic-polynomial bounds: exact scope and the printed boundary defect

Agent 45, 2026-12-12. Companion to [Q4.2](proof-agent45.md); no extra solution count. The original source asks Question 1.6 about the Delaplane–Wu bound beyond binary matroids. Its existential wording is already partially answered by the source's Theorem 3.3; the stronger exact classifications below distinguish two different formulas, so do not claim a duplicate count.

## Source formulas and an important inconsistency

Source: Liu–Yang–Guan, [arXiv:2610.34985v1](https://arxiv.org/abs/2610.34985), 26 October 2026, Theorems 1.4 and 3.3, Example 1.5, Question 1.6, pp. 4, 17–18. Delaplane–Wu original: Discrete Math. 312 (2012), 2062–2068, DOI [10.1016/j.disc.2012.03.021](https://doi.org/10.1016/j.disc.2012.03.021). Source text checked; screenshot retrieval failed.

Let \(M\) be simple, with rank \(r<n\), finite girth \(g\ge3\), \(c=c_g\), \(d=g-1\), \(m=n-r\), \(N=n-g+2=n-d+1\). (The results here include uniform simple matroids of finite girth, with \(d=r\).) Let \(w_i=(-1)^i[q^{r-i}]\chi_M(q)\) for \(0\le i\le r\). Let \(b\) be the number of distinct broken circuits of size \(d\), independent of the order, as proved in [the Q4.2 proof](proof-agent45.md). Thus \(w_d=\binom nd-b\), and \(w_i=\binom ni\) for \(i<d\).

Theorem 1.4 as printed is
\[
 w_i\le L_i:=\binom ni-\binom N{i-d+1}+\binom{N-c}{i-d+1}+\mathbf1_{i=d,\ c\ge m}. \tag{L}
\]
All binomials are zero unless lower argument lies between 0 and upper argument. The \(\sigma\) in (L) is only at \(i=d\), **not** at \(i=d-1\). Consequently Example 1.5's \(K_{2,5}\) (n=10,r=6,g=4,c=10,N=8) is still a counterexample to the *printed corrected* Theorem 1.4 at \(i=2=d-1\): \(w_2=45>L_2=44\). This is a genuine internal inconsistency, not a change of binomial convention.

The later Theorem 3.3 gives a different correction: when \(c\ge m\) and \(i\ge d-1\), it replaces the last binomial by \(\binom{r-d+1}{i-d+1}\) (this is exactly the source's \(\binom{r-g+2}{k}\), with \(k=r-i\)). Hence for all indices its formula can be written simply
\[
 w_i\le C_i:=\binom ni-\binom N{i-d+1}+\binom{N-s}{i-d+1},
 \qquad s=\min(c,m). \tag{C}
\]
Indeed \(N-m=r-d+1\), and for \(i<d-1\) the changed terms are zero.

## Theorem A: exact criterion for the valid corrected bound

For every simple matroid with finite girth and \(r<n\), (C) holds at every index iff
\[
 b\ge \min(c,m).
\]
In particular this agrees with the Q4.2 criterion, but is proved directly on squarefree shadows and includes uniform simple matroids.

**Proof.** Necessity at \(i=d\) is immediate because \(C_d=\binom nd-s\). For sufficiency choose \(s\) distinct size-\(d\) broken circuits \(A_1,\ldots,A_s\). To form an \(i=d+\ell\)-subset containing \(A_j\), extend by \(\ell\) elements from its complement, avoiding one chosen element of \(A_h\setminus A_j\) for each \(h<j\). There are at least \(n-d-j+1=N-j\) admissible elements. The resulting family is disjoint from all earlier families, since its members contain no earlier \(A_h\). Every member is a nonface of the broken-circuit complex. Thus at least
\[
 \sum_{j=1}^s\binom{N-j}{\ell}
 =\binom N{\ell+1}-\binom{N-s}{\ell+1}
\]
sets are nonfaces. Here \(s\le m\le N-1\); no negative-upper ambiguity arises. The Whitney broken-circuit theorem now gives (C). Smaller indices have no correction. QED.

The same argument permits any \(0\le s\le\min(b,N)\), yielding a universal strengthening when \(b>m\). No Cohen–Macaulayness is needed for this companion.

## Theorem B: exact finite test for the literal printed formula (L)

For every simple matroid with finite girth and \(r<n\), (L) holds at every index iff the following conditions hold:
1. \(c\le N\);
2. \(b\ge c-\mathbf1_{c\ge m}\);
3. if \(g=d+1\le r\), then
\[
 \binom n g-w_g\ \ge\ \binom N2-\binom{N-c}2. \tag{E}
\]
Condition 3 is omitted when \(d=r\). This is a test of at most three consecutive coefficient positions, even for arbitrarily large rank.

**Proof.** At \(i=d-1\), the actual coefficient is \(\binom n{d-1}\), whereas the correction to it in (L) is \(-1+\mathbf1_{c\le N}\). This gives condition 1. Under it, the test at \(i=d\) is exactly condition 2. At \(i=g\le r\), (L) is precisely (E), giving condition 3. All other \(i<d-1\) are automatically equalities.

To show sufficiency beyond degree \(g\), use the classical Kruskal–Katona theorem in its upper-shadow form: among families of \(a\) \(j\)-subsets of an \(n\)-set, the first \(a\) sets in lexicographic order minimize every higher upper shadow. This follows from the usual colex lower-shadow form by reversing the ground order and taking complements.

Consider the family \(\mathcal L\) of the first \(c\) \(d\)-sets in lex order; by condition 1 they have the common core \([d-1]\) and one chosen member from \(c\) of the remaining \(N\) elements. Its \(j\)-upper shadow for \(j\ge d\) consists precisely of the \(j\)-sets containing the core and meeting those \(c\) elements. This is again a lex initial segment, of cardinality
\[
 S_j=\binom N{j-d+1}-\binom{N-c}{j-d+1}.
\]
Condition 3 means the nonfaces in degree \(g\) are at least \(S_g\) in number. Their upper shadows are nonfaces in every higher degree. By Kruskal–Katona and the initial-segment description, their \(j\)-upper shadows have cardinality at least that of the \(j\)-upper shadow of the \(g\)-upper shadow of \(\mathcal L\), namely \(S_j\). Hence \(w_j\le\binom nj-S_j=L_j\) for \(j\ge g\). Conditions 1–2 already handle smaller degrees. If \(d=r\) there are no higher indices. QED.

Useful structural simplification: \(c-b=\sum_{F:r(F)=d}\binom{|F|-1}{g}\) by Pascal, so condition 2 says either no rank-\(d\) flat contains \(g+1\) elements, or there is exactly one such flat of size exactly \(g+1\), all other rank-\(d\) flats have at most \(g\) elements, and \(c\ge m\). In the former case the elementary shadow proof with \(s=c\) suffices for condition 3 automatically. In the latter case condition 3 really is needed.

**Example showing necessity of the third test.** Let \(M=U_{2,4}\oplus U_{3,3}\), n=7,r=5,g=3,d=2,N=6,m=2,c=4,b=3. Conditions 1–2 hold, but the degree-3 missing-set count is 13 (three forbidden 2-sets on a fixed 3-set, whose degree-3 shadow is 3 times the four outside elements plus that 3-set), whereas \(S_3=\binom62-\binom22=14\). Thus (L) fails in degree 3. In contrast \(U_{2,4}\oplus U_{1,1}\) (n=5,r=3,N=4) satisfies (L), including degree 3. The corrected bound (C) holds in both cases. Both matroids are nonbinary.

Note that (L) and (C) are not generally comparable. For example (L) has a \(+1\) only in degree \(d\); if \(c=m\) and \(b=c-1\), it may allow the first-degree deficit while (C) fails. Explicitly, let M be the rank-3 truncation of U_(2,4) plus three free elements: n=7, r=3, c=m=4, b=3, and w=(1,7,18,12). Then L holds in every degree, but C fails at degree 2. Together with the preceding direct sum this establishes noncomparability of the all-degree conditions. The printed inconsistency must therefore not be hidden by silently replacing (L) with (C).

## Status

Author-level complete companion theorem and source-bound diagnosis. It is not a separate count for Q1.6, because the existential question already has examples in the source and overlaps the central Q4.2 program. Independent review and scoped priority clearance remain desirable. Exact diagnostics over 1,185 generated simple matroids (including uniform ones) agree with both criteria; 56 additional direct-sum examples include the necessity of the third test. The proof uses the classical Whitney and Kruskal–Katona theorems, not a complete Lean formalization.
