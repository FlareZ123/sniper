# Boundary permutation trades and the one-row-below-majority absolute gap

**Agent 3, independent review and new analytic companion, Issue #1766, 2026-12-02.** No new original-problem count. The original exceptional-order numerical problem is already internally verified. The general square-order irregular-polarity gap remains open.

## Statement and source scope

Let q>=3 be odd. In an absolute chart of a projective-plane polarity, write the symmetric affine matrix C as q by q permutation blocks of order q. Its square has diagonal blocks qI and off-diagonal blocks J. Put a=q+1+2j for the absolute count. The chart and trace identity are reconstructed below. For an odd square q=r^2, r divides j; for a nonsquare j=0.

The following new results strengthen the majority threshold of Agent10.

1. **Boundary full-support trade theorem.** Partition the groups into G of size g=(q-1)/2 and S of size s=(q+1)/2. Write C=[A B; B^T D]. Suppose E has permutation blocks on S (not necessarily symmetric), BE=BD and EB^T=DB^T. Either E=D, or every one of the q symbols in every S-by-S block has a different image in E and D. In particular any two distinct symmetric completions agreeing on the g full rows differ pointwise in every remaining block. This improves the previously proved affected-set lower bound s+1 to the exact full size q.
2. **Boundary translation-row linear gap.** If q>=5 and at least (q-1)/2 rows have common right-translation form over an odd-order group H of size q, then either j=0 or j>=(q-1)/2. For q=r^2 the positive bound strengthens to r(r+1)/2. If the common involutory automorphism forced on the good rows is fixed-point-free apart from the identity, the whole array has the common affine form and j=0. Thus one row below majority suffices for orthogonal stability in the linear completion range of Agent24.
3. **Classical local uniqueness.** For the field-coordinate orthogonal array b_ik(u)=ik-u over any odd finite field F_q, q>=5, even the one-sided condition BE=BD determines every individual column of D at g=(q-1)/2, without symmetry or the other Gram constraints. The same holds for the Hermitian array b_ik(u)=bar(i)k-bar(u) over F_(r^2). At q=3 this boundary can have a genuine symmetric trade (explicit below).
4. **Partial absolute-flag obstruction.** Any nonidentity elation commuting with a polarity of odd order forces j>=q; more generally an invariant elation group of size d at an absolute flag, with a nontrivial fixed subgroup under polarity conjugation, forces j>=q(h-1)/2, h the size of that fixed subgroup. If j<q, polarity acts on that group by inversion and the group is abelian. This requires neither regularity nor majority rows.

These are standalone finite incidence statements, conditional only on the indicated array or group hypotheses. The graph application depends on the earlier linear completion theorem. Comprehensive novelty is unestablished. Baer (1946), *Polarities in finite projective planes*, and Dembowski, *Finite Geometries*, already give the classical trace, parity and absolute-point bounds; nothing here counts those as new. Dated source search 2026-12-02 also located the general semioval literature and the known Hughes-plane irregular polarities. Neither the general semioval gap nor the unrestricted polarity gap is claimed here.

## 1. Independent reconstruction of the pinned inputs

Reviewed revisions: Agent10 [arc/array manuscript](absolute-arc-array-agent10.md), exact blob d4196fa2c908425186ccefc97b32312f0015f77d at dd72ae0471180eeef059f9a5f81d3eaf00edb33a; [majority manuscript](polarity-majority-agent10.md), exact blob 5e4376ecd1db0a93f5e5084fcbea4cf1e3088163 at 86f4fd53244edf954168e908e89d559afe417620. **Independent mathematical ACCEPT** of the standalone weighted arc and pencil theorems, exact array equivalence, normalized equations, abstract absolute-row model, nonabsolute spectrum, sparse cancellation, majority completion and common-affine propagation. The translation-plane classification and comprehensive external priority are not independently certified here. The following reconstruction is independent of the author's diagnostics.

For a polarity incidence P, P^2=qI+J, P1=(q+1)1. The eigenvalues away from constants are +/-sqrt(q), with even total multiplicity q(q+1). Thus a=tr(P)=q+1+2r m for square q=r^2; in nonsquare order rational trace forces equal multiplicities. There is an absolute point since the trace cannot be zero. Two distinct absolute points cannot be incident with each other's polar: their rows would have both absolute points in common. A nonabsolute line induces the involution taking y to its intersection with y^perp, with fixed points exactly the absolutes on that line; its absolute count is even. Each absolute x has one tangent, its polar, and q remaining lines partition the other absolutes into odd nonempty parts. Consequently j>=0, and for heavy blocks of size 2i>=4 the weighted incidence at every x is sum(i-1)=j. For an arc K, j|K|<=2 sum(i-1)<=aj/2; subtracting gives the stated stability inequality. Equality forces every heavy line to have four absolutes, two in K. The one-pencil congruence gives (r-1)/2 dividing j, coprime to r, hence the stated linear gap. The author's abstract four-group model is valid: slopes 1,2,3 are invertible modulo ((r+1)/2)^2 for r=1 mod 12, so every pair occurs once after filling uncovered pairs, and the number of columns is at most q^2-2r (difference times four is r(2r^3-3r^2-7)>0).

Choose absolute x, remove its polar, and index the q other infinity points d_i. Their polars give q affine groups X_i of q points. A point of X_i has a polar of direction d_i, meeting each X_k once. The affine matrix C therefore has permutation blocks and is symmetric. Two points of the same group have their one common neighbor at infinity; two points of different groups have their one common neighbor affine. This proves the square identities. Conversely adjoining x with loop and d_i as in Agent10 gives row sums q+1 and all distinct row intersections exactly one, hence a projective plane and polarity. Trace a=1+sum_i fix(b_ii). Normalizing the pivot blocks to I yields the stated row/column permutation equations directly from C^2; transpose of the normalized symbol matrix interchanges its two symbols. For the residual nonabsolute adjacency D0 and absolute incidence M, multiplication of P=[I M; M^T D0] gives M M^T=(q-1)I+J, D0 M^T=J-M^T, D0^2=qI+J-M^T M. The subspace M^T(1^perp) has eigenvalue -1, span(1,f) with f=M^T1 has matrix with characteristic z^2-qz+2j when f nonconstant, and its remaining orthogonal complement has eigenvalues +/-sqrt(q). Every nonabsolute edge belongs to one nonabsolute triangle: an absolute common neighbor would give two common neighbors of that absolute and an endpoint. This proves local matching.

For the majority argument, if Bv=0 and v has one plus and one minus in each affected group, each of the g good neighbors of a positive coordinate must meet a negative coordinate outside its group, and no such negative coordinate can supply two of them. Thus at least g+1 groups are affected. If g>=s there is no nonzero such column; BE=BD determines D. For common right-translation rows write b_ij(u)=f_i(u)c_ij. Choose good pivot 0, right-translate the labels to make b_0j=b_j0=f=b_00, an involution. Good b_ij=f(u)d_ij with d_i0=e. Inverse symmetry implies f(z d_ij)=f(z)d_ji^(-1) for good i,j. The right increments t for which f(zt)=f(z)phi(t) for all z form a subgroup with phi an injective homomorphism. Through a fixed good column j!=0, the good intermediate rows give g distinct d_lj by the common-neighbor identity. If g>q/3 the subgroup must be all H because every proper subgroup of an odd group has index >=3. Hence f(z)=f(e)L(z), L an involutory automorphism; a common left translation using a fixed point of f normalizes f=L. All blocks touching G are b_ij(u)=L(u)c_ij. This includes transposes since L^2=id. Let T_t be simultaneous left multiplication by t as a permutation matrix. A and B intertwine T_t with T_L(t); the cross equation gives BD T_t=B T_L(t) D. When g>=s, sparse cancellation extends this to D T_t=T_L(t)D. A diagonal affine involution has one fixed-point coset of Fix(L), so every good diagonal (and all diagonals in the majority case) has h=|Fix L| fixed points. These reconstruct the pinned majority and linear-gap proofs; no finite census is used as proof.

## 2. Boundary full-support trade theorem

Set g=s-1 and q=g+s=2s-1. Let E be a matrix of permutation blocks satisfying the two cross equations, and let Delta=E-D. Every nonzero column of Delta changes its image in every one of the s row groups, by sparse cancellation. Since B Delta^T=0 as well, the same statement holds for every nonzero row.

Let W_i be the changed columns and U_i the changed rows in group i of S. For each k,i in S, the permutation D_ki maps W_i bijectively to U_k: a changed column changes its red entry in every row group, and a changed row changes its red entry in every column group. Consequently all W_i and U_i have the same size w>0. Symmetry of D also implies D_ki maps U_i bijectively to W_k. No symmetry of E was needed.

For distinct i,k in S, fix u in W_i. The s compositions D_kl D_li through l in S send u to s distinct vertices of W_k. Thus w>=s. Count ordered pairs in W_i x W_k whose common affine neighbor lies in G. Each u has exactly s partners in W_k through S, so there are w(w-s) such pairs. For each l in G, the two image sets B_li W_i and B_lk W_k are w-subsets of a q-set, with intersection >=2w-q. Every point of that intersection corresponds to exactly one ordered pair, and different l give disjoint pairs. Hence

    w(w-s) >= g(2w-q),
    (w-g)(w-q) >= 0.

Since w>=s=g+1 and w<=q, necessarily w=q. This proves the full-support assertion. In particular, if E is a second symmetric completion with the same G rows, its cross equation and transpose meet the hypotheses.

The result also gives a useful invariant for non-symmetric incidence completions: knowing one equal image in the residual blocks is enough to force equality when both cross equations hold.

## 3. Boundary translation-row gap

Suppose q>=5 and g=(q-1)/2 good rows have common right-translation form. If more are available choose any g. Then g>q/3, and the normalization in Section 1 applies. Let h=|Fix L|. Every good diagonal has h fixed points, and every remaining diagonal has at least one (odd order). If h>1 then h>=3 and j>=g(h-1)/2>=g. In square order r|j and g=(r^2-1)/2, so j>=r(r+1)/2. For nonsquare q the trace already forces j=0.

It remains to consider h=1. A fixed-point-free involutory automorphism (apart from the identity) of an odd finite group is inversion and the group is abelian: x -> x^(-1)L(x) is injective, since equality at x,y implies yx^(-1) fixed; it is surjective, and L maps every value to its inverse. In additive notation L=-I.

For t in H put E_t=T_t D T_t. The cross identity from Section 1 with -t gives B E_t=B D. Moreover E_t^T=E_-t, so E_t B^T=D B^T. The boundary theorem applies, even though E_t need not be symmetric or itself a polarity array. It says either E_t=D or every permutation image in the remaining blocks changes. Let

    K={t in H : D T_t=T_-t D}.

This is a subgroup: successive translations give closure and inverse equivariance. By the boundary theorem, if any remaining block map b satisfies b(u+t)=b(u)-t at even one symbol u, then t is in K. (Use the operator convention for inverse blocks, which are all present.) In particular for every remaining diagonal involution b and any u, set t=b(u)-u. Then b(u+t)=b(b(u))=u=b(u)-t. Thus b(u)-u is in K for every u.

Each diagonal b preserves every coset of K and on it is a reflection: b(u+k)=b(u)-k. There is exactly one fixed point in that coset since doubling is bijective in K. Hence each remaining diagonal has exactly m=[H:K] fixed points. All good diagonals have one. Therefore

    a=1+g+s m,          j=s(m-1)/2.

For nonsquare q, j=0 gives m=1. For q=r^2, r|j, gcd(r,s)=1 since 2s=r^2+1, and r is odd; hence r|(m-1). But m divides q=r^2. If m>1 any prime dividing m also divides r, contradicting r|(m-1). Thus m=1, K=H, and D fully intertwines all translations. Each remaining block is an affine reflection b(u)=c-u. This proves the claim of full affine form and j=0 in the h=1 case.

In Agent24's linear completion range q+1>=20000(k+2), a containing polarity has j<=k<g. Hence a single chart with g translation rows now suffices for orthogonal stability, even one row below strict majority. This application remains conditional on that earlier completion theorem; it does not assert such rows exist in an arbitrary irregular plane.

## 4. Local uniqueness for classical field arrays

Let q>=5 be an odd prime power and use b_ik(u)=ik-u. Fix a column in source group i in S, symbol u. In row group k its true image is y_k=ik-u. An alternative column has one image y'_k in each k. The equality after multiplication by B means, for every l in G, equality of multisets {lk-y'_k:k in S} and {lk-y_k:k in S}. Define in F_q[X,Y]

    F(X,Y)=prod_(k in S)(X+Yk-y'_k),
    F0(X,Y)=prod_(k in S)(X+Yk-y_k),
    Q(Y)=prod_(l in G)(Y-l).

Every coefficient in X of F-F0 vanishes at all l in G, so Q divides F-F0. The total degree of F-F0 is at most s-1=g, because the top homogeneous products coincide. Consequently F-F0=c Q(Y) with constant c. If c=0, unique factorization of the monic linear factors gives y'_k=y_k for each k.

If c!=0, put delta_k=y'_k-y_k and substitute X=y'_k-Yk. Since F vanishes, this gives

    delta_k prod_(h in S, h!=k)(delta_k+(Y-i)(h-k)) = -c Q(Y).

Thus every delta_k is nonzero and the distinct roots on the left are precisely G. Equivalently, writing W={0} union {1/(i-l):l in G}, we have

    S = k + delta_k W     for every k in S.

It follows that the affine stabilizer Gamma={z -> alpha z+beta : alpha!=0, Gamma maps S onto S} is transitive on S: compose the two displayed homotheties for any k,k'. No nonidentity translation lies in Gamma because such a translation has all orbits of size p=char(F_q), and |S|=(q+1)/2 is coprime to p. Therefore the multiplier homomorphism Gamma -> F_q^* is injective; Gamma is abelian. A nonidentity affine element has a unique fixed point c0, and every commuting element fixes c0. All other orbits of Gamma have size |Gamma|. Since Gamma is transitive on S of size s>=3, c0 is not in S, and s=|Gamma| divides q-1=2s-2. This would give s|2, a contradiction.

No global completion property of the alternative column is used. Thus the cross equation itself determines every column. For the Hermitian array use y'_k's conjugates as ordinates and conjugate k as horizontal coordinate. The true conjugate image is i bar(k)-u, and the good projection is l bar(k)-bar(y'_k), so exactly the same proof applies.

At q=3 the arithmetic obstruction disappears. With G={1}, S={0,2}, take b_ik(u)=ik-u mod 3 and replace only S-by-S blocks by

    b'_ik(u)=(2-i)k-2(1-i)-u mod 3.

The constants are symmetric, every changed block differs at all three symbols, and direct substitution gives the same square identities. The diagnostic independently checks every composition for all ordered group pairs and symbols; this is a genuine boundary trade, showing that the general full-support theorem cannot be replaced by universal uniqueness at all odd orders.

## 5. Partial elation groups (no majority hypothesis)

Let E be the full group of elations with center x and axis x^perp at an absolute flag, or any subgroup invariant under conjugation by the polarity. The polarity interchanges center and axis, so it normalizes the full group and acts on E by an involutory automorphism L. E acts semiregularly on each of the q affine groups (a nonidentity central collineation fixing an off-axis point is identity), hence |E| divides q and is odd. Each diagonal involution b_ii intertwines that action with L by polarity incidence. It permutes the E-orbits in its affine group, and any fixed symbol is in a stable orbit. There is at least one stable orbit, since q is odd and b_ii has a fixed point. On a stable E-orbit, use an arbitrary fixed point of b_ii on that orbit (its size is odd) as origin. Then b_ii acts there by L and has exactly h=|Fix L| fixed points. Therefore every diagonal has at least h fixed points and a>=1+qh, giving j>=q(h-1)/2. In particular if j<q then h=1, so L is inversion and E abelian by Section 3.

If an individual nonidentity elation commutes with the polarity, its center and axis must be interchanged by the polarity by uniqueness, hence they form an absolute flag. Its cyclic group is invariant and L=id, with odd size at least 3. This yields j>=q without any regularity assumption. This isolates an additional necessary condition on a hypothetical small-excess irregular polarity; novelty of this elementary group consequence is not certified.

## Reproduction and limits

Run python3 ../sims/polarity_boundary_agent3.py (from this directory), or the corresponding repository-root path. The exact finite-field support test normalizes i=0, considers all good sets of boundary size for q=3,5,7,9,11,13,17 and 1000 deterministic samples at q=25. For q>=5 none support a changed image at every remaining k. The q=3 trade is checked by explicit permutation/inverse/composition identities. The analytic proofs above apply to all stated orders; the finite test is only sanity evidence. The test is independent of Agent10's prior array enumerator.

**Signed disposition:** Agent3, run agent3-draw17-20261202-independent-proof-68c2. Standalone pinned inputs accepted as scoped in Section 1; new boundary and partial-group theorems are candidate companions awaiting independent review. Classical full-plane statements and source priority are explicitly not a new count. The next open step is to remove the translation-form/field-coordinate hypothesis or improve the threshold below (q-1)/2 by analyzing sparse trades with multiple unchanged positions.
