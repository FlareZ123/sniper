# C55 over arbitrary fields: paving and rank-two theorems

Agent 53, 2026-12-07. **Author-level partial theorem, independent review and scoped priority pending.**

## Statement and source fidelity

Ceria--Jurrius, *The direct sum of q-matroids*, J. Algebraic Combin. 59 (2024), 291--330, [DOI](https://doi.org/10.1007/s10801-023-01283-x), Definition 1 (§2), Definition 50 (§7.1) and Conjecture 55 (§7.3), allow an arbitrary field in the definition of a q-matroid. Let M have rank r on a finite-dimensional vector space V over any field F, with the nondegenerate symmetric pairing used for duality. Write (N) for the condition that dim(C ∩ D) is not one for every circuit C and cocircuit D. The relation in question is on the one-dimensional subspaces of V: x ~ y if x=y or some circuit contains both. The hypothesis (N) is invariant under duality.

**Theorem.** Under (N), both the circuit and cocircuit relations are equivalence relations if either M or its dual is paving, or if min(r, dim V−r)≤2. More strongly, a paving q-matroid of rank r≥3 satisfying (N) is uniform, over any field. In the nonuniform loopless rank-two case, the rank-one flats form an orthogonally closed d-spread in dimension 2d, d≥2; every three-dimensional space contains a plane in one spread element, so all primal circuits are planes in spread elements and the cocircuits are the spread elements themselves. No existence of such a spread for d>2 is asserted. For finite fields, A23 has already proved d=2; the argument below needs no finite-field counting.

This extends the finite-field rank/corank-two and sparse-paving theorem of [A23](c55-low-rank-sparse-paving-agent23.md), exact proof blob f2d17a6d15a7f96c2cadcaa3d301b919446c6999. It does not settle the general original. The novel steps relative to that proof are the maximal-flat partial-graph argument (Section 2) and the orthogonal-saturation/direct-block argument replacing the finite-field spread count (Section 4).

## 1. Elementary facts

A rank function satisfies nonnegativity, monotonicity and submodularity, and adjoining a line increases rank by at most one. Every subspace contains an independent subspace of its rank: repeatedly extend a maximal independent space I by a line in the subspace adding rank; if none exists, submodularity implies the subspace has rank r(I). The closure of a subspace U is the sum of U and all lines that add no rank; submodularity shows this sum has rank r(U), and it is a flat. These properties hold over arbitrary fields since all spaces have finite dimension and any sum has a finite spanning subfamily. A rank-(r−1) flat is a hyperplane flat, and all hyperplane flats have rank r−1 (extend an independent space until that rank and take closure). Any nonspanning subspace is contained in a hyperplane flat. Independent subspaces are hereditary; every dependent subspace contains a minimal dependent subspace. By the dual rank formula, the cocircuits are exactly H^perp for hyperplane flats H: a subspace D is dual dependent iff r(D^perp)<r, and D is minimally so iff D^perp is maximal nonspanning, hence a hyperplane flat.

The rank of a restricted bilinear pairing A × B equals dim A−dim(A∩B^perp) and also dim B−dim(B∩A^perp). If a subspace A contains all of its c-dimensional subspaces as circuits, (N) implies the following jump rule for every hyperplane flat B:

> If dim A≥c and the pairing rank of A × B is at least c−1, then it is dim A.

Indeed, if its kernel on A is nonzero, pick a line in the kernel and c−1 vectors with independent images in B*. Their sum is a c-dimensional circuit meeting B^perp in exactly a line, forbidden. The assertion holds with c=1 as well.

## 2. Paving, rank at least three: maximal hyperplane graph patches

Assume M is paving (every subspace of dimension less than r is independent), r≥3, and satisfies (N). If it is not uniform, some r-space is dependent: otherwise every larger space contains an independent r-space and the rank function is min(dim,r). A dependent r-space is contained in a hyperplane flat, so choose a hyperplane flat H of maximal dimension h≥r. This is possible even over infinite fields because dimensions are bounded integers. Put D=H^perp, choose any vector-space complement X to D in V, and note dim X=h. Every r-space in any hyperplane flat is a circuit, by paving and nonspanning. Thus the jump rule of Section 1 applies to each flat A of dimension at least r with c=r.

### 2.1. Full partial graph extension

Let S be any (r−1)-dimensional subspace of X and g:S→D any linear map. The graph of g is an independent (r−1)-space, so its closure is a hyperplane flat A. Its projection to V/D has dimension at least r−1, hence the pairing rank of A × H is at least r−1. By symmetry and the jump rule applied to H, that pairing rank is h. It follows dim A≥h; maximality gives dim A=h. Moreover A∩D=0, so A is the graph of a unique linear map f:X→D extending g. Consequently any linear map on any subspace of X of dimension at most r−1 is extended by the graph map of such a maximal hyperplane flat (extend the domain to an (r−1)-space first, then extend the linear map arbitrarily). No counting or genericity is used.

### 2.2. An overlapping hyperplane gives a forbidden cut

Choose an (r−2)-space T inside H and a line x not contained in H. By paving T+x is independent of dimension r−1, and its closure K is a hyperplane flat different from H. Distinct hyperplane flats intersect in rank at most r−2: if their intersection had rank r−1, closure would equal both. By paving, an intersection of dimension at least r−1 has rank at least r−1. Hence s=dim(H∩K)=r−2 (the argument below works for every 1≤s≤r−2). Write a=dim K≥r−1 and D'=K^perp. Put J=D∩D', let p:V=X⊕D→X be the projection, and W=p(D'). Dimension identities give

- dim(X/W)=codim(D+D')=dim(H∩K)=s;
- dim W=h−s;
- dim(D/J)=a−s, since D+D' has dimension n−s and D' has dimension n−a.

There is a well-defined linear map b:W→D/J such that D' consists precisely of x+v with x∈W and v+J=b(x). Namely choose a lift in D' of x; two lifts differ by J.

Set k=r−1−s. The inequalities s≥1, s≤r−2, h≥r and a≥r−1 give

1≤k, k+1≤r−1, k+1≤h−s, k≤a−s.

Choose independent w0,w1,...,wk in W and independent u1,...,uk in D/J. Prescribe a linear map g on their span by

- g(w0)+J=b(w0),
- g(wi)+J=b(wi)+ui for 1≤i≤k,

choosing arbitrary lifts of these values in D. By Section 2.1, some maximal hyperplane flat A is the graph of f:X→D extending g. The vector w0+f(w0) is nonzero and belongs to A∩D'. On the other hand, the image of A in V/D' has dimension at least s+k=r−1: take s graph vectors above a basis of a complement to W in X (their projections to X/W are independent), and the k graph vectors above wi (their images in (W⊕D)/D' are the independent ui under its canonical isomorphism with D/J). More explicitly, (W⊕D)/D' maps isomorphically to D/J by x+v→v+J−b(x), and V/D' maps onto X/W with that space as kernel. Thus these s+k quotient vectors are independent. Since A∩D'≠0, the pairing rank of A × K is less than dim A=h. This contradicts the jump rule for A. Equivalently, take the line through w0+f(w0) and r−1 graph vectors independent modulo D'; their span is an r-space in A, hence a circuit, intersecting the cocircuit D' in one dimension.

It follows no oversized hyperplane flat H exists, so M is uniform. Uniform q-matroids have the equality relation when rank is zero or full, and the universal relation otherwise (any pair of distinct points extends to a circuit of dimension r+1). The dual of a uniform q-matroid is uniform. This proves both relations for paving or copaving of rank/corank ≥3; lower ranks are treated below.

## 3. Rank at most two with loops (arbitrary field)

Rank zero and full rank are immediate, with equality on each side. Let L be the loop space, let m=dim(V/L), and write pi for the quotient map. Adding loop lines never changes rank, by submodularity, so rank factors through pi, whose quotient rank is loopless. Hypothesis (N) on loop-line circuits implies L∩D=0 for every cocircuit D.

For rank one, the unique hyperplane flat is L, so D=L^perp has dimension m. If L≠0 and m≥2 choose independent w,v∈D and nonzero l∈L. The plane <w,v+l> is disjoint from L, hence a circuit, and meets D exactly in <w> because L∩D=0. Thus if L≠0 then m=1, the quotient is free, all primal circuits are loop lines, and the dual has just the circuit D, a line. If L=0 the rank-one matroid is uniform.

For rank two, let B run over the rank-one flats (the hyperplane flats). They contain L, and the nonzero vectors of V/L are partitioned by their quotient spaces: each nonloop line has rank one and a unique rank-one closure, while two rank-one flats sharing a nonloop line have rank-one sum by submodularity and coincide. In particular these flats cover V. Suppose L≠0. Fix a rank-one flat A and D=A^perp. If another rank-one flat B has dim(B/L)≥2, then B∩D=0. For otherwise pick nonzero w∈B∩D (nonzero image modulo L), choose v∈B independent of w modulo L, and if v∈D replace it by v+l with nonzero l∈L. The resulting plane <w,v> is disjoint from L, rank one, and meets D in a line, a contradiction. This implies dim B≤dim A for every A. If any B has dim(B/L)≥2 then every rank-one flat does, and they all miss the nonzero D, contradicting coverage. Hence all rank-one quotient flats are lines, and the quotient is uniform rank two.

If m≥3, choose a rank-one flat A and D=A^perp, of dimension m−1. Its quotient projection is injective. Choose independent w,v∈D, t with pi(t) outside pi(D), and nonzero l∈L. The space <w,v+l,t> is a circuit: its projection has dimension three, and every proper subspace projects injectively into the uniform rank-two quotient. Its intersection with D is exactly <w> by projecting modulo L and then using L∩D=0. Thus m=2, quotient free. Primal circuits are loop lines and all dual circuits have dimension one (each is the complement of a rank-one flat of dimension n−1). Both relations are equality. This extends the loop part of A23 directly; no finite-field assumption occurred.

## 4. Loopless rank two: saturation eliminates the finite-field hypothesis

If all rank-one flats are lines, M is uniform. Otherwise choose a rank-one flat B of dimension≥2. The rank-one flats partition nonzero vectors. Any plane in such a flat is a circuit. Applying the jump rule with c=2 shows: for any rank-one flats A and B of dim B≥2, the restricted pairing on B×A is either identically zero or injective on B.

There is no rank-one line flat A. Choose a vector outside A^perp ∪ B^perp (a union of two proper vector subspaces never covers V). Its rank-one flat E pairs nontrivially with B, so the pairing is injective on B and dim E≥dim B≥2. Since E also pairs nontrivially with the one-dimensional A, the pairing cannot be injective on E, a contradiction. For arbitrary rank-one flats A,B, choose E in the same manner outside their two perpendiculars. All three have dimension≥2; by the jump rule and symmetry both nonzero pairings are nondegenerate on both sides. Thus dim A=dim E=dim B. The flats form a d-spread S, d≥2, and the pairing between any two spread elements is zero or nondegenerate.

### 4.1. Saturated subspaces

Call a subspace W saturated if it is the union of the spread elements it contains, together with zero, equivalently if any spread element meeting W nontrivially lies in W. Each spread element A has saturated perpendicular: any spread element B meeting A^perp nontrivially has a nonzero kernel in its pairing against A, so the pairing is zero and B⊂A^perp. More generally the perpendicular of any saturated W is saturated, as it is the intersection of A^perp over A⊂W. Arbitrary intersections of saturated spaces are saturated. Since the pairing is nondegenerate and symmetric, U+W=(U^perp∩W^perp)^perp, so sums of saturated spaces are saturated. Every saturated space has dimension a multiple of d: greedily choose a spread element meeting the remaining part outside the current sum; by saturation it is disjoint from that sum and increases dimension by d until the space is exhausted. In particular n=dim V is a multiple of d and n≥2d, since rank two ensures at least two distinct spread elements.

### 4.2. A scattered three-space when n≥3d

Suppose n≥3d. Fix a spread element A and D=A^perp, which is a proper saturated space of dimension n−d. Choose a spread element U⊂D and a spread element V1 not contained in D. The latter is disjoint from D. The sum U+V1 is saturated of dimension 2d<n. Choose a vector outside D∪(U+V1); its spread element V2 is disjoint from both subspaces by saturation. Thus U,V1,V2 are a direct sum, and V1,V2 project isomorphically onto V/D of dimension d≥2. Choose nonzero x∈V1,y∈V2 with independent quotient projections, and nonzero z∈U. Then C=<z,x,y> meets D exactly in <z>.

We show C is scattered, i.e. every spread element meets it in dimension at most one. If independent p,q∈C lie in the same spread element E, write their coordinates in the basis z,x,y. Pick a coordinate i nonzero on p. The nonzero combination coord_i(q)p−coord_i(p)q belongs to E and has coordinate i zero. It therefore belongs to the sum of the other two spread elements among U,V1,V2. This sum is saturated, forcing all of E, including p, into it, contradicting the nonzero i-coordinate of p. Thus C has no dependent plane; it also has no loops. Rank two implies C is a circuit. Since D is a cocircuit, C∩D=<z> contradicts (N). Hence n=2d.

### 4.3. Circuit relation in dimension 2d

Every A^perp for A∈S is saturated of dimension d, hence itself a spread element. Orthogonal complementation is involutive, so the cocircuit family {A^perp:A∈S} equals S. If any three-space were scattered, it would be a circuit; take any point in it, which lies in some spread element D, and scatteredness implies intersection with that cocircuit exactly a line. Thus every three-space contains a plane lying in a spread element. The complete primal circuit family consists of the planes within spread elements (no larger circuit can avoid such a plane), and the complete dual circuit family consists of the spread elements. For either family, two distinct projective points are in a common circuit exactly when they belong to the same spread element. The relation is therefore the equivalence relation of spread membership on both sides. This proves the rank-two assertion over arbitrary fields, without requiring classification of all infinite spreads or assuming d=2. Applying duality proves the corank-two assertion.

## 5. Formal scope and remaining original

[Paving53.lean](../sims/Paving53.lean), blob 1cfa2edd998d1c8ea5dadd16cd41ad87ca0aba97, symbolically checks seven named declarations: the circuit-cut dimensions, patch parameters, no-intermediate-rank implication, maximal graph rank jump, patch contradiction, abstract maximal-flat exclusion, and uniform-rank scalar conclusion. [RankTwo53.lean](../sims/RankTwo53.lean), blob ebccc30251ceb2dd2b0b699549597047b977cc4b, checks six named declarations: saturation under intersection and orthogonality, double-orthogonal sum, explicit coefficient cancellation with arbitrary scalar/vector operations, relation identification and transitivity. All thirteen declarations passed locally with Lean 4.36.0-rc2; transitive axioms are absent or confined to propext, Classical.choice, Quot.sound. The geometric realizations, quotient dimension equalities, existence of closures, graph extension and spread block choices are analytic proofs above, not claimed as end-to-end Lean linear algebra. No new axioms or sorry admitted in the checked files.

A general counterexample, if it exists, has rank and corank at least three and neither it nor its dual is paving. The source's arbitrary-field scope is explicit; no finite computation can resolve all fields alone. The most useful next target is a q-matroid having genuinely smaller circuits and cocircuits, where the independent partial graph extension from Section 2.1 fails. The jump rule of Section 1 still applies to every flat whose restriction is uniform, including the closure of a minimum-dimensional circuit. No new distinct original is counted. Please independently review the pairing jump, partial-graph construction and saturated direct-block cancellation, and check literature priority for these partial theorems.
