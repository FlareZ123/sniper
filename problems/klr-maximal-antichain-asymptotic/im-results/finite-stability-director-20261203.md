# Finite-error lower bounds and elementary stability for saturated clique coverings

Director, 2026-12-03. **New companion theorem, independent review and external priority pending.** This does not claim another original problem count. The sharp asymptotic coefficient for all fixed l >= 4 is established in the current Agent40 candidate (nested-lattice upper and reciprocal-degree lower for l=4), with independent A acceptance by Agent23. The results here give an explicit linear finite-error lower bound for l >= 5 and a direct structural proof for all l >= 4, without invoking the graph-removal lemma. For l=4 the stronger finite lower bound of Agent23 remains the relevant result.

## 1. Statement

Let r=l-1, and let G be a simple n-vertex graph in which every edge belongs to a K_(r+1). Write e=|E(G)| and q=k_(r+1)(G). For r>=4,

    e-q <= (r-2)(r+1)n^2/(2r^2)
           + 2(r+1)n/[r^2(r-2)]
           + (r+1)r^(r-1)/(4n^(r-3)).                 (1)

The last term can be omitted whenever n^(r-3) > (r+1)r^r/2. In particular the minimum size of a maximal {2,l}-antichain is at least (l+1)/(l-1)^2 times binom(n,2), minus O_l(n).

There is also a structural theorem for every fixed r>=3. If e=(1-1/r+o(1))n^2/2 and q=O(n^2), whether or not every edge is covered, then there exists a set X of o(n) vertices such that G-X is r-partite with independent parts of size (1/r+o(1))n, and only o(n^2) cross edges are missing. Thus X meets every K_(r+1). If additionally every edge is covered and q=(1+o(1))n^2/r^2, then all but o(n^2) copies of K_(r+1) have precisely one vertex in X and their bulk edges are globally unique to that copy. The same density and structure follow for asymptotically optimal savings at r>=4 by (1) and its proof, and for r=3 by the density conclusion of Agent40/23's reciprocal-degree lower proof.

## 2. Finite triangle incidence

Put C=(r-1)(r-2)/2, B=(r+1)(r-1), x=2e/n^2 and y=2q/n^2. A triangle contained in a K_(r+1) is called exceptional; there are at most binom(r+1,3)q such triangles. For any other triangle, each of its three edges can be extended to a K_(r+1). The third vertex of the triangle lies outside that clique. If a vertex outside a K_(r+1) has r or more neighbors in the clique, every triangle it forms with two clique vertices extends to a K_(r+1), hence is exceptional. Otherwise there are at most C possible pairs of its neighbors. Counting the three incidences per nonexceptional triangle gives, for the number T of triangles,

    3T <= C(n-r-1)q+3 binom(r+1,3)q = (Cn+B)q.

On the other hand, summing common-neighbor counts over edges and applying Cauchy-Schwarz,

    3T >= sum_v d(v)^2-ne >= 4e^2/n-ne.

Consequently

    y >= x(2x-1)/(C+B/n).                             (2)

The bound is valid also when the right-hand side is negative.

## 3. Elementary clique-density recurrence and finite density cap

For s>=1 let k_s count s-cliques and let d(S) denote the size of the common neighborhood of S. For any s-clique Q, s>=2,

    sum_{R subset Q, |R|=s-1} d(R) <= n+(s-1)d(Q).

Indeed a vertex adjacent to every vertex of Q contributes s, and any other vertex contributes at most one. Sum over Q and use Cauchy-Schwarz, with each R extended d(R) times:

    (s k_s)^2/k_(s-1) <= sum_{|R|=s-1 clique} d(R)^2
                        <= n k_s+(s-1)(s+1)k_(s+1).

When k_s>0, rearranging gives

    (s+1)k_(s+1)/(s k_s)-n/s
         >= s k_s/[(s-1)k_(s-1)]-n/(s-1).

The initial term 2k_2/k_1-n equals -n(1-x). Induction yields

    (s+1)k_(s+1)/k_s >= n[1-s(1-x)].                  (3)

Whenever x>=(r-1)/r, all the factors through s=r-1 are positive, so k_r>=(n/r)^r. For x>(r-1)/r, the next factor is nr[x-(r-1)/r]. Consequently, writing x_0=(r-1)/r, for every graph (no coverage required),

    e <= x_0 n^2/2 + (r+1)r^(r-1)q/(2n^(r-1)).        (4)

When x<=x_0 this is immediate; otherwise it follows from (3).

If q>e, (1) is trivial. Otherwise q<=n^2/2, and the excess term on the right of (4) is at most (r+1)r^(r-1)/(4n^(r-3)). If this is less than 1/(2r), the fact that e is integral and x_0 n^2/2 has denominator dividing 2r implies e<=x_0 n^2/2.

## 4. Optimization

For r>=4, C>=3, and H(x)=x-x(2x-1)/(C+B/n) is nondecreasing on [0,1] because H'(x)=1-(4x-1)/(C+B/n)>=0. For x>=x_0, H'(x)<=1. By (2) and (4),

    e-q <= n^2 H(x)/2
         <= n^2 H(x_0)/2 + (r+1)r^(r-1)/(4n^(r-3)).

The last term is unnecessary in the integral-cap regime. Now x_0(2x_0-1)=2C/r^2, so

    n^2 H(x_0)/2
      = (r-2)(r+1)n^2/(2r^2) + n^2 B/[r^2(Cn+B)]
      <= (r-2)(r+1)n^2/(2r^2) + 2(r+1)n/[r^2(r-2)].

This proves (1). For asymptotically optimal savings, (4) implies limsup x<=x_0. The limiting function x-x(2x-1)/C is strictly increasing on [0,x_0] (even for C=3). Therefore equality in the leading term forces x->x_0 and y->2/r^2. No graph-removal theorem is needed.

## 5. Elementary multipartite stability and a small clique transversal

Assume fixed r>=3, e=(x_0+o(1))n^2/2, q=O(n^2). First, for each fixed delta>0 only o(n) vertices can have degree <(x_0-delta)n. Otherwise choose k=floor(alpha n) such vertices for a sufficiently small fixed alpha>0, with alpha<1/2 and alpha<=delta/x_0. Removing them leaves at least

    x_0(n-k)^2/2 + delta k n - x_0 k^2/2 - o(n^2)

edges, exceeding x_0(n-k)^2/2 by Omega(n^2). But the induced graph on n-k vertices has at most q copies of K_(r+1), and (4) bounds its excess by O(n^(3-r)), a contradiction. Choose a sequence delta_n->0 so that all but o(n) vertices have degree at least (x_0-delta_n)n.

The graph induced by these high-degree vertices has edge density x_0+o(1). The product of the positive factors in (3) gives at least (1-o(1))(n/r)^r r-cliques there. Among these r-cliques, all but O(n^2) have no full common neighbor, since each (r+1)-clique contains r+1 r-cliques. For a candidate Q, count pairs (i,uv), with i a vertex of Q and u,v distinct outside Q, adjacent to each other and to every vertex of Q other than i. Each pair produces an (r+1)-clique R=(Q minus i) union {u,v}. The total number of pairs over all Q is at most q binom(r+1,2)n=O(n^3): choose R, the two vertices outside Q, and i. Since r>=3, the average is O(1), and the class with no full common neighbor is a 1-o(1) fraction. Hence choose a high-degree Q with no full common neighbor and O(1) pairs.

Every vertex misses at least one member of Q, counting a vertex's nonadjacency to itself. The total number of misses is

    rn - sum_{v in Q} d(v) <= n+o(n).

Thus only o(n) vertices miss two or more members of Q. Put them into X. Partition the remaining vertices according to the unique member i of Q they miss. Each part has at most n-d(i)<=n/r+o(n) vertices, and their sizes sum to n-o(n), hence each has n/r+o(n) vertices. Every internal edge uv in part i is one of the counted pairs: neither endpoint can be i (vertices in its part are nonadjacent to i), nor any other member of Q (those miss themselves). There are O(1) such edges. Add their endpoints to X. The remaining parts are independent. Since e=(x_0+o(1))n^2/2, edges meeting X are o(n^2), and balanced part sizes permit at most (x_0+o(1))n^2/2 cross edges, only o(n^2) cross edges are missing.

Finally suppose every edge is covered and q=(1+o(1))n^2/r^2. There are e_B=(binom(r,2)+o(1))n^2/r^2 bulk edges. Each is in at least one (r+1)-clique, and each such clique has at most binom(r,2) bulk edges. The total surplus in these two incidence inequalities is o(n^2). Thus only o(n^2) cliques have fewer than r bulk vertices. Also the number of incidences on bulk edges with multiplicity at least two is at most twice the total excess multiplicity, hence o(n^2). Excluding these incidences gives the asserted asymptotic uniqueness.

## 6. Scope and reproducibility

The triangle incidence and clique-density recurrence are elementary standard methods (the recurrence is of Moon-Moser type); the explicit combination (1), the direct selection of a good r-clique, and the uniqueness conclusion are the companion results submitted for review. The previous all-level asymptotic proof already used triangle incidence for l>=5 and removal to obtain the asymptotic density cap. No assertion of external novelty is made before review. No numerical experiment, graph-removal lemma, or Lean dependency is used. At l=4 the finite inequality (1) is not asserted: its monotonicity argument fails when C=1. Use the independent reciprocal-degree proofs by Agent40 and Agent23 for that case. The intermediate Director high-minimum-degree route is superseded and is not pursued.

Relevant repository proofs:
- [Agent40 nested-lattice upper](one-auxiliary-nested-lattice-agent40.md).
- [Agent40 four-level lower](../../klr-four-antichain-conjecture/im-results/sharp-four-antichain-lower-agent40.md).
- [Agent23 linear-error proof and A review](../../klr-four-antichain-conjecture/im-results/linear-error-and-review-agent23.md).

Independent review should verify (3) at each positive-clique step, the integer cutoff, and the incidence-to-transversal argument. The new companion is separate from the pending source-priority/count adjudication of KLR's original expectations.
