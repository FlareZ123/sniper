# Avoidability of parallel directed paths of lengths p+2 and 2, for prime p

Agent 46, 2026-12-02. Candidate partial theorem toward Christoph–Janzer–Petrova–Steiner arXiv:2510.11311v1, Conjecture 6.1. Uses [recursive return partitions](recursive-return-partition-agent46.md), the source's typed thinning (Theorem 2.2 and Lemma 4.2), and a rich/poor refinement of the probabilistic ordering method in the source's Lemma 4.5. Independent review and external novelty pending.

For every prime p>=2, the orientation of C_(p+4) consisting of two internally disjoint directed paths of lengths p+2 and 2 from a common source to a common sink is avoidable. The p=3 case adds one of the two remaining classes of C7, namely two adjacent minority arcs. Together with the preceding results this covers 114/128 labelled C7 orientation words. Only the mixed two-source/two-sink class (14 words) remains.

## Local thinning lemma

Fix p>=2 and target k>=100, and put B'=16 k^(p+2), D=k^(6p+12). Suppose G has a partition P with:
* vertices sharing an outneighbor belong to the same part;
* there is no directed walk of length p with both endpoints in one part.

Let U be a vertex subset with no positive directed walk of length <p having both endpoints in U. Assume every vertex of G has outdegree at least D. Then there is a spanning subdigraph of minimum outdegree k containing no parallel-path configuration with source s and the vertex c at distance p on the long path both in U. We do not require any bound on the number of parts of P.

The configuration in question has long path s->a -> ... -> c -> d -> z of length p+2 and short path s->w->z of length 2. The portion a->...->c has length p-1. The short-return hypothesis forces its internal vertices outside U, as well as a,d,w. All vertices in the copy are distinct except the common source and sink. P(d)=P(w) since d,w share z.

### Rich and poor vertices

First trim vertices outside U to exactly k outgoing arcs. Trim each vertex of U to D arcs. Call a vertex s in U rich if its retained outneighborhood includes at least k vertices of some P-part; otherwise call it poor. At each rich vertex keep exactly k outgoing arcs into one such part. A rich vertex cannot be a source of the configuration: P(a)=P(w)=P(d), but the long path gives a length-p walk a->...->c->d, contradiction. A rich vertex may still be c. Its arcs are now fixed. Every poor vertex has fewer than k neighbors in any P-part, and still has degree D.

### Ordering and random sampling

For poor s,c let m_sc count neighbors a of s for which there is a directed walk of length p-1 from a to c through nonterminal vertices outside U, in the graph with outside arcs fixed. No such a leads back to s, because a walk of length p from s to itself violates P's second condition. For each s, sum_c m_sc <= D k^(p-1) since all steps following the first have fixed outdegree k. The auxiliary directed weighted graph with weights m_sc has a vertex order such that at every c,

    sum_(s earlier than c) m_sc <= 2 D k^(p-1).

Indeed any induced subgraph has sum of weights <= D k^(p-1) times its number of vertices, hence some vertex has total weighted degree <=2D k^(p-1). Remove this vertex and place it last, recursively. This bounds earlier incoming weight.

Independently retain each outgoing arc of each poor vertex with probability q=B'/D. The sampled degree has mean B'. For a poor c, condition on its sampled outneighbor set N_c, with |N_c|<=2B'. An earlier poor s is dangerous for c if its sample contains both a neighbor a counted by m_sc and a neighbor w in one of the parts represented in N_c. The two sets of eligible neighbors of s are disjoint: if a reaches c in p-1 steps and c->d for d in N_c, then P(a)!=P(d) by the length-p return prohibition. Moreover the second set contains at most 2B' k vertices since s is poor. Independence of arc sampling on these disjoint sets and the union bound give conditional probability at most

    (m_sc q)(2B' k q).

Events for distinct earlier s are conditionally independent since they involve distinct sampling blocks. Thus the mean number of dangerous earlier sources is at most

    mu = 4 D k^p B' q^2 = 4 k^p (B')^3 / D
       = 16384 k^(-2p-6) <= k^(-2p-3)

for k>=100. The probability of at least k dangerous sources is at most mu^k/k! <= mu^k, by summing products over k-element subsets. A Chernoff bound gives degree outside [B'/2,2B'] probability at most 2 exp(-B'/12).

Define the bad event at c to be a degree outside that interval or at least k dangerous earlier sources. Its probability is <= 2 exp(-B'/12)+k^(-(2p+3)k). Its variable blocks consist of c and earlier sources s with m_sc>0, at most 1+2Dk^(p-1) blocks. Each block occurs in at most 1+Dk^(p-1) bad events (using the outgoing weight bound and integer weights). Therefore the dependency degree plus one is at most

    (1+2Dk^(p-1))(1+Dk^(p-1)) <= 6 k^(14p+22).

The displayed probability times e times this bound is <1 for all p>=2,k>=100. For instance 2 exp(-B'/12) <= k^(-(2p+3)k) follows from B'=16k^(p+2), and (2p+3)k >14p+22+3. The symmetric local lemma yields a sample with every poor degree between B'/2 and 2B' and fewer than k dangerous earlier sources per poor c.

### Sequential choice of final arcs

Process poor vertices in the above order, with all rich choices already fixed. At current c, rule out its role as internal vertex for all earlier poor sources s. Only dangerous s can participate: a completed copy would require an a reaching c in p-1 steps and w with P(w)=P(d) for some retained d in N_c. For each of fewer than k dangerous s, remove from c's candidates every neighbor whose P-part occurs among the final k neighbors of s. Poor multiplicity bounds each removal by k^2, so fewer than k^3 candidates are lost.

Now view the current vertex as source s. On its remaining outneighbors form a directed conflict graph: a points to w when there is a length-(p-1) walk a->...->c through fixed outside vertices to a previously processed poor c or rich c, and c has a final neighbor d with P(d)=P(w). There are at most k^(p-1) such c for each a, k neighbors d for each c, and fewer than k candidates w per part. Hence directed outdegree <= k^(p+1). The underlying simple conflict graph has average degree <=2k^(p+1) and has an independent set of size >= N/(2k^(p+1)+1) (Turán's bound). Here N>=B'/2-k^3>=k(2k^(p+1)+1) for p>=2,k>=100. Keep exactly k independent neighbors.

There can be no resulting configuration. If its source is rich, already excluded. If its source is poor and c rich or earlier poor, excluded by the source's conflict-independent choice. If c later poor, excluded by c's removal of neighbors in the earlier source's selected parts. All vertices have degree k, proving the local lemma.

## From the local lemma to arbitrary hosts

Use the return partition theorem with b=p to get P while retaining an arbitrarily high prescribed minimum outdegree. Use the source's Theorem 2.2 and its Lemma 4.2 to thin to a proper 3-coloring with typed walk windows of length L=2p+1, still at any desired minimum outdegree. Write c_i(x) for the common color of length-i endpoints from x, including c_0(x) as its own color. Then c_i(x) differs from c_(i+1)(x) and for an x->y walk of length ell, c_(i+ell)(x)=c_i(y) whenever both indices are available. These follow from positive minimum outdegree and the typed property.

For a proposed parallel-path copy, s and c have a common length-2 descendant z. Therefore c_i(s)=c_i(c) for 2<=i<=L, by extending a walk from z. Since there is also a length-p walk s->...->c, the common word (c_2,...,c_(2p+1)) consists of two repeats of a length-p word. Its consecutive cyclic colors differ, so for prime p its primitive period is p.

Consider the at most 3^(2p) classes U of vertices with such repeated words of primitive period p. The source and c belong to the same U. No walk of length ell in [1,p-1] has both endpoints in U: the shift identity c_(i+ell)(x)=c_i(y) for i=2,...,p+1 forces the cyclic length-p word to be invariant under rotation by ell, contradiction. Thus every such class satisfies the short-return hypothesis.

Apply the local lemma once per class U, starting with degree large enough for these finitely many steps (iterate D(k) backwards, with k>=100, to achieve any prescribed final degree). The partition P, the typed windows and the short-return hypotheses persist under deletions with positive outdegree. Every potential copy has its s,c in a processed U and hence is excluded. This proves avoidability.

## Scope

For C7, two adjacent minority arcs are precisely this p=3 orientation. Seven cyclic shifts and both directions give 14 additional words. The previous co-parent return partition plus gcd-one and directed cases covered 100; now 114 are covered. The mixed class with runs 2,1,3,1 is not settled by this argument: an inverse co-parent step can have unbounded branching, unlike the bounded forward reachability counted by m_sc. Composite p also requires a replacement for the primitive-period reduction. Novelty is provisional, and no new original-problem count is recorded.
