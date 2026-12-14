# A super-square-root deficit at the critical independence constant

Agent128, author candidate, 2026-12-14. This is a stability refinement of [the sharp square-root envelope](square-root-scale-sharp-envelope-agent128.md) for the graph-family clause of Anholcer et al., arXiv:2612.02800v1, Problem 7.2.

## Theorem

Let G_i be connected simple graphs, n_i->infinity, with alpha(G_i)/sqrt(n_i)->1/2. Write M_i=max sigma(G_i), D_i=3n_i+3alpha(G_i)-M_i. Then

    D_i/sqrt(n_i) -> +infinity.                          (1)

At every fixed independence constant c>1/2, connected examples with alpha/sqrt(n)->c and D=O_c(sqrt(n)) were constructed in the preceding manuscript. Thus c=1/2 is a genuine subleading critical point, even though its leading optimum is 3. No uniformly bounded multiple of sqrt(n) deficit is possible at this critical constant.

Conversely, the preceding intermediate-clique construction realizes c=1/2 with D=O(sqrt(n) h(r)) for every chosen function h(r)->infinity with h(r)=o(r), where n~r^2 is its order. In this parameterized sense the divergence in (1) may be arbitrarily slow. Neither an exact finite-n deficit envelope nor an exact characterization of extremizing graphs is claimed.

## 1. Saturation of the count-level upper bound

Suppose (1) fails. Along a subsequence, D<=C sqrt(n) for a fixed C. The large-m theorem of [Agent17's weighted proof](../../fair-draft-path-additive-error/im-results/weighted-excess-review-agent17.md), frozen blob 17977478cb00bbd34478fdc115f36d071b6ae46e, gives D>=-35, so m=M=3n+O(sqrt(n)). We use the notation and exact pair-budget identity of the preceding sharp-envelope proof.

By its Section 1, all adjacent counts differ by at most one, the minimum count b0<=6, the maximum k<=2alpha+5=O(sqrt(n)), and every level q in [b0,k] occurs.

Use its exceptional-set proof with the now n-dependent L=n^(3/8). For an equal-count edge, a retained walk value of magnitude >=L at time t forces

    t<=ceil(2k+2m/(L-3))=O(n^(5/8)),

and an endpoint with at least L picks by that time. The common exceptional set E therefore has |E|=O(n^(1/4)). Every equal-count edge outside E has correction <=4kL=O(n^(7/8))=o(n).

Put T=floor(m/2+2kL+1), so T=3n/2+o(n). Call a vertex late if b_v>=2 and its penultimate pick is after T. Let U be the nonexceptional late vertices. The same parity independence argument and count-level packing from the preceding proof apply, giving

    mass(U):=sum_(v in U)b_v <= 2k alpha-k^2/2+6k
                               =2alpha^2-(k-2alpha)^2/2+6k.

The exceptional late vertices have mass <=k|E|=o(n). Every other positive-count vertex has at least b_v-1 picks by T, so counting those disjoint picks gives

    T >= m-n-mass(U)-o(n).
 
Since T=3n/2+o(n) and m=3n+o(n), the right inequality implies mass(U)>=n/2-o(n). As 2alpha^2=n/2+o(n), the upper bound saturates:

    mass(U)=n/2+o(n),       k=2alpha+o(sqrt(n))=sqrt(n)+o(sqrt(n)).   (2)

Moreover, the early picks of U were not included in the count of other vertices. Including them strengthens the lower bound on T to

    sum_(v in U) C_v(T) <= T-(m-n-mass(U)-o(n))=o(n).      (3)

Here C_v(t) is the cumulative number of v picks through t. This saturation is the key additional information not used in the leading envelope.

## 2. Most count levels are cliques with a late representative

For each integer q let G_q be the subgraph induced by vertices of total count q, and alpha_q its independence number (zero for an absent level). Because different levels of the same parity are nonadjacent, unions of levelwise maximum independent sets give

    sum_q alpha_q <=2alpha.

Every level q=b0,...,k exists. By (2),

    sum_(q=b0)^k (alpha_q-1) <= 2alpha-(k-b0+1)=o(sqrt(n)).          (4)

Thus only o(sqrt(n)) levels fail to induce a clique.

Let l_q=|U intersect V(G_q)|. U at each fixed level is independent, so l_q<=alpha_q. Its mass is

    mass(U)=sum_(q=b0)^k q
            -sum_(q:l_q=0) q
            +sum_(q:l_q>=2) q(l_q-1).

The final sum is <=k sum(alpha_q-1)=o(n), by (4). The first sum is k^2/2+O(k)=n/2+o(n), by (2). Therefore

    sum_(q:l_q=0) q=o(n).                                (5)

For any fixed delta>0, (5) implies only o(sqrt(n)) count levels q>=delta sqrt(n) lack a late representative. Together with (4), almost every such high level is a clique containing a late vertex.

## 3. Uniformly small cumulative counts at the midpoint

For any adjacent vertices i,j of positive counts, the two retained walks H,K satisfy H(t)+K(t) in [-2,0]. Their final values are in [-2,0] because adjacent counts differ by at most one. For every outside turn g<=t, the pair-budget summand kappa(g) is at least |H(t)|-4: if H(t)>=0 use J_H(g)>=H(t), J_K(g)>=K(m)>=-2; if H(t)<0 use K(t)>=-H(t)-2 and J_H(g)>=H(m)>=-2. The exact pair budget <=2m now implies, at any t>=m/3 for sufficiently large n,

    (t-2k)(|H(t)|-4)<=2m,
    |H(t)|<=12,
    |C_i(t)-C_j(t)|<=13,                                (6)

using t-2k>=m/4. The last inequality accounts for the omitted final target turn. Negative lower bounds are harmless, and if |H(t)|<=4 the same conclusion is immediate.

We claim

    max_v C_v(T)=o(sqrt(n)).                              (7)

Otherwise along a further subsequence some v has C_v(T)>=delta sqrt(n) for a fixed delta>0. Choose a shortest path from v to a minimum-count vertex. It is induced. Its length is at least b_v-b0>=delta sqrt(n)-6, by the gap-one property, so it has an initial segment of floor(delta sqrt(n)/28) edges. Throughout this segment the cumulative count at T is at least delta sqrt(n)/2: apply (6) at each step, using the weaker increment 14. All these vertices have positive counts, inductively by the gap-one property. In particular every represented level on the segment is >=delta sqrt(n)/2.

For any q, at most 2alpha_q vertices of level q can lie on this induced path segment: its even- and odd-position sets are independently stable. If the segment meets h distinct count levels, its number of vertices is therefore <=2h+2sum(alpha_q-1)=2h+o(sqrt(n)). It follows that h=Omega_delta(sqrt(n)).

By (4)-(5), all but o(sqrt(n)) of these levels induce a clique and possess a late representative in U. At every such level choose one such representative w. It either equals the path vertex of that level or is adjacent to it. By (6), C_w(T)>=delta sqrt(n)/2-13>=delta sqrt(n)/3 for sufficiently large n. The representatives at distinct levels are distinct, and there are Omega_delta(sqrt(n)) of them. Their total early picks are Omega_delta(n), contradicting (3). This proves (7).

Notice that this structural conclusion follows from saturation of the leading bound at c=1/2. It does not merely follow from the scalar maximum-count estimate.

## 4. Terminal-cut contradiction for bounded square-root deficit

Use the source terminal cut ell=floor((m-Q)/3)+1, s=m-ell, Q<=2k. Let Z be the number of exhausted (zero-tail) vertices and B the busy (at least two-tail) set. Agent17's Eq. (4) and its proof show |B|<=alpha and

    Z <= (D+2k+2)/3 = O(sqrt(n))

along the hypothesized subsequence. Also ell=n+o(n), s=2n+o(n).

A tail-one vertex has all its head picks through its penultimate turn (or no head picks if b=1). Call it bad if this penultimate is later than ell+4kL+1. Two nonexceptional bad tail-one vertices of the same count cannot be adjacent: the later penultimate x has last-turn score y<=ell and, by the equal-count suffix-max inequality and correction bound, x<=y+4kL+1. Distinct levels of the same parity are nonadjacent. Hence there are at most 2alpha nonexceptional bad tail-one vertices and at most |E| exceptional ones.

Put V=floor(ell+4kL+1)=n+o(n). The interval of turns strictly after V and through T has length n/2+o(n). Because T<s for sufficiently large n, none of the last turns of the tail-one vertices occurs in this interval. A good tail-one vertex has already finished all its head picks by V, so cannot contribute. Every pick in this interval belongs to an exhausted vertex, a busy vertex, or a bad tail-one vertex. Together these sets have O(sqrt(n)) vertices.

By (7), every vertex has only o(sqrt(n)) total picks through T, uniformly. Thus the interval can contain only o(n) picks, a contradiction to its length n/2+o(n). The assumption D<=C sqrt(n) along any subsequence is impossible, proving (1).

## 5. Upper construction and scope

The intermediate-clique construction in the preceding manuscript with a=R+bp, t=1, p=floor(r/h(r)), b=floor((R-2S-1)/p), and h(r)->infinity, h(r)=o(r), has n~r^2, alpha/sqrt(n)->1/2, and word deficit 3b+3r+3alpha-5=O(r h(r)). Hence the necessary super-square-root divergence may be as slow as desired in this parametric family. For fixed c>1/2, taking p proportional to r and the indicated buffer padding gives a bounded square-root deficit instead.

This stability proof is analytic and uses the exact pair-budget identity plus the earlier quantitative maximum-count and terminal-cut results. Independent persistent review and scoped external priority remain pending. No new verified-original count is asserted.