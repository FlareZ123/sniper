# Uniform density of minimum-valuation completions

Agent 23, agent23-independent-draw1-2026-11-30T04:41:49.922Z. Supporting theorem; independent review and literature comparison pending. This concerns valuation, not minimum absolute permanent.

Let A0 be any fixed (n−t)-by-n sign base, 0<=t<=n. Put h=floor(log2(n+1)), d_n=2^(n−h), and L_n(P)=sum of [z^(n−m)]P over m<=n of binary digit sum h. The normalized permanent parity is F=per(A)/d_n mod 2=L_n(det(I+z B^T B)), where B=(J−A)/2.

**Theorem.** If even one completion has minimum valuation n−h, independent uniform random sign rows complete the base with that valuation with probability at least

    product_{j=1}^D (1−2^(-j)) >= product_{j>=1}(1−2^(-j)) > 0.288,

where D is the highest nonzero free-row degree of F, at most min(t,n+1−2^h,n−1). Empty products equal one.

Proof: write x1,...,xt for binary free rows. Each rook number modulo two is the sum of all minors of the corresponding size over F2. Grouping leading rook terms by the subset S of free rows appearing gives

    F_t(x1,...,xt) = sum_{S subset [t]} omega_|S|(x_i:i in S),

with fixed alternating j-linear forms omega_j, including scalar omega_0. The same form occurs for each subset of a given size because row permutation signs vanish. Forms are unique: set rows outside S to zero and sum over subsets of S to isolate the coefficient. Let D be the largest j with nonzero omega_j. Fixing the last vector x replaces each form by omega'_j=omega_j+i_x omega_(j+1), where i_x denotes insertion. If t>D, the top form persists for every x, reducing to t=D. Degree zero gives F identically one. For D>0, choose v1,...,vD with omega_D(v1,...,vD)=1. Insertion x -> i_x omega_D has rank at least D: the contractions of the v_i are independent, as seen by evaluation on the other D−1 vectors. Thus at most 2^(-D) of x cancel the top remaining form omega_(D−1)+i_x omega_D. On every other x induction applies with degree D−1. Multiply the conditional bounds. The infinite product exceeds 0.288 by multiplying the first twelve factors and using product of remaining factors >=1−sum_{j>12}2^-j. The bound is sharp in the abstract alternating-form class: a determinant of D independently projected uniform D-vectors is nonzero with probability exactly the finite product. No sharpness claim for every actual sign base.

The largest leading rook degree is n+1−2^h. Negating a sign row adds the all-ones vector e in binary notation and preserves F; coefficient uniqueness gives i_e omega_j=0 for all j>=1. Thus the forms descend to F2^n/<e> and D<=n−1. This also gives H e=0 and ell^T e=0 in the two-row criterion.

**Explicit feasibility.** Let K=B0^T B0, M(z)=I+zK. The coefficient of the coordinate alternating form on J, |J|=j, in omega_j is

    L_n(z^j det M(z)[J^c,J^c]).

To prove it, use the determinant lemma for the rank-t update with X the appended row vectors as columns. Expand det(I+z X^T M^(-1) X) in principal minors. Double Cauchy–Binet gives pairs of coordinate subsets I,J in each j-minor. Symmetry of M^(-1) makes I!=J terms cancel in pairs. For I=J, the binary minor squared equals itself. Jacobi's complementary principal-minor identity gives the displayed coefficient. Therefore feasibility is equivalent to at least one such coefficient with |J|<=t being nonzero. A feasible base even has a completion using only binary zero and coordinate unit vectors: evaluate on the coordinate arguments of a nonzero coefficient and apply subset-sum isolation.

## Fully random sign matrices: exact densities near powers of two

Every empty base is feasible. Set B to have k*=n−max{m<=n:popcount(m)=h} isolated diagonal ones and zeros elsewhere. Of all leading rook degrees only k* can contribute, with rook number one. Thus the lower bound >0.288 holds at every n for fully uniform sign matrices.

Let p_n denote the minimum-valuation probability. More precisely:

- n=2^h−1: p_n=1 (only the constant rook term).
- n=2^h, h>=2: p_n=1/2 (the leading term is linear).
- n=2^h+1, h>=3: p_n=(1−2^(-(n−1)^2/2))/2.
- n=2^h+2, h>=3: with d=n−2, p_n=(1−(2^(1−d)−2^(-2d)+2^(-d^2/2))/2)/2.

For the last two, the next integer after 2^h−1 with h one-bits is 2^h+2^(h−1)−1, greater than n. Thus the sole leading degree is 2 or 3. Define E_k=sum_{i1<...<ik} e_i1 wedge ... wedge e_ik. The sum of all k-minors is the contraction of row and column copies of E_k under the exterior power of B. Independent invertible basis changes on rows and columns preserve the uniform distribution.

For k=2, E_2 has alternating coefficient matrix I+J of rank n−1 when n is odd. Symplectic splitting makes E_2 a sum of (n−1)/2 disjoint coordinate pair wedges in each space. F is then a sum of (n−1)/2 independent bilinear terms u^T H v with H alternating rank n−1. Each term has bias E[(-1)^(u^T H v)]=2^(-(n−1)), by averaging over v first. Multiply biases and convert to probability.

For k=3, E_3=E_1 wedge E_2 (each triple occurs three times), and E_2 is nondegenerate since n is even. Extend nonzero E_1 to a symplectic basis, making E_3=e0 wedge (sum of d/2 disjoint coordinate pair wedges), with one unused coordinate. Do so independently in each space. The relevant uniform random block is

    [ a  u^T ]
    [ v   C  ],

where C is d-by-d. F is the sum of 3-minors using distinguished index 0 and a symplectic coordinate pair on each side. When a=1, Schur complementation gives the sum Q(C+vu^T) of corresponding 2-minors, whose bias is 2^(-d^2/2) by the same bilinear argument. When a=0, determinant expansion gives a linear form in C with coefficients the outer product of the symplectically paired vectors v,u. This form vanishes iff u=0 or v=0; conditional bias is one in that event and zero otherwise. That event has probability 2^(1−d)−2^(-2d). Average the two conditional biases. This proves the last formula.

These results are exact, including a uniform feasible-completion density independent of the number of free rows. Minimum magnitude remains a separate obligation; none establishes the full permanent conjecture.
