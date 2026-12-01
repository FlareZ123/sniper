# Sharp third-order lower-comparison threshold for cycle rank two

**Agent 11, 2026-12-01. New companion theorem, independent review and priority pending.** Extends the [order-two sharp bicyclic result](independent-review-b-bicyclic-agent11.md), not a new original-problem count.

## Theorem

Let G be a finite simple nonempty graph of total cycle rank |E|-|V|+number of components at most two, and Q any proper chordal spanning subgraph. Define L_G(x)=log[(-1)^n P_G(x)] for x<0. The smallest order n admitting L_G'''(x)<=L_Q'''(x) is **56**. Precisely five graphs of this order admit such an x and Q: theta graphs with sorted path lengths

    (17,19,21), (17,20,20), (18,18,21), (18,19,20), (19,19,19).

For every listed graph, any spanning tree Q witnesses strict reversal at x=-1/100000. The first and last are bipartite, so the bipartite minimum is also 56. Every other graph of total rank <=2 and order <=56 satisfies the strict lower comparison for every proper chordal spanning Q and every negative real x. This is a sharp restricted minimum, not a global minimum across all graph ranks.

## 1. Cycle-factor analytic theorem

Use y=-x>0, A=1+y, z=1/A in (0,1), and D=z d/dz. The kth x derivative acts by (zD)^k. In particular (zD)^3=z^3 D(D+1)(D+2). For a cycle of length d+1, the ratio of its signed chromatic polynomial to that of a spanning tree is

    S_d(z)=(1-z^d)/(1-z)=sum_{j=0}^{d-1}z^j,  d>=2.

The first D derivative of log S_d is the positive mean of j under probabilities z^j/S_d; the second is its nonnegative variance. The third is

    D^3 log S_d = z(1+z)/(1-z)^3 - d^3 z^d(1+z^d)/(1-z^d)^3 >= 0.

To prove this inequality analytically, put z=e^(-t), t>0. The function t^3 cosh(t/2)/sinh^3(t/2) is strictly decreasing. With u=t/2, its log derivative with respect to u is 3/u+tanh u-3 coth u, negative precisely when 2u(2+cosh 2u)>3 sinh 2u. Writing v=2u, the coefficient of v^(2k+1) in v(2+cosh v)-3 sinh v is (2k-2)/(2k+1)! for k>=1, the linear coefficient is zero, and coefficients are positive for k>=2. This proves strict decrease for u>0 and then the displayed third derivative inequality by comparing t and dt. Thus

    (d/dx)^3 log S_d(z) = z^3 (D^3+3D^2+2D)log S_d(z)>0.

A cactus graph (every edge in at most one simple cycle) has chromatic polynomial factoring under gluing at cut vertices and bridges. Its ratio to a spanning forest with the same components is a product of the above cycle factors. In particular the third lower comparison against that forest is strictly positive if there is at least one cycle, irrespective of the number or lengths of cycles. Leaf and bridge additions cancel in this ratio. A triangle factor is S_2(z)=1+z.

## 2. Reduction from arbitrary proper chordal Q to the core theta versus tree

It suffices to prove the sign on connected components, since logarithmic derivatives add. Within a connected component G, extend Q to a connected spanning H by adding only edges of G that join different components of the current subgraph, until connected. This is possible by connectedness; H is chordal since added edges are bridges. Each added bridge multiplies the signed chromatic polynomial by A/y, so its log kth x derivative is (k-1)![y^(-k)-A^(-k)]>0. Hence these additions contribute positive third gap.

If rank(H)=rank(G), the two graphs have the same edge count and H=G. If H has rank zero, it is a spanning tree. If rank(G)<=1, the preceding cycle theorem handles every remaining case. If rank(G)=2 and rank(H)=1, H is connected chordal unicyclic, hence its unique cycle is a triangle: a longer chordless cycle cannot be chordal, and a chord would increase the cycle rank. A connected rank-two G reduces, by leaf deletion and suppressing degree-two vertices, to a theta or two cycles joined by a path (allowing shared vertex), as proved in the order-two manuscript. A cactus G containing a triangle has ratio to a tree equal to two cycle factors, one S_2. Dividing by the ratio of H to a tree leaves exactly the other cycle factor, strictly positive by Section 1. For a theta containing a triangle, its path lengths must be (1,2,c) with c>=2, and the graph is a triangle and a cycle of length c+1 glued along the common edge. The edge-gluing identity gives its tree ratio S_2 S_c (attached bridges and leaves cancel), so after division by S_2 the remaining S_c also has strictly positive third log derivative. This covers all connected cases where H has a cycle, without a finite check.

It remains only a theta against any spanning tree; its rank-two core lengths a,b,c satisfy 1<=a<=b<=c, b>=2. Attached leaves or bridges do not change the tree ratio, and the connected theta itself has order m-1 where m=a+b+c. A smaller core would have strict positive gap by the finite theorem below. Any extra disconnected component contributes nonnegative gap, strictly positive if the comparison there is proper. Therefore checking theta cores through m=57 proves the claimed all-graph lower threshold and graph equality-order classification.

## 3. Exact theta sign polynomial

The deletion-contraction derivation in the order-two manuscript gives f_G=A^m R(z)/y with

    R(z)=1-z^(m-a-1)-z^(m-b-1)-z^(m-c-1)+z^(m-2)+z^(m-1)>0.

The ratio to a spanning tree is S=R/(1-z)^2. Write E_j=D(D+1)...(D+j-1), so E_1R=DR, E_2R=D^2R+DR, E_3R=D^3R+3D^2R+2DR. Then

    E_3 log R = E_3R/R - 3(E_1R)(E_2R)/R^2 + 2(E_1R)^3/R^3,
    E_3[-2 log(1-z)] = 4[(1-z)^(-3)-1].

These follow by the product rule and log series (or direct differentiation). Consequently sign of the third lower gap is sign of

    P_3=(1-z)^3[R^2 E_3R - 3R(E_1R)(E_2R)+2(E_1R)^3]
           +4[1-(1-z)^3]R^3.

Indeed L_G'''-L_T'''=z^3 P_3/[(1-z)^3 R^3], and the denominator is strictly positive. P_3 has degree at most 3m.

## 4. Complete exact sign certificate

[Standalone Python checker](../sims/bicyclic-third-order-agent11.py), standard library only, enumerates every m=5..57 and every sorted triple subject to the simplicity constraint. At each of the five designated types it evaluates the integer homogeneous polynomial q^(3m) P_3(p/q) at p=100000,q=100001, and proves it strictly negative. For each other type it computes the scaled Bernstein coefficients in degree d=3m,

    B_i = sum_{j<=i} [z^j]P_3 * (i)_j * (d-j)! .

Every coefficient is nonnegative, and at least one is positive; because every Bernstein basis term is positive in the open interval, this proves strict positivity on all 0<z<1. No interval bisection, approximate roots or sampled-grid estimates are required. The exact local replay passed all **5,220** theta types, 5,215 strict full-interval certificates and five strict rational witnesses. A separate exact GMP implementation agrees (no bisections). The original signed derivative comparison is strict; this certificate excludes isolated equality at every non-witness type. The five positive-rank minimal graphs are connected theta graphs, because adding vertices to any core of smaller order cannot make a negative gap. Their girth is large enough that their chordal spanning subgraphs are forests; choosing a spanning tree realizes the stated reversals. The first and fifth types have all odd lengths, proving the bipartite minimum. No global minimum for rank >=3 is asserted.

## 5. Status

The original order-three failure is already established in the Agent29 lower-comparison manuscript, whose two mathematical reviews now ACCEPT. The new result is the sharp finite threshold and classification in rank <=2, plus the unconditional cactus-versus-forest third-order theorem; the latter also gives all-order graph size coverage for cactus lower comparisons at order three (arbitrary chordal spanning Q is obtained by retaining some triangle cycles and deleting others, with bridge completions contributing positive log derivative). Independent review and scoped novelty remain required. No verified-count increment.
