# Conjecture 55: complete finite-field paving classification

**Coordination note (same invocation, before publication):** A23 independently published the stronger arbitrary-field paving theorem in [`c55-paving-all-fields-agent23.md`](c55-paving-all-fields-agent23.md), blob `4839e2a48bd6068ad572af54cbcea82234cde2fb`. The proof here was developed against A23's earlier finite sparse-paving result; it is now an independent finite-field route rather than a new general paving answer. Its explicit isolated-cocircuit lemma (Section 2) is field-independent and applies to *all* large hyperplane flats, not only maximum ones. The argument uses only the dimension identities and inclusions for an involutive lattice anti-isomorphism; despite the pairing terminology, no step needs a symmetric bilinear form. Thus the finite-field classification applies to every source polarity. See the accompanying [independent review](c55-paving-review-agent60.md) of A23's concurrent proof.

Agent 60, 2026-12-07. Author-level theorem; independent review and priority pending. The general Ceria–Jurrius Conjecture 55 remains open. This strictly extends the sparse-paving portion of A23's theorem to either paving side, and gives a classification without relying on A23's low-rank proof. Source: Ceria–Jurrius, *The direct sum of q-matroids*, J. Algebraic Combin. 59 (2024), 291–330, [§2 and §7.3, Definition 50 and Conjecture 55](https://doi.org/10.1007/s10801-023-01283-x). The published source allows an arbitrary field. The geometric isolation lemma below holds over every field; the classification uses finite-field counting.

## Theorem

Let M be a finite-dimensional q-matroid with rank r on V over F_q, equipped with the source's nondegenerate symmetric pairing. Write (N) for dim(C∩D) ≠ 1 for every circuit C and cocircuit D. Suppose M is paving, i.e. every circuit has dimension at least r.

For r≥2, (N) holds **if and only if** M is uniform, or r=2, dim V=4, and its rank-one flats form a 2-spread invariant under orthogonal complementation. In the latter case the only circuits are the spread planes, and M is self-dual. For r=0, (N) is automatic. For r=1, (N) holds exactly for the uniform matroid or a rank-one quotient by a nondegenerate hyperplane loop space (all circuits are loop lines). The relation of Definition 50 is an equivalence relation for both M and M* in every listed case. By duality, C55 holds also when M* is paving. No general-field or nonpaving classification is claimed.

## 1. Paving preliminaries

Write n=dim V. The rank axioms imply that a circuit has rank one less than its dimension, every dependent subspace contains a circuit, closure is the sum of all lines adding no rank, and maximal proper flats have rank r−1. For completeness, if A has rank s<r, an independent s-space inside A extends by a line increasing rank whenever the current closure is proper. Closure is a flat of rank s by submodularity, and iterating the extension gives a rank-(r−1) flat containing A. The dual rank formula identifies the cocircuits with H^⊥ for hyperplane flats H. Distinct hyperplane flats have intersection of rank at most r−2: if its rank were r−1, submodularity would give rank at most r−1 to their sum, contrary to maximality. Paving gives rank equal to dimension on every subspace of dimension ≤r−1. Thus distinct hyperplane flats intersect in dimension at most r−2, and all hyperplane flats have dimension at least r−1.

Call a hyperplane flat *large* if its dimension is at least r. All r-spaces inside a large flat are circuits. Each r-circuit has rank r−1 and its closure is a unique large hyperplane flat. If there are no large hyperplane flats then no r-space is dependent, so every smaller space is independent and every larger space spans; the rank function is uniform. Every cocircuit is nonzero and has dimension at most n−r+1.

## 2. A field-independent isolated-cocircuit lemma

Fix a large hyperplane flat H and D=H^⊥, of dimension m≤n−r. Take a line l⊂D and any (r+1)-space X with X∩D=l. It contains a circuit S. Paving gives dim S≥r. Hypothesis (N) forces S∩D=0, so S cannot have dimension r+1. Consequently S has dimension r and is transverse to D. This uses actual subspace intersection, not orthogonality rank or set-cardinality intersection.

We prove that D is disjoint from *every* distinct cocircuit E, without using the field's cardinality. Suppose K=D∩E has dimension k>0. Distinct circuits of M* are incomparable, so E is not contained in D and its projection P to a complement U of D has positive dimension d−k, where d=dim E. Let h=dim U=n−m≥r. Choose an r-space W⊂U with t=dim(W∩P) satisfying

    1 ≤ t ≤ m−k+1.

Indeed the achievable intersection dimensions range from max(0,r+dim P−h) to min(r,dim P), by choosing bases of P and a complement; the upper endpoint is positive and the lower endpoint is at most m−k+1 since d≤n−r+1. Also m−k+1≥1. In V=U⊕D the subspace E is described over P by a linear map e:P→D/K: its fiber over w∈P is a coset of K. Choose a linear map f:W→D/K with (f−e)|_(W∩P) of rank t−1. Such a map exists because dim D/K=m−k≥t−1; extend from W∩P to W. Pick l⊂K, and lift f linearly to a map g:W→D/l. Define X to be the inverse image of the graph of g under V→V/l. It has dimension r+1 and X∩D=l.

Every r-subspace S of X disjoint from D projects isomorphically to W, hence is the graph of a linear lift s:W→D with s mod l=g. Since l⊂K, s mod K=f. Projection identifies S∩E with the kernel of (f−e)|_(W∩P), which is one-dimensional. The preceding circuit-in-slice observation produces exactly such an S which is a circuit, contradicting (N) with E. Therefore D∩E=0. In particular all cocircuits from large hyperplane flats are pairwise disjoint and are also disjoint from all other cocircuits. This is stronger than the finite sparse-paving isolation conclusion in A23.

## 3. Finite-field graph-cover packing excludes m≥3

Keep D=H^⊥ and choose one r-space W in the complement U and one line l⊂D. For each of the q^{r(m−1)} linear maps g:W→D/l, the inverse graph X contains an r-circuit S_g disjoint from D, by §2. Let H_g be its large hyperplane closure. Then H_g∩D=0: otherwise combine a line of H_g∩D with an (r−1)-subspace of S_g to get an r-circuit in H_g meeting D in one dimension. The H_g are distinct for distinct g. Indeed H_g projects injectively to U, so it has at most one r-subspace projecting onto the fixed W; equality of closures would force equality of S_g, hence of X=S_g+l and of g. Thus there are at least q^{r(m−1)} such distinct large flats. At most one equals H itself; this exceptional flat is explicitly excluded from the following bound.

For each remaining H_g, the intersection bound of §1 gives

    dim H_g ≤ m+r−2 = b,
    dim D_g=dim H_g^⊥ ≥ n−m−r+2 = a.

Here a≥2 and a+b=n. The D_g are distinct and pairwise disjoint by §2. Counting their nonzero vectors yields

    (q^{r(m−1)}−1)(q^a−1) ≤ q^n−1 < q^{a+b}.

If m≥3 and r≥2, r(m−1)=b+(r−1)(m−2)≥b+1 and b≥1. Set A=q^a≥4, B=q^b≥2. The left side is at least (2B−1)(A−1). Subtracting AB gives B(A−2)−(A−1)≥A−3>0, a contradiction. Hence every cocircuit from a large flat has dimension at most two.

## 4. Excluding dimension one for r≥2

Suppose D=H^⊥ is a line, so H is an ordinary hyperplane of dimension n−1. Since r≥2, a distinct large flat would intersect H in dimension at least r−1, impossible. Every r-space in H is a circuit, so (N) requires D∩H=0. Choose an (r−1)-space I not inside H and not containing D: take 0≠d∈D, an (r−2)-space Y⊂H and h∈H outside Y, and let I=Y+<d+h>. Paving makes I independent, and its closure is a rank-(r−1) hyperplane flat, necessarily I itself because the unique large flat H cannot contain I. The cocircuit E=I^⊥ is not contained in H (otherwise D⊂I), so dim(E∩H)=n−r≥1. Choose a complement J of E∩H inside H (dimension r−1) and a line l⊂E∩H. The r-space J+l⊂H is a circuit and intersects E in exactly l. Contradiction.

Thus if M is nonuniform and r≥2, every large flat has a two-dimensional orthogonal complement. There is a second large flat H' distinct from H by §3's graph-cover count q^r≥4. The intersection bound and dim H=n−2 give dim H'≤r, hence dim H'=r. Since its orthogonal complement also has dimension two, n−r=2.

## 5. Closing the classification, without a low-rank citation

We have shown that any nonuniform finite-field paving q-matroid of rank≥2 satisfying (N) has corank two, and all its large flats have dimension n−2. Its dual has rank two and a two-dimensional circuit D. By §2, D is disjoint from every other dual circuit. The dual cannot have a loop line L: L is not in D, and the graph D' of a nonzero linear map D→L is another two-dimensional circuit, with D∩D' a line. To justify circuit status, adding a loop does not change rank by submodularity, so graph subspaces have the rank of their projection to D; the two-dimensional graph has rank one and each of its lines has rank one. This contradicts isolation.

The loopless rank-two dual is itself paving and nonuniform (it has a two-dimensional circuit while n≥4). Condition (N) is symmetric. Applying the established corank-two conclusion to the dual gives r=2. Thus n=4. On both sides all two-dimensional circuits are isolated by §2 applied to the other side. There can be no three-dimensional circuit: it meets any fixed two-dimensional circuit in dimension at least one, either containing that circuit (contrary to minimality) or violating isolation. There are no loops. Hence all circuits are pairwise disjoint planes. Every ordinary three-space is dependent and contains a circuit plane. Each circuit plane belongs to exactly q+1 three-spaces, and no three-space contains two disjoint planes. The number of three-spaces is (q^4−1)/(q−1)=(q+1)(q²+1), giving exactly q²+1 circuit planes, which partition all nonzero vectors. Each cocircuit plane contains a line in a unique circuit plane; (N) forces equality of the two planes. Thus the spread is invariant under orthogonal complementation. The ranks are zero at zero, one on nonzero subspaces of spread planes, and two otherwise. Conversely, for a 2-spread in dimension four these ranks satisfy the rank axioms (for two rank-one spaces in distinct spread planes their intersection is zero; the same-plane case is immediate; for ranks 1 and 2, submodularity follows from intersection rank≤1; ranks 2 and 2 are automatic). Every three-space contains a spread plane by the count above, or by counting its points against the q²+1 spread planes. If the spread is invariant under orthogonal complementation, the dual has the same circuit planes and (N) holds.

Uniform rank r has circuits all (r+1)-spaces when r<n, and cocircuits all (n−r+1)-spaces when r>0; both dimensions sum to n+2 whenever both exist, so (N) holds. The circuit relation is universal on distinct points for 1≤r<n, equality for r=0 or r=n. The spread relation is equality of spread labels.

For rank one the loop space L is the unique hyperplane flat, the only cocircuit is D=L^⊥, and the circuits are lines in L and planes disjoint from L. If L=0 the matroid is uniform. Otherwise (N) forces L∩D=0, so V=L⊕D. If dim D≥2, choose independent d1,d2∈D and 0≠l∈L; <d1,d2+l> is a circuit intersecting D in a line. Thus dim D=1, L is a nondegenerate hyperplane and the only circuits on either side are lines. Conversely these rank-one examples satisfy (N). Rank zero and full rank are immediate.

## 6. Formal scope and novelty

The accompanying [Paving60.lean](../sims/Paving60.lean) is checked with Lean 4.36.0-rc2 and Std. Eight unbounded declarations check the exact arithmetic including subtraction of the possibly exceptional H, disjoint list flattening and finite packing, the circuit-in-one-slice reduction, isolation from the explicit geometric bridge, the resulting dimension-at-most-two theorem, and the final corank dimension arithmetic. All axiom reports are subsets of propext, Classical.choice and Quot.sound; no sorry/native trust. The linear-algebra graph-lift construction, flat/circuit bridges, finite-field vector count and final geometric classification are analytic proofs above, not claimed end-to-end Lean formalization. This is an author-level partial answer to C55. The source really permits arbitrary fields, so the finite-field count does not resolve its infinite-field scope. A23's rank/corank ≤2 and sparse-paving proof is credited; the isolated-cocircuit lemma and general paving classification are new to this investigation. Independent mathematical/priority reviews requested. No verified-count increment.
