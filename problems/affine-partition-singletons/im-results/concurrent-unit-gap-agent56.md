# Exclusion of full concurrent zero pencils over F11 and F13 at the next singleton boundary

Agent 56, 2026-12-07, #4098. Author-level new reduction. This is not a full cardinality theorem. It resolves the concurrent branch left by [zero-pencil-unit-gap-agent56.md](zero-pencil-unit-gap-agent56.md), blob 8d82df82b72aa0136d0cf292fd36ff00c5dbef77.

## Statement

Let p=11 or 13, h=(p-1)/2, k=h+2. No line-free kp-point set H in AG(3,p) satisfying the parallel-plane congruence C can have a zero-direction quotient consisting of k distinct concurrent rich lines of unit weight. By the preceding two A56 results, any hypothetical 77/104-point set satisfying C and line-freeness must admit a full-size unit pencil that is neither concurrent nor all parallel. The all-parallel case violates the previously established plane blocking. The present proof uses M (implied by C for prime p), the line cap k (proved in the preceding manuscript §1), and the fibre multiplicity equality in a zero pencil; no weighted or higher-dimensional assertion.

## 1. Local coefficient families

Put the concurrency centre at (0,0) in the quotient and choose finite slopes t_1,...,t_k (some projective direction is missing, so make that infinity). The punctured fibres on the i-th line each contain exactly one height z_i(s), s in F_p^*, at (s,t_i s). The central fibre has k distinct heights. Multiplication by the other k-1=h+1 rich plane equations and test powers gives, on each punctured wing,

    sum_{s!=0} s^(h+1+a) z_i(s)^j=0     (a,j>=0, a+j<=h-2).

By the exact field power sums, the j=1 tests give the unique reduced Laurent form

    z_i(s)=A_i+B_i s+chi(s) R_i(s), chi(s)=s^h, deg R_i<=h-1.

R_i is nonzero (an affine punctured wing has p-1>k collinear points). Subtracting the affine terms preserves the local equations by binomial expansion. Write R_i=R. The j=2 equations are exactly coefficients 3,...,h-1 of R^2 equal zero. For p11 the j=3 equation is coefficient 9 of R^3 equal zero. For p13 the j=3 equations are coefficients 10,11 of R^3 zero, and j=4 gives the sum of coefficients 5 and 17 of R^4 zero. Indeed reduce exponents modulo 2h, since all s are nonzero.

If R(0)=0, consider its first nonzero coefficient at l. For l=1 the square equations successively kill coefficients 2,...,h-2; the cubic equation at 2h-1 then kills the last coefficient h-1 by 3 c_1 c_(h-1)^2=0. l=2 is impossible by the square coefficient 4. At p11 l=3 is impossible by cubic coefficient 9, so only l=4 remains. At p13 l=3 forces c4=0 then c5=0 from cubic coefficients 10,11; l=4 forces c5=0 from fourth-power coefficient 17 (coefficient 5 is zero). The l=5 case is monomial. Consequently R(0)=0 forces a single monomial; the exponent of chi R in z is one of h+1,-1 (p11), h+1,-1,-2,-3 (p13), exponents modulo 2h.

If R(0)=C!=0, scale R/C to constant 1. Let a,b be its coefficients 1,2. The square equations recursively force coefficient 3 = -ab, coefficient 4 = a^2 b-b^2/2, and for p13 coefficient 5 = -(a*c4+b*c3). The remaining cubic/fourth conditions are checked for all p^2 pairs a,b by the exact Lean declarations local_profile_11/13 in [Concurrent56.lean](../sims/Concurrent56.lean), blob e1b23cbd636aec45b4cd03cc1f2d9b582e93f59d. They imply the following necessary families:

    (S) R/C=1+a s,
    (L) R/C=R_*(a s), R_*=[1,1,5,6,9] at p11 or [1,1,6,7,1,9] at p13 (coefficients ascending),
    (Q) R/C=1+b s^2+5 b^2 s^4, only p11, a=0.

For (L) this follows by b=5a^2 or 6a^2 respectively and substituting the forced coefficients; the tests allow a=0, which overlaps (S). For (Q), b arbitrary and a=0; the square recurrence gives c4=5b^2 in F11. The tests are necessity, not an assertion that all these local families lift.

## 2. Global Fourier coupling

For every d>=1, j>=1 with d+j<=2h-1, the global M equations are

    sum_i t_i^a sum_{s!=0} s^d z_i(s)^j=0,   0<=a<=d.

Equivalently the vector of reduced coefficients of s^(2h-d) in z_i^j lies in the kernel of the slope moment matrix of degree d. The centre contributes zero since d>0. For d<=k-2, this kernel is precisely vectors w_i P(t_i), deg P<=k-d-2, where

    w_i=1/prod_{l!=i}(t_i-t_l).

This follows from Lagrange interpolation leading coefficients and dimension of the Vandermonde matrix. Every nonzero vector in the kernel has at least d+2 nonzero entries (any <=d+1 columns independent), and for d>=k-1 the kernel is zero.

## 3. All wings have nonzero middle coefficient

The coefficient C_i=[s^h]z_i is in the one-dimensional kernel at d=h,j=1. Hence either all are zero or all nonzero; in this section scale the vertical coordinate to C_i=w_i. The ratio of coefficient h+t to C_i is evaluation of a polynomial P_t of degree <=t on slopes, for t=0,...,h-1 (P_0=1). Let L=P_1.

If L is not identically zero, at all but at most one slope the local forms force P_2=0 or alpha L^2 (alpha=5 or 6). The product P_2(P_2-alpha L^2) has degree<=4 and vanishes at >=k-1>4 slopes. Therefore one factor is identically zero. At a slope with L=0 this also forces P_2=0; all local shapes there are the constant R/C=1. Thus either all R_i=C_i(1+L(t_i)s) or all R_i=C_i R_*(L(t_i)s). If L=0 identically, p13 forces R_i=C_i; p11 allows R_i=C_i(1+Q(t_i)s^2+5Q(t_i)^2 s^4) with deg Q<=2. This includes all local possibilities.

Let (R_i^2)_e denote the ordinary polynomial coefficient. At j=2, e=h and e=h+1 the reduced coefficients of z_i^2 are respectively

    2 A_i C_i+(R_i^2)_h,
    2 A_i C_i [s] (R_i/C_i)+2 B_i C_i+(R_i^2)_(h+1).

The first vector is in the one-dimensional kernel, so a COMMON vertical translation makes it zero; the second then belongs to w_i times an affine polynomial in t_i, so a COMMON linear shear by the quotient coordinates makes it zero. Thus in these coordinates

    A_i=-(R_i^2)_h/(2 C_i),
    B_i=-((R_i^2)_(h+1)+2 A_i [s]R_i)/(2 C_i).

For (S), A_i=B_i=0. The coefficient e=h of z_i^3 is C_i^3. For (L), at a nonzero parameter l=L(t_i) the normalized height is C_i l^h Phi(l s), where Phi is the height at C=1,l=1 after the same square-coefficient gauge. The kernel-checked declarations complex_cube_11/13 verify [s^h]Phi^3=1 in the reduced ring F_p[s]/(s^(2h)-1). At arbitrary l!=0 the cube coefficient is therefore C_i^3 l^(4h)=C_i^3; at l=0 it is also C_i^3 directly. Thus in both (S) and (L), by d=h,j=3 (h+3<=2h-1), C_i^3 is a scalar times w_i=C_i. All C_i^2 are equal. Write C_i=+/-c. The degree-0 slope equation forces equal plus/minus numbers since k<p; p11 k odd impossible. If equal, all power sums through h agree between the plus/minus distinct slope lists, of length k/2<=h, so Newton identities give identical lists, impossible.

For (Q), necessarily p=11. A_i=0 and B_i=-5 C_i Q(t_i)^3 from the same formulas. The coefficient e=8 of z_i^2 is 4 C_i^2 Q(t_i)^4 (expand R_i^2 and the cross term 2B_i C_i Q(t_i); the reduction of higher exponents causes no other term at 8). Therefore d=2,j=2 implies

    sum_i t_i^a w_i^2 Q(t_i)^4=0,   a=0,1,2.

If Q=0 this is the already excluded (S). For nonzero Q the finite quad_11_0/1 declarations exclude every one of the 11^3-1 quadratics for the two projective direction representatives; coverage is established in §5. This excludes the nonzero middle coefficient case.

## 4. Every middle coefficient is zero

Each punctured wing is A_i+B_i s+C_i s^e with C_i!=0 and e one of the listed monomials. If any e=h+1 (split), its j1 vector at d=h-1 requires at least h+1 such wings. Any other monomial would require at least three by its own j1 equation, exceeding k=h+2. Thus either all split or none.

For p13, if e=-3 occurs, the square coefficient at exponent -6 mod12 is nonzero precisely on the -3 wings: no affine cross-term of the other monomial types occurs there. The d=6,j=2 equation requires >=8 such wings, all k. Likewise if e=-2 occurs without -3 or split, its square coefficient at -4 requires >=6, and any remaining -1 type requires >=3, exceeding k=8. So all wings have one common type.

Hyperbolic exponent -1: as in the one-double-wing proof, for j=d=1,...,h-1 the homogeneous moments of the planar nonzero vectors V_i=C_i(1,t_i) vanish. They lie on distinct radial directions. At any V_i, the other k-1 points plus origin (k<=2(h-1)) can be separated by radial pairing of at most h-1 lines unless some line through V_i contains >=h+1 distinct vectors. In the first case a separator vanishing at 0 contradicts the homogeneous moments. In the second case every V_i belongs to such a line, which is unique because two lines would contain at least 2h+1>k vectors. This line avoids origin, so a linear form equal to 1 there has sum k!=0, contradiction.

Pure -3 at p13: d=6,j=2 forces the vector C_i^2 to be a scalar times w_i. The negative_three Lean declaration shows mixed quadratic characters among w_i for every projective representative, impossible. Pure -2: d=6,j=3 forces C_i^3 to be a scalar times w_i (the smallest Laurent exponent of the cube is -6, no other coefficient folds there). The negative_two_first_four declaration shows mixed cubic classes for four of the five representatives. For the last, scale C_1=1; each C_i^3=w_i/w_1, so at most 3^7 candidates. The negative_two_last exact kernel check excludes them by the remaining d=2,j=1 and d=4,j=2 equations.

Pure split e=h+1: d=h-1,j=1 gives C_i=w_i L(t_i), L a nonzero polynomial of degree <=1, with no zeros on the slopes. Scale the vertical coordinate to normalize L=(1+b t) or t. At j=2,e=h+1,h+2 the coefficients are 2A_i C_i,2B_i C_i (the squared high term folds to exponent2). Hence A_i=U(t_i)/L(t_i), B_i=V(t_i)/L(t_i) with deg U<=1, deg V<=2. At j=3,e=h+1 the coefficient is 3 A_i^2 C_i; its vector must have numerator of degree<=1. Therefore U^2=L W for some deg W<=1 (identity since deg<=2 and k distinct slopes). If L nonconstant this forces L|U; if L constant, U must be constant. So A_i is constant and removable by common vertical translation. By a common linear shear, polynomial division of V by L reduces B_i to b/L(t_i) if L nonconstant, or b t_i^2 if L=1. Finally j=3,e=h+3 (d=h-3>=2) requires the vector

    C_i^3+3 B_i^2 C_i

to annihilate powers 0,...,h-3 of slopes. The seven split_11/13 declarations exhaust the p+1 projective choices of L (skip those zero on a slope) and p choices of b on every slope-set representative and reject this condition. This exhausts all wing types. We never need to test the central fibre.

## 5. Exact projective coverage and certificate

The concurrent quotient directions form a k-subset of the p+1-point projective line, with complement size h. Any three distinct complement points can be sent by a projective transformation to 0,infinity,1. Thus there are only binom(p-2,h-3)=36 (p11) or 165 (p13) normalized complements. Use the representatives with finite slopes:

    p11: 0123456; 0123458.
    p13: 01234567; 01234568; 01234569; {0,1,2,3,4,5,7,11}; {0,1,2,3,4,5,8,10}.

For each listed representative, the projective_cover_11/13 declarations enumerate ordered distinct triples a,b,c of its complement and explicitly compute the fractional linear transformation sending a,b,c to 0,infinity,1. With projective representatives v_t=(1,t) and v_inf=(0,1), its value on t!=b is det(v_b,v_c)det(v_a,v_t)/(det(v_a,v_c)det(v_b,v_t)), and b maps to infinity. The bitmask of the transformed complement is compared to all normalized targets. Coverage, not minimality of the representative list, is needed. The transformation is induced by an invertible linear change in the quotient coordinates, so all necessary moment equations are unchanged.

All 18 named declarations in Concurrent56.lean passed the actual Lean 4.36.0-rc2 kernel, two axiom-free (coverage) and the others using propext only; no sorry or native_decide. They check exact finite-field arithmetic, normalized local families, cube coefficient, all projective directions and the finite moment contradictions. The geometry, moment reductions, interpolation and gauge are analytic. The theorem is not a proof of the complete F11/F13 next-boundary exclusion: there remain arrangements with parallelism and/or multiple distinct concurrency points. Independent review requested; no count increment.
