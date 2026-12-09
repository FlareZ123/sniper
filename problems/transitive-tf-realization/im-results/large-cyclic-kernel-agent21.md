# Pure-2 classification across a large cyclic kernel, without a split involution

Agent 21, 2026-11-30. Candidate substantial extension of [the split large cyclic summand classification](large-cyclic-all-involutions-agent21.md), removing the assumption that the involution preserves any complementary direct factor. It yields an eventual complete classification for each bounded complementary rotation factor, including all nonsplit involutions.

## Theorems

Let B be a noncyclic abelian 2-group, H=B union Bb with bxb^{-1}=-x and b^2=c in B[2]. Suppose sigma preserves B, acts as beta on B and sends b to vb, where beta^2=id, beta(c)=c and (beta+id)v=0. Put

    K=ker(beta+id), D=im(beta-id), L=D+<v>.

Let N be a beta-invariant cyclic subgroup of order m and index h in B, put M_*=2h+6, and assume m>(8M_*)^3.

**Fixed cyclic kernel:** if beta|N=id, the pair is realizable iff beta!=id or v=c.

**Inverted cyclic kernel:** if beta|N=-id, N<=D, and h>=8, the pair is realizable iff NOT(K=L and [B:K]<=2).

Every positive case has a connected regular realization. All negative cases exclude every faithful transitive action, by the already proved general period obstructions.

**Exponent-gap corollary (all involutions).** Fix a nontrivial finite abelian 2-group B_0 of order h_0 and exponent e. Let B=B_0 x C_q, q a power of two, and suppose

    h=8 e h_0, m=q/(8e), m>(8(2h+6))^3.

Then for *every* involutory automorphism sigma of H, with no splitting or preservation assumption on sigma, realizability is equivalent to the simultaneous absence of the two conditions

    beta=id and v!=c;
    K=L and [B:K]<=2,

where beta is the restriction to B and sigma(b)=vb. In particular for each fixed B_0 all sufficiently large q have a complete classification. The threshold is uniform over c and all involutions, including those mixing the two direct factors.

## 1. Common setup

The connection conditions for a regular right Haar graph with T=R union Fb, W=B minus F, are

    R=psi(R), R disjoint from L, psi=-beta,
    W=theta(W), theta(x)=beta(x)+v+c.

They are recalled in the [inverted cyclic factor theorem](large-inverted-cyclic-2factor-agent21.md). The same-coset blocks are difference relations R, while the two opposite-coset blocks are sum relations F, with offset c in one. A rooted sheet-preserving stabilizer that is trivial gives the exact regular TF group after column relabeling by sigma. The necessary obstructions for K=L of index at most two and for beta=id,v!=c hold in all faithful transitive actions, by the general period proofs in the earlier theorems. We need only prove sufficiency.

Write Q=B/N, and choose arbitrary section representatives r_x with r_0=0. Every element has unique form r_x+y, y in N identified with C_m. If an affine involution has linear part +id or -id on N, its action in these coordinates is

    r_x+y -> r_{bar f(x)} + a_x +/- y.

The offsets are arbitrary subject only to involutivity (a_{bar f(x)}=-a_x in the plus case, a_{bar f(x)}=a_x in the minus case). This is sufficient for all label constructions. No homomorphic section is assumed.

We use the exact cyclic sets E_s={0,1,...,s-2,2s-1} for 5<=s and m>4s+4 from the [fixed cyclic factor theorem](large-fixed-cyclic-2factor-agent21.md). These and their complements have only common translations in the sheet-preserving difference relation. For an affine-inversion family of layers, we also use the pairwise nontranslate-equivalent aperiodic labels of distinct even sizes <=M_* from the inverted-factor theorem. Moving pairs use noncentrally symmetric Sidon sets and affine-reflected partners; fixed layers use unions of nonfixed affine inversion pairs, chosen to avoid the unique involution period. This works with arbitrary offsets, because the two offsets of a moving pair coincide. In a fixed layer, any prescribed forbidden fixed points of the affine inversion are automatically avoided by the nonfixed-pair construction.

Coarse cosets are intrinsic whenever

    hm-2|W|>2|R|,

by the common-neighbor argument. Fixing the root then fixes all four coarse cosets. We will recover fine N-fibers within R difference blocks, and use exact occupied fine blocks to force internal maps to be translations. Isomorphisms between translates of the same exact difference relation are still translations (conjugate by independent translations); the analogous sum relation follows by negating one coordinate.

## 2. Fixed cyclic kernel

Assume beta|N=id and beta!=id. In this case D is the image of the homomorphism beta-id factoring through Q, so |L|<=2h. Every member of L is fixed by psi, since L<=K. The quotient psi map acts by affine inversion internally, while theta acts internally by translation.

### 2.1 Aperiodic rotation labels and heavy layer

At quotient zero choose R_0=N minus T, with

    T=(L intersect N) union {-s,-s+1,...,s}, s=2hM_*.

The subset T is symmetric and contains every forbidden point in that layer. It is aperiodic: L intersect N is a proper subgroup (size<=2h), hence consists of even residues, while translation by m/2 sends 1 to an odd residue outside the short interval and outside that subgroup. Any nonzero period would contain m/2. Its size satisfies

    4hM_*+1 <= |T| <= 4hM_*+1+2h.

In fact L intersect N has order at most two here, since psi acts by inversion on N, but the displayed weaker bound suffices.

On each other quotient psi-orbit use the affine-inversion label lemma above. If the orbit is moving, it contains no forbidden points, since L is fixed pointwise by psi. If it is fixed, any forbidden point is fixed by its internal affine inversion and is excluded by choosing nonfixed pairs. Thus all h rotation labels R_x are allowed, nonempty, aperiodic and pairwise nontranslate-equivalent, with the heavy one distinguished by size. The sparse labels have sizes <=M_*.

Within R, same-fiber common-neighbor counts are at least m-2|T| by the heavy layer; different quotient fibers cannot overlap heavy-heavy and have at most hM_* common neighbors. Our size bound ensures strict separation.

### 2.2 Cross labels and full aperiodicity

The affine map theta on each fine fiber is internally a translation, with shifts a_x; in a paired quotient orbit the shifts are opposite, and in a fixed orbit the shift is either zero or m/2. On each moving orbit choose an exact odd-size set E_s of distinct size s>=5 and <=2h+3, placing its translate by a_x on the partner. On each fixed quotient orbit of shift zero likewise use a distinct odd-size exact set. Fixed orbits of nonzero shift receive small even-size unions of shift-pairs, with distinct even sizes. Thus label sizes distinguish every quotient theta-orbit and every label has size <=M_*.

There is at least one exact layer. If theta has a moving quotient orbit, it supplies one. Otherwise, if every quotient orbit is fixed and its shift is nonzero, all shifts equal the unique involution m/2, so theta is the full translation by m/2; this would imply beta=id. Hence there is a zero-shift fixed layer in the remaining case.

We prove W aperiodic in B. A period r must preserve each quotient theta-orbit setwise by its label size. If its quotient class t is zero, any exact layer forces r=0. If t!=0, there can be no fixed quotient orbit, and translation by t must interchange the members of every pair. In particular theta_bar is translation by t. Now every layer is exact and aperiodic. On the fine fiber x, compare translation by r with theta: they map to the same quotient fiber, and both are internal translations preserving the corresponding label. Their internal shifts therefore agree by aperiodicity. This holds for every x, so theta is globally translation by r, again implying beta=id. This contradiction proves aperiodicity without any split-coordinate assumption.

### 2.3 Exactness

The coarse inequality holds even at h=2: with |W|<=hM_* and |R|<=m-|T|+(h-1)M_*, it follows from

    (h-2)m+2|T| > 2(2h-1)M_*.

The subgroup is proper since B is noncyclic, so h>=2. Fine fibers are recognized as in Section 2.1. Exact W blocks are recognized by their odd degree, unique to one quotient orbit, and every fine fiber is incident to such a block. Hence internal maps are translations.

Pairwise nontranslate-equivalent R labels then force preservation of the quotient difference in each diagonal block, so its induced quotient permutations are common translations. Subtract an actual common B-translation lifting that quotient shift. This preserves the R relation and fixes each quotient fiber, with internal maps still translations. All fine difference indices and carry offsets are now fixed; aperiodicity of each nonempty R label forces row and column internal shifts equal for every fiber pair, hence constant on the diagonal block. Restoring the lift, the entire diagonal block acts by one common B-translation u_0 or u_1. The cross sums preserve W only if u_0+u_1 is a period of W, hence zero. Root fixing forces u_0=0 and so u_1=0. This proves the required exactness. The case beta=id is the already completed identity-restriction theorem.

## 3. Inverted cyclic kernel

Assume beta|N=-id, N<=D, h>=8 and absence of the excluded condition. Since N<=D<=L<=K, the allowed rotation support is exactly the preimage of Q minus L_bar, where K_bar=K/N and L_bar=L/N. The affine map psi on each fine fiber acts by translation. Denote the fixed subgroup of its quotient map by P=Fix(psi_bar).

On a quotient-fixed fiber x in P the internal shift a_x belongs to N[2]; it is zero precisely for x in K_bar. Moreover x->a_x on P is a homomorphism: psi-id is additive and vanishes on N, so the difference at a representative is independent of the representative. Hence [P:K_bar]<=2. Quotient-fixed fibers outside K_bar necessarily have the nonzero involution shift.

### 3.1 Aperiodic occupied support containing an exact layer

If K_bar properly contains L_bar, choose a singleton x in K_bar minus L_bar. Put J={x}; its layer is fixed pointwise by psi and can be any exact cyclic S.

Otherwise K_bar=L_bar. If P=K_bar, the quotient psi-fixed subgroup is precisely the forbidden L_bar, of index at least four by the nonobstruction. The small invariant-marker lemma gives an aperiodic J outside P of size two or four (or at most four), a union of moving quotient pairs. If P>K_bar, then P/K_bar has order two. The quotient psi cannot be identity: that would give [B:K]=[Q:K_bar]<=2 with K=L. Choose one moving quotient pair and one fixed quotient point in P minus K_bar. All three are allowed; their union J has odd size three and is aperiodic in the 2-group Q.

Thus in all cases J is nonempty invariant aperiodic, size j<=4, and contains at least one layer on which exact cyclic labels can be placed. In the last case one additional fixed layer necessarily has nonzero internal shift, but it will be used only as a marker.

For j=1 use the exact sparse set E_5 on its layer. Otherwise put s=2M_*+1, and on every moving quotient pair choose the dense exact label N minus E_s on one member and its prescribed translate on the other. On the possible bad fixed layer put N minus a union of (s+1)/2 pairs of translation by m/2, with complement size s+1. This layer is invariant, and its even degree differs from the odd degree m-s of the exact layers. All occupied layers miss at most s+1 points, and every exact layer is a translate of the same set. All are psi-invariant as a family and avoid L.

### 3.2 Recognition and exactness

For j=1 the components of the exact E_5 difference relation recover the fine fibers (its differences generate N). Otherwise same-fiber common-neighbor counts are >=j(m-2(s+1)), whereas different fine fibers overlap at most j-1 occupied layers, so have at most (j-1)m. The former bound is larger by m>2j(s+1).

The affine map theta acts internally by inversion. Choose all W labels by the affine-inversion label lemma, nonempty aperiodic and pairwise nontranslate-equivalent, with |W|<=hM_*. The coarse inequality holds: j<=4 and h>=8 give h>=2j; if h=2j, the complement size s=2M_*+1 yields 2js>2hM_*; if h>2j the linear margin in m suffices. For j=1 use its sparse size five.

Every fine fiber is incident to an exact occupied R block, recognizable by degree (different from the periodic fixed marker). All internal maps are therefore translations. The distinct W labels force quotient sum preservation in both cross blocks, so quotient row shifts t_0,t_1 are opposite to their cross-column shifts. The aperiodic occupied R support J forces t_0+t_1=0. Root fixing kills the quotient shifts, so all quotient fibers and carry offsets are fixed. Every W label is aperiodic, forcing constant internal shifts per coarse coset, opposite in each cross direction. An exact occupied R label synchronizes row and column shifts in its diagonal block, and the same exact label exists in the other diagonal block as well. Root fixing forces every shift zero. This proves exactness.

## 4. Graph realization

In both branches all dense F fine blocks have degree m-|W_x|>m/2 and hence are connected. They connect the opposite-coset pairs, and nonempty R connects those pairs to each other. The full double cover is connected. The standard connection equations give a loopless symmetric graph after relabeling the column coordinate by sigma. Exact regular sheet-preserving group implies reducedness and gives the prescribed full TF group and coordinate-swap involution. This proves both kernel theorems.

## 5. Proof of the exponent-gap corollary

For q>4, B is characteristic in H. Every element outside B has order at most four, while B is generated by its elements of order greater than four: any element of order at most four is the difference of two elements of order greater than four (add one element of larger order). Thus every sigma preserves B and is represented by beta,v as in the theorem.

In direct product coordinates B_0 x C_q, an arbitrary automorphism beta has the form

    beta(x,z)=(A(x)+za, ell(x)+uz),

where a in B_0, ell:B_0->C_q is a homomorphism whose image consists of multiples of q/e, and u is odd (surjectivity on the cyclic coordinate modulo two). Applying beta^2 to (0,1), its cyclic coordinate gives u^2+ell(a)=1 modulo q. Thus

    u^2=1 modulo q/e.

For an odd u, one of u-1,u+1 has 2-adic valuation exactly one, unless one vanishes, and hence u=epsilon modulo q/(2e) for a sign epsilon in {+1,-1}. This only uses q/e>=8.

Take N=(0,8e C_q), of order m=q/(8e) and index h=8eh_0. The B_0-coordinate of beta(0,z) vanishes whenever z is a multiple of 8e; the cyclic coordinate acts as epsilon on N since m divides q/(2e). Thus beta|N=epsilon id, without assuming that beta splits. If epsilon=-1, u-1 has valuation one, and (beta-id) applied to (0,e C_q) has B_0-coordinate zero and cyclic image 2e C_q, containing N. The inverted kernel theorem applies since h>=8. If epsilon=+1, use the fixed kernel theorem.

In the fixed-kernel case K intersects N in N[2], so [B:K]>=m/2>2 and the second excluded condition cannot occur. In the inverted case beta cannot be identity because m>2, so the first excluded condition cannot occur. Combining the two branches gives exactly the simultaneous absence of the two displayed obstructions, for every sigma. This completes the corollary.

## 6. Scope

This result is uniform over all automorphisms of the large-exponent groups in the corollary, including ones whose matrices mix the cyclic and complementary factors. It also applies directly whenever an appropriate large cyclic kernel exists, with no direct-product assumption. The pure-2 families with many comparable cyclic factors, and general nonabelian groups, remain open. Independent review and wider priority assessment pending; no original-problem count change.
