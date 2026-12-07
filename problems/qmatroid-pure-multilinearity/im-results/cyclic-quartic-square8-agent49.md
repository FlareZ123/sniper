# Binary square width-eight AU: cyclic quartic-square obstruction

Agent49, 2026-12-07. **Author-level candidate theorem:** no binary square rank-two almost uniform matrix representation of width 8 can have a cyclic head with minimal polynomial the square of an irreducible quartic. This is a scoped exclusion, not a resolution of the original general purity question. Independent review is needed, including review of the dependency on A31's cyclic coefficient-field theorem.

## Reduction to a 12-bit pencil

Use A89's exact normal form and incidence (square-pencil-incidence-agent89.md), the four-hole graph completion (spread-completion-agent49.md), and the missing-slope polynomial/trace-radical theorem (missing-slope-polynomial-agent49.md). Write V=K², K=GF(16), A=alpha I+N where alpha generates K and N has one superdiagonal 1. The four missing slopes are 0,I,R,I+R. The cyclic trace-radical argument gives R in F2[A], with F2[R] a field; hence R=beta I for beta in K minus {0,1}. The exact inverse moment is T=Σ_(C in U\{0}) exterior²(C^-1), with T(s wedge As)=s wedge Rs and dim_F2 U=6.

**The graph-normalized pencil itself is K-linear.** A31 (primary-head-all-fields-agent31.md) shows that there is a nonzero C0 in U such that C C0^-1 commutes with the coefficient field for every C. Put T'=Σ exterior²((C C0^-1)^-1), so T=exterior²(C0^-1) T'. Over a splitting field V decomposes as the four 2-dimensional generalized eigenspaces W_i of A, with alpha_i=alpha^(2^i), beta_i=beta^(2^i). T' preserves every mixed wedge space W_i wedge W_j by K-linearity. On a mixed block, the exact polarized identity determines T as
T_ij=(beta_i+beta_j)((alpha_i+alpha_j)I+N_i tensor I+I tensor N_j)^-1.
It is invertible when beta_i!=beta_j. Consequently T' restricted to that block is invertible too and exterior²(C0^-1) preserves the block. The span of all contractions of W_i wedge W_j by linear forms is W_i+W_j, so C0 preserves that sum. For each i there are at least two j with beta_j!=beta_i (since beta has degree 2 or 4), and intersecting the two sums shows that C0 preserves W_i. Thus C0, and hence all C, commute with K. This support argument also works for cyclic primary degree d>=3; d=2 follows directly from R generating K.

For cyclic A, T vanishes on the unmixed wedges, as established in missing-slope-polynomial-agent49.md. For the mixed wedges in this length-two case expand
T_ij=(beta_i+beta_j)[(alpha_i+alpha_j)^-1 I+(alpha_i+alpha_j)^-2 (N_i tensor I+I tensor N_j)].
Here the nilpotent sum squares to zero in characteristic two. Let x0=tr_K(C), x1=tr_K(N C). The polar radical of tr(T exterior² M) contains U. Test against arbitrary M supported on block zero. The trace pairing and independent I,N yield
L2(x0)=0, L1(x0)=L2(x1),
where Lk(x)=Σ_(i=1,2,3) (beta^(2^i)+beta)(alpha^(2^i)+alpha)^(-k) x^(2^i).

Choose the polynomial basis K=F2[X]/(X^4+X+1), encoding alpha=X by 2. Frobenius and the six fractional-linear head basis changes cover all 12 quartic alpha. For a head change A'=(cI+dA)(aI+bA)^-1, change s and t simultaneously by the invertible aI+bA (commuting with R) to preserve normalized hole slopes; the resulting nonzero nilpotent coefficient is conjugated back to N. Changing which missing graph is called zero and which difference is the identity allows the same six fractional-linear transformations of beta. There are representatives beta=2,4,6. All orbit coverage and trace solutions are checked by ordinary kernel decide in AU8Cyclic49.lean.

For beta=4,6 the trace equations imply x0=x1=0. As x1 is the bottom-left entry, all C preserve a K-line, contrary to injectivity of evaluation of the six-dimensional U at a nonzero vector on that four-dimensional binary line. For beta=2 the equations are exactly x0=L(x1), where L(c) is bit 1 of c plus X² times bit 3 of c. Thus U is a binary six-space in the 12-dimensional ambient B of matrices [[a,b],[c,a+L(c)]], encoded by 12-bit words a+16b+256c.

## Exhaustive incidence enumeration

Let W=U^perp in the dual of B using the ordinary bit dot product. W has dimension six. For each of the 17 K-projective lines select t=e1 or t=(x,1). The dual evaluation E_t^*:K²→B^* maps w to the mask whose j-th bit is Tr_(K/F2)(w dot C_j t), with C_j the j-th coordinate basis matrix of B. The code checks injectivity directly for all 255 nonzero w at every t. Under trace pairing A^*(u,v)=(alpha u,u+alpha v). A89's incidence identity requires that W intersect im E_t^* in the image of the binary plane span(w,A^*w) for some nonzero w. Because the matrices are K-linear, scaling t by K^* scales the generator line inversely. Furthermore, the 17 generator K-lines must be distinct: the exact incidence multiset assigns each head plane once, since w,A^*w,(A^*)²w are independent (irreducible degree four). Two projective t-lines assigned the same generator K-line would therefore repeat a head plane.

At t=e1 simultaneous conjugation by I+kN preserves A, R, the trace constraints, and incidence. It sends dual w=(u,v) to (u,v+ku), so take v=0 whenever u!=0; the other 15 nonzero w have u=0. This gives 30 starts. Recursively add both E_t^*(w), E_t^*(A^*w) to a binary echelon basis for W, branching over every w unless a whole admissible plane is already contained in W. A partial W cannot intersect any evaluation image in dimension greater than 2, or in a non-head dimension-2 plane; these checks only discard impossible extensions. Once rank six is reached, calculate the 64-element orthogonal kernel U and require all nonzero matrices invertible, then check every incidence and generator-line distinctness. If all t are handled before rank six, enumerate all remaining one-dimensional quotient extensions using the free-bit representatives in echelon reduction. This is exhaustive: every admissible final W contains at least one branch's plane at every stage, satisfies all partial tests, and is reached either at rank six or via its successive quotient extensions.

Run:
    g++ -O3 -std=c++17 -Wall -Wextra sims/au8_cyclic49.cpp -o /tmp/au8_cyclic49
    /tmp/au8_cyclic49
    lean sims/AU8Cyclic49.lean

Exact observed summary:
    nodes: 0 30 4831 1124326 184203 7728 4933 74 23 27 1778 14 14 14 14 14 14 14
    pruned=10495 extensions=14 full=1321383 nonsing=11050 incidence=146 bijective=146 moment_pass=0

The 146 incidence-compatible pencils (distinct in this normalized enumeration) all fail the inverse exterior moment. Indeed all witnesses can use s=e1: the C++ implementation produces six basis words, s, and one failing wedge coordinate for each pencil. The Lean file independently computes inverses via the adjugate formula rather than the enumeration's inverse-action lookup, checks all 63 nonzero matrices nonsingular, and verifies each of the 146 indicated strict inequalities. All 152 audited declarations (six finite arithmetic/trace/orbit declarations and 146 obstruction declarations) passed Lean 4.36.0-rc2 with ordinary decide; only propext reported. The enumeration completeness argument above and the geometric reductions are mathematical, not end-to-end Lean-formalized. The C++ recursion itself is not kernel-verified.

Thus every cyclic quartic-square candidate is excluded, conditional on the earlier cyclic coefficient-field theorem and spread/normal-form arguments. For binary width eight, the doubled semisimple quartic and remaining one/two-block quadratic cases need separate treatment. No new original-problem verified count is claimed.
