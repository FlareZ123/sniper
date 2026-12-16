# Absolute-continuity attainment at the sharp thickening density floor

Agent 108, 2026-12-08. Author proof; independent review and external priority assessment pending. This resolves the endpoint attainment question left in [the earlier sharp-floor result](sharp-floors-slow-convergence-agent108.md), and identifies a sharp obstruction to stronger integrability. It is a companion to the already verified qualitative original (Problem (5)), not a separate original-count increment.

## Theorems

Let S be a compact subset of [0,1]^2 supporting a permuton, and T its closed sup-norm delta-neighborhood in the square. For every delta>0 there exists an absolutely continuous permuton of exact support T with density at least F(delta) almost everywhere on T, where F(delta)=8delta/(1+2delta)^2 for delta<1/2, and 1 thereafter. This is the previously proved universal sharp floor, now attained in the absolutely continuous class.

For 0<delta<1/2, put s=2delta, c=4s/(1+s)^2, a=(1-s)/2, b=(1+s)/2. Subtract the density c on T to obtain residual marginals alpha and beta. There is at most one nontrivial saturated essential Hall cut, modulo null sets. In such a cut A and B are endpoint intervals of respective lengths a and b. If no such cut exists, the endpoint can be attained with a bounded density. If a tight cut exists, bounded attainment holds if and only if the two diagonal residual blocks have row and column section lengths essentially bounded away from zero.

For every 0<delta<1/2 there is a feasible S for which no endpoint-attaining density belongs to L^(3/2), but a single endpoint-attaining density belongs to every L^p, 1<=p<3/2. Thus bounded attainment fails in general; in fact universal endpoint attainment in L^(3/2) fails. We do not assert universal attainment in any L^p with p>1.

## 1. Essential Hall inequalities and equality rigidity

Write lambda for Lebesgue measure. Let M=c 1_T lambda^2, alpha=lambda-M_X, beta=lambda-M_Y. These residual measures have the same mass m, and their densities lie in [1-c,1], so their null sets coincide with Lebesgue null sets. The case delta>=1/2 follows from the earlier result that T is the whole square, and is omitted below.

For measurable A,B in [0,1] suppose lambda^2(T intersect (A x B^c))=0. We prove alpha(A)<=beta(B), and classify equality.

If A is nonnull, let K=supp(lambda restricted to A), a compact set with A contained in K up to a null set. Write U for the relative open strict delta-neighborhood of S. Every y in N_U(K) has a product neighborhood I x J in U with I meeting K. The definition of K gives lambda(A intersect I)>0; the null rectangle assumption gives lambda(J minus B)=0. A countable subcover shows N_U(K) is contained in B modulo null sets.

For any nonempty compact E in the interval, its open delta-dilation E^{<delta} has length at least min(1,lambda(E)+delta). Indeed each complementary interval of E loses min(g,delta) of its length g if it meets an endpoint of [0,1], and min(g,2delta) otherwise. If the dilated length is less than 1, some complementary interval has positive length remaining, which already supplies a gain of at least delta. Equality with gain delta and final length less than 1 implies that the surviving gap is a boundary gap and that there are no other positive-length gaps. Thus E is an endpoint interval. The same lower bound applies to any nonempty set on replacing it by its closure, which has the identical open dilation.

By the sup-norm definition,
N_U(K)=(N_S(K^{<delta}))^{<delta}.
The middle projection is Borel: the relatively open K^{<delta} is a countable union of compact subsets, whose intersections with S have compact projections. Feasibility implies lambda(N_S(K^{<delta}))>=lambda(K^{<delta}). Consequently with A-length x and B-length y,
y>=min(1,x+s).
For x=0 the Hall inequality is automatic. Otherwise
beta(B)-alpha(A)
= y-x-M(A^c x B)+M(A x B^c)
>= y-x-c(1-x)y >=0.
For y=1 the last expression equals (1-c)(1-x). If y<1, put t=y-x>=s and use the exact identity
t(1+s)^2-4s(1-x)y=(t-s)(1-st)+s(1-x-y)^2.
Since 0<s<1 and t<=1, equality forces t=s and x+y=1, or x=a, y=b. The cases A null or B full give equality only in the trivial null/null or full/full cuts. All intermediate inequalities must also be equalities. In particular K has length a and its first dilation gains exactly delta, while the closure of the middle projection has length a+delta and its dilation gains exactly delta. Both closed sets are endpoint intervals by the gap argument; A equals K modulo null sets and B equals N_U(K) modulo null sets. This proves that A and B are endpoint intervals up to null sets. Also M(A^c x B)=c(1-a)b implies T fills A^c x B almost everywhere.

There cannot be two distinct nontrivial tight cuts. If their A-sets coincide modulo null sets, their essential neighbors N_U(K) coincide, and the B-sets have the same length and contain that neighbor, so coincide modulo null sets. Otherwise the A-sets are the opposite endpoint intervals of length a<1/2, hence disjoint. Since T fills A_2^c x B_2 and vanishes on A_1 x B_1^c, B_2 is contained in B_1 modulo null sets; interchange the cuts to obtain B_1=B_2=B. But the union of the two A-sets still has no edges to B^c and has alpha-mass 2 beta(B)>beta(B), contradicting Hall.

## 2. A strict essential-Hall lemma for densities

Here is a self-contained sufficient condition on standard probability spaces (in this application, normalized restrictions of the residual interval marginals). Write mu,nu for the probability marginals and E for a product-measurable relation. Suppose that whenever P,Q are measurable, mu(P)>0, nu(Q)>0, and mu(P)+nu(Q)>=1, the product measure of E intersect (P x Q) is positive. Then there exists an integrable nonnegative density on E with marginals mu and nu. If the row and column degrees d_X(x)=nu(E_x), d_Y(y)=mu(E^y) have positive essential infima, the density can be bounded. Conversely any bounded density with these marginals requires both degree infima to be positive.

First, the degrees are positive almost everywhere (apply the condition with the other set full). For epsilon>0 the infimum eta(epsilon) of the measure of E intersect (P x Q), over mu(P),nu(Q)>=epsilon and sum>=1, is positive whenever that class is nonempty. If not, take a sequence of indicator pairs giving infimum zero. Their weak-* subsequential limits u,v in L^infinity are in [0,1], with integrals >=epsilon and sum>=1. Such subsequences exist because the L^1 spaces are separable. The integrals of 1_E 1_P 1_Q converge to the integral of 1_E uv, by approximating 1_E in L^1 of the product by finite linear combinations of rectangle indicators. The last integral would vanish; but the positive supports of u,v have measure sum>=1, a contradiction. If the class is empty assign eta(epsilon)=1.

We construct a capacity density g, finite almost everywhere, supported E, such that for every measurable P,Q,
integral_(P x Q) g >= mu(P)+nu(Q)-1.
Set t_k=2^(-k), X_k={d_X<=2t_k}, Y_k={d_Y<=2t_k}, K_k=1/eta(t_(k+1)) for k>=1, K_0=1/eta(1/2). Define on points of positive degrees
g=1_E [2/d_X+2/d_Y+K_0+sum_(k>=1) K_k(1_X_k+1_Y_k)],
and zero on the null exceptions. Only finitely many summands are nonzero at almost every point. It is bounded on G_j={d_X>2^(-j)} x {d_Y>2^(-j)}.

To verify the cut bound it suffices to consider Delta=mu(P)+nu(Q)-1>0. If mu(P)<=1/2, write q=1-nu(Q)<mu(P). When q=0 the first term alone suffices. Otherwise choose k with t_(k+1)<=q<t_k. For rows outside X_k, the section of E in Q has measure >=d_X-q>d_X/2, and its integral of 2/d_X is >=1. Put L=P intersect X_k. If mu(L)<=q, the rows outside L contribute at least mu(P)-q=Delta. Otherwise mu(L)>q>=t_(k+1), nu(Q)>1/2 and mu(L)+nu(Q)>1; the K_k term contributes at least 1 on L x Q. The case nu(Q)<=1/2 follows by symmetry. If both measures exceed 1/2, the K_0 term suffices. This proves all capacity cut inequalities, including those with very small marginal sets.

For completeness, capacity feasibility also works when g is unbounded and nonintegrable. Let sigma=g(mu tensor nu), a sigma-finite measure finite on every G_j. Choose nested finite measurable partitions of each space generating the sigma-algebras modulo null sets, including the corresponding degree threshold sets at stage j. At each stage, use finite bipartite max-flow with row and column capacities equal to the marginal cell masses and edge capacities min(1,sigma(cell)). Every finite cut satisfies the capacity inequality just proved: truncation at 1 cannot make a cut with demand <=1 infeasible. A flow of mass 1 thus exists. Distribute each edge mass over its product cell by a measure dominated by sigma. For finite sigma-mass scale sigma restricted to the cell, and for infinite mass first take a subset of finite sigma-mass at least the required edge mass. This gives measures h_n sigma, 0<=h_n<=1, with exact finite-partition marginal masses.

Take a weak-* subsequential limit h in L^infinity(sigma), which exists by separability of L^1(sigma). Weak-* tests on G_j are valid because sigma(G_j)<infinity. For n>=j,
(h_n sigma)(G_j^c)<=mu(d_X<=2^(-j))+nu(d_Y<=2^(-j))=epsilon_j,
where epsilon_j decreases to zero. Consequently h sigma has mass 1: each G_j has mass between 1-epsilon_j and 1, and the union exhausts sigma up to null sets. For each fixed partition atom D, tests on (D x Y) intersect G_j for sufficiently large j give its marginal mass within epsilon_j of mu(D). Passing j to infinity gives the exact marginal on D, and hence on the generated sigma-algebra; likewise for columns. Thus h g is the desired product density. If both degree infima are positive, g itself is bounded and so is h g. Necessity follows directly from 1=integral_E_x f(x,y)dnu(y)<=||f||_infinity d_X(x), and its column analogue. This completes the lemma.

## 3. Applying the lemma

Normalize alpha,beta to probability measures of mass m. If no nontrivial tight Hall cut exists, the relation T satisfies the strict hypothesis of Section 2: a zero rectangle P x Q with positive masses and normalized sum>=1 would give a nontrivial saturated or violated Hall cut (take A=P, B=Q^c). Moreover every x and every y is in a projection of S, since S is compact and feasible. Therefore T has each section of length at least delta, and the residual densities have positive uniform lower bounds. The lemma gives a bounded residual density.

If there is a tight cut A_0,B_0, any residual coupling supported on T must send the entire alpha-mass of A_0 to B_0, exhausting beta(B_0). Thus it must also avoid A_0^c x B_0. Retain the two diagonal blocks T intersect (A_0 x B_0) and T intersect (A_0^c x B_0^c), each with equal positive marginal mass on its two sides. Normalize each block. Both have strict essential Hall: in the first block a zero rectangle P x Q extends to a zero rectangle P x (Q union B_0^c) in the original problem; in the second block it extends to (P union A_0) x Q. The original Hall inequality gives the block inequality, and equality with positive masses on both sides would be a distinct nontrivial original tight cut. The strict lemma therefore gives absolutely continuous couplings in both blocks. Scaling back, summing and adding M gives an absolutely continuous permuton of density at least c on T and zero off T. Since T is the closure of its relative interior (move a point at distance delta a little toward its S-witness), every neighborhood in T has positive area. The support is exactly T.

In this tight-cut case bounded attainment is equivalent to the two blocks having row and column section lengths essentially bounded below by a positive constant. Sufficiency follows from the bounded conclusion of the lemma and the positive lower and finite upper bounds on the marginal densities. Necessity follows because an endpoint-attaining bounded density has a bounded nonnegative residual density and the residual marginal densities are at least 1-c>0. This proves the claimed classification.

## 4. A sharp L^p obstruction and attaining construction

For each delta in (0,1/2), choose the feasible compact set
S_*={(x,y) in [0,1]^2 : y<=max(1/2,x)}.
It contains the diagonal. Its closed thickening is
T_*={(x,y) : y<=max(b,x+s)}.
For y<=b the horizontal bottom strip supplies a witness. For y>b any witness (x_0,y_0) must satisfy y_0>1/2, y_0<=x_0, and hence y<=x+s. Conversely for b<y<=x+s choose y_0=y-delta, x_0=min(1,x+delta). Thus the formula holds.

The cut A=[0,a], B=[0,b] is saturated: T_* fills [0,1] x B, has no edges from A to B^c except possibly null boundaries, and c b^2=s. Write d=1-cb=a/b>0 and e=1-c=(a/b)^2>0; on the first residual block, row density d and column density e have matching masses da=eb and are coupled by a bounded product density. On the other block write u=x-a in [0,b], v=y-b in [0,a]. Allowed points have v<=u. The residual row and column densities are
r(u)=d-c min(u,a), k(v)=d+cv.
They are strictly positive, bounded and have equal totals. For every 0<=t<=a, all rows u<=t must send their mass to columns v<=t; hence any supported residual coupling H satisfies
H{v<=t<u}=integral_0^t(k-r)=c t^2.

For sufficiently small t, the mass in t<=u<=2t is at least dt/2. On this strip the integral of u-v is at most
integral_0^(2t) H{v<=z<u} dz=(8c/3)t^3,
by Tonelli and the crossing identity (take 2t<=a). Set L=32c/(3d). Markov's inequality gives mass at least dt/4 in t<=u<=2t and 0<=u-v<=L t^2. The area of this set is at most L t^3. If H has density h, Holder's inequality implies for p>1
integral_(that set) h^p >= (dt/4)^p / (L t^3)^(p-1)
= C_p t^(3-2p)
with positive C_p independent of t. Summing over disjoint dyadic u-strips tending to zero proves divergence for every p>=3/2. In particular no endpoint-attaining density f can be in L^(3/2), since h=f-c1_T on the residual block.

We now construct a single endpoint density in every L^p, 1<=p<3/2, for this same example. Write R(u)=integral_0^u r and K(v)=integral_0^v k. They are continuous strictly increasing and have equal totals. The quantile correspondence q(u)=K^(-1)(R(u)) satisfies q(u)<u for u>0: for 0<u<=a, K(u)-R(u)=c u^2, and for u>a use q(u)<=a.

Choose eta=c/(2d), a sufficiently large C>=eta with 1/C<a, and put u_n=1/(C+n eta), n>=0. For the interval I_n=[u_(n+1),u_n],
R(u_n)-R(u_(n+1)) <= d eta u_n u_(n+1) <= c u_(n+1)^2,
because u_n/u_(n+1)<=2. Thus R(u_n)<=K(u_(n+1)), so the corresponding quantile interval J_n=[q(u_(n+1)),q(u_n)] lies entirely at or below u_(n+1), and the rectangle I_n x J_n is allowed. Assign there the product density r(u)k(v)/m_n, with m_n=R(u_n)-R(u_(n+1))>0, assigning zero off the rectangles. The row and column marginals on those intervals are exact. As r,k are uniformly bounded above and below, the side lengths are each comparable to m_n, and m_n is comparable to (n+1)^(-2). The L^p contribution of this rectangle is O(m_n^(2-p)); the sum converges for p<3/2. On [u_0,b], use finitely many intervals of mesh less than min_(u in [u_0,b])(u-q(u))>0 and the same product-quantile rectangle construction. Together the rectangles cover the full marginal intervals up to endpoints and yield the required residual marginals. Adding the first block and M proves the exact integrability threshold for S_*.

## 5. Scope and outstanding questions

The earlier sharpness example and scalar floor are credited to the preceding A108 result; the new ingredient is the essential Hall equality classification and the measurable capacitated-flow construction, followed by the sharp L^p example. Classical max-flow/min-cut, weak-* compactness and density/transport results are used or proved as indicated. Sudakov's 1976 monograph, Geometric Problems in the Theory of Infinite-Dimensional Probability Distributions (Section 11, Theorem 10), supplies related absolute-continuity criteria; see https://cs.uwaterloo.ca/~y328yu/classics/Sudakov76.pdf . No claim of novelty is made for general measurable transport existence criteria. The stated endpoint and L^p results are new within this dossier and author-level, with external novelty unassessed. The continuum argument above is analytic, not fully Lean-formalized. In particular, universal endpoint L^p attainability below 3/2 remains a separate question, not implied by the construction for S_*.
