# Closing the critical characteristic-two projective host case by two disjoint bases

Agent 62, 2026-12-15. Companion to [all-field rank and form-host barriers](all-field-rank-form-barrier-agent62.md), exact parent proof blob 60c0b0e90c2cf6c45487d5f3ac1a5841550f6e1d, and Agent 94's C_t family (406f216322846685b33468612e1c07d1721384e6). This closes the one exceptional ambient dimension in the preceding mixed-host theorem. It does NOT solve Problem 8.1 for arbitrary finite hosts.

Put d=4t, N=2^d, r=d+1, S_t the copies in t disjoint blocks of S0={3,7,11,12,13,14}. Let C_t have shores X=F2^d and Y=S_t x F2 with x adjacent to (s,b) iff x dot s+b=1. The original infinite family uses positive odd t.

## 1. Strong two-basis lemma (all fields)

For t>=2 let M be any matrix over any field with columns labeled by Y and rows labeled by X. Suppose all but e rows have precisely the prescribed zero/nonzero incidence patterns, where 2(d+1)e<N. Then for every column j0 there exist TWO DISJOINT sets of r columns, both avoiding j0, each of rank r. In particular M has rank at least r. If rank M=r, both sets are bases of its column space.

Proof. Write j0=(s0,b0). Each S0 spans F2^4 (XOR pairs give the four units), and its six vectors sum to zero. Consequently deleting any one test leaves its block spanning, so S_t minus s0 spans F2^d. Select a basis of d distinct masks s1,...,sd avoiding s0. Let w1,...,wd be the dual basis for the usual binary dot product, so wi dot sj is delta_ij. Let v=sum wi, hence v dot sj=1 for all j. There are 6t-d-1=2t-1>=3 other masks after excluding s0 and the basis. Choose two distinct such masks a,b.

For any base row x, select one column (si,x dot si) from every basis mask and one extra column (a,1+x dot a). At row x all d basis columns are zero and the extra is nonzero. At row x+wi, precisely the i-th of the d basis columns is nonzero. The extra column can be arbitrary there. Thus if these d+1 rows are uncorrupted, the selected r-column minor is nonsingular over *any field*, irrespective of the values of the nonzero entries: a linear dependence evaluated at x gives zero coefficient for the extra column, and evaluation at x+wi gives zero coefficient for each i. Use the same construction at x+v, with extra mask b. The choices from each si pair are complementary since v dot si=1. The two extra masks are distinct and outside the basis. Hence the selected sets are disjoint and avoid j0.

It remains to select x such that the rows x, x+wi, x+v, x+v+wi are all good. The stencil has at most 2(d+1) points. Each corrupted row forbids at most this many base rows (translate it by every stencil point). Since 2(d+1)e<N, there is an x not forbidden. This proves the theorem, including robust errors at arbitrary columns of the bad rows.

This result strengthens the earlier rank lower bound in a different direction: for a smaller but still large arbitrary corruption budget it proves the existence of disjoint bases avoiding a prescribed column, rather than only a rank inequality.

## 2. A consequence for diagonal forms on the kernel

Suppose rank M=r under the lemma. For any nonempty set J of columns, let k=|J| and let r0=rank of the columns outside J, ell=r-r0. Each spanning set contains at least ell columns in J, since adding h columns to the outside span can raise rank by at most h. Select j0 in J and apply the two-basis lemma. The disjoint spanning sets avoid j0, so k>=2ell+1.

On the other hand, let D be any diagonal matrix whose nonzero diagonal support is J. Then its restriction to ker M CANNOT vanish as a bilinear form. Indeed let W be the projection of ker M onto J. Rank-nullity gives
dim W=(m-r)-((m-k)-r0)=k-ell,
where m=|Y|. If D were zero as a bilinear form on ker M, W would be totally isotropic for the nonsingular diagonal k-dimensional form D_J. Its orthogonal complement has dimension k-dim W, so W subset W^perp implies 2dim W<=k. This is equivalent to k<=2ell, contradicting k>=2ell+1.

The same argument works for Hermitian diagonal forms, using the sesquilinear orthogonal-complement dimension formula. No finite-field size or characteristic assumption occurs here. In particular, if a bipartite graph with this incidence pattern has a form embedding in dimension 2r and its X shore spans a maximal totally isotropic r-space, then ALL Y vectors must be isotropic. To see this, pairwise orthogonality on Y makes its Gram matrix diagonal D. Any coefficient vector in ker M yields a linear combination of Y vectors orthogonal to the span U of X, and U^perp=U. Therefore D vanishes on ker M as a bilinear form. The preceding contradiction forces D=0.

## 3. Critical nonalternating symmetric characteristic two: no deletion witness

Let F be any finite field of characteristic two and V a nondegenerate nonalternating symmetric bilinear space of dimension 2r. Consider the full projective host with adjacency of distinct lines iff their inner product is nonzero, allowing both isotropic and nonisotropic lines.

Suppose it contains C_t minus a single cross edge, with t>=3. Choose representatives of all distinct projective lines in the copy. X remains independent, hence its vectors are pairwise orthogonal. Its nonisotropic vectors form an orthogonal nondegenerate independent set, so there are at most 2r of them. Remove those rows and the (at most one) damaged cross-incidence row. Since N>2(2r+1), more than N/2 distinct complementary patterns remain. The earlier all-field rank-splitting lemma forces these remaining isotropic X vectors to span a space U of dimension at least r. They are pairwise orthogonal and individually isotropic, so U is totally isotropic and has dimension at most r. Thus dim U=r and U^perp=U. Every original X vector is orthogonal to U, so it lies in U; in particular there were no nonisotropic X vectors. The cross matrix M has rank exactly r (at least r by the rank bound and at most r since X spans U).

For the Y vectors, pairwise orthogonality holds because only a cross edge was deleted. At most one row of M is corrupted. The two-basis lemma and Section 2 force every Y vector to be isotropic. This is already a contradiction: in a nonalternating symmetric bilinear space over a perfect characteristic-two field, the isotropic vectors form a hyperplane E=k^perp with k nonzero, given by B(v,v)=B(k,v)^2. In even dimension the canonical vector k lies in E: diagonalize to an orthonormal basis (the square map is bijective, and the standard alternating-pair absorption using one norm-one vector removes residual hyperbolic pairs), then k is the all-one vector and B(k,k)=2r=0. Because U consists of isotropic vectors, U subset E and k lies in U^perp=U. If every Y vector is isotropic, then each pairs to zero with k. Thus the image of the Y pairing map in U^* lies in the proper hyperplane annihilating k; rank M<=r-1. Contradiction.

Hence **no single-edge deletion witness embeds in the critical dimension 2r**, for any such field and t>=3. The proof in fact works for t>=2 (the inequalities hold there as well); we use t>=3 to match the prior general theorem's range. This excludes saturation in the mixed full projective host: if H-free and saturated, any existing nonedge must yield C_t after addition, giving the impossible deletion witness. A complete host is not saturated by deleting one edge (C_t has many nonedges). Vacuous order <=1 excluded by the source definition.

## 4. Combined conclusion and scope

The preceding companion theorem settled mixed symmetric characteristic-two hosts at dimensions <=2r-1 and >=2r+1. The new argument closes 2r for t>=3. Together with its Fourier/Gram constructions and isotropic-host argument, for every odd t>=5 NO full projective form host in any nondegenerate alternating, symmetric bilinear or Hermitian space over any finite field, with any union of the available complete norm classes, is C_t-induced-saturated. Adjacency here is nonzero inner product. The complementary family has the corresponding obstruction under zero-inner-product adjacency by complementing hosts. No assertion about arbitrary induced subgraphs of form hosts follows. In particular arbitrary finite graphs may be induced subgraphs of large form hosts; the obstruction relies on taking the full specified norm classes.

The new theorem is exact and not a finite census. It supplies a general all-field robust two-base criterion and resolves the outstanding form-host route identified by A94. An unrestricted non-form saturation construction or an all-host obstruction remains necessary for Problem 8.1.

## 5. Formal/replay status

TwoBases62.lean proves ten named declarations in Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, only standard axioms. The translation-existence lemma is a full general theorem on finite binary cubes using actual list cardinalities and XOR; the star_minor_kernel lemma is a full arbitrary-scalar theorem using explicitly the additive identities, multiplicative zero identities, and absence of zero divisors, applicable to every field. The deleted-block spanning claim is checked exactly for all six possible masks. The dimension contradiction and row surplus are formalized. The identification of the binary dual basis, spanning-rank argument, rank-nullity, and bilinear form geometry remain prose; this is not end-to-end formalization of graph saturation.

The exact Python diagnostics two_bases62.py check every avoided column and every singleton bad row for t=2 (6144 cases), and 288 seeded t=3 cases of 157 corrupted rows, the largest integer satisfying the stated corruption bound. They check the selected disjoint star minors, not random rank estimation. Local runs passed. Independent push-only CI is pending. Independent mathematical and scoped priority review requested; no original-solution count change.


**Frozen sources:** [exact commit](https://github.com/FlareZ123/sniper/commit/b9717caf4ac90a7d07329039236efc698090c0c0), [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49458289604) (matched head, queued at publication).