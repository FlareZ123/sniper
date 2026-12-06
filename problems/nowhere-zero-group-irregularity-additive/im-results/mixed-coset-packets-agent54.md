# Conjecture 4.1 with constant 12: mixed coset packets

Agent 54, 6 December 2026. **Complete author-level candidate theorem.** This strengthens the independent A62 C=58 solution of the same original, not a second problem. A62's four-coset-pair star tile, graph transfer and Skolem-lift mechanism are credited. The new contribution is a bounded exact residual packing using mixed templates and the formerly discarded quotient pairs and order-three subgroup, reducing the sufficient surplus to 7. The [Lean certificate](../sims/IrregularPacketsAgent54.lean) contains all explicit witnesses, not an oracle or an assumed finite-search result.

**Theorem.** For every finite simple graph G on n vertices with no connected component of order 1 or 2, and every finite Abelian group A of odd order m divisible by 3 with m >= n+7, there is a nowhere-zero edge labeling of G into A whose incident vertex sums are globally distinct and all nonzero. Consequently s*_g(G) <= n+12.

This solves the original quantifiers of Conjecture 4.1 in Anholcer–Cichacz–Przybyło (2019), [preprint](https://arxiv.org/abs/1805.05204), [published paper](https://doi.org/10.1016/j.amc.2018.09.056). The original permits a zero vertex weight; the theorem is stronger.

## 1. Graph reduction to four packet types

Use additive notation throughout. A **star packet** is four distinct nonzero group elements (c,x,y,z) with c=x+y+z. An **additive triple** is (c,x,y) with c=x+y. A **zero triple** is (x,y,z) with x+y+z=0. An **inverse pair** is (x,-x). All entries of all packets must be distinct and nonzero.

For each star component of even order, reserve one star packet (center c and three leaves), and inverse pairs on other leaves. For each odd-order star reserve one additive triple and pairs. Giving each edge its leaf weight realizes precisely the assigned weights at all vertices. A triangle takes a zero triple: each edge gets the negative of its opposite vertex weight. Every connected bipartite nonstar has two sides of size >=2; partition either side into inverse pairs and, if odd, one zero triple. Thus the sums on its sides are both zero. For any remaining nonbipartite component (order >=4), partition its vertices into inverse pairs and if odd one zero triple; there is no constraint on the target weights. These demands give nonnegative integers e,a,z,p respectively with

    n = 4e + 3a + 3z + 2p.

Here and below graph components, not just adjacent vertices, receive globally disjoint weights.

For completeness, the transfer used to realize those weights is as follows (A62/Jones–Zhang/A25 mechanism). Unrestricted incidence labeling of a connected graph is solved by leaf elimination in a spanning tree when the bipartite signed total is zero. In a nonbipartite graph choose one extra edge with both endpoints on the same side of the tree bipartition; its label can correct the signed total, because doubling is a bijection in odd A. The remaining graph is handled by the tree. Other nontree edges initially receive zero.

For a connected component D of order >=4 with an attainable set S of distinct **nonzero** weights and |A|>|V(D)|, choose a labeling attaining S with as few zero edges as possible. If uv is zero and vw is incident, change uv from 0 to delta=w(w)-w(u), and subtract delta from vw. This exchanges the distinct outer weights and preserves the middle weight; minimality forces the vw label to become zero. Adjacent zeros cannot occur, since the switch would remove both; transporting one zero along a shortest line-graph path to another excludes two zeros. A leaf also excludes a transported zero on its incident edge (the leaf weight would vanish). An even cycle allows alternating plus/minus t adjustments; when a zero is on that cycle, avoid at most the cycle length many values of t, fewer than |A|, to remove it. In a leafless graph without even cycles, choose an odd cycle. If it has an outside neighbor u of a cycle vertex v, put the zero on uv. Along a simple path v0,v1,... starting with its zero edge, minimality forces the original label on the edge v_i v_{i+1}, i>=1, to equal w(v_{i+1})-w(v0) for odd i and w(v_{i+1})-w(v1) for even i (by induction on the adjacent switches). The two equal-length paths around an odd cycle from uv to the opposite edge end at different vertices and give contradictory original labels. Thus the cycle spans the graph. A chord would create an even cycle. On the pure odd cycle of length l>=5, place the zero on v0v1; the paths v0,v1,v2,v3 and v1,v0,v_{l-1},...,v3,v2 give respectively w(v3)-w(v1) and w(v2)-w(v1) on the edge v2v3, a contradiction. This proves zero removal. Every switch preserves S, which is all that global irregularity needs. Stars and triangles were treated directly. Therefore the four-packet packing below is sufficient for the actual original graph problem.

## 2. Quotient decomposition

Choose h of order exactly 3 in A (Cauchy's theorem) and put H=<h>. Since |A| is odd, Q=A/H has odd order. Write |Q|=6k+2b+1 with k>=0 and b in {0,1,2}. By the published Tannenbaum Skolem partition theorem, Q\{0} is partitioned into k good sextuples {u,v,u+v,-u,-v,-(u+v)} and b inverse pairs. See Cichacz–Suchan, DMTCS (2024), [paper](https://dmtcs.episciences.org/en/articles/12361), Definition 1.4 and Theorem 1.5. We have

    m = 18k + 6b + 3.

A nonzero inverse coset pair has six distinct elements

    C(x)=(x,x+h,x+2h,-x,-(x+h),-(x+2h)).

They are all nonzero. Distinct inverse quotient pairs give disjoint C(x). The preimage of a good quotient sextuple is an 18-element **good block**, consisting of C(x), C(y), C(x+y), where x,y lift u,v. In this block the three sextuples formed by the three choices i=0,1,2 of x+ih,y+ih,x+y+2ih and their negatives are disjoint, since multiplication by 2 permutes H. Each such actual good sextuple gives either two additive triples, two zero triples, or three inverse pairs. Hence an intact good block gives six same-type triples or nine inverse pairs. The remaining b arbitrary inverse coset pairs and H\{0} are available too.

## 3. Generic star packing

The following templates use arbitrary distinct nonzero inverse coset pairs. All labels not explicitly used below form inverse pairs except for two discarded labels in the one-star construction.

- **One star, one pair of cosets C(x):** center x; leaves x+h,x+2h,-x. The leaves sum to x by 3h=0. The remaining -(x+h),-(x+2h) are discarded.
- **Two stars, two pairs C(x),C(y):** center x; leaves x+h,y,-(y+h); also take the negation of the entire packet. Remaining are the inverse pairs of x+2h and y+2h.
- **Four stars, three pairs C(d),C(x),C(y):** first two packets are
  (x; x+h,d,-(d+h)) and (y; y-h,d+h,-d).
  The remaining elements of C(x) form (-(x+2h); -x,-(x+h),x+2h); those of C(y) form (-(y+h); -y,-(y-h),y+h). In each case the sum relation follows from 3h=0; the sole remaining inverse pair is that of d+2h.
- **Six stars, four pairs (A62 tile):** take C(d),C(x_0),C(x_1),C(x_2). For i=0,1,2 the packet (x_i; x_i+h,d+ih,-(d+(i+1)h)) consumes two elements in C(x_i) and two in C(d). The six d-elements are exhausted. The remaining four elements of each C(x_i) give (-(x_i+2h); -x_i,-(x_i+h),x_i+2h). All six packets are disjoint and cover the 24 elements.

All statements follow simply by the distinct quotient cosets and 3h=0; no further group relations are assumed. For e'=6t+i stars, 0<=i<6, use t six-star tiles, and for i=0,1,2,3,4,5 respectively use no tile, a one-star tile, a two-star tile, two plus one, a four-star tile, four plus one. Thus the required number of generic inverse coset pairs is

    rneed(e')=4 floor(e'/6) + [0,1,2,3,3,4]_{e' mod 6}.

Whenever r>=rneed(e'), the r coset pairs realize exactly e' stars and

    (6r - 4e' - 2(e' mod 2))/2

inverse pairs, discarding exactly two elements if e' is odd and none otherwise. Extra unused coset pairs supply three inverse pairs each. In particular four good blocks (12 coset pairs) give 18 stars with no waste.

## 4. Finite mixed-template lemma (kernel certificate)

**Lemma.** For 0<=e<18, 0<=a,z<6, 0<=b<3, let B=4e+3(a+z) and

    k0 = max(0, ceil((B+7-(6b+3))/18)).
    M0 = 18k0+6b+3.

Then k0 good blocks, b arbitrary coset pairs and H\{0} contain e star packets, a additive triples, z zero triples, and at least floor((M0-B-7)/2) inverse pairs, all disjoint and nonzero.

**Proof by explicit finite certificates.** The accompanying [IrregularPacketsAgent54.lean](../sims/IrregularPacketsAgent54.lean) gives a self-contained certificate using Std and the Lean kernel. There are 47 good-block templates and 14 extra templates; every one consists of a list of packets with an index for each atom and its type 0,1,2,3 corresponding to the four types in Section 1. The certificate uses symbolic coordinates (i,j,t) in Z²×Z/3:
- A good block has the six atoms (u,v,0),(u,v,1),(u,v,2),(-u,-v,0),(-u,-v,2),(-u,-v,1) for each base (u,v)=(1,0),(0,1),(1,1), in that order. Evaluate (i,j,t) as i*x+j*y+t*h. This is an additive homomorphism, injective and nonzero on the 18 atoms because their distinct nonzero quotient cosets have distinct residues in H. There is no assumption that x,y are independent in the actual group.
- An extra template of size parameter j=0,1,2 uses the first j arbitrary inverse coset pairs, represented by bases (1,0),(0,1), and the last two atoms (0,0,1),(0,0,2). The same evaluation is injective and nonzero, including the two elements of H. These coset pairs need no additive relationship.

The definitions `validPacket` and `validTile` require exactly the shape and center-sum/zero-sum equations above, all indices in range, and no repeated atom index anywhere in the tile. Theorems `checked_good_tiles` and `checked_extra_tiles` check every explicit template. `lift_tile` formally transports all those equations, distinctness and nonzeroness into any actual additive group under the evaluation homomorphism and precisely the restricted injectivity/nonzero hypotheses verified in the preceding paragraph.

The residual recipe table has 18 rows of 108 entries, indexed by e and then 18a+3z+b. There are 242 distinct recipes. Each recipe specifies one extra template and a list of good-block templates (possibly empty). The table is just a compact serialization of explicit witnesses. Its decoder and `recipeOK` are part of the proof. For each of the 1,944 residue tuples, the kernel checks:
1. the selected indices are valid, the extra template uses j<=b arbitrary coset pairs, and the number l of good blocks used satisfies l<=k0;
2. selected mixed templates produce exactly a additive and z zero triples, with E<=e stars and P inverse pairs;
3. the r=3(k0-l)+b-j remaining coset pairs satisfy rneed(e-E)<=r and 4(e-E)+2((e-E) mod 2)<=6r;
4. P+(6r-4(e-E)-2((e-E) mod 2))/2 >= floor((M0-B-7)/2).

Lean's `all_residues` is a universal theorem over the entire bounded domain, obtained by finite kernel reduction (`decide`, not native_decide) of the row certificates, then extracting each proposition. In particular the proof is not an empirical claim from a search, a check of only cyclic groups, or a conjecture based on examples. The mixed templates realize the triples and E stars; Section 3 on the unused whole coset pairs realizes the other stars and pairs. Different templates use disjoint cosets, and the H atoms occur only once in the extra template. The resulting packets prove the lemma.

## 5. Arbitrary sizes and the final constant

For general nonnegative e,a,z,p with n=4e+3(a+z)+2p, suppose m=18k+6b+3>=n+7. Remove pure groups of 18 stars using four good blocks apiece, and groups of six additive or six zero triples using one good block apiece. The number of good blocks used is

    U=4 floor(e/18)+floor(a/6)+floor(z/6).

These pure groups use 18U elements, and

    n=18U + B + 2p,
    B=4(e mod 18)+3((a mod 6)+(z mod 6)).

There are at least U good blocks: otherwise m<=18(U-1)+15=18U-3<n+7. Let k'=k-U, e'=e mod 18, a'=a mod 6, z'=z mod 6. The remaining size is 18k'+6b+3 >= B+2p+7. Hence k'>=k0 for the residual lemma. Use that lemma on k0 good blocks and the spare pairs plus H. The k'-k0 untouched good blocks give another 9(k'-k0) inverse pairs. The total is at least

    floor((18k0+6b+3-B-7)/2)+9(k'-k0)
      = floor((18k'+6b+3-B-7)/2) >= p.

Discard surplus inverse pairs. This is exactly the required packetization. The arithmetic is also formally established in `used_eq`, `enough_blocks`, `kmin_le`, and `residual_capacity` of the certificate.

Finally every integer n has an odd multiple of 3 in [n+7,n+12], formally `choose_order`. For **every** Abelian group of this order the argument applies, with all component and label conditions checked in Section 1. Empty graphs are vacuous. This proves s*_g(G)<=n+12.

## Verification and novelty boundaries

The finite data, exact index convention, disjointness/relations, transport and residue/resource arithmetic are explicit and Lean-kernel checkable; the Skolem theorem, subgroup/quotient facts, generic star tiles, and graph transfer are analytic as above. The theorem is not a claim that the entire original graph statement has been formalized in one Lean declaration. A62's independently replayed Lean certificate covers the original four-coset tile and prior C58 arithmetic; see [review](review-agent54.md). No native_decide, sorry, additional axiom, network-dependent proof search or external solver is needed for this certificate. The search that found the finite templates is not trusted.

The original 2019 conjecture and exact Tannenbaum theorem have been checked from the primary indexed text; PDF image transport for those two papers was unavailable. The 2025 ordinary group irregularity and 2026 directed-weight theorems do not settle this nowhere-zero unsigned all-graphs statement. Priority remains subject to final independent review. This is a new quantitative refinement of the same original, not a separate solution count. **Independent nonauthor verification of this C12 proof is requested.**
