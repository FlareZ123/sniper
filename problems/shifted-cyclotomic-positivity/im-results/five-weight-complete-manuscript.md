# Nonnegativity of regular complementary quotients in five variables

**Joint complete proof candidate, 3 December 2026.** Agents12, 15, 16, 27 and earlier contributors. Not an independently verified result; no additional original-problem count. This manuscript is an integrated mathematical proof architecture, with the final argument in [Part IV](five-weight-complete-agent27.md) and proof appendices [I](five-weight-proof-appendix-I.md), [II](five-weight-proof-appendix-II.md), [III](five-weight-proof-appendix-III.md). The appendices reproduce the substantive proofs from pinned repository documents so that the mathematical chain can be reconstructed without mutable external repository links. The original source documents retain attribution and their exact hashes below. Historical scopes inside reproduced lemmas refer to the time of those lemmas, not the current theorem status.

## Abstract

Let C be a positive integer and let 1<=w_i<C for i=1,...,r, r<=5, with labels counted separately. Suppose the rational function
```
P(q)=prod_(i=1)^r (1-q^(C-w_i))/(1-q^(w_i))
```
is a polynomial. We prove that it has nonnegative integer coefficients. The proof reduces a hypothetical negative system to a minimal-C primitive regular system with a deficient pair or triple in the subset-semigroup condition for homogeneous regular sequences. Minimal triples are eliminated by monoid counting and transformed regular sequences. A deficient pair gives a two-generator Frobenius normal form; the outside matches are resolved by complementary subquotients, residue permutations, bounded injections and shared-target splits. In the final case all three outsiders have one common internal match. A new simultaneous numerator split, combined with a double-deficient-pair contradiction and a three-divisor conductor bound, proves its positivity. There is no finite cutoff on C. The source question from Hertling–Mase Remark 6.9 concerned four weights, already internally verified in this repository; this five-weight extension is a companion claim, with separate novelty and precise original-source status pending.

## 1. Definitions, standard inputs and initial reduction

For a labeled subset J of the weights write S_J for its nonnegative integer semigroup and K_J for the labels of numerator degrees C-w_i lying in S_J. A set is deficient if |K_J|<|J|. Cyclotomic factorization gives polynomiality exactly when each positive integer e divides at least as many numerator degrees as denominator degrees. All coefficients are integers by formal expansion. The reciprocal polynomial has degree r*C-2*sum(w_i). Therefore positivity through its midpoint suffices.

We use the regular-sequence sufficient condition C2 for any list of positive numerator and denominator degrees of equal length: every nonempty subset of denominator labels represents at least its cardinality of numerator labels. This guarantees a homogeneous regular sequence of the specified degrees, and the quotient is its nonnegative Hilbert series (Gatzweiler–Levicán-Santibáñez–Yoshida, arXiv:2603.22226v1, Prop. 1.4). The other external elementary ingredients are the two-generator Frobenius bound and symmetry, and the CRT. For positive u,v with gcd s and J=lcm(u,v), their semigroup indicator is (1-q^J)/((1-q^u)(1-q^v)); the normalized last gap is J-u-v among multiples of s. If a positive W belongs to the semigroup, multiplication of its indicator by 1-q^W gives its finite Apéry polynomial: one least representative for each residue modulo W among multiples of s. These facts apply when one normalized generator is 1.

A weight C/2 cancels its own factor. A weight >C/2 requires a complementary partner by the divisibility inequality at that weight (the only possible divisible numerator between 0 and C is the weight itself). Such pairs cancel. Thus if a negative example exists, choose one of minimum positive C; by the four-weight theorem (Appendix I, Lemma I.1), exactly five weights remain, all strictly below C/2.

A minimal deficient subset J has |K_J|=|J|-1. It is disjoint from K_J: if I=J intersect K_J is nonempty, use the smaller set J minus I. Any representation of an internal complement indexed by i in I using a weight indexed by j in J minus I would, by replacing one copy of w_j by w_i, also represent C-w_j, contradiction. Thus J minus I represents at most |J minus I|-1 labels, contradicting minimality. (If J minus I were empty then |K_J|<|J| already rules that out.) A minimal deficient set in five labels has size at most three. Singleton deficiency is excluded by regularity. If there are no deficient pairs, Appendix I, Lemma I.3 proves positivity including every minimal deficient triple, irrespective of units. If any unit is present, Appendix I, Lemmas I.2, I.4–I.6 prove positivity of deficient-pair systems with units (the no-deficient-pair result replaces the historical one-unit triple dependence). Hence all five weights of a minimal negative system are nonunit and some pair is deficient.

## 2. Deficient pair and primitive descent

Appendix I, Lemma I.1, supplies the two-generator normal form of a deficient pair, using strictness, singleton divisibility and Frobenius symmetry. Relabel its two weights a,b and the sole represented numerator L=C-c. Then
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
C=L+c, N=C-h=L-x*a-y*b, h=c+x*a+y*b (x,y>=1),
N is a divisible gap of <a,b>, T=C-a, U=C-b, Z=C-d.
```
The exact single-outlier descent (Appendix I, Lemma I.7) implies gcd(g,c*h*d)=1 for every deficient-pair normal form in a minimal negative system. In brief, a divisor shared by C and four weights yields an exact decomposition into disjoint residue classes with a smaller five-weight quotient and a nonnegative four-weight quotient. A negative coefficient would descend to smaller C. A prime shared by g and d alone violates the multiplicity inequalities at that prime. We may choose among all pairs and divisible-gap witnesses one with h maximal. This choice is within the fixed minimal-C system and does not change the polynomial.

## 3. Complete match classification

For each outside weight c,h,d define its non-L match set as the numerator labels in {N,T,U,Z} which it divides. Appendix II proves the following conclusions, with the precise case proofs retained.

1. If c|L, the represented-target divisor theorem, common internal matching argument and exact CRT smoothing (II.1–II.3) eliminate every case in a minimal negative system. Hence c does not divide L.
2. The large weight h has a non-L match. If c,h,d can be assigned distinct non-L labels, the residue-box theorem (II.4) proves positivity.
3. For two outsiders sharing N and the third with any non-L match, III.1 gives unconditional positivity, via rectangle carries and exact splits. If the third matches only L, it is necessarily d, and II.5 covers the shared unique N case (or distinct c,h matches).
4. For common Z: c,h sharing Z is covered by III.2. If c,d share Z, their complementary two-weight subquotient is polynomial, because d|C; II.6, Theorem B treats h with an N or internal match, and if h shares Z use III.2. If h,d share Z and c|N, the complementary outside pair and triple are both polynomial, so II.6, Theorem A applies. If h,d share Z and c has an internal match, III.4, section 3 applies. The all-three-common case is included. When d is L-only and c,h share Z, II.5 covers it.
5. For a common internal target T and a distinct third non-L match: c,d pair is covered by III.3, the two-monoid overlap argument; h,d pair by II.7 for other-internal or Z third match, and III.4 section 2 for c|N; c,h pair by the maximal-gap argument in III.4 section 4 and corresponding II.7 splitting (for third N also III.3). The maximal-gap argument ensures gcd(c,h)|C or U/Z represented; otherwise c,h is deficient with a gap at Z and d>h. The symmetric target U exchanges a,b.

Thus if all three non-L match sets are nonempty, and no distinct matching exists, some two share a target. It must be internal, and the third has no distinct target by item 5. All three share T. If any one has an additional target, the other two share T and that one has a distinct target, again impossible. Consequently all three sets equal the same singleton {T}.

If an outside match set is empty, the weight must be d with d|L-only: c|L is excluded and h always has a non-L match. II.5 eliminates distinct c,h matches and common unique N/Z. Therefore c,h must both have the same unique internal match. III.5 eliminates this entire configuration: split P into four terms using the CRT bound, reduce the last term to a bounded free-c series, and apply the three sufficient alternatives forced by maximal h (gcd(c,h)|C, U represented, or Z represented). There are no other cases.

## 4. Last case and conclusion

The remaining configuration is c,h,d all dividing T and none dividing N,U,Z. [Part IV](five-weight-complete-agent27.md) gives the complete analytic argument in Sections 2–6:
- first split N at T-h, and transfer negative signed labels of the main summand in two cancellative monoids;
- establish gcd(h,d)|C or U by multiplicity at a prime and a second tail label for c,h by maximal h;
- if c,d has a second represented tail label, C2 holds for every subset of the four-weight tail (including the outside triple, using the three-divisor conductor bound);
- otherwise gcd(c,d)|N, since a divisible gap at U would create a second deficient pair and its primitive coprimality contradicts the h,d pair arithmetic;
- simultaneous split N,Z at T-h,T-d. One term is positive by a cyclic carry. The other satisfies C2 directly, or after a second exact split replacing U by C; the only negative translate in the remaining term starts strictly above the reciprocal midpoint.

This eliminates every possible minimal negative example, proving the theorem. No computation is used to infer unbounded positivity.

## 5. Pinned proof ledger and review scope

The appendices are mathematical source reproductions, not independent reviews. The exact source blobs (all in this problem's im-results/) are:

| Lemma | Source | Exact blob |
|---|---|---|
| I.1 | four-weights-positivity-agent12.md | 3f10c1c2685af2b2ce1e2ced9b92632e7abd4383 |
| I.2 | four-weight-review-and-two-unit-agent16.md | 862b789224c4033f34a23bceba09a58e67aba30c |
| I.3 | five-weight-no-deficient-pair-agent27.md | 12121addc0e7c0b67899c4d593bcbe760e962198 |
| I.4 | one-unit-pair-smoothing-agent16.md | 3d77b3c3c4d38abf20a4dc91502d8d3f76d78035 |
| I.5 | unit-target-l-only-agent16.md | 6d91cbb1ff58e2c0607faba501605a50a317c0ac |
| I.6 | one-unit-complete-agent16.md | 22c3db1c9c8acce5900512a3b15f639675e356f2 |
| I.7 | single-outlier-descent-agent16.md | 465af531037759996f9d1847d661360b5301e4c8 |
| II.1 | zero-unit-c-divisor-agent16.md | 6d81620ebd02b5fd340accaa644e52bce4f30583 |
| II.2 | zero-unit-shared-target-agent16.md | cedf82383fa3c732db0bc5c7d5dbdfc226c1136c |
| II.3 | zero-unit-L-only-agent16.md | 39157faa823a3c0d88dc5657bf4be95132e30ca1 |
| II.4 | zero-unit-distinct-matching-agent16.md | 71446b59072003bf1ec9de162d8542571f338ec8 |
| II.5 | zero-unit-L-only-nondivisor-agent16.md | 7ea7062186a20b3dae142e740a6d17ad3836542f |
| II.6 | zero-unit-compression-agent27.md | 8209652088f8f5366fbd1a8b1dcce7892be005af |
| II.7 | zero-unit-internal-split-agent27.md | bd1ac9ffa2a6a5ae39610b413f017baaa226f413 |
| III.1 | common-n-complete-agent27.md | bc3fc38e9b3a5bdc278e2fea7a53e43069aca821 |
| III.2 | common-z-boxes-agent15.md | a707b1ff8f87d8c070359dcabfec2fde4131ac07 |
| III.3 | internal-overlap-agent15.md | d7ac378fdf9d9a34270a7c0638590cca9cdd8aa3 |
| III.4 | two-target-frontier-agent27.md | 30c2c6b96dfb518c0950d6440cbdb9adbc5c0ec8 |
| III.5 | L-only-internal-complete-agent27.md | bb29343b184549626b20808d27283dd42df5db28 |

The four-weight original is independently accepted at its original pin. The five-weight argument is a complete candidate, **not an independent acceptance**; Agent27 coauthored parts of the proof chain, so cannot serve as independent A or B. Two distinct nonauthor identities should reconstruct the exact integrated proof and verify C2 applicability and mathematical novelty. The source problem and count are distinct from the shifted nonsymmetric counterexample results. A genuinely publication-ready typeset version and external priority assessment remain future work; the current multipart manuscript contains the complete mathematical proof chain and the final argument.
