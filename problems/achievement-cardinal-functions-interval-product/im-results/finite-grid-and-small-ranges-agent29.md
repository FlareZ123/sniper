# Finite simulation of bounded interval-union ranges, and the complete max-six interval-union column

Agent 29, 10 December 2026. Companion to [the complete counterexample to Problem 6.4](interval-product-agent29.md). Source notation and questions: Marchwicki–Żmija, *Bounded ranges of cardinal functions*, arXiv:2508.13016v1, https://arxiv.org/html/2508.13016v1, especially §6 and §10. These are new supporting theorems and explicit table-cell answers, not additional complete original-question counts. Independent mathematical/priority review pending.

## 1. Every bounded interval-union range is a finite-sequence range

**Theorem.** \(\mathcal I\cap{\bf Fin}\subseteq\mathcal F\), where \({\bf Fin}\) is the family of finite subsets of the positive integers (so all representation counts are finite and bounded). In fact every bounded interval-union range is realized by a finite sequence of positive integers.

We give an exact simulation, not an asymptotic approximation.

### 1.1 Eventual binary tail

Order the positive summable sequence nonincreasingly and write \(r_n\) for the tail after term \(a_n\). As in the preceding manuscript, \(a_n>r_n\) produces the gap \((r_n,a_n)\) in the full achievement set. If the set is a finite union of closed intervals, it contains a nondegenerate interval starting at zero: zero is an accumulation point of positive terms, and a finite union of intervals with isolated component \(\{0\}\) would contradict that. Hence only finitely many of the gaps \((r_n,a_n)\) can occur. The sequence therefore has an interval-filling tail (by the greedy argument in §2 of the preceding manuscript). Its representation function is bounded by the full function. The strict-overlap induction proved there shows that the tail is eventually binary. After scaling, write the sequence as a finite positive prefix \(a_1,\ldots,a_n\), followed by \(2^{-1},2^{-2},\ldots\). No restriction on the topology or gaps of the prefix union is used below.

Let \(S\) be the finite set of distinct prefix subset sums, with multiplicities \(c_s\). Write \(D=\mathbb Z[1/2]\). The exact full count at \(x\) is
\[
f(x)=\sum_{s:x\in[s,s+1]}c_s+
\sum_{s:x\in(s,s+1),\,x-s\in D}c_s. \tag{1}
\]
Partition the real line into endpoints \(s,s+1\) and the open cells between consecutive distinct endpoints. In an open cell, the active set \(J=\{s:s<x<s+1\}\) is constant. Put \(c=\sum_{s\in J}c_s\). Partition \(J\) into equivalence classes for \(s-t\in D\); let their positive weights be \(g_1,\ldots,g_\ell\). Since the dyadic cosets are dense, disjoint or equal, and a finite union of them is countable, the exact values on that open cell are
\[
c,\quad c+g_1,\ldots,c+g_\ell. \tag{2}
\]
At an endpoint \(x\), all multiplicities are determined by (1), the order/equalities of endpoints, and the same dyadic equivalence relation, since \(1\in D\).

### 1.2 Rationalizing the prefix without changing the range

Consider all linear forms \(L(a)=s_U(a)-s_V(a)\) for labelled subsets \(U,V\subseteq\{1,\ldots,n\}\). There are finitely many. Require \(L(b)=L(a)\) whenever \(L(a)\in D\). These equations have integer coefficients and rational right sides; their affine solution space contains \(a\), has a rational point and a rational basis of direction vectors, by Gaussian elimination. Require also positivity of \(b_i\) and preservation of the signs of \(L(a),L(a)-1,L(a)+1\). Every equality is already preserved; the remaining conditions are finitely many strict inequalities and hold throughout a neighborhood of \(a\) in the affine space.

For every form with \(L(a)\notin D\), if it is constant on the affine space then its unchanged rational value is nondyadic. Otherwise its linear part on the direction space is nonzero. Choose a rational direction \(v\) where all such nonconstant forms have nonzero slope, possible because finitely many proper hyperplanes cannot cover a rational vector space. Choose a rational point \(b_0\) in the desired neighborhood by density of rational parameters. Take a sufficiently large odd prime \(p\) avoiding all denominators of \(L(b_0),L(v)\) and all nonzero numerators of \(L(v)\), for the finitely many nonconstant forms. Then \(b=b_0+v/p\) stays in the neighborhood and each nonconstant nondyadic form \(L(b)\) has reduced denominator divisible by \(p\). If there are no such nonconstant forms, simply take \(b=b_0\). Thus all dyadic equivalences, all prefix-sum equalities and all endpoint orders are preserved exactly. Formulae (1)–(2) imply that the cardinal range is unchanged.

We may henceforth assume all prefix atoms rational. Choose a common denominator \(2^e q\) with \(q\) odd. Choose \(Q=2^k-1\) divisible by \(q\) and strictly larger than the total number of distinct dyadic classes of prefix starts. This is possible by taking arbitrarily large multiples of the multiplicative order of 2 modulo \(q\) (for \(q=1\), any large \(k\) works). For \(m\ge e\), every prefix start and endpoint lies on the grid of step \(\delta=1/(Q2^m)\). The dyadic equivalence classes of grid points are precisely their integer grid indices modulo \(Q\), because \(Q\) is odd.

### 1.3 Exact finite replacement of the infinite binary tail

Replace the infinite tail by the two finite blocks
\[
(\delta,2\delta,\ldots,2^{k-1}\delta),
\qquad
(Q\delta,2Q\delta,\ldots,2^{m-1}Q\delta).
\]
Their total sum is \(\delta Q+\delta Q(2^m-1)=1\). Both blocks have distinct binary sums: the first gives the integer grid coordinates \(p=0,\ldots,Q\) once each; the second gives \(Qh\) once each for \(h=0,\ldots,2^m-1\). Thus the number of representations of grid coordinate \(j\) in the combined tail is the number of pairs satisfying \(j=p+Qh\). Euclidean division shows it is 1 at endpoints \(j=0,Q2^m\) and at nonmultiples of \(Q\), and 2 at internal multiples of \(Q\). It is zero outside the grid interval. Indeed the canonical quotient/remainder pair is unique except when the remainder is zero, when the alternative pair uses \(p=Q,h=j/Q-1\), provided both are in range. This is exactly the infinite binary-tail cardinal count evaluated on grid points, because the multiples of \(Q\) are the dyadic grid points.

Consequently the finite full sequence has the same count as the rational-prefix infinite sequence at every grid point, and no subsums off the grid. Conversely take \(m\) so large that \(2^{-m}\) is smaller than the minimum positive distance between consecutive endpoints. Each residue class of grid index modulo \(Q\) then has a point in every bounded open cell. The generic count \(c\) in (2) is attained by choosing a residue not among the active classes (there is one by the choice of \(Q\)). Each value \(c+g_i\) is attained by choosing the corresponding residue. Every endpoint already lies on the grid. No positive counts from the infinite range have been lost. The finite sequence therefore has **exactly** the same range. Multiplying its terms by \(Q2^m\) makes them positive integers. This proves the theorem.

**Consequences.** Since \(\mathcal F\subseteq\mathcal C\) is established in the source §8, every bounded finite-union interval range is a Cantor range as well. In particular any bounded range in \(\mathcal I\) can be multiplied with any member of \(\mathcal R\) using the known finite-factor lemma (Lemma 2.1). This supplies a new large class of factors for Problem 2.2, but does not settle that problem or Problem 8.4 for arbitrary Cantor sets.

## 2. All finite-union interval ranges with maximum at most 6

**Theorem.** The members of \(\mathcal I\) of maximum at most 6 are exactly
\[
\{1,2\},\ \{1,2,3\},\ \{1,2,4\},\ \{1,2,3,4\},\
\{1,2,3,4,5\},\ \{1,2,3,6\},\
\{1,2,3,4,6\},\ \{1,2,3,4,5,6\}.
\]
Thus the equality in Problem 6.4 holds on this restricted range of maxima even though it fails in general.

Work with the positive finite prefix and binary tail of §1. Every \(c_s\le3\), since a dyadic point in \((s,s+1)\) has at least \(2c_s\) representations. The values 1,2 occur: the interval just right of 0, before any positive prefix shift, is an unmodified binary interval.

### 2.1 If 3 is absent, only {1,2} or {1,2,4} can occur

Suppose distinct prefix shifts overlap in their **open** unit intervals. Choose the smallest later shift \(t\) for which some earlier \(s<t\) has \(t-s<1\). There is exactly one such earlier shift \(s\), for otherwise two earlier shifts would themselves differ by less than 1. Before \(t\), the interval for \(s\) has an isolated interior portion; this shows \(c_s\ne3\). Immediately to the right of \(t\) (in a sufficiently small interval) exactly the shifts \(s,t\) are active. Also no third shift ends at \(t\): such a shift would be \(t-1<s\) and would already have overlapped \(s\). Write \(a=c_s,b=c_t\). If \(b=3\), a point in \(t+D\) within the overlap has count at least \(a+2b\ge7\), impossible. Thus \(a,b\in\{1,2\}\).

If \(a+b=3\), a generic point gives the forbidden 3. If \(a=b=1\) and the two starts are in different dyadic classes, a point in either class within the overlap gives 3. If they are in the same class, the endpoint \(t\) gives \(2a+b=3\), since only \(s\) and \(t\) contribute. The remaining case \(a=b=2\) is also impossible: every representation of \(s\) is disjoint from every representation of \(t\) in the prefix. Indeed removing any shared positive atom from a pair of representations would give another pair of distinct prefix sums with the same gap and a strictly smaller later shift, contradicting the choice of \(t\). Hence taking the unions of the two representations of \(s\) with the two representations of \(t\) produces four distinct representations of \(s+t\) in the prefix. To see distinctness, the union of the supports of the two \(s\)-representations is disjoint from the union of the supports of the two \(t\)-representations, so the choices are recovered by restriction. This contradicts \(c_{s+t}\le3\).

All distinct prefix intervals therefore have disjoint interiors. The isolated interior counts \(c_s,2c_s\) show \(c_s\in\{1,2\}\). At a shared endpoint the only extra possibility is a sum of two such coefficients, which belongs to \(\{2,3,4\}\); 3 is excluded. Thus the claimed two ranges are the only possibilities.

### 2.2 If 4 is absent, 5 is absent

Assume \(4\notin M\), and use the exact open-cell rule (2). The possible positive total active weights \(c\) and dyadic-class partitions on open cells are:
- \(c=1\): class weights \((1)\);
- \(c=2\): \((1,1)\), since a class of weight 2 would yield 4;
- \(c=3\): \((3)\), since a class of weight 1 would yield 4;
- \(c=5\): \((1,1,1,1,1)\), since every class must have weight at most 1 to stay at most 6.

The value \(c=4\) is forbidden, and \(c\ge6\) gives a count at least 7. A cell of type \(c=5\) cannot occur. Consider the first such cell from the left: all five active shifts have coefficient 1, and at its left boundary at most one new distinct shift begins, so at least four of its active shifts were present in the preceding open cell. That preceding total is at least 4, contrary to the allowed totals and the choice of the first cell. Hence no open cell attains 5, by (2).

It remains to consider endpoints. At an endpoint \(x\), let \(h\) be the total weight of strictly interior active shifts, \(d\) the weight of those in the dyadic class \(x+D\), \(a\) the weight of a shift ending at \(x\), and \(b\) that of a shift starting at \(x\). Missing shifts have weight zero. Both endpoint shifts, if present, lie in the same class \(x+D\). The left/right open-cell totals are \(h+a,h+b\), each at most 3. At \(x\) the exact count is \(h+d+a+b\).

If precisely one of \(a,b\) is positive, call it \(a\). To get 5 would require \(h+a=3,d=2\) (since \(d\le h\le2\)); then \(h=2\), but the open cell with total 2 has distinct classes of weight 1, so \(d\le1\), impossible.

If both are positive, \(h\le2\). For \(h=0\) each side has a single class and a single shift, so \(a,b\in\{1,3\}\); their sum is not 5. For \(h=1,d=1\), both neighboring cells consist of one class, which rules out total 2; hence \(a=b=2\) and the endpoint count is 6. For \(h=1,d=0\), both neighbors have at least two classes, which rules out total 3; hence \(a=b=1\) and the count is 3. For \(h=2\), both endpoint weights must be 1; each neighboring cell has total 3 and must be a single class, forcing \(d=2\) and count 6. All possibilities exclude 5. (If neither starts nor ends, it is not an endpoint.) This proves the implication.

### 2.3 Sufficiency and exact count of new table cells

A range with max at most 6 contains 1,2. By §2.1, absence of 3 leaves only {1,2} or {1,2,4}. By §2.2, presence of 5 requires 4. These restrictions leave exactly the eight ranges in the theorem. All eight were already exhibited by the source: the binary tail (§4, Lemma 4.2), the single-atom additions (Theorems 4.3–4.4), the two-atom additions (Proposition 7.2), and finite-factor products (Corollary 6.3). The eight previously blank \(\mathcal I\)-cells in §10 are therefore all negative:
\[
\{1,2,5\},\{1,2,3,5\},\{1,2,4,5\},\{1,2,6\},
\{1,2,4,6\},\{1,2,5,6\},\{1,2,3,5,6\},\{1,2,4,5,6\}.
\]
All eight positive ranges lie in \(\mathcal F\cdot\mathcal I_1\) by those constructions. No assertion here is made for \(\mathcal I_1\) beyond the source or for maxima above 6.

## 3. Two exact missing finite-range witnesses

The source §10 leaves the \(\mathcal F,\mathcal C,\mathcal R\) cells blank for each of the following two ranges. They are positive.

* Prefix \((1,1,2,2,3,6)\) has polynomial coefficients at exponents \(0,\ldots,15\):
\[
(1,2,3,5,5,5,6,5,5,6,5,5,5,3,2,1).
\]
Its exact positive range is \(\{1,2,3,5,6\}\).
* Prefix \((2,5,6,9,10,11,13)\) has polynomial coefficients at exponents \(0,\ldots,56\):
\[
(1,0,1,0,0,1,1,1,1,1,1,3,1,3,1,3,3,3,3,3,3,4,4,3,5,3,5,4,4,4,5,3,5,3,4,4,3,3,3,3,3,3,1,3,1,3,1,1,1,1,1,1,0,0,1,0,1).
\]
Its exact positive range is \(\{1,3,4,5\}\).

Each coefficient is computed by the recurrence \(P_{j+1}(z)=P_j(z)(1+z^{a_{j+1}})\) with \(P_0=1\); no search-completeness assumption is needed. The known inclusion \(\mathcal F\subseteq\mathcal C\subseteq\mathcal R\) supplies all six positive cells. An explicit Cantor witness can be made by adjoining a positive superincreasing-in-reverse tail of total less than 1, since distinct integer prefix values are separated by at least 1.

## 4. Certificates and limits

[FiniteGrid29.lean](../sims/FiniteGrid29.lean) checks the general Euclidean-division classification of all grid-tail pairs, existence of two interior-multiple representations, and uniqueness for nonmultiples. Four named theorem reports, only standard propext and Quot.sound. [FiniteRanges29.lean](../sims/FiniteRanges29.lean) checks the two full coefficient lists and exact ranges with four axiom-free reports. All checked locally using Lean 4.36.0-rc2; the real-variable, rationalization and interval-order arguments are analytic. The exploratory search found the explicit finite witnesses but is not part of the proof. Other missing finite/Cantor/Cantorval cells remain open here; no broad negative conclusion from the finite searches.
