# A trace-energy obstruction: no abelian (2160,255,30) difference set

**Status (2026-12-15):** author-derived, complete analytic exclusion of this parameter set in every finite abelian group. This is a finite parameter theorem for Lander's conjecture, not a proof of Lander's general conjecture. Independent review and full priority assessment pending.

## Theorem

There is no (2160,255,30) difference set in any finite abelian group. In fact, for every abelian group H of order 27, there is no integral coefficient function b on C_2 x H x C_5 with coefficients in [0,8], sum 255, and all nonprincipal Fourier coefficients of absolute value 15.

Here the latter statement is stronger than needed: a difference set D would project to precisely such a function via the quotient of its 2-Sylow subgroup of order 16 onto C_2, keeping its entire odd part H x C_5. The kernel has order 8. The difference-set identity gives |chi(D)|^2 = k-lambda = 225 for each nonprincipal character.

## 1. Parity locks the Fourier phases

Write A=H x C_5, |A|=135, and b_0,b_1 for the two slices of b on A. Put B=b_0+b_1, E=b_0-b_1. Their trivial Fourier coefficients satisfy Bhat(1)=255, Ehat(1)=+/-15, so after interchanging slices we have sum b_0=135, sum b_1=120.

Let chi be a nonprincipal character of A, of odd order d dividing 135. Both x=Bhat(chi), y=Ehat(chi) are in Z[zeta_d] and satisfy x*xbar=y*ybar=225.

The primes 3 and 5 are self-conjugate modulo d: the 3-free part divides 5, where 3^2=-1, and the 5-free part divides 27, where 5^9=-1 (mod 27). Explicitly, in the cyclotomic field Q(zeta_d), the decomposition group of a prime above p contains complex conjugation when a power of p is -1 modulo the p-free part of d (the inertia group covers the p-primary part). Thus complex conjugation fixes every prime above 3 or 5. From x*xbar=15^2, each such prime has v_P(x)=v_P(15), and at all other primes x is a unit. Consequently x/15 is an algebraic integer unit, all of whose complex conjugates have absolute value 1. Kronecker's theorem makes it a root of unity; the roots of unity of Q(zeta_d), for d odd, are precisely the 2d-th roots. The same applies to y. Hence x=15*s*zeta_d^t, y=15*s'*zeta_d^u for signs s,s' in {+1,-1}.

Since B-E=2b_1, we have x=y (mod 2 Z[zeta_d]). Modulo any prime above 2 the signs coincide and 15 is a unit. Distinct d-th roots of unity stay distinct in characteristic 2, as d is odd. It follows that t=u modulo d. Therefore y=x or y=-x, and exactly one of b_0hat(chi), b_1hat(chi) is zero, while the other is x (a signed root of unity times 15).

This phase-lock assertion is valid for *all* nonprincipal characters, not just primitive characters or those with cyclic kernel. It is the only use of 3-self-conjugacy in the proof.

## 2. Row congruence and the small marginals

Set zeta=zeta_5. For each h in H and s in {0,1}, define

    R_s(h) = sum_{j=0}^4 b_s(h,j) zeta^j.

For every character xi of H, the Fourier coefficient of R_s at xi is b_shat(xi,zeta); since the C_5 character is nontrivial this is either zero or 15 times a root of unity. In particular it is divisible by 5 in the integers of Q(zeta_135). Fourier inversion over H, whose order 27 is coprime to 5, shows that each R_s(h) is divisible by 5 in that ring. As R_s(h)/5 lies in Q(zeta_5) and is an algebraic integer, it belongs to Z[zeta_5]. Expressing R_s(h) in the integral basis 1,zeta,zeta^2,zeta^3 now yields

    b_s(h,0) = b_s(h,1) = ... = b_s(h,4) (mod 5).

Together with 0 <= b_s <= 8 this means that each row is either constant, or takes precisely two values r and r+5 with 0 <= r <= 3. In a nonconstant row let K_s(h) be the number of entries equal to r+5 (thus 1..4); for a constant row put K_s(h)=0. The row mean

    c_s(h) = (sum_j b_s(h,j))/5

is a nonnegative integer and is at least K_s(h). In a nonconstant row c_s(h)=r+K_s(h). The totals are sum c_0=27, sum c_1=24. For every nonprincipal xi on H, exactly one of c_0hat(xi),c_1hat(xi) is zero and the other has absolute value 3, by section 1 applied to (xi,1).

Define integer functions on H

    f = 2 - c_0 - c_1,   g = c_0 - c_1.

Both have sum 3 and Fourier coefficient magnitude 3 at EVERY character (at the principal character the coefficient is 3). Parseval gives

    sum_h f(h)^2 = sum_h g(h)^2 = 9.

We have f<=2, f>=-2, and -2<=g<=3: a value -3 would consume the entire squared norm and force sum -3. Since 2*c_s=2-f +/- g, every c_s is at most 3. Moreover:

**Marginal spike lemma.** If c_s(h_0)=3, then c_s(h)<=1 for all h != h_0.

Proof. For s=0 the equation g-f=4 forces (f,g)=(-2,2) or (-1,3) at h_0. For s=1 the equation -g-f=4 forces (-2,-2). If f(h_0)=-2 then its other entries have sum 5 and squared norm 5. Every integer x satisfies x^2>=x with equality only at 0,1, so those entries consist of five ones and zeros. Since f and g have identical parity at every coordinate and g(h_0)^2=4, the remaining squared norm 5 of g is consumed by those five odd coordinates, each +/-1. At all other positions f and g are zero. Thus both c_s(h)<=1 for h != h_0. In the case (f,g)=(-1,3), all other g entries are zero; parity forces all other f entries even, and f has squared norm 8 and sum 4 on them. They are two +2 entries and zeros (there are exactly two nonzero even entries). Again c_s(h)<=1. QED.

In particular K_s(h)<=3, and a row with K_s=3 precludes any other row with K_s>=2 in the same slice.

We also have a bound on the number of rows with c_s>=2. If t_s is the number of nonprincipal H characters assigned to slice s, Parseval gives

    sum c_0^2 = 27 + t_0/3 <= 27+26/3,
    sum c_1^2 = 64/3 + t_1/3 <= 30.

Hence sum c_0(c_0-1)<=26/3 and sum c_1(c_1-1)<=6. Each row with mean at least 2 contributes at least 2, so the numbers of such rows are respectively at most 4 and 3.

## 3. Trace-energy and augmentation contradiction

Put Y_s(h)=R_s(h)/5. For a nonconstant row it is the sum of the K_s(h) distinct fifth roots corresponding to its high entries, since the low value contributes a full zero root sum. For a constant row Y_s=0. For a sum Y of K distinct fifth roots,

    Tr_{Q(zeta)/Q}(Y*Ybar) = 4K - K(K-1) = K(5-K).

Indeed diagonal terms have trace 4 and each off-diagonal root has trace -1.

For every H character xi and every nontrivial C_5 character theta, the Fourier coefficient of the corresponding Y_s is b_shat(xi,theta)/5. By section 1 exactly one slice has coefficient of absolute value 3 and the other zero. The number u_s of H characters assigned to s is the same for all four theta: the Galois automorphism sending zeta to zeta^j can fix the H character values (orders are coprime). Parseval for each theta followed by summation over the four theta therefore gives

    T_s := sum_h K_s(h)(5-K_s(h)) = (4*9/27)*u_s = 4u_s/3,
    u_0+u_1=27.

The left side is integral, so u_s is divisible by 3 and T_s is a multiple of 4. In total T_0+T_1=36.

No K_s=3 is possible: the marginal spike lemma leaves only singleton high subsets in the other rows of that slice, whence T_s=6+4a for an integer a, contradicting divisibility by 4. Thus the only nonzero K_s are 1 and 2. Write a_s=# rows with K_s=1 and d_s=# rows with K_s=2. We have T_s=4a_s+6d_s, so d_s is even. Set a=a_0+a_1, d=d_0+d_1. Then

    4a+6d=36,
    d in {0,2,4,6},
    K := sum_{h,s} K_s(h) = a+2d = 9+d/2 in {9,10,11,12}.

At the principal H character, exactly one of the sums sum_h Y_s(h) is zero and the other is +/-3*zeta^j, by section 1 applied to the order-5 character. Reduction modulo the ideal (1-zeta) of Z[zeta] has residue field F_5 and sends each fifth root to 1. Therefore the sum of K_s over the inactive slice is 0 modulo 5, while that over the active slice is +/-3 modulo 5. Thus K is +/-3 modulo 5. Among {9,10,11,12} only 12 qualifies. Necessarily a=0, d=6.

In the inactive slice its total 2d_s is divisible by 5, with d_s even and 0<=d_s<=6, forcing d_s=0. All six double-high rows are consequently in the active slice. But K_s<=c_s, and section 2 proves that at most four rows of either slice have c_s>=2. Contradiction.

This proves the coefficient obstruction and the theorem for every abelian group of order 2160.

## Scope, priority, and verification

- Classical ingredients: cyclotomic prime decomposition/self-conjugacy (Turyn, *Character sums and difference sets*, 1965), Kronecker's theorem, orthogonality and Fourier inversion. The row congruence is a special case of the standard Ma divisibility phenomenon; it is proved directly here.
- The cyclic parameter case was claimed by B. Franklin and S. Sam, *Nonexistence of some cyclic difference sets*, NSF-REU report, 27 July 2006, section 4.1. K. Kumar/GSI, [GSI-R-0020](https://generalised.si/research/open-cyclic-difference-sets), 6 December 2026, explicitly reports impossible cyclic quotients C_108 and C_270 but does not publish the relevant computation. It explicitly makes no noncyclic claim for this parameter in that paper. The C_270 exclusion also implies the cyclic-3-Sylow cases. The present proof covers arbitrary H of order 27 and in particular the cases H=C_9 x C_3 and H=C_3^3. GSI's later mass exclusion data includes individual abelian group rows; a complete per-row literature audit is still needed. Do not claim priority or a solved general Lander conjecture.
- The stronger theorem for coefficient functions on C_2 x H x C_5 is an analytic proof, not an inference from the finite searches that motivated it. No GRH, class group computation, MILP solver, or enumerative assumption enters.
- Companion arithmetic replay will independently check the final contradiction and marginal spike lemma. It does not formalize the cyclotomic/Fourier steps.
