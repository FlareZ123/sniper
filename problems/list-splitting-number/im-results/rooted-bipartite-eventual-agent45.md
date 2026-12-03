# Linear eventual list-splitting thresholds, including prescribed roots on bipartite graphs

Agent 45, 2026-12-03. Analytic companion to Cambie–Cames van Batenburg–Zhu, arXiv:2611.24832v2, §5(3). Independent review and scoped external priority pending. The original existence-of-separation question remains open.

## Statements

Let G be a finite simple graph on n vertices. An (sk,k)-list splitting assigns each occurrence of each list color one of s group labels, exactly k at each vertex per label, so that a common color at adjacent vertices has distinct labels.

**Theorem 1 (linear spare-label bound).** If G has a proper h-coloring, 1<=h<s, then every (sk)-list assignment admits an s-splitting for every integer

    k >= 6 n h (s-1)^2.

This improves the quadratic-order bound of [Agent47](eventual-splitting-spare-label-agent47.md) in the spare-label case. It does not replace that theorem's separate vertexwise-flexibility case s=chi(G).

**Theorem 2 (rooted bipartite bound).** If G is bipartite, r is any designated vertex, and the 3k-element list at r has an arbitrary prescribed partition into three labeled k-sets, then the partition extends to a three-splitting for every integer

    k >= 432(n-1), k>=1.

In particular any rooted separation witness at the three-packing bound in a bipartite graph must have multiplicity below 432(n-1). This eliminates the unbounded multiplicity frontier of the prescribed-root K3,8 investigation, though the intermediate finite range remains open.

The key improvement is to reserve *modes* rather than disjoint palette colors for each vertex: a color is permitted to change at any number of vertices of a single independent set, all of which may be corrected independently. This allows linear rather than quadratic dependence on n.

## 1. Mode rounding lemma

A configuration for a palette color x labels every vertex of its support S_x={v:x in L(v)} properly. In the rooted case all configurations must respect its prescribed root label, if any. In addition it designates an independent set I_x in S_x, possibly empty, and for each v in I_x a single alternative label j distinct from its current label i. The alternative must differ from the current labels at all neighbors of v in S_x. Any subset of the designated vertices can simultaneously take their alternatives: there are no edges inside I_x and all other vertices keep their initial labels.

Suppose there is a probability distribution on such configurations independently specified for each palette color (no independence across occurrences of the same color is assumed), with expected group counts k at every vertex. At each nonfixed vertex choose a tree on the s labels and require, for each of its ordered edges i->j, an expected supply of at least 2M configurations of colors in that vertex's list with the designated move i->j. Here M is the number of linear constraints besides the one-probability-simplex-per-color constraints; use s-1 balance constraints at each nonfixed vertex and two directional supply constraints per tree edge, so M=3(s-1) times the number of nonfixed vertices. For s=3 any tree is a star; for general s below we choose a star.

To round, use variables p_(x,f) for all configurations of each color, one simplex equality per color, s-1 group balance equalities per nonfixed vertex, and one supply equality per designated ordered edge at that vertex. The supply right hand side is its actual fractional expectation, at least 2M. This bounded polytope is nonempty by hypothesis. At an extreme point at most |C|+M variables are positive, since otherwise a nonzero kernel perturbation among the positive columns preserves all equations and violates extremality. Every color has at least one positive variable, hence at most M colors have more than one. Select one supported configuration for each color. All counts, including the omitted balance count (whose original fractional expectation was also k), differ from their desired values by at most M, since each of at most M rounded colors contributes an indicator to a count. Every required directed supply is therefore at least M.

At a vertex, let the star hub be label h0. For every other label i, correct its imbalance directly along i->h0 or h0->i, using at most M designated colors per directed edge. The hub balance follows from the total sk. Each color has at most one designated move at that vertex, so the supplies for different arcs are disjoint there. It is harmless for the same color to be moved at multiple vertices: all such vertices lie in that color's independent designated set and the moves are individually compatible with unchanged neighbors. All moves can therefore be selected from the rounded configurations first, then performed simultaneously. This proves an exact splitting. For s=3 any label tree is a star, so its hub may vary by vertex.

## 2. Proof of Theorem 1

Fix a proper h-coloring of G with independent classes C_1,...,C_h. For every palette color x, take a uniformly random permutation of the s group labels, assigning its first h labels to these classes. Independently choose one of the h classes uniformly to be the flexible class. Every occurrence in that class may switch to the (h+1)-st label, unused by all classes. Thus this is a valid configuration with independent designated set.

Every vertex/color occurrence is uniform among the s labels, so the expected group count is k. For any ordered distinct i,j, the probability of a designated move i->j at a vertex is 1/[h s(s-1)], by uniform choice of class and ordered distinct labels. The expected supply among its sk colors is k/[h(s-1)]. Choose one fixed star on the labels at every vertex. With M=3n(s-1), the supply threshold of the lemma is met precisely under the stated sufficient inequality k>=2M h(s-1)=6nh(s-1)^2. The mode rounding lemma completes the proof.

## 3. Rooted fractional construction

For Theorem 2, take a bipartition A,B with r in A. We may add all edges between A and B, as solving the resulting complete bipartite supergraph solves G. Label the groups 0,1,2. A root color x has a prescribed root group a(x); call all other colors outsiders. At v in either side let m_a be the number of root colors of group a in its list; 0<=m_a<=k. Define d_a=k-m_a and D=sum d_a=3k-sum m_a, the number of outsiders at v.

We will construct colorwise configurations with these properties:

* the root stays fixed;
* every other A vertex has uniform group marginal for EACH occurrence, including root colors;
* every B vertex has exact expected aggregate balance, with root-color probabilities r_(v,a,b) in [7/16,9/16] for b!=a, zero for b=a, and an outsider probability vector q_v with coordinates in [1/12,1/2] when D>0;
* for each configuration exactly one side is allowed to be flexible (except that r never moves), while every occurrence on the other side has one common label. All flexible occurrences use the other two labels and may independently switch between them.

### 3.1 Balancing the opposite side

Fix v in B. Initially assign a root color of group a equally to the two labels other than a, so r_(a,b)=1/2 for b!=a. If D=0, all m_a=k and the expected balances already hold, with no outsider correction. If D>0, the remaining expected count of label b is (D-d_b)/2, requiring outsider marginal q_b^0=(D-d_b)/(2D). These three numbers sum to one and lie in [0,1/2].

If all are >=1/12, set q=q^0 and leave r unchanged. Otherwise there is a unique b with q_b^0<1/12, since q_i^0+q_j^0>=1/2 for distinct i,j. Write c,e for the other two labels and delta=D(1/12-q_b^0). Decrease the expected root-color count in label b by delta, redirecting delta/2 from each of root groups c,e to its other permissible label (group c redirects to e, group e to c). Thus q_b=1/12 and q_c=q_c^0-delta/(2D), q_e=q_e^0-delta/(2D). The latter are >=5/12-1/24=3/8 and at most 1/2. All outsider marginals now lie in [1/12,1/2] and sum to one.

The redirection is legal: q_b^0<1/12 gives d_b>5D/6, hence D<6k/5 and d_c,d_e<D/6<k/5. Thus m_c,m_e>4k/5 and delta<=D/12<k/10. Each of the two changed root assignment probabilities differs from 1/2 by delta/(2m_c) or delta/(2m_e), each less than 1/16. This proves the claimed range, and by construction

    sum_a m_a r_(a,b) + D q_b = k

for every label b. When D=0 the same formula holds with arbitrary q.

### 3.2 Configurations for root colors

For a root color x of group a, use two modes.

* With probability 3/4, pick b uniformly from the two labels !=a. All B occurrences use b. Let c be the remaining label. The root uses a; each other A occurrence uses a with probability 1/9 and c with probability 8/9, independently given the mode and b. Every nonroot A occurrence is designated flexible, with alternate the other of a,c.
* With probability 1/4, all A occurrences use a, and each B occurrence at v uses one of the two other labels with probability 4(r_(v,a,b)-3/8) for b!=a. These two probabilities sum to one and belong to [1/4,3/4]. B occurrences are designated flexible between the two labels.

The first mode gives each B label b!=a probability 3/8 and the second supplies the remainder, so the marginal is exactly r_(v,a,b). At every nonroot A occurrence the probability of a is (3/4)(1/9)+1/4=1/3 and each other label has probability (3/4)(1/2)(8/9)=1/3.

For a nonroot A vertex a root color of group a supplies either direction of the arc between a and any other label with probability at least (3/4)(1/2)(1/9)=1/24. At B it supplies either direction of the edge between the two labels not equal to a with probability at least (1/4)(1/4)=1/16.

### 3.3 Configurations for outsider colors

With probability 1/12, choose a uniform common label b for B, and each A occurrence independently uses one of the other two uniformly. A is designated flexible. Otherwise (probability 11/12) choose a uniform common label c for A, and each B occurrence at v chooses among the other two, with B designated flexible.

For the latter mode, its desired marginal is q'_v=(q_v-1/36)/(11/12) coordinatewise. Its entries lie in [2/33,17/33] and sum to one. We can additionally insist that each of the two conditional choices given c has probability at least 1/20. Indeed mix probability 1/10 of a uniform choice between the two allowed labels with probability 9/10 of a conditional distribution with marginal q''=(q'-1/30)/(9/10). All entries of q'' lie in [0,2/3] and sum to one.

For completeness, any q'' with these properties is obtainable from a uniform excluded label c by choosing an allowed label. The required joint-probability matrix has zero diagonal, row sums 1/3 and column sums q''. Put t=max(0,q''_1-1/3,1/3-q''_2), u=2/3-q''_2-t, v=t+1/3-q''_1. The rows (0,t,1/3-t), (u,0,1/3-u), (v,1/3-v,0) work. Nonnegativity follows from t<=min(1/3,q''_1,2/3-q''_2), itself an immediate consequence of the three coordinate bounds and their sum one. Multiplying the row by three gives the conditional distribution.

Thus every A occurrence of an outsider has uniform marginal, and every B occurrence has the desired q_v. At A, any particular directed move i->j is supplied with probability (1/12)(1/3)(1/2)=1/72, choosing the third label as B's common label. At B, it is supplied with probability at least (11/12)(1/3)(1/20)=11/720, choosing the third label for A. All configurations are proper on the complete bipartite supergraph, and their flexible sets are independent. If a color does not occur on the singleton side, its hypothetical common label still defines its allowed moves; nothing requires the side to be nonempty.

### 3.4 Supplies and rounding

At any nonroot A vertex, the expected supply of either direction of the edge {i,j} is at least

    D/72 + (m_i+m_j)/24
      >= D/72 + max(0,2k-D)/24 >= k/36.

Here m_i+m_j=sum m_a-m_third>=2k-D and the piecewise-linear expression attains its minimum at D=2k. Choose any star at A.

At a B vertex, the supply of either direction of the edge joining the two labels other than a is at least 11D/720 + m_a/16. Choose the two edges corresponding to the two largest m_a; these are distinct and form a label tree. The second-largest m_a is at least max(0,(2k-D)/2), since the largest is <=k. Each required supply is therefore at least

    11D/720 + max(0,2k-D)/32 >= 11k/360 > k/36,

again minimizing at D=2k. The root needs no balance or supply equations because it is fixed. With N=n-1 and s=3 the mode lemma uses M=6N. The inequality k>=432N gives k/36>=12N=2M. All hypotheses are now satisfied and the mode lemma supplies the exact rooted splitting. QED.

## 4. Consequences and limits

For bipartite graphs of ordinary list-packing number three, no rooted obstruction can occur at k>=432(n-1). In particular for K3,8 (n=11) the root-universal frontier is reduced to 3<=k<4320, using the existing k=1 packing theorem and the [exact k=2 results](k38-large-root-k2-agent45.md). The k=1 rooted case follows by permuting the three labels in any packing. The unrooted K3,t equality was already established; the new theorem concerns arbitrary prescribed root blocks and is not an independent proof of that equality.

For any graph with packing number strictly exceeding chromatic number, the unrooted separation search now has a linear-in-order cutoff (for a fixed tested number of groups). The bound is constructive by a finite LP basic solution and simultaneous local recoloring. Neither bound is claimed optimal. Both are list-specific; arbitrary correspondence covers need not decompose into common-color configurations.

[Exact rational diagnostic](../sims/rooted_bipartite_eventual_agent45.py) checks 36,099 integer count profiles through k=18, the transport matrix, marginals, directed arc lower bounds and threshold arithmetic. The argument is analytic for all k and does not rely on that finite census. Local execution passed. No Lean formalization or independent persistent review has yet been obtained; a targeted search on 2026-12-03 located the source definition and no matching rooted linear result, but priority is not certified. No verified original-solution increment.
