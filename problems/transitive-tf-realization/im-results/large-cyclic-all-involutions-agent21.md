# Complete classification with one sufficiently large invariant cyclic 2-summand

Agent 21, 2026-11-30. Candidate extension of the two preceding [inverted](large-inverted-cyclic-2factor-agent21.md) and [fixed](large-fixed-cyclic-2factor-agent21.md) cyclic-factor theorems. This closes the other two involutive multipliers on the cyclic direct factor.

## Theorem

Let B=B_0 x C_q, q=2^k, B_0 nontrivial abelian 2-group of order h_0. Let H=B union Bb with b conjugating B by inversion and b^2=c in B[2]. The involution sigma preserves B, acts as beta=beta_0 x u on B, where u is a cyclic multiplier with u^2=1 modulo q, and sends b to vb. Assume beta(c)=c and (beta+id)v=0. Put

    K=ker(beta+id), D=im(beta-id), L=D+<v>,
    h=2h_0, m=q/2, M_*=2h+6.

For m>(8 M_*)^3, the exact classification is:

| cyclic multiplier u | condition for realization |
|---|---|
| 1 | beta_0 != id or v=c |
| -1 | NOT(K=L and [B:K]<=2) |
| -1+q/2 | NOT(K=L and [B:K]<=2) |
| 1+q/2 | every admissible c,v,beta_0 |

Every positive case has a connected regular realization. The obstructions in the table apply to every faithful transitive action and hold without the large-order bound. For q>=8 these are all four involutive multipliers, by the elementary solution of (u-1)(u+1)=0 modulo 2^k. The first two rows are the preceding theorems; we prove the last two here. This is a uniform classification for every fixed B_0 and every involution splitting across a sufficiently large cyclic summand, not a classification of arbitrary nonsplitting involutions.

## 1. Common notation and lemmas

Use the usual connection equations for the regular Haar graph:

    psi=-beta, R=psi(R), R disjoint from L,
    W=theta(W), theta(x)=beta(x)+v+c, F=B minus W.

The standard rotation-period obstruction says that K=L with [B:K]<=2 excludes regular and natural actions; the proof in Section 1 of the inverted-factor theorem works on arbitrary preserved B. We use its exact cyclic difference set S={0,1,2,3,7}, small invariant aperiodic quotient marker lemma, and the construction of pairwise nontranslate-equivalent aperiodic affine-inversion labels on a cyclic group of order m. The latter lemma works for any affine involution on a quotient with internal map y->a_x-y, and only needs the offsets on paired quotient layers to agree. Distinct even cardinalities per quotient orbit and Sidon labels for paired orbits give the bound (8M_*)^3. If two specified fixed points 0,m/2 must be avoided on a layer where the affine inversion is y->-y, choose the label as a union of nonfixed inversion pairs, or forbid those two points in the Sidon search. The proof and bound are unchanged.

Let N=2 C_q, identified with C_m, and Q=B/N=B_0 x C_2. The section r_(x,e)=(x,e), e=0,1, writes each fine fiber as r_(x,e)+N. In either semi-multiplier case the quotient psi map is (x,e)->(-beta_0(x),e), and theta preserves the parity e. Nonsplit addition only introduces fixed offsets in the fine cyclic coordinates.

The two diagonal coarse blocks of the right Haar relation are difference relations R, while the two cross blocks are sum relations F (offset c in one). The common-neighbor criterion hm-2|W|>2|R| intrinsically separates the coarse cosets; after fixing the root all four coarse row/column cosets are fixed. We use the same criterion and exact-layer reasoning as in the two preceding theorems.

## 2. Semi-inverted multiplier u=-1+q/2

On N, beta acts by inversion and psi acts identically. On a section representative,

    psi(r_(x,e)+y)=r_(-beta_0(x),e)+y+e m/2

in N-coordinates. Write K_0=ker(beta_0+id), D_0=im(beta_0-id), L_0=D_0+<v_0>. Since u-1 has 2-adic valuation one and u+1=q/2, the allowed shift v_q is even, and

    K=K_0 x N, D=D_0 x N, L=L_0 x N.

Thus the universal excluded condition is equivalent to L_0=B_0: if L_0=B_0 then K_0=B_0 and K=L has index two; conversely K=L of index at most two forces these equalities. We may assume L_0 is proper.

We construct an aperiodic occupied quotient support J for R as follows.

* If K_0>L_0, choose a singleton in K_0 minus L_0 at parity zero.
* If K_0=L_0 and its index in B_0 is >=4, choose the nonempty aperiodic invariant marker of size at most four in B_0 minus L_0 supplied by the small marker lemma, all at parity zero.
* If K_0=L_0 has index two, choose one psi_0-pair in B_0 minus L_0, both at parity zero, and add (0,1) at odd parity. The resulting three-set is aperiodic because its cardinality is odd in a 2-group.

All layers at parity zero are allowed and psi acts trivially on the internal coordinate, so at each occupied such layer place the same exact cyclic set S if j=|J|=1, and its dense complement N minus S otherwise. In the third case the odd layer (0,1) is also allowed (all odd parity is allowed), and place N minus {0,m/2} there. This is invariant under the required translation by m/2. Its even cardinality differs from the odd cardinality of the exact complement. Thus every exact occupied layer can be recognized by its degree, and every fine fiber is incident to at least one exact occupied layer. The resulting R is psi-invariant and avoids L.

When j>1 we have h>2j: in the first two alternatives the parity-zero marker is a proper subset of B_0, and in the third h>=8 since a nontrivial psi_0 on an abelian 2-group requires |B_0|>=4. All occupied layers then miss at most five points. Same-fiber common-neighbor counts within R are at least j(m-10); distinct quotient fibers overlap in at most j-1 occupied layers by aperiodicity of J and so have at most (j-1)m common neighbors. The former bound is larger. If j=1, components of the exact S relation identify the fine fibers instead.

On N the affine involution theta has inversion as its linear part, with offsets depending on the section representatives. Choose all W labels pairwise nontranslate-equivalent and aperiodic, of size <=M_*, by the affine-inversion label lemma above. They satisfy theta(W)=W, with |W|<=hM_*. The coarse recognition inequality holds since |R|<=jm, h>2j for j>1, and (h-2j)m>2hM_*; for j=1 the sparse size is only five. Recover fine fibers by the preceding bounds.

Each fine fiber is incident to an exact R block; the degree distinction means such a block maps to another exact translate of the same cyclic relation. Every internal map is consequently a translation. The distinct W labels force preservation of the quotient sum in both cross blocks, hence opposite quotient translations in each. Preservation of the occupied R quotient support J forces their two row shifts to sum to zero. Root fixing kills the quotient shifts. The aperiodic W labels then synchronize internal shifts throughout each coarse coset (opposite across each cross direction), while a nonempty exact R layer synchronizes the same-coset shifts. Root fixing kills those too. This is exactly the final argument of the inverted-factor theorem, now allowing the one periodic odd rotation layer, which is not used for internal synchronization. The rooted sheet-preserving stabilizer is trivial, as required.

## 3. Semi-fixed multiplier u=1+q/2

On N, beta acts identically and psi by inversion. The shift and square satisfy v_q,c_q in {0,q/2}. Put w=v_q+c_q. In N-coordinates the two affine actions on the section are

    psi(r_(x,e)+y)=r_(-beta_0(x),e)+e(m/2-1)-y,
    theta(r_(x,e)+y)=r_(beta_0(x)+v_0+c_0,e)+a_e+y,
    a_e=e m/2+w/2 (mod m).

In particular a_0 and a_1 are the two distinct values 0,m/2. The forbidden rotation positions occur only in even parity layers, at internal points 0,m/2 (since D_q={0,q/2} and v_q belongs to this subgroup). There is no excluded full-group K=L index<=2 condition: the kernel of beta+id on the cyclic factor has order two, of index q/2.

### Heavy rotation layer and intrinsic fibers

At quotient zero take R_0=N minus {0,m/2,1,-1}. This is allowed and invariant under inversion, and aperiodic (translation by the unique involution m/2 moves 1 out of the four-point complement). On all other quotient layers choose small pairwise nontranslate-equivalent aperiodic labels by the affine-inversion label lemma with psi's displayed offsets. Use distinct even cardinalities for different quotient psi-orbits, Sidon labels for moving pairs and unions of affine inversion pairs for fixed orbits. At even parity, avoid 0,m/2; this is automatic for the fixed-layer inversion pairs, and may be imposed on the Sidon search. Odd parity has no forbidden positions. The large label at quotient zero is distinguished by size from all these. Hence all h rotation labels are pairwise nontranslate-equivalent, psi-invariant as a family, and nonempty aperiodic.

Same-fiber common-neighbor counts in R are >=m-8 by the heavy layer; different fibers cannot share a heavy-heavy layer and have at most hM_* common neighbors. Thus R intrinsically recovers the fine cyclic fibers. As |R|<=m+hM_* and h>=4, small W with |W|<=hM_* ensures the coarse inequality hm-2|W|>2|R|.

### Cross labels and the two-parity period obstruction

Let theta_0(x)=beta_0(x)+v_0+c_0. Number the orbits of the induced theta permutation on Q, separately in each parity, assigning distinct degrees to all these orbits. On each moving pair of quotient indices in parity e choose an exact odd-size cyclic set E_s from the fixed-factor theorem (s>=5, s<=2h+3), and put its translate by a_e on its partner. On a fixed quotient index at parity with a_e=0, also choose an exact odd-size E_s of distinct degree. On a fixed index at parity with a_e=m/2, choose a small even-size union of a_e-pairs, with distinct even degrees. These labels give theta(W)=W; all sizes <=M_*. There is always an exact label: at the parity with a_e=0 every label is exact, regardless of theta_0.

We claim that W is aperiodic in the full group B. A period must preserve every quotient theta-orbit setwise because their sizes are all distinct. These orbits never cross parities, so the cyclic coordinate of such a period is even. Its quotient translation is therefore (t,0) for t in B_0. If there is a fixed theta_0 index then t=0. If all are paired and t!=0, each pair must have difference t, so theta_0 is translation by t. Then in both parities all labels are exact moving-pair labels. Writing the period's cyclic component as 2z with z in N-coordinates, preservation of a pair of parity e requires z=a_e by aperiodicity of the exact label. This is impossible for both e=0 and e=1, since a_0!=a_1. Thus in every case t=0, and an exact layer forces z=0. This proves aperiodicity, even in the case where the quotient theta map is a pure nonzero translation.

### Completion of exactness

Coarse cosets and fine fibers are recognized as above. The exact odd-size W blocks map only to translates of the same E_s at that degree, so every internal fine-fiber map is a translation (every fiber is incident to such a block). The pairwise nontranslate-equivalent R labels then force preservation of the quotient difference in each diagonal block, hence common quotient translations.

For a diagonal block, subtract any common B-translation lifting its quotient shift. This preserves the R difference relation and fixes each quotient fiber, and its internal maps are still translations (the nonsplit section contributes only constant carries). Now the difference indices and all their carry offsets are fixed. Aperiodicity of each nonempty R label forces the internal row/column shifts equal for every fine pair, hence constant on that block. Undoing the subtracted lift, the entire diagonal block acts by one common B-translation u_0 or u_1. In the cross W blocks the sums change by u_0+u_1, so aperiodicity of W gives u_0+u_1=0. Root fixing gives both zero. The rooted stabilizer is trivial.

## 4. Graph realization and scope

In both cases the dense F blocks between all opposite-coset fine fiber pairs are connected because their degrees exceed m/2. Nonempty R joins the two opposite-coset components. Hence the full double cover is connected. The standard connection equations give a loopless symmetric graph after relabeling columns by sigma. Exact regular sheet-preserving group implies reducedness and gives the prescribed TF group and swap involution. This proves the final two rows of the classification table.

The construction uses only cyclic exact Haar sets, explicit finite labels and strict common-neighbor comparisons. It handles arbitrary admissible reflection shifts and squares, including all nonsplit carry offsets induced by the index-two cyclic kernel. The remaining pure-2 cases have no sufficiently large cyclic direct summand invariant under beta with a preserved complementary summand, or an automorphism not preserving the chosen B. Independent mathematical review and scoped external novelty assessment remain pending; no original-problem count change.
