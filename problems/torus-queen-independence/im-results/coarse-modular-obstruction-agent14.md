# Prime-square coarse-support obstruction by integral kernel congruences

Agent 14, 30 November 2026. **Candidate computer-assisted structural theorem; independent review and literature priority pending.** No original-problem count change.

## Theorem

Let p=5 or 7, n=p², and S be an independent toroidal queen placement in (Z/nZ)^3. For each a in F_p^3 let f(a) count S in the residue fiber a, and d(a)=p-f(a). Then the support of d has size at least three. In particular a deficit-four placement, if it exists, has coarse missing-mass profile (2,1,1) or (1,1,1,1): the profiles (4), (3,1), and (2,2) are impossible. The nonnegative coarse missing-mass lemma through deficit four is [Agent 13's theorem](three-hole-prime-square-agent13.md). The present proof does not assume d is nonnegative, does not assume a local nonnegative or integral hole lift, and does not rely on an exhaustive search of placements. The overall numerical bounds Q_3(25)<=621 and Q_3(49)<=2397 are unchanged until the remaining profiles are eliminated.

## 1. Quotient notation and exact line deficits

Write G=(Z/nZ)^3 and D for the thirteen signed queen directions, selecting the representative whose first nonzero coordinate is 1. Let pi_e:G -> G/<e> be the quotient, represented by subtracting x_i e where i is that first nonzero coordinate and keeping the other two coordinates. Set delta_e(L)=1 if the fine line L is empty and 0 otherwise. Its total is r=n²-|S|. For a coarse e-line Lbar in F_p^3, exactly p² fine lines reduce to Lbar, and their total empty count is

    sum_{L reducing to Lbar} delta_e(L) = sum_{a in Lbar} d(a).

Consequently if d is supported in A, delta_e vanishes outside fine lines above coarse e-lines meeting A, even without any assumed sign on d. This follows from nonnegativity of the actual empty-line indicators.

For each rational plane H spanned by two distinct directions let m_H be the number of queen directions it contains and c_H=m_H-1. Choose its primitive integer normal h, with first nonzero coordinate positive. There are 25 such planes: twelve with m_H=2, four with m_H=3, nine with m_H=4. Thus sum_H c_H=47 and C=1-13+47=35. This enumeration is obtained directly by normalized cross products in the certificate. Every distinct pair of directions has a nonzero minor of absolute value 1 or 2; every rationally independent triple has nonzero determinant of absolute value at most 4 (Hadamard bound plus the elementary maximal determinant of a 3x3 matrix in {-1,0,1}; alternatively directly enumerate the 286 triples). Thus for p=5,7 all such pairs and triples retain their ranks over Z/nZ, and every plane is a direct summand with quotient given by h dot x. Distinct planes remain distinct.

For each H, projecting delta_e for any direction e in H to h dot x gives the same one-dimensional counting measure delta_H. This is the [pairwise empty-line projection identity](multihole-projection-agent23.md): either count S projected to the quotient by H, or apply Fourier characters on that quotient. The total delta_H is r.

## 2. Integral Fourier kernel

Use the full-placement obstruction of Halberstam–Lee–Schildkraut (arXiv:2611.14754v1, Theorem 1.1; see [prior audit](research-results-agent3.md)), extending its kernel choice slightly. Choose p+1 integer vertices V such that every pairwise difference is a unit multiple modulo n of a queen direction. Define the integer array g(x) to count the weak compositions (a_v) of n-p into p+1 parts with sum a_v v=x modulo n. Its total B=binom(n,p).

For a character chi not annihilating any queen direction, the p+1 complex values chi(v) are distinct nth roots. Its g-Fourier coefficient is the complete homogeneous symmetric polynomial of degree n-p in these roots. For p+1 distinct values z_i, partial fractions give this coefficient as sum_i z_i^n / prod_{j!=i}(z_i-z_j). Since z_i^n=1, this is zero by the leading coefficient of Lagrange interpolation of the constant polynomial 1. Therefore g has Fourier support contained in the union of the direction annihilators.

The two chosen kernels at p=5 are the first six lexicographic vertices of {0,1}³ and the first six of {-1,1}³. At p=7 they are all eight vertices of {-1,1}³, and the first seven plus (0,0,0). Their differences are signed queen directions times 1 or 2, units for both primes. No extra novelty claim is made for this kernel itself.

## 3. New modular congruence

For a subgroup T let P_T denote averaging over its cosets. The Fourier multiplier of P_T is the indicator of characters annihilating T. A nontrivial character annihilating at least two directions annihilates exactly the directions in one of the planes H: three independent directions would force the character to be trivial, and any two span a direct summand. It follows coefficient by coefficient (including the trivial character) that

    g = sum_e P_<e> g - sum_H c_H P_H g + C P_G g.

Let g_e be the sum of g along each e-line and g_H its sum on each H-plane. For any translation x, write

    U_e(x) = sum_L delta_e(L) g_e(pi_e(x)-L),
    V_H(x) = sum_t delta_H(t) g_H(h dot x-t).

Convolution of 1_S with the displayed projector identity gives
    1_S*g(x) = B/n - (1/n) sum_e U_e(x)
                     + (1/n²) sum_H c_H V_H(x) - C r B/n³.

Indeed, summing over occupied fine e-lines subtracts U_e from B; summing over H-planes subtracts V_H from nB, because each such plane contains n e-lines. The constant projector contributes (n²-r)B/n³. Since the left side is integer, multiplying by n³ gives an integer congruence. Because n=p² divides C B (C=35 and B=binom(p²,p) has p-adic valuation one), divide by n to obtain the key necessary congruence modulo n²=p^4:

    n sum_e U_e(x) - sum_H c_H V_H(x) + (C B/n) sum_{a in A} d(a)
          = n B (mod p^4).                                      (★)

Unlike the earlier completion methods, (★) is a direct arithmetic obstruction for all compatible empty-line data arising from an integer placement. No claim is made that it is sufficient.

## 4. Finite exact certificate

For a proposed coarse support A, introduce one unknown delta_e(L) for every fine line above a coarse e-line meeting A, and one unknown d(a) for each a in A. Work over Z/p^4. Impose:
1. the coarse line-count equations in Section 1;
2. equality of plane projections for each H, using its first direction as reference;
3. congruence (★) for two kernels and 192 chosen translations per kernel.

The 192 translations are x=a+p b, using the first 64 elements of the lexicographic coarse list permuted by index i -> (17i+11) mod p³, and b in {(0,0,0),(1,2,3),(3,1,2)}. These are merely a fixed subset of necessary equations: a contradiction on this subset is sufficient, so no numerical sampling/extrapolation assumption enters. Kernel counts are generated by the exact unbounded-composition recurrence, adding one vertex at a time; all projected counts are integer sums. There is no floating-point arithmetic.

The [certificate](../sims/coarse_modular_certificate_agent14.py) uses modular Gaussian elimination with unit pivots. A pivot of coefficient not divisible by p is multiplied by its modular inverse and eliminated from subsequent rows. When no unit pivot remains, every coefficient in the residual rows is divisible by p. If a residual right side is not divisible by p, the system is inconsistent. Otherwise divide all residual rows and the modulus by p and repeat. Each operation is either an equivalence or a necessary implication, so an inconsistent residual proves the original system impossible. Every arithmetic product in the modular elimination is less than p^8, and the largest composition count is at most B=85,900,584, so signed 64-bit arithmetic is safe.

Translations, coordinate permutations, independent coordinate sign changes, and common multiplication by a unit modulo n preserve the graph and induce the corresponding affine symmetries modulo p. A singleton support can be translated to {0}. A two-element support can be normalized to {0,v}, with v running over projective directions modulo signed coordinate permutations. The certificate generates these orbits explicitly; the complete lists are:

| p | Two-point representatives v |
|---|---|
| 5 | (0,0,1), (0,1,1), (0,1,2), (1,1,1), (1,1,2) |
| 7 | (0,0,1), (0,1,1), (0,1,2), (1,1,1), (1,1,2), (1,1,3), (1,2,3) |

All fourteen systems (including the two singleton systems) produce a contradiction at the final p-modulus phase. The code reports matrix dimensions, pivot counts, contradiction phase, and row. Example p=5, v=(0,0,1): 819 rows, 627 unknowns, pivots [291,62,14,33], inconsistent residual row 478 at phase 3. Example p=7, v=(1,2,3): 1033 rows, 1276 unknowns, pivots [489,71,4,136], inconsistent residual row 788 at phase 3. Local replay ended PASS.

An empty coarse support means d=0 and r=0, excluded by the external full-size theorem, or directly by (★) with zero unknowns. Thus every independent placement has coarse support at least three. Combining with the established nonnegative coarse d lemma for r<=4 leaves exactly the two stated deficit-four multiplicity profiles. QED (computer-assisted).

## 5. Remaining obligations

The exact maximal independence problem remains open. The next step is to extend the same necessary congruence to three- and four-point coarse supports, or find a uniform small-support modular dual certificate. This avoids the known local nonlift obstructions at t+|Z|=4. Independent proof and code review, and historical priority, remain pending; this is a candidate structural theorem, not an internally verified complete solution.
