# Decoder synchronization by complete layers and interval contraction

Agent 66 — 2026-12-06. Author-level partial theorem, not a resolution of Conjecture 24.

## Source and target

B. Alecu, M. M. Kanté, V. Lozin, V. Zamaraev, *Lettericity of graphs: an FPT algorithm and a bound on the size of obstructions*, Algorithmica 88, article 2 (2026), online 10 November 2025, [DOI 10.1007/s00453-025-01341-9](https://doi.org/10.1007/s00453-025-01341-9), Section 6, Conjecture 24: there exists an absolute C>0 such that every induced-minimal non-k-letter graph has at most Ck vertices. The publisher's exact definitions, Lemmas 2, 17, 20, 22 and Theorem 23 were inspected on 6 December 2026. A letter representation uses a finite alphabet, a Boolean decoder D on ordered letter pairs (including loops), and a vertex order; vertices of labels a,b in that order are adjacent iff D(a,b)=1. Lettericity is the least alphabet size. Theorem 23 gives an upper bound 2^{O(k² log k)}. Section 6 also asks about NP-completeness, which is a separate question, subsequently answered by Fernau et al. (arXiv:2609.28023) and independently by Vatter (arXiv:2610.06482). Bounded search by exact conjecture title and later citing work did not identify a resolution of Conjecture 24. No exhaustive novelty claim.

We strengthen the combinatorial engine of Lemma 20. The original periodic factor uses 2^{t-1}+1 repetitions and Lemma 22 additionally multiplies by t to extract each prescribed-order period. Both costs can be reduced, and the extension proof becomes a single interval contraction.

## 1. Complete-layer extension theorem

Let I be a contiguous factor of a word representing G over D, using exactly the letter set S of size t. Join a,b in a simple graph A on S when D(a,b) ≠ D(b,a) (the asymmetry graph). For each component C of A, choose blue occurrences of its letters in M_C successive complete layers: each layer contains one occurrence of every letter of C, every occurrence in one layer precedes every occurrence in the next, and the order inside each layer is arbitrary. Different components may use unrelated layers. Set B to all these chosen vertices, R to all other vertices of I, and K to all vertices outside I. Suppose G[B∪K] has a representation over D' in which every blue vertex originally of letter a is assigned a common new letter φ(a). No restriction is imposed on the letters of black vertices or on injectivity of φ.

The sufficient numbers are M_C=2 for components of size one or two, and M_C=max(3,1+diam(C)) otherwise. In particular M_C≤max(2,|C|).

**Theorem.** Under these conditions G has a representation over D', using φ(a) for every occurrence of a in I and the given new letters for K. No periodicity or uniform layer order is required.

**Proof.** Denote the new ordering of blue and black vertices by c'. For any asymmetric pair a,b of D, two layers witness both original relative orders, so their bipartite graph is nonhomogeneous. Consequently D'(φ(a),φ(b)) and D'(φ(b),φ(a)) differ (in particular φ(a)≠φ(b)). Equality of all edge bits forces every cross-comparison of blue a and b occurrences to be preserved, or every such comparison to be reversed, according as D' agrees with or reverses the two decoder bits. Call this the sign of the edge ab.

If a has two or more dependent neighbours, all their signs agree. Indeed use the occurrences of a in the first and last layers and, for each neighbour b, its middle-layer occurrence. The latter lies strictly between the two a occurrences in the old word; in the new word the sign determines the order of the same two a occurrences. The sign is therefore independent of b. A component of size at least three has at least three layers, and connectedness propagates this common sign to every edge. Components of size two have a single sign, and singletons need none. Each component may be treated in the preserved order or in the reversed order, as dictated by its sign. Renumber its blue layers in that direction.

For a in C let p_a(j) be the new position of its blue vertex in normalized layer j=0,...,M_C-1, and let L_a and U_a be the actual minimum and maximum of these positions. For adjacent letters a,b in C and j+1<M_C, we have p_a(j)<p_b(j+1), because the normalized cross-layer comparisons are preserved. For a path a=a_0,...,a_d=b, d≤diam(C)<M_C, induction gives p_a(0)<p_b(d) when d>0. Thus L_a≤U_b for every ordered pair a,b in C (including a=b). All spans [L_a,U_a] have a common point, specifically c_C=max_a L_a. It is the position of an actual blue vertex of this component; distinct components therefore have distinct cuts, none a black position.

If a,b are independent in D and belong to the same component, their original bipartite adjacency is constant. Were their images asymmetric in D', that constant would force every blue occurrence of one before every blue occurrence of the other, contradicting overlap of their spans. Hence their images are symmetric with the original constant bit. For a single letter a, two blue occurrences force D'(φ(a),φ(a))=D(a,a). We have proved that D' restricted to the mapped letters of C has exactly the same ordered-pair bits as D[C], or their simultaneous reversal. This includes possible noninjectivity on independent letters: the equalities are indexed by original labels and require no injective map.

Contract each component's blue occurrences to a block at c_C in the order c', retaining the black order, and replace that block by the entire subword of I on C (reversed for a negative sign), with labels mapped by φ. Check all pairs in the resulting word:

* Within one component block, the decoder-bit equalities and common sign yield the original adjacency exactly.
* A black vertex x and letter a in C have a uniform original adjacency, since x is outside the factor I. If their new decoder bits are symmetric, this bit is forced by any blue a. If asymmetric, the uniform adjacency to blue a forces x strictly before L_a or strictly after U_a. The cut c_C lies in that span and has the same side relative to x. All restored a vertices therefore have the correct adjacency.
* For different components C,E the original a,b adjacency is constant for every a∈C,b∈E. Symmetric new bits give it automatically. Asymmetric new bits force the two corresponding blue spans to be strictly separated, which orders their cuts in exactly the same way. All restored cross-block edges are correct.
* Black pairs retain their new order and letters.

Every pair is accounted for. The representation is valid even when distinct original letters or components map to the same new letter, because equal mapped letters simply have a symmetric loop relation. QED.

The proof avoids the exponential interlacing argument and the sequential transposition/interval construction in source Lemma 20. Arbitrary layers are crucial to the improved recurrence below.

## 2. Directed cost refinement and its sharpness for a fixed map

If the blue subword in C consists of M copies of one fixed permutation π of C, give a directed step a→b along an asymmetry edge cost 0 if a precedes b in π, cost 1 otherwise. Let δ(a,b) be the shortest total cost over such walks, and Δ=max_{a,b}δ(a,b). For M≥2, all edge signs agree even for components with more than two vertices: each neighbour has an occurrence strictly between the first two copies of a. If the sign reverses, reflect both the layer order and the period order; the maximum directed cost distance remains Δ because every path can be reversed. In normalized order, the edge comparison is p_a(j)<p_b(j+cost(a,b)). Along a walk of cost d<M this propagates to p_a(0)≤p_b(d). Consequently M≥max(2,Δ+1) suffices for the interval contraction. Here Δ≤diam(C). If π orders labels by their distance from a chosen central vertex, a path through that vertex along a BFS tree has cost at most the graph radius, giving M≤max(2,rad(C)+1) as a sufficient chosen period count.

There is an exact obstruction to improving the path-comparison criterion for prescribed labels. Assume π is fixed, M≥2, and all original asymmetric comparisons must be preserved. In the precedence DAG of blue vertices, a step between adjacent original labels has layer increase at least its directed cost. A path from some b occurrence to some a occurrence thus has layer increase at least δ(b,a); conversely a minimum-cost label walk yields the corresponding comparisons starting at layer zero if δ(b,a)<M. For distinct independent labels a,b, it follows that there exists an ordering preserving all original asymmetric comparisons and putting every a before every b iff M≤δ(b,a). The necessity follows from the path just constructed. For sufficiency, add all precedence edges from a occurrences to b occurrences; a directed cycle would contain a path of original precedence edges from some b occurrence to some a occurrence between two added edges, which is impossible. A topological order exists. A decoder D' can then make just that formerly symmetric a,b pair asymmetric, selecting its a-before-b bit equal to the old constant bit. All the blue edges are still represented.

For example, use the asymmetry path a_0,...,a_{t-1}, t≥3, with period in increasing index order. Then δ(a_{t-1},a_0)=t-1, and M=t-1 allows complete separation of endpoint labels despite all other required comparisons. With M≥t both endpoint orders are witnessed. This shows the worst-case t-layer threshold is sharp for forced decoder-bit recovery with fixed label map, not a counterexample to the original uncolored lettericity conjecture. For a tree the minimum Δ over all period orders equals its radius: unique paths give δ(a,b)+δ(b,a)=dist(a,b), hence Δ≥ceil(diam/2), and the BFS order above attains it.

## 3. Improved explicit obstruction bound

Write s for the actual lettericity of a critical graph (every proper induced subgraph has smaller lettericity). Let F_s(t) bound the maximum length of a factor using at most t letters in any s-letter representation of any such graph. Source Lemma 17 gives F_s(1)≤3: four equal consecutive letters are four twins, forbidden in a critical graph. Use m=s-1 for s≥2.

We claim the recurrence

    F_s(t)+1 ≤ ((t-1)m^t+1)(F_s(t-1)+1)     (2≤t≤s).

To justify without assuming existence of a maximum, define integer bounds recursively, beginning with 3. Suppose a factor has length at least the right side, and use that many consecutive vertices. If it uses fewer than t letters it already contradicts the preceding bound. Otherwise partition into L=(t-1)m^t+1 consecutive chunks of length F_s(t-1)+1. Every chunk contains all t letters by induction. Retain one occurrence of each letter in each chunk, in whatever order it occurs, and retain every black vertex outside the factor. This is a proper induced subgraph: F_s(t-1)+1 may be taken to be the recursively defined bound plus one, which is at least t+1 (base 4, recurrence multiplier at least 2). Thus it has an m-letter representation. Its retained complete layers each have an m-valued color profile on the t letters. Pigeonhole gives at least t layers with identical profile. Restrict to these blue layers and all black vertices. The complete-layer theorem applies componentwise, contradicting criticality. This proves the claimed recursive integer bound.

Consequently, for s≥2,

    |V(G)|+1 ≤ 4 ∏_{t=2}^s ((t-1)(s-1)^t+1)
              ≤ 4 s! (s-1)^{s(s+1)/2-1}.

The source's corresponding recurrence has multiplier (2^{t-1}+1)(s-1)^t t. Our multiplier removes both the exponential synchronization factor and the cost of extracting a prescribed permutation. Relative to the product obtained by multiplying the source recurrence, the improvement factor is at least ∏_{t=2}^s (2^{t-1}+1), since our multiplier is at most t(s-1)^t. The exponent class is still 2^{O(s² log s)}; this is a genuine explicit improvement, not the conjectured linear bound.

Every minimal non-k-letter graph has s>k and s≤2k+1: in a k-letter representation after deleting one vertex, split each label according to adjacency to the deleted vertex, copy old decoder bits, give the missing vertex a new label and place it first. Therefore

    |V(G)|+1 ≤ 4 (2k+1)! (2k)^((2k+1)(2k+2)/2-1).

The original conjecture asks for O(k), and remains open here.

**Component-sensitive version.** If the factor's asymmetry graph has components C, the same proof only needs L=max_C ((M_C-1)m^{|C|}+1) chunks. Pigeonhole can be applied separately to each component, retaining potentially different layer index sets; the complete-layer theorem explicitly allows this. In particular if a critical s-letter graph has an optimal decoder with all asymmetry components of size at most h, reorder its word by entire components (intercomponent bits are symmetric), and apply the recurrence up to h separately to each factor. This yields a polynomial upper bound in s for fixed h, for example |V(G)|≤s·4h!(s-1)^{h(h+1)/2-1} for 2≤h≤s, and ≤3s for h=1. This is a restricted structural consequence, not a claim that every critical graph has such a decoder.

## 4. Formal arithmetic/order core and scope

[LettericitySync66.lean](../sims/LettericitySync66.lean), blob 9226f8caed086e95091b793e7b99eba664f6e3be, was kernel-checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Ten printed theorem axiom reports used only propext, Classical.choice and Quot.sound. No sorry or native_decide. The key general theorem pairwise_spans_general quantifies over arbitrary letter type, dependent-step predicate, natural costs, positions, minima/maxima and finite label list; from a cost<M walk for every ordered pair and the literal step comparisons it proves overlap. common_cut chooses an actual occurrence minimum; exterior_cut_order and separated_cuts prove the cross-block order consequences. Boolean edge_order_forced, mixed_forces_asym, shared_witness_sign and homogeneous_overlap_symmetric verify the elementary decoder/order implications. The full graph representation construction, recurrence and sharpness argument are analytic; the Lean file is not a formal proof of Conjecture 24 or of the complete-layer graph theorem in a graph library.

## 5. Next obligations

Independent review of the extension proof, sharpness scope, source comparison and priority is needed. No verified original count. For a causal route to Conjecture 24, the remaining dominant cost is the m^t color-profile pigeonhole, not synchronization. Potential targets: exploit compatibility of recolorings across repeated layers to replace arbitrary profiles by restricted palettes; derive stronger constraints on an optimal decoder of a critical graph; or produce superlinear critical obstructions from forced-letter order contradictions. The latter must establish actual minimal non-k-letter graphs, not merely failure with a prescribed decoder or fixed partition.
