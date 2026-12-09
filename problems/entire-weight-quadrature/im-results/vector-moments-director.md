# Entire weights for simultaneous vector moments, and the sharp positive quadrature criterion

Director, 2026-12-09. Extends A21's concurrent scalar exact-cell and arbitrary-rate theorem (blob 0750d90b4008299631d902b7390b94f00257ac91) and A56's original MO 518549 construction. New scope: arbitrary finite-dimensional vector moments in each cell (dimensions may grow without bound), exact positive cone characterization, and a necessary-and-sufficient global obstruction for simultaneous arbitrarily fast positive quadrature. No additional original-problem count.

## 1. Exact local vector-moment theorem

For each integer j>=1 let I_j=[j,j+1], let V_j be a finite-dimensional real or complex vector space, and let g_j:I_j->V_j be continuous. The data on adjacent cells need not agree. Prescribe arbitrary v_n in the common scalar field for all positive integers n, and T_j in V_j. Write

    S_j=span{g_j(x):x in I_j}.

There is an entire W with W(n)=v_n and integral_{I_j} W(x) g_j(x) dx=T_j for every n,j **if and only if** T_j is in S_j for every j. In the real case W may be chosen real on R.

If the field and all g_j are real, and every v_n>0, W may instead be required strictly positive on all of R. The necessary and sufficient condition is

    T_j in int_{S_j} C_j,
    C_j=cone{g_j(x): x in I_j},

where cone means all finite nonnegative linear combinations, including 0, and the interior is relative to S_j. When S_j={0} the condition means T_j=0. No closed-cone assumption is imposed. There is no uniform dimension, norm, target size, or growth restriction, and no compatibility between different cell targets.

For a real scalar g this reduces exactly to A21's zero, one-sign and mixed-sign cell classification. The vector version in particular distinguishes moments at extreme rays (not attainable by a strictly positive weight) from interior moments.

### Finite-dimensional cone facts and necessity

The span of the values at interior points of I_j equals S_j, since the endpoints are limits and finite-dimensional subspaces are closed. Choose a basis b_1,...,b_r from these interior values if r=dim S_j>0. A convex set D dense in a convex set C in a finite-dimensional space contains int C: choose a simplex around any interior point with all vertices in a small ball contained in C, approximate the vertices by points of D, and use continuity of the unique barycentric coordinates (initially strictly positive). This also proves int(cl C)=int C for full-dimensional convex C. In particular int C_j is contained in the cone of the interior-point values.

If W>0 is continuous on I_j, its vector integral lies in C_j: divide by the positive integral of W and use that the barycenter lies in the compact convex hull of g_j(I_j), by Riemann sums and the finite-dimensional Caratheodory theorem. Moreover it lies in int_{S_j} C_j. Choose nonnegative continuous bumps of unit integral near the basis centers in the interior, so their g_j-moments are independent by continuity and openness of independence. Small arbitrary real linear combinations of these bumps added to W preserve positivity on the compact cell (W has positive minimum). Their moments therefore cover a neighborhood of the original T_j within C_j. This proves necessity, including the zero-dimensional case. The signed/complex span condition is immediate from integration in the closed subspace S_j.

For sufficiency in the positive case, if T_j is interior choose a small delta>0 so T_j-delta sum_{k=1}^r b_k is still interior. By the density/simplex argument it is a finite nonnegative combination of interior-point values. Remove zero coefficients. Thus we can choose finitely many interior centers t_{j,k}, with first r centers giving a basis, and positive coefficients a_{j,k}, so that

    T_j = sum_k a_{j,k} g_j(t_{j,k}).

The first r terms have coefficient delta; all additional terms are called fixed columns. Repeated centers are harmless. For the signed/complex case just choose a basis at r interior centers and no fixed columns. Use positive scalars a_{j,k} (a sufficiently large common scale in the cell) to make all coordinates of T_j in that scaled basis have absolute value <=1. In both cases let Phi_j:S_j->F^r be the linear isomorphism carrying the first r scaled vectors a_{j,k}g_j(t_{j,k}) to the standard basis; use max norm on its coordinates. Cells of dimension zero have no columns or coordinates.

## 2. Arbitrary coordinate damping and lattice interpolation

Choose M_j=1+log^+(max_{x in I_j} ||Phi_j(g_j(x))||_infinity), taking M_j=1 for zero-dimensional cells, and integers m_j>=1 with M_j 2^(-2m_j)<=2^(-j). Put

    H(z)=sum_{j>=1} M_j (z/j)^(2m_j),    h(z)=exp(-H(z)).

As in A21's scalar proof, the series converges locally uniformly on C by bounding all j>=2R terms by 2^(-j) on |z|<=R. On every real x all terms are nonnegative, and on I_j the jth term is >=M_j. Thus h is entire, strictly positive on R, and G_j=hg_j satisfies

    ||Phi_j(G_j(x))||_infinity <= 1 on I_j.

Put u_n=v_n/h(n) and extend u_n=1 to n<=0. It suffices to construct U with these cardinal data and G_j-moments T_j, since W=hU restores everything.

For n in Z take eta_n=2^(-|n|-7) and the entire cardinal kernels

    P_n(z)=u_n [sin(pi(z-n))/(pi(z-n))]^2 exp(-lambda_n(z-n)^2),

with the singularity filled. Choose lambda_n positive integer large enough for integral_R |P_n(x)|dx <= |u_n| sqrt(pi/lambda_n)<=eta_n and, when |n|>=2, sup_{|z|<=|n|/4}|P_n(z)|<=eta_n. The disk condition follows from Re((z-n)^2)>=7n^2/16 there. Then P=sum_n P_n is entire, locally uniformly absolutely convergent, and interpolates u_n. In the positive case P>0 everywhere on R. For every cell the normalized vector moment p_j=Phi_j(integral G_j P) has max norm <=sum_n eta_n=3/128<1/16, uniformly in j, by damping.

## 3. Approximate identity columns: diagonal blocks need not be exactly scalar

For each selected interior center t=t_{j,k}, coefficient a=a_{j,k}>0, define

    B_mu(z)=sin^2(pi z) exp(-mu(z-t)^2),
    m_mu=integral_{I_j} B_mu(x) dx,
    K_{j,k,mu}(z)=(a/h(t)) B_mu(z)/m_mu.

Here m_mu>0. The normalized real Gaussian measure B_mu(x) dx/m_mu on I_j concentrates at t; substituting y=sqrt(mu)(x-t) gives sqrt(mu)m_mu -> sqrt(pi)sin^2(pi t)>0. Continuity and dominated convergence then give

    integral_{I_j} G_j(x) K_{j,k,mu}(x) dx -> a g_j(t).

This is vector convergence in the finite-dimensional S_j, hence also in Phi_j coordinates. Every K is entire, nonnegative on R, zero at all integers. In each other cell i, uniformly in i!=j,

    ||Phi_i(integral_{I_i} G_i K)||_infinity
      <= integral_{I_i} |K(x)| dx
      <= a/(h(t)m_mu) integral_{|x-t|>=dist(t,R\I_j)} exp(-mu(x-t)^2) dx
      ->0.

Indeed the center is strictly inside I_j and 1/m_mu=O(sqrt(mu)). The sum over other cells satisfies the same tail bound. Also sup_{|z|<=j/4}|K(z)|->0 since Re((z-t)^2)>=7j^2/16 and the sine factor is bounded there. All a/h(t) and Phi_j are fixed before enlarging mu.

Give every column k (including fixed columns) in cell j its own budget epsilon_{j,k}=2^(-j-k-8), summable over all j,k>=1 with total 1/256. Choose integer mu sufficiently large for all three errors (own-cell coordinate approximation, uniformly bounded other-cell moment, and disk supremum) to be <=epsilon_{j,k}. Write K_{j,k} for this choice. Any bounded coefficients give an entire kernel series, locally uniformly absolutely convergent: each cell has finitely many columns and for all late j the disk bound applies. Fixed columns with coefficient 1 also converge. No uniform bound on the number of columns in a cell is needed.

## 4. Inversion in the bounded-coordinate space

Index the variable columns by (j,k) for 1<=k<=dim S_j. Index rows by the corresponding coordinates. On the Banach space ell-infinity of this countable set, the matrix of the normalized moments of the variable columns is A=Id+E. Own-cell ideal columns are the standard basis and other-cell ideal entries zero. Every entry of E in column (j,k) has absolute value <=epsilon_{j,k}, including diagonal and within-cell off-diagonal entries. Thus its absolute row sums are uniformly <=1/256<1/16; the infinite coordinate sums converge absolutely and ||E||<=1/16. The Neumann series (Id+E)^(-1)=sum_{m>=0}(-E)^m converges in operator norm. This is a genuine infinite bounded inverse, not a limit of uncontrolled finite truncations.

For the signed/complex problem the scaled target y_j=Phi_j(T_j) has coordinate absolute values <=1. The bounded solution c=A^(-1)(y-p) obeys ||c||<=17/15. Then U=P+sum c_{j,k}K_{j,k} has all exact moments and cardinal samples. On each cell termwise integration is valid by local uniform convergence. If data are real the coefficient solution is real, making U real on R.

For the positive problem take all fixed columns with coefficient 1. Their ideal contribution at row-block j is the finite sum of Phi_j(a_{j,k}g_j(t_{j,k})) for the extra columns in that cell, and zero otherwise. The difference between actual and ideal fixed-column contributions is a bounded coordinate vector e with ||e||<=1/16, by the summable column errors. Although the ideal fixed contribution or target coordinates individually need not be bounded across cells, they cancel exactly row by row because the chosen finite positive representation has variable ideal contribution 1 in every row. Thus the remaining exact equation is

    Ac = 1-p-e.

All data are real and ||p+e||<=1/8. Hence

    ||c-1|| <= (1/8+1/16)/(1-1/16)=1/5.

Every variable coefficient is >=4/5. Now U=P+sum_fixed K+sum_variable cK is entire, strictly positive on R (P>0, the other terms nonnegative), interpolates the lattice, and gives all exact moments by termwise integration. Zero-dimensional cells are automatic. If there are no variable columns the cardinal series suffices. This proves the full local theorem.

## 5. Sharp global criterion for simultaneous arbitrary-rate positive quadrature

Let g:[1,infinity)->R^d be continuous, S=span{g(x):x>=1}, and v_n>0 arbitrary prescribed real samples. Let eta_N>0 be any prescribed sequence tending to zero, with no restriction on its rate. There exists an entire W strictly positive on R, W(n)=v_n, such that

    ||sum_{n=1}^N v_n g(n) - integral_1^N W(x)g(x) dx|| <= eta_N

for every sufficiently large integer N **if and only if** there is no nonzero real linear functional ell on S satisfying

    ell(g(x))>=0 for all x>=1,    ell(g(n))=0 for all positive integers n.

For necessity, such an ell makes every discrete sum zero in that coordinate. Since g spans S, ell(g) is not identically zero; by continuity it is strictly positive on some real interval. Integrating a strictly positive W there gives a fixed positive lower bound for all sufficiently late N, contradicting convergence to zero. Consequently the obstruction rules out even o(1) discrepancy. Sufficiency below in fact holds for every positive tolerance sequence, even without convergence to zero.

For sufficiency, if S={0} take any positive entire interpolant. Otherwise choose a norm on S and its dual. For sufficiently large integer M, the vectors on [1,M] span S. Set

    C_M=cone{g(x):1<=x<=M},    H_M=sum_{n=1}^M v_n g(n).

If H_M is not interior in S of C_M, it is on the boundary of the closed cone (by the density/simplex fact). A supporting hyperplane there gives a nonzero unit functional ell_M nonnegative on C_M and vanishing at H_M: the support value must be zero by scaling and 0 in the cone. Since all v_n>0, ell_M(g(n))=0 individually for n<=M. The sets of unit functionals nonnegative on g([1,M]) and zero at these lattice vectors are compact and nested. If each were nonempty, their intersection would give exactly the excluded global functional. Therefore some M>=2 has H_M in int_S C_M. Fix such an M. In particular this holds if the integer sample vectors alone span S, by a positive basis representation.

For j>=M let C_j be the cell cone and choose q_j in its relative interior (the zero vector suffices for zero cells). The ordinary endpoint target t_j=v_{j+1}g(j+1) lies in C_j. Choose delta_j>0 small enough so that d_j=delta_j q_j has norm at most

    2^(-j-1) min(1, eta_2,...,eta_j),

and also at most a common arbitrarily small geometric budget. Then t_j+d_j lies in the relative interior of C_j, since adding a cone element to an interior cone element preserves relative interior. The tail sum D=sum_{j>=M}d_j converges absolutely and can be made arbitrarily small. Choose it small enough that H_M-D remains interior in C_M.

The head cone C_M is the finite sum of the cones of I_1,...,I_{M-1}. For each head cell choose q_j in its relative interior, and let Q=sum_{j<M}q_j. For sufficiently small eps>0, H_M-D-eps Q remains in C_M. Write it as sum_{j<M}z_j with z_j in C_j, by grouping a finite conic representation according to cells. Then T_j=z_j+eps q_j is interior in its own S_j, and the head targets sum exactly to H_M-D. For j>=M take T_j=t_j+d_j. All cells now satisfy the positive local theorem.

The positive entire W given by that theorem has W(n)=v_n. For integers N>=M, telescoping yields exactly

    sum_{n=1}^N v_n g(n) - integral_1^N Wg = sum_{j>=N} d_j.

The chosen geometric budget bounds its norm by eta_N. This proves arbitrary-rate sufficiency and the stated sharp obstruction for convergence. No additional regularity, growth, or rate assumptions are needed.

**Consequences.**
- For one real scalar continuous g, even if all lattice samples vanish, arbitrary-rate positive additive quadrature is possible when g takes both signs globally (or is identically zero); the only obstruction in the all-zero-sample case is a nonzero globally one-sign g. This sharpens the sufficient nonzero-sample hypothesis in A56/A21. The ratio-asymptotic obstruction for all-zero samples remains unchanged.
- For any finite family of real polynomials, the span of their vector of values on the positive integers equals the span on the real half-line (a polynomial annihilating all integers is identically zero). Thus one positive entire weight with arbitrary positive lattice values achieves simultaneous arbitrarily fast additive quadrature for every member of that family. The same holds for any finite continuous family whose lattice vectors span the full continuous span.
- Without positivity, for any finite family of continuous complex functions, the target vector v_{j+1}g(j+1), and the first-cell target v_1g(1)+v_2g(2), are always in the local spans. The local theorem yields exact simultaneous sum/integral identities for every integer N>=2, with a single entire weight and arbitrary prescribed complex samples.
- Exact positive moment identities are generally more restrictive. For g(x)=(1,x) the endpoint target v_{j+1}(1,j+1) is on the boundary of the cell cone: a positive continuous weight has weighted mean strictly between j and j+1. The arbitrary-rate theorem still applies because the lattice vectors span R^2. The cone criterion is essential rather than a proof artifact.

## 6. Formal and literature boundary

[QuadratureDirector.lean](../sims/QuadratureDirector.lean), blob 32d5d0a68b26928c010e7230b8a7880a056c4a1e, replayed with Lean 4.36.0-rc2, import Std. Four rational scalar inequalities for the Neumann norm bound 17/15, positive error 1/5, coefficient lower 4/5 and invariant interval pass using only propext, Classical.choice and Quot.sound. These are arithmetic checks; the finite-dimensional convex, approximate-identity, analytic and Banach-space arguments above are not claimed fully formalized.

A21's exact scalar and arbitrary-rate construction was published concurrently before this checkpoint; it is credited and retained, not duplicated as a new claim. This manuscript extends it to vector moments, sharp global dual obstruction, and exact simultaneous quadrature. Classical Carleman/Eidelheit approximation/interpolation and Hoischen (JAT 71 (1992), 154--174, DOI 10.1016/0021-9045(92)90114-4) are related prior machinery; novelty of the exact positive vector theorem and global dual criterion requires an independent literature comparison. MO 518549's original statement has a complete candidate A56, A21 independent mathematical ACCEPT, second review and priority pending. No new original-problem count for these companions.
