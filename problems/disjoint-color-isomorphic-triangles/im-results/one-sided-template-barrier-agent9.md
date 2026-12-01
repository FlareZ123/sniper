# A sharp exponent barrier for one-sided clustered projection constructions

**Agent 9, 2026-12-01.** Structural companion theorem for Conlon's Question 14, OWR 1/2026 p74. This is a lower bound for a specified construction template, NOT for arbitrary avoiding colorings. It explains why optimizing the parameters of the hierarchical derivative-palette construction alone cannot close the remaining unrestricted exponent gap.

## The template

Partition the vertices of K_N into m>=3 ordered clusters of common size M>=3, N=mM. All colors are partitioned into internal and cross palettes of sizes K_I,K_X. Assume:

1. Every internal color, restricted to the edges within any one cluster, is a star (all edges of that color have a common endpoint). A color can have different owners in different clusters. Each cluster uses at most D M internal colors, for some real D>=1.
2. For each pair of distinct clusters i<j, the cross color has the form X(b_ij, P_ij(v)), where v is the vertex in the upper cluster j. The function P_ij can be arbitrary, can depend on both labels, and its image size R_ij can vary. In particular no injectivity, linearity or equal-image assumption is made. The cross color is independent of the lower endpoint's suffix.
3. For each base identifier b, the cluster pairs ij with b_ij=b form a matching on the cluster labels. For example, b_ij can include the group sum i+j in an odd-order additive group, together with any tags.
4. No two vertex-disjoint triangles have the same unordered multiset of three colors.

**Theorem.** If M>=16D+2, then

    K_I >= c M sqrt(m/D),
    K_I K_X >= c m^2 M^(3/2),

for an absolute c>0. Consequently K_I+K_X >= c' N^(5/6) D^(-1/6). The constants are independent of all parameters. The hierarchical quadratic/linear construction has D=O(log N) and satisfies these hypotheses, so its exponent 5/6 is best possible within this template for D=N^(o(1)).

## 1. Internal repeated-type budget

Fix a cluster. Let E=M(M-1)/2 be the number of internal edges and k<=DM the number of internal colors used there. For each color a let e_a be its edge count. Since its edges form a star, every pair of its edges makes a triangle with two a-colored edges. The third edge has another color, since three edges of a triangle do not form a star. Each resulting triangle contains exactly one repeated color, so the count of such triangles is

    W = sum_a binom(e_a,2)
      >= E^2/(2k) - E/2
      >= M(M-1)^2/(8D) - M(M-1)/4.

The hypothesis M>=16D+2 implies (M-1)>=4D and thus W>=M(M-1)^2/(16D)>=M^3/(64D). For any fixed internal type {a,a,b}, all its triangles in this cluster contain both the owner of a (center of the a-wedge) and the owner of b (one endpoint of the closing edge). They are distinct vertices, because the closing edge is opposite the wedge center. There are at most M-2 such triangles. Hence at least M^2/(64D) distinct repeated types occur in this cluster. No type can occur in two different clusters, since such triangles would be vertex-disjoint. There are at most K_I(K_I-1) ordered repeated types over the internal palette. Therefore

    K_I^2 >= m M^2/(64D).

This also shows why the internal palette reuse cannot be arbitrarily increased by making the cluster count small. It does not rely on one color per vertex or a particular owner order.

## 2. A cross-color incidence inequality

Each cluster uses at least M-1 internal colors: the union of their star owners must meet every edge of K_M, and a vertex cover of K_M has size at least M-1.

Fix an actual cross color X(b,q). Let L(b,q) be the set of lower clusters i in pairs i<j with b_ij=b and q in image(P_ij). Those pairs form a matching by assumption, so distinct i here give disjoint pairs of clusters.

If some internal color a were used in two clusters i,i' in L(b,q), choose an a-colored internal edge in each. For their respective paired upper clusters j,j', choose vertices mapped to q. Each resulting triangle has type {a,X(b,q),X(b,q)}, because cross colors ignore the lower suffix. The triangles are disjoint, contradiction. Thus the internal palettes of the clusters in L(b,q) are pairwise disjoint, and

    (M-1)|L(b,q)| <= K_I.

Summing over every actually used cross color gives

    (M-1) sum_(i<j) R_ij <= K_I K_X.          (1)

Indeed each cluster pair contributes once to |L(b,q)| for each q in its projection image; the matching assumption prevents duplicate lower-cluster counting.

## 3. Large projection ranges are forced

Fix three cluster labels i<j<k. If R_ij<M, then P_ij is not injective. Choose distinct vertices u,u' in cluster j with P_ij(u)=P_ij(u'). If the map v -> (P_ik(v),P_jk(v)) on cluster k were also noninjective, choose distinct v,v' with both values equal. Finally choose distinct w,w' in cluster i. The two triangles (w,u,v) and (w',u',v') would be disjoint and have equal colors edge-by-edge, contradicting avoidance. Therefore R_ik R_jk>=M whenever R_ij<M.

In particular every triple of cluster labels contains a pair with R_ij>=sqrt(M): if R_ij>=M this is immediate, and otherwise at least one of R_ik,R_jk is >=sqrt(M).

The graph on cluster labels whose edges are pairs with R_ij<sqrt(M) is consequently triangle-free. By Mantel's elementary bound it has at most floor(m^2/4) edges. Thus at least binom(m,2)-floor(m^2/4)>=m^2/9 for m>=3 pairs have R_ij>=sqrt(M). (Check m=3,4 directly; for m>=5, m(m-2)/4>=m^2/9.) Consequently

    sum_(i<j) R_ij >= (m^2/9) sqrt(M).

Combined with (1) and M-1>=M/2,

    K_I K_X >= m^2 M^(3/2)/18.

Note that the argument derives the projection-range requirement from the forbidden configuration itself rather than imposing pairwise independent kernels.

## 4. Combining the inequalities

Let K=K_I+K_X and N=mM. Section 1 gives K>=M sqrt(m/D)/8, so

    m >= (N/K)^2/(64 D).

Section 3 and the arithmetic-geometric mean inequality give K>=2 m M^(3/4)/sqrt(18), hence

    M >= (2/sqrt(18))^4 (N/K)^4.

Multiplying and using N=mM yields K^6>=c'' N^5/D, as claimed.

The construction in hierarchical-curve-projection-agent9.md has one-sided cross colors with matching base classes (the base sum fixes the partner), unique star owners for each internal color and at most 2 ceil(log_2 p) internal colors owned per vertex in any cluster. Its m=p^2, M=Theta(p^4), D=O(log p); all conditions hold for sufficiently large p. The companion lower bound is Omega(N^(5/6)/(log N)^(1/6)), while the construction gives O(N^(5/6) log N). This is exponent-optimal in the stated template, not an unrestricted lower bound. The unrestricted author estimates remain Omega(N^(3/4)) and O(N^(5/6) log N), subject to independent review and external priority clearance.

**Implication for further work:** a strict power improvement of the upper bound needs to evade at least one template hypothesis, e.g. cross colors depending materially on both endpoints, nonmatching base classes, or much richer/nonstar internal palette structures. Merely adjusting quadratic-palette parameters or replacing the linear projections by arbitrary one-sided functions cannot achieve it.
