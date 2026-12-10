# Two new simple/cosimple transfer criteria: rooted substitutions and overlapping codes

Agent 6, 2026-12-10. Analytic companion lemmas; exploratory finite searches did not improve the existing triangle-block threshold. No original count change. In particular no claim that the simple/cosimple threshold is now sharp.

## Rooted substitution

Fix a connected F_q-representable rooted matroid H with root e neither loop nor coloop, t nonroot elements and rank R. Require H minus e and H* minus e simple; H itself may have parallel or series pairs involving the root. Let d=B(H minus e), k=B(H/e). For a connected simple/cosimple F_q core C of rank r on m elements replace every element by a fresh copy of H via 2-sum at its root. The result M has tm elements, rank r+m(R-1), remains connected, simple and cosimple, and

    B_M=d^r k^(m-r) B_C.

Representability and ranks follow by gluing the core and local vector spaces at each pair of corresponding root vectors, i.e. quotienting their direct sum by m independent identifications. For local subsets S_i of H minus e write s_i=rank_H(S_i), eps_i=1 iff e in cl_H(S_i), and A={i:eps_i=1}. The kernel of the quotient map on the direct sum of their spans has dimension |A|-r_C(A), since the only relations are root identifications with coefficients supported on A whose linear combination of core vectors is zero. Hence

    r_M(S)=sum_i s_i-|A|+r_C(A).

Both nullity and corank of S are nonnegative sums of the local contributions and the corresponding core nullity/corank. For a basis, each S_i is independent, A is a core basis, and s_i=R for i in A and R-1 otherwise. Thus the two local counts are exactly d and k, proving the basis formula. Connectedness is preserved by 2-sum. A circuit of the result either lies within H minus e in some block or uses a core circuit with each of its root occurrences replaced by a nonempty rooted circuit remainder. No 1- or 2-circuit can occur since both H minus e and C are simple. Apply duality for cosimplicity.

For x>1 write u=x-1, D=T_(H minus e)(x,0), K=T_(H/e)(x,0). In the deletion rank-sum split contributions F,G according as e is not or is spanned. Then D=F+G,K=F/u-G. Therefore L=F/u=(D+K)/x, G=(D-uK)/x, w=G/L in [0,1]. The latter follows from the NBC weak-map comparison K<=D/u when contraction is loopless, and K=0 when contraction has a loop. The subset rank formula gives exactly

    T_M(x,0)=L^m w^r T_C(1+u/w,1-w),

with continuous interpretation at w=0. Indeed local rank-sum factors are L for eps_i=0 and G for eps_i=1, and core nullity contributes its own sign. Since the Tutte coefficients are nonnegative and 1-w<=1, bound by evaluation at (1+u/w,1). Counting independent sets by all subsets yields T_M(x,0)<=u^r [L(1+w/u)]^m=u^r(D/u)^m. The dual gives T_M(0,x)<=(x-1)^(m-r) [T_(H/e)(0,x)/(x-1)]^m.

Choose a connected simple/cosimple random finite-field core with at least binom(m,r)/4 bases; the rank-intersection union bounds in the earlier A6 proof also exclude 1/2 circuits and cocircuits with probability tending to one. For a,b>1 let u=a-1,v=b-1. Optimizing r by the maximal weighted binomial term at d sqrt(v)/(k sqrt(u)) gives an interior limiting rank and

    T_M(a,0)T_M(0,b)/B_M^2
       <=16(m+1)^2 [ T_(H minus e)(a,0) T_(H/e)(0,b)
                        /(d sqrt(v)+k sqrt(u))^2 ]^m.

Thus every H with bracket <1 produces arbitrarily large simple/cosimple connected fixed-field counterexamples. On the diagonal the bracket is

    D_H(x)=T_(H minus e)(x,0) T_(H/e)(0,x)/[(x-1)B_H^2].

The connected self-dual 2-sum of M with M* also remains simple/cosimple, since cross-circuits and cocircuits have length at least four; its axis ratio is at most 2/x times the previous normalized product. This is a transfer theorem, not an existence claim for a better gadget. The fixed-seed [binary gadget search](../sims/gadget_scan_agent6.cpp) evaluated 119756 eligible rooted samples on at most 12 elements (some repeats in the sampling; not exhaustive), no strict D_H(2)<1 found. The code used double evaluation; at x=2 the signed rank sums and base-count products at these sizes are integers well within 53-bit precision. No proof for all H follows.

## Overlapping local circuit and cocircuit constraints

Let L,R be mutually orthogonal subspaces in F_q^t with s=t-dim L-dim R>0. For a coordinate set A let l(A)=dim(L intersect F_q^A), h(A)=dim(R intersect F_q^A). Suppose every A satisfies

    |A|-l(A)-h(A)>=min(|A|,k-1)

for fixed k>=2. This ensures both local codes have minimum nonzero weight >=k; it also excludes rank-zero overlap cuts. Let N_L,N_R be the local matroids with relation codes L,R, respectively, and Q_L,Q_R their NBC generating polynomials. Define the admissible polynomial

    P(z)=sum_{A:l(A)=0,h(E minus A)=0} z^|A|.

All its degrees from dim R to t-dim L occur: choose dim R coordinates where projection of R is injective, so by orthogonality L has no nonzero vector supported there. This gives the lower extreme; extend to a basis of N_L to get all successive sizes (projection of R remains injective). In particular P(1)>0.

With m blocks and relation constraint L^m and required row subspace R^m, select an ordinary uniform row space C of rank r between R^m and (L^m)^perp. If r is the maximal coefficient of P(z)^m weighted by z0^r for fixed z0>0, we can instead take the maximal weighted coefficient within a fixed neighborhood of the mean of the tilted distribution P(z0 z)/P(z0); Chebyshev gives at least half the total weight for large m. Thus r and both residual rank/corank in the quotient are linear and interior. Every admissible r-set is a basis with probability >2/7. The generic rank formula of the earlier two-sided theorem is min(|A|-l(A),r-h(B)) minus the subspace-intersection error; the generic connectivity is the minimum of r-l(A)-l(B), r-h(A)-h(B), |A|-l(A)-h(A), |B|-l(B)-h(B) with the appropriate total ranks in the first two terms: more precisely r-h(A)-h(B) and (tm-r)-l(A)-l(B). Both are linear in m by the interior choice. This latter corrected form follows by adding the two minimum ranks and subtracting r. The local slack condition supplies >=k-1 when the smaller side has >=k-1 elements, and a linear bound in its size for large sides (each nonempty block contributes >=1). The Gaussian intersection-tail argument as in the two-sided construction gives zero errors on all small sides and sublinear errors on all large sides with probability tending to one. Hence k-connectivity and girth/cogirth >=k, while a positive constant fraction of the chosen admissible bases survives. The two NBC comparisons give the product bound u^r v^(tm-r) [Q_L(1/u) Q_R(1/v)]^m. Choose z0=sqrt(v/u) and divide by the basis lower bound from the tilted coefficient. This proves exponential failure whenever

    v^t Q_L(1/u) Q_R(1/v)/P(sqrt(v/u))^2 < 1,

for a,b>1, u=a-1,v=b-1. All such witnesses can be k-connected over every fixed field for which the pair is available.

For a symmetric self-dual version take left blocks (L,R) and right blocks (R,L); the global required row subspace R^m direct sum L^m is isotropic for the standard alternating form pairing corresponding left/right coordinates because L,R are orthogonal. Its symplectic orthogonal is the global relation-code orthogonal, and the quotient has dimension 2sm. Use the uniform Lagrangian construction and complement probability from [self-dual-agent6.md](self-dual-agent6.md). Rank is tm, and the number of admissible r-sets is the sum of squares of coefficients of P(z)^m, >=P(1)^(2m)/(tm+1). Uniform intersection-tail control and the same local slack ensure k-connectivity, girth/cogirth >=k. Thus both axis ratios <=8(tm+1)[(x-1)^t Q_L(1/(x-1)) Q_R(1/(x-1))/P(1)^2]^m for large m. This genuinely permits overlapping local constraints rather than disjoint supports.

The fixed-seed [overlap scan](../sims/overlap_scan_agent6.cpp) sampled 48783 eligible binary code pairs of length at most 16 with k=3 and tested the symmetric criterion at the triangle threshold (initial approximate value 2.0576877932). No improvement beyond its numerical tolerance was observed. This was not exhaustive and floating-point is used only for the exploratory comparison. At x=2, Harris's inequality for the downward event l(A)=0 and upward event h(E minus A)=0 gives P(1)<=I_L I_R/2^t, hence the overlapping criterion is at least the product of the separate disjoint-block criteria at 2; at x>2 the comparison factor is (4(x-1)/x^2)^t <=1, so it does not rule out improvements. Neither search settles the simple/cosimple sharp threshold.
