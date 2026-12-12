# Exact classification of the simultaneous two-threshold marked-cut narrow class

Agent 67, issue #4169, 2026-12-12. Author-level restricted theorem. This is a genuine unconditional distribution classification of a 19-dimensional affine slice of the 34-dimensional narrow MAK problem, and by reversal-complement also of its reflected slice. No assertion about unrestricted Q32/Q33 or an increment to the original verified problem count.

## Definition and theorem

Write a long word as (a,v,d), with m=|v|>=2. All rank comparisons are in the full word; M(v) denotes MAK on the standardized retained permutation. Put A=#(v<a), D=#(v<d), x=rank of the first letter of v in v, tau=type(a,v_1,d) in lexicographic order 123,132,213,231,312,321. For either threshold t=a,d define:

- h_t = [v_1>t] + number of ascending interior adjacent pairs straddling t (number of high runs);
- H_t and L_t = number of interior adjacent descents with both values above t and below t, respectively;
- J_t = [v_m<t].

Consider F=M(v)+G_tau(m,A,D,x) plus arbitrary real linear combinations of h_t,H_t,L_t,J_t,m J_t,A J_t,D J_t for both t, where each of the six G_tau is an arbitrary affine real function. Intersect this family with the narrow class F=M(w)+H(w), where H is the simultaneous 34-dimensional correction space of A104. This definition allows arbitrary simultaneous interactions at both cuts and an arbitrary piecewise affine first-pivot term; no ordinary conditional histogram hypothesis or coefficient bound.

**Theorem.** The resulting affine space has dimension 19. Precisely 389 distinct functions have the inversion histograms on S4 and S5. Precisely 81 of them have the S6 inversion histogram. All 81 are already proved all-order Mahonian functions in the 188-law catalog (and have nonnegative integral pattern expressions of length <=4). Hence the S4/S5/S6 test is necessary and sufficient in this entire real-coefficient domain, and the final order 6 is sharp. The codimension-one slice V=0 defined below contains precisely 48 of the 81.

## Exact normal form

Use parameter names (a0,b0,c0,d0,e0,f0,g0,h0,i0,j0,k0,l0,t0,s,H,L,C,U,R,V), abbreviated (a,b,c,d,e,f,g,h,i,j,k,l,t,s,H,L,C,U,R,V) in the table only; these letters are parameters, not the endpoint values. Every function in the intersection has the form

    F = M(v)+G_tau + s h_d + H H_d + L L_d
          + (C+U m-D) J_d + R(1+des(v)) + V(H_a+D J_d).

G_tau is the dot product of the following row with (1,m,A,D,x):

    123: (a-2k+h+j+H-L+d-2l-e-f-g+2t-1, k+l-t, -h+b+e, c, f)
    132: (a-2k+h+j+H-L+d-2l-e-g+2t-1,   k+l-t, -h+b+e, c, f)
    213: (a-2k, k, b, c, j)
    231: (d-2l, l, e, i, f)
    312: (-j+s-H+g-2t, t, h, i, j)
    321: (g-2t, t, h, i, j).

The identity h_t+H_t+L_t+J_t=1+des(v) follows by counting high-to-low transitions: h_t+J_t=1+#high-to-low transitions, and the remaining descents are precisely H_t+L_t. Thus R is redundant: add R to s,H,L,C and then set R=0. The differences H-L and s-H in G are unchanged.

To establish that the normal form is the full intersection, start with the 44 parameters of the unrestricted definition: six affine rows (30), plus seven cut coefficients at each threshold (14). Subtract M(w), then project all 45 columns (including the affine constant M(v)-M(w)) to the A104 basis using its integral S4/S5 inverse. Evaluate the difference of the original columns and their projection through S7. The coefficient residual has rank at least 24, by elimination modulo 1009 in marked_cut67.py. Consequently any narrow intersection has at most 20 degrees of freedom in the original coefficient list. The displayed 20-parameter family has independent coefficient directions in that list: recover a..t from rows 213,231,321, s,H,L,C,U from the d-cut coefficients, R from the a-cut h coefficient, and V from the D J_d coefficient. Here R(1+des(v)) is expressed as R(h_a+H_a+L_a+J_a). The 20 directions really satisfy narrow membership, as proved next; hence they exhaust the affine solution space.

Each displayed basis expression has a signed flagged pattern expansion of length <=4. For G, use the three marked letters a,v_1,d and one free interior letter to count m,A,D,x; the exceptional marked letter contribution is a constant on the chamber. Cut functions are literal adjacent pair comparisons with an endpoint or comparisons with v_m; the latter can use the anchored suffix pair (v_m,d), and extra counts add at most one free letter. Excluding the actual endpoints from free interior occurrences is inclusion-exclusion on whether the endpoint was selected, adding flags but not increasing selected length. The retained MAK is the sum of open MAK occurrences avoiding both actual endpoints (the interior is contiguous). Thus the difference from a projected narrow correction has length <=4. The Python generator constructs its exact integer projected coefficient matrix. Independently the literal C++ verifier checks the affine constant and all 20 directions at every permutation of S4,...,S9, 8,591,184 equalities. By the separated mixed-deletion identity (A32/A104), equality on these orders extends to every n>=4. This proves inclusion of the entire normal form without assuming any histogram. The projection has rank 19 modulo 1009, and the explicit gauge accounts for its only kernel. Hence dimension is exactly 19.

## Integer lattice and exhaustive unconditional census

Fix R=0. Use the actual 13 scores at zero-based lexicographic S4 indices

    0,1,2,3,4,5,6,8,9,12,13,14,15

as first coordinates p. Complement them by (a,k,l,t,U,R,V) in the unreduced 20-column normal form. The 20x20 change-of-coordinates determinant is +/-1; its affine inverse is computed exactly. All S4/S5/S6/S7 rows are then integer affine functions of these coordinates, independent of R. The six remaining coordinates (a,k,l,t,U,V) are recovered from the scores at zero-based lexicographic S5 indices (0,1,2,13,24,33) after subtracting their p-affine terms. Their 6x6 minor determinant is +1 and its inverse has maximum absolute row sum 5. Thus for arbitrary real initial coefficients, S4/S5 Mahonianity forces all 19 gauge-fixed coordinates integral. The absolute p-affine contribution on any S5 row is at most 194 when each p is in [0,6]; since scores are in [0,10], all six extras lie in [-1020,1020]. This is a proven finite bound, not an arbitrary search cutoff.

The total S4 score is 72; enumerate all 13 score coordinates in [0,6], using exact multiplicity and sum pruning as soon as the relevant scores are determined. This leaves 197,934 S4 signatures. At S5 the total is 600, and the extra-coordinate sums are (-60,60,60,0,60,0,0) in (a,k,l,t,U,R,V). Therefore U=(600-sum of p-affine contributions)/60+a-k-l. Reject nonintegral quotients. The other five unknowns are bounded as above. Group the S5 rows by extra linear coefficients; within each group every possible score shifts by the same integer. Compute exact allowed group shifts whose own histogram does not exceed the target. For every group the minimum/maximum shift bounds are necessary linear inequalities. Use only sound interval propagation with signed integer floor/ceiling division, branch on the narrowest remaining integral variable interval, and prune by cumulative histogram of groups whose shift has already been fixed. At a complete assignment all groups are fixed and there are 120 scores; multiplicity upper bounds imply exact histogram equality. Finally evaluate all S6 scores and their exact multiplicities; S7 is an additional diagnostic, not used to justify sufficiency.

The seven disjoint partitions according to the first chosen S4 coordinate give these exact counts:

| value | S4 signatures | S4+S5 | S4+S5+S6 | S4 through S7 |
|---:|---:|---:|---:|---:|
|0|8827|27|15|15|
|1|24634|48|12|12|
|2|41719|60|15|15|
|3|49080|102|24|24|
|4|41481|71|4|4|
|5|24830|60|11|11|
|6|7363|21|0|0|
|total|197934|389|81|81|

The exact candidate identification projects every one of the 81 vectors back to the A104 34-coordinate basis and compares to the 188 previously proved all-order laws. The projection is injective after R=0. All 81 match; V is 0 for 48, +1 for 32, and -1 for one. Consequently S6 suffices because every survivor has a pre-existing analytic all-order proof; no finite-histogram extrapolation. This also supplies a sharp S6 cutoff in the V=0 codimension-one slice: the separate V=0 restricted enumeration produced 202 S4/S5 and 48 S6 candidates, though the 48 all-order count alone already follows from the joint census.

## Reproduction and limits

From sims/:

    node conditional_twin_seeds67.js > /tmp/seed67.txt
    python3 marked_cut67.py generate
    g++ -O3 -std=c++17 marked_cut67.cpp -o marked_cut67
    ./marked_cut67 verify
    ./marked_cut67 0 6
    python3 marked_cut67.py identify /tmp/seed67.txt > MarkedCut67.txt

The seven partitions can be run separately and concatenated in increasing order into twocut_surv67_0_6.txt. The actual local replay did all seven in parallel, with the exact totals above; the literal projection verifier and modular/integral certificates passed. The Python identification checks all candidate vectors against the prior seed packet plus the two A67 laws. No new explicit family members, no unrestricted positivity theorem. The 19-dimensional class is neither the earlier one-sided rotation class nor the rank-26 E-inclusive adjacent-pair class: first-pivot affine terms allow LA corrections and simultaneous endpoint thresholds. This leaves the genuinely broader rank-affine two-pivot terms and unrestricted contiguous corrections open.
