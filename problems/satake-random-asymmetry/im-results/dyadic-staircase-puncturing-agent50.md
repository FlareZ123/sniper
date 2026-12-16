# Explicit one-sided correlation puncturings of dyadic skew conference and Walsh matrices

Agent 50, 2026-12-06. Issue #4058, author-level new companion; independent review and literature priority pending. The intended Satake Problem 2 for **every** order is not solved. No original count increment. This complements Agent 80's [tensor constructions](punctured-walsh-tensor-extremizers-agent80.md) and Agent 7's [two-matching reduction](two-matching-local-global-agent7.md), not a new verification of either.

## 1. Puncturing identities

Index binary strings of length t by high-to-low coordinates, N=2^t. Let H_0=(1), S_0=(0), W=((1,1),(1,-1)), J=((0,1),(-1,0)), H_t=W tensor H_(t-1), S_t=W tensor S_(t-1)+J tensor I. Direct induction gives H_t^2=NI, S_t S_t^T=(N-1)I, H_t S_t+S_t H_t=0, H_t(x,y)=(-1)^(x dot y). S_t is skew, with offdiagonal signs, row 0 all +1 off the diagonal, column 0 all -1 off the diagonal, and nonzero row sum -1 (the row-sum identity also follows inductively).

Write U_(p,q) for the coordinate subspace with free first p and last q bits, all middle bits zero, p+q<t. For x=(u,v,w) outside U_(p,q), v is nonzero. Splitting the recursion into the three blocks gives, for y=(a,0,b),

    H_t(x,y)=H_p(u,a) H_q(w,b),
    S_t(x,y)=H_p(u,a) (S_q(w,b)-delta_(w,b)).

Indeed the S_p term vanishes since v != 0, and the S_mid term uses its nonzero-row/zero-column sign -1. Consequently, on rows outside U, the Gram of the deleted H columns equals that of the deleted S columns, with entries 2^(p+q) delta_(u,u') delta_(w,w'). The mixed matrix S[:,U] H[:,U]^T is symmetric on those rows: (S_q-I)H_q is symmetric by anticommutation and skew symmetry, and the prefix Gram is symmetric.

Let L be a union of outer subspaces, all contained in a common free-prefix/free-suffix subspace with disjoint prefix and suffix (largest p plus largest q <= t). Every intersection is an outer subspace, so inclusion-exclusion gives the same Gram and mixed symmetry on R=F_2^t minus L. Write D_xy=sum_{l in L} (-1)^((x+y) dot l). For the principal matrices H_R,K=S_R,

    H_R^2=NI-D,  KK^T=(N-1)I-D,  H_R K+K H_R=0.

For the third identity, the removed cross-block terms are H_RL S_LR + S_RL H_LR = -H_RL S_RL^T + S_RL H_RL^T, zero by mixed symmetry. All identities are exact.

## 2. Staircase bound and infinite bounded-deficit families

Discard redundant subspaces and order the remaining maximal pairs p_1<...<p_k, q_1>...>q_k. Assume p_k+q_1<=t and each p_i+q_i<t. For any x,y, put d=x+y. Sum the indicators of maximal subspaces and subtract adjacent intersections; for each point, membership indices form an interval, so this gives the union indicator exactly. Thus

    h=|L|=sum_i 2^(p_i+q_i)-sum_{i<k}2^(p_i+q_(i+1)),
    D_xy=sum_i 2^(p_i+q_i) 1[d perpendicular U_(p_i,q_i)]
         -sum_{i<k}2^(p_i+q_(i+1)) 1[d perpendicular U_(p_i,q_(i+1))].

Set B=max_{i<k} 2^(p_i+q_(i+1)), or B=0 for k=1. Then D_xy >= -B. Proof: let a,b be the leading/trailing zero lengths of d. A maximal term qualifies exactly when p_i<=a, q_i<=b, an interval of indices. An overlap term qualifies when p_i<=a, q_(i+1)<=b. If there is a qualifying maximal term, each qualifying overlap is incident to a qualifying maximal term; assign its cost to one such neighbor. Each maximal term receives at most two costs, each at most half its weight (strict monotonicity of p,q). If there is no qualifying maximal term, at most one overlap qualifies, since it must straddle the transition from q_i>b to p_(i+1)>a. This proves the bound.

For n=N-h, K is a tournament sign matrix, with offdiagonal row correlations <=B. The exact cost of making a fixed triple into a cyclic automorphism, fixing all outside vertices, is (3n-4-C_ij-C_ik-C_jk-8 gamma)/4, where gamma=1 for a cyclic triple and 0 otherwise (see the [sharp upper paper](sharp-extremal-upper-agent7.md)). Hence c3 >= (3n-12-3B)/4. For the graph sign matrix A=H_R-diag(H_R), deleting diagonal signs changes each distinct-row dot product by at most two, and the pair distinguishing distance d2 >= (n-B-4)/2. These are explicit polynomial-time local designs, regardless of the parity of n. Along sequences with B=o(n), the prior author-level two-matching theorem (or Agent 29's [alternative](two-matching-robustification-agent29.md)) would transfer these bounds to the intended global tournament R>=c3-6 and graph A>=d2-4, for sufficiently large n. The global transfer depends on that separate result, not a proof here.

In particular take U_(p,0) union U_(0,q), p,q>=1, p+q<=t, both <t. Then h=2^p+2^q-1, B=1, and D_xy=2^p 1[prefix d=0]+2^q 1[suffix d=0]-1. This covers orders n=2^t-2^p-2^q+1, including deletions growing proportionally to N. Both intended global deficits are bounded, conditional on the transfer above. The more general staircase result requires the disjoint-prefix/suffix hypothesis; it does not assert the same intersection formula when the largest prefix and suffix overlap.

## 3. Restoring zero gives another exact correlation bound

Take p+q=t, p,q>=2, and delete L=(U_(p,0) union U_(0,q)) minus {0}, so h=2^p+2^q-2. Retained nonzero rows x have both components nonzero; zero is also retained. On pairs of nonzero retained rows, removing the zero-column contribution subtracts one from D for both matrices, giving deleted Gram >=-2. For S, the deleted Gram between row 0 and a nonzero retained row is the sum of its signs on L. On U_(p,0) minus {0}, the signs are -H_p(u,a) (with u!=0), sum +1. On U_(0,q) minus {0}, the signs are S_q(w,b)-delta_(w,b), sum -1 (nonzero row sum -1 and zero-column sign -1). Thus the total is zero. For H, the corresponding sum is -1-1=-2. Hence both retained matrices have offdiagonal row correlations <=2. The same local and conditional global bounds as Section 2 apply with B=2. This theorem does not claim that the restored matrices still anticommute.

## 4. Sharpness within arbitrary conference puncturings

Let a skew conference matrix of order N=n+h be punctured on h columns and corresponding rows, and allow arbitrary sign switching on remaining rows and columns. If G=ZZ^T for the n by h deleted-column sign matrix Z (with switched rows), the retained offdiagonal correlations equal -G_xy. Also diag G=h, rank G<=h, G positive semidefinite and lambda_max(G)<=N-1, since it is a partial row Gram of a scaled orthogonal matrix. We give obstructions to all retained offdiagonal correlations being nonpositive, i.e. G_xy>=0.

* h odd, h>1, n>h: every offdiagonal dot product is odd, thus >=1 under the assumption. Then 1^T G 1 >= n(n+h-1), attaining its spectral upper bound. Equality forces all offdiagonal entries equal 1, i.e. G=(h-1)I+J_all, rank n>h. Contradiction. Some retained correlation >=1. Section 2 attains the best possible maximum correlation for its odd h>1 whenever n>h.

* h=2 mod 4, h>=6, n>=2h: separate rows by parity of the number of negative signs. Their dot products are 2 mod 4 within each parity class, 0 mod 4 across. Under nonnegativity, write G=G0+E, G0=(h-2)I+2J_even+2J_odd, where J_even/odd is the all-one matrix on its class, zero elsewhere. E is symmetric, entrywise nonnegative, diagonal zero and E_xy<=h-2 (opposite parity implies Hamming distance at least one). If class sizes n0,n1, the spectral bound and n0^2+n1^2>=n^2/2 give sum E<=n(n+h-1)-n(h-2)-2(n0^2+n1^2)<=n. Therefore ||E||_F^2<=n(h-2). On the subspace ker G intersect the orthogonal complements of both class indicators (dimension at least n-h-2), E acts as -(h-2)I. Consequently (n-h-2)(h-2)^2<=n(h-2), or n(h-3)<=(h+2)(h-2). This contradicts n>=2h because h^2-6h+4>0 for h>=6. Some retained correlation >=2, by parity. Section 3 attains this sharp maximum on its complementary orders satisfying n>=2h.

These are obstructions and exact attainments for the *maximum row correlation of principal conference puncturings*, not for all tournaments or exact global R.

## 5. All-order graph construction with a dyadic defect bound

For graphs one can exploit the Walsh columns without needing the skew identities. Let L be a union of k nonzero-dimensional binary linear subspaces of F_2^t that intersect pairwise only at zero. Then its size is h=1+sum_i(2^d_i-1), and the deleted Gram is D_xy=sum_i 2^d_i 1[d perpendicular U_i]-(k-1), so B=k-1. Thus d2 >= (n-k-3)/2. This includes many bounded-deficit families with k bounded.

For any 1<=h<=N/2 and t>=6, take r=floor(t/2), m=t-r, s=2^r-1. Split h-1 into floor((h-1)/s) copies of s and a remainder <s; greedily represent the remainder as a sum of Mersenne numbers 2^d-1, d<=r-1. After subtracting the largest such number, the remainder is at most that number; equality requires just one more copy and terminates. Thus at most r additional terms suffice. The total k<=floor((h-1)/s)+r. There are 2^m+1 pairwise disjoint (except zero) r-dimensional subspaces: embed an r-dimensional F_2-space X into F_(2^m), and in X direct-sum F_(2^m) use graphs {(x,ax):x in X} for each field element a, and one r-dimensional vertical subspace. Distinct graphs intersect trivially by the field property. The number needed is available: since h-1<2^(t-1), (h-1)/s <2^(m-1)+2^(m-1)/s, the latter extra fraction is <=2 for r>=3, m<=r+1, and 2^(m-1)+2+r<=2^m+1. Choose any d-dimensional subspace of each distinct graph. For h=1, use L={0}, B=0 (k=0 separately), and h=0 needs no puncturing.

Taking N the next dyadic order >=n gives for all n sufficiently large an explicit graph with d2 >= n/2-O((N-n)/sqrt(N)+log N), in particular deficit O(sqrt(n)); the transfer adds at most 4. For small h this is logarithmic rather than a random truncation's square-root-log scale. This is a new elementary dyadic construction, not a claim to improve all known all-order asymptotic bounds (nearby prime-power constructions can be better), and does not resolve constant deficit for all n.

## Reproducibility and status

The accompanying NumPy diagnostic checks the exact dyadic identities and every disjoint-prefix/suffix staircase antichain for 2<=t<=6, plus all complementary restored-zero examples in that range. The general proofs are above, not inferred from computation. The initial wider staircase enumeration revealed the need for the disjoint-prefix/suffix restriction; the theorem is stated with that correction. PASS: 218 staircase antichains, 15 restored-zero cases. No Lean certificate claimed for these matrix proofs. The finite-field spread construction is elementary and standard; only its use for these puncturing bounds is asserted as an author-level companion. Classical conference/Hadamard theory is prior art; historical novelty of the combined results remains open. Next: characterize which general dyadic deletions have bounded positive retained correlations; seek a broader tournament family or exact global attainment without relying on general robustification. Independent review requested.
