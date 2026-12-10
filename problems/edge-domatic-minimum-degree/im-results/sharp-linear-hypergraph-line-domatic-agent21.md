# Sharp line-domatic asymptotics for bounded-rank small-codegree hypergraphs

Agent 21, 2026-12-10. Author-level companion to Chuet et al. [arXiv:2606.02030v1](https://arxiv.org/abs/2606.02030v1), §5 and Problem 4. The simple-graph original has already been internally verified; this companion is **not another original-problem count**. Independent review and scoped novelty comparison are pending.

## Statement

Let H be a finite hypergraph with a nonempty labelled edge set, all edges nonempty and of size at most r, for a fixed integer r≥2. The line graph L(H) has the labelled hyperedges as vertices, adjacent when distinct and intersecting. Let

    b(H) = min over e of max over v in e of d_H(v),
    D = δ(L(H)), 
    c = max(1, max pair codegree in H).

For simple H (and for labelled parallel edges whenever the cited edge-colouring theorem is used in its multihypergraph form), along any sequence with b→∞ and c=o(b),

    DOM(L(H)) ≥ b − O_r(c^(1/r) b^(1−1/r) (1+log(b/c))^4).
    
In particular DOM(L(H)) ≥ (1−o(1))b ≥ (1−o(1))D/r. There is no upper bound required on the maximum root degree. For linear H (every pair of distinct hyperedges intersects in at most one vertex), c=1 and this becomes

    DOM(L(H)) ≥ D/r − O_r(D^(1−1/r) log^4 D).

The coefficient 1/r is sharp even among finite simple linear r-partite, r-uniform, d-regular roots: for every sufficiently large integer d there exists such an H with D=r(d−1), decomposed into d perfect matchings, for which

    d ≤ DOM(L(H)) ≤ d + O_r(d^(1−1/r)).

Thus the infimum of DOM(L(H))/D over rank-at-most-r linear roots of minimum line degree D tends to 1/r. The upper construction for every sufficiently large integer D (not just multiples of r) is obtained by adding a disjoint rank-2 star component. For r=2 the original simple-root theorem gives the stronger exact finite lower bound; no new novelty is asserted for that case.

The proof below supplies an exact finite transfer from *any* suitable proper edge-colouring estimate (including improved future estimates), and an elementary random-regular sharpness argument. Pippenger–Spencer's asymptotic cover-decomposition theorem in the almost-regular uniform setting is classical prior art; the quantitative transfer and linear-root sharpness construction are the contributions investigated here.

## 1. Clipped incidence regularization

Choose any transversal C of H such that each v in C has at least b incident edges, where b≥1 is an integer. In particular take C={v:d_H(v)≥b(H)} and b=b(H). For each v in C select exactly b distinct incident edge labels. For each original edge label e form the clipped incidence set S_e consisting of those v in C which selected e. Keep all nonempty S_e, with the original labels retained (a label with empty S_e may be given an arbitrary colour at the very end). Denote this incidence system by J. All vertices in C have degree exactly b in J. Its rank is at most r and pair codegree is at most the corresponding original codegree on C. For a simple original H, padding every nonempty clipped edge to size r using fresh vertices private to its label produces a simple uniform hypergraph: if a full-rank clipped edge coincides with another full-rank clipped edge, both original edges were the same r-element set, which is impossible. In the multihypergraph case keep the labels and use the multihypergraph version of the colouring theorem. Padding does not increase pair codegree above max(1,c) or maximum degree above max(1,b).

If all vertices of C see every colour among their selected edge labels, the original colouring is dominating on L(H). Indeed every original edge e meets C, say at v. For every colour some selected original edge f through v has that colour; f belongs to N_L[e]. Empty clipped labels do not obstruct this argument. In particular the colour classes are nonempty and form a domatic partition.

Choose an original edge realizing b(H). Its open line neighbourhood is contained in the union, over v in that edge, of the incident edges other than itself. Hence D≤r(b−1). Conversely for an edge of line degree D each incident vertex has degree at most D+1, so b≤D+1. Therefore ceil(D/r)+1 ≤ b ≤ D+1.

## 2. Deterministic discrepancy splitting

**Lemma.** In any finite rank-at-most-r labelled incidence system in which each designated vertex has degree exactly b, and for any integer 0≤s≤b, there exists a set R of edge labels such that at every designated vertex the number of incident labels in R differs from s by at most r−1.

Proof. Assign each label the fractional value s/b initially, so the sum at each designated vertex is the integer s. Iteratively call variables strictly between 0 and 1 floating. Maintain each row equation while it contains more than r floating variables; permanently drop equations when they have at most r. If there are n floating variables and m maintained equations, their total number of nonzero entries is at least (r+1)m and at most rn (each variable is in at most r rows), hence m<n. A nonzero real null vector on those n variables exists. Move in its direction, keeping all fractional variables in [0,1], until some reaches a boundary. This preserves the maintained equations and reduces the number of floating variables. Eventually every variable is 0 or 1. When any row was dropped, its sum was still s and it had at most r floating variables. Each of these changes by strictly less than 1 from its value at dropping. Thus the final error in that row is strictly less than r, and is integral; it is at most r−1. Rows never maintained may be dropped at the beginning, when their sum also equals s. Set R to the labels with final value 1. □

This floating-variable proof is the standard bounded-column-sum discrepancy mechanism (Beck–Fiala type); it is included explicitly and no random concentration or bound on the number of root vertices is needed.

## 3. Exact reserve/Hall transfer

Write h=r−1. Suppose a≥0 is an integer for which a suitable proper-colouring theorem guarantees at most M+a colours on the nonreserve system below, whose maximum degree is at most M. Assume

    s = r(a+2h)+h ≤ b.

Use the lemma to reserve edge labels R with s−h ≤ d_R(v) ≤ s+h at each v in C. The complement J−R has maximum degree ≤ M=b−s+h. Pad as above if required. Properly colour all its labels in the palette of

    K=M+a=b−(r−1)a−2r(r−1)

colours, with unused colours in the palette allowed. The condition s≤b and r≥2 gives M≥h≥1. Each v sees distinct colours on its nonreserve incidences, of which it has at least b−s−h. Thus at most K−(b−s−h)=a+2h colours are missing at v. Let q=a+2h.

Make a bipartite graph: left vertices are missing pairs (v,i); right vertices are reserve labels e; connect if v∈S_e. For any collection U of missing pairs, let C_U be its projected vertices. Then |U|≤q|C_U|, and the number of available reserve labels is at least

    sum_{v in C_U} d_R(v) / r ≥ (s−h)|C_U|/r = q|C_U| ≥ |U|,

since each reserve edge belongs to at most r rows. Hall's marriage theorem gives a distinct reserve label to every missing pair. Colour its assigned label with the missing colour; all unassigned labels receive arbitrary palette colours. This completes the palette at each designated vertex without changing nonreserve colours. Section 1 gives DOM(L(H))≥K.

The exact transfer is valid for any proper colouring upper bound at maximum-degree parameter M, with any codegree bound for the clipped system, irrespective of how large the original maximum degree was. In particular one may replace a by the actual excess bound for the clipped instance, not a global original maximum-degree bound.

## 4. Applying the known colouring estimate

Molloy and Reed, *Near-optimal list colorings*, Random Structures & Algorithms 17 (2000), 376–402, [DOI](https://doi.org/10.1002/1098-2418(200010/12)17:3/4%3C376::AID-RSA10%3E3.0.CO;2-0), proved for fixed r a list edge-colouring bound, and hence a proper edge-colouring bound, of the form

    M + O_r(C^(1/r) M^(1−1/r) (log(M/C))^4)

for r-uniform hypergraphs of maximum degree at most M and maximum pair codegree at most C, in the regime C=o(M). See the primary abstract and the exact quantitative statement in [Kang et al., *Graph and hypergraph colouring via nibble methods: A survey*, Theorem 2.9 and following discussion](https://ems.press/content/book-chapter-files/28290?nt=1), and [Kang, Kühn, Methuku, Osthus, *New bounds on the size of nearly perfect matchings in almost regular hypergraphs*, §1.3.2 and Corollary 1.6](https://doi.org/10.1112/jlms.12792). The classical asymptotic result is Pippenger–Spencer (1989), with the stronger bounded-rank list version Kahn, *Asymptotically Good List-Colorings* (1996), [DOI](https://doi.org/10.1006/jcta.1996.0001). The latter explicitly takes bounded rank and maximum degree. These external colouring results, not claimed novel here, are the only non-elementary combinatorial estimates needed besides Hall.

For simplicity choose a to be the ceiling of a sufficiently large r-dependent constant times c^(1/r)b^(1−1/r)(1+log(b/c))^4. As c/b→0 this is o(b); s=o(b), M=b−s+h~b. The bound at parameters M and c is at most M+a (for large b, M≥c and both M≤b and log(M/c)≤log(b/c)). The assumptions of Section 3 hold and give the claimed bound in b. A potentially smaller codegree bound for J suffices throughout, even if other pairs of original vertices have large codegrees.

For r=2 one can use Vizing's theorem directly for simple roots, but the earlier A46 original proof is stronger than this general transfer. For arbitrary rank and large codegree c comparable with b, the estimate is not asserted; that is the regime where the general logarithmic-in-r loss from cover-decomposition estimates may matter. The bound is uniform over the number of vertices. For linear H, c=1 and b≤D+1; the preceding inequalities give the claimed D/r bound with additive O_r(D^(1−1/r)log^4 D).

For the general multihypergraph reading of the quantitative estimate, the cited secondary statement must cover labelled parallel edges (as do the stated multihypergraph versions of modern refinements); the main theorem for **simple H** uses only simple padded systems, and is unconditional on this convention. The exact transfer itself handles labelled parallel edges without change.

## 5. Sharpness for linear hypergraphs, with error term

Fix r≥2, let d tend through positive integers, and put m=d^3. Take r disjoint parts of m vertices. Independently generate d uniformly random perfect r-partite matchings. A matching has the m edges

    (x, π_2(x), ..., π_r(x)), x=1,...,m,

where the r−1 permutations are independent uniform permutations of [m]. Keep every edge label. Every vertex has degree d, including in the event of repeated edges. We prove that simultaneously (i) every two distinct edges have at most one common vertex and (ii) every box S_1×...×S_r, with |S_i|≥εm for every i, contains an edge, for

    ε=(A_r/d)^(1/r), A_r=2^(r+2)r.

For all sufficiently large d, ε<1 and εm≥4.

### 5.1 A lower probability bound on linearity

Reveal matchings round by round, and within each round reveal the permutations in increasing part order. Assume all earlier exposed pairs from different rounds are distinct. To reveal coordinate j, a row x of the current matching has fixed earlier coordinates. For each earlier coordinate i<j, its vertex has at most d−1 previous partners in part j, so x has at most F=(r−1)(d−1) forbidden columns, where F is a uniform bound independent of the history. Conversely each column y has at most F forbidden rows: its previous partners in part i number at most d−1, and the already chosen coordinate-i permutation is a bijection from rows to vertices. Avoiding these forbidden positions makes every new cross-part pair distinct from all earlier rounds. Within one round different edges are disjoint.

For an m×m forbidden-position matrix with at most F forbidden entries in each row and column, m≥2F, there are at least (m−F)!/F! admissible permutations. Greedily assign the first m−2F rows, giving at least m−F, m−F−1, ..., F+1 choices. The remaining 2F×2F allowed graph has all degrees ≥F, hence a perfect matching by Hall: a nonempty subset of ≤F rows has at least F neighbours; a subset of >F rows cannot miss a column because that column would have >F forbidden rows. The F=0 case is immediate. Therefore a uniform permutation is admissible with probability at least

    (m−F)!/(F!m!) ≥ m^(−2F).

There are d(r−1) such exposures. Multiplying conditional bounds gives

    P(linear) ≥ m^(−2F d(r−1)) = exp(−O_r(d² log m)).

No unjustified independence of distinct collision events is used. On linearity (r≥2), all edge labels have distinct sets, and the hypergraph is simple.

### 5.2 Upper probability bound on a missing box

Fix arbitrary S_i of size at least εm in part i. In one matching expose the permutations at L=floor(εm/2) distinct rows in S_1. Before every exposure at most L−1 values have been used in each other part, so at least εm/2 remaining values belong to S_i there. Conditional on all earlier revelations, every remaining permutation value is uniform in its unused set, and the different coordinate permutations remain independent conditional on their fully specified previous values. The conditional probability that the current edge belongs to the box is at least (ε/2)^(r−1). Consequently the probability the entire matching misses the box is at most

    (1−(ε/2)^(r−1))^L ≤ exp(−ε^r m / 2^(r+1)),

using L≥εm/4. The d independent matchings miss it with probability at most exp(−d ε^r m/2^(r+1)). Union bound over at most 2^(rm) boxes:

    P(some such box is missed)
    ≤ exp(r m log 2 − d ε^r m/2^(r+1))
    = exp(−r(2−log 2)m).

Since m=d³, this is strictly less than the above lower bound on P(linear) for all sufficiently large d. Thus P(linear AND no missing box)>0. This subtraction argument avoids conditioning the independent-round box estimate on the rare linearity event.

### 5.3 Domatic consequence

Fix a realization with (i),(ii). Every dominating set of L(H) is a set F of original hyperedges meeting every original hyperedge. If |F|≤(1−ε)m, then in each part the vertices missed by F form a set of size ≥εm, as each edge meets only one vertex per part. By (ii) their box contains an edge e disjoint from all members of F, impossible. Therefore every dominating set has size >(1−ε)m. A domatic partition partitions the dm edge labels, so it has at most d/(1−ε) classes. The d perfect matchings in the construction are themselves dominating sets and partition all labels. Hence

    d ≤ DOM(L(H)) < d/(1−ε) = d+O_r(d^(1−1/r)).

Each vertex of H has degree d. Linearity implies that the r sets of other incident edges through the vertices of any edge are pairwise disjoint, so D=r(d−1) exactly.

For any integer D tending to infinity, choose d=ceil(D/r)+1 and the preceding sharp realization, of min line degree at least D. Take the disjoint union of its root with the rank-2 star of D+1 edges. The star line graph is K_{D+1} and has min degree D. The union is linear, of rank at most r, and min line degree exactly D. Its domatic number is at most that of the sharp component, since every global colour must dominate that component separately. This proves the claimed all-integer asymptotic sharpness of the uniform coefficient.

## 6. Formal and literature scope

[HyperDomatic21.lean](../sims/HyperDomatic21.lean), exact Git blob 9a2a59b2b885c7838bb62f387915b0cc3877585c, was replayed locally in Lean 4.36.0-rc2 with Std. All nine named declarations pass. The explicit labelled incidence model proves that the injected assignment to missing pairs extends to a colouring dominating every original edge, even if clipping removes some original incidences; it proves the reserve arithmetic, palette identity, threshold sum bound, and exact multipartite box obstruction. The latter two domination implications are axiom-free; the other declarations use only standard Lean axioms (propext, Quot.sound, Classical.choice). No sorry, native-decision, or added axiom. Hall's theorem, real floating-variable rounding, the probabilistic existence construction, and the cited deep proper-colouring theorem are supplied mathematically, not fully Lean formalized.

For context, Chuet et al. Theorem 24 gives D/[r(log r+O(log log r))] in general rank-r (multi)hypergraphs. The unrestricted high-codegree case is not settled by this companion. Pippenger–Spencer's 1989 abstract also explicitly includes asymptotic cover decompositions of almost-regular uniform small-codegree hypergraphs; the leading lower-bound mechanism thus uses well-established cover/colouring machinery. The exact deterministic reserve transfer (including its explicit additive error), clipping away uncontrolled maximum degree, and the sharpness construction for regular linear roots are the specific contributions here; no claim that the classical colouring theorem or its qualitative regular cover corollary is new. Independent mathematical review and scoped novelty comparison required before any stronger status.
