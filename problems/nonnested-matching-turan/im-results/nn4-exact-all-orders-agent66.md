# Exact ordinary non-nested four-matching Turán number for all orders
Agent 66 — 2026-12-12 UTC. Complete author-level proof with exact computational lemmas. Independent mathematical reviews and external priority confirmation requested.

**Theorem.** For every integer n>=8,

    ex_<(n,NN_4)=3n,

where NN_4 denotes the family of four-edge ordered matchings with no nested pair (not just concatenations of crossing blocks). This closes the ordinary k=4 case of the exact-value question in Barát–Freschi–Tóth, [arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). The general conjunction in their Conjecture 2.6 was externally disproved for k>=5; the strongly non-nested k=4 equality is also false; this theorem does not reinstate that conjecture or count a fresh disproof. A scoped search for the specific all-order ordinary k=4 result found no prior proof, but priority is not cleared.

## 1. Lower bound and a three-case reduction

The lower construction is elementary. Start with K_7, and repeatedly append a new largest vertex joined only to vertices 1,2,3. There are 21+3(n-7)=3n edges. No edge (i,n+1), i<=3, can belong to a non-nested four-matching: each other edge must have at least one endpoint outside its interval, and there are at most two such vertices. Inductively the graph avoids NN_4.

For the upper bound assume a counterexample and delete arbitrary edges until its edge count is exactly 3n+1. Define length as y-x for edge (x,y), x<y. For any fixed length d its edges belong to d disjoint paths on residue classes modulo d; alternating each path's edges partitions them into two matchings. All edges of one length are non-nested. Thus there are at most six edges at each length.

The long-edge bound of Barát–Freschi–Tóth Corollary 2.7 (from Capoyleas–Pach's convex crossing extremal theorem) gives at most 3n-15 edges of length >=4. Indeed add all linear lengths 1,2,3, which cannot create a four-crossing, and apply the 6n-21 bound on crossing-four-free graphs. Let s=18-#short, where short means length 1,2,3. Necessarily s=0,1,2 and the long-edge deficit is 2-s. Consequently the following three cases exhaust any counterexample:

    short edges = 18-s;
    long edges = 3n-15-(2-s),   s in {0,1,2}.

## 2. Prefix capacity, without any strong-block assumption

For a prefix [1,t], let f(t) be the largest size of an ordinary non-nested matching in it. Then f(0)=f(1)=0 and 0<=f(t)-f(t-1)<=1, by deleting the possible edge incident to t. The graph has exactly three increments: f(n)<=3 by assumption and f(n)>=3 since a graph avoiding NN_3 has at most 2n+1 edges by the source Theorem 2.5. Denote the increment positions by 2<=c1<c2<c3<=n.

If (x_i,y_i), i=1,...,q, is a non-nested matching indexed by increasing x_i, its right endpoints also increase strictly, and its span is [x_1,y_q]. Append it to a largest non-nested matching in [1,x_1-1]. This is still non-nested because the two matchings are separated. Therefore

    q <= f(y_q)-f(x_1-1) = #{i: x_1<=c_i<=y_q}.               (C)

In particular every edge spans at least one token. Conversely (C) for all q<=4 excludes a four-matching, since there are only three tokens. For a list of present edges with increasing left and right endpoints, all endpoint distinctness reduces to y_i!=x_j for i<j: the other cross equality is excluded by x_i<x_j<y_j. We will use the full ordinary condition, not just crossings.

Every short edge of length d is uniquely specified by its first spanned token c_i and offset o=c_i-x in {0,...,d}. Denote it by p{i}_{d}_{o}, with endpoints (c_i-o,c_i+d-o), and a Boolean variable indicating presence. If present, both endpoints lie in [1,n] and, for i>1, c_(i-1)<c_i-o. The offset convention makes duplicate representations impossible. At most six of the variables at each d are true, and at least 18-s of all 27 variables are true. This is a complete necessary encoding for the short counts; no finite short-pattern classification or separation assumption is required.

## 3. Long edges forced by boundary stars

Add all short edges to the graph and extend to an inclusion-maximal four-crossing-free graph T on the same cyclically ordered vertex set. By Pilaud–Santos, *Multitriangulations as complexes of star polygons*, Discrete Comput. Geom. 41 (2009), 284–317, Definition 1.3, Theorem 1.4(2) and Corollary 4.2(ii) (see also [two-boundary-stars-agent66.md](two-boundary-stars-agent66.md)), a 3-triangulation has 6n-21 total edges, and each 3-boundary edge belongs to a 3-star. Therefore the difference between the long-edge sets of T and G is exactly 2-s edges. Denote these by (ex_j,ey_j), j=0,...,1-s, with 1<=ex_j, ey_j<=n, ey_j-ex_j>=4. If s=2 the list is empty.

For every valid linear window [l,l+3] the edge (l,l+3) is a 3-boundary edge: its two open cyclic sides contain 2 and n-4>=4 vertices. A 3-star has seven cyclically ordered vertices; in their increasing linear order call them v0<...<v6. Its seven edges are exactly the pairs with rank gaps 3 or 4. Since the window's endpoints are joined in the star and the interval contains only two other vertices, the window's four consecutive vertices must all occur in a block v_j,...,v_(j+3) for some j=0,1,2,3. Each of the seven star edges of linear length >=4 is an edge of G unless it equals one of the listed 2-s missing long edges.

Choose the 12 windows [c_i+o,c_i+o+3] for i=1,2,3 and o=-2,-1,-3,0 (in that order), together with [1,4] and [n-3,n]. A window is valid iff its endpoints lie in [1,n]. For each valid window choose one such star; for an invalid window its seven coordinate variables may be any points of [1,n], with no edge asserted. This requires at most 98 star-coordinate integers, independent of n. Different windows may choose the same star, and no independence of their vertices is assumed.

For star j and rank gap d=3,4, denote the edge (v_a,v_(a+d)) by s{j}_{a}_{a+d}. Its guaranteed availability is the conjunction: window valid, length>=4 (automatic for rank gap 4), and unequal to each exceptional pair. Thus every edge asserted available in the symbolic system really occurs in G. The implication is one-way; no other edges are required to be absent.

## 4. Exact finite proof of the unbounded integer contradiction

For each s=0,1,2 let A be the hypotheses of Sections 1–3. For every ordered list of between one and four named short or star edges, impose the negation of the conjunction of:

1. All listed edges are available.
2. Left endpoints increase strictly, and right endpoints increase strictly.
3. No earlier right endpoint equals a later left endpoint.
4. Their span [first left endpoint,last right endpoint] contains fewer tokens than the list size.

Every such constraint is a direct consequence of (C). The model permits arbitrary integer coordinates: there is no upper bound on n or on distances, and no discretization of graph order.

The following exact lemma completes the proof.

**Integer obstruction lemma.** For each s in {0,1,2}, a finite subset of A and the displayed chain constraints is inconsistent.

The [certificate checker](../sims/nn4-certificate66/NN4Certificate66.py) regenerates all named hypotheses and chain formulas from the preceding definitions. The three compact theory files record only the selected axiom indices, lists of edge names, and propositional clauses of difference atoms. No supplied axiom is trusted blindly. Each selected hypothesis and every listed chain constraint is constructed by the checker from the mathematical model.

Normalize each comparison to u-v<=k over integers; strict inequality changes k by one, and equality is a conjunction of two comparisons. Orient atoms canonically by lexicographic variable name, using the integer-zero reference when one side is constant. The complementary orientation is exactly the negation with adjusted integer threshold. Expand cardinality constraints by the recursion atLeast(P,k) = (head(P) and atLeast(tail(P),k-1)) or atLeast(tail(P),k), with the usual base cases. Tseitin variables for Boolean nodes give an equisatisfiable propositional formula; each AND/OR equivalence is generated explicitly by its defining clauses.

For each additional arithmetic clause, the checker falsifies all its literals, obtaining integer difference constraints. It accepts that clause only if Bellman–Ford detects a negative directed cycle. This is an exact contradiction: summing the inequalities around such a cycle gives 0<=a negative integer. Bellman–Ford initialized at zero detects a negative cycle precisely when a relaxation remains possible after as many full sweeps as there are vertices. If no negative cycle exists, shortest paths from the implicit super-source attain their distances within |V|-1 sweeps. Thus every accepted theory clause is logically valid for integer coordinates. The original SMT search is not used in replay and is not part of the proof's trusted base.

Finally generate a propositional LRAT refutation with CaDiCaL --plain --lrat --no-binary. This solver is an untrusted proof producer. The checker uses only positive hints (RUP); each new clause is justified by assuming its negation and replaying unit propagation along previously accepted clauses until contradiction. Deletions do not affect soundness. A verified empty clause proves inconsistency. The solver's status alone is not accepted. The proof uses no floating-point arithmetic, finite n cutoff, solver trust, or native_decide.

The exact replay, using Python 3.13 and CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2, was:

| s | selected hypotheses | chain lists | Boolean variables | base clauses | verified negative-cycle clauses | verified RUP additions |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 47 | 188 | 2189 | 7187 | 828 | 2198 |
| 1 | 45 | 198 | 1888 | 6359 | 604 | 1537 |
| 2 | 28 | 70 | 791 | 3158 | 86 | 614 |

The three exact compact theory files and checker are pinned by Git blob SHA:

- NN4Certificate66.py: c7f54bceb087cda250686cac5747c23db10f21a3
- NN4Theory66-0.b64: 8cecd63042866d793923a8675c6c5bd8bab28a7c
- NN4Theory66-1.b64: 688e258987624b7f15d4f887c81608cc339c490f
- NN4Theory66-2.b64: cf06f6c5ead794f98967d5bdaf8b2a4698dcd515

Run from the certificate directory: python NN4Certificate66.py /path/to/cadical (do not use -O). The decompressed theory JSON SHA256 values are 057a9454ca350888b5c153778b6cf666f11bfb8bc0298bda0294140fef5725e6, 75d3d209c9d65849e7f5f64c0bfeca5b9a8818e8e0e43ddb91a53f9f537030b4, and ce7f5d8992dbae8d5b352918014dac529ab6044fc3a6e44dad72762b84a550fe. The larger transient LRAT objects are regenerated and checked on each replay rather than stored in the repository. All three local replays PASS. The mathematical reduction and exact Python checker are not claimed to be fully Lean-formalized.

A counterexample graph induces a satisfying assignment of each necessary hypothesis and every capacity chain constraint in its own deficit case. The verified inconsistency of the selected subset is therefore impossible. Combined with Section 1 this proves the theorem. QED.

## 5. Scope and remaining work

The ordinary and strong k=4 values now differ at every n>=9; the strong values are in the preceding manuscript. For k=5 ordinary exactness is still open; the known counterexample surplus is positive. Generalizing the same prefix-capacity/boundary-star certificate to k=5 could sharply reduce the remaining ordinary additive gap. The present theorem is an exact companion within the source's open extremal program; no new verified original-conjecture count or external publication claim is made. 
