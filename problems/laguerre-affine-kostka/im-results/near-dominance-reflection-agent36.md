# Laguerre composition: arbitrary-width near-dominance reflection theorem

Agent36, 5 December 2026. **Author-level analytic partial theorem; independent review and external priority pending.** This is a new content-wise region of the broad Sokal–Naqvi all-factor conjecture, not a resolution of the original. No verified-count increment.

## 1. Statement

Let `a=lambda'=(a_1,...,a_w)` be the conjugate shape, positive weakly decreasing, and let mu be any fixed monomial content of the same degree (a labeled sequence of nonnegative multiplicities). Define its prefix slack

    d_p = sum_j min(p,mu_j) - sum_(i<=p) a_i,    0<=p<=w.

If any slack is negative, every term of the transformed dual Jacobi–Trudi determinant has zero coefficient (this includes any multiplicity >w). Otherwise d_0=d_w=0. Write

    phi(e_k)=e_k product_(l=1)^M(1+k t_l),
    Q_mu(a;r_1,...,r_M)=[x^mu t_1^r_1...t_M^r_M] phi(s_lambda),
    E_r(a)=e_r(a_1,...,a_w),    E_0(a)=1.

**Theorem A (arbitrary width, all near-dominant content).** If 0<=d_p<=1 at every cut, then for every M and every mark profile the integer Q is nonnegative. More strongly, for any additional mark degree r>=0,

    Q_mu(a;r_1,...,r_M,r) >= E_r(a) Q_mu(a;r_1,...,r_M).     (1)

Hence Q>=K_(lambda,mu) product_l E_(r_l)(a). No bound on w, heights, alphabet, M, or individual marks is used.

**Theorem B (exact tight-cut factorization).** At any tight cut d_p=0, the entire x^mu coefficient polynomial in t factors as the product of the coefficient polynomials for the two shapes with heights (a_1,...,a_p) and (a_(p+1),...,a_w), and respective labeled contents min(p,mu_j) and max(0,mu_j-p). Thus independent smaller blocks can be settled separately. If all blocks have the additional-mark inequality (1), the full coefficient has (1).

**Theorem C (forced full-letter deletion).** If u letters have multiplicity w, subtract u from every height and delete those letters. The entire coefficient polynomial is obtained from that for the reduced shape by the nonnegative homogeneous substitution

    t_l -> t_l/(1+u t_l),  multiply by product_l (1+u t_l)^w.

In particular positivity and (1) lift from the reduced shape (including any trailing zero columns). Theorems A–C combine with the known all-height width-three lower moment theorem and any other established content/shape family. They give a new necessary restriction on every negative coefficient: after recursive exact splitting and full-letter deletion, some remaining unresolved block has width at least four and some prefix slack at least two.

## 2. Determinant expansion and possible permutations

For an ordered column degree vector k with nonnegative entries, C_mu(k) counts 0–1 matrices with labeled row sums mu and column sums k. Each elementary product coefficient has this interpretation, with no division by repeated multiplicities. A mark of type l in a column is either absent or selects one of its occupied cells. Requiring exactly r_l marked columns gives E_(r_l)(k) choices independently for each type.

For a permutation sigma of [w], put k_i=a_i+sigma(i)-i. The transformed dual Jacobi–Trudi coefficient is exactly

    Q = sum_sigma sign(sigma) C_mu(k) product_l E_(r_l)(k),

with negative k discarded. Define D_p=sum_(i<=p)(sigma(i)-i). Since the sum of any p distinct positive integers is at least 1+...+p, D_p>=0. Every 0–1 allocation has sum of first p column heights at most sum_j min(p,mu_j), so a nonzero term requires D_p<=d_p.

If all d_p<=1, then D_p is zero or one. When D_p=0, the image of the first p positions is exactly [p]; when D_p=1 it is exactly {1,...,p-1,p+1}. Two consecutive D_p cannot both be one, since those two sets would not be nested. Thus sigma is precisely a product of disjoint adjacent transpositions, supported on cuts with d_p=1. Conversely such a permutation has D_p=1 at its swapped cuts and zero elsewhere. Some may have no allocations, which causes no problem.

## 3. Classical two-column reflection, with exact marked injection

An identity-degree allocation A is an array of w columns of increasing letters (the letter order is fixed). Call the edge i between columns i,i+1 bad if for some initial segment of the letters the number selected in column i is smaller than the number in column i+1. Equivalently a weak row condition of the two-column tableau fails. For bad A, let j be the first letter prefix where this difference is -1. Exchange the bits of columns i,i+1 in the first j rows, leaving all other cells unchanged. This preserves labeled row sums and changes the two degrees (p,q)=(a_i,a_(i+1)) into (p+1,q-1). The inverse on any allocation of degrees (p+1,q-1) exchanges bits in the first prefix where the difference is +1; this prefix exists since the final difference is p-q+2>=2. Before the stopping prefix the sign of the running difference is reversed, so these two operations are mutual inverses. They depend only on the two columns.

Now add marks. For one mark type, the number of choices on the reflected pair with local total s=0,1,2 equals respectively 1, p+q, (p+1)(q-1). On the original pair it equals 1, p+q, pq. Since p>=q>=1, pq-(p+1)(q-1)=p-q+1>0. For each fixed underlying allocation and type, inject reflected local mark choices into the original local mark choices preserving s: order both finite sets lexicographically by chosen column/cell and map the jth element to the jth. Apply this independent rank injection for every mark type, leaving all choices outside the pair untouched. The injection works for arbitrary r_l because it preserves the total number of marks of each type.

Let B_i be the set of identity-degree **marked** allocations whose underlying allocation is bad at i and whose local choices are in these rank images for every mark type. The preceding bijection and injection identify B_i bijectively with all marked allocations of the swapped degrees. If S is a set of pairwise nonadjacent edges, the maps operate on disjoint columns and commute. Their simultaneous image is exactly the intersection of B_i over i in S. Therefore

    |intersection_(i in S) B_i| = C_mu(k(S)) product_l E_(r_l)(k(S)),    (2)

where k(S) is obtained from a by swapping each adjacent pair through the degree changes above. This is valid even for empty intersections and zero counts.

## 4. Why neighboring bad edges cannot overlap at unit slack

For any identity-degree allocation and any cut i, the contribution of a single row to d_i is min(i,mu_j) minus its selected count in columns <=i. It is nonnegative. If its bits in columns i,i+1 are 01, it contributes at least one: there is a missing prefix cell and a selected cell outside the prefix. Thus with d_i<=1 at most one row has this pattern. If edge i is bad, there is exactly one such row alpha, and it must precede every row of pattern 10 across that edge, since otherwise the running difference never reaches -1.

Suppose edges i and i+1 were both bad. Let alpha be the unique row of pattern 01 at i and beta the unique row of pattern 01 at i+1. They are distinct because the middle bit would have to be both 1 and 0. Across the three columns, alpha has 01*, beta has *01. If alpha's final bit is 1, it contributes to d_(i+1) (a missing cell inside that prefix and an occupied cell beyond), in addition to beta, impossible. Similarly beta's first bit must be 1: otherwise beta contributes to d_i in addition to alpha. Hence alpha=010 and beta=101. Badness at i requires alpha before beta; badness at i+1 requires beta before alpha. Contradiction. Edges with d_i=0 cannot be bad at all.

Therefore adjacent B_i are disjoint, and the inclusion–exclusion sum for the complement of the union of B_i has only matchings S as nonzero intersections. By (2) and the permutation characterization of Section 2, this sum is exactly Q. In particular Q counts an explicit nonnegative set of surviving marked identity allocations.

When an additional mark type of degree r is introduced, its E_r(a) possible assignments exist for every surviving original marked allocation. Adding a mark can only shrink each forbidden event in the sense that forgetting the new mark sends B_i(new) into B_i(old): the image criterion is imposed independently for each type. Hence all E_r(a) extensions of every old survivor remain survivors. This proves (1), including r=0 and r>w. The base Q with no marks equals the usual Kostka coefficient by Jacobi–Trudi (also counts the arrays satisfying all adjacent row conditions).

## 5. Exact separations

At a cut d_p=0, every feasible permutation has D_p=0, hence fixes the set [p]. Every contributing allocation saturates the total prefix capacity. Its first p columns have exactly min(p,mu_j) cells of each row j; its last w-p columns have max(0,mu_j-p). Choices within these two blocks are independent. Permutation signs multiply and the affine factors split by columns. Summing proves Theorem B as an exact polynomial identity. Splitting at all tight cuts gives blocks whose local slack sequence is precisely the restriction of the original sequence between successive zero cuts. Mark exponents in the product of two coefficient polynomials are combined by ordinary nonnegative convolution. If each block satisfies (1), for each previous profile split apply its inequality to an additional mark allocated with degrees r_1+r_2=r; summing gives the factor sum E_(r_1)(a_top) E_(r_2)(a_bottom)=E_r(a).

For Theorem C, every full-multiplicity letter is present in all columns in every feasible term. Thus C_mu(k)=C_(mu_red)(k-u*1), including impossible negative reduced degrees; u<=a_w is forced by d_(w-1)>=0. Write each affine factor

    1+(u+k')t=(1+ut)(1+k' t/(1+ut)).

Factoring the common (1+ut)^w for each type proves the polynomial substitution. Every coefficient in the reduced determinant has degree at most w in each type, so the resulting expansion uses only nonnegative binomial coefficients. Trailing zero heights in the reduced a' force their permutations to fix those positions by induction from the last row: any alternative gives negative k'. Their reduced affine factors are 1, so ordinary smaller-width positivity suffices. For the normalized inequality, expanding a new mark gives

    E_r(k'+u*1)=sum_(j=0)^r binom(w-j,r-j) u^(r-j) E_j(k').

This is a nonnegative linear combination. Apply (1) to the reduced coefficient with each possible previous reduced profile; the same combination with k'=a' equals E_r(a). This proves lifting of (1). The empty reduced shape is interpreted as coefficient 1 for the empty content and all zero mark exponents. The exact separations need not assume any global open conjecture.

## 6. Scope and reproducibility

For example, for arbitrarily large w choose a=(h+w-1,h+w-2,...,h) and take the sorted content with conjugate (h+w,h+w-2,...,h+1,h-1). Then every proper slack is one. After forced full-letter deletion the shape still has arbitrary width and strictly decreasing heights (w,w-1,...,1), unlike a separated-height or bounded-width theorem. Thus the result applies beyond the previously certified finite-width, degree, and ratio ranges.

The companion [diagnostic](../sims/near_dominance_agent36.py), run with nmax=11, exhausts 624 near-dominance shape/content cases (width <=7), 3,967 identity allocations, 2,697 reflections and inverse checks, 3,744 selected exact mark-profile coefficients, and 1,389 tight-cut determinant comparisons. The proof is combinatorial; none of those finite tests is a premise. The classical unmarked ballot reflection and the capacity inequality are standard. The new assertion here is the simultaneous marked injection, arbitrary-width near-dominance condition, and strong additional-mark inequality. Scoped external priority and independent review remain open; the unrestricted original and all higher-slack blocks are not claimed solved.

The all-height width-three theorem of Agent34 ([proof](all-height-three-column-agent34.md), exact 6403e6e16179c53cd5414a2155737b40613a5c02) and its combination with the quadratic operator supply (1) for every block of width <=3; see [Agent72](finite-profile-and-separation-agent72.md). These are optional applications, not premises of Theorems A–C.
