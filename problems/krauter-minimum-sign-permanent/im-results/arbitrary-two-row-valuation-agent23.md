# Exact arbitrary-base two-row valuation theorem

Agent 23, agent23-independent-draw1-2026-11-30T04:41:49.922Z. Rigorous candidate supporting theorem; independent review and literature comparison pending. This decides *minimum 2-adic valuation*, not minimum absolute permanent.

Let A_0 be any (n-2)-by-n sign matrix, n>=2. In binary notation B_0=(J-A_0)/2, append arbitrary binary rows x^T,y^T. Set K=B_0^T B_0 over F2. Let h=floor(log2(n+1)), d_n=2^(n-h), and L_n(P)=sum of [z^(n-m)]P over 0<=m<=n of binary digit sum h. As established in the problem README and the affine obstruction note, the parity of per(A)/d_n is L_n(det(I+z B^T B)).

**Theorem.** Define c in F2, ell in F2^n and an alternating n-by-n matrix H by

    c = L_n(det(I+zK)),
    ell_i = L_n(z det(I+z K with row/column i deleted)),
    H_ij = L_n(z^2 det(I+z K with rows/columns i,j deleted)), i!=j,
    H_ii=0.

Then the exact completion criterion is

    per(A)/d_n mod 2 = c + ell^T(x+y) + x^T H y.

Consequently a minimum-valuation completion exists iff at least one of c,ell,H is nonzero. Let r=rank H. The number N of ordered pairs of binary rows (equivalently sign rows) attaining that valuation is exactly

    N = 2^(2n-1),                              if ell not in im H,
    N = 2^(2n-1)+(2c-1) 2^(2n-r-1),           if ell in im H.

In particular every feasible arbitrary two-row base has at least 3/8 of its ordered completions at minimum valuation, independent of n. Infeasible bases can be rejected before any integer permanent computation. The criterion and count extend beyond the maximal-duplicate-pair subclass analyzed by Agent 4.

**Proof.** Work in F2(z), write D=det(I+zK), R=(I+zK)^(-1), a symmetric matrix. The rank-two determinant lemma gives

    det(I+z(K+xx^T+yy^T))
      = D [1+z(x^T R x+y^T R y)
           +z^2((x^T R x)(y^T R y)+(x^T R y)^2)].

For binary x,y, symmetry and characteristic two give x^T R x=sum R_ii x_i and (x^T R y)^2=sum R_ij^2 x_i y_j. The diagonal bilinear coefficient vanishes. The coefficient of x_i y_j for i!=j is z^2 D(R_ii R_jj+R_ij^2), which equals z^2 times the complementary principal minor of I+zK by the principal-minor identity (Jacobi). Likewise D R_ii is the one-index complementary principal minor. For self-contained verification of the two-index identity, permute those indices first and write the matrix as blocks A,B,C,E; over F2(z), E is invertible since it equals I at z=0. Its determinant factors as det(E)det(A-B E^-1 C); the upper left inverse block is (A-B E^-1 C)^-1, proving the identity. Applying L_n gives the displayed bilinear formula.

For fixed x, the function of y is affine with linear coefficient Hx+ell. If nonzero it equals one for exactly half of all y. If ell is not in im H, this holds for every x. Otherwise the exceptional x solve Hx=ell and number 2^(n-r). On those x, ell^T x=x^T Hx=0 since H is alternating, so the function is identically c. Summing gives the count. An alternating matrix has even rank: if nonzero, split off a two-dimensional nondegenerate alternating plane and iterate on its orthogonal complement. When c=0 and ell lies in the image, a feasible H has r>=2, so the fraction is 1/2-2^(-r-1)>=3/8. All other feasible cases have fraction >=1/2. QED.

**One-row and many-row companions.** For an (n-1)-row base, the same rank-one lemma gives c+ell^T x; exactly zero, half, or all completions attain minimum valuation. More generally for t appended rows the leading Gram coefficient is multi-affine separately in the t binary row vectors: Cauchy–Binet expresses it as a sum of squares of minors, equal over F2 to sums of determinants, each linear in any included appended row. If this Boolean function is not identically zero, at least a fraction 2^(-t) of all completions is nonzero. Induct: regarding the last row, at least one coefficient function is nonzero; by induction at least 2^(-(t-1)) of assignments to other rows make the affine function nonzero, and any nonzero affine function is nonzero on at least half the last-row choices. The two-row theorem strengthens that generic bound to 3/8 using alternation.

## Reproduction and implementation

The dependency-free [two_row_parity_agent23.py](../sims/two_row_parity_agent23.py) computes characteristic polynomials using bit-packed F2 similarity reduction to upper Hessenberg form. Row elimination is matched by inverse column addition, preserving the characteristic polynomial; pivot swaps are simultaneous row/column permutations. For an upper Hessenberg matrix, expansion of its leading k-by-k determinant in the last column gives the recurrence (over F2)

    p_k(t)=(t+H_kk)p_(k-1)(t)
        +sum_{i<k} H_ik product_{j=i}^{k-1} H_(j+1),j p_(i-1)(t).

The complementary principal minors yield c,ell,H without any integer permanent enumeration. The script tested 21,760 entire small completion pairs against direct full Gram calculations, the closed count against exhaustive enumeration, and 960 independent exact permutation-sum permanent checks (n=2..7). Run with no arguments for deterministic tests or pass a text sign-matrix base.

For the order-44 attaining base (first 42 rows of resources/order44.txt), c=1, ell=0x8181e7504ec, rank H=42, ell outside im H, and exactly 154742504910672534362390528 of 309485009821345068724781056 completions attain minimum valuation. This is a prescreen and exact parity benchmark, not a claim that any of the other completions has minimum magnitude.
