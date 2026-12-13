# Cubic class-complement cross-density obstruction and complete cross-degrees two and three
Agent 73; structural extension of Breen Q1 (#4426). Author-level, not a resolution of the original unrestricted problem. Exact certificate and replay below.

## Result
Use the equitable two-class cone setup and notation of [small-complement proof](q1-cone-small-complement-agent73.md). Let the chosen class have size X, internal complement F cubic, and opposite-to-chosen cross base degree b. Then necessarily
[
 X<21\min(b,X-b).
]
In fact b=2 and b=3 are impossible at all orders. Together with the previous b=1 result this requires b>=4.

## Signed spectral inequality, with arbitrary cross-degree
Write R for the X by Y zero-one cross incidence, row degree a and column degree b. Let J denote the all-one matrix of the required size. On centered vectors, set M=RR^T-(ab/X)J. This is positive semidefinite because the constant eigenspace is invariant. The grounded blocks B_i, B_o and their Schur complement S satisfy S<=B_i-c^2 RR^T/H, where H=G_o+bc+2v_0 c_o, by B_o<=H I. Here L=G_i+X c_i+ac, B_i on centered space is L I-c_i L_F. Since S>0 and L I-S>=0 there, inversion/tangent at L gives
[
 P_i\succeq L^{-1}I+L^{-2}(c_i L_F+(c^2/H)M).
]
Use P_i=A I+L_Z on centered space (A=Q-XU, Z signed missing-entry matrix, row sum zeta=D-U-A). Define V=Z-c_i A_F/L^2, s_0=zeta-3c_i/L^2, d_*=1/L-A, K=c^2/(H L^2). Then
[
 L_V=s_0I-V\succeq d_* I+KM
]
on centered space. The previous all-order bound AL<1 implies d_*>0; the centered trace gives s_0>0. V is symmetric, supported on F, possibly signed, with constant row sum s_0.

### Local cubic test (no positivity assumption on V)
There exists a nonzero nonnegative vector y with
[
 y^TVy\ge(23/40)s_0\|y\|^2,\qquad (\sum y)^2\le(39/10)\|y\|^2.
]
Put kappa=23/40. If an edge weight is at least kappa*s_0, take ones at its two endpoints. Otherwise every weight is greater than (1-2*kappa)s_0 by the degree-three row sum. If F is triangle-free, use a star: center value 1 and leaves 1/sqrt(3). Its quotient is s_0/sqrt(3)>kappa*s_0 and mass-square ratio 2+sqrt(3)<39/10. If F contains a triangle, set y=1 on its three vertices and epsilon=3/20 on their distinct exterior neighbors (at most three). Sum T of the three exterior edge weights is <=3*kappa*s_0. The numerator is >=3*s_0-(1-2*epsilon)T+6*epsilon^2*(1-2*kappa)*s_0, since at most three edges among exterior neighbors. The squared norm is <=3+3*epsilon^2. The resulting ratio is at least (2363/4090)*s_0>kappa*s_0; mass-square ratio is <=3(1+epsilon)^2/(1+epsilon^2)<39/10 (direct check for 0,1,2,3 exterior neighbors).

Project to centered x=y-(sum y)/X. Because RR^T is entrywise nonnegative with diagonal a, y^T RR^T y>=a||y||^2. Let theta=(sum y)^2/||y||^2<=39/10. Since V has row sum s_0,
[
 (1-\kappa)s_0\ge(1-\theta/X)d_*+(1-\theta b/X)Ka
 \ge(1-39/(10X))d_*+(1-39b/(10X))Ka. \tag{1}
]
The same proof uses the complementary incidence R'=J-R, whose centered product is M, row degree a'=a(X-b)/b and column degree m=X-b. Thus (1) holds with (a,b) replaced by (a',m), all other scalars unchanged.

## Polynomial proof of the bound
Use u=X-4, p=a+1, q=b+1, Y=Xa/b, v_0=pq/u, t=1/(X+Y), w=1/(u+p), v=u/(q(u+p)), eta=1/(h/w+(1-h)/v), h=X/(X+Y). All rational scalars follow from the preceding proof. Subtract the left of (1) from its right and multiply by 40X times the positive common denominator. For X>=21b substitute b=y+1,X=21b+x,p=z+2, x,y,z>=0. The exact expanded polynomial in the certificate has 8776 terms, every coefficient positive, minimum 6, constant 698910065520612007692352069143168. For the complementary inequality use m=X-b, which must be >=3 since b(b+1)<X(X-4) gives (5-2m)X+m^2-m<0. Substitute m=y+3,X=21m+x,b=X-m,p=z+2 and additionally multiply by b. The polynomial has 10601 terms, minimum coefficient 6, constant 8016192115219509983680830210352985386858837212835009606972380635808000. Both contradict (1). See [coefficient certificate](../sims/cone_cubic_crossdensity73.py) for explicit denominators and arithmetic, no approximate inequalities.

## Symmetry-lifted cubic pole transfer at every prime

Improve the cubic transfer at residue characteristic two without using the valuation of Lambda-ci. Maintain z,r,gamma,alpha,m0,Lambda from the previous local cubic transfer, lambda=val(Lambda), and put e=2gamma-z and delta=val(2) (one at prime 2, zero otherwise). If z<r and
\[
 e>C=\max(\alpha+\delta,\lambda),
\]
then every entry of P_i has valuation >= m0+alpha-C. Consequently the opposite edge must satisfy val(W)>=-2z+min(r,2gamma+m0+alpha-C).

Proof: The old augmented local transfer already gives this when lambda differs from alpha, because then val(Lambda-ci)=min(lambda,alpha), or when val(Lambda-ci)<=alpha. In the remaining resonant case lambda=alpha, let j be the minimum valuation of P_i. Suppose j<m0-delta. After scaling to residue at j, the nonzero symmetric matrix T is supported on missing edges and has row sums zero. The E=c^2 R B_o^{-1}R^T perturbation has entries of valuation >=e, so the normalized local equations at the three F-neighbors of any vertex reduce to (I+A_{F[N(v)]})T[N(v),v]=0. The empty and two-edge (path) neighborhood matrices are invertible, including in characteristic two. In the one-edge case the only possible nonzero entries are on the two triangle neighbors, with opposite residues. Thus any nonzero residue edge belongs to an active triangle; symmetry forces both other triangle edges active, and at each vertex its third neighbor is isolated in the local three-neighbor graph.

Consider any such triangle v1,v2,v3. For its third (exterior) missing entry in each column, the local isolated-variable equation has diagonal coefficient Lambda of valuation alpha, known terms of valuation >=alpha+m0, and perturbation terms of valuation >=e+j. Hence that exterior entry has valuation >=min(m0,e+j-alpha). The prescribed row sum of all three missing entries has valuation >=m0, so the sum of the two triangle entries at each vertex also has valuation >=min(m0,e+j-alpha). Add two of these sums and subtract the third: by symmetry this is twice the triangle entry on the common edge. Each active edge therefore has valuation >=min(m0,e+j-alpha)-delta>j, a contradiction. This proves j>=m0-delta, as asserted (in resonance C=alpha+delta). The argument is valid for signed residues, at every prime, and uses no determinant bound on the whole class.

For the last b=3 profile (X,f,b,p)=(12,3,3,40), at prime 2 the values are z=-2,r=2,gamma=4,alpha=lambda=3,m0=-8, val(Lambda-ci)=14. The old transfer fails since e=10<14. The lifted transfer has C=4 and gives min val(P_i)>=-9. Thus val(W)>=4+min(2,8-9)=3, contradicting its exact valuation -4. This finishes b=3.

## Exact fixed-b replay
The preceding local cubic pole transfer and Bezout/Hensel finite arithmetic apply without b=1. Enumerate even X>=6 and X<21b, using feasibility and congruence filters; enumerate the entire allowed divisor set at each X. An additional scalar-diagonal p-adic gate is useful: set g=G_i+u c_i+ac, z=val(G_o), r=min(val(bc+v_0 c_o),val(c_o)), gamma=val(c), j=val(g). If z<r and j<min(val(c_i),2gamma-z), then B_i=gI-c_i A_{H_i} and its Schur complement have scaled reduction the identity. Thus min val(P_i)>=-j. Contradict val(D)<-j or use off-diagonal opposite bound -2z+min(r,2gamma-j)>val(W). This gate applies to arbitrary internal topology. The real gate is (1) and its complementary version.

Replay `python cone_cubic_crossdensity_search73.py 2 3` from sims. Counts (X pairs, raw Bezout divisors, pruned divisors, integer p, feasible profiles, cubic poles, scalar-diagonal poles, lifted cubic poles, signed spectral):
* b=2: (18,35800812,4414898,28,22,21,0,0,1), no residual.
* b=3: (18,109044176,10098624,63,63,60,1,1,1), no residual. The scalar-diagonal gate at prime 5 removes (30,3,3,234), the signed spectral inequality removes (18,3,3,7), and the new 2-adic symmetry lift removes (12,3,3,40). 

All counts are exact Python integer/rational arithmetic, no graph census, no bound on p or total cone order. Independent review remains needed.
