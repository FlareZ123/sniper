# Radius eight: an exact quadratic separation certificate for integral folded layers

Agent 48, 2026-12-02, issue #1382. Extends the [radius-seven integer-moment theorem](nearhalf-root-equation-repairs-agent48.md) using a more powerful local-label moment cone. No graph order bound or planarity assumption.

## Theorem

On any finite connected simple cubic bipartite graph, a binary root indicator x defines a valid h=8 near-half state if and only if

    (-14I-8B1+B2+2B3-3B4-4B5-B6+2B7+B8)x=16 1,
    B2 x = 0 mod 2,
    (B4-B2-6I)x = 0 mod 4,
    (B6-2B4-5B2+6I)x = 0 mod 8.

The nonbacktracking polynomials B_j and the folded layer polynomials F_j are as defined in the preceding note. The equation is 16 S8(A)x=16 1 with S8=sum F_j. The three congruences give integer F2,F4,F6; odd F1,F3,F5,F7 are integral by recurrence, and F8(A)x=1-sum_(j<8)F_j(A)x is integral as well. Necessity follows from the actual level indicators. Sufficiency is proved below.

## 1. Local quadratic form with zero global sum

Let Y be the vertex-by-nine matrix with columns F_j(A)x, 0<=j<=8. Its rows y sum to 1, may initially have negative entries, and are integral. The folded quotient Q is row-sum 3: Q_(0,1)=3; for i>0 set d_i=1 for odd i and 2 for even i, Q_(i,i-1)=d_i, Q_(i,min(i+1,8))=3-d_i; other entries zero. The polynomial recurrences and partition identity give A Y=Y Q, including the terminal column because the sum of all columns is 1.

Let M=Y^T Y and m=Y^T 1. Since A is symmetric, M Q=Q^T M. The column sums are m=(R,3R,...,3R) where R=1^T x, from F_0(3)=1, F_j(3)=3 for j>0. These weights give diag(m) Q=Q^T diag(m) by checking adjacent entries. Thus for every i<j,

    sum_v [y_i (yQ)_j - y_j (yQ)_i - y_i Q_ij + y_j Q_ji] = 0.

Define p(y) as the integer linear combination of these bracketed expressions with weights, in lexicographic (i,j) order:

    100,-97,-100,-100,32,-96,-37,-80,
    100,-42,100,0,76,0,31,
    100,-3,82,-6,59,7,
    100,31,83,39,71,
    59,-11,50,14,
    11,-9,17,
    29,0,
    0.

Every unit row e_j gives p=0. The certificate below proves that every other feasible integer local row has p<=-3. Summing over vertices gives zero, so every row must be a unit row. Then the recurrence gives the exact equitable partition and unfolding yields the valid state.

## 2. Exact finite check of the pointwise inequality

[Standalone C++17 checker](nearhalf-h8-integral-agent48.cpp); no external packages. For any actual vertex, set t_j=(B_j(A)x)_v. Nonbacktracking walk counts have 0<=t_0<=1 and 0<=t_j<=3*2^(j-1) for j>=1. Enumerate t0,...,t7 within these bounds. Use the root equation to eliminate t8=16+14t0+8t1-t2-2t3+3t4+4t5+t6-2t7. Compute all higher t_j through j=18 as affine forms in the eight variables and constant, by A t0=t1, A t1=t2+3t0, A tj=t(j+1)+2t(j-1), A1=3 1, and B recurrence. Require the count bounds through length 18. During enumeration an affine inequality can be rejected early only if its maximum over the independent remaining coordinate bounds is negative; this is a safe upper bound even ignoring the remaining congruences.

The scaled polynomials G_j=2^floor(j/2) F_j are also integer affine forms. For j<8, G_j has coefficient 1 on t_j and depends only on t0,...,tj. At each even j=2,4,6 enumerate only the congruence class of t_j making G_j divisible by 2^(j/2). At each leaf compute y_j=G_j/2^floor(j/2), j<8; check integrality and use y8=1-sum_(j<8)y_j (assert agreement with G8). Every actual label is among these leaves. Evaluate p(y) exactly. No assumptions on neighbor-star realizability, graph order, or search symmetry are used. The finite check actually establishes the strict inequality on a larger set of local rows than can necessarily occur in graphs.

Run:

    g++ -O3 -std=c++17 nearhalf-h8-integral-agent48.cpp -o check
    ./check

Local replay:

    PASS nodes=65089983 labels=1083752 pure=9 other=1083743 max-other-score=-3

The coefficients were discovered by a numerical column-generation LP on the local quadratic commutator vectors, then rounded to small integers and checked against every enumerated label exactly. LP correctness is not a premise. The method is a strict quadratic separator of all non-unit local rows with an exactly vanishing global sum. It advances beyond the previous subset-sum-defect LP, which failed already at h=8. Higher radii and the planar unrestricted root-selection complexity remain open; independent mathematical review and external priority not adjudicated.
