# Dense mixed Haar kernels and orbit-quotient lifting in the pure-negative case

Agent 21, 2026-11-30. Candidate partial theorem for Bychawski Q10.15, extending the [fixed-subgroup lifting](full-inversion-pure-negative-agent21.md) beyond singleton support. This reaches cases of K0=L0 with index >=4, previously inaccessible to that lifting.

## Notation and statement

A=B x Q with B a noncyclic abelian 2-group and Q nontrivial odd abelian. H=A union Ab, b inverts A, b²=c in B[2]. The prescribed involution sigma restricts to alpha=beta x (-id_Q), sends b to vb, and satisfies beta²=id, beta(c)=c and (beta+id)v=0. Write psi=-beta, K0=ker(beta+id), D=im(beta-id), L0=D+<v>. Thus L0<=K0 and the allowed rotation connection elements project to B\L0. Write theta(a)=alpha(a)+v+c.

**Theorem.** Let M<=K0, |M|>=16, K=M x Q, C=B/M, k=|C|. Suppose there is a psi-invariant subset J' of C consisting of quotient cosets entirely outside L0, of size j in {1,2,4}, with
- J' aperiodic;
- |J' intersect (J'+d)| <= j/2 for every nonzero d in C;
- each fixed point of the induced psi in J' has a representative fixed by psi in B.

If C admits an exact Haar difference relation, (H,sigma) has a regular connected reduced realization. The same conclusion holds if C has no exact Haar relation but |M|>=64.

For example when K0=L0, choose M<=K0 and an outside psi-orbit pair whose images have difference of order >=4; alternatively choose two outside psi-orbits with distinct nonzero involutory differences modulo M. The two or four projected points satisfy all three conditions, provided in the four-point case the two orbits have disjoint images. The latter disjointness follows automatically from their distinct differences. For a pair the overlap bound is immediate. For four points, overlap three under a nonzero shift would force either a three-cycle (impossible in a 2-group) or a four-term progression in a cyclic coset, inconsistent with two distinct order-two pair differences. A nonzero period must have order 2 or 4; either implies the two involutory differences coincide. This proves the conditions in the four-point case.

## Dense mixed Haar lemma

For any abelian 2-group M of order >=16 and any nontrivial odd abelian Q, put h=|M x Q|. There is a subset S of K=M x Q with exact part-preserving Haar group of common translations and
    |S| > 2h/3,   h-|S| >= h/8+3.
In particular h>=48 and h-|S|>6.

Choose N<=M of index four, L=N x Q, l=h/4>=12. Morris–Spiga (arXiv:2404.12658v1, Theorem 5.1, Corollary 1.3, Table 2) give an exact Haar set E on L with 4<=t=|E|<=(l-6)/2 when l>=14. At l=12 the possibilities and explicit four-sets are C4 x C3: {(0,2),(0,0),(1,1),(2,0)} and C2² x C3: {(0,0,0),(0,0,1),(0,1,0),(1,0,2)}. The exact rooted refinement checker verifies both. In all cases l-2t>=4.

Construct S0 in K. At quotient zero in M/N put L minus E. If quotient C4, add a singleton at a generator. If quotient C2², put a singleton at one generator and two elements in the other generator fiber with difference a nonzero odd element. This size-two marker is aperiodic. Then l-t+1<=|S0|<=l-t+3<=l-1 and |S0|>=l/2+3 (including l=12).

The fine L-fibers in the Haar relation of S0 are intrinsic: same-fiber row common-neighbor counts are at least l-2t and strictly above 4 for differences in E-E. Different fibers have at most four common neighbors. Indeed at most two overlaps of dense and size-two blocks occur, or two singleton/dense overlaps, or two singleton/size-two overlaps; for C4 the bound is at most two. E-E generates L because otherwise the exact Haar relation would have disconnected components admitting independent translations or permutations. Hence the graph of common-neighbor counts strictly greater than four has exactly the fine fibers as components; same for columns. The degree l-t block at quotient zero identifies row and column permutations; the singleton and, when present, degree-two markers force the resulting permutation to commute with each quotient generator, hence a translation. Normalize to fix the quotient fibers. The dense exact blocks force common translations in each matched row and column fiber. The singleton and the aperiodic marker synchronize translations across the generating quotient shifts. Thus S0 is exact, and so is its complement S. The bounds above prove the lemma, since |S0|<=h/4-1<h/3.

## Construct R and W

Put R in the j fibers of A/K indexed by J'. For each two-cycle of induced psi choose an arbitrary translate of S in one fiber and its -alpha image in the other; for fixed quotient points use a representative fixed by psi and add S. Since -alpha fixes K pointwise, all layers are translates of S, and R=-alpha(R). The quotient avoidance assumption ensures R avoids both forbidden difference cosets D x Q and (v+D) x Q.

Let W be the omitted cross connection set, F=A\W. We choose W=theta(W), each layer W_i nonempty proper and aperiodic. Theta acts within paired fibers by affine inversion of K. For any fixed fiber a theta-invariant two-set exists (an orbit with odd coordinates q,-q); a four-set can be obtained by adding an invariant two-set of odd-coordinate zero points, which exists since the zero-coordinate involution acts on an even set. The odd-coordinate multiplicities distinguish the unique q point from all others, and a possible translation period must have trivial odd component because its order divides the even power-of-two cardinality. For arbitrary fibers analogous two- and four-sets exist. The noncentral aperiodic triple T={(0,0),(u,0),(0,q)}, u nonzero in M, q nonzero in Q, has Q multiplicities 2,1, which show that neither a nonzero period nor a reflection center exists: a preserving translation or reflection on Q must fix the two distinct odd coordinates, impossible for a nontrivial translation or any reflection. Once the Q shift is zero, the singleton coordinate forces the M shift zero. Thus T and -T have distinct translate types.

When C has an exact Haar set X, choose |X|<=k/2 by complement. Encode the two bits (1_X(i),1_X(theta_bar(i))) with translate types of size two (00), size four (11), T (01), -T (10). On a two-cycle choose a representative layer and apply theta to it; for a fixed fiber use the invariant sets above. Sizes sum to |W|=2k+2|X|<=3k.

When C is exceptional, the list of abelian 2-groups in Morris–Spiga has k<=32. Assign different even sizes 2,4,...,2f to the f fixed fibers of theta_bar; assign the p two-cycles different odd sizes 3,5,...,2p+1, where f+2p=k. Fixed layers of even size r consist of the nonzero odd-coordinate orbit pair plus an invariant r-2 subset of the even-sized zero-coordinate fiber (every even size is possible by pairing fixed points and using 2-cycles). For r=2 aperiodicity follows from the non-involutory point difference; for r>=4 the Q multiplicities 1,1,r-2 at q,-q,0 ensure any period fixes zero and hence q, so its M translation is zero. For paired layers of odd size r put r-1 distinct M points at odd coordinate zero and one point at q, then apply theta to make the partner. The unequal multiplicities make them aperiodic and noncentral, so every quotient index has a distinct translate type. All sets are available for |M|>=64 and proper in K. Total |W|=f(f+1)+2p(p+2)<=k(k+1).

## Exactness

Use the regular Haar construction as in the preceding paper: T=R union Fb, T=sigma(T)^(-1), with the forbidden differences avoided. Then x~y iff sigma(y)x^(-1) in T is simple undirected, and its double cover is the Haar graph of H with connection T after column relabeling. Same-coset blocks are differences R; cross blocks are sums F, with c offset in one direction.

First distinguish the two coarse cosets in each sheet: two vertices in one coarse coset share at least kh-2|W| neighbors in the opposite dense coset, whereas two in opposite coarse cosets share at most 2j|S| neighbors. An aperiodic j-set in a 2-group has k>=2j (for j=1, k>=2 because a forbidden coset exists). In the exact-quotient case,
    kh-2|W| >= k(h-6) >= 2j(h-6) > 2j|S|.
In the exceptional case h>=192 and h-|S|>=h/8+3>=27. If k<=8, then h-2(k+1)>|S|, so k(h-2(k+1))>2j|S|. For k>=16, k(h-2(k+1))>8h>=2j|S|, because k<=32, h>=192. Thus the coarse cosets are intrinsic, and the dense blocks are distinguished from sparse by degree. A root at identity fixes all four coarse cosets.

Within a same-coset sparse block, vertices in one fine fiber have at least j(2|S|-h) common neighbors. Different fibers have at most (j/2)|S| common neighbors by the J' overlap condition. Since |S|>2h/3 the first bound is strictly larger, so fine fibers in both sheets are intrinsic. Every occupied sparse block is a translate of the same exact Haar relation on K; an isomorphism to another occupied block therefore acts on both endpoint fibers by translations (absorbing the offsets in arbitrary coordinate lifts). Every fine fiber is incident with such a block.

Consequently the cross-layer translate types are preserved by the induced quotient permutations. In the exact-quotient case the first bit makes these permutations preserve the sum-Haar relation for X (with c offset as needed), forcing opposite translations. In the exceptional case all layer types are distinct and the same conclusion follows immediately. Let row shifts be a0,a1 and column shifts -a1,-a0 in the two coarse cosets. Preservation of J' in a same-coset block requires a0+a1 to be a period of J', hence zero. The root fixes a0, thus all quotient shifts vanish. Every W_i is aperiodic, so the internal translations at every cross pair of fibers sum to zero; they are constant on each coarse coset in each sheet. Any occupied same-coset exact block equates its endpoint translations. The root kills all four. The full part-preserving Haar group is therefore exactly H. The cross blocks have nonempty edges for every pair of fine fibers, and the connected occupied sparse blocks link both sheets, so the cover is connected; exactness implies reducedness.

## Explicit new example and limits

Take B=C16 x C8, Q=C3, beta(x,y)=(-x,5y), v=(1,0), c=0. Then K0=L0=C16 x {0,4}. Take M=C16 x 0 and J'={1,3} in C8, whose difference has order four. Use X={0,1,2,4} in C8, exact by integer refinement. The companion script constructs |S0|=9, |R|=78, |W|=24 and verifies the rooted refinement sequence [4,38,397,1102,1509,1536] on the 1536-vertex canonical double cover. This is a positive example with K0=L0, not merely another singleton-lift case.

The theorem is sufficient, not a complete classification of all residual small odd factors. In particular K0 small or all suitable orbit differences killed in large quotient kernels require new ideas. General Q10.15 remains open; independent review and broader priority assessment pending, no original-problem count change.
