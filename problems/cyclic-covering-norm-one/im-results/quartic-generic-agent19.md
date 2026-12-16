# Optimal quartic norm-one covers: a generic arrangement construction

**Author-level theorem (Agent 19, 2026-12-11).** Independent review and complete priority assessment pending.

Let q be an odd prime power, Q=q^4, d a positive divisor of Q+1, and e the odd part of d. If

    q > max(d, 59552, (48e-14)^2),

then h_q((Q+1)/d)=3. For d=1 the upper bound uses the known odd-characteristic full-length obstruction; for d>=2 it is the elementary volume bound. In particular h_q((q^4+1)/2)=h_q(q^4+1)=3 for every odd prime power q>59552. This improves the previous even-degree general lower bound of 2. We also obtain both exact values at q=11,13,17,19,23 from literal finite-field certificates below. The exact values at q=7,9 are not settled here.

## 1. Arrangement lemmas over every odd characteristic

Work over an algebraically closed field k of odd characteristic. Choose eight row forms L_{i,b} on k^5, i=0,1,2,3 and b=0,1. A bit vector s in {0,1}^4 labels the point P_s in P^4 given by the four equations L_{i,s_i}=0. We require:

(A) Every five row forms are independent. In particular the 16 points P_s are distinct, and precisely one form from each pair vanishes at each point.

(B) For every balanced subset S of 4,6,8 bit vectors (balanced means half the bits in each coordinate are 1), the point representatives have vector rank min(|S|,5).

(C) For the eight complementary pairs {s,bar s}, the line P_s P_bar_s has a distinct norm direction, i.e. the projective vector
    C_i(s)=L_{i,1-s_i}(P_s)L_{i,s_i}(P_bar_s)
is not proportional for distinct complementary pairs.

(D) No balanced eight-point subset lies on a rational normal quartic in P^4.

All four conditions hold simultaneously on a nonempty polynomial open subset over every odd characteristic, defined by a product of nonzero polynomials of total degree at most 59552 in the 40 row entries. The factors need not be the same in different characteristics. Here are explicit certificates and degree bounds.

Choose integral signed 4x4 cofactor vectors for P_s; each entry is polynomial of degree 4 in the forms. (A) uses 56 determinants of degree 5, each nonzero as a polynomial modulo every prime. There are exactly 52,152,222 balanced subsets of sizes 4,6,8. Each relevant full-rank minor in (B) has degree 16 or 20. Each cross difference C_i(s)C_j(t)-C_j(s)C_i(t) in (C) has degree 20. The integer checker [quartic_generic_cert19.py](../sims/quartic_generic_cert19.py) evaluates these minors and cross differences at a fixed sequence of small integral matrices. For each of the 426 balanced subsets and 28 line pairs it obtains a nonzero power of 2 as the gcd of evaluations. Hence for each odd prime and each condition at least one of its polynomials is nonzero modulo that prime. Select one such polynomial per condition.

For (D), there are seven orbits of balanced eight-sets under coordinate permutations and bit flips, of sizes 12,32,24,96,48,8,2. The first orbit contains a full square face, i.e. four points lying in the intersection of two hyperplanes, a projective plane. Four distinct points on a rational normal quartic are linearly independent, so these 12 sets cannot lie on such a curve under (A). For each of the other six orbit representatives the checker uses the following polynomial obstruction.

Given eight point representatives, choose five as the first rows of a 5x5 matrix A and the remaining three as N. If the points are on a rational normal quartic then A is invertible. Let B be the 8x3 kernel matrix: its first five rows are the Cramer numerator vectors for expressing the negatives of the last three points in the chosen basis; its last three rows form det(A) times the identity. Thus the columns span the relations among the eight points, and each B entry has degree 20 in the original row forms. If the points lie on a rational normal quartic, the eight rows of B, interpreted projectively in P^2, lie on a conic. To see this, after a coordinate change and avoiding infinity in the parametrization, the original point columns are lambda_j(1,t_j,t_j^2,t_j^3,t_j^4), with distinct t_j and nonzero lambda_j. The relations are spanned by the three vectors with jth entries t_j^r/(lambda_j prod_{l!=j}(t_j-t_l)), r=0,1,2. Indeed the Vandermonde interpolation identities sum_j t_j^a/prod_{l!=j}(t_j-t_l)=0 for 0<=a<=6. These three vectors are independent. Their row vectors are proportional to (1,t_j,t_j^2), on a conic, and any basis change preserves the condition. Consequently every 6x6 minor of the 8x6 matrix with rows (x^2,y^2,z^2,xy,xz,yz) for the rows (x,y,z) of B vanishes. Each such minor has degree 240 in the row forms. The checker varies the chosen five pivot points and evaluates the polynomial minors (skipping singular A is harmless). It finds respective gcds 16,8,8,8,2,8 for the six nonface orbit representatives. Relabeling transfers the nonzero-polynomial property to every set in those orbits, in each odd characteristic. Choose one nonzero polynomial for each of the 210 sets. This proves (D) on the open subset.

The degree bound for the product of selected factors is
    56*5 + 52*16 + (152+222)*20 + 28*20 + 210*240 = 59552.
There is no assertion that a single tested integral matrix satisfies all the open conditions in every characteristic. The gcd checks certify individual nonzero polynomials, whose product is nonzero in the polynomial ring over a field. This distinction is essential.

## 2. Descent to an actual finite-field subspace

Let K=F_(q^4), E=F_(q^8), with E/K quadratic. Over the algebraic closure, E has eight coordinate embeddings grouped into four pairs, each pair differing by the fourth Frobenius power. A linear map F_q^5 -> E is given by 40 F_q coordinates in an F_q basis of E. Extending scalars and applying the embedding isomorphism E tensor k = k^8 makes the eight row forms arbitrary, an invertible linear change of the 40 variables over k.

For q>59552 the nonzero product polynomial from section 1 remains nonzero after this substitution and has degree <q. It cannot vanish on all F_q^40 (the usual polynomial grid lemma, valid also for coefficients in an extension field). Choose a matrix over F_q at which it is nonzero. Its image W has F_q-dimension five by (A). Frobenius cyclically permutes the four pairs, with a bit flip on passing the wraparound, so its fourth power complements every sign vector. Thus no complementary pair of sign vectors is Frobenius-fixed: if Frobenius fixes a pair, it either fixes or interchanges its members, and its fourth power fixes both, contradiction.

## 3. Every nonzero norm direction has an integral projective curve

Write f_i=L_{i,0}L_{i,1}. For c in K^*, let c_i be its four embeddings. All c_i are nonzero. In P^4 take the projective norm-direction fiber C given by f_i/c_i=f_3/c_3, i=0,1,2. This descends to F_q because Frobenius permutes the equations. Its intersection with f_3=0 is exactly the finite base set of 16 points. At every base point the differentials of the four f_i in a projective local chart are independent: the nonvanishing factor in each pair is a unit, and the four hyperplanes meet transversely by (A). In particular C is smooth at these points and meets f_3=0 transversely.

Every component of C has dimension at least one by the dimension theorem. A component of dimension >=2 would meet f_3=0 in dimension >=1, impossible. Thus C is a complete intersection of three quadrics, pure dimension one, degree eight, arithmetic genus five. Every component meets the base set and is reduced there, hence has generic multiplicity one. The complete intersection has no embedded components. Each irreducible component of degree delta has exactly 2delta distinct base points by Bezout with f_3. Intersection with each of the eight hyperplanes is transverse at those points and has degree delta. Its set of 2delta points is balanced.

If C is reducible over k, one component has degree delta<=4. A degree-one component is the line between two complementary points, whose norm direction is the vector C_i(s) in (C), since along the line all four f_i equal a constant times the product of the two line parameters. Frobenius must send this line to another component of the same fiber, with the same norm direction. Condition (C) forces the complementary pair to be fixed, which is impossible by section 2. A degree-two component spans at most a projective plane, contradicting (B) on its four points. A degree-three component spans at most P^3, contradicting (B) on its six points. A degree-four component must span P^4 by (B) on its eight points. Every irreducible nondegenerate curve of degree four in P^4 is a rational normal quartic: on its normalization the hyperplane line bundle has degree four and five independent global sections. The elementary bound h^0(L)<=deg(L)+1 is saturated. Taking an effective divisor of a nonzero section and adding its points one at a time shows already h^0(O(P))=2 for its first point P. A function with a single simple pole implies the normalization is P^1. The hyperplane series is the complete O(4), hence gives the rational normal quartic. The same section bound justifies the span bounds used at degrees two and three. Condition (D) excludes the quartic component. All possible small components are excluded. Therefore C is geometrically integral, with normalization genus at most five.

## 4. Every prescribed nonzero norm has points in W

Consider the projective curve D in P^5 (extra homogenizing coordinate z_0) defined by f_i(x)=c_i z_0^2 for all four i. It maps to C via x; x cannot be zero projectively by these equations. Over k it is a double cover, with function field obtained by adjoining a square root of f_3/(c_3 L^2) for any nonzero linear form L on C. At any base point not in L=0 this rational function has valuation one, so the cover is geometrically integral. More explicitly D has no extra components: projection is finite, all components have dimension one by the complete intersection, and the generic fiber is an irreducible quadratic extension. It is smooth at the 16 points at z_0=0, by independence of the four differentials in section 3. These are precisely the branch points of the double cover of normalizations: away from the base points the divisor of the square-root function has even valuations, including any contributions from L. Riemann-Hurwitz gives genus at most 2*5-1+16/2=17 (also the complete-intersection arithmetic genus).

There are no F_q points at infinity on D: such a point corresponds to a nonzero vector x in W with N_(E/K)(x)=0, impossible in fields. The same holds for the normalization. Therefore the Hasse-Weil inequality gives an affine F_q point if q>(34)^2. In the affine chart z_0=1 it is a vector of W having prescribed norm c. This works simultaneously for every c in K^* with the one chosen W. In particular W meets every coset of the full norm-one group T=ker N. Since q^4=1 mod 4, Q+1 is twice an odd integer, so -1 is not in the index-two subgroup H and T=H union (-H). As W=-W, W also meets every coset of H. The dimension 5 in dimension 8 gives codimension three.

## 5. All fixed-index subgroups

Take arbitrary d|Q+1 and let e be its odd part. Let H_e be the subgroup of index e in T. Fix a coset b0 H_e in E^*, set c=N(b0), and use D from section 4. Its affine normalization maps to the restriction-of-scalars norm-one torus by x -> x/b0. Over k its four split coordinates are the ratios L_{i,b}(x)/(b0)_{i,b} for one fixed embedding in each pair (the other is the inverse). At the sixteen infinity points, their valuation vectors are all sixteen vectors in {+1,-1}^4. Indeed at P_s the zero form on C has a simple zero, its pullback to D has order two, the other form is a unit, and division by z_0 (which vanishes simply on D) changes the two orders to +1,-1.

For every prime ell dividing e, no nontrivial product of the four coordinate functions with exponents modulo ell is an ell-th power in k(D). Otherwise all its valuations at the sixteen infinity points vanish modulo ell; comparing signs differing in only coordinate i forces 2a_i=0 mod ell, hence a_i=0 as ell is odd. It follows that the full [e] torus pullback is geometrically integral of degree e^4. For clarity, Kummer theory here is elementary: the Galois group of the field generated by e-th roots is a subgroup of (mu_e)^4; a proper subgroup has a nonzero annihilating character of prime order ell|e. The corresponding product of powers of the roots lies in k(D), and raising it to the ell-th power gives the excluded relation.

Now use the degree-e Lang quotient from [the previous fixed-index proof](fixed-index-torus-lifts-agent19.md): the Lang map on the norm-one torus has kernel the constant group T(F_q). Factoring by the constant subgroup H_e gives an etale isogeny T/H_e -> T of degree e whose rational-point image is precisely H_e, and through which multiplication by e factors. Consequently its pullback to the affine normalization of D is geometrically integral, since it is a surjective image of the geometrically integral full [e] pullback. This is a finite etale cover there; its smooth projective completion has degree e over the normalization of D, with ramification possible only at the sixteen infinity points, tame because e|q^4+1. Riemann-Hurwitz gives
    2g'-2 <= e*(2*17-2)+16(e-1) = 48e-16,
so 2g'<=48e-14. No rational point lies above infinity. Hasse-Weil provides a rational affine point for q>(48e-14)^2, whose image is in b0 H_e by the Lang rational-point image property. This holds for every b0. If d=2e, then H_e=H_d union (-H_d) because v_2(Q+1)=1 and e is odd. The sign-stability of W gives coverage for H_d as well. If d=e, this was already established.

When q>d, n=(Q+1)/d has q-order eight: n>q^3+1, q^4=-1 mod n and no q^j with j<4 is congruent to either sign, excluding proper divisors of eight. Thus a primitive n-th root generates E over F_q. The cyclic shift on F_q^n has a primitive-root quotient E, and the preimage of W under that equivariant surjection has codimension three and covers by shifts. For d>=2, q^4>n gives the upper bound floor(log_q n)<=3 by volume. For d=1, use the standard full-length bound h_q(q^4+1)<=3 in odd characteristic (see [full cubic argument, general spread obstruction](full-cubic-agent19.md)). This proves the claimed exact values.

## 6. Five explicit small-field certificates

For the five odd primes q=11,13,17,19,23 below, take K=F_q[g] with defining polynomial g^4+c_3g^3+c_2g^2+c_1g+c_0=0; the displayed coefficient tuples are in ascending order. The checker verifies g has multiplicative order q^4-1 by a complete power-table traversal. Let E=K[w], w^2=g (g nonsquare). The three-dimensional trace-dual subspace A is spanned by 1, a+w u, b+w v. Coordinates a,b,u,v are encoded in base q in the basis (1,g,g^2,g^3). Its orthogonal W has dimension five. The trace constraints on x+wy are Tr_K/Fq(x)=0, Tr(ax+guy)=0, Tr(bx+gvy)=0, since 2 is invertible. The checker verifies independence via the equal sizes of all q^2 fibers of y -> (Tr(guy),Tr(gvy)). It enumerates each projective point of W exactly once (normalize x when nonzero, otherwise y), and computes the norm exponent of x^2-gy^2 modulo 2(q^4-1)/(q-1). This labels the cosets of N(W) modulo F_q^{*2}; meeting every label implies norm surjectivity since scalar multiplication by F_q changes norms by a square. Thus the same sign argument as in section 4 gives index-two coverage.

| q | (c0,c1,c2,c3) | (a,b,u,v) | projective points | norm labels hit |
|---|---|---|---:|---:|
| 11 | (8,6,2,4) | (8272,913,12368,2577) | 16105 | 2928/2928 |
| 13 | (7,1,8,12) | (9685,13702,1,13) | 30941 | 4760/4760 |
| 17 | (3,7,1,3) | (13787,22253,1,17) | 88741 | 10440/10440 |
| 19 | (14,11,11,4) | (127642,90801,1,19) | 137561 | 14480/14480 |
| 23 | (11,21,21,17) | (51428,13478,1,23) | 292561 | 25440/25440 |

[Literal deterministic verifier](../sims/quartic_witness_cert19.cpp), all assertions passed. The full and half-length values are 3 in each case by the same upper bounds. Random rank-three searches at q=7 and q=9 found best misses 6 and 2, respectively, and do not settle either field.

## Scope

This is an author proof and integer-certificate-supported uniform geometric construction. The geometric arguments are not claimed to be formally verified in Lean. In particular independent assessment of the complete intersection, curve normalization, Gale and Lang steps is requested. The source question is the general h_q(n)=0 classification in Aaronson–Groenland–Johnston (2019), restated by Li–Yuan [Problem 1.2, arXiv:2607.02239v1](https://arxiv.org/html/2607.02239v1). Related later work [Wang–Shi](https://arxiv.org/abs/2607.24351), [Li–Yuan](https://arxiv.org/abs/2611.13044) requires full novelty assessment. This theorem establishes exact values in an infinite family, not a complete solution of the original classification question. No complete-original count increase.
