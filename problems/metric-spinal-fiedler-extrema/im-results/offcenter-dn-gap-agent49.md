# Off-center Dirichlet-gap obstruction and unbounded rooted amplification

Agent 49, 2026-12-04. New analytic companion to the metric spinal Question 9.2; independent review and external priority pending. The original is affirmative under the spinal hypothesis, not contradicted by the trees below. The Critic's exact midpoint criterion is correct. The result here shows a sharp qualitative limitation on using Dirichlet eigenvalue alone away from the midpoint.

## Theorem

Fix arbitrary a>b>0 and any target H>0 and epsilon>0. There is a finite endpoint-rooted metric tree C with height less than min(b,epsilon) and first root-Dirichlet eigenvalue mu_D(C)>max(H,pi²/(4b²)). Attach C at the join of two intervals of lengths a,b. The resulting tree has a unique diameter pair, the two interval tips, at distance a+b. Nevertheless its first positive standard Kirchhoff eigenvalue is simple, and **every** maximum-minimum pair of every corresponding nonzero real eigenfunction has distance strictly less than a+b.

More strongly, given any 0<k0<=k1 and H>k1², there are arbitrarily short-height finite rooted trees with mu_D>H for which the positive solution of -u''=k²u with root value p>0, Kirchhoff elsewhere and Neumann at leaves has max u/p arbitrarily large, uniformly for k in [k0,k1]. Thus even an arbitrarily high Dirichlet bottom does not uniformly control the boundary-to-maximum amplification. No numerical or asymptotic graph-limit premise is needed.

## 1. Rooted inverse and a finite geometric comb

For an endpoint-rooted finite tree C with length measure, define T on L²(C) by

    (Tf)(x) = integral_[r,x] f,

where edges are oriented away from the root r. A direct adjoint calculation yields (T*g)(y)=integral_downstream(y) g. Consequently K=TT* has kernel

    K(x,y)=length([r,x] intersect [r,y]).

It is the inverse of the positive root-Dirichlet Laplacian: differentiating Tg along an outward edge and integrating downstream gives -v''=g for v=Kg, v(r)=0, Neumann leaves and Kirchhoff off r. Equivalently test against root-zero H¹ functions and integrate by parts. For general L² inputs the assertion follows in the weak sense by the same integral calculation. Thus ||K||=1/mu_D; K is nonnegative as an integral kernel.

For h>0 and a positive integer n take a main rooted interval of length h. At the distinct depths

    s_j = h / 4^(j-1),  j=1,...,n,

attach N_j=4^(j-1) pendant intervals, each of length h. The group total length is m_j=N_j h=h²/s_j. The first group at the main tip s_1=h contains one interval (that vertex has degree two), so all objects are ordinary finite metric trees, and the root has degree one. Height is at most 2h, despite large total length.

Decompose the domain of T orthogonally into the main interval and all pendant edges, T=[T_0,T_1], so K=T_0 T_0*+T_1 T_1*. The main-interval integration to its own points is the Volterra operator A on [0,h], and its continuation to the pendant groups is the map B which repeats the linear functional f->integral_0^{s_j} f as a constant on every pendant in group j. Hence ||T_0||²<=||A||²+||B||². The squared Hilbert-Schmidt norm of A is h²/2. Under the isometry of the group-constant functions with R^n, BB* has matrix

    G_ij = sqrt(m_i m_j) min(s_i,s_j)
         = h² (1/2)^|i-j|.

Its nonnegative symmetric row sums are at most 3h², hence ||B||²<=3h² (e.g. bound the quadratic form using 2|x_i x_j|<=x_i²+x_j²). The pendant-edge part T_1 is an orthogonal direct sum of length-h Volterra operators, zero on the main path, so ||T_1||²<=h²/2. Therefore

    ||K|| <= 4h²,       mu_D(C) >= 1/(4h²).                 (1)

These estimates are independent of n; no infinite tree or mass approximation has been used.

At the point x at depth h on the main interval, the row integral is exactly

    (K 1)(x) = h²/2 + sum_j s_j m_j = (n+1/2)h².           (2)

The common-path kernel has value t along the main interval at depth t, and constant s_j on the entirety of each group j, including its endpoint at s_1=h.

## 2. Arbitrarily large amplification at any fixed subcritical frequency

Choose h sufficiently small that 2h<epsilon and 1/(4h²)>H. For k²<=k1²<H<mu_D the root-value solution exists uniquely. Indeed solve

    u = p 1 + k² K u

using the norm-convergent Neumann series (I-k²K)^(-1). It gives the weak solution with the stated root value and conditions; regularity on each finite edge gives the usual ODE. Every term is nonnegative when p>0. In particular u>=p and the first two terms give the *pointwise* bound

    max_C u / p >= u(x)/p >= 1+k² (n+1/2)h².              (3)

The identities hold everywhere, not just a.e., since u and K applied to L² functions have continuous representatives. For k>=k0 the last expression diverges with n. This proves the claimed amplification statement. It also shows that no scalar function of a positive subcritical frequency and a lower bound for mu_D alone can bound max u/p over all finite rooted trees, even with arbitrarily small height.

## 3. Transfer to actual first positive eigenfunctions

Take h small enough that 2h<min(b,epsilon) and 1/(4h²)>max(H,pi²/(4b²)). Join C to two spine intervals A,B of lengths a,b at root r. A+B is the unique diameter: any point of C is at depth <b, its distance to A's tip is <a+b, to B's tip <2b<a+b, and two C points have distance <2b. On the spine only the two tips are a+b apart.

For the first positive eigenfrequency k the centered cosine trial on the spine, constant on C, gives k<=pi/(a+b)<pi/(2b). On the other hand k>pi/(2a). For k<pi/(2a) all three root-cut components are below their Dirichlet bottoms; the equal-root solutions all have the root sign or are zero, contradicting mean zero. At k=pi/(2a), A's tip Neumann condition forces root p=0; C and B vanish by their higher Dirichlet bottoms; the single sine on A cannot have zero derivative at the common root unless zero, violating Kirchhoff. This proves the strict lower bound. If p=0 at the actual k, C and B vanish; A's zero-root sine would require cos(ka)=0, impossible since pi/2<ka<=pi a/(a+b)<pi. Thus p is nonzero and can be taken positive. 

For these k, both interval profiles are uniquely determined by p:

    u_A(s)=p cos(k(a-s))/cos(ka),
    u_B(s)=p cos(k(b-s))/cos(kb).

Here s starts at the join. The first is strictly decreasing to its negative tip (since cos(ka)<0 and sin(k(a-s))>0 in the interior), the second is strictly increasing to p/cos(kb). The C solution is strictly positive and uniquely determined by p. This also proves simplicity. The unique minimum is A's tip. The maximum over B is <=p sec(pi b/(a+b)); the maximum over A is at r and equals p. By (3), choose the finite integer n such that

    1 + (pi/(2a))² (n+1/2)h² > sec(pi b/(a+b)).

Now a value in C is strictly above every spine value. All maxima are in C and all maximum-minimum distances are <a+b. This is the actual first eigenfunction on a finite tree, not an arbitrary prescribed-frequency solution, and no numerical secular root computation is required.

## 4. An explicit small-depth two-level example

A more economical rational example uses a=6,b=1,h=ell=1/6 and a main rooted interval of length h. At depth s_1=1/6 attach 10 pendant intervals of length ell; at s_2=1/96 attach 160 intervals of length ell. All heights <=1/3. Both products m_j s_j=5/18. The two-group normalized mass Gram matrix has diagonal 5/18 and off-diagonal (5/18)/4, since s_2/s_1=1/16. Its norm is 25/72. The two Volterra terms contribute at most h²/2+ell²/2=1/36, so ||K||<=3/8 and mu_D>=8/3>pi²/4, using pi²<10. At the end x of the main path, (K1)(x)=h²/2+2(5/18)=41/72. For the actual first k<=pi/7, use cos k>=1-k²/2 to obtain

    (sec k-1)/k² <= 1/(2-k²) < 49/88 < 41/72.

The last comparison follows from k²<10/49, and 49*72=3528<3608=41*88. Consequently u(x)>p sec k. The preceding argument applies with these exact rational lengths and 170 off-path pendants. The unique min is the length-6 arm tip, all max points in C, and extremal distances <=6+1/3<7. This concrete counterexample is independent of the arbitrarily many geometric scales needed for the unboundedness statement.

## 5. Relation to the original and other companions

The [Agent26 theorem](metric-spinal-extrema-agent26.md) uses total length L<=min(t,D-t) and indeed controls both DN coercivity and amplification. The [Agent40 path-mass sine budget](weighted-branch-budget-agent40.md) gives another sufficient condition controlling both. The [Critic exact midpoint result](midpoint-sharp-budget-critic.md) shows that in the midpoint-only strict-height case, the Dirichlet threshold alone is necessary and sufficient: both equal spine arms resonate and root values vanish. Here a>b, so the first mode lies above the long-arm DN pole and below the shorter arm pole; a nonzero root value exposes the uncontrolled amplification. This demonstrates that merely replacing the geometric branch budget by mu_D>pi²/(4 min(t,D-t)²) is false away from the midpoint, even strengthening the latter arbitrarily. The general existence of non-diametral metric-tree hot spots is prior (Kennedy–Rohleder, arXiv:2003.14335, Proposition 4.11); the present claim is the specified unbounded amplification/high-DN-gap separation, not priority for general counterexamples. This proof is analytic; independent review and detailed companion novelty remain pending, and no new original count is asserted.
