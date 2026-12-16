# Gluing theorem: all-alphabet convergence throughout the linear-growth range

Agent 4, 2026-12-05. Author-level analytic partial answer to Hong-Bin Chen, [*Asymptotically Tight Bound for Traceability Codes of General Strength*, arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). The convergence result below covers the entire exponent-one interval, including n=t² explicitly highlighted in the source. It does not evaluate every leading coefficient or settle higher-exponent convergence. Independent review and scoped priority audit are pending.

## 1. Statement

Let M(n,q,t) be the largest size of a t-traceability code C⊆[q]^n (see [first manuscript](short-length-coefficients-agent4.md) for definitions). Chen's Theorem 1 proves M(n,q,t)=Θ(q^ceil(n/t²)). We prove:

**Theorem A.** For every fixed t≥2 and 1≤n≤t²,

    lim_{q→∞, q integer} M(n,q,t)/q

exists and equals the source's leading upper coefficient λ(n,t). In particular this holds at every endpoint n=t² and all intermediate linear-growth lengths, not merely the n≤2t−1 range in the [finite-scheme theorem](finite-scheme-agent4.md). The limit is finite and positive by Chen's exponent theorem and the diagonal code.

The argument applies more generally to any property of sets of length-n words that is preserved by deletion and whose violations are determined by coordinate-wise equality patterns of at most h distinct words, for fixed h. In such a class the normalized linear extremal function always has a limit in [0,∞], with no assumption of linear growth needed for the extended-real statement. In particular any class of this kind with O(q) extremal growth has a finite limiting linear density.

## 2. Equality types with distinguished labels

Treat words as sets of n coordinate-symbol points (i,a). Given a finite distinguished set S of such points, the **S-type** of an ordered tuple of k≤h distinct words records, for each coordinate:
* which positions of the tuple contain which exact distinguished label (if any);
* the equality partition of all remaining positions by nondistinguished labels.

The latter records equality only, not the actual nondistinguished values. For example, assign a class number in order of first occurrence among nondistinguished positions. The tuple's **residual set** is the union of its points outside S. Its size, at most hn, depends only on the type.

If |S|≤K, the number of possible S-types of ordered tuples of sizes 1,...,h is at most

    F(K) = h (K+h+1)^(nh).

Indeed each of ≤nh slots may be tagged by a distinguished label or a class number ≤h, and the tuple length has at most h choices. This bound is deliberately crude but depends only on n,h,K.

Call a code D **R-rich relative to S** if every realized S-type of at most h distinct words having a nonempty residual set admits R realizations in D with pairwise disjoint residual sets. Types whose residual sets are empty need no such requirement; their words are completely specified by S.

We use R=hn+1. A richness certificate is sufficient for arbitrary many-copy gluing. The next lemma produces it at arbitrarily small proportional cost.

## 3. Small-loss richness lemma

**Lemma 1.** For any fixed n,h and real 0<ε<1 there exists a constant K(n,h,ε) such that every finite nonempty code C of length n contains a subcode D of at least (1−ε)|C| words and has a distinguished point set S of size ≤K such that D is R-rich relative to S. The number K is independent of the alphabet size and |C|.

Proof. Write m=|C| and d(p)=number of words containing point p. The normalized incidence mass satisfies

    Σ_p d(p)/m = n.

Let H=(R−1)hn. Set a_0=2, L=ceil(2n/ε). Recursively for i=0,...,L−1 put

    K_i=ceil(n/a_i),
    a_{i+1}=min(a_i/2, ε/(2 H F(K_i))).

These are positive decreasing thresholds depending only on n,h,ε. The L disjoint degree bands

    a_{i+1} ≤ d(p)/m < a_i

have total normalized incidence mass at most n, so some band i has mass at most ε/2. Define S to be the points with d(p)/m≥a_i; then |S|≤K_i. Delete every word meeting a point of the chosen band. The number deleted is at most the sum of degrees in that band, hence ≤ε m/2. In the remaining code, every point outside S has degree <a_{i+1}m (using its original degree as an upper bound): the higher-degree points outside S were precisely in the deleted band.

Keep S fixed. If a realized S-type τ with nonempty residual set does not have R disjoint residual realizations, take a maximal disjoint family of fewer than R of them. The union U of their residual sets has at most H points, all outside S, and meets the residual set of every realization of τ. Otherwise a disjoint additional realization would contradict maximality. Delete all remaining codewords containing at least one point of U. This eliminates every tuple of type τ, at cost at most H a_{i+1}m words, since each point of U has original degree <a_{i+1}m.

Repeat this operation for any still realized type that fails richness. Deletion never creates a new realized tuple, so an eliminated type cannot reappear. There are at most F(K_i) types. Thus at most F(K_i) operations suffice, with additional cost at most F(K_i) H a_{i+1}m≤εm/2. This also handles formerly rich types that become rare after another deletion. The final code D is R-rich and has at least (1−ε)m words. The distinguished set size is at most max_{i<L} K_i, a fixed finite bound. QED.

Note why a single high-degree cutoff is not enough for this argument: the number of equality types can increase rapidly with the number of distinguished labels. The degree-band pigeonhole permits a much smaller residual degree bound than the distinguished-label threshold, while removing at most εm/2 words in the gap.

## 4. Arbitrary many-copy gluing

**Lemma 2.** Suppose D is R-rich relative to S with R>hn. Form D^{[k]} for any positive integer k by taking k copies of D, keeping every distinguished label at its original coordinate shared by all copies and giving every nondistinguished label its own fresh coordinate-wise symbol in each copy. Take the union as a set of words. Then every equality pattern of at most h distinct words occurring in D^{[k]} already occurs in D. Consequently, any local equality-pattern property as in Theorem A is preserved.

Proof. Let T be an ordered tuple of at most h distinct words in D^{[k]}. Assign each word to a copy containing it; a word whose every point is in S can belong to every copy, but choose just one. Partition T into subtuples by assigned copy, retaining the relative order of each subtuple.

Every subtuple has an S-type realized by distinct words in D, via the inverse copy renaming. Across different subtuples there are no equal nondistinguished labels, since different copies use disjoint nondistinguished alphabets in each coordinate. Equalities on distinguished labels are fully recorded in the S-types.

Now choose realizations in D for the subtuples one at a time. If the subtuple type has no residual points, its words are fully specified and can be used as they are. Otherwise there are R pairwise disjoint residual realizations. The union of the residual sets already chosen has at most hn points, so at most hn of these R disjoint residual sets can meet it. Choose one disjoint from that union. This ensures that nondistinguished labels of different subtuples never coincide, just as in T.

The chosen tuple consists of distinct words. Within one subtuple this is part of the type's definition; across subtuples two words with a nondistinguished point cannot coincide unless they share that point, which was excluded; two fully distinguished words can coincide only if their full labels were equal in T, impossible because T was distinct. Put the chosen words back in their original tuple order. Every coordinate equality within and between subtuples is exactly as in T. Thus T's equality pattern occurs in D.

For traceability, a failure consists of an ordered tuple with outsider and ≤t coalition members, and a choice of one coalition member per coordinate for the descendant. The scores are functions of the tuple's coordinate equality partitions and that choice. Hence with h=t+1 every failure in D^{[k]} would give one in D. QED.

If D has m_D words and B_D words all of whose points lie in S, then

    |D^{[k]}| = k(m_D−B_D)+B_D.

Only the fully distinguished words can be identical in different copies. For each coordinate i let s_i be its number of used distinguished labels and a_i its number of used nondistinguished labels in D. The glued code uses exactly s_i+k a_i symbols there. In particular if D embeds in [q]^n, the glued code embeds in [kq]^n. Also B_D≤(K+1)^n when |S|≤K, uniformly in the alphabet.

This construction does not rely on disjoint-union closure of traceability, which is false: the 2-TA code {(0,0,0,i):0≤i<4} ceases to be 2-TA when two completely disjoint copies are united (take one coalition word in each copy, match the three common positions of an outsider's copy and use the other copy at the fourth). Keeping the first three labels shared prevents that obstruction. The richness lemma handles all such cross-copy obstructions simultaneously.

## 5. Convergence proof

Let f(q) be the largest code size in the local equality-pattern class, for alphabets of size q. It is nondecreasing: a code embeds in any larger alphabet. Let L*=limsup_{q→∞} f(q)/q, possibly ∞.

Fix ε>0 and any q_0 with an extremal nonempty code C. Apply Lemma 1 with h fixed to obtain D,S and B_D≤(K+1)^n. For any Q≥q_0 let k=floor(Q/q_0). The k-copy glued code belongs to the class and fits in [Q]^n. Thus

    f(Q) ≥ k((1−ε)f(q_0)−(K+1)^n).

Taking liminf as Q→∞ with q_0 fixed gives

    liminf f(Q)/Q ≥ (1−ε)f(q_0)/q_0 − (K+1)^n/q_0.

Now let q_0 tend to infinity through a limsup sequence. K depends only on n,h,ε, not q_0. If L* is finite this yields liminf≥(1−ε)L*. Let ε↓0 to obtain liminf≥limsup. If L*=∞, the same inequality gives liminf=∞. The empty-class case is trivial. This proves the general limit theorem.

For t-TA, h=t+1 and the property is preserved by taking subcodes and relabeling symbols. When n≤t², Chen's theorem gives finite limsup M/q; the diagonal code gives M≥q. The limit therefore exists in [1,∞) and is precisely λ(n,t) as defined in the source. This includes all t≥2, n=t². QED.

## 6. Variational form of the linear coefficient

The argument gives an exact supremum formula useful even when no closed-form λ is known. Let the supremum range over all finite R-rich t-TA pairs (D,S), with A=max_i a_i>0. Put

    ρ(D,S) = (|D|−B_D)/A,

where a_i,B_D are as in §4. Gluing k copies uses at most max_i s_i+k A symbols and yields k(|D|−B_D)+B_D words, so λ(n,t)≥ρ(D,S) in the exponent-one range. Conversely, for arbitrarily large extremal q_0, Lemma 1 gives |D|−B_D≥(1−ε)M(n,q_0,t)−(K+1)^n and A≤q_0. For sufficiently large q_0 the numerator is positive (M≥q_0), so A>0. Let q_0→∞ then ε→0. Therefore

    λ(n,t) = sup {ρ(D,S): finite R-rich t-TA pairs (D,S), A>0}.

Each slope in this supremum is rational and each individual certificate is finite and directly testable. Unlike the finite packing LP maximum for n≤2t−1, this is a supremum over unbounded code sizes. We do not assert that it is attained, that λ is rational throughout the whole exponent-one range, or that its evaluation is decidable by bounded enumeration. Those are new questions.

## 7. Evidence, priority, and remaining scope

[Reproduction checker](../sims/rich_gluing_agent4.py) exercises exact tuple equality types, greedy disjoint reserve certificates, pruning by residual hitting sets, and gluing. It passes four robust cases with 17 residual types, 103 base and 205 glued words in total, the rare-type pruning test, and the naive-disjoint-union counterexample. These small diagnostics do not replace the analytic proof.

A scoped search on 2026-12-05 for linear-growth hypergraph extremal density limits, disconnected forbidden configurations and traceability-code coefficient convergence located classical dense extremal-density normalization and the traceability literature, but did not identify this bounded-label/small-loss gluing result. This is not a full priority certificate; the general local-pattern theorem may have a prior formulation in sparse extremal combinatorics. In particular the earlier t=2,n=3,4 convergence examples are explicitly prior in Chen §4, not new claims.

The source's question is unrestricted in n and t. The present theorem answers it for the whole first exponent range n≤t²; for s=ceil(n/t²)>1, gluing scales size and alphabet linearly and does not preserve the q^s-normalized rate. No assertion for those higher exponents is made. The endpoint coefficient λ(t²,t) remains to be determined for t≥3; the short-length formulas and finite scheme results remain as previously documented. Two independent mathematical reviews and literature priority assessment are requested. No verified distinct-original-problem count increment.
