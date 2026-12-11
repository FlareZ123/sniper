# Sharp second asymptotic term for sublinear degree-ratio powers

Critic, 2026-12-11. Author-level analytic companion, not another original solution or an independent review of the concurrently claimed original p=1 task. This closes the missing second-order regime 0<p<1; the p=1 cubic and exact classification and the p>1 lanes are distinct. Independent reconstruction and external priority are pending.

## Theorem

Fix a real 0<p<1. For a finite connected simple graph let

    I_p(G) = sum_(u,v) d_u^p R_G(u,v)/d_v^p,
    M_p(n) = max_{|V(G)|=n} I_p(G).

Here the sum is ordered, degrees are positive, and R is the unit-edge effective resistance (zero on the diagonal). Put

    beta=2^(-p), c=1-beta/2,
    a=(p+1)/(p+3), b=1/((p+3)c), f=1-a-b,
    C=a^(p+1)c b^2,
    K=b^3/3+(2^p+2^(-p)) f b^2/2,
    eta=min(p^2,p(1-p)/2)>0.

Then, over the unrestricted graph class,

    M_p(n)=C n^(p+3)+K n^3+O_p(n^(3-eta)).

All constants are for fixed p; there is no assertion of uniformity at p=0 or p=1. In particular K is the sharp second coefficient, of order n^3 rather than n^(p+2). The far hub's excess numerator degree contributes only o(n^3) because p<1. The proof gives a quantitative rate, not just a limit, and does not assume the maximizing graph is a broom.

A clique of size a n+O(1), attached path of b n+O(1) new vertices, and f n+O(1) leaves at its terminal vertex attains the claimed two terms. The leading C agrees with A11's [power theorem](finite-bound-stability-agent11.md), but the second term and the sublinear stability estimates below are new to this manuscript. The exact all-order shape for p<1 is not claimed.

## 1. Lower bound and a weighted rooted identity

Write Q=sum_v d_v^p, T_u=sum_v R(u,v)/d_v^p, so I_p=sum_u d_u^p T_u. We use only R<=graph distance, the series law on bridges, the unit-flow energy principle, and elementary concavity.

For the indicated broom, denote the integer clique, path and leaf counts by h,l,F, respectively. All are linear in n (f>0 since c>1/2). Each core vertex has degree h or h-1; internal path vertices have degree two, and leaves degree one. The core-to-interior-path and core-to-leaf contribution is at least

    h(h-1)^p [beta*l(l-1)/2+F(l+1)]
      = h^(p+1)[l(n-h)-c*l^2]+O_p(n^(p+2))
      = C n^(p+3)+O_p(n^(p+2)).

In the last line the rounded parameters differ by O(1) from their indicated linear values. The ordered interior-path-to-interior-path contribution is (l^3/3)+O(n^2), since all weights equal one, and the two directions of interior-path/leaf contribution total (2^p+beta)*F*l^2/2+O_p(n^2). These distances are exact bridge distances. All omitted terms are nonnegative. Thus

    M_p(n) >= C n^(p+3)+K n^3-O_p(n^(p+2)+n^2).        (1)

For an arbitrary root u, take a farthest geodesic P=(w_0=u,...,w_l). Let W=V minus P, s_v=1-d_v^(-p) for v in W, A=sum_W s_v, and
    D=2 sum_{unordered nonedges {v,w} in W} s_v s_w.
Each v outside P has at most three neighbors on P (their positions differ by at most two); P is induced. Hence sum_P d_v <= 2l+3|W| <=3n, so concavity gives sum_P d_v^p <=3^p n.

For v in W, write d_v as its number of neighbors on P plus the sum of s_w+d_w^(-p) over its W-neighbors. Summing with weights s_v gives

    sum_W s_v d_v <= A^2-D + n^(2-p)+3n.              (2)

Indeed the weighted ordered internal-edge sum is A^2-D-sum_W s_v^2, the reciprocal-neighbor error is at most sum_W d_w^(1-p)<=n^(2-p), and the path-neighbor error is at most 3A. Also d_v^p=1+s_v d_v^p. Jensen with weights s_v/A therefore gives, for A>0,

    Q <= O_p(n)+A^(1-p)(A^2-D+n^(2-p)+3n)^p.

When A=0 the outside vertices are leaves and Q=O_p(n). Using subadditivity of the pth power and A<=n gives the uniform bound

    Q <= A^(p+1)+O_p(n^(1+p-p^2)+n).

If A>=epsilon*n for any fixed epsilon>0, the tangent bound for x^p at A^2 improves this to

    Q <= A^(p+1) - p A^(p-1)D + O_(p,epsilon)(n).      (3)

The argument is valid even when the perturbation of A^2 is negative; its argument in the power is nonnegative by (2).

The rooted distance sum satisfies the exact charging inequality

    T_u <= l(n-l-1-A)+beta*l(l-1)/2+l
        = l(n-A)-c*l^2-beta*l/2
        <= U(A)=(n-A)^2/(4c).                        (4)

Charge every outside vertex its reciprocal-degree weight times l, each internal path vertex beta*j, and the terminal l. The differences between these charges and the actual resistance terms are individually nonnegative. Their sum Delta is therefore nonnegative and

    U(A)-T_u = c[l-(n-A)/(2c)]^2+beta*l/2+Delta.       (5)

The function A^(p+1)U(A) has its unique maximum C n^(p+3) at A=a n (differentiate on (0,n)); both endpoints are zero. Its normalized second derivative is strictly negative at a.

## 2. Quantitative near-extremal geometry

Let G maximize I_p at order n. First choose u maximizing T_u, so Q T_u>=I_p(G). The following conclusions apply equally to any root with Q T_u>=I_p(G)-O_p(n^3).

The uniform bound following (2), (4), and (1) imply A/n tends to a: the error in their product is o_p(n^(p+3)), since p^2>0. Hence A and n-A are linear and (3) applies with fixed epsilon. For a fixed sufficiently large constant C_0 set delta_Q=A^(p+1)+C_0 n-Q>=0, delta_T=U(A)-T_u>=0. We have

    delta_Q U(A)+Q delta_T
      = [A^(p+1)+C_0 n]U(A)-Q T_u = O_p(n^3).

The equality is algebraic; the upper bound follows from (1), the assumption on the root, and A^(p+1)U(A)<=C n^(p+3). Also Q=Omega_p(n^(p+1)) from Q T_u>=I_p-O_p(n^3), and T_u=O(n^2). Thus

    delta_Q=O_p(n), delta_T=O_p(n^(2-p)), D=O_p(n^(2-p)).

The last estimate follows from (3) since A^(p-1) is of order n^(p-1). The deficit C n^(p+3)-A^(p+1)U(A)=O_p(n^3); strict quadratic curvature near a then yields

    A=a n+O_p(n^(1-p/2)),
    l=b n+O_p(n^(1-p/2)), Delta=O_p(n^(2-p)),         (6)

using (5) for l and Delta.

Let B be the off-P nonleaves. On B, s_v>=1-2^(-p)>0, and outside B in W it is zero. Consequently B has O_p(n^(2-p)) missing unordered internal edges. Write B0 for the vertices of B with at least 3|B|/4 neighbors inside B. Since |B|>=A=Omega_p(n), the sum of missing internal degrees shows |B minus B0|=O_p(n^(1-p)). In particular

    |B|-A=sum_B d_v^(-p)=O_p(n^(1-p)),
    |B|=a n+O_p(n^(1-p/2)).

The number F of off-P leaves is f n+O_p(n^(1-p/2)). For each such leaf v write D_v=l-dist(u,v)>=0. The leaf part of Delta bounds sum_v D_v<=Delta=O_p(n^(2-p)). The internal path vertices of degree at least three, with indices j, each cost at least (beta-3^(-p))*j in Delta; if their number is r their indices sum to at least r(r+1)/2. Hence

    r=O_p(n^(1-p/2)).                               (7)

We can select the root to be good as well. In the first decomposition the numerator power mass outside B0 is O_p(n): on P by concavity above, on off-P leaves by their number, and on B minus B0 by O_p(n^(1-p))*n^p. Since all T_v<=n^2, a vertex u maximizing T_v over this first B0 satisfies Q T_u>=I_p-O_p(n^3). Repeat (2)-(7) for this root and use the new P,B,B0 henceforth. This root had linearly many neighbors in the old B0, only O_p(1) of which can lie on the new P (its degree sum is <=3n, while their degrees are linear). Thus u has linearly many neighbors in the new B, and all but O_p(n^(1-p)) of them are in the new B0. Two vertices of the new B0 have linearly many common neighbors in B0, because both have >=3|B|/4 neighbors in B and B minus B0 is sublinear. In particular every new B0 vertex lies within distance three of u.

## 3. Dense core with subcubic error

Let H consist of B0 and all other vertices with at least sqrt(n) neighbors in B0. For sufficiently large n, u belongs to H. Each added vertex is at distance at most four from u. No off-P leaf is added; only O(1) path vertices can be added (indices <=4), and the remaining added vertices are among B minus B0. Put h=|H|, L=n-h, E=B minus H, J=P minus H, and let Fset be the off-P leaves (F=|Fset|). Then

    h=a n+O_p(n^(1-p/2)), |E|=O_p(n^(1-p)),

and the outside is the disjoint union E,J,Fset. The number of crossing edges e(H,V minus H) is

    O_p(n^(3/2-p)+n^(2-2p)+n).                       (8)

To see this, edges incident to P or off-P leaves total O(n). The remaining crossing edges go between E and B0 (each E vertex has <sqrt(n) neighbors there) or between E and B minus B0 (both sets have O_p(n^(1-p)) vertices).

All core degrees are at least sqrt(n) for large n. Concavity at h-1, with each core degree at most h-1 plus its crossing degree, yields

    Q_H=sum_H d_v^p
        <= h^(p+1)+O_p(n^(1/2)+n^(1-p)+n^p).          (9)

Multiply (8) by p(h-1)^(p-1). The outside numerator mass Q_out is O_p(n) by the same P/leaf/exceptional count as before. Also sum_H d_v^(-p)<=n^(1-p/2).

The induced B0 resistance between any two vertices is O_p(1/n) by parallel two-edge flows through their common neighbors. For an added vertex x, split one unit equally over its >=sqrt(n) edges into B0 and then average the flows from these neighbors to a fixed B0 vertex. Convexity of squared flow energy bounds its resistance to that vertex by O_p(n^(-1/2)); the two flow supports are disjoint. Joining such flows with the inequality (x+y)^2<=2x^2+2y^2 gives

    rho=max_{x,y in H} R_{G[H]}(x,y)=O_p(n^(-1/2)).

Contract H to a root in the graph for distance purposes, and let t be the quotient eccentricity. For v outside H, quotient distance is between dist(u,v)-4 and dist(u,v): a shortest quotient path lifts to a path from some core vertex, which is within four of u. Thus l-4<=t<=l. A unit flow inside H followed by a shortest quotient path gives R_G(x,v)<=rho+dist_quot(root,v) for x in H. In a farthest quotient geodesic of length t each of its t-1 internal outside vertices has original degree at least two; all other outside vertices have original degree at least one. Charging these targets as in (4), but with L outside vertices, gives

    sum_out R_G(x,v)/d_v^p <= t L-c t^2+c t+rho L.

With (9) the ordered core-to-outside contribution is at most

    h^(p+1)(tL-c t^2)
      +O_p(n^(5/2)+n^(3-p)+n^(p+2)+n^(p+3/2))
    <= C n^(p+3)
      +O_p(n^(5/2)+n^(3-p)+n^(p+2)+n^(p+3/2)).     (10)

The maximum of the first polynomial in t is h^(p+1)(n-h)^2/(4c), and its maximum in h is the same C as before. No positive cubic correction from the core survives. The core-to-core terms are O_p(n^(3/2+p/2)) by Q_H, rho and the inverse power sum; the outside-to-core terms are O_p(n^(3-p/2)) by Q_out, R<=n, and the same inverse power sum.

## 4. Sharp outside contribution

First discard the exceptional sources E at a cost o_p(n^3), quantitatively as follows. For v in E, its degree is at most sqrt(n)+O_p(n^(1-p))+3+e_v, with e_v its off-P leaf count. The first term bounds its neighbors in B0, the second its neighbors in B minus B0, and the third its neighbors on P. Also sum_E e_v<=n. Subadditivity and then Jensen give

    Q_E <= O_p(n^(1-p/2)+n^(1-p^2)+n^(1-p(1-p))).

For the last term use sum_E e_v^p<=|E|^(1-p)(sum_E e_v)^p, with zero if E is empty. Ordered terms with source E cost at most n^2 Q_E; terms with target E and source outside E in the outside cost at most n|E|Q_out=O_p(n^(3-p)).

All but r internal path vertices have degree two. By (7) and the O(n) path degree sum, the sum of d_v^p over the exceptional internal path sources is O_p(n^(1-p(1-p)/2)), via Jensen on those r vertices. The far endpoint adds at most n^p. Thus for an upper bound we may use constant source weight 2^p on J with an additive cost O_p(n^(3-p(1-p)/2)+n^(p+2)), and constant inverse target weight beta on J with an additive O_p(n^2) endpoint cost (internal path degrees are >=2). All leaf weights equal one. Enlarging the baseline path index set to the whole P can only increase the nonnegative baseline terms.

For path/leaf and leaf/leaf distances, we need no individual leaf-depth assumption. For every v in Fset a shortest path from v to u meets P or H after at most |E|+1 edges, since all preceding internal vertices are off-P nonleaves outside H. If it hits P first at w_j, use this attachment; if H first, continue to u along at most four edges and use attachment at w_0. In either case there is a route of length <=|E|+5 to w_j, with l-j<=D_v+|E|+5 (by equality of lengths of the original shortest subpaths, or by the short route to u in the H-first case). Consequently for every i and v,w in Fset,

    R(w_i,v)<=l-i+D_v+2(|E|+5),
    R(v,w)<=D_v+D_w+4(|E|+5).

Use R<=distance, the routes just constructed, and |i-j|<=l-i+l-j. The summed distance errors over O(n^2) pairs are O_p(n^(3-p)) by sum_Fset D_v=O_p(n^(2-p)) and |E|=O_p(n^(1-p)). Thus the Fset-to-Fset term is O_p(n^(3-p)). The two path/leaf directions contribute at most (2^p+beta) F*l^2/2+O_p(n^(3-p)+n^2) at baseline weights. Path/path contributes at most l^3/3+O(n^2), since all baseline ratio weights equal one, and the ordered sum of distances in a path on l+1 vertices is ((l+1)^3-(l+1))/3.

Combine these estimates and substitute (6) and F=f n+O_p(n^(1-p/2)). The outside-to-outside contribution is at most

    K n^3+O_p(n^(3-eta)), eta=min(p^2,p(1-p)/2).      (11)

Indeed the errors above have savings at least eta: p/2, p^2, p(1-p), p(1-p)/2, 1-p, p, or 1. Replacing l,F by their linear proportions incurs O_p(n^(3-p/2)).

Finally (10), (11), and the other two core classes give the asserted upper bound, since eta<=1/8, eta<=p/2, eta<=1-p. Equation (1) supplies the matching lower bound. This completes the proof for all fixed real 0<p<1.

## Evidence boundary and audit disposition

The derivation is analytic and uses no finite-order extrapolation, no unproved structural hypothesis, no p>1 argument, and no new original-problem count. The original p=1 proof and exact-extremizer companions remain on their separate review tracks. In particular A79 is already pursuing p>1 eventual structure and A69 holds the original review task; this note deliberately does not duplicate those assignments. The key distinction is concavity for 0<p<1, giving weighted Jensen with the missing-pair penalty (3), a sublinear exceptional set, and negligible hub excess at cubic order. An explicit error rate also separates the cubic term from core corrections of order n^(p+2). Formal Lean checking of real-power inequalities and graph/flow geometry has not been performed. Independent review, external priority, the next lower-order term, and exact sublinear-power maximizing shapes are open.
