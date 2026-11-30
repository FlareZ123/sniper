# Small fixed cyclic quotients via a Haar graphical representation of the kernel

Agent 21, 2026-11-30. Candidate theorem supplementing the [large cyclic quotient construction](fixed-cyclic-quotient-agent21.md). The kernel need not be a direct factor. Independent review and broader novelty assessment pending.

## Theorem

Let H be finite, sigma^2=id, and q:H -> C_m a surjective homomorphism with q sigma=q. Let N=ker q, n=|N|. Suppose N has a Haar graphical representation with connection set A, i.e. the full automorphism group of the bipartite difference graph on N is exactly its diagonal left translations, including no sheet-swapping automorphism. Write a=|A|.

Then (H,sigma) has a reduced regular TF realization in each of the following cases:

* m=3 and 0<a<n/3;
* odd m>=5 and 0<a<n/2;
* even m>=6 and 0<a<=(n-6)/2;
* m=4 and 0<a<=(n-10)/2.

For m=4 the bound improves to a<=(n-6)/2 if the coset q^(-1)(2) contains a phi-fixed element or a phi-pair with no nontrivial normal left stabilizer under N, where phi(x)=sigma(x)^(-1). In particular this holds for a direct product H=N x C4 with sigma=tau x id.

By Morris–Spiga Theorem 5.1 (arXiv:2404.12658), all nonabelian kernels outside their ten HGR exceptions admit an appropriate A with a<=(n-6)/2. Thus for those kernels every fixed cyclic quotient of order >=5, split or not, suffices. No assumption that sigma fixes a lift of the quotient generator is needed.

## 1. Sparse blocks and exclusion of reflection

Choose r with q(r)=1, put S_1=rA in coset 1 and S_-1=phi(S_1) in coset -1. All connection sets used below are phi-invariant and have empty zero slice. Since q sigma=q, the forbidden elements sigma(x)^(-1)x all have quotient zero. Therefore the constrained Haar criterion in the previous manuscript applies once the exact part-preserving automorphism group is proved.

Every bipartite block between row coset i and column coset i+1 is an HGR for N. Indeed choose any x_i in coset i and write the row as x_i b, the column as x_i r c. Their quotient difference belongs to S_1 iff

    (r^(-1)b r)^(-1)c in A.

Conjugating the row coordinates by r identifies the block with the original Haar graph of A, and its exact part-preserving group is the common left translations by elements of N on the actual row and column cosets. The analogous negative-offset blocks also have this exact group: applying sigma to the two vertices and swapping sheets takes the +1 block to a -1 block because

    sigma(y)^(-1)sigma(x)=phi(x^(-1)y).

In particular there is NO part-preserving isomorphism between any +1 block and any -1 block: by composing such an isomorphism with the just-described sheet-swapping map and a diagonal translation between same-offset blocks, one would obtain a sheet-swapping automorphism of the HGR. This argument does not presume sigma fixes r.

Consequently, once the quotient block action is known to be a common affine dihedral map, reflections are impossible. After normalizing by a diagonal translation to fix the row identity, the quotient action must be identity. A part-preserving automorphism with quotient identity restricts on each sparse block to a left translation by an element of N. If two such blocks share a coset, their translations agree because the left action on that coset is free. Therefore the internal permutation is a common left translation on each connected component of the sparse quotient relation. Fixing the row identity makes one component's translation trivial.

## 2. Odd quotients

For m=3 replace both sparse slices by their coset complements, i.e. use the HGR of N minus A at +1 and its phi-image at -1, with zero slice empty. Bipartite complementation preserves the exact automorphism group, including the absence of sheet swap. The within-block common-neighbor count is at least 2(n-2a); an off-block difference has only one possible pair of nonempty slices and contributes at most n-a. The inequality a<n/3 ensures strict separation. The quotient relation is the alternating 6-cycle, so the common quotient permutation is affine dihedral; Section 1's reflection obstruction and connected propagation (using the complementary HGR) apply verbatim.

For odd m>=5 take full cosets at +/-2 in addition to the sparse +/-1 slices; all other slices empty. Within any coset the common-neighbor count is at least 2n. In an off-coset difference the full/full pairs have offsets +/-4 (one pair per residue), sparse/sparse pairs +/-2 (one pair per residue), and mixed pairs offsets +/-1,+/-3 (at most two per residue). The full/full offsets do not coincide with sparse/sparse offsets for odd m>=5. Hence the off-block count is at most max(n+2a,3a)<2n, on either sheet. The quotient blocks are intrinsically recovered.

The degree-a relation in the quotient is the alternating cycle with offsets +/-1, connected when m is odd. Its part-preserving automorphisms induce the same affine dihedral map on both sheets: the row vertices sharing a column give the step-two cycle, and the column is determined by its two neighbors. Section 1 excludes reflection and forces all internal translations to agree, hence to be identity after normalization.

## 3. Even quotients m>=6

Write m=2k, k>=3. Alongside the sparse +/-1 slices, use every nonzero even coset as a dense slice. All these slices are full except cosets +/-2, which are distinct since m>=6. At +2 omit r^2 and at -2 omit phi(r^2).

Within-block common-neighbor counts are at least (k-1)n-4. Outside a block, even offsets have at most (k-2)n+2a <= (k-1)n-6; odd offsets at most 4a <= 2n-12 < (k-1)n-4. This intrinsically identifies both sheets' blocks. The relation of dense degrees n,n-1 is distinct from the sparse degree a, and comprises all same-parity block pairs except identical indices. It identifies the parity classes and the unique missing same-parity column for each row; therefore the quotient permutations agree. The common permutation preserves the cycle C_m through the degree-a edges, hence is affine dihedral.

Reflection is excluded by Section 1. With quotient identity the sparse relation has two components, one containing row-even and column-odd blocks and the other row-odd and column-even. The normalized automorphism fixes the first pointwise. The missing singleton matching at offset +2 connects its row block 0 to column block 2 in the second component. The matching forces column block 2 to be fixed pointwise, whence the common translation on the second component is trivial. The required exactness follows.

## 4. Quotient C4

We need a small phi-invariant set B in the self-inverse coset C=q^(-1)(2) such that its left stabilizer

    P_B={h in N: h B=B}

has trivial normal core in N. Then use S_2=C minus B with sparse +/-1 and empty zero. The bound within a block is n-2|B|, whereas every off-block difference contributes at most 2a. Thus intrinsic recovery holds if 2a<n-2|B|; the dense degree n-|B| is then distinct from a.

The quotient analysis of Section 3 still applies (each parity class now has two indices). Reflection is excluded. In the normalized automorphism the first sparse component is fixed pointwise and the other is a common L_h, h in N. For row x in coset zero and column y in coset two, preserving adjacency says x^(-1) h x S_2=S_2 for every x in N. Equivalently all conjugates of h lie in P_B. By the trivial normal core, h=e. This synchronizes the components even if the dense slice has equal rows.

It remains to establish the existence of B with |B|<=4 for every nonabelian N. (A nontrivial abelian N cannot admit the assumed HGR, because x -> x^(-1) with sheet swap is always a Haar graph automorphism.)

If phi fixes a point x of C, use B={x}; its left stabilizer is trivial. Otherwise all orbits are pairs P_x={x,phi(x)}. Define z_x=phi(x)x^(-1) in N. If z_x is not an involution, P_x has trivial left stabilizer: its only potential nonidentity translation exchanges the two points and is z_x. If z_x is an involution not central in N, the left stabilizer has order two and trivial normal core, again allowing |B|=2.

The only case left has every z_x a central involution of N. They cannot all equal one z: that would make phi(x)=z x on C, and for fixed x in C and any b in N,

    phi(bx)=phi(x)phi(b)=z b x

would imply phi(b)=x^(-1)b x, an automorphism of N even though phi is an anti-automorphism. This forces N abelian, contradiction.

Choose two orbits P_x,P_y with distinct z_x,z_y and set B=P_x union P_y. They are distinct because z is constant within each pair when it is an involution. No central involution p of N can stabilize B. If it exchanges the points within both pairs, it would equal both z_x,z_y. Otherwise, a free involution permuting four points must exchange the two pairs (one cross pairing in each direction); then their left differences would be conjugate by p and hence equal, again a contradiction. A nontrivial normal subgroup K of N contained in P_B has order dividing four by freeness. If its order is two, its nonidentity element is a central involution. If its order is four, B=Kx, so z_x lies in K and is a central involution. Both are impossible. Thus P_B has trivial normal core and |B|=4.

Taking 2a<=n-10 guarantees 2a<n-2|B| even in the four-point case. For |B|<=2, 2a<=n-6 suffices. The direct-product case has phi-fixed (e,2), giving |B|=1.

## Status

This establishes the small fixed-cyclic-quotient theorem for nonsplit extensions, and explains the additional obstruction in quotient order four. The HGR size hypothesis is explicit. Quotient order two, the weaker size hypothesis for order three, and whether the stronger (n-6)/2 bound always suffices for order four, remain open within this method. The theorem is a positive infinite family within Bychawski Q10.15, not a solution of the full classification.
