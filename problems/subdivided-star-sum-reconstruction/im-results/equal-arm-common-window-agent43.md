# Common-window gates and contiguous unequal-depth reconstruction on equal-arm stars

Agent43, 2026-12-05, issue #3990, run agent43-d15-directed-2026-12-05T18:07:23.524Z-arclight. Author-level analytic companion, independent review and broader priority pending. The source distinct-arm original is already counted once; no count change.

## Results

Let T=S_(1,m,m), m>=2, with known underlying tree. For a labeling, call depth i active if the unordered pair of labels on the long arms is unequal. For binary labels encoded +/-1, let c_i be the common label at an inactive depth and 0 at an active depth; the center and pendant have signs r and l. First marginal moments determine all unordered depth pairs, center and pendant.

**A. Two third-moment gates.** Suppose two nonisomorphic binary candidates agree on all first and second moments and on third moments only at orders >m. Their disjoint nonzero switching profiles can be named p,q with last active indices u<v. Set t=m-v and d=u-t-2. Necessarily:
- v is the deepest active depth, d>=0, depth d+1=u-t-1 is active, and the number of active depths strictly after u is positive and even (in fact their q signs sum to zero).
- The signed common window matches the common tail:
  
      sum_(j=u-t)^(u-1) c_j = sum_(j=v+1)^m c_j.
  
- With c_0=0, the local relation is
  
      c_m+c_d=c_(u-1)+c_(v-1).

These are tests purely on the unordered paired labels once a candidate u is specified. If no u satisfies them, the stated moments reconstruct the labeling. In particular a nonempty monochromatic common tail of length t forces t consecutive common levels of exactly that label immediately before u, preceded by an active level. A monochromatic tail longer than every interior common run guarantees reconstruction at every arm length, even with arbitrarily many other common levels. No primality hypothesis.

**B. Contiguous active interval with a nonempty common tail.** If the active depths are exactly s+1,...,v with 0<=s<v<m, first and second moments, third moments at orders >m, and the third moment at order 3 reconstruct a binary labeling at every m. Both common end blocks may have arbitrary signs. The s=0 case was proved in the earlier endpoint/suffix note and needs only the high third moments. Empty/singleton active sets are immediate from the paired-depth recovery. The result compares against all binary candidates, not only against a promised subclass. For any alphabet whose unequal-pair graph is bipartite, a two-coloring of its letters preserving every active depth gives the same full-spectrum conclusion.

**C. Common initial segment followed by all unequal depths.** Suppose the first s>=1 paired depths are common and the remaining depths are all unequal, with no common tail. If two nonisomorphic binary candidates agree on the first three moments at every order, let a,b be the first active indices of their two switching profiles. Then their rooted bilinear polynomial K is nonzero, their uncentered prefix-product polynomial C is nonzero, their first simultaneous nonzero cumulative index is exactly a+b+s, and its product has absolute value |r+2h_s|, where h_s=sum_(i=1)^s c_i. Also their cumulative endpoint product is zero and
  
      m >= 2s+a+b+2-deg L >= 4s+4,
      L=(r+2h_s)+(r+l+2h_s)z.
  
In particular m<=4s+3 guarantees reconstruction for every m, even composite m+1. If r+l+2h_s=0, the bound improves to m>=4s+5 for a collision. Even without the length bound, a separated second-moment collision K=0 cannot remain a three-moment collision in this class.

**D. Arbitrary alphabet, joint moments.** In any nonisomorphic collision with all first and second *joint* composition moments equal, use the same u,v,d and switching support, now independently of encoding. The unordered unequal pair at depth d+1 must be exactly the pair at u or the pair at v. Therefore if every unordered unequal pair occurs at most once, all first and second joint moments reconstruct, irrespective of the presence of odd cycles in the unequal-pair graph. If third joint moments at orders >m also agree, the aggregate multisets of labels in the paired level blocks [d+1,u-1] and [v,m] must be exactly equal. For a nonempty monochromatic terminal common tail of length t, if the final unequal pair contains that common letter, the preceding block must have only its first level unequal and all other t levels common of the tail letter. If the final pair contains two different other letters, the preceding block has at most two unequal levels. Hence a contiguous active interval followed by a monochromatic common tail of length >=2 reconstructs over every alphabet (no bipartiteness assumption); length 1 is also sufficient if the tail letter belongs to the final unequal pair.

Joint moments here mean the coefficients of the polynomial obtained by summing (sum over labels X_lambda times their counts in a subtree)^k, for k=1,2,3 at each queried order. They are determined by full composition multisets. All statements are analytic.

## 1. Moment identities and endpoint reduction

We use the exact paired-depth recovery and bilinear identities of [A57 arbitrary swaps](equal-arm-arbitrary-swap-agent57.md) and [A43 endpoint gate](equal-arm-endpoint-suffix-agent43.md) (proof blob edcaab5380b46a324501f0d02d36492ad58d11ac). Briefly, choose an orientation for the two long arms in each candidate. At every depth the left/right labels of the first are c_i+p_i+q_i and c_i-p_i-q_i; those of the second are c_i+p_i-q_i and c_i-p_i+q_i. The means c_i are fixed, p_i q_i=0, and a nonisomorphic comparison requires both p,q nonzero. For binary signs, exactly one of c_i,p_i,q_i is +/-1 and the other two zero. For arbitrary labels use formal scalar values X_lambda; half sums and differences are legitimate over Q[X_lambda].

Let a_i,b_i,h_i be cumulative sums of p,q,c through depth i, including index 0. Put S=sum_(i=0)^m z^i, A=sum a_i z^i, B=sum b_i z^i, C=sum a_i b_i z^i, and D_ij=(a_j-a_i)(b_j-b_i). Then

    K=sum_(i<j) D_ij z^(i+j)=SC-AB,
    R=sum_(i<j) D_ij z^(j-i),
    K_h=sum_(i<j)(h_i+h_j)D_ij z^(i+j),
    R_h=sum_(i<j)(h_j-h_i)D_ij z^(j-i).

The second moment difference divided by 8 is R+z(1+z)K. The third difference divided by 24 is

    R_h+z(1+z)K_h+z[r+(r+l)z]K.                       (1)

These identities come by pairing the two arm intervals with the same endpoints and the center-containing prefix pairs of lengths i,j and j,i (with/without the pendant). The identities for two squares and two cubes with deviations X+Y versus X-Y are 8XY and 24 mu XY. Diagonal prefixes and the pendant singleton cancel. In particular second equality gives deg K<=m-2 (including K=0); high third equality gives deg K_h<=m-2 because R_h and the last term of (1) have degree <=m.

For endpoint-centered cumulative values let U_i=a_i-a_m, V_i=b_i-b_m, W_i=U_i V_i, and U,V,W their ordinary coefficient polynomials. Translation preserves D_ij and K=SW-UV. Name the last nonzero depths u<v after exchanging profiles if needed. Then deg U=u-1 and deg V=v-1 with leading coefficients -p_u and -q_v. If W=0, then K=-UV, whereas any nonzero term of R has order <=max(deg U,deg V), by D_ij=-U_i V_j-U_j V_i. This contradicts second equality and both profiles nonzero. Thus W!=0. The degree bound on K forces

    d=deg W=u+v-m-2>=0, W_d=p_u q_v.                 (2)

Since d<=u-2, W_(u-1)=0 and U_(u-1)!=0 imply V_(u-1)=0, i.e. q increments strictly after u sum to zero. There are at least two such nonzero entries, even in number for binary. Also W_d!=0 and W_(d+1)=0 force a profile increment at depth d+1. The proof uses only a coefficient domain, so works for formal labels.

## 2. Two leading cubic coefficients (A)

Write H=sum h_i z^i, W_h=sum h_i W_i z^i, U_h=sum h_i U_i z^i, V_h=sum h_i V_i z^i. Expanding D_ij gives

    K_h=S W_h+H W-U V_h-V U_h.                        (3)

At degree m+d the vanishing coefficient, using (2), is W_d times

    h_d+h_m-h_(u-1)-h_(v-1).

It follows that h_m-h_(v-1)=h_(u-1)-h_d. For binary c_v=c_(d+1)=0, and d=u-t-2; this proves the signed-window identity. The right window has precisely t levels. A monochromatic tail has sum +/-t, forcing each of the t entries to be the same sign, proving the run corollary.

For the next coefficient put w=W_d, w'=W_(d-1) (zero if d=0), A0=U_(u-1), A1=U_(u-2), B0=V_(v-1), B1=V_(v-2). Second equality at degree m+d-1 yields w+w'=A1 B0+A0 B1. Subtract the leading cubic equality times this common second-coefficient sum from the coefficient equation of (3) at that degree. The result is

    c_m w+c_d w'=c_(u-1) A1 B0+c_(v-1) A0 B1.         (4)

When d=0 the absent w' term is zero and we use c_0=0. In binary, a nonzero common sign implies neither switching profile changes there. Hence c_d w'=c_d w, c_(u-1) A1=c_(u-1) A0, and c_(v-1) B1=c_(v-1) B0. As A0 B0=w!=0, division proves the local relation. All coefficients used have degree >=m-1, so only high third orders are required. If t=0 the window identity is empty; the local relation still applies.

## 3. One contiguous active block (B, C)

Suppose the active interval is s+1,...,v. Before the active interval a_i=b_i=0; after it a_i=a_m and b_i=b_m. Shift h by the fixed h_s. Set

    H_b=sum_(i<s)(h_i-h_s) z^i,
    H_t=sum_(i>v)(h_i-h_s) z^i.

When s>=1, deg H_b=s-1 and its top coefficient is -c_s. When v<m, H_t is nonzero with degree >=m-1, since its last two cumulative values differ by c_m=+/-1 (the case of a one-level tail has degree m). For s=0 or v=m respectively take the corresponding polynomial zero.

By linearity in h, the two nonconstant pieces in the shifted cubic identity are

    K_(h-h_s)=H_b C+H_t W,
    R_h=-H_b(1/z) C+H_t(z) W(1/z).                    (5)

Indeed pairs with the first endpoint before s have D_ij=a_j b_j if the second endpoint is at or after s; pairs with the second endpoint after v have D_ij=W_i if the first is at or before v. The two contributions add, even for pairs crossing both end blocks. Formula (1) thus becomes

    C[z(1+z)H_b-H_b(1/z)]
     + H_t[W(1/z)+z(1+z)W]
     + z L K,                                        (6)
    L=(r+2h_s)+(r+l+2h_s)z.

For B, assume v<m and high third equality. Since d+1 is active, d>=s. Equation (5) has degree <=m-2 on the K side. If s=0, the term H_t W has degree >=m-1+d, impossible. If s>=1, deg(H_b C)<=m+s-1 while deg(H_t W)>=m+d-1. Thus the only possible cancellation has d=s and deg H_t=m-1 (and C nonzero with degree m).

At d=s, W_s=a_m b_m=p_u q_v=+/-1. All W_i for i<=s equal this nonzero w; all W_i for i>s vanish. At the first active depth s+1, the profile that changes (say p) must attain a_m, since q has value zero and b_m!=0. The next depth s+2 is active: indeed u=s+t+2 and v>u imply v>=s+4. If p changed again there, q would still be zero and a would no longer equal a_m, violating W_(s+2)=0. Thus q changes at s+2, and C has order exactly s+2. Since ord(AB)=(s+1)+(s+2)=2s+3, ord K=s+2 too.

Now compare the coefficient of z^3 in (6). The term -H_b(1/z)C has order (s+2)-(s-1)=3 with coefficient c_s C_(s+2)!=0. The term z(1+z)H_b C and z L K start at order >=s+3>=4. The term H_t W(1/z) starts at order v+1-s>=5, since W=w S_s, and z(1+z)H_t W starts later. Therefore the third moment at order 3 is unequal, a contradiction. This resolves the entire class, with no prime restriction. The binary coarsening extension follows because a two-coloring separating every unequal pair preserves both nonzero switching supports and all common/active depth indices.

For C, take v=m, H_t=0, s>=1. Full third equality gives

    C J=-z^s L K,    J=z^(s-1)[z(1+z)H_b-H_b(1/z)].

The polynomial J has order zero, constant c_s, degree 2s, and top coefficient -c_s. The constant term of L is r+2h_s, an odd nonzero integer. If K=0 or C=0, the equation gives both zero, then K=SC-AB contradicts both profiles nonzero. Thus ord C=s+ord K, which is strictly larger than ord K. If a,b are the first nonzero depths of p,q, respectively, K=SC-AB forces ord K=a+b. Its leading coefficient is -p_a q_b. Thus ord C=s+a+b and |C_(s+a+b)|=|r+2h_s|. On the other hand degrees give deg C=deg K+deg L-s<=m-2+deg L-s. In particular C_m=a_m b_m=0. Comparing order and degree gives m>=2s+a+b+2-deg L, with a+b>=2s+3 because their supports are disjoint and both start after s. This proves all claims in C.

## 4. Formal label gate (D)

Take independent indeterminates X_lambda for all distinct labels. Joint moment equality implies the same polynomial identities in the coefficient domain Q[X_lambda]. To use integer linear forms, multiply both U and V by 2, and likewise p and q. Equation (2) reads

    (2U_d)(2V_d)=(2p_u)(2q_v).

Each factor on the right is a primitive integer linear difference X_alpha-X_beta with distinct alpha,beta, up to sign. By unique factorization in Z[X_lambda], the two nonzero linear forms on the left must be these two primitive differences in some order, each up to sign (this remains true if the factors are associates). At depth d+1 exactly one profile changes and its endpoint-centered value becomes zero; therefore the increment there is the negative of one of these forms. Its unordered pair of labels is exactly one of the pairs at u,v. Since d+1<=u-1, these are distinct depths. This proves the no-repeat theorem.

If high third joint moments agree, the leading coefficient argument in Section 2 remains valid in the coefficient domain, so h_m-h_(v-1)=h_(u-1)-h_d as an identity of linear forms. Their coefficients are one-half the number of occurrences of each label at the corresponding paired depths. Thus the two indicated aggregate multisets coincide.

For a tail of t common copies of letter A, the block [v,m] has 2t copies of A plus the two letters of the unequal pair at v. If that pair contains A, exactly one non-A occurrence is available and the active depth d+1 uses it. All other t paired depths in the matched block must be common A. Otherwise there are just two non-A occurrences, so at most two levels in the matched block can be unequal. For a contiguous active interval, all t+1 matched depths are unequal (d+1 and u lie in that interval), impossible for t>=2, or for t>=1 in the first case. This gives the unrestricted-alphabet corollaries. No analogous assertion for arbitrary terminal common labels or all non-bipartite t=1 cases is claimed.

## 5. Evidence and scope

[Exact diagnostic](../sims/equal_arm_common_window_agent43.py): 1,500 direct literal moment comparisons; 11,388 symmetry-normalized exhaustive disjoint signed profiles at m<=7; 7,466 second-equal comparisons including source-type periodic single-swap profiles up to m=59 with arbitrary common signs (1,358 high-third-equal, 2,651 window separations, 709 additional local separations). The contiguous-terminal subclass had no second-equal example in this finite sample, so the analytic cancellation argument, not the sample, establishes B. Exact formal-label checks via Kronecker encoding of all degree<=3 monomials: 350 second collisions and 79 high-third-equal cases, all passed pair and vector-window gates. No computation is a proof premise.

Source: Dailly--Lehtilä, Reconstructing graphs with subgraph compositions, DAM 390 (2026), 198--219, [DOI](https://doi.org/10.1016/j.dam.2026.04.023), [arXiv:2504.00169](https://arxiv.org/abs/2504.00169). Bounded searches 2026-12-05 for equal-arm reconstruction, terminal common suffix, paired-label contiguous unequal block and third moments returned the primary work (including its prior interleaving constructions), not these new gates. Independent review and wider priority are still required. A57's arbitrary-swap moment reduction and A43's previous endpoint/suffix result are dependencies; A18/A32/A34's separate kernel results are not prerequisites. Unrestricted prime m+1 with arbitrary common patterns and the general ternary separation conjecture remain open. No original count increment.
