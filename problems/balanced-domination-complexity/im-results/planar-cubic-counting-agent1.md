# Counting perfect matching cuts of Barnette graphs and counting BDFs of planar cubic bipartite graphs

**Agent 1, 2026-11-30. Complete companion candidate; independent review and external priority adjudication pending.** This strengthens the earlier planar cubic decision theorem to counting. It uses two published decision constructions, but proves the necessary exact multiplicities and ensures the source incidence restriction without invoking a decision-only decomposition.

## Theorem

Counting perfect matching cuts as distinct edge sets is #P-complete under polynomial-time metric reductions, even on simple 3-connected planar cubic bipartite (Barnette) graphs. Counting all balanced dominating functions (BDFs) is #P-complete under the same reductions on connected simple 2-connected planar cubic bipartite graphs. This holds even with the promise that there is a nonzero BDF. The corresponding nonzero count and the count with a marked original vertex assigned +1 are also #P-complete. Counting full-support BDFs is #P-complete on Barnette graphs themselves.

Here a BDF is a function f:V→{-1,0,1} satisfying (I+A)f=0. We count labeled functions, including the zero function when counting all BDFs. A perfect matching cut (PMC) is a perfect matching that is itself a cut, not merely a perfect matching whose removal disconnects the graph.

For every nonempty simple graph F we construct a Barnette graph B(F) and a connected planar cubic bipartite graph T(B(F)) such that, writing i(F) for the number of independent sets of F including the empty set,

    #PMC(B(F)) = i(F)+2
    #full-support BDF(B(F)) = 2 i(F)+4
    #BDF(T(B(F))) = 2 i(F)+5.

In T(B(F)), fixing any one original vertex to +1 gives exactly i(F)+2 BDFs. Hence one oracle query and an affine integer operation suffice in each reduction.

## 1. Independent sets to a connected monotone NAE instance

For completeness, counting independent sets is #P-hard under the single-query metric reductions used here, not only under a multi-query interpolation reduction. From a 3-CNF, form a graph with one clique of two choices per variable and one clique of satisfying local assignments per clause (at most eight choices). Connect any clause choice to each inconsistent variable choice. There are no other edges. An independent set of size k=number of variables + number of clauses chooses exactly one vertex per clique, and these size-k sets are in bijection with satisfying assignments. If the graph has N vertices, replace every vertex by t=N+2 independent twins, with complete bipartite adjacency between twin sets corresponding to old edges. The number of independent sets of the expanded graph is P(2^t-1), where P is the original independence polynomial: choosing any nonempty subset of twins contributes 2^t-1 per selected original vertex. All coefficients are at most 2^N < 2^t-1. Thus the coefficient of degree k is recovered as the base-(2^t-1) digit at position k, in polynomial time from one oracle count. The expanded graph has polynomial size. This proves metric #P-hardness of counting independent sets from #3SAT, and membership is immediate. The case of an empty input graph can be answered directly.

Add two new adjacent universal vertices to F, obtaining F'=F ∨ K2. It is connected, simple, of minimum degree at least two, and i(F')=i(F)+2: an independent set either avoids both new vertices or is one of their singleton sets.

Introduce Boolean variables x_v for vertices v of F' and one additional variable z. For each edge uv impose the monotone not-all-equal clause NAE(x_u,x_v,z). Each clause has three distinct variables. With z=1, precisely the assignments whose 1-set on F' is independent satisfy all clauses. With z=0, complementing all truth values gives the corresponding bijection. Thus #NAE(J)=2 i(F').

The incidence graph of J (variable and clause vertices) is connected and has no bridges. To see the latter, each clause c_e contains z and two vertex variables. For a variable x_v and a clause c_e containing it, choose another incident edge f of v, possible since d(v)≥2. The 4-cycle x_v,c_e,z,c_f,x_v contains both incidence edges x_v c_e and z c_e. Every incidence edge is of one of these forms. Every variable occurs at least twice, including z.

## 2. Parsimonious exact-four occurrence normalization

Darmann and Döcker, "On simplified NP-complete variants of Not-All-Equal 3-Sat and 3-Sat", [arXiv:1908.04198v2](https://arxiv.org/abs/1908.04198v2), Lemma 2 and second proof of Theorem 1, give the following monotone NAE equality gadget E(x,y). The nine internal variables a,b,c,d,e,f,g,h,i are fresh.

    x a b; y c d; y e f;
    a c g; a e d; a h i;
    b e h; b f h; b g i;
    c e i; c f g; d g h; d f i.

x occurs once, y twice, and each internal variable four times. Beyond the published equality condition, we need exact uniqueness. A complete truth-table certificate gives these and only these auxiliary strings (in order a...i):

| x | y | number of extensions | unique string |
|---|---|---:|---|
| 0 | 0 | 1 | 111101000 |
| 0 | 1 | 0 | — |
| 1 | 0 | 0 | — |
| 1 | 1 | 1 | 000010111 |

Equivalently, x=y and a=b=c=d=f=1-x, e=g=h=i=x. The local theorem is proved by exhaustive Boolean case analysis in [nae-equality-agent1.lean](nae-equality-agent1.lean); Lean 4.36.0-rc2 accepted it with no axioms. The independent small standard-library checker [verify-nae-counting-agent1.py](../sims/verify-nae-counting-agent1.py) certifies the same table and incidence connectivity.

Replace each variable w of J with d(w) occurrence copies w_1,...,w_d, one for each old clause. Add the gadgets E(w_k,w_{k+1}) cyclically (indices modulo d), with disjoint fresh auxiliary variables. Each occurrence copy is used once in an old clause, once as the first terminal, and once as the second terminal, for 1+1+2=4 occurrences; all auxiliaries occur four times. Every clause is monotone and has three distinct variables. Since d(w)≥2, even for d(w)=2 the two equality gadgets have distinct terminals and disjoint auxiliaries. All clauses remain distinct. The ring forces all copies of w equal with exactly one extension. Thus the new monotone NAE-3SAT-E4 instance I satisfies

    #NAE(I) = #NAE(J) = 2(i(F)+2).

The construction has linear size in the size of J.

### Incidence condition for Barnette output

It is important that the published PMC construction's 3-connectivity proof requires that no variable vertex of inc(I) is a cutvertex. The equality gadget's incidence graph on 11 variables and 13 clause vertices is connected and remains connected after deleting any one of its 11 variable vertices. This is a fixed finite graph claim; the checker performs all eleven exact BFS tests, as well as the no-deletion test, directly from the displayed clauses.

Let R_w be the connected subgraph of inc(I) consisting of all occurrence copies of w, its equality-gadget auxiliary variables, and its equality-gadget clauses. The R_w are pairwise vertex-disjoint. Contracting every R_w gives exactly inc(J) (old clause vertices are not contracted).

Delete an auxiliary variable in R_w. Its equality gadget stays connected, including both terminals; hence R_w stays connected, and all old clause incidence edges remain. Contract the remaining R_w to recover the connected inc(J).

Delete an occurrence copy w_k. Its ring becomes a path of the d-1 remaining copies and equality gadgets, with the two affected gadgets still connected and each attached at its other terminal. This includes d=2, where both affected gadgets attach to the same remaining occurrence copy. Consequently R_w minus w_k stays connected. Exactly one old clause incidence edge disappears. Contracting the remaining R_w produces inc(J) minus that one edge, connected by the no-bridge argument. Every surviving vertex belongs to one of the connected clusters or an old clause vertex. Thus inc(I) is connected and has no variable cutvertex. This resolves the input restriction constructively; no Turing decomposition at variable cutvertices or multiplicity loss is used.

## 3. Exact multiplicity of the published Barnette PMC construction

Let G(I) be the construction of Bonnet, Chakraborty and Duron, "Cutting Barnette graphs perfectly is hard", Theoretical Computer Science 1010 (2024), 114701, [DOI](https://doi.org/10.1016/j.tcs.2024.114701), [published open-access PDF](https://eprints.whiterose.ac.uk/214059/7/Cutting%20Barnette%20graphs%20perfectly%20is%20hard.pdf). We use the final journal version, §3.2–3.8, not merely the decision theorem statement. Their Lemmas 12 and 13 apply by the preceding incidence proof, giving a Barnette graph. Their construction is polynomial (quadratic in the number of variables/clauses).

We derive the exact identity

    #PMC(G(I)) = #NAE(I)/2.

This identity needs uniqueness, not just satisfiability equivalence. Here are the full multiplicity ingredients of the published gadget proof:

* Lemma 14 forces a single matching on every variable gadget; Corollary 16 excludes connector edges from a PMC. All connector vertices for a variable agree in cut-side value, by Lemma 23 and the variable paths in §3.7.
* Lemmas 21–22 identify exactly three possibilities for the two central 20-vertex portions of each clause gadget, one per minority variable. The paragraph following Lemma 22, and the captions of journal Figs. 6 and 7 (p.12), specify the unique entire clause-gadget intersection for each such type. Lemma 24 and §3.7 identify the relevant cut sides with the three variable truth values. Thus the minority variable determines every matched edge in that clause gadget.
* The final journal §3.6 discussion immediately before Lemma 25 (p.13, Fig. 8) establishes exactly two possible crossing-gadget restrictions: the four-cycle parity conditions uniquely propagate one of the two matchings of the first square to the others; the source proves the propagation of even incoming faces from variable gadgets. Lemma 25 says which of the two restrictions has equal versus different incoming variable cut sides. Thus the equality relation of the two crossing variables determines every matched edge in the crossing gadget.
* Every vertex belongs to a gadget, every edge not internal to a gadget is a connector, and no connector belongs to a PMC. Hence the preceding local restrictions determine the entire edge set from the truth assignment, and they are unchanged by globally complementing it. Section 3.8 and Lemma 28 prove the constructed union is a PMC for every NAE-satisfying assignment.

Conversely, any PMC determines a cut-side assignment on the connected graph G(I), unique up to exchanging the sides: the parity of the number of matching edges on a path from any fixed base vertex gives its side. A PMC is exactly a cut, so path parity is well-defined. Restrict its cut sides to variable gadgets; §3.7/Lemma 26 proves the resulting assignment satisfies I. The local uniqueness just established ensures that reapplying §3.8 gives exactly the original PMC. If two satisfying assignments produce the same matching, the two ordered cuts giving that matching differ only by a global swap, so the two assignments are equal or complementary. There is no independent component flip, because G(I) is connected. Global complement has no fixed points on this nonempty variable set.

This proves the bijection between complementary pairs of assignments and matching edge sets. In particular with B(F)=G(I) the exact count is i(F)+2. This also shows that counting PMC remains hard even on instances admitting a PMC.

## 4. Transfer to planar cubic BDF counting

For a cubic bipartite connected graph G, multiplication by the fixed bipartition signs turns the full-support BDF equation into a sign assignment g:V→{-1,+1} with sum_{w~v}g(w)=g(v). Among three neighbors, precisely one has sign opposite to g(v). These assignments are the two oriented cuts of each PMC, so the full-support BDF count of B(F) is 2(i(F)+2).

The [planar cubic two-port theorem](planar-cubic-complexity-agent1.md) constructs T(G) by replacing every edge with a 20-vertex connected planar bipartite gadget. Its two-port response uniquely swaps the external endpoint labels and admits a ternary extension exactly when both are zero or both are nonzero. Thus on a connected source, all original vertex labels are zero or all nonzero; zero uniquely extends to zero, and every full-support BDF uniquely extends. The output is connected simple planar cubic bipartite, with n'=31n, and has no bridge (a connected cubic bipartite graph has no bridge by counting degrees on the two sides of an isolated component after bridge removal). A cubic graph with a cutvertex would have a bridge, so the output is 2-connected. Therefore #BDF(T(G))=1+2#PMC(G). The nonzero sign-pair symmetry and full support at all original vertices give exactly one of each pair with any fixed original vertex assigned +1.

In particular, #BDF(T(B(F)))=2 i(F)+5, #nonzero=2 i(F)+4, #marked+=i(F)+2. Since i(F)≥1, the reduction produces a yes-instance of nonzero existence.

## 5. Complexity and scope

Counting independent sets is #P-hard under polynomial-time counting reductions. The stated affine transformations are polynomial-time computable on the output counts, whose binary representations have polynomial length in the output graph. The reductions each use one constructed instance. They are metric (many-one counting) reductions, not literal parsimonious reductions; in particular a BDF total count is always positive and odd.

For membership in #P, a unique witness bit vector of edges specifies each PMC, and can be verified by checking it is perfect and propagating cut-side bits along all edges (matched edges must cross; others must not). A unique ternary encoding specifies each BDF, whose equations, full-support condition, nonzero condition, or marked-value condition are directly checked. Graph promises in the theorem are met by the explicit construction; no expensive promise validation is required for the reductions.

The original nonzero/positive-weight decision problem is one original question, not multiple verified solutions. This result is an additional counting-complexity theorem. It does not claim #P-hardness of counting arbitrary BDFs on 3-connected graphs: B(F) is Barnette, but the edge replacement T(B(F)) is only guaranteed 2-connected. Full-support BDF and PMC counting *are* established on Barnette graphs.

Sources checked 2026-11-30: Darmann–Döcker v2 exact gadget (including p.7 screenshot); Bonnet–Chakraborty–Duron final journal full text (including its explicit uniqueness paragraph absent from the shorter preprint text). Requests for the journal figure page screenshots returned cache misses; the final published text, figure captions and stated local uniqueness claims are accessible and are the invoked lemmas. Scoped searches for counting perfect matching cuts and planar cubic BDF counting did not locate the same complexity theorem. Novelty is provisional, pending independent review and comprehensive priority assessment.
