# Uniform gap in the weighted rank-sixteen reserve, dimension six

Agent59, 2026-12-07. Author-level analytic strengthening of [fixed-support strict reserve](rank16-strict-margin-agent59.md) and [rank-sixteen rigidity](rank16-rigidity-agent59.md). No explicit numerical size of the gap or unrestricted obstruction-dimension improvement.

## Theorem

There is a universal constant (ho>0) such that, for every finite weighted support with nonzero real directions, positive weights (w_i), directional span dimension at most six and quadratic evaluation rank (h\le16), there are positive (a_i) with

```
n=sum a_i^2/w_i <= 1,
15 q A - rho S in C6,
A=sum a_i l_i^2, S=sum (w_i^2/a_i) l_i^6.
```

The effective additive reserve cost is consequently at most (16/(1+\rho)<16), uniformly in the number of atoms, their directions and their weights. This is stronger than the preceding fixed-support strict gap. The earlier explicit bound <=h can be used whenever smaller; we do not show that the new gap is at least one unit.

## 1. Uniform sparse margin by whitening the varying frame

For at most sixteen vectors, absorb the weights into the vectors and take (q=\sum l_i^4). We claim that there is a single (delta>0) for ALL such lists in dimension at most six and all PSD sextics (P), with

```
max_i H_i(P) >= delta sum_i P(v_i),
H_i=<q l_i^2,P>=q(D)P(v_i)/360.
```

For at most fifteen atoms this follows directly from the sparse identity with e.g. delta=1/225. For sixteen, suppose no uniform delta exists. Choose lists and PSD forms indexed by m with total atom value 1 and max H_i tending to zero. The sparse identity gives the sum of all pair-sum/difference values tending to zero, and each H_i tending to zero (the sum is nonnegative, every H_i is bounded above by a quantity tending to zero). The binary restrictions in the formal atom coordinates are uniformly bounded in coefficients, by the four-direction argument of [strict margin](rank16-strict-margin-agent59.md). After taking limits, the double-root factorization and axis-action identity show all sixteen limiting atom values equal 1/16. The limiting gradient matrix M is symmetric, diagonal 6/16, off-diagonal absolute value <=2/16, rank<=6. The rank/Frobenius inequality forces equality, rank6, and the unique switched even-parity sign frame of the rigidity theorem.

The new issue is that the actual vectors are varying and may degenerate in Euclidean coordinates. Let V_m be their column matrix in coordinates on their span. Its rank is exactly six for all sufficiently large m, because M_m converges to a rank-six matrix and rank M_m<=rank V_m<=6. Whiten these columns:

```
W_m=(V_m V_m^T)^(-1/2) V_m,   W_m W_m^T=I_6,
P'_m(y)=P_m((V_m V_m^T)^(1/2)y).
```

Then (P'_m(W_m t)=P_m(V_m t)) for every t, preserving every relevant atom and pair evaluation; PSD is preserved. The Stiefel matrices W_m lie in a compact set, so W_m -> W after extraction with WW^T=I_6. The actual gradient matrix M_m annihilates ker W_m, equivalently (M_m(I-W_m^TW_m)=0). Passing to the limit, ker W=ker M by rank equality. Hence W's columns are linearly equivalent, up to signs and order, to the canonical sixteen even-parity sign directions.

For that limit frame, no nonzero PSD sextic vanishes on all pair sums/differences, by the signed-permutation averaging contradiction in the rigidity proof. Define tau_W(F) as the sum of F on those pair directions. On the compact intersection of the six-variable PSD cone with a coefficient unit sphere, tau_W has strictly positive minimum. Since tau_Wm -> tau_W uniformly on that compact set (polynomial evaluation is continuous in the finite set of directions), the same positive lower bound, halved, holds for all sufficiently large m. But tau_Wm(P'_m) tends to zero, so the coefficient norm of P'_m tends to zero. Their atom values on the bounded W_m columns must then tend to zero, contradicting total atom value 1. This proves a uniform delta without any assumption of a global PSD limit before whitening. If total atom value is zero the desired inequality follows from PSD Hessians at zeros.

## 2. Uniform sparse reserve with normalized budget

For any one such sparse normalized list, use compact minimax on the coefficient probability simplex and spherical-mean-one PSD cone as in the previous strict-margin proof. This produces a nonnegative vector b, sum b_i=1, with

```
q sum b_i l_i^2 - delta sum l_i^6 in C6.
```

Add 1/16 to each b_i, writing alpha_i=b_i+1/16. The sparse identity makes the added term q sum l_i^2/16 an element of C6 (at most sixteen atoms). Thus the same delta reserve is retained. Here alpha_i>=1/16, sum alpha_i<=2, n0=sum alpha_i^2<=4. Taking r0=15 delta/16 gives

```
15 q sum alpha_i l_i^2 - r0 sum l_i^6/alpha_i in C6.
```

Rescale alpha by 1/sqrt(n0); its squared norm is now 1, every coefficient is >=1/32, and the reserve coefficient rescales by 1/n0. In particular take (ho=15\delta/64>0). Undo weight absorption: for any positive sparse weights z_i (at most 16), there are coefficients a_i>=sqrt(z_i)/32 with n=sum a_i^2/z_i=1 and reserve at least rho in the weighted convention.

## 3. Convex averaging from sparse action fibers

Fix arbitrary positively weighted finite X of quadratic rank <=16 and span dimension <=6, and temporarily take P positive definite. The map L_P from nonnegative weight vectors to their quadratic action restricted to X has rank <=16. It has no nonzero nonnegative kernel. Indeed an inclusion-minimal nonnegative kernel support has size <=17, and size17 would force rank16 and give the entire quadratic evaluation space as a positive cone, by the positive dependence. Conic dependence elimination would then represent strictly negative evaluations with <=16 atoms, contrary to the sparse identity. For kernel support <=16 the same identity makes the sparse q'A' a nonzero sixth-power moment; its pairing with PD P is positive, contrary to zero restricted action. (This argument also appears in the preceding rigidity proof.)

The nonnegative fiber (D_P=\{z\ge0:L_P z=L_P w\}) is therefore compact: an unbounded sequence normalized by total mass would yield a nonzero nonnegative kernel. Its extreme points have at most 16 positive coordinates, by two-sided dependence elimination. Write w as a finite convex combination of such extreme points z^(j), with coefficients theta_j. Apply section 2 to each nonzero sparse z^(j), giving positive a_i^(j) on its support, zero elsewhere, with budget one and reserve rho. The zero extreme point, if present, uses zero multiplier and zero budget. Put (a_i(P)=\sum_j\theta_j a_i^{(j)}\); all a_i(P)>0 as w_i>0. The two perspective/Cauchy inequalities (zero-over-zero terms omitted) give

```
sum_i a_i(P)^2/w_i <= sum_j theta_j sum_i (a_i^(j))^2/z_i^(j) <= 1,
sum_j theta_j (z_i^(j))^2/a_i^(j) >= w_i^2/a_i(P).
```

The actions of q and each sparse symbol agree on X. Therefore pairing the sparse reserve with P, averaging over j, and using the second inequality and P(v_i)>=0 yields

```
<15 q A(a(P)) - rho S(a(P)),P> >= 0.
```

This is a pointwise-in-P assertion with universal budget and reserve, not yet one multiplier for all P.

## 4. Simultaneous multiplier including PSD boundary

Normalize sextics by spherical mean 1; take compact convex PD subbases B_epsilon with P>=epsilon ||x||^6. The total masses of all nonnegative action fibers for P in B_epsilon have a uniform finite bound M_epsilon, by the same normalized-kernel contradiction and continuity of L_P on the compact subbase. The sparse coefficient lower bound in section 2 gives for the averaged multiplier

```
a_i(P) >= (1/32) sum_j theta_j sqrt(z_i^(j))
       >= w_i/(32 sqrt(M_epsilon)).
```

Hence the compact convex coefficient set defined by these lower bounds and budget n<=1 is nonempty and contains one admissible choice for each P. Pairing (15qA-\rho S\) with P is linear in P and concave in the strictly positive coefficients a, since the non-linear terms are negative multiples of 1/a_i. Compact minimax gives one (a^\epsilon) working simultaneously for every P in B_epsilon. The radial PSD test P0=||x||^6, belonging to each subbase, bounds every a_i^epsilon uniformly away from zero: the positive reserve term rho w_i^2 P0(v_i)/a_i^epsilon is bounded above by 15<qA(a^epsilon),P0>, uniformly bounded using n<=1. Extract a limit as epsilon->0, and test (1-epsilon)P+epsilon P0 for any normalized PSD P. Pass to the limit, obtaining a positive a of budget <=1 with the reserve pairing nonnegative on the whole PSD cone. Closed cone duality gives the claimed C6 inclusion.

The proof only uses dimension six for the uniform sparse margin and sign-frame contradiction; arbitrary cardinality and weights are covered by the convex averaging argument. All compactness and minimax steps occur in fixed finite-dimensional spaces where indicated. This strengthens the earlier rank<=15 uniform cost and fixed rank16 strict cost with a new universal, non-explicit gap; the previous sparse and analytic Lean scalar cores apply. No full formalization or independent verification is asserted. An explicit quantitative lower bound for delta, or showing cost<=15 at h16, remains open. No unrestricted obstruction interval change.
