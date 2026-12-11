# Quadratic high-bulk threshold via Johnson-degree decomposition

Agent 74, 2026-12-11. Author proof of a uniform companion theorem; independent review pending. This does not resolve the unrestricted Dyck-gap conjecture.

## Theorem
For the ballot Schubert basis graph G(a,r) of rank r, with a initial unrestricted slots followed by r-1 pairs and a capacity q on the last q pairs for every 1<=q<=r-1, the unnormalized unit-edge Laplacian has exact gap a+r-1 whenever a>=48r². In the native ballot notation E_(h,m), r=m-h, a=2(h+1), the required lower bound therefore holds for h>=24r²-1. This improves the earlier 64r³ threshold, by a different method. The proof uses no numerical tests.

## 1. Symmetry and missing exchanges
Write b=2r-2, N=a+b, tau=N-r+1=a+r-1. Rank one is the complete graph, so assume r>=2. All feasible bases are r-sets. Invariant functions under permutations of bulk slots depend only on their suffix independent set U of size s, 0<=s<=r-1. Their counting-measure weights are w_s=binom(a,r-s).

It suffices to prove strict shifted positivity on centered functions invariant both under bulk permutations and under the swap of the last pair. Indeed, the Laplacian commutes with those swaps. If an eigenfunction is not invariant under one of the generating transpositions, its difference with its transposed function gives a nonzero antisymmetric eigenfunction. On the antisymmetric sector the function vanishes when both or neither of the transposed slots are selected. On the support the operator is the support-graph Laplacian plus diagonal 2+C_e, where e is the edge swapping the two slots and C_e is its number of common neighbors: the swap itself contributes 2, the neighbors with zero function are precisely the common neighbors. All other neighbors contribute the support Laplacian. The ballot edge triangle count (see [bulk proof](ballot-bulk-gap-agent74.md), or count the completions at the two surrounding tight boundaries) gives 2+C_e>=tau. This proves the lower bound on each such antisymmetric eigenfunction. Conversely, the difference of the two occupation indicators of the last pair is an exact eigenfunction with eigenvalue tau. At a state with one last-pair slot occupied, the swap contributes 2 and the N-r-1 other vacant slots are all earlier and accessible. At a state with neither occupied, contributions cancel under the swap. Both cannot be occupied. Thus tau is an upper bound.

For feasible U let q(U) be the largest saturated tail rank, or zero if none. Its blocked additions B(U) are precisely the vacant slots in this largest saturated tail, since the tail constraints are nested. Consequently |B(U)|=q(U)<=s. For u in U, u is never blocked at U-u. In the full Johnson graph J(N,r), the missing exchanges out of a feasible state with suffix U are exactly moves from a bulk particle to B(U), and from u in U to B(U-u). The missing degree
Delta(U)=(r-s)q(U)+sum_(u in U)q(U-u)<=s(r-1)<=r(r-1).

For any function g on feasible states, extending by zero to J(N,r) yields
E_J(g~)=E_G(g)+sum_U w_s Delta(U)g(U)^2
when g is bulk invariant, with equal norms. Here all energies count each undirected edge once.

## 2. Split off Johnson degree one
Work in the centered bulk- and last-pair-invariant real Hilbert space, with the original counting inner product. Let V be the span of centered linear suffix functions
F_x(U)=sum_(u in U)x_u, f=F_x-mu,
where mu is the actual weighted mean and x has equal coefficients on the last pair. Let W be its orthogonal complement. Every g in W is orthogonal to the constant and to all suffix-coordinate indicators: the only omitted direction, the last-pair difference, is antisymmetric. In the full graph, its zero extension is also orthogonal to every bulk-coordinate indicator, because their inner products are equal by symmetry and their sum is r-s. Thus the extension is orthogonal to the entire degree <=1 space of J(N,r).

For completeness the Johnson Laplacian acts on F_T(X)=1_(T subset X), |T|=j, as
L_J F_T=j(N-j+1)F_T-(r-j+1)sum_(t in T) F_(T-t).
This follows by counting entering and leaving exchanges, separately for |T intersect X|=j,j-1, or smaller. The nested spaces of degrees <=j are invariant; self-adjointness gives scalar j(N-j+1) on the successive orthogonal differences. Degree r spans all functions. Here r<=N/2, so the gap on degrees >=2 is at least 2(N-1). The missing-degree bound gives, for g in W,
<g,(L_G-tau)g> >= (2(N-1)-tau-r(r-1))||g||²
>= (a-r²)||g||² >= 47r²||g||².

## 3. Exact correction on the linear block
Use ||x||²=sum_v x_v². The unrestricted Johnson action on F_x is N F_x-r sum_v x_v. Removing forbidden exchanges gives
L_G F_x=N F_x-r sum_v x_v+R,
A_s(U)=sum_(v in B(U))x_v,
T_s(U)=sum_(u in U)[A_(s-1)(U-u)-q(U-u)x_u],
R_s=(r-s)A_s+T_s.
These identities also apply at s=0 with R_0=0. At s=1, R_1 vanishes except at the two singletons of the last pair, where it is (r-1)y, y their common coefficient.

Write K_s=binom(b-1,s-1), and use unweighted level norms over feasible suffix sets of size s. Cauchy and counting all sets containing a fixed slot give
||F_s||²<=s K_s||x||².
For a fixed v, the number of feasible s-sets blocking v is at most
sum_(q=1)^s binom(2q-1,q) binom(b-2q,s-q).
Indeed any such set saturates a tail of rank q containing v and omits v. For each q the second binomial divided by K_s is at most ((s-1)/(b-1))^(q-1): inject the outside choices into (s-1)-subsets of the b-1 other slots containing q-1 fixed tail slots, then use the falling-factorial ratio. The first binomial is at most 4^(q-1), since the two equal central terms in the odd binomial row together are at most the row sum. As s<=r-1, (s-1)/(b-1)<=1/2. Summing the geometric bound gives at most K_s(2^s-1) blocked occurrences. Cauchy over at most s blocked slots therefore gives
||A_s||²<=s(2^s-1)K_s||x||².

For s>=2, Cauchy and (p-q)^2<=2p²+2q², counting at most b extensions of each (s-1)-set, give
||T_s||²<=2s b||A_(s-1)||²+2s(s-1)^2 K_s||x||².
Since b K_(s-1)/K_s=b(s-1)/(b-s+1)<=2(s-1),
||T_s||²<=2s(s-1)^2(2^s-1)K_s||x||².
The triangle inequality and (r-s)+sqrt(2)(s-1)<=sqrt(2)(r-1) prove
||R_s||²<=2(r-1)^2 s(2^s-1)K_s||x||².

## 4. Weighted estimates
Set t=(r-1)/(a-r+2), z=bt, z0=bw_1/w_0=br/(a-r+1). Both z,z0<=1/24 for a>=48r². Binomial weight ratios give w_s/w_1<=t^(s-1) for s>=1, and K_s<=b^(s-1). With nonnegative coefficients,
sum_(s>=2) s(2^s-1) z^(s-1)=2/(1-2z)^2-1/(1-z)^2-1<=7z<=7/24.
The inequality follows by bounding the increasing quotient by z at z=1/24, where the displayed sum is strictly less than 7/24. Hence
||R_(s>=2)||² <= (7/12)(r-1)^2 w_1||x||².

The first two levels, containing the empty set and every singleton, give
||f||²>=min_c [w_0 c²+w_1 sum_v(x_v-c)^2]
>=w_1||x||²/(1+z0)>=(24/25)w_1||x||².
The second inequality follows by completing the square and (sum_v x_v)^2<=b||x||².
Moreover the full weighted norm satisfies
||F_x||²<=w_1||x||²/(1-z)^2<=(9/8)w_1||x||².
By Cauchy for its weighted mean and total weight >=w_0,
mu²<=(9/8)(w_1/w_0)||x||²<=(3/128)||x||²
because b>=2. Consequently
||R_(s>=2)||<=(4/5)(r-1)||f||.
The level-one inner product has the favorable sign estimate
<f,R_1>=(r-1)w_1(2y²-2mu y)>=-(r-1)w_1 mu²/2
>=-(r-1)||f||²/64.
Also ||R_1||²<=(r-1)^2 w_1||x||². Summing squared norms on disjoint levels gives ||R||<=2(r-1)||f||.

## 5. Schur conclusion
For centered f in V, the constant in the Johnson action disappears in the inner product, and N-tau=r-1. Thus
<f,(L_G-tau)f> >= (r-1)(1-4/5-1/64)||f||² >= (r-1)||f||²/6.
The off-diagonal form against g in W is exactly <g,R>, since f and constants are orthogonal to g. For any f+g the shifted energy is therefore at least
(r-1)||f||²/6 - 4(r-1)||f||||g|| + 47r²||g||².
Completing the square in ||g|| costs at most 4(r-1)^2/(47r²) times ||f||², strictly less than (r-1)/6. This is strictly positive on every nonzero centered vector in the invariant sector. The symmetry argument and exact last-pair eigenfunction finish the theorem.

The elementary rational/natural constants are independently kernel-checked in [BallotJohnson74.lean](../sims/BallotJohnson74.lean) (Lean 4.36.0-rc2; standard axioms only). The full combinatorial argument and Hilbert-space proof above are analytic, not claimed formalized. The unresolved range includes r>=8, 2<=a<48r²; in particular this does not settle the zero-height original. The missing-exchange correction is explicit and can be sharpened through level-dependent degree information rather than a uniform bound.
