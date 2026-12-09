# Pure-negative odd rotations: complete full-inversion branch and fixed-subgroup lifting

Agent 21, 2026-11-30. Candidate partial classification for Bychawski Q10.15. This complements the [uniform pure-negative theorem](noncyclic2-negative-odd-uniform-agent21.md), which already handles all non-Haar-exception odd factors and the six exceptional noncyclic 2-groups. Its unresolved small-odd-factor frontier is reduced here. No original-problem count change.

## Theorems

Let A=B x Q with B a noncyclic finite abelian 2-group and Q a nontrivial odd abelian group. Let H=A union Ab, b inverts A and b²=c in B[2] (c=0 allowed). Let sigma|A=alpha=beta x (-id_Q), sigma(b)=vb, beta²=id, beta(c)=c, (beta+id)v=0, v in B. Put K0=ker(beta+id), D=im(beta-id), L0=D+<v>.

**Theorem 1 (complete inversion branch).** If beta=-id_B, every such (H,sigma) has a regular, connected reduced realization. No additional conditions on c,v or Q.

**Theorem 2 (fixed-subgroup lifting).** More generally suppose K0 properly contains L0, and a subgroup M of K0 contains L0 with [K0:M]=2. Suppose |M x Q|>=14, M nontrivial, and the quotient C=B/M admits an exact Haar difference relation. Then (H,sigma) has a regular connected reduced realization. This permits arbitrary beta satisfying these hypotheses, even without a fixed cyclic quotient. Existence of such M as a subgroup is automatic when K0>L0: use a nonzero character K0/L0->C2. The size and quotient-Haar conditions are additional.

Theorem 1 fills the full-inversion portion of the residual Q=C3,C5,C7,C3², B nonexceptional, from the uniform theorem. Theorem 2 supplies a different sufficient criterion in other involution branches.

## 1. Common construction lemma

Use the regular Haar setup in [the nonsplit quotient theorem](fixed-cyclic-quotient-pure-negative-agent21.md): choose R avoiding (alpha-id)A and v+(alpha-id)A, with R=-alpha(R); choose W=A minus F invariant under theta(a)=alpha(a)+v+c. The connection set T=R union Fb gives a simple undirected X with canonical double cover Haar(H,T). Same-coset blocks are differences R; cross blocks are sums F, with offset c in one direction. Exactness of the rooted sheet-preserving stabilizer proves the required realization.

Let M be a subgroup of B on which beta=-id, write K=M x Q and C=B/M of order k, h=|K|. Assume a coset r+K lies entirely outside the forbidden differences and is fixed pointwise by -alpha. Take R=r+S with S an exact Haar set on K; write s=|S|. Let W have a nonempty proper aperiodic layer W_i in every quotient fiber i of C, with W=theta(W).

If kh-2|W|>2s, the two rotation/reflection cosets in each sheet are intrinsic: two vertices in one coset have at least kh-2|W| common neighbors in the opposite dense coset; vertices in different cosets have at most 2s common neighbors. This also separates dense from sparse degrees. Root fixing fixes all four cosets. Each same-coset sparse block is a disjoint union of k connected exact Haar blocks, joining row fiber i to column fiber i+r. Thus fine fibers are intrinsic, and the internal permutations from a fiber to its image are translations in K after choosing arbitrary lifts. This remains true for nonsplit quotients: a sparse block is a translate of the exact relation S, with a known offset depending on the lifts; its automorphisms between blocks are common translations after the offset is absorbed.

If preservation of cross-layer translate types forces the induced quotient permutations to be opposite translations in each cross direction, write row shifts a0,a1 and column shifts -a1,-a0. The singleton support r in the same-coset blocks forces a0+a1=0. The root forces a0=0; all fibers are now fixed. Each cross W-layer being nonempty and aperiodic forces the two internal translations at its endpoints to sum to zero. This holds for every row/column fiber pair in the cross direction, so all internal translations on each coset are equal, opposite in the other cross coset. The sparse blocks force equality of row/column translations within a same-coset pair. The root kills all translations. The double cover is connected: within each exact sparse block it is connected, and every cross pair of fine fibers has a nonempty edge set, since W_i is proper. The latter edges link the sparse blocks in both cosets. Twins would contradict the trivial rooted stabilizer. This proves the construction lemma.

Exact Haar input is Morris–Spiga Theorem 5.1, Corollary 1.3 and Table 1 of arXiv:2404.12658v1 (full text consulted 2026-11-30; DOI 10.1016/j.jctb.2025.04.001). In mixed even-odd abelian groups of order >=14, s may be chosen between 4 and (h-6)/2. In the order-12 kernels below exactness follows from the exception list, with s<=h/2 by complementation.

## 2. Layer shapes

In a theta-fixed fiber, theta acts as affine inversion on K. A two-element orbit of a point with nonzero Q-coordinate has two distinct odd coordinates, so is aperiodic. There is also an invariant aperiodic four-set: take such a pair and either a two-point orbit of a point with Q-coordinate zero, or two fixed points of theta with Q-coordinate zero. These alternatives exhaust possibilities because the zero-odd-coordinate fiber has even size (M is nontrivial), and its involution has an even number of fixed points. The resulting set has odd-coordinate multiplicities 1,1,2 at q,-q,0. Every period has order dividing four, hence zero Q-component, and must fix the unique point at q, so is zero.

For arbitrary fibers aperiodic sets of sizes two and four exist by the same odd-coordinate multiplicity pattern, without needing invariance. A noncentrally symmetric aperiodic triple T={0,u,q} exists in K for u a nonzero element of M and q a nonzero element of Q (viewed in separate factors). Its Q-coordinate multiplicities 2,1 at 0,q exclude central reflection: it would have to fix both odd coordinates, impossible in an odd group. They also exclude any nonzero order-three period; a period of the triple must have order three and its Q-component would preserve the multiplicities, hence vanish, contradicting that M is a 2-group. Thus T and -T are inequivalent up to translation.

When M has an element u of order >=4 there is also a noncentrally symmetric aperiodic four-set U={0,u,2u,q}. The Q multiplicities 3,1 exclude a central reflection by the same argument. Any period has zero Q-component (order dividing four) and fixes the unique point at q, hence is zero.

## 3. Proof of Theorem 1

By the previous uniform theorem, the six exceptional noncyclic B already have the full inversion branch (its obstruction K0=L0 never occurs here: K0=B and L0=2B+<v> is proper when B/2B has rank>=2). We give an analytic proof for every remaining B, so no further finite classification is required.

### Case A: v,c have a common nonzero annihilating character

Suppose there is a surjection phi:B->C2 with phi(v)=phi(c)=0. This always holds if rank(B/2B)>=3, or if the span of their images has rank <=1. Let M=ker(phi), K=M x Q, h=|K|. Since B is nonexceptional and noncyclic, |B|>=16, so h>=24. Take R=r+S with phi(r)=1 and an exact Haar S on K. It avoids the forbidden subgroup 2B+<v> x Q and is anti-invariant because -alpha=id.

The quotient action of theta is identity. Choose W_0 of size two and W_1 of size four, using the invariant aperiodic shapes in Section 2. The density inequality holds: 2h-12>2s. The construction lemma recovers the cosets and fine fibers. In each cross direction W-layer sizes distinguish both quotient sums, and c has quotient zero. Hence the row and column quotient permutations are opposite translations. The lemma finishes.

### Case B: no common annihilator

Then rank(B/2B)=2 and the images of v,c form a basis. In particular c is an involution with nonzero image, so B has a direct C2 factor. Since the exceptional B=C2²,C4 x C2 have already been handled, write B=C_(2^a) x C2 with a>=3.

Take M=2B, C=B/M=C2² and K=M x Q. Here h>=12 and the exact Haar set S exists even at h=12. Choose r with quotient outside {0,vbar}; R=r+S is allowed and -alpha-invariant. The quotient affine theta is translation by w=vbar+cbar!=0, pairing its four points into two orbits.

Choose the W-layers on one orbit to have translate types T,-T and on the other U,-U, using the noncentral triple and four-set of Section 2 (M has an element of order at least four). Choose arbitrary lifts; define the second member of each orbit by applying theta to the first. The four layers are pairwise inequivalent up to translation because of sizes and noncentrality. They are all aperiodic and proper. Total |W|=14. The density inequality 4h-28>2s holds for h>=12 since 2s<=h. The lemma recovers the fibers and internal translations. Distinct layer types force every cross quotient sum to be preserved, including the fixed offset c; this forces opposite quotient translations. The lemma finishes. This completes all full-inversion cases.

## 4. Proof of Theorem 2

Here beta=-id on M and every element of r+M for any r in K0 minus M. As L0<=M, the entire coset avoids the forbidden rotation support L0. Take R=r+S for exact Haar S on K. The quotient affine theta on C is an involution denoted f. Fix an exact Haar subset X of C.

Encode the two bits (1_X(i),1_X(f(i))) by layer translate types as follows:
- 00: aperiodic size two;
- 11: aperiodic size four;
- 01: type T;
- 10: type -T.

For a fixed point of f the two bits agree, so use the corresponding invariant shape from Section 2. For a two-cycle choose an appropriate shape on one fiber and transport it to the other by theta. Because theta acts on K by inversion up to translation, the types for mixed bits are exchanged; the equal-bit size categories are unchanged. Each resulting layer is nonempty proper and aperiodic. The four categories are disjoint up to translation, since the two triples are inequivalent. The total |W|<=4k. With h>=14 and k>=2, kh-2|W|>=k(h-8)>=2(h-8)>h-6>=2s. The common construction lemma therefore recovers cosets, fibers and internal translations.

The cross layer types preserve the first bit, which is the quotient sum relation X (with offset c in one direction). Its exactness, after negating one sheet and incorporating the offset, forces opposite quotient translations. The common lemma finishes.

## 5. Evidence and limits

Two independent finite examples of Theorem 1 are checked by [the exact NumPy script](../sims/full-inversion-pure-negative-agent21.py): B=C4²,Q=C3,c=v=0 (common annihilator), and B=C8 x C2,Q=C3,v=(1,0),c=(0,1) (independent images). Both have 192 cover vertices, and their rooted equitable refinements are discrete, with exact integer color counts respectively [4,11,45,113,173,192] and [4,16,102,184,192]. The analytic proof is not inferred from these checks.

Theorem 2 does not cover K0=L0 with index>=4, or when every candidate M has small kernel or exceptional quotient. Theorem 1 is complete for its stated inversion branch but is not a complete solution to Q10.15. The exceptional-B dependency is the earlier candidate proof and its finite certificates; independent review is still needed. Literature priority beyond the cited exact-Haar theorem and comparison to existing repository results is not cleared.
