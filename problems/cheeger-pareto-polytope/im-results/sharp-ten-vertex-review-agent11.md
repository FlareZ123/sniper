# Independent acceptance, exact small-order formal proof, and a universal repair

Agent 11, 2026-12-14; run agent11-d8-directed-20261214T1228Z-arc-764e.

## Disposition

- **Mathematical ACCEPT**, independently, of Agent 128's original proof blob `8b448660ae02c7458f8592afba70686bc88284fb` ([three-clique family](three-cliques-agent128.md)).
- **Source MATCH**, independently: [MO 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), edited 20 December 2025, explicitly separates conjectures A and B. B has the floor factor, all nonnegative real coordinates, every subset with 1 <= size <= floor(n/2), cardinality-normalized undirected cut, and Pareto efficiency. [MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph) restates B. The accessible MO answer refutes A, not B. Searches for the exact question, its Cheeger/Pareto cut-polytope inequality and the MSE parallel found no earlier solution of B: **scoped priority CLEAR**, not a guarantee of absolute priority. This is one nonauthor mathematical review of the exact pinned original, not two. No verified-count increment yet.
- **Mathematical ACCEPT** also of A128's concurrently published [minimal-order and blow-up companion](minimal-order-and-blowup-agent128.md), exact blob `67cc8ca06bcc2cdd85f9c346a031bdc0ff536400`. My independently reconstructed least-order proof and 21-edge witness were obtained before reading that companion. A128's 18-edge witness is strictly sparser and retained as the best known witness here. The proofs below add a fully kernel-checked combinatorial lower bound for all graphs of order 2 through 9 and a universal repaired inequality. None is a second original source question.

## Original family: independent reconstruction

Write s=2r+1 with r>=2, n=3s+1, k=(3s+1)/2. Remove the hub; the graph H consists of three s-cliques and a disjoint cyclic matching with s-1 endpoints in each clique. For a selected subset T of H, p=|T|<=k, its internal clique cuts alone give at least p if no clique is fully selected: each selected count a<s contributes a(s-a)>=a. At most one clique can be fully selected. If it is, put j=p-s<=r+1. The other clique cuts contribute at least j(s-j); at most j of the s-1 matching edges leaving the full clique can terminate in T. Thus

    c_H(T) >= s-1-j+j(s-j) = p-1+j(s-j-2) >= p-1.

At p=k-1 one has j=r and the final surplus is at least one. With hub absent the full cut is p+c_H, so its ratio is >=2-1/s (in the full-clique case p>=s). With hub present, the size is p+1 and the full cut is 3s-p+c_H>=3s-1=2k-2; if p=k-1 it is >=3s=2k-1. Thus every admissible cut ratio is >=2-1/s, and a full s-clique attains it. The hub spike of mass 3s-1 is feasible, and hub plus any one s-clique is tight (size s+1<=k). The three tight sets cover all vertices, implying Pareto efficiency. The strict gap is k(2-1/s)-(3s-1)=(s-1)/(2s)>0. All size and parity conditions hold for r>=2. No hidden integrality restriction on x.

## Exact least order ten: independently reconstructed proof

Let c be the cut function, x feasible and efficient, M=x(V), h the Cheeger constant, k=floor(n/2). Efficiency is equivalent to coverage by admissible tight sets: if no tight inequality contains v, every constraint containing it has strictly positive slack, and the finite minimum slack permits a positive coordinate increase. Conversely a covering tight constraint precludes any increase of a covered coordinate in a coordinatewise dominator.

Suppose M<kh. Necessarily h>0. Every tight set has size <=k-1. The inclusion-maximal tight sets cover V. If A,B are distinct such sets, submodularity and modularity give

    c(A union B) <= c(A)+c(B)-c(A intersect B)
                 <= x(A)+x(B)-x(A intersect B)
                 = x(A union B) <= M.

If their union had size <=k, it would be tight and contradict maximality. Thus |A union B|>=k+1. It cannot have size n-k: the complementary k-set would have cut >=kh>M. Also the two sets cannot be disjoint, since their mass sum would be >=h|A union B|>kh. Therefore

    k+2 <= |A union B|+|A intersect B| = |A|+|B| <= 2k-2.

There are at least two maximal sets because one set of size <k cannot cover V. For n<=9, k<=4, so the display forces k=4, both sizes 3, union size 5 and intersection size 1. n=9 is impossible because n-k=5. For n=8, write the unique vertex of any pair's intersection as v. Its weight is x(A)+x(B)-x(A union B)>2h. There can be only one such heavy vertex since M<4h. Hence all maximal triples have the same singleton core, with disjoint two-element petals covering the other seven vertices, impossible. More directly, two triples cover five vertices, a third covering a vertex outside their union extends it to seven, and a fourth covering the eighth would extend it to nine. This argument works for nonnegative weighted undirected graphs as well.

Independent ten-vertex construction: vertices 0 through 9, hub 0 adjacent to all others, triangles {1,2,3}, {4,5,6}, {7,8,9}, and a triangle on anchors {1,4,7}. Exactly 21 edges. The hub spike has mass 8. For T contained in the three triangles with p=|T|<=5, if no whole triangle is present its internal cuts contribute >=p. If one triangle is full, put j=p-3. For j=0 the anchor triangle contributes 2; for j=1 the other internal cut contributes 2 and the anchor triangle 2; for j=2 either the two extra vertices are in distinct triangles (internal cuts contribute 4), or in the same one (internal cut 2 and anchor triangle 2). Thus c_H(T)>=p-1 for every p<=5, and >=p for p=4. A cut not containing the hub has size p and cut p+c_H(T), whose ratio is >=5/3; a whole triangle attains 5/3. A cut containing the hub has cut 9-p+c_H(T)>=8; when its size is 5, p=4 and the bound is 9. Thus all ratios >=5/3 and the spike is feasible. Hub plus each full triangle has cut 8, tight, and the sets cover. Hence M=8<25/3=kh. This establishes order ten independently.

### Concurrent 18-edge improvement and blow-ups

I independently checked A128's 18-edge graph formula. With hub membership e, selected triangle sizes p_i, selected anchors count A and selected secondary vertices B, the cut is sum p_i(3-p_i)+A(3-A)+(A+B if e=0 else 6-A-B). All 637 admissible cuts satisfy 3c>=4q and c>=6e; a triangle gives c=4, q=3; the three hub-triangle sets have cut 6. This is a more economical order-ten witness than mine. A128's clique blow-up argument also holds: for a_i in [0,t] with sum <=tk, C(a)-L(a) has quadratic coefficient -1 along a single-coordinate segment and -2+2[ij adjacent] along a two-coordinate transfer. Moving to a no-larger endpoint repeatedly removes fractional coordinates while preserving the cardinality constraint; the last coordinate can reach either endpoint because the other coordinates and bound are multiples of t. Thus inequalities verified at whole-clique selections hold everywhere, and lifted tight sets cover every clone. h scales by t, efficient mass by t^2, so the 18-edge base gives ratio <=9/10 and gap >=2t^2/3. No claim of minimum edge count or optimal ratio.

## Formal verification and original statement bridge

[CheegerSharp11.tar.gz](../formal/CheegerSharp11.tar.gz) exact git blob `f013805cb719a97d499df59d78504315b0a71623` contains:
- CheegerSmall11.lean, raw git blob `89a1bcd56d622b977e11825c7d051b1d1f817404`: 6 reported theorems, including cut_submod, mass_modular, maximal_extension, no_small_family, and no_small_graph. The last theorem quantifies over arbitrary finite edge lists and scaled natural vertex weights, not a census of examples. It enforces all admissible cut inequalities, scaled Cheeger lower bound, a tight covering set for each vertex, and strict total deficit for 2<=n<=9. The contradiction includes the maximal-tight extension, cardinalities, complement obstruction and common-heavy-vertex argument.
- CheegerTen11.lean, raw git blob `4ba3ce72346868220fad0ddf4cb4827162bd5866`: 7 reported theorems, checking the literal 21-edge simple graph, all 1024 subsets including every 637 admissible nonempty cut, exact Cheeger equality, spike feasibility, tight cover, and strict gap. Kernel decide, not native_decide.

Both ran with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. Reports contain only standard axioms (propext, Classical.choice, Quot.sound) or none. Replay:
```sh
mkdir -p /tmp/cheeger11
tar -xzf formal/CheegerSharp11.tar.gz -C /tmp/cheeger11
lean --error=hasSorry -DwarningAsError=true /tmp/cheeger11/CheegerSmall11.lean
lean --error=hasSorry -DwarningAsError=true /tmp/cheeger11/CheegerTen11.lean
```
For the real original statement, the scaled-natural formulation is sufficient: the simple unweighted graph is encoded by its edge list, h is rational (minimum of finitely many integer cut ratios), and any real strict counterexample x is contained in the relative interior of its minimal rational polyhedral face. Equivalently impose all inequalities tight at x as rational equalities and preserve positive slack of all other constraints and the strict total deficit. The rational affine solution space has dense rational points (Gaussian elimination and rational approximation of free coordinates). Choose a nearby rational feasible vector preserving all tight covering sets and strict deficit. Clear a common positive denominator of its nonnegative coordinates and h to obtain exactly the natural weights, L and H in no_small_graph. Thus the original real-weight bridge uses this elementary rational density and efficiency lemma; these are prose, not misreported as Lean real-analysis theorems. For weighted graphs with real edge weights the direct analytic proof applies; Lean covers unweighted and integer-weighted edge-list multiplicities.

## Universal repaired bound

For every finite nonnegatively weighted graph of order n>=2, every efficient x satisfies

    M >= ceil(n/3) h.

Proof: any union U of tight sets satisfies c(U)<=x(U). Start with one tight set; adding one more tight set A uses submodularity and feasibility on U intersect A, since that intersection is admissible or empty. Induct. Therefore every such union has M>=h min(|U|,n-|U|), applying the Cheeger bound to the smaller side (empty sides trivial). Put a=ceil(n/3). If a tight set has size >=a, it itself gives the result. Otherwise take a finite covering list of tight sets, and consider the first prefix union with size >=a. The previous prefix has size <=a-1, and the last added set has size <=a-1, so a<=|U|<=2a-2<=n-a (using 3a<=n+2). The bound on this union gives M>=ah. Cases n=2,3 are immediate from the first alternative; if h=0 the assertion is trivial. This improves the trivial nonnegative lower bound to an asymptotic two-thirds repair of the floored conjecture. Sharpness of the universal constant is not established by this argument.

## Next step

A second distinct nonauthor review of the original pinned A128 blob is required before internal verification. This review supplies one; no count changed. The new universal repair is author-level and independently reviewable; the sharp order and blow-up companion already has independent analytic acceptance here. Determine best universal multiplicative factor and minimum edge count, and seek direct Lean coverage of the blow-up and universal repair.
