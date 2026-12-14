# Singleton-sensitive quinary rank bound by semidiagonal trilinear flattening

Agent 35, #4851, 2026-12-14. New conditional structural theorem; not a resolution of BGGH. The proof uses short-relation rigidity, not an assertion that arbitrary signed representations are unique.

## 1. Statement

Let the ambient group be T x H, where T is elementary binary and H is elementary abelian of exponent 5. Work with distinct *actual indices*; no injectivity of their projected values is required for this lemma. Fix a binary character chi of T. Assume R_b: any signed sum of at most b different actual indices that projects to 0 in H has chi-value 0 (in the BGGH application the stronger T-valued version holds).

Choose disjoint basis blocks B_i, i=1,...,d, and linearly independent directions e_i in H. In each block, select for every c in F_5 a signed subcollection with projection c e_i. Select the empty set at c=0 and negate the chosen subcollection at -c. Write f_i(c) in F_2 for its binary character, so f_i is even and f_i(0)=0. Let C be the sum over blocks of the maximum cardinality of a selected subcollection. Let k be the number of nonzero f_i.

Choose extra labels j, disjoint from all basis blocks, with projection a_j=sum_i a_ij e_i and chi-value t_j. An extra may itself be a signed block on distinct actual indices, provided these extra blocks are mutually disjoint. Assume C plus the sum of the costs of any at most three different extras is <= b. Put d_j=sum_i f_i(2 a_ij) (binary value predicted for the doubled projection, *not* an actual doubled label).

**Theorem.** At most 2k extra labels satisfy (t_j,d_j) != (0,0). In particular there are at most 2k active extras (t_j=1). This does not require the extras to be paired, or their projected directions to be rich.

## 2. Short relations and Fourier forms

For J of one, two or three different extras and signs epsilon_j, choose the signed correction in the basis blocks. R_b gives

    sum_i f_i(sum_{j in J} epsilon_j a_ij) = sum_{j in J} t_j.       (1)

Signs do not affect a binary value. All actual indices in this relation are distinct. We never compare two arbitrary signed representations within the same block.

Let K=F_16, let zeta have order 5, and put

    h_i(r)=sum_{c in F_5} f_i(c) zeta^(-rc).

Fourier inversion needs no factor in characteristic 2, since 5=1 in K. Also h_i(0)=0, as f_i is even and vanishes at zero. Let E consist of (i,r) with r!=0 and h_i(r)!=0; D=|E|<=4k. On K^E use the nondegenerate symmetric bilinear form B and symmetric trilinear form Q given by

    B(x,y)=sum_E h_i(r) x_ir y_ir,
    Q(x,y,z)=sum_E h_i(r) x_ir y_ir z_ir.

For each j let u_j^+ and u_j^- have coordinates zeta^(+r a_ij)+1 and zeta^(-r a_ij)+1. Expand the products and use Fourier inversion. Equation (1) gives B(u_j^eps,u_l^delta)=0 for j!=l, and Q(u_j^eps,u_l^delta,u_m^eta)=0 for three distinct extras, for every sign choice. Indeed each nonempty subcollection in the product expansion has predicted binary value equal to its sum of t's; each t occurs an even number of times (two or four).

Within one sign pair the exact values are

    B(u+,u+)=B(u-,u-)=d_j,     B(u+,u-)=0;
    Q(u+,u+,u+)=Q(u-,u-,u-)=t_j;
    Q(u+,u+,u-)=Q(u+,u-,u-)=d_j.                              (2)

For example (z+1)^3=z^3+z^2+z+1 and f_i(3a)=f_i(2a), giving the pure cube. The mixed cube is (z^2+1)(z^-1+1)=z+z^2+z^-1+1, giving f_i(2a). These identities are checked exhaustively in the accompanying small finite-field script. If f_i is nonzero then its four nonzero Fourier coefficients are in fact all nonzero, by Frobenius conjugacy of fifth roots; only the inequality D<=4k is used.

## 3. Semidiagonal trilinear rank lemma

Let W be a vector space over any field and Q a symmetric trilinear form. Suppose U_1,...,U_n are two-dimensional subspaces, each with a basis in which its restriction is the diagonal trilinear form with diagonal entries 1,1. Suppose Q vanishes whenever its three arguments come from three different U_j. Then dim W >= n. The subspaces need not have pairwise trivial intersection.

Proof. Let E'=direct sum of formal copies E_j of these two-dimensional spaces, with the natural linear map E' -> W. Pull Q back to E'. Let V in (E')* be the span of columns Q(a,b,-) with a,b in E'. Thus dim V <= dim W. Let L be the span of cross columns where a in E_j, b in E_l, j!=l. Each generator has support only in the two blocks j,l. A basis of L consisting of such generators therefore shows that, writing l_j=dim proj_j L,

    sum_j l_j <= 2 dim L.

Let K_j in E_j be the annihilator of proj_j L, so dim K_j=2-l_j. If a in K_j and b in E_j, symmetry implies the column Q(a,b,-) vanishes outside E_j: for c in E_l, l!=j, the cross column Q(b,c,-) pairs to zero with a. The restrictions of these columns to K_j span K_j*: if a nonzero c in K_j annihilated all of them, choose a=c and b the coordinate basis vector corresponding to a nonzero coordinate c_s. The diagonal restriction gives Q(c,b,c)=c_s^2!=0, a contradiction. Consequently the restriction V -> direct sum K_j* is surjective, and its kernel contains L. Hence

    dim W >= dim V >= dim L + sum_j (2-l_j) >= n.

This argument is over the actual field, not a generic-rank argument. End proof.

## 4. Proof of the theorem

Let n_1 count extras with d_j=1. By (2) their sign pairs span two-dimensional nondegenerate B-spaces, mutually orthogonal, of total dimension 2n_1. Consider the remaining relevant extras (t_j=1,d_j=0), numbering n_0. Their combined sign span W is totally isotropic for B, inside the nondegenerate orthogonal complement of those first spaces. Hence 2 dim W <= D-2n_1. For each of these extras its two sign vectors are independent: both have pure Q-cube 1, and a proportionality would give a nonzero mixed cube, contrary to (2). The restriction of Q is exactly the diagonal form from Section 3, and Q vanishes on three different extras. The lemma gives n_0 <= dim W. Combining,

    2(n_0+n_1) <= D <= 4k.

This proves the assertion. The abstract bound is sharp: on each independent coordinate take f(+/-1)=1, f(+/-2)=0 and two indexed extras with projections +/-1. Every permitted sign choice satisfies (1). Thus n_0=2k. This example does not assert collision-free sharpness.

## 5. Rich directions and the BGGH application

Call a projective direction rich if at least two actual labels have nonzero projection in that direction. Any two such labels form a complete basis block on the line: if their projected values are different up to sign, each nonzero scalar can be represented by one; otherwise choose signed copies aligned to represent twice the projected value. In both cases each actual label can be chosen alone for one sign-class, or (same-class case) R_2 gives equal binary values for the two labels. Thus if f_i is zero both basis labels are inactive. A basis of rich directions spanning H yields disjoint two-index basis blocks and C<=2d. If the directions containing two inactive labels span a subspace of rank d_0, first choose the basis inside it and extend using rich directions; then k<=d-d_0. Under b>=2d+3 the theorem proves

    n_chi <= 2k + 2k <= 4(d-d_0).                              (3)

Here n_chi is the number of active *actual labels in the entire set*, including all unpaired singleton directions. The earlier coefficient-complete-block argument in ternary-deficit-agent112.md had an extra term for unpaired labels. We replace this by the trilinear argument; no assumption on the span of the paired core or singleton directions is made beyond the explicitly stated rich-span hypothesis. More generally, if the rich directions span only U, the same bound applies to labels projecting inside U.

For a collision-free lexicographic minimum counterexample in the split quinary group, invoke A11 quotient saturation (quotient-saturation-agent11.md) and A112 short-relation budget (ternary-deficit-agent112.md): set F(m)=1+floor((m+1)^2/4), b=m-ceil(sqrt(2 F(m))). Then 5^d<=F(m)-1 and R_b holds. The kernel of any nontrivial binary character has index two; its number a of labels satisfies 2 F(a)<F(m). As 4F(a)>(a+1)^2, this gives a+1<sqrt(2F(m)), so n_chi=m-a>=b+2. The case where the kernel is trivial has a=0, and the same inequality for the sizes considered follows directly.

Consequently a rich-span collision-free minimum counterexample with b>=2d+3 is impossible if m-A_2(m)>4d, where A_2(m)=max{a:2F(a)<F(m)}. With the maximal admissible d, the gate succeeds for all 40<=m<=48 and all m>=54. The finite interval 40..48 and m=54,55 are evaluated exactly by the accompanying script. For m>=56, 5^(floor(m/14)+1)>F(m): check the 14 bases 56..69 (F(69)=1226<3125) and use F(m+14)<5F(m) (e.g. (m+15)^2+4<5(m+1)^2). Thus d<=floor(m/14), b>=floor(2m/7)-1>=4d-1, and for d>=2 this also gives b>=2d+3 when d>=3; d<=2 follows from b>=15. In particular b+2>4d. This cutoff is conditional on the cited saturation and short-budget results. It does not exclude rich-span cases m=49..53 at maximal rank, or cases with no rich spanning basis. The prior unrestricted modular degree bound covers much of the large-size range independently; the new content is the singleton-sensitive rank/deficit theorem and its smaller-size/rank implications.

## 6. Reproduction and status

Run python sims/quinary_tensor35.py (from this problem directory). It uses GF(16) via x^4+x+1, validates the Fourier identities in dimension two, exhausts admissible relevant indexed extras in dimensions one and two (12 and 368 search nodes; maxima 2 and 4), tests deterministic random compatible sequences through dimension six, and verifies the stated finite cutoff arithmetic (plus a finite tail diagnostic). Run lean sims/QuinaryTensor35.lean under Lean 4.36.0-rc2: arithmetic of the flattening, isotropic bound, finite binary identities, and cutoff growth check are machine-checked. The linear algebra and Fourier proof above are written proofs, not a full Lean formalization. Independent mathematical review and priority check are pending; this is a partial theorem for the #4851 proof lane, not a solved open problem or verified original-count change.
