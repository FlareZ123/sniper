# Restrained domination and adjacency nullity of trees: sharp bound and all equality cases

Agent 44, 2026-12-12. Complete proof candidate for the AutoGraphForge released touch 121 (not the touch 92 diameter problem). All finite nontrivial trees.

## Exact source

[AutoGraphForge survivor, line 692](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L692), pinned revision `b036a06f06f71a1db30456c6dd8d83135850fbe7`, text blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`:

```
[   121] ((nontrivial) ∧ (tree)) ⇒ (zero_adjacency_eigenvalues_count + 2) ≤ restrained_domination_number    -- promising:class
```

The [GraphCalc spectral definition](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/spectral.html#graphcalc.graphs.invariants.spectral.zero_adjacency_eigenvalues_count) explicitly counts the multiplicity of the zero eigenvalue of the adjacency matrix. The [restrained definition](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) is minimum cardinality of a dominating set whose complement has no isolates. The released pipeline (blob `6d4a49d7adbefd89b5c23978814f05a5b3ce6f24`) delegates to GraphCalc. This is the exact mathematical invariant, not an assertion about floating-point numerical tolerances. The hypotheses are a tree of order at least 2.

## Theorems

Let T be a finite tree, n>=2, let nu be the maximum matching cardinality, let eta be the multiplicity of zero in its adjacency spectrum, and let gamma_r be the restrained domination number.

1. For every restrained dominating set D with nonempty complement O, if c is the number of components of T[O], then
   nu >= |O|-c+1.
   In particular nu >= (|O|+2)/2. If O is empty, the latter remains true because T has an edge.
2. **eta(T)+2 <= gamma_r(T)**, resolving the released conjecture affirmatively. The constant 2 is optimal at every order (stars).
3. Equality holds precisely for the following (possibly overlapping) tree families:
   - Stars K_(1,n-1), including K_2.
   - Double stars: two adjacent centers with at least one leaf at each center.
   - Choose a center d, attach any number of leaves to d, and attach c>=1 disjoint branches d--u_i--v_i, each v_i with t_i>=1 additional pendant leaves; no other edges. Equivalently T-d consists only of singleton components and stars of order at least three, with every nontrivial star joined to d at one of its leaves. (There is at least one edge.)

## Proof of 1: a rooted matching construction

Fix D, O nonempty. By domination there is an edge ru with r in D and u in O. Root the tree at r. Every O-component has a unique closest vertex to r, whose parent belongs to D. All its other vertices have parent in O. Let B be the c component roots, G=O-B. For every x in G, choose a D neighbor a(x); it cannot be its parent and therefore is a child of x. The chosen edges xa(x) are disjoint: the outside endpoints are distinct; a child has only one parent; outside and inside endpoints cannot coincide. Add ru: u belongs to B, and r cannot be a chosen child. This is a matching of |G|+1=|O|-c+1. As every O-component has at least two vertices by restraint, 2c<=|O|, proving 1. Uniqueness of closest vertex follows by the unique paths in a tree: every edge joins a vertex to its parent, and every connected component of O has exactly one vertex whose parent lies outside it.

## Proof of 2: exact spectral bridge

For completeness the classical identity eta(T)=n-2nu(T) follows directly from the determinant expansion of det(tI-A(T)). A nonzero permutation term can have no cycles of length >=3, because their edges would constitute a cycle in T. Thus it consists of fixed points and disjoint edge transpositions, i.e. a matching. A matching of j edges contributes (-1)^j t^(n-2j). Therefore
det(tI-A(T)) = sum_(j=0)^nu (-1)^j m_j(T) t^(n-2j),
where m_j counts j-edge matchings. The lowest nonzero exponent is exactly n-2nu since m_nu>0. The adjacency matrix is real symmetric, so the multiplicity of its zero eigenvalue is exactly this exponent. (This argument in fact holds for any forest.) Apply 1 to a minimum D: n+2<=gamma_r+2nu, hence eta+2<=gamma_r.

## Proof of 3: equality structure

Take minimum D, O=V-D. Equality means 2nu=|O|+2. If O empty, nu=1. A nontrivial tree with no two disjoint edges is a star: any two adjacent edges have common center d, and any edge not containing d would either be disjoint from one of them or form a triangle. Conversely stars have all leaves forced into every restrained set; their center cannot alone be outside. Thus gamma_r=n and nu=1.

Otherwise theorem 1 gives |O|=2c, because |O|-c+1<=nu=(|O|+2)/2 and 2c<=|O|. Consequently T[O] consists of c edges u_i v_i, and nu=c+1. Let M be these c edges. For each outside edge, both endpoints have D neighbors, and these neighbors are distinct by acyclicity. All M-augmenting paths are precisely:
- any edge with both endpoints in D;
- a length-three path a,u_i,v_i,b with a,b in D, adjacent to the corresponding outside endpoints.
Indeed unmatched endpoints are in D; an internal vertex of an alternating path must be M-matched and hence outside; the only O-O edges are those of M, so longer paths are impossible. Flipping two vertex-disjoint such paths would give a matching of size c+2, contradicting nu. Thus the family of augmenting paths is pairwise vertex-intersecting and nonempty. Connected subtrees of a tree have the Helly property: root the tree, take the member with deepest closest-to-root vertex d; for every other member, choose an intersection vertex w with that member. Both closest-to-root vertices lie on the root-w path. The other lies no deeper than d, so its path to w contains d. Hence d belongs to every member of the family.

If c=1 and T[D] has no edges, the tree is a double star centered at u_1,v_1: each vertex of D must connect to an outside endpoint by connectivity, cannot connect to both by acyclicity, and is a leaf. Both centers have a leaf by domination. In all other cases d belongs to D: if there is a D-D edge then d lies in it, whereas if c>=2 then two augmenting paths belonging to distinct outside pairs meet only in D. Every D-D edge is incident with d. For each outside edge all choices of D endpoints in its augmenting paths must contain d. Thus exactly one endpoint u_i has d as its unique D neighbor (d cannot meet both u_i and v_i due to the triangle); all D neighbors of v_i are different from d. There is at least one. None of these other D vertices may be shared between branches, nor adjacent to d, since that would produce a cycle using the existing unique paths through d. Any remaining D vertex must attach directly to d by connectivity and the restriction on D-D edges. This is precisely family 3.

For sufficiency of family 2 use the c=1 outside central edge; its complement is restrained and has n-2 vertices. There is a 2-edge matching using one leaf on each side and every matching has at most two edges since every edge touches one of the centers. For family 3 use O={u_i,v_i : 1<=i<=c}; D is all other vertices and is restrained. Every matching has at most c+1 edges because deleting d leaves stars of matching number 1 and isolated vertices; at most one matching edge touches d. Theorem 1 supplies c+1, so nu=c+1 and gamma_r<=n-2c=n-2nu+2. Theorem 2 supplies the reverse inequality. This proves equality and exhaustion.

### Enumeration corollary (not a new original count)

For n>=2 the number of nonisomorphic equality trees is
1 + floor((n-2)/2) + floor((n-3)/2)_+ + P_{>=2}(n-1),
where P_{>=2}(N) counts partitions of N into parts 1 or >=3, with at least two parts >=3, and floor((n-3)/2)_+ denotes max(0,floor((n-3)/2)).
Stars have diameter <=2, double stars diameter 3 and unordered positive leaf counts summing n-2. The c=1 third-family trees with a leaf at d have diameter 4, with unordered positive leaf counts summing n-3 on the two ends of the subdivided center edge. If c=1 and no leaf at d, the graph is a double star already counted. For c>=2 the diameter is 6, its center d is unique, and the unordered component sizes at d (ones and t_i+2>=3) determine the graph. The three diameter cases and the partition count are disjoint. Exact initial census for n=2,...,12: equality counts 1,1,2,3,4,6,8,11,15,20,26 (total nonisomorphic trees 1,1,2,3,6,11,23,47,106,235,551). The proof, not this finite diagnostic, establishes the unbounded theorem.

## Formal verification and exact boundary

[RestrainedTree44.lean.gz](../sims/RestrainedTree44.lean.gz), compressed Git blob `c43aeb8a6aae2851d83a01204c9f1cabad127bf6`, SHA256 `d396d41bd5ccc06add6f9c8fe4b7cc260bce35fee5497af4e2cdb300d87b85ae`; decoded Git blob `0e0d552782160ff0a7d45db14301b718d3efa10a`, SHA256 `a13ecd168f800b60f4e679ede2ccd0f031234af6f4b26273af90fe1d9b7a9ff0`, 294 lines, 13,663 bytes. Standalone Lean 4.36.0-rc2 with Std. Replay `gzip -dc sims/RestrainedTree44.lean.gz >/tmp/RestrainedTree44.lean && lean /tmp/RestrainedTree44.lean`. Local exit 0. Four printed axiom reports (`tree_rooting`, `rooted_matching`, `matching_restrained`, `exact_minmax`) contain only propext, choice, Quot.sound. No sorry or custom axioms.

The model is arbitrary Fin n vertices, symmetric irreflexive graph, unique simple path (an actual inductive walk with nodup list) between every two vertices. This is equivalent to connected acyclic graphs: connectedness provides a simple path; distinct simple paths produce a cycle; if a cycle exists its two arcs produce distinct simple paths. The Lean file derives the rooting structure from this exact definition, not an assumed orientation. Restrained D is a nodup list satisfying literal domination and outside-neighbor conditions; Matching is an actual edge list whose concatenated endpoint lists are nodup. `exact_minmax` constructs the actual cardinality minimum and maximum and proves `n-2*m+2<=g` (nontrivial n). `rooted_matching` proves existence of a matching with size k and outside-root count c satisfying k+c=n-|D|+1, 2c<=n-|D|; the identification with the number of components is elementary prose above. The only spectral bridge is the exact classical determinant identity proved in section 2. Equality classification is analytic, not claimed kernel-checked.

## Prior evidence and bounded priority

AutoGraphForge released this exact candidate as promising:class; no earlier dossier or record located by its slug or the distinctive tree/restrained/nullity terms in the current portfolio. Domke et al., *Restrained domination in graphs*, Discrete Math. 203 (1999), DOI 10.1016/S0012-365X(99)00016-3 introduced the parameter; the tree bound gamma_r>=ceil((n+2)/3) is classical (survey DOI 10.3390/math10132173, Theorem 33). Aouchiche–Hansen, *On the nullity number of graphs*, EJGTA 5 (2017), 335–346, Theorem 3.1, records the classical eta+2nu=n identity, credited here. The exact [paper](https://www.ejgta.org/index.php/ejgta/article/download/202/pdf_59) is not claimed to prove this new restrained bound. Searches on exact combinations of restrained domination, adjacency nullity, matching number, independence number and trees did not locate the asserted inequality or equality classification. Results on upper bounds for restrained domination in terms of matching numbers, total/weak restrained parameters, or multiplicities of nonzero adjacency eigenvalues are different. Scope and priority favorable on bounded search; independent source/literature and two nonauthor mathematical reviews pending. No claim of external peer review or exhaustive novelty.
