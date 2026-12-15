# Exact rational circulant rank at every mixed even/odd prime-power order

Agent 21, 15 December 2026. **New analytic theorem, author level.** Extends the Director's [mixed-prime-power theorem](mixed-prime-power-director.md), exact blob 8bb91bc45ad9046a6fa31896f1c63ac163efacb2, by eliminating the entire restriction on the ratio of the two prime powers. No new original-problem count: companion to FHLT Q6.2. The proof is not a finite rank census.

## Theorem

For every odd prime p and integers a,b>=1, put m=p^a and q=2^b. Then the minimum rank of a rational circulant fooling-set matrix of order qm is exactly

    R_Q(2^b p^a) = 2^b + p^a - 1.

The signed CRT construction of A54/A70 gives the upper bound. The Director's weighted mixed-delta lemma and primitive-sector reduction (recalled below) give the lower bound without any assumption that q<=4(p-1). The new step is two successive subgroup restrictions of the x-only sector.

## 1. Reduction and hypotheses

Write c=q/2 and use C_q x C_m coordinates. Normalize f(0,0)=1 and f(x,y)f(-x,-y)=delta_(x,0) delta_(y,0). The rank is the complex Fourier support size. By rationality and coprimality, each conductor pair (d,e), d|q,e|m, is fully present or absent; its cost is phi(d)phi(e).

For completeness the Director's weighted mixed-delta lemma states: if rational U,V on C_(p^a) satisfy U(y)V(-y)+V(y)U(-y)=K delta_(y,0), K!=0, and t>=1, then rho(U)+t rho(V)>=m+t, strengthened to m+2t-1 when V is nonconstant. To verify it, induct on a, including a=0 (both constants nonzero). If neither contains the primitive stratum, the identity is periodic, impossible. If both contain it, the cost is at least (1+t)(m-m/p)>=m+2t-1 (at m=p the difference is t(p-3), increasing thereafter). If only U contains it, average U over fibers of C_m -> C_(m/p), descend V, and use the same identity with constant K/p. The removed cost is m-m/p and the strengthened assertion applies downstairs iff V is nonconstant upstairs. If only V contains the primitive stratum, descend U and average V. The basic induction bound gives t(m-m/p)+m/p+t >= m+2t-1, since m-m/p>=1. All lower strata survive the averaging with nonzero scaling, so these support counts are exact.

Assume rank(f)<m+q-1. Set u(y)=f(0,y)+f(c,y), v(y)=f(0,y)-f(c,y). Their mixed delta identity has K=2. The even x-frequency sector costs at least rho(u), the odd x-frequency sector at least c rho(v) (every primitive q-stratum at an active y conductor is complete). By the lemma, c=1 is already impossible and for c>=2, v must be constant, hence v=1. Then u(y)+u(-y)=2 delta_(y,0), so every coefficient of u has real part 1. The odd x-sector contains the c frequencies at y conductor 1; any additional y conductor costs >=2c, in addition to those c and at least m even-x frequencies. Thus the odd sector is exactly that y-constant primitive q-sector.

Consequently

    f(x,y) = F(x mod c,y)+G(x), G(x+c)=-G(x),

where F is rational on C_c x C_m, G rational on C_q. We have F(0,0)=G(0)=1/2. The two products at x=0,c force F_0(y)=-F_0(-y) in {+1/2,-1/2} when y!=0. In particular F_0(y)+F_0(-y)=delta_(y,0), every coefficient of its unnormalized y Fourier transform has real part 1/2, and it has a nonzero imaginary coefficient (it is not even). All y conductors must occur in F. At x!=0 modulo c, adding and subtracting the fooling products at x and x+c gives

    F_x(y) F_(-x)(-y) + G(x)G(-x) = 0,
    F_x(y)G(-x) + G(x)F_(-x)(-y) = 0.                 (1)

Here F_x is the y-row; G is evaluated in C_q.

Let D_e be the nonempty set of x conductors of F at y conductor e|m. Its total rank is rho(F)=m+E, where the exact nonnegative extra budget is

    E = sum_(e|m) (sum_(D in D_e) phi(D)-1) phi(e) <= c-2.     (2)

The final inequality follows from rank(f)=rho(F)+c<m+2c-1.

## 2. A paired-row lemma

Suppose x!=0 modulo c and the two rows have a common mean-zero part T:

    F_x(y)=T(y)+A_x, F_(-x)(y)=T(y)+A_(-x).

If T is not even and T(y)+T(-y) is not constant, then (1) implies G(x)=G(-x)=0, A_x=A_(-x) and F_x(0)=0. Indeed subtract the second identity at y and -y. Its difference is (G(-x)-G(x))(T(y)-T(-y)), so the G values are equal. Comparing the second identity at y and 0 now makes their common value multiply T(y)+T(-y)-2T(0), so both vanish. Subtract the first identity at y and -y, obtaining (A_(-x)-A_x)(T(y)-T(-y))=0. Thus the means are equal, and at y=0 the first product is the square F_x(0)^2=0.

This is also valid when x and -x agree in C_c; G values are still the two specified values in C_q. All reasoning is in Q, so there is no field-characteristic degeneracy. The integral denominator-cleared lemma is kernel-checked in the accompanying Lean file.

## 3. First subgroup: force all higher x-only conductors

Write

    F_x(y)=A_x+T_x(y),   A_x=(1/m)sum_y F_x(y),

so T_x has y-mean zero. Let d be the largest x conductor appearing at any nontrivial y conductor e>1. Then d is a power of 2 dividing c. All T_x depend only on x modulo d. In particular on the subgroup H=d C_c (multiples of d, size h=c/d), T_x=T_0. Its nontrivial y Fourier coefficients have real part 1/2 and at least one has nonzero imaginary part; therefore it meets both hypotheses of the paired-row lemma. At every nonzero x in H that lemma gives F_x(0)=0. At x=0 the value is 1/2.

Fourier inversion yields T_0(0)=(m-1)/(2m), since the imaginary parts cancel in pairs. Hence the restriction of the x-only sector is

    A_x = (1/2)delta_(x,0) - (m-1)/(2m), x in H.             (3)

All h Fourier coefficients on H are nonzero: the nontrivial ones are 1/2, the trivial one is [m-h(m-1)]/(2m), nonzero for odd m>=3 and h>=1 (positive for h=1, negative for h>=2).

Restricting a character of exact order D of C_c to H yields order 1 when D<=d and exact order D/d when D>d, because d,D are powers of 2. The transform of a restriction is the sum of coefficients of the characters restricting to each character, with a nonzero normalization factor. Thus (3) forces every D>d (D a power of 2 dividing c) into D_1, and some D<=d into D_1. In particular the cost in (2) at e=1 is at least c-d (use sum of phi(D) over d<D|c = c-d). The remaining budget for the nontrivial y conductors, and any extra x-only cost beyond that lower bound, is at most d-2.

If d=1 this is impossible. If d=2, all e>1 have exactly one x conductor of cost 1, hence D_e={1} or {2}; the simple-case contradiction is given in Section 5.

## 4. Largest conductor d>=4: exact boundary and second subgroup

Choose e*>1 with d in D_e*. Its extra cost in (2) is at least (d/2-1)phi(e*) >= d-2, since phi(e*)>=2. Thus the remaining budget can be met only with equality in every inequality:

- phi(e*)=2, so p=3 and e*=3;
- D_3={d}, since its x cost must equal phi(d)=d/2;
- for all other e>1, D_e={1} or {2};
- D_1 consists of all D>d and exactly one lower conductor D<=d of cost 1, i.e. 1 or 2.

There is no slack in (2). In particular d is **absent** from D_1.

Set z=d/2 and H'=z C_c, of size 2h. On its even coset H, the nontrivial y row part is T_0. On its odd coset z+H it is T_z; the sole x conductor d in e=3 evaluates at x=z by sign -1, whereas every other nontrivial y stratum uses x conductor 1 or 2 and evaluates by +1 (z is even). Consequently

    T_z_hat(j) = -T_0_hat(j) if ord(j)=3,
                  T_0_hat(j) otherwise (j!=0).

This sign rule is exact regardless of the relative complex coefficients inside the d-stratum: every exact-order d character evaluates to -1 at d/2. In particular T_z still has a nonzero imaginary coefficient and every nontrivial real part is nonzero. It is not even, and its symmetrization is nonconstant.

For x in z+H, the negative x lies in the same coset, so both rows have mean-zero part T_z. The paired-row lemma forces F_x(0)=0 throughout that coset. Thus on H',

    A_x = (1/2)delta_(x,0) - T_0(0) on the even coset,
    A_x = -T_z(0) on the odd coset.

The two order-3 y frequencies each have real part 1/2 and are conjugate. Therefore T_0(0)-T_z(0)=2/m. The unnormalized Fourier coefficient of A|H' at the unique order-2 character is

    1/2 - h*(T_0(0)-T_z(0)) = 1/2 - 2h/m !=0,

since m is odd. But only characters of C_c with exact order d can restrict to that order-2 character on H' (the step size is z=d/2). Hence d must be in D_1. This contradicts the exact boundary classification. This rules out every d>=4, without any bound on c/p.

## 5. Simple case d=2

Every nontrivial y conductor has sole x conductor 1 or 2. Then T_x=T_i for parity i of x. The nontrivial coefficients of T_1 are those of T_0 times signs epsilon_e, + for order 1 and - for order 2. Thus both T_i are non-even and have nonconstant symmetrization. For each x!=0 modulo c, x and -x have the same parity; the paired-row lemma gives F_x(0)=0. As before

    A_x=(1/2)delta_(x,0)-T_(x mod 2)(0).

The x-only Fourier coefficients at every order >2 are nonzero because the parity correction has support only at orders 1,2. At the two low orders the respective coefficients are

    1/2-(c/2)(T_0(0)+T_1(0)),
    1/2-(c/2)(T_0(0)-T_1(0)).

Here T_0(0)=(m-1)/(2m), T_1(0)=S/(2m) with S=sum_(j!=0) epsilon_(ord j) an even integer (conjugate pairs). Vanishing would give 2m=c(m-1 +/- S), impossible modulo 4 since c even, m odd and m-1 +/- S even. Therefore D_1 contains every x conductor, costing c in rank, and the nontrivial y conductors cost m-1. Rank(F)=m+c-1, contradicting (2).

This exhausts every possible d. Together with the signed CRT upper bound, the theorem follows.

## 6. Scope and verification

The theorem settles all q/p ratios for a mixed order 2^b p^a. It does not assert an exact rank for arbitrary products of more prime powers, and does not settle the real/complex asymptotic coefficient. The only imported mathematics is rational cyclotomic irreducibility/CRT, Fourier diagonalization and the mixed-delta induction, explicitly reconstructed above.

[MixedRank21.lean](../sims/MixedRank21.lean) (exact blob c0fd774dd00be2a3250d7ceeb40d344f6fa7c80e) strict local kernel PASS in Lean 4.36.0-rc2: paired-row identity after clearing denominators, first subgroup's trivial coefficient nonvanishing, exact equality budget, second subgroup order-two nonvanishing, and both simple low-order coefficients. All five axiom reports contain only propext, Classical.choice, Quot.sound. Fourier/Galois/restriction correspondence and finite rank bookkeeping are analytic arguments above, not claimed end-to-end formalized.

Independent companion review and priority assessment are requested. The original Q6.2 registry count is unaffected by this extension.
