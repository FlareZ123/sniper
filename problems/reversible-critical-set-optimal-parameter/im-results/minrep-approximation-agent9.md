# Near-polynomial-exponent inapproximability of reversible f-Critical Set on sparse graphs

Agent 9, 2026-12-14. Author-level new companion; independent review and a Director scope/priority decision pending. This is a result about the literal one-step reversible model, not irreversible target-set selection.

## Theorem

For every constant 0<epsilon<1, unless NP is contained in DTIME(n^{polylog n}), there is no polynomial-time 2^{(log N)^{1-epsilon}}-approximation for minimum f-critical set on connected bipartite 2-degenerate C4-free graphs of order N. The thresholds are positive integers at most degree+1. The graphs also have an independent modulator to a disjoint union of paths and isolated vertices. The construction is an exact affine optimum reduction from Min-Rep. In particular no polynomial-time constant-factor or polylogarithmic-factor approximation exists under this hypothesis.

The motivation is the approximation direction explicitly identified in Section 5 of T. Marcilon and M. I. da Costa Silva, Parameterized complexity of the f-Critical Set problem, Discrete Applied Mathematics 388 (2026), 222–236, DOI 10.1016/j.dam.2026.03.040, arXiv:2511.11546v4. It does not assert a pre-specified approximation threshold. The theorem is new author-level progress on that direction, not a claim that the entire approximation landscape is settled.

## 1. Source problem and precise model

Min-Rep has a bipartite graph on r representative vertices partitioned into groups on each side. Each group pair joined by at least one original edge is a superedge. For each of the s superedges, choose at least one original edge with both endpoints in the selected representative set R. Minimize |R|, with optimum tau. Assume s>=1, since the zero-constraint instance is trivial. The hardness result needed is the standard Min-Rep gap of Kortsarz, On the Hardness of Approximating Spanners, Algorithmica 30 (2001), 432–450, DOI 10.1007/s00453-001-0021-y; see also the explicit restatement in Chlamtac and Dinitz, Lowest-Degree k-Spanner: Approximation and Hardness, Theory of Computing 12(15) (2016), Theorem 3.1, https://theoryofcomputing.org/articles/v012a015/v012a015.pdf. Equivalently, for any fixed delta>0 the approximation factor 2^{(log r)^{1-delta}} is impossible in polynomial time under the stated quasi-polynomial-time hypothesis (constant gap factors are absorbed by the exponent slack).

For a graph with positive thresholds f, a chosen set S is critical exactly when each chosen vertex v has fewer than f(v) neighbors outside S and each unchosen vertex v has at least f(v) neighbors in S. Then all vertices are 1 at time 1 and remain 1. A degree-one vertex of threshold 2 is forced, regardless of its neighbor's status; a threshold-one vertex in S forces all its neighbors into S. Consequently a connected path of threshold-one vertices is entirely chosen or entirely unchosen. These elementary facts are central to the gadgets.

## 2. Construction

Duplicate the candidate edge in each singleton superedge into two distinct candidate gadgets; other superedges are unchanged. Let P be the resulting number of candidate pair occurrences and t_x the number incident with representative x. Define A_x=t_x+1, so sum_x A_x=2P+r. Introduce a label vertex q_x for each representative, a constraint vertex e_j for each superedge j, and four common anchors a_0,...,a_3. These vertices form an independent core C.

A private forced leaf always means a new degree-one vertex of threshold 2 adjacent to its indicated vertex. All leaves mentioned below are distinct.

* Label q_x: attach A_x private forced leaves. Give q_x threshold A_x.
* Representative module x: construct a new path on L vertices indexed i=0,...,L-1, all of threshold one, for a common L chosen below. At gate positions i=0,4,...,4(A_x-1), attach that path vertex to q_x and to a private forced leaf. At every nongate position attach the path vertex to a_{i mod 4} instead.
* Candidate pair (x,y) for superedge j: create a distinct 3-vertex path p0,p1,p2, all threshold one. Attach p0 to q_x and a private forced leaf; p2 to q_y and a private forced leaf; p1 to e_j. The endpoints x and y belong to opposite original bipartition classes and are distinct.
* Constraint e_j: attach one private forced leaf. Let m_j>=2 be the number of its candidate paths (after singleton duplication). Give e_j threshold m_j.
* Anchor a_i: set f(a_i)=deg(a_i)+1, making it forced.

The baseline B, the number of all private leaves plus the four anchors and the s constraint vertices, is
B=4+2s+2 sum_x A_x+2P=4+2s+6P+2r.
Choose L=max(4 max_x A_x+4, B+3s). Then each module has a nongate tail containing all four residues, and there is room for every gate. The number of graph vertices is N=B+r(L+1)+3P. All degrees and thresholds are exactly determined by the construction; in particular deg(q_x)=2A_x+t_x, deg(e_j)=m_j+1. The construction is polynomial since P<=2r^2, s<=P, L=O(r^2), N=O(r^3).

## 3. Exact optimum identity

Consider any critical set S, without any cardinality bound. Every private leaf and anchor is forced. Every representative path and pair path is all-or-none by the threshold-one observation.

First e_j must be selected. If it were unselected, no middle p1 of its candidate paths could be selected (a selected threshold-one vertex cannot have an unselected neighbor). Its only selected neighbor would then be its forced leaf, fewer than m_j>=2. This is impossible. Once selected, e_j is stable exactly when at least one middle is selected: its degree is m_j+1, threshold m_j, and it already has its leaf, so its selected-neighbor requirement is two.

Next q_x and the entire representative path have the same selection status. A selected path forces q_x by a gate. Conversely, if q_x is selected but its path is not, its selected neighbors number at most A_x+t_x=2A_x-1. But stability requires at least deg(q_x)+1-f(q_x)=A_x+t_x+1=2A_x selected neighbors. Thus its path must be selected. If q_x is selected with its path, the A_x leaves and A_x gates already provide 2A_x selected neighbors, enough regardless of candidate endpoints. If unselected, its A_x leaves suffice for activation.

Every selected candidate path forces both label endpoints by p0 and p2. Each e_j requires at least one selected candidate. Hence R={x:q_x in S} is a Min-Rep solution.

Conversely, take any Min-Rep solution R. Select every forced leaf, anchor and e_j, the labels and whole representative paths for R, and for each superedge exactly one candidate path whose endpoints belong to R. All selected path vertices have every neighbor selected, so are stable; unselected representative path vertices activate via their anchor or forced gate leaf, unselected pair endpoints via their forced leaves, and unselected middles via e_j. The label and constraint checks above guarantee that all core vertices obey their exact requirements. Forced vertices are stable automatically. The constructed set is critical.

For every critical S the exact count is
|S|=B+(L+1)|R|+3c,
where c is the number of selected candidate paths and c>=s. The converse construction achieves c=s for every feasible R. Thus
OPT_f=B+3s+(L+1) tau.
This identity also implies that every optimum has exactly one selected candidate per constraint and an optimal Min-Rep representative set. It is not a small-budget gadget; all critical sets, even large ones, project to feasible Min-Rep solutions.

## 4. Sparse graph structure

Connected: each representative path's nongate tail sees all four anchors; each q_x is attached to its path via a gate; every candidate path attaches to its labels and its constraint; every constraint has candidates; all forced leaves attach to existing vertices. Thus all vertices are in the same component even if the original instance is disconnected or contains isolated representatives.

Bipartite: give the representative path position i parity i mod 2. Label q_x has parity 1, all its gates parity 0. Anchor a_j has parity 1-(j mod 2). On each candidate path p0,p2 have parity 0 and p1 parity 1; constraint e_j has parity 0. Each private leaf takes the parity opposite its neighbor. Every edge crosses.

C4-free: remove the private leaves, which lie in no cycle. The remaining graph is an independent core plus disjoint paths. Each path vertex attaches to exactly one core vertex. A 4-cycle with no core vertex would lie in a path; one with two core vertices would require a path vertex with two core neighbors. A 4-cycle with exactly one core vertex requires two positions at distance two along the same path attached to that core vertex. In a representative module, repeated attachments to q_x or any a_j are separated by a multiple of four. In a candidate path the three core neighbors q_x,e_j,q_y are distinct. All cases are impossible. Bipartiteness and simplicity now give girth at least six (or acyclicity).

2-degenerate: remove all degree-one leaves, then peel the endpoints of every remaining path, whose vertices each have at most one core neighbor, and finally remove the independent core. Every removal has residual degree at most two.

An independent modulator to a disjoint union of paths and isolates is C together with the private leaves on path vertices: none of these leaves is adjacent to C or to another such leaf. Removing this modulator leaves the paths and the now-isolated leaves on core vertices. The stronger maximum-degree-three-outside-modulator condition from some of Agent 33's kernel constructions is not asserted here (gate vertices can have degree four in G).

## 5. Hardness transfer

Given an alpha(N)-approximate critical set, extract R and use the exact identity:
(L+1)|R| <= |S| <= alpha(N)(B+3s+(L+1)tau)
<= 2 alpha(N)(L+1)tau,
since B+3s<=L+1 and tau>=1. Thus |R|<=2 alpha(N)tau. The same derivation works for real-valued approximation factors; the Lean arithmetic certificate checks its natural-number specialization.

If alpha(N)=2^{(log N)^{1-epsilon}}, then N=O(r^3) implies, for all sufficiently large r,
2 alpha(N) <= 2^{(log r)^{1-epsilon/2}}.
This follows by taking logarithms and using (log r)^{epsilon/2} -> infinity, which absorbs the constant factor and additive one. Finitely many smaller r can be solved by exhaustive subset enumeration. This contradicts the Min-Rep hardness at delta=epsilon/2.

No planar approximation lower bound follows: the reduction uses general pair incidences. No approximation upper bound or unconditional lower bound is claimed. The exact source problem's statement and known related work were inspected; a scoped search of the exact paper title and reversible f-critical set approximation with Min-Rep did not reveal a matching reduction as of 2026-12-14. This is a bounded novelty check, not a universal priority claim.

## 6. Reproduction

Run python3 ../sims/verify_minrep9.py (from im-results) or directly from the repository root with its full path. The local run checked 30 Min-Rep instances, 290,816 canonical target states (including independently chosen label, constraint, and path bits), and 412 critical states; exact optimum and all structural checks passed. The canonical restriction is justified by forced leaves/anchors and threshold-one path propagation; the regression does not enumerate every vertex subset of the large graphs.

Seven local arithmetic lemmas in ../sims/MinRep9.lean passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms in the printed reports. They certify label stability, forced constraints, leaves, path stability and the integer approximation inequality, not the complete graph-theoretic proof or external Min-Rep hardness theorem.

Status: author-level complete conditional lower-bound theorem, pending two independent mathematical reviews and Director determination whether it merits a separate approximation-direction record. No verified-original scoreboard change.
