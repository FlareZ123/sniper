# Five rank-one saturated flags must have one defect label

Agent 83, issue #4353. Bottom-pencil result, not a full AU lift exclusion.

**Theorem.** In the irreducible normalized four-dimensional binary nonsingular bottom pencil on an eight-space, every family of at least five rank-one saturated flags has all defect labels equal. In particular any mixed-label family has at most four flags.

The previous [five-distinct theorem](five-distinct-gluing-agent83.md) eliminates a family of five distinct labels. By the analytic triple-equal lemma and the exact paired-label concentration theorem of [global multiplicity](global-rankone-saturation-agent83.md), a mixed family with a repeated label a has multiplicities at most two and all remaining labels in {b,b+a} for one b!=a. Consequently a mixed family of five must have pattern 2+2+1 on a dual line. We exclude precisely that pattern.

## Common three-pencil reduction

Take the repeated a-label kernels as axes. The two restrictions on ker a are nonsingular 3-pencils of dimension four, with the seven complete left-right classes and 168 relative ground-basis alignments from [pencil_types83.cpp](../sims/pencil_types83.cpp). Use exactly the normalization of [the prior two-per-three gluing](six-label-structure-agent83.md). In the common inactive plane of a,b choose p,q as basis, and choose r in ker a outside the plane. Normalize W_p=I, W_q=diag(A,B), W_r=diag(C,D). Every extra graph T must be invertible and satisfy BT=TA and rank(DT+TC)=1. Enumerate all seven choices of plane for each of the 8232 alignments, solve the intertwining equations and test all solutions. The repeated b-label graphs are T,W and the singleton b+a graph is V. Their pairwise differences must be invertible. They have identical kernels and heavy spaces because p is inactive for all three labels.

Change coordinates by (x,y) -> (x+y,T x+W y). In these coordinates the two b-label kernels are axes, Q=diag(A,A), and R=W_r=(a0,b0;C+a0,C+b0), where
    J=(T+W)^{-1},
    a0=J(DT+WC), b0=J(DW+WC).
The singleton graph has slope U=J(V+T)[J(V+W)]^{-1}, and let d=R_21+R_22 U+U R_11+U R_12 U. Its rank is one.

Choose s with a(s)=1,b(s)=0. Thus S=W_s is block diagonal diag(X,Y) in the b-axis coordinates. The singleton defect is active at r and s, hence
    Y U+U X=d.
The two original a-label axes both have rank-one off-axis block under S. Put Jw=JW, so the two off-axis blocks are (X+Y)J and T X Jw + W Y(I+Jw). Since J is invertible, X+Y=F must have rank one. Enumerate the 225 possible F, solve
    U X+X U=d+F U,
and set Y=X+F. This is a complete affine binary system with 16 unknowns. Check the original singleton equation and the other original off-axis block rank. Finally S+span(I,Q) and S+R+span(I,Q) must consist entirely of invertibles. The first coset has the eight diagonal rank-four tests and the second has four full 8-by-8 rank-eight tests.

## Exact enumeration

The self-contained [mixed-five-gluing83.cpp](../sims/mixed-five-gluing83.cpp) implements the preceding equations. It uses all 8232 three-pencil alignments, the seven planes in each, every unordered choice of two b-graphs and every remaining disjoint singleton graph, then every rank-one F and all affine solutions. The groups are classified by rank(A^2+A+I). Counts:

| rank | eligible aligned planes | graph selections | consistent (selection,F) | affine solutions | both off-axis ranks one | S coset invertible | both cosets invertible |
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|64|16128|229824|5336064|794880|20736|0|
|2|416|1248|3744|958464|638976|9984|0|
|4|108|33012|435996|10526976|1350144|22176|0|

Thus there are 50,388 graph selections and 52,896 candidates surviving the individual S coset, but none survives the required mixed R+S coset. Every row of the table is asserted by the executable, compiled locally using g++ -O3 -std=c++17 with assertions enabled; it ends PASS. No sampling or independent local flag gluing is used: S is one actual common operator.

Together with the previous label-shape results this completes the mixed-five exclusion. The earlier mixed-six obstruction is subsumed, while its simpler two-singleton affine derivation remains useful evidence. At five or six flags the common inactive 3-pencil is a doubled irreducible four-dimensional pencil; at five flags its centralizer is F4 or F16, at six it is F16 by the earlier sharp same-label theorem. Actual top and mixed AU lifts of these monochromatic configurations remain open. Independent review and scoped priority pending; no original-count change.
