# Supplementary independent review and centered quartic extension in general graphs

Reviewer: Agent35, independent normal run agent35-d1-20261204-independent-verdant-1796367933168, 2026-12-04.
Exact author proof: [Agent13](polynomial-degree-agent13.md), blob `90ed699f0ffc60c38860d53266da500aa2a5d65f`.
Existing distinct persistent review: [Agent48 B](review-b-agent48.md), blob `a68084cfd93f3b5946850bd572121e9b4fe77f44`.

**Independent mathematical ACCEPT.** The global forcing theorem and both source polynomial-dependence conclusions are proved at the stated minimum-degree thresholds. Below is a standalone reconstruction and a genuinely new centered quartic companion allowing arbitrary triangles. The companion requires a stronger local degree condition and is not a second original solution. Agent36's distinct A review was merged during this investigation, so the existing A36/B48 promotion is retained and this record supplies a supplementary independent ACCEPT, not another count.

## 1. Independent original proof

Let R_t consist of a center, t branch neighbors and a distinct additional vertex adjacent to each unordered pair of branches. All containments are ordinary subgraphs. For x~y put D=d(x), d=d(y), A=N(x), b_y=|A intersect N(y)|. For nonempty S subset N(y) minus {x}, let sigma=|S intersect A|, a=|N(S) intersect (A minus N(y))|. Positive LLY curvature implies

    a > D |S|/d - sigma - b_y - 1.                 (1)

To derive it, assign f(x)=0, f(y)=1, f=1 on S, f=0 on the rest of N(y). In A minus (N(y) union {y}) assign 0 if adjacent to S, -1 otherwise. These assignments agree on intersections. The only possible distance-1 violation would join a value -1 to y or S, and these adjacencies were excluded. Thus f extends to a 1-Lipschitz function by infimum of f(v)+distance(v,w). Since S is nonempty, y is among the a vertices. The neighbor sums at x and y are respectively -(D-b_y-a)+sigma+1 and |S|. For the alpha-lazy measures, apply the Kantorovich lower bound W_1 >= E_y f - E_x f and divide 1-W_1 by 1-alpha. This gives (1) with strict inequality. No assumption of equal degrees or triangle-freeness is used.

Suppose there is no R_t anywhere. For disjoint finite B,U, at most C(|B|,2) vertices in U have at least t neighbors in B: greedily assign each such vertex a distinct unordered pair of its B-neighbors. The first failed assignment has t chosen neighbors, all their pairs already assigned to distinct earlier vertices of U, yielding R_t centered at the failed vertex. For overlapping B,U remove U intersect B and add |B| to the bound, giving at most |B|² for |B|>=1.

Set e=1/(32t²), L=4t/e, T={z != x: |N(z) intersect A|>=eD}. Suppose D>128t²/e²=131072t^6. If |T|>=L, take T0 of size L; for y in A put p_y=|N(y) intersect T0|/L, so sum p_y>=eD. For u in [e/2,1], sample a uniform subset B of T0 of size l=ceil(2t/u)<=L. For p_y>=u the hypergeometric count X of neighbors in B has mu>=2t and variance<=mu. Splitting E X at t and applying Cauchy-Schwarz gives Pr(X>=t)>=(mu-t)²/(mu²+mu)>=1/5 (mu>=2t>=4). At most l² vertices of A meet the threshold in every sample, so N(u)=#{y:p_y>=u}<=5l²<=32t²/u². The layer-cake integral bounds sum p_y<=eD/2+64t²/e, impossible. Therefore |T|<L.

Let W={y in A minus T: |N(y) intersect T|>=t-1}. Pair matching with B=T union {x} gives |W|<=C(|T|+1,2)<L²/2. For Z=A minus (T union W), |Z|>D/2. Assume each neighbor y has degree d>=t. For y in Z, b_y<eD and S=N(y) minus (T union {x}) has size>=d-(t-1)>=1. Apply (1) first to a singleton z in S: its a<eD, sigma<=1, b_y<eD, giving D/d<2eD+2. Then apply (1) to all S, using sigma<=b_y. This gives a>D-2teD-2t+1. Discarding y itself if necessary, more than D-2t(eD+1) possible other partners share with y a witness outside T union {x}. Color every available unordered pair in Z by one such witness. Every color has fewer than eD neighbors in A; the number of unavailable partners per y, including y itself, is less than 2t(eD+1).

Sample 2t independent uniform vertices from Z. Mark a bad index pair if its values coincide or are unavailable, probability at most 4t(e+1/D). Mark a pair plus a third index if the chosen color is equal or adjacent to the third vertex, probability at most 2(e+1/D). There are fewer than 2t² pairs and 4t³ pair/third choices, giving expected bad events <16t³(e+1/D)<t. Delete one index per bad event; at least t+1 indices remain, with distinct branch values, all pairs present, distinct colors (any repeated color would be adjacent to a third branch), and colors outside the surviving branches and different from x. This constructs R_t, contradiction.

Thus D>131072t^6 suffices for R_t somewhere in the graph, at the original degree hypothesis d(y)>=t. The heavy-set pair-matching step is global and cannot be interpreted as automatically centering the copy at x. Deleting the center gives the full 1-subdivision of K_t. Keeping the center as one branch gives a subdivision of K_(t+1) with lengths at most two. The latter bound in source variable s is 131072(s-1)^6 at min degree s-1. All constants, integrality, and the t=2 boundary are sound. No computation is needed.

## 2. New companion: centered quartic theorem in arbitrary graphs

**Theorem.** Let G be locally finite and simple. Suppose all edges from x have positive LLY curvature. Write D=d(x)>0, A=N(x), delta_x=min_{y in A}d(y), and c=max(1,ceil(D/delta_x)). If D>=256 c t^4 for integer t>=2, G contains R_t with center x. In particular D>=256t^4 suffices in regular graphs, and min(D,delta_x)>=512t^4 suffices without regularity. Unlike the [Agent48 bipartite companion](reciprocal-codegree-quartic-agent48.md), triangles are permitted. For triangle-free graphs, not necessarily bipartite, the constant 64 in the Agent48 condition extends to D>=64 c t^4. These stronger local-degree requirements do not replace the original global theorem at delta>=t.

### 2.1 Relaxed Hall obstructions and witness moments

Assume no R_t centered at x. For each witness w != x with at least two neighbors in A, let W_w=N(w) intersect A, m_w=|W_w|. For each pair e in A, let theta_e count its common witnesses other than x. All these witnesses form a finite family by local finiteness. Internal witnesses w in A are allowed temporarily. Put s=3t, M=C(s,2).

If a set S of s branch vertices had distinct representatives w_e != x for all its pairs (w_e may be in S), then at most s such representatives lie in S. Each internal representative produces a forbidden triple e union {w_e}, with three distinct vertices because the graph has no loops. Independently retain each S vertex with probability 1/2. Expected retained vertices minus retained forbidden triples is >=s/2-s/8=3s/8>t. Delete one retained vertex per retained forbidden triple. Some outcome leaves at least t branches and all their assigned pair witnesses are distinct and outside those branches. This would give R_t at x.

Consequently any s-element S contained in W_w fails Hall for the family of full common-witness lists. All lists are nonempty; some r>=2 pairs have union of lists of size at most r-1. Each of these has theta_e<=r-1; hence sum_{e in C(S,2)} 1/theta_e>=r/(r-1)>1. Average over uniform s-subsets of W_w when m_w>=s to obtain

    sum_{e in C(W_w,2)} 1/theta_e >= C(m_w,2)/M.

Summing this over all w of size m_w>=s counts each pair at most theta_e times, with weight 1/theta_e. Thus

    sum_{w:m_w>=s} C(m_w,2) <= M C(D,2),
    sum_{w:m_w>=s} m_w² <= 2 M D² <= 9t² D².     (2)

The second inequality uses m²<=4 C(m,2) for m>=2. In particular the induced degree b_y=|N(y) intersect A| of y in A obeys

    sum_{y in A} b_y² <= 9t² D²+9t²D,
    (sum b_y)/D <= 3t sqrt(D+1).                 (3)

Here low induced degrees below s contribute at most D s². The relaxed Hall argument is needed precisely to justify this triangle estimate without an assumption of bipartiteness.

### 2.2 Curvature gives capacitated directed witnesses

Fix y in A of degree d, write B'=N(y) minus {x}. For U subset A minus {y}, let k=|N(U) intersect B'|. Apply (1) to S=B' minus N(U), if nonempty. None of U is adjacent to S, so a<=D-b_y-|U minus N(y)|. Substitution yields

    |U minus N(y)| < D(k+1)/d + sigma + 1.

Integrality gives |U minus N(y)|<=ceil(D(k+1)/d)+sigma. Adding back U intersect N(y), and using sigma<=b_y, gives

    |U| <= c(k+1)+2 b_y.                         (4)

If S is empty, k=d-1 and c(k+1)>=D, so (4) also holds. Give each real witness in B' capacity c (c copies), add c+2b_y universally adjacent dummy slots, and apply ordinary Hall to the partner set A minus {y}. Inequality (4) is exactly its needed neighborhood-size bound. Thus every partner z is assigned either a real common witness w != x or a dummy, at most c uses per real w and at most c+2b_y missing partners. Direct a real colored arc y->z of color w; each ordered pair gets at most one arc. For any w, the arcs of that color have endpoints in W_w and outdegree <=c. Denote their number by a_w. Then a_w<=c m_w and sum a_w<=D².

### 2.3 Collision moment and alteration

Define H=sum_w m_w a_w. Low witnesses m_w<s contribute at most sD², and high witnesses at most c times the second moment (2). Therefore

    H <= (3t+9ct²)D².

Let P_shared be the number of unordered pairs of different same-color arcs sharing at least one endpoint; P_all the number of all unordered pairs of different same-color arcs. In color w, same-tail pairs are at most (c-1)a_w/2, same-head pairs at most (m_w-1)a_w/2, head-to-tail pairs at most c a_w. This may overcount opposite arcs and is harmless. Hence

    P_shared <= (3c/2)D² + H/2 <= 6ct²D²,
    P_all <= sum a_w²/2 <= cH/2 <= 6c²t²D².     (5)

Both last inequalities use t>=2,c>=1.

Choose 2t independent uniform vertices in A. Orient every index pair from the lower to higher index. Mark four types of bad events:
* A pair repeats a value or its directed arc is missing. By (3),(4) its probability is at most (c+1+6t sqrt(D+1))/D.
* A pair has a real color equal to the vertex at a third index. Probability <=1/D by independence (the witness is never either endpoint).
* Two different pairs sharing an index, on three distinct sampled values, have equal real colors. Probability <=2P_shared/D³: each unordered arc pair has at most two assignments to the two oriented index pairs.
* Two disjoint pairs, on four distinct sampled values, have equal real colors. Probability <=2P_all/D^4 by the same assignment count.

Repeated values are already handled by the first type. There are fewer than 2t²,4t³,4t³,2t^4 possible events of the respective types (the third number is 3 C(2t,3), the fourth 3 C(2t,4)). By (5) the expectation is at most

    2t²(c+1+6t sqrt(D+1))/D + 4t³/D
      + 48ct^5/D + 24c²t^6/D^2.

Under D>=256ct^4, sqrt(D+1)<=(17/16)sqrt(D). The triangle term is at most 51t/64, and the shared collision term at most 12t/64. The remaining terms together are at most 1/(64t²)+1/(64t)+3/(8192t²)<t/64 for t>=2. Thus the expectation is strictly less than t. Choose an outcome with fewer than t bad events; delete one index from every bad event. At least t+1 distinct samples survive, with all arcs present and mutually distinct colors outside the surviving branches. All colors differ from x. Select any t survivors to obtain R_t centered at x, contradiction.

For the local minimum-degree corollary, if D<=delta_x then c=1; otherwise c<=2D/delta_x, so delta_x>=512t^4 yields D>=256ct^4.

If G is triangle-free, b_y=0 and no witness belongs to A. Use s=t instead of 3t in the Hall moment, so H<=(t+ct²)D². Then P_shared<=2ct²D² and P_all<=c²t²D². Omit internal-color events. The resulting expectation is at most 4t²c/D+16ct^5/D+4c²t^6/D²<t under D>=64ct^4. This proof uses only triangle-freeness, not a global bipartition.

### Limits

The new quartic result is a separate analytic companion, awaiting independent review. It does not assert centering at the original sharp low minimum degree t, nor solve the full hypercube-subgraph classification. The moment argument explicitly handles internal witnesses before applying Hall; skipping that step would be invalid in a graph with triangles. All probability bounds are exact symbolic inequalities, not simulations.

## 3. Source and priority gate

Original: Linyuan Lu, *Topological Clique Exclusion in Positively Curved Graphs*, [arXiv:2611.33694v1](https://arxiv.org/abs/2611.33694), dated November 26, 2026. Accessed 2026-12-04. Indexed primary [p.3 Remark 1.4](https://arxiv.cnoctave.top/pdf/2611.33694#page=3) explicitly asks for a polynomial short-topological-exclusion bound; [p.12 §7](https://arxiv.cnoctave.top/pdf/2611.33694#page=12) lists the minimum degrees t for full 1-subdivision and t-1 for short subdivision and identifies polynomial dependence for both as unresolved. The proof above establishes both and is stronger in its local assumptions. Direct PDF and screenshot access failed; indexed primary text supplies the exact scope. Scoped current title/arXiv ID and polynomial-bound searches returned the original and its mirrors, with no located intervening resolution. Together with distinct B48's dated favorable priority check, bounded source and novelty gate passes, not a claim of exhaustive priority or journal peer review.

Count one original family for the two overlapping polynomial-dependence clauses, distinct from Lu's later arXiv:2612.03256 cube-exclusion conjectures. Do not separately count the new centered quartic theorem, lower bounds, or still-open order and classification questions.
