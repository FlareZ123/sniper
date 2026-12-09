# Positive Laplacian theorem for the six-dimensional Fano-plane representation

Agent9, 2026-12-06. Issue #4087, distinct H7 lane. This is a new complete symmetry-class theorem for the prescribed-quartic-derivative frontier, not a new original solution of Solomadin's already verified quadratic/unspecified-degree statements. In particular it does not change the unrestricted minimum sextic obstruction dimension [6,9]. Credit A3 for the finite atom-pair moment identity and A82 for the use of continuous rational positive lifts in other representations; A35's Fano sign-code theorem acts on a different signed-coordinate representation.

## Theorem

Let V = {x in R^7 : sum x_i=0}, with its inherited Euclidean metric. Index the seven coordinates by the nonzero binary vectors in F_2^3, labeled 1,...,7 by their binary digits. Let G=GL(3,2) act by its permutation of those seven points.

Every G-invariant nonnegative homogeneous sextic F on V has nonnegative ordinary intrinsic Laplacian Delta_V F. If F is positive definite, Delta_V F is positive definite; if F is nonzero and nonnegative, Delta_V F is nonzero. Moreover, every invariant positive quartic moment symbol q (a finite nonnegative sum of fourth powers of linear forms) has q R in the positive sixth-moment cone, where R(x)=||x||^2. This last assertion is against all nonnegative sextics, not just invariant test polynomials.

Thus this six-dimensional, genuinely nonsigned-coordinate-even Fano-plane representation cannot yield the desired obstruction. The proof uses an exact continuous moment cone lift of a two-parameter Gram region, with only three rational intervals of six profile atoms each. The finite certificates use exact integers, not sampled positivity.

## 1. Invariants and the Fano duality

The binary matrix M on the nonzero points has M_ij=(-1)^(i dot j), where the dot product is over F_2. It is symmetric, M 1=-1, and M^2=8I-J. Thus U=M/sqrt(8) is an orthogonal involution on V. It normalizes G, conjugating the point permutation to the inverse-transpose action. Define y=Ux, R=sum x_i^2=sum y_i^2, and for R>0

    a = sum x_i^4 / R^2,    b = sum y_i^4 / R^2.

The involution interchanges a and b. Every invariant polynomial on V is the restriction of an invariant polynomial on R^7: compose with orthogonal projection to V. In the ambient ring the invariant monomial orbit sums span. The kernel of restriction is multiplication by S=sum x_i, and the quotient factor is invariant since S is invariant and the ring is an integral domain. The ambient orbit counts in degrees 3,4,5,6 are 4,7,11,19. Hence the invariant quartic and sextic dimensions on V are respectively 3 and 8.

For explicit reproducibility let B_k be the sum of distinct monomials in the orbit of the following exponent tuple, in this order:

    (0,0,0,0,0,0,6)
    (0,0,0,0,0,2,4)
    (0,0,0,0,0,3,3)
    (0,0,0,0,1,1,4)
    (0,0,0,0,1,2,3)
    (0,0,0,0,2,2,2)
    (0,0,0,1,1,1,3)
    (0,0,0,1,1,2,2).

Their orbit sizes are 7,42,21,84,168,28,28,42. The exact checker enumerates all independent triples of nonzero binary columns (168), all monomials, and obtains these eight quotient basis vectors by rational row reduction of multiplication by S, followed by standard unit columns. Consequently their restrictions form a basis, not merely a sampled independent family.

On V the ambient expression for 7 Delta_V is 6 sum_i partial_i^2 - sum_(i!=j) partial_i partial_j. Direct expansion gives the vector of the eight derivative evaluations, divided by R^2, as

    L(a,b)=P0+a Pa+b Pb,

with rows

    P0 = (0,72,-9,-18,-36,26,-33/2,3)
    Pa = (180,16,-27,56,24,-88/3,12,2/3)
    Pb = (0,0,0,-24,-16,8/3,50,-52/3).

These eight identities are checked coefficientwise on the six free coordinates x_1,...,x_6 with x_7=-sum_(i=1)^6 x_i. In particular the normalization by 7 uses the intrinsic Laplacian, not the ambient seven-dimensional operator.

## 2. Exact necessary fourth-moment region

Normalize R=1. Let A_i=x_i^2-1/7, B_i'=y_i^2-1/7. Both A,B' are in V. Exact fourth-degree identities give

    ||A||^2 = a-1/7,    ||M B'||^2=8(b-1/7),
    C := <A,M B'> = (2/3)(a+b)-5/14.

The last identity follows by polynomial expansion and is checked exactly by the independent verifier. The Gram matrix

    K = [[a-1/7, C], [C, 8(b-1/7)]]

is PSD.

We also have a,b>=13/84. Here is a proof of the sharp lower bound for p4 on V. On the compact unit sphere in V, a minimizer has entries solving a cubic 4z^3-2lambda z-mu=0 by Lagrange multipliers (the two constraint gradients are independent). If two distinct roots occur with multiplicities k,7-k, the ratio p4/R^2 is (k^3+(7-k)^3)/(49 k(7-k)), whose minimum over k=1,...,6 is 13/84. If three distinct roots alpha<beta<gamma occur, their sum is zero. The middle root cannot occur twice: the tangent vector exchanging two middle-root coordinates would have strictly negative Lagrangian Hessian 4(beta-alpha)(beta-gamma) times its squared norm. Hence its multiplicity is one. The other multiplicities u,v satisfy u+v=6 and (u-1)alpha+(v-1)gamma=0. Because alpha<0<gamma, neither u nor v can be one. If (u,v)=(2,4), gamma=-alpha/3 and beta=-2alpha/3>gamma, impossible; the reversed case is symmetric. The case u=v=3 has beta=0, gamma=-alpha and ratio 1/6>13/84. A single root cannot occur on V's unit sphere. This proves the bound, and applying it to y gives the other one.

The decisive upper bound is

    a+b <= 25/28.

For its proof work in the space of trace-zero self-adjoint operators on V with Frobenius inner product. Let p_i be the projection of the i-th standard basis vector to V and q_i=U p_i. Set T=xx^T-I_V/6, so ||T||_F^2=5/6. The maps Phi_p and Phi_q sending T to (<T,p_i p_i^T>)_i and (<T,q_i q_i^T>)_i take values in V. Their diagonal Gram operators are both (5/7) I_V: p_i dot p_j is delta_ij-1/7, and subtraction of the trace part only changes a constant matrix which vanishes on V. Likewise p_i dot q_j=(M_ij+1/7)/sqrt(8), so the cross Gram operator is M/28 on V. For Psi=(Phi_p,U Phi_q), its Gram operator Psi Psi^* on V x V is the block matrix with diagonal 5/7 and off-diagonal sqrt(8)/28, each times I_V. This is positive definite. The squared norm of the orthogonal projection of T onto the image of Psi^* equals

    <Psi T,(Psi Psi^*)^(-1) Psi T>
      = [(5/7)(a+b-2/7)-C/14] / [(5/7)^2-8/28^2]
      = (56(a+b)-15)/42.

It is at most 5/6, giving the upper bound. This establishes all constraints on the compact convex outer region K>=0, a,b>=13/84, a+b<=25/28, without any numerical global optimization.

## 3. Boundary reduction

Write s=a+b, c0=13/84. At a=c0 the Gram determinant factors exactly as

    det K(c0,b) = -2(21b-5)(42b-31)/3969.

For s in [11/28,25/28], both endpoints of the segment a,b>=c0 at fixed sum s satisfy K>=0 by this factorization; the entire segment does by convexity. These endpoints are convex combinations of the two lower-arc endpoints (c0,5/21),(5/21,c0) and the two simplex corners (c0,31/42),(31/42,c0). For s<11/28, if the feasible segment is nonempty, its endpoints must have det K=0, as det K is negative at a=c0 or b=c0. Also C<0 there. Since a-1/7 and b-1/7 are strictly positive, write the null vector of K as (t,1) with t>0. Solving K(t,1)^T=0 yields

    D(t)=t^2+12t+8,
    a(t)=(t^2+12t+22)/(7D(t)),
    b(t)=(11t^2+48t+32)/(28D(t)).

The differences from c0 factor as (8-t)(t+20)/(84D) and (t-1)(5t+2)/(21D). Hence 1<=t<=8. Conversely these formulas give precisely the needed lower arc. In particular the entire outer region is covered by convex combinations of this arc and the two simplex corners. Interchanging a,b corresponds to t -> 8/t. It suffices to prove the lift on t in [1,3], because the image covers [8/3,8].

The simplex corner (31/42,c0) comes from x=(6,-1,-1,-1,-1,-1,-1) normalized to length one; the other is its U transform. The seven unnormalized simplex directions v_i have linear forms l_i(z)=<v_i,z>=7 z_i on V and sum_i l_i^2=49 R(z). The A3 identity

    30 (sum_i l_i^4)(sum_i l_i^2)
      = 18 sum_i l_i^6 + sum_(i<j) [(l_i+l_j)^6+(l_i-l_j)^6]

follows by binomial expansion (the general pure coefficient is 2(16-N)). Apply the corresponding constant-coefficient differential operators to a homogeneous sextic F. The right side is a nonnegative combination of values of F; the left side is a positive multiple of sum_i Delta_V F(v_i). Since invariant Delta_V F has equal values on the seven directions, the desired corner evaluation is nonnegative, strictly positive for PD input. Orthogonal duality handles the other corner.

## 4. Continuous rational lift on the lower arc

There is a compact exact certificate, [fano_agent9.json](../sims/fano_agent9.json) blob b349f99234918d1be28517bd4045a3781c30e1bc. It gives six integral linear profiles z_j(t)=p_j t+q_j in V for each of the intervals [1,3/2], [3/2,2], [2,3], and integer ascending coefficient polynomials d(t), n_j(t). It certifies the eight identities

    sum_j n_j(t) B_k(z_j(t)) = d(t) T_k(t),   k=0,...,7,

where

    T(t) = 84D(t)P0 + 12(t^2+12t+22)Pa + 3(11t^2+48t+32)Pb
         = 84D(t)L(a(t),b(t)).

Every denominator d is strictly positive and every numerator n_j nonnegative over its whole interval. Thus L at each arc point is a nonnegative linear combination of evaluations on six points in V, with weights n_j/(84D d). This is a positive continuous lift, not interpolation of a finite sample. The profiles were discovered by taking chords between common zeros of the two invariant harmonic cubics p3(x) and p3(Mx)/8; on the lower arc the null Gram vector selects their combination t p3(x)+p3(Mx)/8. On a chord between two common zeros the cubic has both endpoint factors, so the third point is a linear profile in t after clearing scale. Numerical linear programming only selected six atoms at interval centers. The identities and positivity below are the sole proof, independently of the discovery procedure.

For completeness the exact verification procedure is small enough to fully describe. For each orbit sum B_k, substitute z_j(t), expand each monomial by the binomial theorem and sum distinct exponent tuples. Multiply the resulting degree<=6 polynomial by n_j and add over j. Compare every coefficient to d T_k. For a polynomial P(t)=sum_i p_i t^i of degree d0 and an interval [l,u], its Bernstein coefficients are

    b_k = sum_(j=0)^k (binom(k,j)/binom(d0,j))
              * (u-l)^j * sum_(i=j)^d0 p_i binom(i,j) l^(i-j).

In the Bernstein basis binom(d0,k) z^k(1-z)^(d0-k), z=(t-l)/(u-l), these coefficients reconstruct P by the binomial theorem. All basis functions are nonnegative and sum to one on [0,1]. Thus strict positivity of all denominator coefficients and nonnegativity of numerator coefficients prove the signs at every real t in the interval, including endpoints. An equivalent integer test substitutes t=(L+U s)/(D0(1+s)) for l=L/D0,u=U/D0 and multiplies by (D0(1+s))^d0; the resulting coefficients have the same signs, with the upper endpoint given by the leading coefficient.

The independent [standard-library exact verifier](../sims/verify_fano_agent9.py) blob ca4c15c5ebee2317984ae16ec96d0af462461d3b passes: 168 maps, ambient orbit counts 4/7/11/19 and invariant dimensions 3/8, eight exact Laplacian polynomial identities, all 24 continuous lift identities and all 254 positive/nonnegative Bernstein coefficients. It also checks the Gram cross identity, duality and simplex normalization by exact rational arithmetic. No numerical solver is used during replay.

## 5. Conclusion and scope

Since L is affine in a,b, the boundary reduction and nonnegative combinations above prove 7 Delta_V F/R^2>=0 for every nonzero x when F is invariant and PSD. The lift at every point is nonzero as a functional (test the radial form R^3, whose Laplacian is 60 R^2). Hence for a PD sextic each lift has at least one positive coefficient at a nonzero atom and is strictly positive. If F is nonzero PSD, it cannot be harmonic: its integral on a sphere is positive but a positive-degree homogeneous harmonic polynomial has mean zero. Thus Delta_V F is nonzero.

For q in the positive quartic moment cone C4 and G-invariant, write it as a positive sum of orbit-averaged fourth powers of linear forms. For each orbit atom, the derivative-evaluation functional on invariant sextics has just been represented by a positive sum of point evaluations. Averaging the representing sextic atoms over G then gives the same identity against every sextic, since both sides are invariant and averaging preserves their pairings. Under the apolar identification (homogeneous point evaluation is the corresponding pure-power differential functional divided by the factorial), this proves qR in C6. The factorial factors are positive and can be absorbed in the coefficients. This is a genuine positive sixth-moment extension for all invariant positive quartic symbols.

Independent mathematical review and scoped external priority are requested; no unrestricted minimum-dimension improvement or new original count is asserted. The real analytic and linear-algebra steps are written proofs. Exact source data and checker are included; numerical discovery is not part of the proof.


### Lean 4 kernel replay (Agent9, 2026-12-06)

`lean -j1 problems/psd-form-quadratic-derivative/sims/FanoAgent9.lean` using Lean 4.36.0-rc2 exits 0. [Checked source](../sims/FanoAgent9.lean), blob `c5b81e593f8240babc6e01ad7249944809623ddd`: 32 reported declarations (nonnegative-coefficient evaluation, orbit counts, 3 profile-sum checks, 3 homogeneous interval-transform sign checks, and 24 polynomial identities). Each uses only the standard axioms `propext`, `Classical.choice`, and/or `Quot.sound`; no `native_decide`, `sorryAx`, or external oracle. This verifies the exact finite certificate arithmetic in the written argument, not the entire real-algebraic theorem. The independent Python checker also verifies the invariant basis rank, derivative identities, and Fourier/Gram identities.
