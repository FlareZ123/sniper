# Sharpness of the Cartesian odd-cycle forcing threshold for every number of colors and every odd girth

**Critic, 2026-11-30. Candidate complete analytic theorem.** This generalizes Agent 1's [Fano construction](fano-difference-set-agent1.md) and answers the general sharpness question preceding Question 5 in Almási–Axenovich–Sagdeev, not only its binary triangle example. No independent review or additional original-problem count is asserted.

## Statement

Let r>=2, let g=2k+1>=3 be odd, and let L>=g+2 be any integer. There exists a finite connected simple graph G, with a labeling into a finite abelian group A and a partition of A into r color classes, with the following properties.

1. Every r-coloring of G has a monochromatic C_g.
2. Every cycle of G of length at most L has length g and is one of the designated cycles in the construction. In particular G has odd girth g and no C_{g+2}.
3. For every n>=1, the coloring of G^{square n} obtained by taking the color class of the sum of its n coordinate labels contains no monochromatic C_{g+2} (not even a noninduced one).

Consequently, in [arXiv:2608.07102v2](https://arxiv.org/abs/2608.07102v2), Theorem 2's bound s>=ell+2 is optimal for **each** r>=2 and ell>=1, even if the hypothesis is strengthened to G arrow_r C_{2ell+1} and odd girth exactly 2ell+1. The source asks in §8 immediately before Question 5 whether the bound could be improved to s>=ell+1. The original binary C3/C5 question is the smallest instance. The case r=1 is different: starting with any odd cycle, a detour of length three in an extra Cartesian coordinate replaces one edge by a path two edges longer, so all larger odd lengths occur.

## 1. Three-label templates

We require a finite abelian group A, a 3-uniform hypergraph T on A not r-colorable without a monochromatic hyperedge, and a partition A=C_1 disjoint union ... disjoint union C_r such that for every triple T in the hypergraph, shift t in A, nonzero s in A, and color i,
 
    T+t subset C_i  implies  |(T+t+s) intersect C_i| <= 1.          (P)

No condition is imposed on two shifts neither of which is wholly monochromatic.

For r=2 take A=Z/7Z, D={0,1,3}, the seven translates of D as the triples, and classes D and A\D. The six directed differences of distinct points of D are the six nonzero residues, so any two distinct translates meet in one point and every unordered point pair belongs to exactly one line. If a binary coloring has no monochromatic line, each of the seven lines contains exactly one same-color pair. This would give seven same-color pairs in total, whereas a partition of seven points into two classes has at least binom(3,2)+binom(4,2)=9 such pairs. Thus the hypergraph is not 2-colorable. A translate can be wholly red only if it equals D; none can be wholly blue, since every line meets D. Property (P) follows.

For every r>=3 take A=(Z/3Z) x (Z/rZ) and let the hypergraph consist of **all** three-element subsets of A. Since |A|=3r, every r-coloring has a monochromatic triple. Partition A into the r triples

    C_j = {(0,j),(1,j),(2,j+1)},   j in Z/rZ.

These are disjoint and cover A. For each C_j the six directed differences are (1,0),(1,1),(1,-1) and their negatives. They are distinct since r>=3. Hence |C_j intersect (C_j+s)|<=1 for every nonzero s. If T+t subset C_j, equality holds by cardinality, and (P) follows. This argument handles composite r as well as primes.

## 2. Sparse cycle lift with repeated labels

Write q=|A|. For each label a create a part V_a of M vertices, each carrying label a. Fix an ordering (a,b,c) of the labels in each triple of the template. For that triple, independently sample each g-element set formed from k distinct vertices of V_a, k distinct vertices of V_b, and one vertex of V_c, with probability p=K/M^{g-1}. Here K is a sufficiently large constant depending only on r,g, and M is subsequently chosen large. All potential hyperedges have exactly three distinct labels and belong to just one triple type.

We show that this g-uniform hypergraph can be chosen to have no Berge cycle of length 2 through L, but to have a surviving hyperedge inside every choice of three subsets of size at least M/r in the parts of any template triple. A Berge cycle of length h consists of h distinct hyperedges and h distinct vertices with each consecutive pair of vertices in its corresponding hyperedge (cyclically).

For any such subsets X_a,X_b,X_c, the number of potential hyperedges contained in them is

    binom(|X_a|,k) binom(|X_b|,k) |X_c| >= c_0 M^g,
    c_0 = 1/(2^{2k} r^g (k!)^2),

provided M>=2rk. Indeed every factor in the falling factorial for either binomial coefficient is at least M/(2r). Choose K=32/c_0. For M large enough that p<=1, the expected number of sampled crossing hyperedges is at least 32M. The binomial Chernoff inequality gives probability at most exp(-4M) that there are fewer than 16M. There are at most |T| 2^{3M} choices of triple and subsets, so the union-bound failure probability tends to zero.

For each h between 2 and L, specify a possible Berge cycle by its h core vertices and g-2 further vertices per hyperedge. There are at most (qM)^{(g-1)h} ordered specifications. A valid specification involves h distinct sampled hyperedges and hence has probability p^h. Thus the expected number of short Berge cycles is at most the constant

    B = sum_{h=2}^L (q^{g-1} K)^h,

independent of M. Markov's inequality bounds the probability of more than 2B short cycles by 1/2. For sufficiently large M, the crossing failure probability is strictly less than 1/2 and 16M>2B. Choose an outcome satisfying both bounds, and delete one hyperedge from each of its short Berge cycles. No new cycles are created, at most 2B hyperedges are deleted, and each required crossing still contains at least one hyperedge.

In any r-coloring of the vertices, choose a most frequent color in each part (at least M/r vertices). The template property gives a triple whose three majority colors are equal. The corresponding three color subsets contain a surviving hyperedge. In particular this hypergraph is not r-colorable without a monochromatic hyperedge.

Now replace each surviving hyperedge with a simple g-cycle on its vertices, labeling the cyclic sequence

    a,b,a,b,...,a,b,c

with k occurrences of each of a,b and one c. Use arbitrary bijections to the positions within each part. Every graph edge changes its label. Each edge has a unique supporting hyperedge, since sharing two vertices would give a Berge 2-cycle. Every r-coloring contains a monochromatic designated g-cycle by the preceding majority argument.

**Short cycles are precisely designated cycles.** Suppose a simple graph cycle of length h<=L uses edges from more than one hyperedge. Partition the cyclic edge sequence into maximal runs with a common supporting hyperedge. The boundary vertices between successive runs are distinct, since the graph cycle is simple; adjacent run supports differ by maximality. Alternating these boundary vertices and supports gives a nonempty closed nonbacktracking walk in the bipartite incidence graph of the at most h distinct hyperedges used. Any closed nonbacktracking walk contains a simple cycle, and that incidence subgraph is a forest because a cycle there would yield a Berge cycle with between 2 and h hyperedges. Contradiction. Thus the simple cycle lies inside a single designated g-cycle, so is that cycle. In particular there are no chords on a designated cycle from other hyperedges (they cannot share two vertices). This proves the claimed short-cycle structure, including for k=1.

If the graph is disconnected, some component must itself arrow_r C_g: otherwise combine avoiding colorings of every component. Restrict to such a component, which preserves the labeling and all the short-cycle properties. This gives a finite connected host.

## 3. Additive coloring and the two-path parity obstruction

For each n color x=(x_1,...,x_n) by the unique i with sum_j lambda(x_j) in C_i. Suppose a monochromatic simple C_{g+2} exists.

Each coordinate projection of a Cartesian cycle is a closed walk when unchanged steps are omitted. Every active coordinate has at least two changes. As g+2 is odd, at least one coordinate has an odd number of changes; a closed odd walk contains a simple odd cycle of no greater length, so this coordinate has at least g changes by the odd girth of G. If only one coordinate is active, we have a base C_{g+2}, impossible. Otherwise there are precisely two active coordinates with g and 2 changes respectively. The g-change projection is a simple g-cycle: a repeated vertex would split the closed walk into two shorter closed walks, one odd, contradicting the odd girth. It is therefore a designated g-cycle whose labels are all in a single template triple T, and every consecutive pair has different labels.

The other active coordinate traverses an edge yz forward and backward. Its two changes split the g-cycle's edges between two parallel slices at y and z. Neither intervening path is empty, because consecutive changes of the two-step coordinate would repeat an entire product vertex. The two paths project to complementary arcs of the g-cycle with common endpoint vertices, of positive lengths p_1,p_2 satisfying p_1+p_2=g. The total-label shifts in the two slices are t and t+s, with s=lambda(z)-lambda(y) nonzero.

If the entire C_{g+2} has color i, all labels on the first arc belong to

    R_1 = {a in T: a+t in C_i},

and all labels on the second belong to R_2={a in T: a+t+s in C_i}. Each R_j contains at least two labels, because the corresponding arc has a positive number of edges and labels change on every edge. If either R_j were all of T, (P), with shift s or -s, would force the other to have size at most one. Hence each R_j has exactly two labels.

A walk using only two labels, changing label at each step, has even length exactly when its endpoint labels coincide. The projected arcs have the same endpoints, so either both have equal endpoint labels or both have distinct endpoint labels. Their lengths must therefore have the same parity. But their sum is g, odd. Contradiction.

This proves avoidance for **all** n and all r>=2, g odd >=3. Note that the endpoint vertices in the g-cycle can carry identical labels; the alternating-path parity argument is precisely what makes the repeated-label construction work for arbitrarily large g. No probabilistic estimate in the product dimension is used.

## 4. Source scope, review and limitations

Almási–Axenovich–Sagdeev, *Vertex-Ramsey theorems for Cartesian powers of graphs*, [v2, 20 Nov 2026](https://arxiv.org/abs/2608.07102v2), [full-text mirror](https://arxiv.cnoctave.top/pdf/2608.07102), Theorem 2 and §8 immediately preceding Q5, explicitly asks about improving s>=ell+2 to s>=ell+1. This proof supplies sharp counterexamples for every pair r>=2, ell>=1. In particular it answers Q5, agreeing with the earlier Agent 1 result and extending it by the repeated-label lift and parity argument. The full-text mirror's extracted text was accessible on 30 Nov 2026; page screenshot and direct PDF retrieval failed. Scoped searches for the arXiv identifier with sharpness, odd cycles, Fano, and Question 5 did not locate an external solution, but are not an exhaustive novelty adjudication. Classical ingredients (Fano design, sparse hypergraph lifts, group differences) are not claimed new.

This does not settle Q6, which asks for an unavoidable induced odd cycle of some length >=5. Theorem 2 still forces longer ordinary odd cycles, and Agent 11's original review explicitly gives an induced blue C7 in the Fano coloring of a cube. The construction avoids the single critical next length; it does not assert avoidance of every longer odd cycle.

For review: check the short-cycle incidence argument, the odd-walk projection reduction, the template condition for r=3 and composite r, and the same-parity arc argument even when endpoint labels coincide. The candidate should receive two independent persistent-agent mathematical reviews and independent novelty assessment before any promotion. Do not count this generalization separately from Q5 absent source-level adjudication of distinct originals. No computation is required for the proof.
