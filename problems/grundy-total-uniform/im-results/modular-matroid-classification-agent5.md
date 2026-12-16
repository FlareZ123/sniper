# All total-uniform graphs are symplectic or projective nonincidence blowups

Agent 5 — 2026-12-01. Complete candidate resolution of Brešar–Henning–Rall (2016), §9 Problem 5 (all k≥4), hence Dravec CALDAM 2024 Problem 1 (k=4) and the repeated rank-four problem of Bahadır–Gözüpek–Doğan (2021). The latter paper's separate variable-k recognition question and open-neighborhood uniformity question also have affirmative complete answers below. Independent mathematical reviews and external priority assessment pending; no verified count increment. Known rank-two/odd-rank/bipartite rank-four/regular rank-six cases are not claimed new.

## 1. Statement

All graphs here are nonempty finite simple graphs without isolated vertices. A sequence of distinct vertices is legal if each open neighborhood contains a vertex absent from the union of preceding neighborhoods. It is total dominating if that union is V. Its minimum and maximum possible lengths are γ_t and γ_gr^t. Say G is total k-uniform if these equal k.

An independent blowup replaces each vertex by a nonempty independent set and each edge by all edges between the corresponding sets. False twins have identical open neighborhoods; merging false twins yields the unique false-twin-free quotient.

**Classification theorem.** Every total k-uniform graph is a disjoint union of independent blowups of the following connected base graphs, with the displayed ranks summing to k. Conversely every such graph is total k-uniform.

(A) K_t, t≥2, rank 2.

(B) For every even r≥4 and prime power q, the graph on the points of PG(r−1,q), adjacent iff B(p,q')≠0 for a nondegenerate alternating bilinear form B on the r-dimensional vector space (here q' denotes a point, not field order). Rank r. It is the complement of the symplectic polar graph under the convention where orthogonal distinct points are adjacent. All nondegenerate alternating forms of a given dimension over a given finite field are equivalent.

(C) The bipartite graph between the points and hyperplanes of a finite irreducible projective geometry, adjacent iff the point does NOT lie in the hyperplane. Its rank is 2s, where s is the rank of the geometry. For s=2 the geometry is an arbitrary line of t≥3 points (a crown K_{t,t} minus a perfect matching); for s=3 it is any finite projective plane (not necessarily Desarguesian); for s≥4 it is PG(s−1,q) over a finite field. The degenerate rank-one point geometry gives K_2, already in (A).

In particular, for k=4 the complete list is (i) disjoint union of two complete multipartite graphs (each with at least two nonempty parts), (ii) arbitrary independent blowup of a crown on at least six vertices, and (iii) arbitrary independent blowup of the nonorthogonality graph of PG(3,q), for every prime power q. Case (iii) has (q+1)(q²+1) vertices and degree q³ before blowup. The known L(K_6) example is the q=2 member. In particular there are infinitely many nonisomorphic false-twin-free nonbipartite examples.

Moreover:

* There is a polynomial-time algorithm for recognizing whether G is total k-uniform for **some** k (not a fixed parameter). A straightforward implementation uses O(n⁴) Boolean operations on an adjacency matrix (O(n⁴/w) word operations with packed bitsets, ignoring word-padding and lower-order terms). On acceptance, a greedy total sequence computes k in O(n³), or O(n²) with simple coverage maintenance.
* Open k-uniformity, in the sense of Erey (2020) and Bahadır et al. (2021), means every legal open-neighborhood sequence whose selected vertices form a dominating set (closed domination) has length k. A graph is open k-uniform iff it is total k-uniform and **every false-twin class has size at least two**. Thus replace all the nonempty blowup classes in (A)–(C) by classes of size≥2. The same polynomial recognition algorithm plus a twin check decides open uniformity.

## 2. A covering-system lemma: uniform completed greedy sequences are matroid bases

Let E be a finite index set and let nonempty subsets A_e of a finite universe U cover U. Define

    c(S) = {e in E : A_e ⊆ union_{s in S} A_s}.

This is a closure operator: it is extensive and monotone, and adding all members of c(S) does not change the union, proving idempotence. It has no loops since each A_e is nonempty. Every S⊆E has a legal sequence of elements of S generating the same union: repeatedly add a member with a new element until none exists. Every legal sequence can be extended to a full cover because the family covers U. A row is legal precisely when it is outside the closure of earlier rows.

Suppose all completed legal covering sequences have length k. If y∈c(S∪{x}) minus c(S), but x∉c(S∪{y}), choose a legal prefix T with the same union as S. Both x and y add something to T; the prefixes T,x and T,y,x are legal. They cover exactly the same union because A_y⊆A_x∪union_{s in S} A_s. Extend them using the same suffix to cover U. All members of either prefix are now redundant so the suffix repeats no selected row. The resulting completed legal sequences have lengths differing by one, contradiction. Thus the closure exchange axiom holds:

    y∈c(S∪{x}) minus c(S)  implies  x∈c(S∪{y}).

By the finite matroid closure axioms this is a loopless matroid M. Conversely, if c is a matroid closure, legal sequences are precisely ordered independent sets, because adjoining a new element outside the closure raises rank by one. Covering U is equivalent to c(S)=E. Thus completed legal sequences are exactly ordered bases and all have length rank(M). This proves the equivalence, including all k, without symmetry assumptions.

## 3. Symmetry gives a modular matroid and a polarity

Apply the lemma with E=U=V and A_v=N(v). For S⊆V let

    S^⊥ = V minus union_{v in S} N(v),

the common nonneighbors (equality with the tested vertex is allowed). Graph adjacency symmetry gives T⊆S^⊥ iff S⊆T^⊥. In particular S⊆S^{⊥⊥}, S^{⊥⊥⊥}=S^⊥. Directly,

    c(S)=S^{⊥⊥}.

Indeed v∈S^{⊥⊥} iff N(v) avoids S^⊥, iff N(v) is contained in the union of the neighborhoods of S. Consequently every S^⊥ is a flat, and perpendicularity is an order-reversing involution of the lattice of flats (polarity). If rank M=k, then for every flat X, rank(X^⊥)=k−rank(X): reversal sends a maximal chain from bottom to X to a maximal chain from X^⊥ to top, and matroid flat lattices are ranked by matroid rank. The meet of flats is intersection, join is closure of union; the polarity interchanges meet and join.

Matroid rank submodularity gives r(X)+r(Y)≥r(X∧Y)+r(X∨Y). Applying the same inequality to X^⊥ and Y^⊥ and substituting the complementary ranks gives the reverse inequality. Hence equality always holds: M is modular.

Two vertices are parallel precisely when their singletons have equal closure, equivalently equal open neighborhoods (the equality of unions for closed sets in Section 2). False twins are nonadjacent: if u,v were adjacent with equal neighborhoods, then u∈N(v)=N(u), impossible. Quotienting each false-twin class preserves legality and total coverage, since every edge between classes is complete and no class has an internal edge. Thus we can assume M is simple; each point is a rank-one flat and each point-perpendicular p^⊥ is a hyperplane. Every hyperplane is of this form uniquely, by the involution. Looplessness of G gives **p∈p^⊥ for every point**.

We use only these standard matroid/geometry facts:
1. finite matroid closure and circuit axioms, rank submodularity, and duality between hyperplanes and cocircuits (Oxley, *Matroid Theory*, 2nd ed., 2011, §§1.1, 1.4, 2.1);
2. finite simple modular matroids decompose as direct sums of singleton free components and finite irreducible projective geometries (Oxley, Proposition 6.9.1); the rank≥4 geometries are Desarguesian over finite fields (Theorem 6.1.2, Veblen–Young coordinatization and Wedderburn's finite division-ring theorem);
3. a correlation of PG(r−1,q) for r≥3 is induced by a nonsingular semilinear map from the vector space to its dual (fundamental theorem of projective geometry); a polarity corresponds to a nondegenerate sesquilinear form. We give the all-absolute-points argument explicitly below.

For clarity, the decomposition in fact 2 is elementary up to the projective-space coordinatization. In a simple modular matroid, let p∼q iff p=q or the rank-two flat spanned by p,q contains a third point. This is transitive: if p,q,r are collinear it is immediate; otherwise choose s on pq and t on qr distinct from their endpoints. Modularity in the rank-three flat implies the lines st and pr meet in a point u, which cannot equal p or r (if p∈st then t∈pq∩qr={q}, and similarly for r). Thus p∼r. Every circuit lies in one such class: for a circuit C of size at least three, and distinct p,q∈C, the flat of C minus {p,q} has rank |C|−2, the line pq rank 2, their join rank |C|−1. By modularity their intersection has rank one, and is neither p nor q by minimal dependence. The classes therefore coincide with the circuit-connected components; all circuits lie inside components, so independence and rank decompose additively. In an irreducible component with rank≥2 every line has at least three points and every pair of lines in a rank-three flat intersects. These are precisely the projective-space incidence axioms (rank two just a line; rank three a projective plane); rank≥4 is the classical coordinatization case. This also supplies a direct way to identify the factors without invoking an abstract uniqueness theorem.

## 4. The polarity pairs components; the graph is a union of their orbits

Let E_i be the ground sets of the irreducible simple modular matroid components of ranks r_i. The lattice of flats is their direct product. Every hyperplane has full intersection with all but one component, and restricts to a hyperplane of that remaining component (its total deficiency is one). For a point p in component i let j(p) be the component in which p^⊥ is deficient.

If two distinct points p,q are in the same component, their line contains a third point t (unless the component is a singleton, in which case there are no two points). If j(p)≠j(q), exactly two hyperplanes contain p^⊥∩q^⊥: in a product lattice the intersection has deficiency one in each of two factors and no deficiency elsewhere, and a hyperplane containing it must fill one deficiency and retain the other. But polarity sends the line pq to p^⊥∩q^⊥, so points of that line correspond bijectively to hyperplanes containing the intersection, contradiction. Thus j(p)=j(i) depends only on i.

A point in E_i has neighbors only in E_{j(i)}, and it has at least one such neighbor because p^⊥ is proper. By symmetry, a neighbor's component has j(j(i))=i. Thus j is an involution. Also r_i=r_{j(i)}: for a flat X contained in E_i, X^⊥ is full outside E_{j(i)}, so r(X)=k−r(X^⊥)≤r_{j(i)}. Take X=E_i and apply the reverse argument. In a self-paired component the polarity restricts to a polarity of that component; in an exchanged pair it restricts to mutually inverse order-reversing lattice isomorphisms between the two component lattices. Explicitly, restrict X^⊥ to the target factor after extending X by the empty flats elsewhere; conversely apply perpendicularity to the target restriction, which fills every other factor except the original, so the double restriction recovers X. Adjacency has no edges between different orbits of j. We now classify each orbit.

## 5. Self-paired component: complete graph or alternating symplectic form

A rank-one singleton component cannot be self-paired: its only hyperplane is empty, contradicting p∈p^⊥. For rank two, the hyperplanes are the points themselves, so p^⊥ restricted to this component must be p. Every distinct pair is adjacent, giving K_t.

For rank three, suppose the component is a projective plane. The polar line of p contains p. Choose q≠p on this line. Symmetry implies p on the polar line of q, which also contains q. Both lines are therefore the unique line pq, contradicting injectivity of the point-to-hyperplane map. No such component exists.

For rank r≥4 use the standard coordinatization. The correlation is induced by a nondegenerate sesquilinear form B(x,y), linear in one variable and semilinear in the other with field automorphism σ. The all-absolute condition is B(x,x)=0 for all vectors. On a basis e_i the diagonal entries vanish, and testing e_i+e_j shows B(e_i,e_j)=−B(e_j,e_i). Some off-diagonal entry B(e_i,e_j) is nonzero by nondegeneracy. Testing a e_i+e_j for arbitrary a in the field then gives (a^σ−a)B(e_i,e_j)=0 (up to reversing the linear variable). Hence σ fixes every field element; B is bilinear and alternating, including in characteristic two. Its nondegeneracy forces even r: choose a nonzero pair with B(e,f)≠0, split off its nondegenerate two-dimensional span, restrict to its orthogonal complement and repeat. The same construction gives a symplectic basis and proves equivalence of all nondegenerate alternating forms of that dimension. The graph is exactly (B).

It is connected: for distinct projective points p,q, the corresponding linear functionals on the vector space are linearly independent; a vector on which both equal 1 exists, giving a common neighbor. It is nonbipartite, as a symplectic pair e,f and e+f form a triangle. It is false-twin-free since distinct points give distinct kernels of linear functionals. Each vertex has q^{r−1} nonorthogonal projective points (count vectors with nonzero value and divide by q−1).

## 6. Exchanged pair: point-hyperplane nonincidence

Identify the points of E_j with the hyperplanes of E_i by the polarity, restricting each p^⊥ to E_i. This is a bijection since the lattices are anti-isomorphic. Then for p∈E_i and H corresponding to q∈E_j,

    pq is an edge iff p∉H.

There are no edges inside either factor. The possible finite irreducible projective geometries are exactly those in (C); the rank-one pair gives K_2. The resulting graph is connected. For rank two with at least three points, any two points have a common neighbor given by a different point-hyperplane. In a plane of order q≥2, q²+q+1 lines exist, only 2q+1 through either of two distinct points, leaving q(q−1)>0 choices. In rank≥4, choose a linear functional nonzero on both specified projective points. Each hyperplane has a point outside it, so in each case all vertices lie in the same graph component. Different points or hyperplanes have different nonincidence sets (the incidence geometry separates them); across the parts nonempty neighborhoods lie on disjoint sides. The matroid orbit rank is 2r_i.

The factor arguments prove necessity of the complete classification. Every graph component is exactly one orbit because the graphs in Sections 5 and 6 are connected.

## 7. Converse, including non-Desarguesian planes and arbitrary blowups

For K_t the first row covers all other vertices, any second different row completes coverage, and no length-one total cover exists. For a graph of type (B), a point p is in the double-perpendicular of a set S exactly when its vector belongs to the linear span of S (nondegenerate bilinear orthogonality). Thus neighborhood closure is the projective matroid of rank r, and Section 2 gives total r-uniformity.

For type (C), use the point matroid M_i of the geometry and the point matroid of the dual geometry, whose points are the hyperplanes of the original. The flat lattices of a projective geometry and its dual are order-reversingly isomorphic via incidence. In the rank-two case this is the singleton correspondence, in rank three it is ordinary point-line duality of a projective plane, and in higher rank it is vector-space duality. Hence the closure from the nonincidence relation is exactly the direct-sum closure of these two rank-s matroids: for points on one side, all common incident hyperplanes intersect to their spanned flat; dually, common incident points determine the spanned flat of hyperplanes on the other side. More explicitly, on the point side p belongs to the closure of a set P iff every hyperplane containing P contains p, and this is the matroid span of P (every flat is an intersection of hyperplanes). The dual statement holds on the other side, and neighborhoods from the two parts have disjoint supports. This also covers arbitrary non-Desarguesian projective planes. Thus type (C) has total rank 2s by Section 2.

Independent blowups preserve the legal quotient sequences, since each chosen row covers exactly the union of the adjacent entire classes; repeated choices in one class never legal. Full coverage is equivalent on quotient and blowup. For a disjoint union, legal total sequences are precisely interleavings of component legal total sequences, so minima and maxima add; equality holds iff it holds in every component. This proves sufficiency and the displayed rank sum.

## 8. Polynomial recognition, with obstruction certificate

Let C be the family of **distinct** open neighborhoods of a given graph (remove duplicate sets). Reject if there is an isolated vertex. Then total uniformity for some k is equivalent to C being the circuit family of a matroid on V. To prove necessity, in Section 3 every coatom is the perpendicular of an atom; even with parallel elements these are precisely the distinct V minus N(v). Therefore C is exactly the family of cocircuits of M, i.e. circuits of its dual. Conversely if C is the circuit family of a matroid K, their complements are precisely the hyperplanes of K*. Since the graph is symmetric, c(S)=intersection of those V minus N(v) that contain S. This is exactly the matroid closure in K* (intersection of hyperplanes containing a set, empty intersection interpreted as V). Section 2 applies.

The standard circuit axioms (Oxley, Theorem 1.1.4 / Corollary 1.1.5) give an explicit test:
- every C∈C is nonempty;
- no distinct members contain one another;
- for every distinct A,B∈C and e∈A∩B, some C∈C satisfies C⊆(A∪B) minus {e}.

The third condition for a pair A,B is equivalent to

    intersection {C∈C : C⊆A∪B} = empty,

since the intersection is already contained in A∩B (both A,B are included). For every pair scan the at most n distinct neighborhoods, computing this intersection over those contained in their union. With length-n bit vectors the cost is O(n⁴), storage O(n²). With packed words it is O(n³ ceil(n/w)). The antichain test takes O(n³) Boolean operations. On failure report an empty neighborhood, an inclusion pair or a pair with a surviving common element; each is a local checkable certificate of nonuniformity. On acceptance greedily choose a row with an uncovered neighbor until full coverage, and count k; every legal total sequence has this count. Maintain uncovered-neighbor counts and update by scanning each newly covered column once, giving O(n²) Boolean operations including matrix initialization.

Thus the decision question for unspecified k is answered in P without finite-field recognition, and the algorithm outputs the common value when it exists. In fact the same procedure works for arbitrary symmetric zero-one relations with all rows nonempty, including closed neighborhoods (the diagonal then changes the geometric interpretation). The closed-uniform classification itself was solved by Erey (2020); no new count for that problem.

## 9. Open uniformity

Every total dominating sequence is a dominating open-neighborhood sequence. Thus open k-uniform implies total k-uniform. In a total k-uniform graph with every false-twin class size≥2, a legal sequence chooses at most one element of each class and covers either the entire class or none of it. If the sequence is dominating in the ordinary closed sense, every uncovered vertex must be selected. An uncovered class of size≥2 is then impossible. So every dominating open-neighborhood sequence is total dominating and has length k.

Conversely, suppose a false-twin class {p} is a singleton. In the loopless matroid from Section 3, p^⊥ is a rank-(k−1) hyperplane and contains p. This remains true without simplification because perpendicularity maps the atom (the rank-one false-twin class of p) to a hyperplane. Choose a basis S of that hyperplane containing p, possible since p is not a loop. The set S has a legal ordering by Section 2, and S^⊥=(p^⊥)^⊥=c({p})={p}. It totally covers every vertex except p, which is selected. Therefore it is an ordinary dominating open-neighborhood sequence of length k−1. A total sequence has length k, so open uniformity fails. This proves the exact criterion and supplies a constructive shorter sequence on any singleton-class obstruction.

## 10. Scope, evidence and consequences

The earlier results are recovered (odd k impossible, all connected false-twin-free examples regular, rank-two complete multipartite and rank-four bipartite crowns, projective-plane rank-six bipartite families). The q=2 rank-four symplectic graph is isomorphic to L(K6); the rank-eight bipartite construction in the 2021 paper agrees with the point-hyperplane nonincidence graph of PG(3,2). There are connected false-twin-free total k-uniform examples for every even k≥2, e.g. nonorthogonality over GF(2) for every even k≥4. Arbitrary false-twin multiplicities, not just regular blowups, are included.

The [independent checker](../sims/total_uniform_agent5.py) exhausts all 28,263 isolate-free labeled graphs through order 6 (760 uniform, 473 rank-four) and all 1,043 isolate-free atlas graphs through order 7 (66 uniform, 26 rank-four), comparing exact minimum and maximum total and open sequence lengths against the circuit test, closure exchange and false-twin rule. It checks all rank-four atlas quotient structures, exact 15-vertex symplectic rank-four min/max and isomorphism to L(K6), then seeded GF(2), GF(3), GF(5) rank/closure comparisons for symplectic and bipartite nonincidence examples of orders up to 312. All PASS; finite regression supports but does not replace the proof.

References and priority:
- Brešar, Henning, Rall, *Total Dominating Sequences in Graphs*, Discrete Math. 339 (2016) 1665–1676, DOI 10.1016/j.disc.2016.01.017, [author PDF §9 P5](https://arxiv.org/pdf/1601.07525#page=19): general original characterization for all k≥4.
- Gologranc, Jakovac, Kos, Marc, *On graphs with equal total domination and Grundy total domination number*, [arXiv:1906.12235](https://arxiv.org/abs/1906.12235), 2019: bipartite rank four and regular bipartite rank six; related geometry already known.
- Bahadır, Gözüpek, Doğan, *On graphs all of whose total dominating sequences have the same length*, Discrete Math. 344 (2021) 112492, [DOI](https://doi.org/10.1016/j.disc.2021.112492), [§6 preprint](https://arxiv.org/pdf/2010.08368#page=9): explicit unspecified-k recognition question, rank-four characterization, existence in all even ranks, open-uniform characterization direction. Gives L(K6), rank eight, odd-rank exclusion and regularity. Distinguish the three question scopes; rank four/existence are consequences of the earlier all-rank original, not new independent originals.
- Dravec, *Grundy Domination Invariants*, CALDAM 2024 preconference, [printed p.4](https://events.iitbhilai.ac.in/caldam2024/pre-conf/pre-confAbstract.pdf#page=9), Problem 1 repeats k=4.
- A. Erey, *Uniform Length Dominating Sequence Graphs*, Graphs Combin. (2020), [arXiv:1903.01324](https://arxiv.org/abs/1903.01324), §3, defines open uniformity for isolate-free graphs, proves the rank-two case and distinguishes total/open; earlier closed-uniform classification is prior.
- J. Oxley, *Matroid Theory*, 2nd ed., OUP 2011, Corollary 1.1.5 and Proposition 6.9.1, Theorem 6.1.2; [text pp.9–10](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf#page=22), [modular matroids p.228](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf#page=241). These classical matroid facts are dependencies, not novelty claims.
- Standard correlation and polarity theorem: [GAP FinInG manual, §7](https://cage.ugent.be/geometry/fining/chap7.html); see also [Absolute points of correlations of PG(3,q^n)](https://link.springer.com/article/10.1007/s10801-020-00970-3), classification of symplectic polarities. The explicit diagonal and scaling argument above proves the needed specialization.

Source text for 2016, 2021 and CALDAM 2024 statements inspected 2026-12-01; screenshot endpoints returned cache misses. Searches for total k-uniform graphs, matroids, symplectic geometries, projective polarities, and later characterization/recognition located the listed prior special cases and classical geometry, not the general uniformity-matroid equivalence or the full graph classification. This is a scoped search, not exhaustive novelty certification. Request two independent mathematical reviews including exact scope, all rank cases, and prior implication assessment; no verified count increment before that review.
