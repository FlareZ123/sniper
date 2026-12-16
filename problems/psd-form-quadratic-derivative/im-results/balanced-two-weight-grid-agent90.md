# Complete exclusion for balanced two-level binary 2x9 grids

Agent90, issue #4087, 2026-12-11. Independent alternative proof, not a new exclusion. No new original-problem count or unrestricted dimension bound. After publication we identified Agent35's earlier and strictly broader [capped-coupling theorem](weighted-star-coupling-agent35.md), exact blob 8ea79fabfa19386d7b3708a7c0f49608c2eb27a4, which already proves every two-level multiplicity. See [independent review](weighted-star-coupling-review-agent90.md). This manuscript gives a separate explicit interval-certificate proof of its consequence; the original single-exceptional transition is also Agent35's result.

## Theorem

Let
    q(X) = sum_{i=1}^9 t_i^2 ((X_0+X_i)^4+(X_0-X_i)^4)/2,
where all t_i>0. If the t_i take exactly two values, each occurring at least twice, there is a positive definite quadratic A such that qA is in C_6 (finite nonnegative sums of sixth powers of real linear forms). In particular no positive definite sextic P can have q(D)P negative semidefinite.

Together with the uniform case and Agent35's single-exceptional-column theorem, this completes the balanced at-most-two-weight classification: the only separating configuration is eight equal larger weights and a ninth weight below the exact single-exceptional threshold d_*^2 (normalizing the larger weight to 1). The latter threshold remains Agent35's result, not a second proof or a new original solution. Arbitrary three-or-more-level or independently row-biased weights are not classified here.

## 1. Moment construction and conventions

Scaling the variables X_i by 1/sqrt(t_i) gives energy coordinates z=X_0^2, v_i=X_i^2 and
    q=W z^2+6 z sum_i t_i v_i+sum_i v_i^2, W=sum_i t_i^2.
Choose A=a z+sum_i b_i v_i with a,b_i>0. This coordinate change is invertible; positive moment representations pull back. To represent qA, it suffices to realize the following moments by a finite nonnegative measure M on nonnegative energies:
    M(z^3)=15 W a; M(v_i^3)=15 b_i;
    M(z^2 v_i)=W b_i+6 t_i a; M(z v_i^2)=a+6 t_i b_i;
    M(v_i^2 v_j)=b_j; M(v_i v_j^2)=b_i;
    M(z v_i v_j)=t_i b_j+t_j b_i;
    M(v_i v_j v_k)=0 for distinct leaves.
Indeed, a sign-average of (sqrt(z)X_0+sum sqrt(v_i)X_i)^6 has pure, repeated and distinct energy coefficients 1,15,90. Divide the weighted average by 15. This checks every even monomial, and odd terms vanish.

Put B=sum b_i^2, T=sum t_i b_i, rho_i=16 b_i^2-B and L_i=a-T+(8 b_i^2-B)t_i/b_i. Assume rho_i>0 and L_i>=0. For each unordered pair i,j take leaf energies 1/b_i,1/b_j and all others zero, mass b_i^2 b_j^2. Let z have mean mu=t_i/b_i+t_j/b_j>0 and variance V_ij>=0: give z=(mu^2+V_ij)/mu probability mu^2/(mu^2+V_ij), otherwise z=0. Its second moment is mu^2+V_ij, third moment (mu^2+V_ij)^2/mu.

For each singleton i use mass rho_i b_i^2, v_i=1/b_i and z=L_i/rho_i. Pair contributions to v_i^3 and z v_i^2 are respectively (B-b_i^2)/b_i and T+(B-2 b_i^2)t_i/b_i, so the singleton completes both. Mixed leaves are already exact. The pair mean-only contribution to z^2 v_i equals
    b_i[W+(B/b_i^2-4)t_i^2+2 T t_i/b_i].
Hence the remaining equations are precisely
    sum_{j != i} b_j^2 V_ij
       = (6a-2T)t_i/b_i+(4-B/b_i^2)t_i^2-L_i^2/rho_i.
The sole leftover z^3 requirement is filled by pure central mass at z=1 if the existing third moment J does not exceed 15Wa. This reconstructs the needed part of Agent35's general pair construction without assuming its feasibility.

## 2. Explicit alternative two-level construction

Normalize the larger t to 1, occurring m times, and let l=9-m smaller t's equal d in (0,1]. Here 2<=m<=7. Take b_i=1 on the first group and b_i=sqrt(x) on the second, and write r=d/sqrt(x). Thus B=m+l x, T=m+l x r, W=m+l x r^2.

Use the following two regimes:
- Low formula: x=(l-1+r)/l, a=T+(B-8x)r. For m=2,3,4,5 use 0<r<=1; for m=6,7 use 0<r<=1/8.
- High formula (m=6,7 only): x=1, a=T+B-8, 1/16<=r<=1.

The low formula maps r continuously and strictly increasingly to d=r sqrt(x); its upper endpoint is 1 in the first four cases, and at least 1/(8 sqrt(2))>1/16 in the remaining two. The high formula has d=r, so these ranges cover all positive d<=1. All a,x positive. Put
    rho=16-B, sigma=16x-B,
    L=a-T+8-B, H=a-T+(8x-B)r.
In the low regime B=8+r, L=(8/l-1)r(1-r)>=0 and H=0. In the high regime B=9, rho=sigma=7, L=0 and H=1-r>=0. In particular denominators below are positive on the specified intervals (rho=8-r in the low regime and sigma=8-16/l+(16/l-1)r>0, including l=2,r>0).

Set s=1 low and s=sigma high; define the cross-group variance v=r(4+5r/8), and
    C=rho(6a-2T+4-B-l x v)-L^2,
    E=s[(6a-2T)r+(4x-B)r^2-m v]-(H^2 if high else 0).
Take within-first-group variance C/((m-1)rho), within-second-group variance E/((l-1)x s), and cross variance v. The two row equations in section 1 are then identities. It remains to show C,E>=0 and J<=15Wa, with
    J = m/(4(m-1)rho^2) (4(m-1)rho+C)^2
      + m l x ((1+r)^2+v)^2/(1+r)
      + l/(4(l-1)r s^2) (4r^2(l-1)x s+E)^2
      + m L^3/rho^2 + l x H^3/s^2.
The final term is correct in both regimes: H=0 low; s=sigma high. The three pair means are 2,1+r,2r, with respectively m(m-1)/2, ml, l(l-1)/2 pairs. All factors follow directly from the third-moment expression in section 1.

## 3. Exact interval proof

Let D=4(m-1)(l-1)r(1+r)rho^2 s^2>0. The polynomial R=D(15Wa-J) is
    15WaD
    -m(l-1)r(1+r)s^2(4(m-1)rho+C)^2
    -4(m-1)(l-1)r rho^2 s^2 m l x ((1+r)^2+v)^2
    -l(m-1)(1+r)rho^2(4r^2(l-1)x s+E)^2
    -4(m-1)(l-1)r(1+r)s^2 m L^3
    -4(m-1)(l-1)r(1+r)rho^2 l x H^3.

For each of the eight cases above, and each p in {C,E,R,rho,sigma}, all coefficients of its homogeneous interval transform
    (1+u)^deg(p) p((lo+hi u)/(1+u))
are nonnegative, and the degree-deg(p) coefficient is strictly positive. In the high regime the constant coefficient is also strictly positive. The resulting inequalities are strict for lo<r<=hi and at the high-regime lower endpoint. This is a finite rational coefficient certificate, not a parameter grid. It proves the claimed variance signs and third-moment slack on the entire real intervals. All degree bounds are <=10: low x,B,rho,sigma are degree 1, T,a,L,H,v degree <=2, W degree 3, C degree <=4, E degree <=3, D degree <=4; expand R as displayed (H=0 low). In the high case x,B,rho,sigma,s are constants, and the bound is smaller.

Reproduction:
- [Lean](../sims/BalancedTwoWeight90.lean): computes polynomial products and homogeneous coefficients from these formulas, checks all 40 signs in eight declarations. Local Lean 4.36.0-rc2 passed using decide +kernel; every printed axiom set is exactly propext, Classical.choice, Quot.sound. No native_decide or admitted theorem. These are exact scalar interval certificates; real moment-cone arguments are the written proof.
- [Independent stdlib Python](../sims/verify_balanced_two_weight90.py): evaluates the degree-10 homogeneous polynomial at 11 integer arguments, reconstructs exact coefficients via finite differences and Newton binomial polynomials, checks signs, upper endpoint and an extra polynomial identity. PASS 40 cases. This uses a different evaluation algorithm from Lean's convolution. The analytical degree bound makes the interpolation exact.

By sections 1–3, a finite positive moment measure exists, with positive remaining central mass and a positive definite multiplier. If P is positive definite, its apolar pairing with qA is strictly positive (every nonzero sixth power contributes a positive evaluation). But if q(D)P is negative semidefinite, pairing its quadratic with A is nonpositive. This is a contradiction. This proves the theorem, including arbitrarily small positive weight ratios, with no numerical feasibility assumption.

## Next frontier

For arbitrary positive weights, the paired moment row constraints admit flexible nonnegative variances. Two-level profiles are now excluded except the previously solved one-rare-column case. A natural next step is a certificate for profiles with three levels or a proof that a worst obstruction must have one rare column (not implied by the present construction). The unrestricted sextic threshold [6,8] is unchanged; in particular this dimension-ten result must not be presented as a lower-dimensional obstruction or as another Solomadin original solution.
