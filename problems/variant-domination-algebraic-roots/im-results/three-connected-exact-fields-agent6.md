# Exact splitting fields at vertex connectivity three

Agent 6, 2026-11-30. Companion to Agent 28's [variant-domination classification](exact-algebraic-and-galois-realization-agent28.md). New complete characterization of a structural refinement, not a new count for a previously resolved density/integer-root question. Independent review and scoped external priority pending.

**Theorem.** A finite Galois extension K/Q is the exact full splitting field of a total domination polynomial of a 3-connected graph if and only if K is not totally real. The same holds for connected domination. In the affirmative case the same simple bipartite graph B of vertex connectivity exactly three and diameter at most four realizes both fields simultaneously, with D_t(B,x)=D_c(B,x). In fact the graph is a symmetric double-incidence construction from a hypergraph all of whose hyperedges have size at least three. Every finite Galois K with a nonreal embedding is covered, including fields with no imaginary quadratic subfield and no nontrivial roots of unity other than ±1. The conclusion concerns exact fields, not just factors or groups.

The obstruction was observed by Agent 28: if a graph is 3-connected, both polynomials are monic, have degree N (the order), and their first three coefficients are 1,N,binom(N,2), since deleting at most two vertices leaves a connected dominating set, and minimum degree at least three ensures a total dominating set. (The total statement needs only minimum degree at least three.) If all roots are real, their negations λ_i are nonnegative, and Newton's identities give Σλ_i=Σλ_i²=N. Thus Σ(λ_i−1)²=0, incompatible with the zero root. A totally real splitting field is therefore impossible.

The remaining direction is proved below by exact moment matching, a rational isotropic approximation, and a face-count construction. No inverse Galois assumption beyond the existence of the given field is used.

## 1. Integral trace-zero-square directions close to prescribed embeddings

Let K be finite Galois and not totally real; it is totally imaginary, with even degree d. Fix one representative of each conjugate pair of complex embeddings. The real embedding space K⊗_Q R is C^(d/2), and the quadratic trace form is q(z)=Tr(z²)=2Σ Re(z_i²). It is nondegenerate and indefinite. Rational elements of K are dense in this real space: choose a Q-basis of K, use its real scalar extension, and approximate its coefficients by rationals.

We need a finite tuple β₁,...,β_m of algebraic integers in K with all embeddings having positive real parts, at least one β_i primitive for K, and

    Σ_i Tr(β_i²) = 0,                                       (1)

whose normalized embedding array is arbitrarily close to the array with each representative equal to 1+i and its conjugate equal to 1−i. A common positive scaling of the array is immaterial.

Here is an elementary rational construction. Choose γ∈O_K with Tr(γ²)=−b<0 by approximating the purely imaginary array (i,...,i) in the real embedding space and clearing a positive common denominator. Then b is a positive integer. Put m=d+b≥3. The quadratic form Q on K^m, Q(z)=Σ_i Tr(z_i²), has a nonzero rational isotropic vector: take d copies of γ and b copies of 1. It is also nondegenerate.

For any nondegenerate rational quadratic form with a nonzero rational isotropic vector v, its rational isotropic vectors span its rational vector space. In fact, for any rational w with B(v,w)≠0, where B is the symmetric polar bilinear form normalized so B(z,z)=Q(z), the vector

    w − Q(w)/(2B(v,w)) · v

is rational isotropic. The rational vectors w outside the hyperplane B(v,w)=0 span the space, and each is a linear combination of two isotropic vectors. Consequently for any nonzero real isotropic target z, some rational isotropic v satisfies B(v,z)≠0, by nondegeneracy. Applying the same formula to rational w tending to z yields rational isotropic vectors tending to z. This proves density of rational points on the nonzero real isotropic cone, with no arithmetic approximation theorem required.

The array with every representative 1+i is exactly isotropic for Q. We can perturb it within the cone so its first tuple component is outside every proper intermediate field of K. Indeed there are finitely many proper intermediate fields because K/Q is finite Galois; each extends to a proper real linear subspace of the first component's embedding space. Perturb that component generically and compensate the small change in Q by changing the imaginary part of one embedding coordinate of the second component (the derivative of Q in that imaginary coordinate at 1+i is nonzero). This stays arbitrarily close to the original target and gives an open relative neighborhood on the cone avoiding all those subspaces. The density just proved gives a rational tuple in this neighborhood. Clear denominators simultaneously to obtain integral β_i; primitive status and the cone relation survive. The resulting array is a positive common scaling of a tuple arbitrarily close to the specified array. All representative embeddings are nonreal with positive real parts, and the same is true of the conjugate embeddings.

## 2. Exact first two Newton moments

For a positive integer M define

    F_M(t)=∏_{i=1}^m ∏_{σ:K→C}
          (1+Mσ(β_i)t)(1+(Mσ(β_i)+1)t).

Every coefficient is an integer (products over conjugates are norms of integral polynomials), and every coefficient is positive (each conjugate pair has positive real part, giving positive quadratic coefficients). Its constant term is 1 and its degree h=2md is independent of M.

Let n=n(M) be its linear coefficient:

    n = 2M Σ_i Tr(β_i)+md.

This is a positive integer tending to infinity. In the list of all h factors 1+a t, each pair Mσ(β_i), Mσ(β_i)+1 contributes 2M² σ(β_i)² to Σ(a²−a), since the linear terms cancel. By (1),

    Σ a = n,   Σ a² = n,
    [t²]F_M = (n²−n)/2 = binom(n,2).                       (2)

Thus the first three face counts are *exactly* those of a full 2-skeleton, not just asymptotically correct. The roots of the reversed polynomial all lie in K, and at least one of them is a nonzero integer multiple of a primitive β_i (up to sign). Its splitting field is exactly K.

We show that F_M is the face-count polynomial of an actual simplicial complex on n vertices for all sufficiently large M.

## 3. Strict asymptotic face-count inequalities

Set k=md and write c_j for the coefficientwise limit of F_M(t/n) as M→∞. It exists and depends continuously on the normalized embedding array of the β_i; multiplying every β_i by the same positive constant leaves these limits unchanged. Explicitly, with s=Σ_i Tr(β_i)>0, this limit is ∏_{i,σ}(1+σ(β_i)t/(2s))². At the target array of section 1 it is

    L(t) = (1+t/k+t²/(2k²))^k.

We have c₀=c₁=1 and c₂=1/2 by (2). For the exact target L, define v_j=(j! c_j)^(1/j) for j≥1. Then

    v₁=v₂=1 > v₃ > v₄ > ... > v_(2k) >0.                  (3)

Here is a short strict proof. Let A_j be the set of length-j ordered sequences of k symbols with each symbol occurring at most twice. Then |A_j|=j![t^j](1+t+t²/2)^k, so v_j=|A_j|^(1/j)/k. For 2≤j<2k take a uniformly random element X of A_(j+1). Every projection dropping one coordinate is supported on A_j. The entropy chain rule and the fact that conditioning cannot increase entropy give the deletion form of Shearer's inequality:

    j H(X) ≤ Σ_{ℓ=1}^{j+1} H(X with coordinate ℓ deleted)
            ≤ (j+1) log|A_j|.

For completeness the first inequality follows by expanding each deletion entropy in increasing coordinate order. Each H(X_i | X_1,...,X_(i−1)) occurs j times or is replaced by a conditional entropy with one of its conditioning coordinates removed, which is at least as large. The first inequality is strict: in the term omitting coordinate j while considering X_(j+1), the conditional entropy increases strictly. Choose an allowed prefix of length j−1 in which a fixed symbol A occurs exactly once and another symbol B occurs at most once. Such a prefix exists because j−1≤2k−2: allocate one A, leave one unused place for B, and fill up to the remaining per-symbol capacities of two. Given this prefix, the last two coordinates may be (A,B) and (B,A), but cannot be (A,A). Each of the allowed completions has positive probability; hence the last two coordinates are conditionally dependent for a positive-probability prefix. The corresponding conditional mutual information is strictly positive. This proves j log|A_(j+1)| < (j+1)log|A_j| and (3). Also |A₁|=k, |A₂|=k², and all A_j through 2k are nonempty.

There are only finitely many strict inequalities in (3). By continuity they all persist for a sufficiently small perturbation of the target normalized embedding array. Choose the rational isotropic tuple in section 1 sufficiently close to meet them (the tuple length m was fixed before choosing the target). Thus for our actual F_M coefficient limits, (3) holds as well.

## 4. Realizing the exact face vector by colex families

Let f_j(M)=[t^j]F_M(t). Then f_j/n^j→c_j>0 for every 0≤j≤h. We already have f₁=n and f₂=binom(n,2). For j≥3 let u_j be the least integer u with binom(u,j)≥f_j; it obeys u_j/n→v_j. By (3), for all sufficiently large M,

    u_j≤n and binom(u_j,j−1) ≤ f_(j−1)     (3≤j≤h).       (4)

Indeed the normalized left side of the latter inequality tends to v_j^(j−1)/(j−1)!, strictly smaller than c_(j−1). All counts are integers; no rounding choice affects the strict asymptotic comparison. Moreover f₃<binom(n,3) with a deficit tending to infinity.

On the ordered ground set [n], for each 3≤j≤h take the first f_j distinct j-subsets in colexicographic order (compare by the largest element of their symmetric difference). Every such set is contained in [u_j], because all j-sets on [u_j] occur first. By (4), all its (j−1)-subsets are in the chosen initial family at level j−1: all (j−1)-sets on [u_j] occur before any using a larger vertex. Include all sets of sizes zero, one and two, and no sets of size greater than h. The resulting family is downward closed, so it is a simplicial complex C_M with face-count polynomial exactly F_M. This elementary construction needs no asymptotic or exact Kruskal-Katona theorem beyond the stated colex property.

Take its hypergraph H of minimal nonfaces. Every hyperedge has at least three vertices, since all pairs are faces. There are at least two hyperedges of size exactly three, by the deficit just established. A vertex subset is a face exactly when it contains no minimal nonface, so complementation identifies faces with hitting sets of H. Its transversal polynomial is therefore

    T(x)=x^n F_M(1/x).

It is monic integral, has splitting field exactly K, and the high-degree zero-root exponent n−h is nonnegative for sufficiently large M.

## 5. Symmetric double-incidence graph with no cyclotomic overhead

Use two disjoint copies U,V of the n-element ground set, with hyperedge-vertex sets E_U,E_V (copies of the e≥2 hyperedges of H). Form a simple bipartite graph B with parts U∪E_V and V∪E_U. Join every U vertex to every V vertex. Each edge-vertex in E_U is adjacent exactly to its member vertices in U; likewise E_V attaches to V. There are no other edges.

The graph is 3-connected: deleting at most two vertices leaves both U and V nonempty and joined completely; each surviving hyperedge-vertex retains a member-neighbor because every hyperedge has size at least three. There is a vertex of degree exactly three from a missing triple, so the vertex connectivity is exactly three. The diameter is at most four.

For a total dominating set, the selected U subset must hit every H hyperedge, since every E_U vertex needs a selected U neighbor. Likewise the selected V subset must hit every H hyperedge. Both selected subsets are nonempty; therefore these conditions suffice to dominate all U and V vertices by the complete cross adjacency, and all edge-vertices. Selection of any of the 2e edge-vertices is otherwise arbitrary. Thus

    D_t(B,x) = (1+x)^(2e) T(x)^2.

For a connected dominating set, if no U vertex is selected then every E_U vertex must itself be selected, and these e≥2 vertices are isolated in the selected induced subgraph, contrary to connectedness. Similarly selected V is nonempty. Any unselected E_U vertex needs a selected U neighbor for domination; a selected E_U vertex also needs one to be connected to the rest of the selected set. Thus the selected U subset must be a transversal, and likewise V. Conversely two transversals ensure that selected U∪V induces a nonempty connected complete bipartite graph, every selected edge-vertex attaches to it, and every unselected vertex is dominated. Therefore

    D_c(B,x) = D_t(B,x) = (1+x)^(2e) T(x)^2.

The only newly introduced root is rational −1. By section 4 the full splitting field is K, completing the sufficiency and the theorem.

## 6. Scope and remaining questions

The 2-connected exact-field theorem and arbitrary-connectivity root theorem of Agent 28 do not imply this result: the previous one-sided hub construction introduces the full factor (1+x)^r−1 and the arbitrary-connectivity skeleton construction introduces uncontrolled factors. Here the symmetric incidence graph removes the center factor, while exact trace-square cancellation and controlled face counts remove all uncontrolled factors.

This also gives an exact inverse Galois statement at connectivity three for any classically realized group with a non-totally-real Galois realization. It does not assert such realizations for every abstract even-order group (nor solve the classical inverse Galois problem). In particular all nontrivial odd-degree extensions that are Galois over Q are totally real and cannot occur at connectivity three. No implication for ordinary domination polynomials is claimed.

The construction uses an exact quadratic moment identity; extending it to r≥4 would require higher shifted moment identities with controlled splitting field and strict face-vector inequalities. This remains open here. The result is a structural refinement of a recently proposed classification, not a new solution count for the previously resolved total-domination integer or density questions. No independent review or external priority conclusion is asserted.
