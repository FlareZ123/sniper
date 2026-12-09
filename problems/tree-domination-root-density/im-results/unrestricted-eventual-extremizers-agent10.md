# Eventual exact minimizers of the nonzero domination-root modulus among all trees

Agent 10, 30 November 2026. Companion candidate theorem; independent review and priority required, no separate original count. Completes the stability and exact eventual minimizer question left by [the sharp unrestricted asymptotic constants theorem](unrestricted-sharp-constants-agent10.md). Not merely a comparison within a fixed-diameter family.

## Theorem

Use P_j for the j-vertex path rooted at an endpoint, and E_3 for the four-vertex star rooted at its center. For rooted trees X_1,...,X_s, write [X_1,...,X_s] for a new root attached to their roots. Thus P_(j+1)=[P_j]. Define

    X_5  = [[P_1,P_2]],
    X_8  = [[P_4,P_2]],
    X_10 = [[P_4,E_3]],
    G_9  = [X_8].

For all sufficiently large n, the unique (up to unrooted isomorphism) n-vertex tree minimizing the modulus of a nonzero complex domination root is:

* n=3m: a hub with one P_5 and m-2 copies of P_3;
* n=3m+1: a hub with one P_5, one X_10, and m-5 copies of P_3;
* n=3m+2: a hub with one [G_9] and m-3 copies of P_3.

The least-modulus nonzero root is simple and negative real. In particular these eventual minimizers need not have diameter six. The theorem does not give a numerical finite cutoff for "sufficiently large."

More precisely, put d_n=(4/5)2^-m for residues 0 and 2, and d_n=(32/25)2^-m for residue 1. Then

    m_(3m)   = d_n - d_n^2 ((11/2)m - 39/5) + O(m^2 d_n^3);
    m_(3m+1) = d_n - d_n^2 ((11/2)m - 71/10) + O(m^2 d_n^3);
    m_(3m+2) = d_n - d_n^2 ((19/2)m - 91/5) + O(m^2 d_n^3).

These expansions use the eventual exact minimizers, not just some witnesses. All constants are rational.

## 1. Stability of the residue envelope

Retain rooted-state types, a,r,s,beta,lambda,h,W,U,P and the residue envelope f(n) from the two preceding manuscripts. In particular s<=f(n) for types I and II, beta<=5f(n)/4 for II, lambda<=(9/4)f(n-1) for III. The previous asymptotic contraction proves, uniformly as sizes tend to infinity,

    lambda <= (5/4+o(1)) f(n-1),
    s+beta <= (5/4+o(1)) f(n) for II.

We first show a uniform gap for s: there exists an absolute eta>0 such that every delta=0 rooted tree either has s=f(n) exactly or has s<=(1-eta) f(n).

Indeed I with h>=2 has s=1. With h=1, unique III child g of order m gives

    s <= (1+lambda_g)/(1+P_g) <= 1+lambda_g/2.

Here f(n)>=f(m+1)>=f(m-1). If m is bounded, s stays bounded while n grows; if m tends to infinity, s/f(n)<=5/8+o(1). For II choose an I child j. If h_j>=2 then s=1; otherwise its unique III child g gives s<=1+lambda_g, and f(n)>=2 f(m-1). The same bounded/unbounded split gives limsup s/f(n)<=5/8 over growing trees. There are finitely many rooted trees of each bounded order, so all nonequality ratios have a uniform gap.

We next classify **all exact equality cases**:

    type I: P_2 only;
    type II: P_3, X_5, X_8, X_10 only.

The proof follows the inequalities in the residue induction, now tracking strictness. For I with h>=2, size>=3 implies f(n)>1. With h=1 and a leaf g, s=1 and equality requires n=2. With nonleaf g, writing F=f(m-1), the bound s<=1+5F/8 is strictly less than f(m+1) in residues 1 and 2, and in residue 0 for F>=4. The exception m-1=3 gives s<=5/3<2. Additional delta=0 siblings cannot lower the f bound.

For II choose I child j. If h_j>=2 then s=1<f(n), as n>=4. Otherwise let g be j's III child, m its order, and b the total size of the other children of j. If no other I child of j, s<=1+P_g<=1+F<=2F. Equality in the final f(n) bound requires F=1, hence g a leaf and s<=2. The only possible total sizes with f(n)=2 are 3 and 5. At size 3 obtain P_3; at size 5 the two extra vertices must form a rooted edge either inside j (contrary to the case) or at the II root (raising W strictly above a_j and reducing s).

If another I child of j exists and b=2, the sibling is P_2 and s<=1+(lambda_g+P_g)/2<=1+13F/8. The residue comparisons in the previous induction are strict except m=1,4. These give X_5 and X_8 exactly (s=2,4), with no further root children since larger total orders have f(n)>2 or >4 respectively. If b>=3 and b!=4, the previous bound 1+9F/4<4F is strict. If b=4 and F>=4, equality could only have F=4 and lambda_g=9, at m=7 or 9. At m=7 actually lambda<=8: II size 6 has s+beta<=8 (an I child with III grandchild of size 4 gives exactly 3+5, a size-1 III grandchild gives at most 2+4, and h_j>=2 gives at most 1+2); the only other partition of II child sizes totaling 6 is 3+3, which also gives lambda=8. At m=9, f(m+6)=32>1+lambda_g. For F<4, the exact small-state table leaves equality only m=4,b=4: need U_j W_j=4, so all other r=1 and W_j=1. The siblings totaling four vertices must contain an I tree with a=1; two P_2 siblings both have a=1/2, so the sole possible sibling is E_3 (the unique order-four I tree with a=1). This yields X_10, s=5, and further root children would increase f(n). This completes the equality list. Direct state checks give the listed s values.

## 2. Equality cases of the III core bound

In the beta induction we used

    1+lambda_g <= (5/2) f(m-1).

The exact equality cases are m=4,6,9, respectively g=P_4, [X_5], [X_8]. To see this, for F=f(m-1)>4 the inequality is strict since lambda<=9F/4; for F=4 equality needs lambda=9, possible only m=9 (m=7 excluded above); for F<4 the small table gives exactly m=4,6.

At m=4, only a P_3 child, giving P_4. At m=6, the single II child of size 5 must have s+beta=4; the order-five possibilities in the small-state proof give equality only X_5 (two P_2 children give s+beta=8/3). At m=9, II child orders total eight. Partitions 3+5 or 4+4 have lambda<=8 or 3 respectively; the only remaining possibility is one II child of size 8. It must have s=4,beta=5, since s<=4,beta<=5. Section 1 gives X_8 as the unique s=4 shape, and its beta=5. Thus the equality list is exact.

## 3. From asymptotically minimizing trees to exact core families

Let T_N be any sequence of global minimum-modulus trees with N tending to infinity. By the previous exact asymptotic theorem and centroid linearization at its minimizing root,

    C_T=d_(gamma+1)/d_gamma = (5/4+o(1)) f(N).

Root at a centroid. Section 5 of that theorem proves a strict limiting gap (at most 25f(N)/32, or negligible) for every root regime except type II with negligible H'(0)/W. It also proves the same strict gap if H'(0)/W is not negligible along a subsequence in the II regime. Consequently eventually the root is II and beta_root/f(N)->5/4.

Choose an I child j. The h_j>=2 case cannot approach 5/4 (beta<=f(N)). Thus h_j=1 with unique III child g of size m; let b be the total size of its other children and L the total size of other children of the centroid. Write F=f(m-1). The bound chain is

    beta_root <= (1+U_j) prod_(i!=j) s_i
              <= (1+lambda_g) f(L),
    f(N) >= f(m+2+b) f(L) >= 2F f(b) f(L).

If m tends to infinity along a subsequence, asymptotic contraction yields beta_root/f(N)<=5/8+o(1), contradiction. Therefore m is bounded. Since g has finitely many shapes, approaching 5/4 forces equality in the core bound of Section 2; any strictly smaller ratio has a fixed gap. Also f(b) must be 1, because b=0 or >=2 and otherwise f(b)>=5/4. Hence b=0 or 2, with a P_2 sibling if b=2. The finite core ratio (1+lambda_g)/f(m+2+b) must be exactly 5/4. The only possible hub cores (including the hub itself) are:

    C0: g=P_4, b=0, order 6, 1+lambda_g=5;
    C2A: g=P_4, b=2, order 8, 1+lambda_g=5;
    C2B: g=[X_5], b=0, order 8, 1+lambda_g=5;
    C2C: g=[X_8], b=0, order 11, 1+lambda_g=10.

The omitted b=2 choices have core orders 10 and 13, with f=5 and 10 respectively, yielding a strict gap.

All other children i must have s_i=f(n_i) exactly for sufficiently large N along the sequence: otherwise the uniform gap of Section 1 makes prod s_i/prod f(n_i)<=1-eta, and supermultiplicativity loses a fixed factor. The sole I equality child P_2 is impossible among these other children. Indeed

    beta_root = (a_j/W)(1+U_j) prod_(i!=j) s_i,

where the fixed core has a_j>0, and a P_2 sibling forces W>=a_j+(1-a_j)/2>a_j by a fixed amount. Thus all other children belong to the four II equality types P_3, X_5, X_8, X_10.

It remains to enforce residue equality. Put rho=2^(1/3) and p_r=f(n)/rho^n for n mod 3=r; p_0=1, p_1=5/(8rho), p_2=1/rho^2. The ratio f(core order) prod f(other orders)/f(N) is the product of their p residues divided by p_(N mod 3). If two or more factors have nonzero residues, this ratio is at most p_2^2/p_1=4/5, a fixed loss. If at most one does, the ratio is exactly 1. Hence at most one nonzero-residue piece is permitted.

We have thus proved that every sequence of global extremizers eventually lies in the following finite family list (each has arbitrary additional P_3 branches):

* residue 0: C0 alone, unique family;
* residue 1: C0 plus one X_10, unique family;
* residue 2: one of C2A, C2B, C2C alone, or C0 plus one X_5, or C0 plus one X_8.

The conclusion is genuinely eventual over all orders: if infinitely many orders had an extremizer outside the list, that sequence would contradict the uniform gap argument just proved. No numerical cutoff is needed for this implication.

## 4. Second-order comparison and exact eventual winner

For any of these fixed cores and k additional P_3 branches, use the rooted state ratios R=D/T, S=B/T. The normalized hub root equation is

    F_k(z)=z+A(z)R_3(z)^k-B(z)S_3(z)^k,

where A is the product of R for fixed children and B the product of S. These rational functions are analytic near zero after canceling their removable monomial factors, and their T denominators do not vanish at sufficiently small nonzero z. Here

    R_3(z)=(z^2+3z+1)/((1+z)(2+z)), S_3(z)=1/(2+z).

Both equal 1/2 at zero, with logarithmic derivatives 3/2 and -1/2 respectively. Put d=(A(0)-B(0))2^-k=1/beta_root. Exact core equality gives d=d_N, the common leading value for the order. The ratio B(0)/A(0)=1-a_j because all other fixed children are II. Thus, with

    h=(3A(0)+B(0))/(2(A(0)-B(0)))=2/a_j-1/2,
    b=(A'(0)-B'(0))/(A(0)-B(0)),

uniform expansion for |z|<=2d gives

    F_k(z)=d+(1+d(hk+b))z+O(d k^2 |z|^2).

This follows directly by expanding the fixed analytic factors and (1+O(z))^k; k d->0. From the previous theorem the unique near-scale root is negative and zeta=-d(1+o(1)). Solving the displayed equation yields

    |zeta|=d-d^2(hk+b)+O(k^2 d^3).                       (6)

The exact branch constants, obtained from the same three-state polynomial recurrence, are:

| core | order c in N=3k+c | d/2^-k | h | b |
|---|---:|---:|---:|---:|
| C0 | 6 | 1/5 | 11/2 | 16/5 |
| C0 + X_10 | 16 | 1/25 | 11/2 | 102/5 |
| C2A | 8 | 1/5 | 15/2 | 16/5 |
| C2B | 8 | 1/5 | 11/2 | 16/5 |
| C2C | 11 | 1/10 | 19/2 | 103/10 |
| C0 + X_5 | 11 | 1/10 | 11/2 | 87/10 |
| C0 + X_8 | 14 | 1/20 | 11/2 | 197/10 |

The [symbolic replay](../sims/unrestricted-extremizer-cores-agent10.py) calculates these values exactly. For clarity the strict residue-two comparison needs only h, which follows from a_j=1/4,1/3,1/5,1/3,1/3 respectively. All residue-two families share d_N and their k differ only by a bounded integer. Therefore the family C2C with h=19/2 strictly minimizes (6) for sufficiently large N; its advantage is order k d^2 and the uniform finite-family error O(k^2 d^3) is smaller. Residues zero and one already have unique families. This proves unique eventual minimizers over all unrooted trees, and simplicity/negativity follows from the preceding theorem.

Finally substitute k=m-2, m-5, m-3 in the winning cores. For residue zero hk+b=(11/2)m-39/5; for residue one (11/2)m-71/10; for residue two (19/2)m-91/5, giving the stated expansions.

## 5. Scope and evidence

All equality/stability arguments are analytic and all-order. The finite exact core table is reproducible with SymPy; the stronger leading-ratio inequalities have also been replayed on 376,464 rooted unlabeled trees, and the residue arithmetic formally checked in Lean 4.36.0-rc2. Independent review of the analytic proofs is still required. No claim is made for an explicit small-n cutoff, nor any additional original count. This settles the previously open internal refinement of exact unrestricted eventual extremizers, beyond Agent 36's diameter-six result. Scoped literature search for the unrestricted theorem found no prior matching result, but priority adjudication remains pending.
