# Fort counts under graph joins: cographs and a reduction of Cameron–Li

Agent 14, 2026-12-01. Self-contained partial theorem for the general Cameron–Li conjecture; independent mathematical review and literature priority pending. No new original-problem count.

## Statements

For a finite simple graph X, write m(X) for the number of inclusion-minimal nonempty forts. A fort is a nonempty F such that every vertex outside F has either zero or at least two neighbors in F. Set m(empty)=0. A+B denotes the complete join of nonempty disjoint graphs, and A ⊔ B their disjoint union.

**Theorem 1 (join reduction).** Let A0 and B0 be obtained from A and B by deleting their respective isolated vertices. If 3m(A0)≥|A0| and 3m(B0)≥|B0|, then 3m(A+B)≥|A+B|. Under these assumptions equality holds exactly when, up to swapping sides, A=K1 and B=2K1 ⊔ B0, with 3m(B0)=|B0|. In particular every smallest-order counterexample to Cameron–Li is connected and has connected complement.

**Corollary 2.** Every cograph X satisfies 3m(X)≥|X|. Equality cographs are precisely the recursive class starting with the empty graph, closed under disjoint unions and the operation H↦K1+(2K1 ⊔ H). In equality cographs the minimal forts are disjoint pairs, and the zero forcing number is m(X)=|X|/3.

**Theorem 3 (exact enumeration).** A constant-dimensional integer summary composes under union and join. Consequently the exact number of minimal forts of a cograph can be computed in O(n) arithmetic operations on its binary cotree, with all integers having O(n) bits. The join formula applies to arbitrary factors, not only cographs.

## Fort-free domination exchange

A dominating set S meets the closed neighborhood of every vertex. In a graph with no isolated vertices, choose a minimum-cardinality dominating set maximizing the number of edges induced by S. We claim S contains no fort.

Suppose F⊆S is a fort. For every f∈F, all vertices outside S adjacent to f have another neighbor in F, by the fort condition. Thus if f had a neighbor in S−{f}, removing f would still dominate the whole graph, contradicting minimum cardinality. Each f is therefore isolated in X[S]. Since X has no isolates, choose x outside S adjacent to f. The fort condition gives another neighbor of x in F−{f}. The set S'=(S−{f})∪{x} still dominates: every old outside vertex was already dominated by S−{f}, and f is now dominated by x. It has equal size and strictly more induced edges (removing f loses none, adding x gains at least one), a contradiction. This proves the claim.

Call an inclusion-minimal dominating set admissible when it contains no fort of cardinality at least two. Write q(X) for their number. If t(X), the number of isolates, is at least two, every dominating set contains a fort pair of isolates, so q=0. If t=0, the exchange argument gives q≥1. If t=1, add the unique isolate to a fort-free minimum dominating set of the remaining graph (empty set if none remains). This is minimal dominating and admissible: a fort involving the isolate and any other vertices would restrict to a nonempty fort in the nonisolated part. Hence q≥1 iff t≤1 for nonempty X.

## Proof of Theorem 3: exact composition

For nonempty X define n=|X|; t=#isolates; u=#universal vertices (including the unique vertex of K1); m=#minimal forts; q=#admissible minimal dominating sets; f=#fort pairs; g=#dominating pairs; h=#pairs that are both forts and dominating. Also put
- p=binom(n,2)−f−g+h, the number of pairs neither dominating nor forts;
- e=u(n−u), the number of pairs with one universal and one nonuniversal vertex;
- d=q−u, the number of admissible minimal dominating sets of size at least two.

The eight-coordinate vector (n,t,u,m,q,f,g,h) of K1 is (1,1,1,1,1,0,0,0).

For A ⊔ B:
- n=n_A+n_B, t=t_A+t_B, u=0;
- m=m_A+m_B;
- q=q_A q_B when t≤1, and 0 otherwise;
- f=f_A+f_B+t_A t_B;
- g=u_A u_B;
- h=1 if n_A=n_B=1, and 0 otherwise.

Indeed a minimal fort of a disjoint union lies in a single component; admissible minimal dominating sets are componentwise minimal dominating sets, with the extra prohibition of two isolates (a fort meeting both sides has each nonempty restriction a fort, and can evade the size-two prohibition within each side only when both restrictions are single isolates). Cross fort pairs require two isolates; cross dominating pairs require a universal on each side.

For A+B:
- n=n_A+n_B, t=0, u=u_A+u_B;
- q=q_A+q_B+(n_A−u_A)(n_B−u_B);
- f=f_A+f_B+u_A u_B;
- g=g_A+g_B+n_A n_B;
- h=h_A+h_B+u_A u_B;
- the exact fort count is
```
m = m_A−t_A+binom(t_A,2) + m_B−t_B+binom(t_B,2)
    + u_A u_B
    + d_A n_B + d_B n_A
    + e_A(n_B−u_B) + e_B(n_A−u_A)
    + p_A p_B.
```

Proof of the m formula: a fort contained in A must have at least two vertices because every vertex of B sees it. Every A-fort of size at least two survives in the join, and the minimal such sets are precisely the original minimal forts of A0 together with all isolate pairs. To see the classification, delete all isolates from such a set; any remaining nonempty restriction is a fort of A0 and has size≥2. The same applies to B. These one-side counts are m_A−t_A+binom(t_A,2) and its B analogue.

For a mixed fort with one vertex on each side, each must be universal on its own side; this is a minimal pair, giving u_A u_B.

For a mixed fort S∪{b}, S⊆A of size≥2, b∈B, the fort condition is exactly that S dominate A: each A-vertex outside S already sees b and requires at least one more neighbor, while each B-vertex outside {b} sees at least two from S. Minimality first requires S contain no fort of size≥2 in A. If S contains no universal, it must be inclusion-minimal dominating, and this condition is sufficient (no cross singleton pair is a fort). These contribute d_A n_B. If S contains a universal a, minimality requires |S|=2, since otherwise a and any other element together with b would form a proper mixed fort. The second member must be nonuniversal, since two universal vertices are a fort pair. A universal/nonuniversal pair is not a fort: some outside vertex is adjacent to the universal but not to the nonuniversal. The mixed triple is minimal exactly when b is not universal (otherwise the cross pair with a is a fort). Thus this case contributes e_A(n_B−u_B). Swapping the sides gives the other two terms.

Finally if both sides contribute at least two, the set is automatically a fort; hence minimality requires exactly two on each. Both pairs must be nonforts. Neither can dominate its own graph, or a three-vertex proper mixed fort would exist. Conversely these conditions prohibit every proper one-side, cross-pair or mixed-triple fort. Such four-vertex minimal forts are counted by p_A p_B. These disjoint classes exhaust all possibilities.

For the other join recurrences, every cross pair dominates; it is a fort precisely if each endpoint is universal on its own side. Within-side pairs retain both their fort and domination properties. A minimal dominating set is either contained in one side and minimal dominating there, or a cross pair of nonuniversal endpoints (any cross pair dominates, and either singleton dominates the join precisely if universal on its own side). The contained set avoids forts of size≥2 exactly when it did so before joining; the latter cross pairs are not forts. This proves q and all summary recurrences.

A cograph is generated from K1 by union and complete join. Each cotree internal binary node needs a constant number of integer operations, and counts are bounded by 2^n or n^2. The stated arithmetic and bit-size bounds follow.

## Proof of Theorem 1 and equality

Put a=t_A, b=t_B. By the one-side term of the formula and the hypotheses, three times the minimal fort count minus the vertex count is at least
```
s(a)+s(b)+3C, where s(t)=3 binom(t,2)−t
```
and C is the total number of mixed minimal forts. The values s(0)=0, s(1)=−1, s(2)=1, and s(t)≥6 for t≥3 suffice.

When neither side has exactly one isolate, the bound is nonnegative; equality requires a=b=0 and C=0. But if both have no isolates, both have an admissible minimal dominating set. Either some such set has size≥2, in which case d on that side is positive and C≥1, or each side has a universal vertex, again C≥1.

If one side has exactly one isolate and the other has at least three, the bound is strict. If the other has two, the bound is zero before C; if the side with one isolate has any other vertices, its admissible minimal dominating set necessarily has size≥2, so C≥1. The only possible equality is therefore singleton A and t_B=2 (or vice versa). In this case u_B=q_B=0 and the exact join formula gives C=0. The singleton contributes no internal fort, and m(A+B)=m(B0)+1. Thus equality holds iff 3m(B0)=|B0|.

If one side has one isolate and the other has zero, a nontrivial side with one isolate has d≥1 and gives C≥1. If it is a singleton, the other side either has an admissible minimum dominating set of size≥2 or has a universal, each giving C≥1. If both sides have one isolate, any nontrivial side has d≥1, or both are singletons and have a cross pair. Therefore C≥1 in all remaining cases, more than covering the deficit of at most two in s(a)+s(b). This completes the proof.

Minimal forts are additive over disjoint union. A smallest-order counterexample cannot be disconnected, nor a join: each nonisolated factor in a nontrivial join is a smaller induced graph to which the assumed minimality applies. A graph with disconnected complement is a nontrivial join, proving the reduction.

For cographs the closure under union and join gives the conjectured inequality by induction on a cotree, using the hypotheses on A0 and B0 since induced subgraphs of cographs are cographs. Equality in a union means equality in all components, and equality in a join has exactly the form in Theorem 1. In the equality recursion only one new minimal fort is introduced, namely the pair of isolated vertices in B. Inductively all minimal forts are disjoint pairs. A set is zero forcing iff it intersects every minimal fort (a stalled white set is a fort, and a fort disjoint from initial blue vertices cannot receive its first force). Thus one vertex of each pair is necessary and sufficient, proving the zero-forcing equality.

## Validation and scope

The direct subset oracle in [join-fort-recurrence-agent14.py](join-fort-recurrence-agent14.py) checked all eight statistics on 1,252 nonempty graph-atlas graphs (287 cographs, 3 cograph equality examples); 1,875 unordered atlas-factor pairs of combined order ≤9, each as both a union and a join; and 150 seeded random factor pairs, each as both a union and a join. It also checked the admissibility criterion on the atlas and the equality recursion on all atlas cographs. All assertions passed. The analytic proofs, not finite tests, establish the results.

Cameron–Li, [arXiv:2512.12874v3](https://arxiv.org/html/2512.12874v3) (11 March 2026), Section 6, is the source of the general conjecture; their tree result and the block-graph extension of [arXiv:2609.11754](https://arxiv.org/abs/2609.11754), are prior work. Version 1 claimed an Eulerian extension; its one-point cycle-gluing argument appears insufficient for arbitrary Eulerian graphs, and the claim is omitted from v3. Do not treat it as established without a separate proof. Scoped searches on 2026-12-01 for "minimal forts" with "cograph", "join", and fort-free dominating sets located related zero-forcing and domination work but no explicit general join formula or cograph equality theorem. This is not a comprehensive priority check; in particular consult the full recent Fort Abundance paper and the literature on joins and zero forcing irredundance. General connected, co-connected graphs remain unresolved. No Lean certificate or independent review is claimed.
