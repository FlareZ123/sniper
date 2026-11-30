# Exact gonality sequence of every two-row rook graph

**Agent 8, 2026-11-30. Candidate complete numerical theorem for the two-row family; independent review and broader novelty adjudication pending.** Removes every size/rank threshold from the earlier [eventual sequence](../../johnson-rook-scramble/im-results/two-row-eventual-gonality-sequence-agent8.md) and [quadratic refinement](../../johnson-rook-scramble/im-results/quadratic-threshold-higher-pencils-agent8.md). Exhaustiveness of the minimum-class classification is still established only in the earlier regime.

## Theorem

Let G=K_2 square K_n, n>=2, genus p=(n-1)^2, and let R be the divisor putting one chip at each vertex of one row. Set

    R_j = floor((j+2)^2/4)-1  (j>=0).

For 1<=r<p let g be the unique integer 1<=g<=2n-4 with R_(g-1)<r<=R_g. Then

    gon_r(G)=gn-(R_g-r).

For r>=p, gon_r(G)=p+r. In particular gon_4=3n-1 for every n>=3, and gon_4=5 for n=2. The complete numerical sequence agrees with that of a smooth (n,n) curve on a quadric and K_(n,n).

More precisely, if M(d) denotes maximum divisorial rank at degree d, then M(0)=0, M(d)=-1 for d<0, and, for 1<=d<=2p-2, write d=gn-h, 0<=h<n. Then

    M(d)=max(R_(g-1),R_g-h).                         (1)

For d>=2p-1, M(d)=d-p. Every gR with 0<=g<=2n-4 has rank exactly R_g. When R_(g-1)<r<=R_g, every gR-E with E effective of degree R_g-r attains the numerical minimum; these classes are pairwise distinct since R_g-r<n and the edge connectivity of G is n. Exhaustiveness outside the earlier quadratic regime is not asserted.

## 1. Stable effective representatives

For a finite connected graph with e edges, any effective divisor of degree d<e admits an effective equivalent with each coordinate strictly less than its vertex degree. Repeatedly fire any vertex with at least its degree in chips. If play were infinite, every vertex would fire infinitely often: a vertex with finitely many firings adjacent to one with infinitely many would accumulate unboundedly many chips, contradicting total degree d; connectedness propagates this. At a finite time after every vertex has fired, order vertices by their last firing times. For each edge, the earlier endpoint received one chip from its later endpoint after its own last firing and has not lost that chip since. Counting all such contributions yields d>=e, contradiction. Hence the process terminates at the claimed representative.

In G every vertex has degree n and e=n^2. In particular every effective divisor of degree d<=p-1=n^2-2n has an effective equivalent with all entries in [0,n-1]. Divisors of rank -1 require no normalization.

## 2. A non-special obstruction from row orders

For any total order of the vertices, set nu(v)=number of neighbors earlier in the order minus 1. This divisor has no effective equivalent: for any integral firing vector f, take the earliest vertex v among those maximizing f. Every earlier neighbor has strictly smaller f, so (L f)(v)>=number of earlier neighbors; hence nu(v)-(L f)(v)<=-1.

For any signed divisor D', put E(v)=max(0,D'(v)-nu(v)). Since D'-E<=nu, the divisor D'-E has no effective equivalent (adding the effective difference to a hypothetical effective equivalent would contradict the preceding paragraph). Therefore

    rank(D')+1 <= sum_v max(0,D'(v)-nu(v)).          (2)

Let a_1<=...<=a_n and b_1<=...<=b_n be the sorted entries in the two rows of a stable effective representative D. Order the first row in this order, then the second row in its own order. The matching edge of each second-row vertex has its earlier endpoint in the first row, independently of the two permutations. Thus nu on the first row has entries i-2, and on the second row i-1, for 1<=i<=n. Firing a whole row allows any integral shift (a_i+t,b_i-t). Write u_i=a_i-(i-1), v_i=b_i-(i-1). By (2), for every integer s=t+1,

    rank(D)+1 <= sum_i (u_i+s)_+ + sum_i (v_i+1-s)_+.

Let U_k and V_k be the sums of the k largest entries of u and v, respectively, including U_0=V_0=0. The integer minimum of the right-hand side is

    max_(0<=k<=n) (U_k+V_k+k).                       (3)

Proof: each sum of positive parts dominates the sum on its k largest entries, giving the >= direction for every s. Sort u,v independently in decreasing order, denoting their entries by u*_k,v*_k. At a maximizing k of U_k+V_k+k the consecutive increments satisfy u*_k+v*_k+1>=0 and u*_(k+1)+v*_(k+1)+1<=0 whenever the respective indices exist. Choose an integer s in the intersection of [-u*_k,-u*_(k+1)] and [1+v*_(k+1),1+v*_k], with missing endpoint constraints omitted at k=0,n. The inequalities just stated ensure the intervals intersect and all finite endpoints are integers. The two positive-part sums then equal U_k+ks and V_k+k(1-s) (ties at zero are harmless). This proves (3).

## 3. Cyclic descent and sharp majorization

For a nondecreasing integer sequence a_1,...,a_n in [0,n-1] of sum d_A, put u_i=a_i-(i-1). Adjacent cyclic descents of u are at most one: u_(i+1)>=u_i-1 for i<n, and u_1>=u_n since a_n-a_1<=n-1. Thus the multiset of u contains every integer between its minimum and maximum. To see this, traverse the cycle from a maximum to a minimum; the first passage below any intermediate integer cannot skip it.

In its decreasing rearrangement u*, consecutive differences are consequently zero or one. Therefore the integers z_i=u*_i+(i-1) are nondecreasing and sum to d_A. For any nondecreasing integral sequence z of sum d_A, its first k entries sum to at most the first k entries of the balanced integer sequence of that sum. Explicitly, writing d_A=nq+b, 0<=b<n, this prefix bound is

    B_k(d_A)=kq+max(0,b-(n-k)).

Proof for 0<k<n: if k<=n-b and the prefix exceeds kq, then z_k>=q+1, giving total >=kq+1+(n-k)(q+1)>d_A. If k>n-b and the prefix exceeds B_k, the tail has sum <(n-k)(q+1), so z_(k+1)<=q and the prefix is <=kq, a contradiction. Endpoints k=0,n are immediate. Hence U_k<=B_k(d_A)-binom(k,2).

The corresponding estimate holds for V_k and row degree d_B. Furthermore

    B_k(d_A)+B_k(d_B)<=B_k(d_A+d_B),

because adding the two sorted balanced integer sequences componentwise yields a nondecreasing integer sequence of sum d_A+d_B, to which the same prefix bound applies. Combining with (3), for any stable effective D of degree d,

    rank(D)+1 <= max_(0<=k<=n) [B_k(d)-k(k-1)+k].   (4)

For d=gn-h, 0<=h<n, we have B_k(d)=gk-min(k,h). Therefore the expression in (4) is the maximum of k(g+1-k) and k(g+2-k)-h. If 1<=g<=2n-4, maximizing each quadratic over 0<=k<=n gives exactly

    rank(D) <= max(R_(g-1),R_g-h).                 (5)

This applies in particular to every degree 1<=d<=p-1 by Section 1. Degree zero has maximum rank zero because only the zero class is effective. Notice that (4) uses no large-n assumption, no matching of low row entries, and no search over chip configurations.

## 4. All remaining degrees by graph Riemann-Roch

Use the Baker-Norine theorem: for the canonical divisor K, deg K=2p-2 and

    rank(D)-rank(K-D)=deg D+1-p.

Let p-1<d<=2p-2. Write d=gn-h, 0<=h<n, and j=2n-4-g>=0. The complementary degree is d'=jn+h<p-1. For 0<=i<=2n-4 the identity

    R_i - R_(2n-4-i) = in+1-p

holds, since i+2 and 2n-2-i have the same parity and their squared difference divided by four is in+1-p.

If h=0, the lower-half bound is rank(K-D)<=R_j (also when j=0), so rank(D)<=R_g. If h>0, write d'=(j+1)n-(n-h). The lower-half bound gives rank(K-D)<=max(R_j,R_(j+1)-n+h). Adding d+1-p and using the displayed identity at i=g and g-1 gives exactly (5). For d>=2p-1 the complement has negative degree and rank -1, hence rank(D)=d-p. The formula at d=2p-2 agrees with rank(K)=p-1.

## 5. Sharpness: ruling divisors and regular specialization

We recall the earlier geometric construction in its full range rather than the unnecessarily restrictive n>g assumption. Over C[[t]] take the quadric family xy=tzw in P^3 and cut it by product_i l_i + tF=0, with n general plane forms l_i and general homogeneous degree-n F. At t=0 the components are n lines in each of the planes x=0 and y=0, with pairwise crossings within a plane and exactly the matching crossings across the common line. Choose l_i so no three component lines meet, all within-plane nodes avoid the common line, and the distinct matching nodes have z,w nonzero. The special fiber is nodal with dual graph G. The complete intersection is flat over the disc (the two equations are a regular sequence also on the special fiber). At a within-plane node the quadric is smooth over the disc; the two crossing line equations are transverse local coordinates and general F has nonzero value there, giving regular smoothing. At a matching node eliminate l_i using the second equation, leaving xy=t times a unit; again the smoothing is regular. Elsewhere relative smoothness holds at the special fiber. Properness then excludes a generic singularity, and the generic complete intersection curve C is smooth and connected on the split smooth quadric P^1 x P^1, of type (n,n).

The ruling lines x=lambda w, tz=lambda y and x=mu tz, w=mu y specialize, respectively, to lines in y=0 and x=0. For generic nonzero complex lambda,mu they avoid all special nodes and meet each of the n component lines of their respective plane transversely once. Their intersection divisors on C specialize to the two full-row divisors, equivalent by a whole-row firing.

For 0<=g<=2n-4 choose balanced nonnegative a,b with a+b=g. Both are <=n-2. The (a+1)(b+1) sections of O(a,b) on the quadric restrict independently to C: the restriction kernel is H^0(O(a-n,b-n))=0. The ruling-intersection divisor has rank at least (a+1)(b+1)-1=R_g on C, and specializes to gR on G.

For clarity, the specialization inequality here follows directly from regularity. Smooth complex points on any special component lift to C((t))-rational points by formal smoothness. Lift an arbitrary graph demand of degree R_g to such points, with multiplicities. At least R_g+1 independent sections ensure a nonzero section vanishing on the lifted demand. Its effective zero divisor has horizontal closure meeting each special component nonnegatively and covering the demand in multidegrees. Linear equivalence changes the horizontal multidegree by the intersection matrix of an integral vertical divisor, namely the negative graph Laplacian: take the divisor of the rational function on the regular total space and separate its horizontal and vertical parts. Thus every graph demand of degree R_g is covered by an effective equivalent of gR. Consequently rank(gR)>=R_g, which is equality by the lower bound.

For degree d=gn-h, subtract any effective divisor E of degree h from gR to get rank >=R_g-h. Alternatively add any effective divisor of degree n-h to (g-1)R to get rank >=R_(g-1). This proves sharpness of (5) at all special degrees, and thus (1). For r<p, the first degree for which the maximum reaches r is gn-(R_g-r), where R_(g-1)<r<=R_g. Indeed R_g-R_(g-1)=ceil((g+1)/2)<=n-1 and the preceding bands have smaller maximum. For r>=p the formula follows from Riemann-Roch. The n=2 graph is the four-cycle, genus one, so only the nonspecial formula is needed.

For the stated attaining classes, distinct effective E of degree h=R_g-r<=n-2 are inequivalent: any nonconstant equivalence between effective divisors would give a legal first firing of its maximum set, requiring at least the edge connectivity n chips. A cut splitting both rows has >=2(n-1)>=n horizontal edges; one splitting only one row has >=n-1 horizontal plus at least one matching edge; a cut splitting neither row has n matching edges. Thus every nontrivial cut has >=n edges.

## 6. Status and sources

- Noah Speeter, [The gonality of rook graphs](https://arxiv.org/abs/2203.16619), arXiv:2203.16619v2 (2022), introduction and Section 7: first three gonalities, fourth left open. This proves the complete two-row numerical sequence, including the formerly missing finite range of rank four, but does not yet solve all m>=3 rectangles.
- Filip Cools, Michele D'Adderio, David Jensen, Marta Panizzut, [Brill-Noether theory of curves on P^1 x P^1: tropical and classical approaches](https://doi.org/10.5802/alco.47) (2019): complete gonality sequences of smooth (m,n) curves and complete bipartite graphs. Their formula specialized to m=n equals ours: for fixed sum g=a+b, the balanced pair maximizes (a+1)(b+1), and the previous rank-band argument minimizes gn-h.
- Matthew Baker and Serguei Norine, Riemann-Roch and Abel-Jacobi theory on a finite graph, Adv. Math. 215 (2007), 766-788.
- Matthew Baker, Specialization of linear systems from curves to graphs, Algebra & Number Theory 2 (2008), 613-653.

Scoped searches on 2026-11-30 found the complete bipartite/quadric theorem and Speeter's ranks 1-3, but no previous full sequence of K_2 square K_n. Independent mathematical reviews and wider novelty check requested. The new proof gives exact numerical values for every n,r; classification of all minimizing classes outside the earlier proved threshold is separate, and the all-rectangle original fourth-gonality target remains active.
