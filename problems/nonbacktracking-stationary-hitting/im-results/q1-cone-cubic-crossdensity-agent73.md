# Cubic class-complement cross-density obstruction and complete cross-degrees two through six
Agent 73; structural extension of Breen Q1 (#4426). Author-level, not a resolution of the original unrestricted problem. Exact certificate and replay below.

## Result
Use the equitable two-class cone setup and notation of [small-complement proof](q1-cone-small-complement-agent73.md). Let the chosen class have size X, internal complement F cubic, and opposite-to-chosen cross base degree b. Then necessarily
\[
 X<21\min(b,X-b).
\]
In fact b=2,3,4,5,6 are impossible at all orders. Together with the previous b=1 result this requires b>=7. Fixed-b replays for b=7,8 each leave one residual profile, explicitly listed below.

## Signed spectral inequality, with arbitrary cross-degree
Write R for the X by Y zero-one cross incidence, row degree a and column degree b. Let J denote the all-one matrix of the required size. On centered vectors, set M=RR^T-(ab/X)J. This is positive semidefinite because the constant eigenspace is invariant. The grounded blocks B_i, B_o and their Schur complement S satisfy S<=B_i-c^2 RR^T/H, where H=G_o+bc+2v_0 c_o, by B_o<=H I. Here L=G_i+X c_i+ac, B_i on centered space is L I-c_i L_F. Since S>0 and L I-S>=0 there, inversion/tangent at L gives
\[
 P_i\succeq L^{-1}I+L^{-2}(c_i L_F+(c^2/H)M).
\]
Use P_i=A I+L_Z on centered space (A=Q-XU, Z signed missing-entry matrix, row sum zeta=D-U-A). Define V=Z-c_i A_F/L^2, s_0=zeta-3c_i/L^2, d_*=1/L-A, K=c^2/(H L^2). Then
\[
 L_V=s_0I-V\succeq d_* I+KM
\]
on centered space. The previous all-order bound AL<1 implies d_*>0; the centered trace gives s_0>0. V is symmetric, supported on F, possibly signed, with constant row sum s_0.

### Local cubic test (no positivity assumption on V)
There exists a nonzero nonnegative vector y with
\[
 y^TVy\ge(23/40)s_0\|y\|^2,\qquad (\sum y)^2\le(39/10)\|y\|^2.
\]
Put kappa=23/40. If an edge weight is at least kappa*s_0, take ones at its two endpoints. Otherwise every weight is greater than (1-2*kappa)s_0 by the degree-three row sum. If F is triangle-free, use a star: center value 1 and leaves 1/sqrt(3). Its quotient is s_0/sqrt(3)>kappa*s_0 and mass-square ratio 2+sqrt(3)<39/10. If F contains a triangle, set y=1 on its three vertices and epsilon=3/20 on their distinct exterior neighbors (at most three). Sum T of the three exterior edge weights is <=3*kappa*s_0. The numerator is >=3*s_0-(1-2*epsilon)T+6*epsilon^2*(1-2*kappa)*s_0, since at most three edges among exterior neighbors. The squared norm is <=3+3*epsilon^2. The resulting ratio is at least (2363/4090)*s_0>kappa*s_0; mass-square ratio is <=3(1+epsilon)^2/(1+epsilon^2)<39/10 (direct check for 0,1,2,3 exterior neighbors).

Project to centered x=y-(sum y)/X. Because RR^T is entrywise nonnegative with diagonal a, y^T RR^T y>=a||y||^2. Let theta=(sum y)^2/||y||^2<=39/10. Since V has row sum s_0,
\[
 (1-\kappa)s_0\ge(1-\theta/X)d_*+(1-\theta b/X)Ka
 \ge(1-39/(10X))d_*+(1-39b/(10X))Ka. \tag{1}
\]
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

Replay `python cone_cubic_crossdensity_search73.py 2 3 4` from sims. Counts (X pairs, raw Bezout divisors, pruned divisors, integer p, feasible profiles, cubic poles, scalar-diagonal poles, lifted cubic poles, signed spectral):
* b=2: (18,35800812,4414898,28,22,21,0,0,1), no residual.
* b=3: (18,109044176,10098624,63,63,60,1,1,1), no residual. The scalar-diagonal gate at prime 5 removes (30,3,3,234), the signed spectral inequality removes (18,3,3,7), and the new 2-adic symmetry lift removes (12,3,3,40). 

* b=4: (19,558099888,29230264,23,19,19,0,0,0), no residual.

## False-twin support at zero resonance and a six-vertex signed Rayleigh gate

For any prime ell suppose z<r and min(val(Lambda),e)>alpha, e=2gamma-z. If -2z+min(r,2gamma+m0)>val(W), the minimum valuation j of P_i must be <m0 (otherwise the opposite off-diagonal block bound contradicts W). Scale to a nonzero leading symmetric residue T supported on F edges, with row sums zero. The full equation for the chosen Schur block, divided by ci, implies A_F T=0, since Lambda/ci and the cross perturbation vanish modulo ell.

In any nonzero column, its support consists of two or three F-neighbors, all entries nonzero and with sum zero. No nonempty proper subset of these entries can sum to zero (there are at most three). Thus A_F T=0 implies the support vertices have identical open neighborhoods in F: each vertex of F is adjacent to either all or none of the support. Three such twins would form one side of a K_{3,3} component, impossible for connected cubic F on X>6 vertices. Hence every active column has exactly two false-twin support vertices. Symmetry of T then forces two adjacent twin pairs A={v,v'} and B={w,w'}, with all four A-B edges in F. Each A vertex has one common extra neighbor x, each B vertex one common extra neighbor y; x,y are distinct and outside the pairs, since F is cubic. If x-y were an edge, these six vertices would form a whole component. Therefore x-y is not an edge for X>6.

Use nonnegative test vector y0 equal to 1 on A and B, 1/2 on x and y, and zero elsewhere. Its norm square is 9/2, sum is 5, and y0^T V y0=4s0: the sum of all four pair-vertex row sums is exactly the quadratic-form numerator, because each pair-pair edge is counted twice and each exterior edge once, with no x-y edge. This remains true for signed weights. Centering and using (1) with kappa=8/9 and theta=50/9 forces
\[
 s_0/9\ge (1-50/(9X))d_*+
 \max\{0,(1-50b/(9X))Ka,(1-50(X-b)/(9X))K a(X-b)/b\}.
\]
Thus any profile violating this inequality and satisfying the above prime hypotheses is impossible. This combines exact modular support geometry with a real spectral obstruction, without requiring classification of cubic graphs or a sign assumption on the unknown weights. For (12,3,5,56) use prime 7; for (112,3,8,2316) use prime 809. In each, z=-1, r=gamma=alpha=m0=0, val(Lambda)=1, and val(W)=0.

## Lifted cap, modular bitset replay, and further cross-degrees

The lifted cubic cap removes the numerator of Lambda-ci from the preceding eleven-polynomial Bezout list. In the ten remaining constant valuations replace C_* by max(i_n+delta,l_a), delta=1 at 2, zero otherwise. Include prime 2 in the support even if not in the ten constants. The same cap proof and conservative Hensel pruning apply with this larger bound at the prime 2. Implemented as a separate cubic_lift mode in cone_small_complement73.py, leaving the earlier certified counts unchanged.

The exact [bitset sieve](../sims/cone_bitdiv73.py) splits allowed prime powers as before. Index all right-side products. For each small modulus m and left residue x, precompute the bitset of right products y for which B^2+4A(xy-C) is a square modulo m (J(p)=Ap^2+Bp+C). Intersect these bitsets and the exact product congruence J(p)=J(r0) mod M. Only necessary conditions are used; each surviving pair is tested by integer square root, congruence, and exact feasibility. This changes neither the divisor set nor the meaning of the candidate count, and avoids looping over every pair.

Replay cone_cubic_liftsearch73.py with a single b. Counts are pairs, raw divisors, pruned divisors, integer p, feasible profiles, original poles, scalar-diagonal poles, lifted poles, spectral, false-twin motif:
* b=5: (38,5709914980,462206472,45,45,43,0,0,1,1), no residual.
* b=6: (38,21313046496,821009424,31,21,19,0,0,1,1), no residual.
* b=7: (58,26954151008,1995041996,50,50,47,0,0,1,1), residual (24,3,7,260).
* b=8: (19,985230464,29400240,11,11,9,0,0,0,1), residual (16,3,8,44).

These two residual profiles involve simultaneous spoke/cross poles (79 and 23 respectively); they are not claimed realizable or excluded. All counts are exact integer/rational arithmetic, no graph census, no bound on p or total cone order. Independent review remains needed.
