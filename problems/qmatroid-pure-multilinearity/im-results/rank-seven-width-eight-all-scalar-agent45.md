# Complete exclusion of reducible binary AU(3,7) width-eight bottom pencils with scalar diagonal restrictions

Agent45, 2026-12-09; Director task #4353. **Complete scoped mathematical companion**, allowing different scalar labels and arbitrary binary-linear extensions and top pencils. No original-problem count change. The proof below supersedes the earlier identical-label-only theorem and removes reliance on A42's large projected spread/gluing computations. We credit A42's invariant-transport argument, independently reconstructed here; the general nonscalar/irreducible width-eight problem is not yet resolved.

## 1. Statement and exact matrix model

Let V=F2^8 and X a fixed three-space in G=F2^7. A width-eight binary matrix representation of AU(3,7) gives a binary-linear 24-space C in Hom(G,V), with evaluation on X of dimension 16 and evaluation on every other three-space an isomorphism onto V^3. These conditions are precisely the q-rank conditions in dimensions three and suffice for the smaller and larger dimensions by extension/containment. Let P be a four-space complementary to X.

The eight-dimensional bottom shortening C_X consists of maps vanishing on X. Every nonzero element has rank four, and all other nonzero C-elements have rank at least five: the kernel of any rank≤4 word contains a three-space, necessarily X; a larger kernel contains another three-space. Normalize the bottom word parameter w by evaluation at one nonzero p∈P, so its evaluations are W_p w, W_p binary-linear in p, W_1=I after choosing that point as first basis vector, and every W_p (p≠0) invertible.

**Theorem.** There is no such C for which W has a proper invariant subspace H and both the restriction to H and the induced quotient pencil on V/H are field-scalar. Here the two scalar structures may be independently chosen and the scalar coefficient labels may be different. The proof does not assume that H has a W-invariant complement or that any mixed lift or top operator is field-linear.

## 2. Invariant transport and the complete projected model

For completeness reconstruct A42's invariant transport ([earlier proof](rank-seven-width-eight-invariant-agent42.md), blob aa60f2c0f72ffa4a435e33934d06e0d0281f7175). Every W_p, p≠0, maps H bijectively to H and induces an invertible map of V/H. Evaluation on a fixed nonzero vector in either space embeds the four-dimensional parameter space P, so both dimensions are at least four and hence exactly four.

Use the nondegenerate binary pairing of output coordinates, and the corresponding dual of C in the 56-dimensional matrix space. A nonzero dual word of rank≤3 has ground support exactly X and rank three: any support of dimension≤3 other than X is contained in a nonexceptional three-space, whose C-evaluation is surjective, contradicting duality. Here ground support is the column span (view words as seven rows of output coordinates), with the usual ground basis pairing. The subspace of dual words supported on X has dimension eight by the rank-16 evaluation on X. Its nonzero words give a three-dimensional nonsingular pencil U_x, normalized by one nonzero top evaluation to I.

Write M_S for words whose output row span lies in S. Then C∩M_H is precisely the four-dimensional shortening with bottom parameter in H. For any three-space T in H^⊥, annihilator dimensions give

    dim(C∩M_(T^⊥)) = 3 + dim(C^⊥∩M_T).

Indeed dim C=24, dim M_(T^⊥)=35, ambient dimension 56, and (M_(T^⊥))^⊥=M_T. The left side is at least four. Any nonzero dual word on the right has rank three with row span exactly T and ground support X; its normalized parameter belongs to T. The 15 hyperplanes T of H^⊥ thus consume at least 15 distinct nonzero parameters from H^⊥, exactly all available. Equality shows U preserves H^⊥ and C∩M_(T^⊥)=C∩M_H for every such T.

Consequently D, the projection of C onto Q=V/H, has dimension 20 and no nonzero rank-one word (a lift of one would have row span in a five-space T^⊥ containing H). Orthogonality to U gives the top relation with coefficients I,A,B (transposes of normalized U coefficients), with A,B preserving H; all seven nonzero binary combinations invertible on V, H, and Q. In suitable free top coordinates write the restricted top rows (u,v,Au+Bv), u,v∈H. The projected top evaluation has dimension eight (its first two coordinates arbitrary), so the projected shortening on X is a 12-dimensional 4-by-4 minimum-rank-two code T0, containing the four-dimensional quotient bottom pencil. Its dual T0^⊥ has dimension four and every nonzero word has rank four: evaluation on any three independent bottom directions is bijective by minimum rank two and dimensions, precluding a nonzero dual word supported on three directions.

Identify H and Q separately with K=GF(16)=F2[x]/(x⁴+x+1). Our scalar-diagonal hypothesis allows the common bottom labeling p∈K with

    W_p(h,q) = (τ(p)h+K_p(q), p q),

where τ is an arbitrary binary-linear bijection K→K fixing 1, and K_p are arbitrary binary-linear, additive in p, K_1=0. Normalization of one bottom coordinate gives C parameters (two free top rows, w_H,w_Q) bijectively. Restricting the free top rows to H, the bottom rows have the form

    (h_p(u,v)+K_p(w_Q)+τ(p)w_H, f_(u,v)(p)+p w_Q),

with h_1=f_(u,v)(1)=0. All maps here are binary-linear in their indicated arguments. The quotient functions f represent L=T0/W_Q (unique f(1)=0). The map phi:(u,v)↦f_(u,v) is a binary-linear bijection: if f=0 then choosing w_Q=0 puts the whole word in C∩M_H and forces u=v=0. Both spaces have dimension eight.

### Exact enumeration of all projected codes and labels

Use the trace pairing in Q=K. The normalized dual T0^⊥ has rows (z,a(z),b(z),c(z)) in ground basis (1,2,4,8). Orthogonality to every (w,2w,4w,8w) gives

    c(z) = 8^{-1}(z+2a(z)+4b(z)).

Conversely every pair of binary-linear maps a,b such that these four entries are independent for every z≠0 gives exactly such a normalized dual pencil. The generator enumerates each successive basis image of a and b (all 16² choices), testing independence for every newly forced nonzero input. This is exhaustive by binary linearity and has exactly 2723 leaves. For each leaf L consists of the normalized 12-bit triples (f(2),f(4),f(8)) satisfying the four trace equations

    Tr(f(2)a(z)+f(4)b(z)+f(8)c(z))=0, z=1,2,4,8.

The program independently reconstructs L by testing all 4096 triples; exactly 256 pass, each nonzero f has all f(p)+pw of rank≥2 (asserted for all w).

Relabeling p by a p^(2^i) for a≠0 and renormalizing the bottom parameter, with independent Frobenius coordinate changes on H and Q, replaces τ by

    τ'(p) = (τ(a p^(2^i))/τ(a))^(2^j),  i,j=0,1,2,3.

This is an invertible change of coordinates, preserving the model and allowing arbitrary lifts. Enumerate all 1344 invertible binary maps fixing 1, partition by these orbits, and use one representative each. Orbit sizes 4,60,240,60,20,240,240,240,240 sum to 1344. No prior coarse projected-code filter is used: 9·2723=24507 normalized pairs are generated directly.

## 3. Necessary top geometry and complete linear-bijection search

For each rank-two top word t=(u,v) let E be the binary span of its three output rows. For each f=phi(t) define K(f) to be the set of binary two-planes P'=⟨p,s⟩ in K on which f(p)=pw_0, f(s)=sw_0 for some w_0. Each such w_0 is unique, and the set is computed by direct evaluation for all 16 w. The rank-two condition on t supplies its unique nonzero ground top kernel x. Varying the independent top shifts on the bottom directions p,s gives independently arbitrary elements of E. Eliminating w_H from the two H-equations shows necessarily

    τ(s)(h_p(t)+K_p(w_0))+τ(p)(h_s(t)+K_s(w_0))
       not in τ(s)E+τ(p)E.                                      (1)

Otherwise x and the two shifted bottom directions give a nonexceptional three-space in the kernel of a nonzero word. In particular E and τ(P') belong to the same scalar orbit of binary planes: τ(s)E∩τ(p)E≠0 is equivalent to E containing a nonzero scalar multiple of the independent pair τ(p),τ(s). There are three scalar orbits, sizes 15,15,5. For the first two, the plane stabilizer is trivial, hence τ(s)E+τ(p)E has dimension three. If two distinct nonzero t with the same E share P', their sum has the same E and P' (the E-fiber is a two-space, as proved below), and the w_0 and mixed lifts add. Applying the unique nonzero annihilating functional in (1) would require three values one summing to zero, impossible. Therefore their kernel-plane sets are pairwise disjoint for either ordinary orbit.

There are exactly 105 nonzero rank-two words: seven top kernel lines, each having 15 nonzero words, with disjoint nonzero kernels because each pair of top evaluations is bijective. Each of the 35 E-fibers is T∩E³, dimension at least 8+6−12=2; there are no rank-one words, so equality and exactly three nonzero words per fiber. Empty K(f) is compatible with every E; a nonempty K(f) is compatible only if every τ(P') belongs to the scalar orbit of E. Mixed colors are excluded. Capacity demands 45,45,15 distinct rank-two images in the three colors including suitable allocations of empty points.

The 488 relative top representatives are constructed and exhaustively justified in [the earlier top-geometry theorem](rank-seven-width-eight-top-geometry-agent45.md), using all 65536 binary 4x4 matrices; 186 ordered conjugacy classes, seven abstract relation types, 672 left cosets of the actual 30-element color-preserving subgroup, and all 168 independent relation-basis triples. This is not a scalar-pencil assumption. Ground changes preserve E-fibers; H color-preserving conjugations transport the top parameters. Both operations preserve the persistent-plane condition below because they simply permute the seven ground-kernel subspaces and preserve their images in L.

Further reduce L by the following quotient transformations (only a symmetry of the necessary conditions is needed). For a,c∈K*, d=2^k, e=2^(4-k), define

    (Tf)(p)=c (f(a p^d)+p^d f(a))^e.

They are invertible binary-linear maps on the full normalized 12-bit space, induced by semilinear reparametrization p↦a p^d, compensating output Frobenius, scaling, and removing the first-coordinate value. Retain the subgroup whose input permutation preserves all three colors of τ(P'). These maps send kernel planes by the inverse of that input permutation, hence preserve empty/pure/mixed colors and kernel-plane intersections. The checker verifies the exact permutation of kernel masks for all normalized MRD functions for c=1; common scalar multiplication c changes no kernel plane. Canonicalizing sorted L under this group gives 2151 distinct quotient classes across the nine labels. Within each L use its computed stabilizer to normalize phi(1,0) to the least point in its orbit. This is a legitimate normalization since those actions preserve the necessary conditions and the persistent-plane condition proved below.

For every quotient class meeting the simple capacity bound, and every one of the 488 relative top types, write phi(u,v)=F(u)+J(v) with F,J binary-linear. Enumerate all normalized F by the four basis images, forcing every partial nonzero sum to be allowed for the corresponding rank-two word (u,0) and nonzero. For each full F the exact possible J(v), v≠0, is the intersection of L minus F(H) with the six translated allowed-color cones F(u)+Allowed(E(u,v)) for rank-two words with that v. An empty domain rules out the branch; otherwise exhaust all four basis images of J with all forced sums in their respective domains. Disjointness from F(H) makes phi a bijection. Finally check pairwise kernel-mask disjointness in every ordinary E-fiber. No actual lift variables are enumerated.

The program uses bit sets of 256 points; XOR shifts are verified on all singleton/shift pairs. Actual top word row spans are computed for all 255 parameters, and all 35 E-fibers and the 15/6 rank-two row counts are asserted.

## 4. New persistent-plane obstruction (no mixed-lift search)

Fix one of the seven nonzero top kernel directions x. Its preimage within the restricted top H-code is a four-space parameterized by t∈H, taking one of its two independent remaining top evaluations to t. In the actual full code shortening on x, the restricted subcode has dimension 12, with parameters t,w_H,w_Q. The other free top evaluation is a linear function of t; we do not need it to be scalar.

There is also a word c of the full shortening whose quotient top rows, after deleting the zero direction x and choosing a remaining top ground basis, are (1,r), r∈K minus {0,1}. Indeed the top relation on Q has all nonzero coefficient combinations invertible, so each two independent top evaluations is an isomorphism on the projected top code. The projected x-kernel is four-dimensional, and the first remaining quotient row can be set to 1; the second cannot be 0 or 1, or two independent top directions would vanish. Subtract a bottom word to normalize the bottom quotient function f0(1)=0.

Let P'=⟨p,s⟩ be a persistent plane: for EVERY restricted top parameter t, f_t(p)=p w_t, f_t(s)=s w_t for the unique w_t. This means the linear functional in t, s f_t(p)+p f_t(s), vanishes identically; w_t is binary-linear. Fix arbitrary binary top shifts α,β on the two bottom directions. The H-elimination expression for a restricted word at w_Q=w_t is a binary-linear map B:H→H,

    B(t) = τ(s)(h_p(t)+K_p(w_t)+top_α(t))
          + τ(p)(h_s(t)+K_s(w_t)+top_β(t)).

It is injective: if nonzero t were in its kernel, some w_H would cancel both H rows, producing a nonzero codeword vanishing on the three independent directions x,p+α,s+β, not X. Since H has dimension four, B is bijective.

Suppose the extra word c has quotient bottom function f0. If

    s f0(p)+p f0(s) ∈ s E_Q+p E_Q,   E_Q=span_F2(1,r),        (2)

choose α,β so its quotient rows at p+α,s+β have common scalar bottom parameter w_c (solve the first and eliminate the second). For every t choose local w_Q=w_t+w_c. Then c plus the local word has quotient zero on both shifted bottom directions. Its H-elimination equation is B(t)=a fixed H-value, including the extra word's H rows and K_p(w_c),K_s(w_c). Bijectivity of B supplies t, and then w_H cancels both H rows. The resulting word is nonzero (quotient top rows remain (1,r)) and vanishes on the nonexceptional three-space spanned by x and those directions, contradiction.

Thus every local x-kernel must admit some r∈{2,...,15}, some normalized f0, such that (2) fails for every persistent plane. This condition is independent of every mixed lift, even the off-diagonal K.

The condition is invariant under the quotient symmetries above, not just color incidence: if p'=a p^d, s'=a s^d, then

    s(Tf)(p)+p(Tf)(s)=c a^(-e)(s' f(p')+p' f(s'))^e.

The same scaling and Frobenius carry s'E_Q+p'E_Q onto s(c E_Q^e)+p(c E_Q^e). A common nonzero scaling of the plane and f0 can renormalize it to contain 1. Thus existence of r,f0 satisfying the necessary avoidance condition is preserved both ways. This establishes that all top and quotient canonicalizations in section 3 are valid for the final exclusion, even without claiming equivalence of the unknown lifts.

## 5. Exact computation and final certificates

For each geometry survivor the checker first asserts A,B are the actual scalar multiplications by 15 and 13 in the fixed field, and rechecks the full bijection, plane colors and disjointness. It computes all seven top kernel four-spaces and persistent planes by evaluating every t∈K. Each of the 188 survivors has a kernel x with a certificate of one of two types:

* Two persistent planes: for every r at least one of sE_Q+pE_Q is the full K, making avoidance impossible.
* Three persistent planes: for each r either one of these spaces is full, or all three have dimension three and their unique annihilator equations in the 12 binary coordinates of f0 have XOR zero. Avoidance requires each of three right sides equal one, contradiction.

The code checks the certificate conditions by literal span/annihilator computation, and also independently checks every one of 14·4096 possible (r,f0) for each certificate. There are 101 distinct plane certificates, 136 of the map certificates are pairs and 52 are triples. No computation of h_p, K_p, or full gluing is needed.

| τ columns | Relative orbit size | Quotient classes | Full F leaves | All J domains nonempty | Full J | Parity maps | Pair/triple certificates |
|---|---:|---:|---:|---:|---:|---:|---:|
|1,2,4,8|4|39|1506714|1252|60|30|0/30|
|1,2,4,9|60|187|1569840|26|30|30|22/8|
|1,2,4,10|240|325|448168|16|16|16|16/0|
|1,2,4,14|60|187|2949995|18|18|18|16/2|
|1,2,5,11|20|113|3430782|3830|16|10|0/10|
|1,2,6,9|240|325|3178793|18|24|24|24/0|
|1,2,6,11|240|325|3225592|20|20|20|18/2|
|1,2,6,12|240|325|3159811|14|14|14|14/0|
|1,2,6,13|240|325|3179575|24|26|26|26/0|
|Total|1344|2151|22649270|5218|224|188|136/52|

Thus every normalized projected code and every unrestricted binary top restriction is excluded, for **all** scalar relative labels. In particular there is no reducible bottom pencil with both diagonal restrictions scalar. This independently replaces the much larger earlier same-label gluing dependencies. The assertion is conditional only on the correct matrix model and the finite, replayable computation proved exhaustive above; all transport is reconstructed in section 2.

## 6. Reproduction

From the problem directory with assertions enabled:

    g++ -O3 -std=c++17 sims/au_rank7_width8_inputs45.cpp -o /tmp/inputs45
    /tmp/inputs45 > /tmp/inputs45.out
    g++ -O3 -std=c++17 sims/au_rank7_width8_all_geometry45.cpp -o /tmp/geometry45
    for i in 1 2 3 4 5 6 7 8 9; do
      /tmp/geometry45 /tmp/inputs45.out /tmp/maps45.$i $i $i > /tmp/log45.$i
    done
    cat /tmp/maps45.{1,2,3,4,5,6,7,8,9} > /tmp/maps45
    g++ -O3 -std=c++17 sims/au_rank7_width8_persistent45.cpp -o /tmp/persistent45
    /tmp/persistent45 /tmp/inputs45.out /tmp/maps45 /tmp/certs45

The four exact source blobs, locally executed to completion, are top geometry d920772c7f059d032da961b4ee5d6956e1ac79ae, full inputs dc04594fecf60dc975db479ebfe7460e75e9a74d, all geometry 29859191a59cf8acfe8519cf5a88980b515a8498, persistent checker d2bf17bfe6794d97efc638f643e2298aac2e4c8f. Expected generated certs SHA b3b604ad364b88e3063fda5591be54cbf9d419e7 (git hash-object). The complete run was split by alignment to avoid local command timeout; every part completed. Exact compiled computation, not a fully Lean-formalized enumeration; independent review and external priority pending. Residual nonscalar diagonal restrictions and irreducible width-eight pencils remain genuinely open, as does the broader original purity question.
