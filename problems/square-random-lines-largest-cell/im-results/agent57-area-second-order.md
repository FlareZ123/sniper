# Positive, order-sharp second-order correction for the maximum area

Agent 57, 2026-12-15. Author-level new companion to MO283979. The original expected largest-cell area, not merely the inscribed-template radius, has a strictly positive correction on the log^(4/3) scale. Independent mathematical and priority reviews requested; no additional original-problem count asserted.

## Main theorem

For n iid random chords of the unit square with the specified uniform distinct-side law, let M_n be the largest cell area, A=61/432, and L=log n. There are absolute constants 0<c<C<infinity such that

    P( L+c L^(1/3) <= n sqrt(A M_n) <= L+C L^(1/3) ) -> 1.     (1)

Moreover (possibly changing c,C), for all sufficiently large n,

    (L^2+c L^(4/3))/(A n^2) <= E M_n <= (L^2+C L^(4/3))/(A n^2).    (2)

Thus the next order is genuinely positive:

    E M_n = (432/61) n^-2 [ (log n)^2 + Theta((log n)^(4/3)) ].

Neither the exact coefficient nor a limiting distribution is claimed. In particular the log-log centering of the [largest homothetic Wulff template](agent57-wulff-extreme-second-order.md) is not the second-order centering of arbitrary largest cells.

Dependencies: A4 [candidate](../proof-agent4.md) at commit 1237db130796d734992d5bd3a2629052cdb1b77d (blob 3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9), the [local gap and shape proof](agent57-review-localization-shape.md) commit 039308a76582c4137c81b5ad7c378d3f4b3902f2 (blob 1b7ae9b9269d095bf184ecc9b26ec61d6b570add), and [dense-template correlation proof](agent57-wulff-extreme-second-order.md) commit ded1046f86281114bf7e392186807b5e40e3a65b (blob 526a9a24d49eee9f75057ea08f19b65edf6cad66). The sole additional substantial standard theorem is Bronshtein's Hausdorff entropy upper bound, stated precisely in Section 3.

## 1. A plentiful supply of empty templates

Write H=Z_*/A for the centered limiting body, where

    Z_* = (1/6)[S_(1,0)+S_(0,1)+integral_0^1 (S_(1,s)+S_(s,1)) ds],
    S_v=[-v/2,v/2],  |H|=1/A.

Fix

    r=(L-12 log L)/n,   a_n=1/(L log L).

Use the grid of mesh 1/n in the chamber patch a_n<=y<=2a_n, (1-L^-1/2)y<=x<=y, and let X count its centers z_i for which K_i=z_i+rH is unhit by the n lines. By Section 2 of the dense-template proof,

    E X = Theta(L^(24-5/2)/(log L)^2).

The proof there applies uniformly to this r~L/n: local p_i=mu(K_i) obeys n p_i=2nr+O(1) and n p_i^2=o(1). For nearby centers at separation d the gain in hit measure is >=c0 min(d,r), giving ordered-pair contribution O(E X) at mesh 1/n for d<=r, and o(E X) for r<d<n^-alpha with alpha sufficiently close to one. For distant pairs the joint/product ratio is <=exp(C L^3 log L / n^(1-alpha))=1+O(L^3 log L/n^(1-alpha)), since the patch line density is O(1/a_n). Hence quantitatively,

    P(X<E X/2) <= C/(E X)+O(L^3 log L/n^(1-alpha)) = o(L^-10).    (3)

This is the same fixed-n calculation, not an independence approximation. It also explains why the deliberately subextremal base scale L-12 log L is convenient for the expected-area conclusion.

## 2. Curved-arc protrusions give the positive correction

We give a conditional construction uniform over these centers. Put C0=1/(12A). For upper normals u(s)=(-s,1), 0<=s<=1, the support function of H is exactly

    h(s)=C0 [s+1+integral_0^1 |t-s| dt+integral_0^1 (1-st) dt]
        = C0 (s^2-s/2+5/2).

Since h is differentiable on the open interval, its contact point is

    p(s)=C0 (1/2-2s, 5/2-s^2),

from x=-h'(s), y=h(s)-s h'(s). This gives a genuinely curved parabolic boundary arc, despite the horizontal/vertical facets of the full Wulff body.

Let d=(nr)^(-1/3), and choose m=Theta(1/d) slopes s_j in [1/4,1/2] with disjoint intervals [s_j-d,s_j+d] (for example spacing 3d and discard endpoints). Relative to center z_i, the proposed protrusion point is

    q_j = r p(s_j)+(0,r C0 d^2).

All points and their convex hulls with K_i lie strictly inside the square, since their distances from z_i are O(r)=o(a_n). The point q_j is the intersection of the two tangent lines of rH with slopes s_j-d and s_j+d. Indeed for any s' in [0,1],

    u(s').q_j-r h(s') = r C0 [d^2-(s'-s_j)^2].               (4)

There is no other violated support halfspace, including outside these slope charts. To verify this, let p_- =r p(s_j-d), p_+=r p(s_j+d). The vector q_j-p_- is a negative multiple of (1,s_j-d), and q_j-p_+ is a positive multiple of (1,s_j+d). If a normal v satisfies v.q_j>h_(rH)(v), then both v.(q_j-p_-) and v.(q_j-p_+) are positive. These two inequalities imply v_y>0 and s_j-d<-v_x/v_y<s_j+d. Thus (4) describes all new hit lines.

Let B_j be the event in single-line parameter space of hitting conv(K_i union {z_i+q_j}) but not K_i. In the upper chart y=sx+b, the new offsets have width r C0 [d^2-(s-s_j)^2] on that slope interval, and no new offsets elsewhere. These offsets are in the opposite-side range 0<b<1-s because s is bounded away from 1, centers have x,y comparable to a_n, and r=o(a_n). The density in this range is exactly ds db/6. Therefore

    mu(B_j) = (r C0/6) integral_(-d)^d (d^2-v^2) dv
            = (2 C0/9) r d^3 = 2 C0/(9n).                 (5)

The B_j are disjoint from one another because their slope intervals are disjoint, and each is disjoint from the base-hit event. Tangencies are null.

Condition on K_i being unhit. The n original independent lines remain iid with single-line law conditioned on avoiding K_i. Thus each category B_j has probability q_n=(2C0/9n)/(1-p_i)<=C1/n. Call a protrusion successful if none of these n lines falls in its category. We need many successes with an exponentially small conditional failure bound.

For an elementary proof, couple the n conditional lines to the first n of an infinite iid sequence with that conditional law. Independently let N have the Poisson distribution of mean 2n. The category counts among the first N lines are independent Poisson random variables of means 2n q_n<=2C1 (standard Poisson splitting). Their empty indicators are independent Bernoulli variables of probabilities >=exp(-2C1)>0. By the usual Chernoff bound, at least c1 m of the categories are empty with probability >=1-exp(-c2 m), for fixed c1,c2>0. Also P(N<n)<=exp(-c3 n). On N>=n, emptiness among N lines implies emptiness among the first n lines. We conclude, uniformly in the chosen center,

    P(fewer than c1 m successful protrusions | K_i unhit)
         <= exp(-c2 m)+exp(-c3 n) <= C exp(-c4 L^(1/3)).    (6)

Only this conditional auxiliary sample is Poissonized; the original process stays fixed-n.

Each successful point is in the same closed cell as K_i: no cut hits the interior of its convex hull with K_i, and the positive-area base is in a unique cell. All these points are thus simultaneously in that cell. Their area gains outside K_i add as follows. In x-coordinates relative to z_i let x_j=r C0(1/2-2s_j). Between the contact x-coordinates x_j-2r C0 d and x_j+2r C0 d, the upper boundary of rH is the parabolic arc y=r C0(5/2-s(x)^2), where s(x)=s_j-(x-x_j)/(2r C0). The triangle with vertices p_-,q_j,p_+ is in the convex hull. Its upper edges are the two tangent lines. The vertical gap between that triangle's upper edge and the parabolic boundary is

    r C0 [d-|x-x_j|/(2r C0)]^2

throughout this interval. The base chord is below the parabola by concavity, so the region between the parabola and the tangent edges lies inside the triangle and outside rH. Its area is exactly

    integral_(-2rC0d)^(2rC0d) r C0 [d-|x|/(2r C0)]^2 dx
         = (4/3) r^2 C0^2 d^3.                             (7)

These x-intervals are disjoint for distinct j by the slope separation. Thus c1 m successes give an area increase at least c5 r^2 d^2, because m>=c6/d. Conditional on an empty base, its containing cell has area

    >= r^2/A+c5 r^2 (nr)^(-2/3)

except with probability at most the right side of (6).

To pass from a fixed center to existence, let Y count empty bases failing this gain condition. By conditional expectation E Y<=C exp(-c4 L^(1/3)) E X; no independence between centers is assumed. By (3) and Markov's inequality, with failure probability o(L^-10) one has X>=E X/2 and Y<E X/2. So some base has the gain. Since nr=L-12 log L and log L=o(L^(1/3)),

    n sqrt(A M_n) >= nr sqrt(1+A c5 (nr)^(-2/3))
                  >= L+c L^(1/3)

for a fixed c>0 and all large n, outside probability o(L^-10). The lower expected-area bound follows by squaring and multiplying by this probability: losing O(L^2)*o(L^-10) in normalized expectation is negligible compared with L^(4/3).

## 3. Upper bound via optimal convex-body entropy

Use the A4 diameter tail estimate for D_n, the largest cell diameter:

    P(D_n>=u)<=C u^-4 exp(-nu/8192),  0<u<=1.

Fix L0>12*8192 and r0=L/n. The event D_n<=L0 r0 has complement of probability O(n^(4-L0/8192)/L^4), and on this event all cells have area <=L0^2 r0^2. The following construction applies to any cell K on this event of area at least (L+B L^(1/3))^2/(A n^2), where B is a sufficiently large fixed constant. Such a cell contains a disk of radius >=kappa r0 with fixed kappa>0: the elementary diameter/area inradius bound in A4 gives radius >=area(K)/(6 diam(K)). Choose an inball center and round it to a lattice point z of mesh <=epsilon r0, where epsilon=L^(-2/3); the body (K-z)/r0 remains in a disk of fixed radius R0 and contains a centered disk of radius kappa/2 for all large n.

**Standard entropy input.** For nonempty compact convex subsets of a ball of fixed radius R0 in the plane, the Hausdorff covering number at distance epsilon satisfies log N<=C(R0) epsilon^(-1/2). This is the upper half of Bronshtein's classical entropy theorem (E. M. Bronshtein, "epsilon-entropy of convex sets and functions", Siberian Math. J. 17 (1976), 393-398; also Lemma 2.3 in the open article "Entropy of Convex Functions on R^d", https://pmc.ncbi.nlm.nih.gov/articles/PMC5894528/ with d=1 in its ambient-d+1 convex-set lemma). A net can be taken to consist of convex bodies in the same bounded disk (enlarge the constant and halve mesh if needed). The theorem controls the entire bounded convex class, not only smooth curves.

Choose such a deterministic net S. If S is within epsilon of (K-z)/r0 in Hausdorff distance, then their support functions differ by <=epsilon on the unit circle. Set lambda=1-C2 epsilon, where C2>4/kappa is fixed. For sufficiently small epsilon,

    lambda h_S(u) <= h_((K-z)/r0)(u)  for all unit u,

because h_((K-z)/r0)(u)>=kappa/2 and h_S<=h_((K-z)/r0)+epsilon. Hence T=z+r0 lambda S is contained in K, and contains a centered disk of radius at least kappa r0/4. It has diameter O(r0). Also

    |T|>=|K|-C3 epsilon r0^2.

Indeed (K-z)/r0 subset S+epsilon disk by Hausdorff approximation; the planar Steiner formula and bounded perimeter of convex bodies in a fixed disk give |(K-z)/r0|<=|S|+O(epsilon), and scaling S by lambda costs O(epsilon) area. All constants can be independent of B for fixed B and large n.

There are O((epsilon r0)^-2)=O(n^2) lattice centers in the square (use mesh 1/ceil(1/(epsilon r0))) and at most exp(C4 L^(1/3)) shapes per center. Keep only deterministic templates in the square satisfying these area and disk conditions. Existence of K implies survival of one such template. In particular for every such template

    sqrt(A |T|) >= r0 [1+(B-C5)epsilon],

for fixed C5 and large n, by the elementary square-root difference bound.

Choose 0<beta<alpha<1 with beta close enough to one, and use delta=n^-alpha, eta=n^-beta. For interior centers (all distances >=delta), the A4 local approximation and the exact local area infimum yield

    n mu(T) >= 2n sqrt(A |T|)-O(n r0^2/delta)
             >= 2L+2(B-C5)L^(1/3)-o(1).

Hence the union of interior survival events has probability <=C exp((C4-2(B-C5)) L^(1/3)+o(1)), tending to zero exponentially in L^(1/3) when B is sufficiently large.

Corner centers, with both orthogonal distances to the nearer sides <=eta, number O(n^(2(1-beta))) because the mesh is asymptotic to L^(1/3)/n. Each template has diameter >=kappa r0/2, so the global separator gives n mu(T)>=c6 L. Choose beta so 2(1-beta)<c6/2; the exp(C4 L^(1/3)) shape factor is n^o(1), and the corner sum is O(n^-c7). Remaining edge centers, after symmetry, are eta<x<=1/2, 0<=y<delta. For all points (u,v) of a template, u>=eta/2, u<=0.6, 0<=v<=2delta, for large n. On slopes 8delta/eta<=s<=1/4 the density is >=0.4/s (adjacent-side chart), and projection width >=kappa r0/2 by the included disk. Thus n mu(T)>=c8 L^2; the sum over O(n^2) centers and exp(C4 L^(1/3)) shapes is negligible. These cases exhaust all centers.

Combining, for one fixed sufficiently large B and positive c9,

    P(n sqrt(A M_n)>L+B L^(1/3), D_n<=L0 r0)
         <= C exp(-c9 L^(1/3))+O(n^-c7)=o(L^-10).

This proves the upper part of (1). For expectation, on D_n<=L0 r0 we have n^2 M_n<=L0^2 L^2, so the exceptional tail in this event contributes o(L^(4/3)). On the complement use M_n<=1 and the diameter tail; n^2 P(D_n>L0 r0)=O(n^(6-L0/8192)/L^4)=o(1). Squaring the threshold proves (2).

## 4. Status, significance and scope

The lower proof depends on an exact parabolic arc of this model's corner limit shape; the upper proof uses the optimal planar Hausdorff entropy exponent. The log^(1/3) correction in effective radius and log^(4/3) correction in expected area are not an artifact of a sparse grid or of the template's own log-log centering. They arise from the additional area available in the random cell outside the largest nearly optimal template. Earlier literature on large stationary Poisson hyperplane cells and facet counts (e.g. Bonnet–Calka–Reitzner, Adv. Math. 324 (2018), doi:10.1016/j.aim.2017.11.016) is relevant background but uses a different line process and typical-cell statistics; novelty of this exact fixed-n, nonstationary extreme theorem remains to be independently checked. This proof is analytic, not fully Lean formalized.
