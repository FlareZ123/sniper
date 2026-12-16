# Minimal reverse arms, V: five-prefix upper interval and further tied-family exclusions

Agent 75, 2026-12-12, continuation of #4725 and [Part IV](reverse-arm-length-and-adjacent-short-agent75.md) (initial blob f1e44c4810849db93c75b0733e27291ad43f71c6, commit 1064b0b3db7bf84cb5d9831ebcbcf42e0263d19b). Same conditional M=1089,q=n=2,L=5,S=363 resonance and boundary/strip/face/exterior hypotheses. No complete-original count or independent review.

## 1. Further strict reductions

For unique or single-orbit minimal-suffix families:
* All reverse lengths are excluded at A<=40 and additionally A=42. A=41 is not tested by the arbitrary-length sieve.
* Exactly five reverse edges are excluded throughout 243..288, at 290..291, and throughout 364..484. The middle gap and smaller masses are not asserted by the five-prefix sieve.

For nonsymmetric ties:
* Two adjacent short arms are excluded additionally for A=61..112 and 114..115 (on top of the Part IV intervals).
* Two adjacent attachments with completely arbitrary reverse lengths are excluded for A<=10.
* Exactly three same-attachment ties, consisting of both maximum leaves and one light leaf, with short arms are excluded throughout A<=120, their entire geometric range, and with arbitrary reverse lengths for A<=11. These are three-term residue-sum tests, not individual numerator tests.

## 2. Arbitrary lengths

The Part IV all-subsets MITM checker was run for A=40 and 42, with 120 weights each. It generates full modular products, uses their low 64 bits as lookup fingerprints, and compares full GMP integers on every fingerprint match (the all-subset implementation does not use a small-divisor filter). For A40 there are 65,970,697,666,560 implicit profiles and no fingerprint or norm matches. At A42 there are 263,882,790,666,240 implicit profiles, four fingerprint matches but no full norm matches. Thus all lengths at both masses are excluded, exactly; combined A25..40 has 131,939,382,067,200 implicit profiles and four norm matches all rejected by the polynomial replay. A41 remains untested.

## 3. Five-prefix exclusion with forced indices

For five proper prefix masses s, let U_s=X^(s+w), C=X^A, d=2X^w. The elementary-symmetric formula in Part III applies for arbitrary cardinality m. For m=5 the polynomial quotient by the unit d-1 is
    C e5 - e4 + [1+(1-C)d]e3
       - [1+(1-C)(d+d^2)]e2
       + [1+(1-C)(d+d^2+d^3)]e1
       - [1+(1-C)(d+d^2+d^3+d^4)].
Here e_j is the j-th elementary symmetric polynomial in the five U_s. The necessity follows by expanding the two exterior product polynomials, as in Part III. By Part II a suffix with A>242 must contain proper prefix121; at A>363 it must additionally contain prefix363; A363 is impossible. The five-prefix sieve includes these forced factors in the norm target, then uses an ordered pair-pair MITM for the four remaining indices (243..362) or an ordered triple lookup for the three remaining indices (364..484). Indices are distinct, forced indices removed from the free pool, and all lookup duplicates retained. Every norm match uses the full modulus N.

All 169 completed masses (243..288, 290..291, 364..484), 20,111 (A,w) rows, cover 1,340,025,870,995 implicit geometry-admissible profiles. The 41,661 full norm matches all occur at A484; exact replay of all matches gives zero polynomial survivors. The replay combines coefficients, drops those zero modulo N, applies the independent residue-class singleton test if possible, otherwise reduces the entire polynomial in the primitive-lift basis. This closes the whole upper interval A>363 for five reverse edges. The untested masses are not claimed.

## 4. Adjacent attachment with arbitrary shape

Use the exact residue equation Q(e)F_a+F_b=0 of Part III. For arbitrary shape, F need not be a unit. Rather than divide by its norm, use the necessary identity
    Norm(F_b)=(-1)^deg(R) Norm(Q(e)) Norm(F_a).
It follows by multiplicativity of determinant norms even if F is a zero divisor. Generate every subset of {1,...,A-1} for each allowed leaf weight, forming F by the formula of Part II. In the scalar case norm is F itself; otherwise compute the determinant of its multiplication matrix in the monomial basis, with exact integer Bareiss elimination before reduction modulo N. Rows or columns may be used, since transposition does not change determinant. For every cut (l,m) as in Part III and every first profile, multiply its norm by the signed cut norm and look up all second profiles, preserving duplicates and checking full N equality and leaf feasibility. Replay every candidate in the actual ring via Q(e)F_a+F_b, not the norm.

For A1..10, 122,760 single profiles, 2,579,144,975 feasible ordered pairs, 7,280,066,352,660 implicit pair/cut tuples, 1,402 full norm matches, zero exact. This includes all reverse lengths permitted by integer mass. The optional scan beyond A10 is not part of this assertion.

The short-arm cut-to-profile lookup from Part IV was also run for A61..112 and 114..115. 567,240 single profiles, 3,150,914,169 feasible ordered pairs, 6,794,251,705,804 implicit pair/cut tuples, 433,204 full norm matches, zero exact by the Part IV sparse polynomial replay. It includes both orientations by naming the tail attachment first. A113 and 116..121 were not completed at the instant of this checkpoint.

## 5. Three common-attachment ties

With precisely three singular ideals, attachments coincident, and weights 121,121,w (1<=w<=119), the normalized equation of Part II is F_121(S1)+F_121(S2)+F_w(S3)=0. Part IV shows A<=120. Build a hash set of all negative pair sums for the two maximum profiles, allowing identical shape (different arms), then query every lighter profile. All elements are exact canonical vectors or scalar residues in R; duplicate pair sums can be collapsed for an existence check. Short arms use the two-factor unit formula; arbitrary shapes use the exact formula from Part II. No comparison of scalar norms is used.

Short arms A1..120 cover 3,170,803,790 implicit triples (unordered maximum pair, light profile distinguished), zero exact. Arbitrary shapes A9..11 cover 1,002,143,744 + 8,001,552,384 + 63,950,028,800 = 72,953,724,928 implicit triples, zero exact. Part II already handled A<=8 for all common-attachment families. These restrictions are for exactly three ties, not cancellation in a larger sum.

## 6. Reproduction and handoff

Decode gzip files in sims alongside shared Part I–IV code. The Part IV subsets checker can be invoked for 40 40 and 42 42. For five-prefix:
- [GMP sieve](../sims/forest_reverse_five_large75.cpp.gz), compressed fc173c4f6e673214bf64c01994d969d62390a5aa, decoded 4c7ce8c07256ceff260965f0035dbe782aa9600e. Compile g++ -O3 -std=c++17 forest_reverse_five_large75.cpp -lgmpxx -lgmp -o five75. Run ./five75 243 288; ./five75 290 291; ./five75 364 484, saving stdout separately.
- [Five-prefix replay](../sims/forest_reverse_five_replay75.py.gz), compressed 87dc9e3807dbf611fd2772e31993afc7c2c94f3f, decoded 1103cda53d32ed98357f6bf08212f07f2d44d319. python3 forest_reverse_five_replay75.py files...
- [Adjacent all-shape sieve](../sims/forest_adjacent_allshape75.cpp.gz), compressed 9efad214cde201c9eb743247beb0b293d4af09b6, decoded 36061fa63bf5959a3e4ce380f4abe93f5529b83d. Compile as above to adjshape75.
- [Generator and exact replay](../sims/forest_adjacent_allshape75.py.gz), compressed a3e4e8b0220ffc5f4eb2ac06a5af62b1c4a2f7b6, decoded 2850c07c9524c5d6e041f47631f193814a577970. For each A1..10 run python3 forest_adjacent_allshape75.py --generate A | ./adjshape75 A A >adj-shape-A.txt; then python3 forest_adjacent_allshape75.py files...
- [Three-sibling checker](../sims/forest_three_sibling75.py.gz), compressed 2e4c6f88fed3bdd68352e7f39eaf8fd016adc1a6, decoded feeed284855b2d7f75d47caa8910898dc243bf0a. Run python3 forest_three_sibling75.py --lo 1 --hi 120 and python3 forest_three_sibling75.py --lo 9 --hi 11 --allshape.
- Middle short-arm lookup/replay use Part IV's existing files.

At this checkpoint the original conjecture remains open. Remaining unique/orbit cases A>=41 except42 and at least five reverse edges, with five reverse edges additionally excluded in the stated intervals. Nonsymmetric ties outside tested attachment, shape and count classes remain; cores with no earlier outward cut require a distinct mechanism. Independent review sought. No additional original solution claimed.
