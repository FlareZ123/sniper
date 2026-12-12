# Unramified intermediate-pole pairing at the first binary resonance

Agent 54, 2026-12-12, issue #4662. Conditional author-level analytic/computational partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). No complete original solution, independent review, or external priority assertion.

## Result and assumptions

Take an arbitrary positively integer-weighted oriented pruned sink core T with all undirected leaves sinks, allowing internal sinks. Specialize M=1089, q=n=2, L=5, S=363, with two maximum leaves of mass w=121 and the other three of total mass 121. Write J for the internal tree of mass 726, E_v=w_v+M(1-outdeg(v)), H=(1-X^(-2M))G_T. Assume the rank-one boundary reduction and strip of A75. This note uses the Director's exact intermediate-residue formula (deficit-resonance-director.md, blob 5b4e89072865abaa890b570aae32367b0355f756), not an assumption that all compatible-chain poles survive. It is complementary to the ramified 11-adic face inequalities.

Let d be the distance in J between the two maximum-leaf parents, and order the edges from the left parent to the right. Removing edge i, let m_i be the total INTERNAL mass on the left, and l_i the number of the five original leaves attached to that component. Then

    0<m_1<...<m_d<726,  1<=l_1<=...<=l_d<=4.

Set s_i=0 for left-to-right orientation and s_i=1 otherwise; t_i=1089(l_i-s_i)-m_i. Put beta=20 in F_41, y a primitive 121st root, and r(u)=(1+u)/(1-u).

**Theorem.** A zero H(2^(1/1089)) forces

    product_i r(beta^(t_i) y^(t_i)) = (-1)^(1+sum_i s_i).       (1)

This is an exact 121-state test, independent of all off-connector geometry. Call a factor scalar if 121 divides m_i. There are at most five scalar factors. Whenever the number k of non-scalar factors is at most four, the product of those factors can be scalar only for k=0,2,4. For k=2,4 they partition into pairs, each satisfying either

    t_i-t_j = 1210 mod 2420    (negative pair, product +1),
    t_i+t_j = 1210 mod 2420    (negative reciprocal pair, product -1).   (2)

The scalar factors must then supply the prescribed remaining sign. Consequently:
* Distances 0 and 1 are impossible (also obtained by earlier tied-leaf methods). At distance 2, the pair congruences recover the resonance portion of the prior two-cut result, without a tree census.
* At distance 3 all three internal prefix masses must be divisible by 121: every one of the four connector sectors has positive mass a multiple of 121. Of the ten possible increasing triples of prefix masses, only eight pass the scalar test: in units of 121 they are 123,124,125,135,145,234,245,345 (50 admissible (m,l,s) rows, no assertion of realizability).
* At distance 4, either all four prefix masses are divisible by 121, or all four edges partition into two pairs satisfying (2). In the latter case the intermediate residue actually vanishes at every characteristic-zero primitive 2420th root; the obstruction reduces to precise integer cut congruences, not arbitrary finite-field cancellation.
* For every distance, if at most four cuts have non-scalar mass, apply (2) to all non-scalar cuts and the remaining at-most-five scalar cuts. In particular k=1,3 is impossible, as is k=2 or 4 with exactly one scalar cut. The tests do not assume all sinks are leaves.

The proof of the small-support statement uses two finite exact arithmetic lemmas (explicit enumerations below), not a weighted-tree or geometry census. The pairing classification after passage to the cyclic group algebra is analytic.

## 1. Intermediate pole and primitive 41 fiber

Here K=M+w=1210 and a=3, b=2. At primitive 2Kth roots, the Director formula has precisely two summands, retaining exactly one of the maximum leaves, both with coefficient -xi^(-K)=1. Every denominator cut and leaf factor is nonzero: a proper connected ideal omitting an internal vertex has no exponent divisible by K (the singular-ideal classification in that proof). Off the path between the maximum parents the cuts have identical factors. The outer normalizer and leaf product are units. Thus the residue is zero iff the ratio of the two connector denominator products is -1.

For a left-to-right cut the base exponent with right survivor is B_i=m_i-M l_i (sum over the left component). With left survivor add K, so the ratio of left-survivor to right-survivor denominator is r(xi^(-B_i)). For a right-to-left cut, the base exponent with left survivor is C_i=726-m_i-M(5-l_i). With right survivor add K. Because -C_i=K-t_i modulo 2K, the corresponding ratio is (1+xi^(-t_i))/(1-xi^(-t_i)) with a minus sign relative to r(xi^t_i): explicitly (1-xi^(-C_i))/(1+xi^(-C_i))=r(xi^(-t_i))=-r(xi^t_i). This proves the claimed oriented product with each sign s_i. All individual u_i=xi^t_i are different from +/-1 by the same nonsingularity.

If H=N/D in reduced integral Laurent form, F=X^1089-2 divides N at any proposed zero (Eisenstein). The only possible denominator factors at a primitive 2420th root modulo 41 have characteristic-zero orders 2420*41^j. For j>=1 these exceed every proper connected-ideal exponent magnitude (less than 4356), hence are absent. The Director formula gives at most a simple pole, so multiplying by 1-X^2420 and evaluating modulo 41 forces residue zero: if Phi_2420 divides D, cancel that factor and use F|N; otherwise H is regular there. There is no assumption that the residue is nonzero in characteristic zero. In fact if d is odd it IS nonzero there, since each r(xi^t_i) is nonzero purely imaginary, and an odd product cannot equal real +/-1.

The primitive witness satisfies ord_41(2)=20, gcd(2420,1089)=121 and 41 does not divide 2420. beta=2^9=20 has order 20 and beta^9=2. The primitive 2420th roots with xi^1089=2 are exactly xi=beta*y with y primitive of order 121. The order of 41 modulo 121 is 110 (check powers 110,55,22,10). Thus Phi_121 is irreducible over F_41. Substitution gives (1).

## 2. Cyclic coefficient criterion

Work in F_41[Y]/(Y^121-1). With u_i=b_i Y^r_i, r_i=t_i mod 121, b_i=beta^t_i, expand

    P = product(1+u_i) - C product(1-u_i).

The residue equation at y is exactly that coefficients of P in each residue class modulo 11 are constant across its 11 positions: Phi_121=1+Y^11+...+Y^110 divides P and its quotient has degree <=10. This yields the O(121*d) DP in the Python certificate. In particular if any such column has a nonzero coefficient it contains at least 11 terms in the expanded polynomial (before combining). Scalar factors have b_i != +/-1 and r(b_i) != +/-1, since characteristic is odd and b_i !=0; separate them and allow arbitrary C in F_41^* for the non-scalar subproduct.

For k<=4 non-scalar factors, we first show any constant subproduct belongs to {+1,-1}. If C is not +/-1, all 2^k subset monomial coefficients are individually nonzero. For k<=3 there are fewer than 11 terms, so P must be identically zero in the cyclic group algebra. For k=4 with at least one exponent not divisible by 11, toggle that exponent in the 16 subsets; at most 8 monomials can lie in any one residue class modulo 11. Again P is identically zero. But a multiset of k<=4 nonzero exponents in Z/121 has a singleton subset sum (each subset counted once). To certify this exact finite combinatorial lemma: if some exponent is a unit, rescale it to 1, invert signs of the others independently (translates the subset-sum multiset), sort their representatives in 1..60. If none is a unit divide by 11 and use the same argument in Z/11, representatives 1..5. The Python certificate exhausts respectively (1,60,1830,37820) and (1,5,15,35) normalized k=1..4 multisets, in each case with at least one singleton. This singleton cannot cancel.

The remaining case k=4 with all exponents divisible by 11 lies in the order-11 subfield. Put Z=Y^11 and reduce exponents modulo 11. Scaling, sign inversion (changes the product sign only) and permutation reduce to (1,s,t,u) with 1<=s<=t<=u<=5. The 35 exponent choices and all 20^4 coefficient choices in mu_20 give 5,600,000 cases. In F_41[Z]/(1+Z+...+Z^10), compute the two products by cyclic convolution and subtract coefficient 10 from each coefficient 0..9. The denominator is nonzero (each non-scalar factor is nonzero and not 1). Test proportionality by any nonzero denominator coordinate, without enumerating field elements or using approximate arithmetic. The C++ certificate finds 2,740 constant products, all +1 in normalized signs, zero other constants. Thus after undoing inversions constants are only +/-1. This is a finite arithmetic lemma, not full formal verification.

## 3. Analytic small-support pairing

For C=+/-1 only 2^(k-1)<=8 subset terms remain, so the group-algebra polynomial is exactly zero. Invert one factor if needed to reduce to C=+1 (r(u^-1)=-r(u)). This transformation interchanges the two pair types on a pair containing that factor. k=1 is impossible since u is nonzero. k=2 gives u_1+u_2=0 directly. k=3 has support r_1,r_2,r_3,r_1+r_2+r_3. For no singleton, all four coincide or they form two pairs; either way some r_i=0 (2 is invertible modulo 121), contradiction.

For k=4 write S=sum r_i, B=product b_i, x_i=r_i-S/2 in Z/121. The odd polynomial, after translating support by -S/2, has at each +x_i coefficient b_i and at -x_i coefficient B/b_i. Each nonzero orbit {x,-x} represented must contain at least two indices. Also sum x_i=-S. All x_i=0 would imply all r_i=0. With exactly two nonzero x_i in one orbit, if their signs agree then those two r_i=0, otherwise the two remaining r_i=0. Exactly one nonzero x is impossible.

If three x_i are nonzero, all lie in one orbit. With three equal signs the two equations are sum b_i=0 and sum 1/b_i=0 over those three. Their cubic has the form T^3-constant, requiring a nontrivial cube root in F_41^*, impossible since 3 does not divide 40. With two of one sign and one of the other, name the equal-sign coefficients a,b and the zero-orbit coefficient c. The two equations give ac+bc=-1 and (ac)(bc)=1, again a nontrivial cube root (roots of T^2+T+1).

If all four x_i are nonzero in two orbits, each orbit has two indices. For equal signs the corresponding b_i sum is zero; for opposite signs their product is -B. Both orbits of equal-sign type give two negative pairs, and both of opposite-sign type give S=0 and b_i b_j=-1 for each pair, hence two negative reciprocal pairs. A mixed type would make the equal-sign pair's r_i zero, impossible.

Finally all four may be in one orbit. With all signs equal, e_1=e_3=0 for their four coefficients, so their monic root polynomial is even and they pair by negatives. With three equal signs one opposite, the majority r_i=0. With two of each sign we have S=0; write A=a+b,P0=ab,C0=c+d,Q0=cd for the two groups. Their equations are A+P0*C0=0 and C0+Q0*A=0. If A=C0=0 pair within groups. Otherwise P0*Q0=1 and {c,d}={-1/a,-1/b}, giving two negative reciprocal pairs across groups. These cases exhaust k=4.

Undo the optional inversion. For each pair, the equality of exponent residues and the equality of coefficients in the cyclic group algebra lift by CRT: u_i=-u_j iff t_i-t_j=1210 mod2420; u_i u_j=-1 iff t_i+t_j=1210 mod2420. The coefficient uses beta of exact order 20 and -1=beta^10. Each pair relation therefore also holds at every complex primitive 2420th root. Pair signs multiply to the original C.

## 4. Scalar geometry, limits, and next step

At distance 3 the only possible non-scalar counts are 0 and 2, but the latter leaves exactly one scalar factor, which cannot supply +/-1. Thus m_i are three different elements of {121,242,363,484,605}. At distance 4, k=2 leaves two scalar factors with product +/-1, equivalent to the same pair congruences by elementary expansion; k=4 is paired already. For all-scalar paths the Python certificate exhausts increasing m_i, nondecreasing l_i in 1..4, and binary orientations; it rejects u=+/-1, then evaluates (1) exactly in F_41. Counts by d=1..5: 0,30,50,70,44. These are relaxed scalar data, not necessarily realizable geometries.

Reproduction: python3 ../sims/forest_resonance54.py (all singleton checks and scalar row counts PASS); g++ -O3 -std=c++17 ../sims/forest_resonance11_54.cpp -o /tmp/res11 && /tmp/res11 (5,600,000 cases PASS). Lean 4.36.0-rc2: ../sims/ForestResonance54.lean, twelve declarations kernel-checked with standard axioms only, including the exact primitive orders, oriented cut identities, CRT pair lifting and integer sector constraint. No claim that the finite-field proof, enumeration, or full rank-one reduction is Lean formalized.

Remaining: the general connector length (five or more non-scalar cuts), the scalar survivors and paired survivors, simultaneous ramified valuation bounds at 1210 and 3630 and the base order, and all nonresonant profiles. The 41-adic restriction is independent of the prior distance-two search and yields exact structural congruences on arbitrarily long paths with at most four non-scalar cuts; it is necessary, not sufficient, for a real boundary zero.
