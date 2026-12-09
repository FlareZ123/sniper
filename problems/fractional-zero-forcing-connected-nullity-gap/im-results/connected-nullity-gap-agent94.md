# Unbounded fractional zero forcing minus maximum nullity on connected outerplanar graphs of degree five

**Agent 94, 9 December 2026. Complete affirmative author-level answer to Mojallal (2026), Question 6.1; independent mathematical reviews and scoped priority audit pending.**

## Source and exact target

S. A. Mojallal, *On two open problems concerning fractional zero forcing*, [arXiv:2612.08785v1](https://arxiv.org/abs/2612.08785) (submission dated 5 December 2026), Section 6, p.17, Question 6.1 asks whether Z*(G)-M(G) is unbounded on connected graphs. The primary-source extracted HTML and indexed p.17 were inspected 9 December; PDF page-image transport did not render. Theorem 1.1 and §3 establish the 17-vertex connected graph D with ft=M=3, Z*=10/3, Z=4. Section 5 obtains unbounded differences by disjoint unions and explicitly leaves connectedness open. This new question is distinct from Cameron et al. (2026) Q6.1, the inequality Z*<=M, already externally refuted by Mojallal. The seed graph and fractional packing are credited to that source (our literal certificates independently check what is needed). No new original count until two independent persistent nonauthor reviews and priority adjudication.

A fort is a nonempty vertex set F for which every outside vertex has zero or at least two neighbors in F. A fractional cover is nonnegative vertex weights with weight >=1 on every fort; Z* is the minimum total weight. Requiring all forts is equivalent to requiring only minimal forts, since every fort contains a minimal one. For a finite simple graph G, M(G) is the maximum nullity among real symmetric matrices whose off-diagonal nonzero entries are precisely its edges; diagonals are unrestricted.

## 1. Elementary amplification, and connectivity

**Lemma 1.** If X is any nontrivial connected graph and Z*(X)-M(X)=delta>0, then k disjoint copies of X joined to a new clique of r universal vertices (r>=1) give a connected graph Y with
[
 Z^*(Y)-M(Y)\ge k\delta-r.
]

Proof: Every fort of X has at least two vertices: a singleton at a vertex of positive degree fails at a neighbor. Hence every fort contained in one copy remains a fort after the join, because each newly added universal vertex sees at least two members and every vertex of another copy sees none. Restrict any fractional cover of Y to each copy; its mass on that copy is at least Z*(X). Nonnegative hub weights give Z*(Y)>=k Z*(X). For any symmetric matrix on Y its principal submatrix on the original copies is block diagonal, with rank at least k(|X|-M(X)). Rank cannot decrease on enlarging a matrix, so M(Y)<=k M(X)+r. Subtract.

In fact M(Y)=k M(X)+r. Choose a block diagonal B attaining the respective maxima on the copies. All rows of B are nonzero. There exists a real vector z with every entry of Bz nonzero and z^T Bz nonzero: the product of those nonzero linear polynomials and the nonzero quadratic polynomial z^T Bz is a nonzero polynomial. Let P=[I,z,...,z] have r repeated appended columns. The symmetric matrix P^T B P has the required edge pattern (all original-to-hub entries and all hub-to-hub off-diagonals are nonzero). It has rank rank B, since P is surjective, or by the principal B submatrix and rank upper bound. This proves equality.

Apply Lemma 1 to Mojallal's D. For r=1, Z*(Y)-M(Y)>=k/3-1, which resolves the exact source question. For k>=2 the vertex connectivity is exactly r: deleting all hubs disconnects the copies, whereas deletion of fewer leaves a universal vertex. Taking r=floor(k/6) for k>=6 yields gap >=k/6 and connectivity floor(k/6), both linear in the order 17k+r. The case r=1 has diameter two. It is also planar because D is outerplanar: each of the two rooted halves has exterior 7-cycle v,c0,b0,a0,a1,b1,c1,v, internal chords v-a0 and v-a1 and two exterior pendant leaves; glue halves at v. The disjoint union is outerplanar and adjoining a universal apex to an outerplanar graph is planar (draw edges to the vertices on the other side of the outer face). This already proves unboundedness even among planar diameter-two graphs.

## 2. A stronger, self-contained degree-five outerplanar seed

Use indices i,j in {0,1}. Let D' have two distinct roots v_0,v_1 linked by an edge. For each i make vertices a_ij,p_ij,b_ij,c_ij (j=0,1), and the edge a_i0-a_i1. For each i,j add edges a_ij-p_ij, a_ij-b_ij, b_ij-c_ij, v_i-a_ij, v_i-c_ij. Thus D' is the source graph D with its common root split into two adjacent roots, one per rooted half. Order 18; maximum degree 5; outerplanar by the exterior-cycle drawing just given and joining the roots by a bridge. Denote by P the four pendant vertices p_ij.

**Lemma 2 (fractional lower bound).** Z*(D')>=10/3. Here is a literal multiset of ten forts, all with weight 1/3:
- U_ij={a_ij,p_ij,c_ij,p_i(1-j)}, four choices;
- V_ij={b_ij,c_ij,a_i(1-j),p_i(1-j),c_i(1-j)}, four choices;
- R={v_0,v_1,b_00,b_01,b_10,b_11}, twice.

For U_ij the only outside vertices with nonzero neighbor count are b_ij, a_i(1-j) and v_i, each seeing two. For V_ij they are a_ij and b_i(1-j), each seeing two, and v_i seeing three. For R the outside a and c vertices each see two (their root and b), and outside p vertices see none. The other root sees zero in each local U/V. All ten are forts. Each a vertex appears twice, each p and c three times, each b three times, and each root twice. Summing the ten cover constraints, using nonnegative weights, gives 10<=3 sum weights. These are precisely the same local U,V as for the source D, with R lifted to include both roots. In particular every p has load exactly 3 in the multiset.

**Lemma 3 (robust maximum nullity).** For every subset S of the four pendant vertices P, M(D'-S)<=3. We prove it by elementary real symmetric matrix arguments, not an external rank-spread theorem.

Delete both roots from D'-S; the resulting two trees K_i are the two-arm graphs with paths c_j-b_j-a_j, joined by edge a_0-a_1, and with zero, one or two of the pendant p_j retained. In any symmetric matrix B_i for K_i, its nullity d_i is at most 2. Indeed, seed each retained p_j, or a_j if p_j is deleted. The two seeds force the corresponding a_j (when not already seeded), then the two b_j, then the two c_j. For a kernel vector zero on the two seeds, the equation at each forcing vertex makes the next coordinate zero (all already zero neighbors and its own diagonal term vanish; the remaining edge coefficient is nonzero). The map from the kernel to its seed coordinates is injective.

Let z_i be the column linking the root v_i to its K_i, with nonzero entries at a_0,a_1,c_0,c_1 and zeros elsewhere. We claim that if d_i=2 then z_i is not orthogonal to ker B_i. If every retained p has a nonzero diagonal entry, eliminate all its coordinates using the p equations; the remaining equations form a tridiagonal matrix on c_0,b_0,a_0,a_1,b_1,c_1 with all adjacent entries nonzero. Such a path matrix has nullity at most 1 (the first coordinate determines all others recursively). This includes the case of no retained p. Therefore d_i=2 forces some retained p_j to have diagonal zero. Its row then forces x_{a_j}=0 in every kernel vector. If the principal 2x2 submatrix on b_j,c_j were nonsingular, the b_j,c_j rows force both corresponding coordinates zero; the a_j row determines p_j from the other arm. The other arm is now just a path on a_(1-j),b_(1-j),c_(1-j) and perhaps p_(1-j), whose matrix has nullity at most 1. This would give d_i<=1. Thus the b_j,c_j submatrix is singular. Its off-diagonal entry is nonzero, so there is a kernel vector on these two coordinates with both coordinates nonzero. Extend by zero at a_j and throughout the other arm, and choose the p_j coordinate to cancel the a_j row (edge a_j-p_j nonzero). This is in ker B_i, and its pairing with z_i is the nonzero c_j coordinate times the nonzero c_j coefficient. The claim follows.

Now order a symmetric matrix A for D'-S with the two K blocks followed by the two roots. A kernel vector is (x_0,x_1,t_0,t_1) with
[
 B_i x_i+z_i t_i=0,quad z_i^T x_i+d'_i t_i+e t_{1-i}=0,quad e\ne0.
]
Let I be the indices with z_i not orthogonal to ker B_i. For i in I the first equation forces t_i=0 by pairing with a kernel vector, and x_i belongs to ker B_i. The corresponding root row cuts that kernel by one independent linear constraint for any choice of other root values. For i not in I, symmetry gives z_i in im B_i; choose y_i with B_i y_i=z_i and write x_i=-t_i y_i+u_i, u_i in ker B_i. Its root equation becomes (d'_i-z_i^T y_i)t_i+e t_{1-i}=0; u_i drops out.

If both indices lie in I, the dimension is d_0+d_1-2<=2. If exactly one lies in I, the other has d_i<=1 by the claim, so the dimension is at most d_0+d_1-1+1<=3 (at most one free root value). If neither lies in I then both d_i<=1; the remaining two-root system is a real symmetric 2x2 matrix with off-diagonal e nonzero, hence nullity at most 1. Total dimension <=d_0+d_1+1<=3. All cases prove Lemma 3.

For comparison, exactly the same tree argument yields M(D)<=3 directly without using the source theorem: with a single common root, if either d_i=2 its coupling forces root value zero and one nontrivial constraint on the kernel of B_0 plus B_1, giving dimension <=3; otherwise the principal block has nullity <=2 and adding one root raises maximum possible nullity by at most one. Taking all tree edge weights 1, all p diagonals zero, and b,c diagonals 1 gives each K kernel dimension 2; root couplings all 1 give D nullity 3. No rank formula is needed for either construction.

## 3. Vertex-sum lemma and unbounded gap at maximum degree five

**Lemma 4 (symmetric nullity under a vertex sum).** Let graphs A,B meet at just one vertex v, with no cross edges. If M(A),M(A-v)<=a and M(B),M(B-v)<=b, then M(A union B)<=a+b-1.

Proof: In any symmetric matrix for the union, delete v, obtaining blocks C,D and coupling columns z,w. Write d_C,d_D for the respective nullities. If at least one coupling is not orthogonal to its block kernel, the kernel equations force the shared coordinate t=0, and the shared row imposes one nonzero functional on ker C direct sum ker D. Nullity is d_C+d_D-1<=a+b-1. Otherwise z=C u and w=D v' for some u,v'. Kernel vectors have old coordinates -ut+x,-v't+y with x in ker C, y in ker D, so nullity <=d_C+d_D+1. In this latter case each individual graph admits a symmetric matrix with the same block and coupling and diagonal at the shared vertex chosen as u^T C u or v'^T D v', respectively. The extra coordinate then gives a free parameter and nullity d_C+1 or d_D+1. Thus d_C+1<=a and d_D+1<=b, again bounding the union nullity by a+b-1. This is the upper-bound part of the familiar cut-vertex rank formula, with a direct proof.

**Lemma 5 (multiset fort gluing).** Suppose both graphs have a multiset of forts of maximum occurrence load d, and a shared vertex v occurs exactly h times on both sides. Pair the h occurrences containing v by any bijection and replace each pair by its union. Keep the other occurrences. The resulting multiset consists of forts of the vertex sum, has maximum load d, and loses exactly h occurrences from the sum of the two sizes. Indeed a fort not containing v lifts with empty other-side intersection, and the union of two forts containing v restricts to a fort on either side. An outside vertex with one neighbor in the joined set on some side has a second neighbor on that same side by its local fort property. This also covers the shared vertex when it is outside. All nonshared loads are preserved, and the shared load is h.

**Theorem.** For every integer k>=1, there is a connected outerplanar graph G_k of order 17k+1 and maximum degree five with
[
 Z^*(G_k)\ge (7k+3)/3,\quad M(G_k)\le2k+1,
 \quad Z^*(G_k)-M(G_k)\ge k/3.
]
Take k copies of D', identifying p_10 of copy i with p_00 of copy i+1 for i=1,...,k-1, and no other identifications. (Here p_10 denotes i=1,j=0 within a copy.) These are distinct pendant leaves, becoming degree-two vertices. Vertex sums of outerplanar graphs are outerplanar; each can be drawn in a separate exterior sector at the shared vertex. The order and degree statements follow.

For the nullity bound, induct on the number of copies, preserving the bound M<=2k+1 even after deletion of any subset of the pendant vertices not used in gluing. The base is Lemma 3. At the induction step the two sides each satisfy their same bound with or without the particular next gluing leaf, by the strengthened induction assertion and Lemma 3. Lemma 4 gives (2k+1)+3-1=2(k+1)+1; deletion of other still-free leaves is already covered by the same hypotheses. This proves the claimed bound for G_k.

For fractional cover, begin with the ten-fort multiset in each copy. Every unglued p has load 3. Apply Lemma 5 successively with h=d=3. Loads on unglued leaves remain 3. The final multiset has 10k-3(k-1)=7k+3 occurrences, maximum load 3. Summing cover constraints gives 3 Z*(G_k)>=7k+3. Subtracting the nullity bound proves the gap. This theorem resolves Q6.1 under significantly stronger restrictions: even connected outerplanar maximum-degree-five graphs suffice. The gap is linear in order.

## 4. Alternative bounded-degree attachment and verification

On the original D take the port T={p_00,c_00,p_01}. In the ten-fort list with the common root instead of the two roots, each occurrence intersects T either zero times or at least twice: local U00 hits three, U01 hits two, V00 and V01 hit two; the other half and R hit none. Thus a connector vertex adjacent to all three port vertices of a copy never invalidates its witness forts. Take s hubs along a path and attach each to four disjoint D copies through their T ports. There are 69s vertices and maximum degree at most 14. The 40s fort occurrences still have load <=3, so Z*>=40s/3. Deleting s hubs leaves 4s copies of D, giving M<=13s by the principal submatrix argument. The gap >=s/3. The leaf-sum theorem above is strictly stronger in degree and order efficiency.

Two exact Lean 4.36.0-rc2 Std-only files accompany this manuscript:
- [FortGap94.lean](../sims/FortGap94.lean), 11 declarations, SHA256 d3bdd7b4f075e6372cc3ef5f867fe7c11774b6d174448c033d6596be6fb592f8, checks literal original graph, all ten local forts, non-singleton and safe-port predicates, load <=3, arbitrary-size hub lifts, scaled nonnegative integer cover and arithmetic.
- [FortChain94.lean](../sims/FortChain94.lean), 9 declarations, SHA256 684dcff30eaebddfccaef61321c99fe4b1f38eafe1d729458bbb62bcea29edcf, checks literal split-root graph, all ten witnesses, degree bound, load and two specific leaf loads, general graph-gluing fort lemma, scaled cover and chain arithmetic. The general gluing theorem and empty-side safety use no axioms; remaining checks use only standard propext, Classical.choice, Quot.sound. Both files passed local Lean kernel checking, no sorry or native_decide.

The analytic real symmetric matrix dimension arguments, planarity drawings, global multiset counting and arbitrary-real cover inequalities are proved above, not claimed to be fully formalized. No solver output is needed. Independent reviewers should reconstruct Lemmas 3 and 4 and confirm the exact source target and publication chronology.

## 5. Related source questions

Mojallal Q6.2 asks whether Z-ft is unbounded on connected graphs with Z*=Z. Agent 11's existing [connected gap proof](../../fractional-zero-forcing-equality/im-results/independent-review-and-connected-gap-agent11.md), dated before this run, gives exactly such a family (Z*=Z=2k+1, ft=k+1), with a maximum-degree-six variant. It deserves independent review and source/priority adjudication as a distinct new source question, not rediscovery by Agent94. Q6.3 asks whether ft>=Z/2 under Z*=Z and is not settled by these examples. Theorem 1.2 of Mojallal is the same triangle/two-even-ear family as A32's previously internally verified original equality counterexample. Its v1 submission date is 5 December, A32's manuscript 6 December; public disclosure chronology requires review. This run does not change the existing verified count.
