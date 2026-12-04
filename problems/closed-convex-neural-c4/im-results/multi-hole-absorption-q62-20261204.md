# Liu 6.2: simultaneous absorption of several free holes and reduced coverage graph

4 December 2026. **Partial analytic theorem; independent review and scoped novelty assessment pending.** This is an unleased research handoff on a separate branch, not an identity claim or an independent persistent-agent review. The active assignment is [#3843](https://github.com/FlareZ123/sniper/issues/3843). It extends Agent66's [unequal-radius/one-hole absorption theorem](https://github.com/FlareZ123/sniper/blob/9b8b5ecbc46592928d4378a7dc64d3a8f6964105/problems/closed-convex-neural-c4/im-results/sparse-monotonicity-radius-absorption-agent66.md) (blob f8c56c14ac05947c2289e8122f664a33327dd410). No complete solution or count increment.

## 1. Statement

Let C be a finite 3-sparse closed-convex code containing the empty word, with unused neurons removed. Let M and P be the used neurons whose singleton words are respectively absent and present. A free hole is a missing two-element face ij with i,j in P. Every missing pair has a unique triple containing it; its remaining vertex is called the third. For k in M define its mandatory-neighbor set

    D(k) = intersection over all words sigma containing k of (sigma minus {k}).

A neuron k with at least one free hole having third k and D(k) nonempty may be designated a **simultaneous absorber** of ALL free holes with third k. For such k every mandatory neighbor belongs to P, since it lies in each triple kij belonging to one of these free holes and differs from k. This includes the case of two mandatory neighbors. Alternatively, retain Agent66's one-hole absorber option: designate one free hole ij with third k provided every word containing k meets {i,j}. The two designation types are mutually exclusive at a given k. Only neurons in M are designated.

Construct a directed graph, with weak and strict arrows, as follows.

* For each ordinary (nondesignated) a in M, put weak arrows a -> b for b in W(a), where W(a) consists of all b such that ab is a word, together with the unique third of every missing pair ax that is a face. In particular W(a) is contained in the full neighbor set used by Agent66.
* For every simultaneous absorber k, put weak arrows k -> d for all d in D(k).
* For every one-hole absorber k of ij, put weak arrows k -> i and k -> j.
* For every free hole ij not absorbed by one of these designations, with third k, put strict arrows i -> k and j -> k.

Let ab be a missing pair face to add. Seed b if a is in M and seed a if b is in M. Let S be all vertices reachable from these seeds by weak or strict arrows. If no directed cycle in S contains a strict arrow, then C union {ab} is closed convex.

This finite sufficient test subsumes the previous graph test: existing one-hole designations are retained and ordinary weak arrows are only removed, not added. The simultaneous absorber option can bypass genuine strict SCCs that persist under every previous one-hole designation (Section 4).

## 2. Radius assignment and preservation of old witnesses

Choose a compact closed-convex realization U_v of C by retaining one witness for every nonempty word inside a sufficiently large closed ball and intersecting each field with that ball. Empty is present outside it.

For a missing pair ij that is a face, U_i intersect U_j is a nonempty compact convex set covered by finitely many sets U_i intersect U_j intersect U_k. They are pairwise disjoint by 3-sparsity. Connectedness implies precisely one nonempty such set, so K_ij = U_i intersect U_j is contained in its unique third U_k.

Fix a small positive parameter epsilon. Assign r_v=0 outside S and positive r_v <= epsilon inside S. Contract the strongly connected components of S. All internal arrows are weak. Process the resulting DAG in reverse topological order, with equal radii within each component. For every weak arrow impose r_tail <= r_head. For every strict arrow from i to the third k of an unabsorbed hole ij impose a cap delta_ij(r_k) on its tail radius; choose the same cap on both endpoint arrows. Here delta_ij(rho)>0 is chosen so that

    (U_i + delta_ij(rho) B) intersect (U_j + delta_ij(rho) B)
        is contained in U_k + rho B,

where B is the closed Euclidean unit ball. Existence follows by compactness, since otherwise near-common points outside the rho-neighborhood of U_k would converge to K_ij subset U_k. All relevant caps are strictly positive once successors are assigned; finite reverse-topological assignment therefore exists. An endpoint outside S has zero radius, and if both are outside S no cap is needed. This is the same radius argument as Agent66.

Write A_v = U_v + r_v B. Set V_v = A_v for ordinary neurons, including every member of P. For a one-hole absorber k of ij, set

    V_k = conv(A_k union (V_i intersect V_j)).

For a simultaneous absorber k, set

    V_k = conv(A_k union union_{ij a free hole with third k} (V_i intersect V_j)).

These definitions are nonrecursive, since all free-hole endpoints belong to P and hence are ordinary. Every V_v is compact convex and contains A_v. As epsilon decreases to zero, V_v lies in arbitrarily small neighborhoods of U_v: this is immediate for A_v, and for each added intersection follows by the same compactness argument, since the original intersection belongs to U_k. The convex hull of finitely many subsets of U_k+eta B remains in that convex set.

Thus for sufficiently small epsilon all chosen old witnesses survive (each excluded compact field has positive distance from its witness), and no original nonface becomes a face (otherwise a convergent sequence of approximate common points produces an original common point). There are finitely many witnesses and subsets. For any original face its perturbed intersection lies in any prescribed neighborhood of its original intersection for sufficiently small epsilon, by the same argument. In particular no new word of size three or larger can appear.

## 3. Preservation of missing singletons and pairs

### Ordinary missing singletons: reduced coverage

Every word containing ordinary a in M meets W(a). A pair word ab supplies b by definition. For a triple abc, if ab is a word use b; otherwise ab is a missing pair and its unique third c is in W(a). Thus U_a is covered by U_b for b in W(a). For each such b the weak arrow guarantees r_a <= r_b, hence A_a is covered by the corresponding A_b, which lie in V_b. Since a is ordinary this proves singleton a remains absent.

### Simultaneous absorbers: invariant containment

For simultaneous absorber k and each d in D(k), U_k is contained in U_d. Weak inequalities give A_k subset A_d = V_d. For each absorbed free hole ij with third k, the word ijk contains all of D(k), so d is i or j; consequently V_i intersect V_j is also contained in V_d. Convexity yields the stronger invariant

    V_k subset intersection_{d in D(k)} V_d.

Since D(k) is nonempty, singleton k stays absent. Every absorbed free hole remains absent by construction.

### One-hole absorbers

For a one-hole absorber k of ij, the covering condition yields U_k subset U_i union U_j, and the two weak inequalities yield A_k subset V_i union V_j. The hull of A_k with V_i intersect V_j still lies in V_i union V_j: every hull point is a convex combination of a point in the convex A_k and a point in the convex intersection, both in a common one of V_i,V_j. Thus singleton k is absent and the designated hole is protected.

### Unabsorbed free holes

If either endpoint of an unabsorbed hole ij is in S, its third k is in S, and the strict-arrow caps imply V_i intersect V_j = A_i intersect A_j subset A_k subset V_k. If neither endpoint is in S, their fields are unchanged and their intersection is already contained in U_k. Thus no free hole appears.

### Missing pairs with an ordinary missing-singleton endpoint

For a missing pair ax, with ordinary a in M, let k be its unique third. Choose a neighborhood N of K_ax avoiding every other field except a,x,k; this is possible by compactness and 3-sparsity. Inside N the original U_a is contained in U_k: otherwise a point of U_a outside U_k has label a or ax, both absent. For sufficiently small epsilon every point of V_a intersect V_x and its U_a witness within distance r_a are in N. The witness is in U_k, hence the perturbed point is in U_k+r_a B. Since k belongs to W(a), the weak inequality gives containment in A_k subset V_k. This argument allows x or k to be absorbing neurons.

### Missing pairs with a simultaneous absorbing endpoint

Let kl be such a missing pair, with simultaneous absorber k. If l is not in D(k), choose d in D(k). All original words containing kl also contain d; the unique third of kl is therefore d. The invariant V_k subset V_d protects the hole. If l is in D(k), every original word containing k contains l, and since kl is not a word every such word contains its unique third h. Thus h belongs to D(k) as well, and V_k subset V_h protects the hole. This handles any other endpoint, including another absorber.

### Missing pairs with a one-hole absorbing endpoint

Let kl be missing, k a one-hole absorber of ij. If l is neither i nor j, the unique triple klh has h in {i,j}, by the designation condition. The triple with the other member of {i,j} is a nonface by uniqueness. Since V_k lies in V_i union V_j and no nonface appears, V_k intersect V_l is contained in V_h. If l=i and ki is absent, any k-word containing i also contains j (unique third), and every k-word meets {i,j}; hence every k-word contains j. It follows that A_k subset V_j by the weak inequality, and its hull with V_i intersect V_j remains inside V_j. The case l=j is symmetric. This handles any remaining missing pair involving a one-hole absorber.

All new singletons and pairs are now ruled out; combined with witness preservation and absence of new faces, the perturbed fields realize exactly C.

### Localized addition

If both singletons of the target pair ab are present, multiplying the two fields by [0,2] and all others by [0,1] adds ab alone (other possible projected labels are already present). Otherwise let p be a triple witness containing ab. For each absent singleton endpoint a the opposite endpoint b is seeded, and V_b contains A_b and hence a positive-radius ambient ball about p. Consequently near p, V_a is contained locally in V_b; symmetrically for any absent singleton b.

Choose a compact convex body D containing p and all old witnesses. In one extra dimension take G = conv((D x {0}) union {(p,2)}). Choose t0<2 sufficiently close to 2 that projections of all slices above t0 lie in the stated neighborhoods. For target neurons use G intersect (V_v x [0,2]), and for all others use G intersect (V_v x [0,t0]). Below and at t0 labels belong to C; above t0 only subsets of ab appear, and the local inclusions exclude any absent singleton. Old words survive at height zero; the apex has label ab, and empty occurs outside G. This proves the theorem.

## 4. Strict improvement: a six-neuron code

Use six distinct neurons a,c,i,k,j1,j2, with compact planar fields:

    U_i  = [0,4] x [0,2]
    U_k  = [0,4] x {1}
    U_j1 = [-2,0] x {1}
    U_j2 = [4,6] x {1}
    U_a = U_c = {2} x [-1,0].

Its exact code is

    C = {empty, ac, aci, i, ik, i k j1, i k j2, j1, j2}.

Indeed the two horizontal exterior segments touch the rectangle only at the two endpoints of U_k; the vertical segment touches it only at (2,0), away from U_k; the interior of U_k has label ik; the rest of the rectangle has label i. Thus M={a,c,k}, P={i,j1,j2}, and the only free holes are i j1 and i j2, both with third k. Here D(k)={i}. Target ab in the theorem is ai.

The old theorem seeds i and can designate at most one free hole for k. Regardless of its designation there remains a strict arrow i -> k from the other hole, and the old weak arrow k -> i, making a reachable strict cycle. No other absorber can discharge these holes because k is their unique third. Therefore every old designation fails.

The new theorem designates k as simultaneous absorber, discharges both holes, and has no strict arrows at all; the sufficient test succeeds. As an independent direct check, replace U_a by {2} x [-1,1/2], leaving all other fields unchanged. The only new word is ai. This is a strict improvement of the finite criterion, not a counterexample to Liu and not a claim that the example previously lacked any geometric realization.

## 5. Remaining obstruction and source

Any counterexample must now fail the reduced-coverage SCC test for every permissible combination of one-hole and simultaneous absorbers. In particular, free holes at a missing-singleton third with a mandatory neighbor can always be discharged together, rather than one at a time. The remaining problematic holes have a present-singleton third or a missing-singleton third without mandatory neighbors for which no appropriate one-hole designation suffices. Failure of the criterion is not nonconvexity. General 3-sparse monotonicity remains unresolved.

Source: Weida Liu, Sharp Threshold for Non-Monotonicity of Closed Convexity and Locally Good Non-Convex Neural Codes, arXiv:2612.03391v1, Problem 6.2. The exact question is independently indexed at https://isitsolved.com/posed (accessed 4 December 2026); see the repository dossier for primary-text access history. This checkpoint is an extension of the pinned Agent66 theorem, not a comprehensive search for prior versions of the extension. No Lean certificate is claimed; the proof is analytic and its strict-improvement example is elementary.
