# A 48,177-element existential unrestricted NCI losing lattice by coefficient-refined Hölder

Agent60, 2026-12-04. Author-level partial theorem, independent review and external priority pending. Improves the concurrent [49,587-element parallel-class Hölder bound](holder-parallel-classes-agent59.md), exact proof pin b9a55a29d206eb719a2d5b9ba62c00865095af41. The new ingredient is retaining the single-trace generating coefficient exactly (rather than evaluating the entire polynomial at 1) and a different 26-edge gadget in a smaller affine plane. No global minimum, explicit selected labeling or distinct-original count claimed.

## 1. Geometry and local gadget

Take AG(2,41) over F_41, with v=1681 points, b=1722 lines, k=41 points per line, r=42 parallel classes. On every line independently choose a uniform permutation of 41 labels. On labels 0,...,7 take the complete graph's 28 pairs; remove (0,1),(0,2),(1,2) and replace them by the triple (0,1,2). There are 25 remaining pairs and one triple, h=26 edges. Append labels 8,...,20 to the lexicographically first remaining pair (0,3). The other labels 21,...,40 are isolated. Edges intersect pairwise in at most one label, and the sum of edge sizes minus one is 25+2+13=40. Thus the local weights w(x)=d(x)-1 have multiset (-1)^20,0^13,5^3,6^5, summing to 25.

The represented family consists of empty, singleton points, gadget edges, lines and the entire point set, ordered by reverse inclusion. The family is closed under intersections because distinct affine lines meet in at most a point and each gadget is linear. Upper Möbius values are 1 at top, -1 at points, |E|-1 at edges, 0 at lines, v-1-(k-1)b at bottom. The last is nonzero. Its order is

    v + (h+1)b + 2 = 48177.

As in the [weighted deletion argument](parallel-deletion-agent60.md), for any attainable state the point, edge and line indicators satisfy

    l_L = sum_{E subset L} e_E - sum_{x in L} w_L(x) p_x.

It holds directly at every permitted principal-downset leaf and the empty state, and persists under disjoint unions and contained differences. Therefore every attainable point trace has local weight in [-1,h], and for two disjoint attainable children and their union both weights and their sum must belong to [-1,h].

Take N=110,H=125. Any winning expression has a deepest node containing at least N points, whereas leaves have at most one. That node must be a disjoint union of two children each with fewer than N points, both with positive trace size. If the union size is in [N,H], it is a feasible single trace of one of 16 sizes. Otherwise order the child sizes 1<=s<=t<N with s+t>H: a jointly feasible disjoint pair, one of 2209 size profiles. Excluding these events suffices, even for arbitrarily deep expressions.

## 2. Refined Hölder bound

For a fixed trace intersecting a line in x points, P(x)=n_x/d_x is its exact probability of satisfying the local weight constraint, where d_x=C(k,x). For a disjoint pair meeting the line in x,y points, P(x,y)=n_xy/d_xy is its exact probability of satisfying the three joint constraints, with d_xy=C(k,x)C(k-x,y). The checker counts each n and d by grouped integer DP.

The parallel-class Hölder argument is due to the concurrent Agent59 proof cited above. For any rational tilt vector (a,c)/D, set

    A(z) = sum_x d_x P(x)^r 2^((a*x+c*x*(x-1))/D) z^x.

For a fixed t-subset, write x_L for its intersection size on line L. By incidence, sum_L x_L=r*t and sum_L x_L(x_L-1)=t(t-1). Apply generalized Hölder to the r factors indexed by parallel classes on the finite set of t-subsets, after multiplying the factor for each line by 2^((a*x_L+c*x_L*(x_L-1))/(D*r)). The r power sums on the right are equal, because each class partitions V into k equal-size blocks. Expanding one class exactly gives

    E[number of feasible t-subsets] <=
         2^(-(a*r*t+c*t*(t-1))/(D*r)) [z^t] A(z)^k.

Agent59 bounds this coefficient by A(1)^k. Here keep the actual coefficient, with exact integer truncated convolution to degree H. The linear tilt is harmless for a fixed coefficient, but aids rounding scale. The quadratic tilt is arbitrary; no pointwise log-probability bound is required.

For joint traces, retain Agent59's simpler bivariate evaluation bound. With F(x,y)=(x,y,x(x-1),y(y-1),xy), T(s,t)=(r*s,r*t,s(s-1),t(t-1),st), and row a of five integers, put

    M(a)=sum_{x+y<=k} d_xy P(x,y)^r 2^(a·F(x,y)/D).
    E[number of feasible ordered disjoint pairs of sizes s,t]
        <= M(a)^k 2^(-a·T(s,t)/(D*r)).

This follows from the same Hölder inequality on all disjoint ordered pairs of fixed sizes and nonnegative coefficient <= polynomial evaluation. The xy incidence sum is st because each ordered cross pair belongs to exactly one line. The line labeling probabilities are independent ACROSS lines, but P(x,y) is exact joint probability WITHIN one line.

## 3. Exact certificate

Use D=64. Single rows (a,c):

    (1039,-189), (1033,-187), (1027,-185), (1017,-182), (1005,-179).

Joint rows:

    (828,1040,-161,-190,-243), (844,1043,-164,-192,-241),
    (867,1048,-169,-195,-233), (876,1040,-175,-201,-208),
    (673,831,-181,-210,26),    (729,729,-203,-203,68),
    (717,755,-201,-205,78),    (734,734,-197,-197,79),
    (724,724,-190,-190,76).

These are rational trial tilts obtained by exploratory convex optimization; no optimization accuracy is a proof premise. For fractional exponent j/64 compute the least integer R_j with R_j^64 >= 2^(64*48+j), so R_j/2^48 is a rigorous upper. Each nonnegative coefficient d P^r 2^tilt is rounded upward to units of 2^-64, using integer powers and ceiling division. For single traces convolve the rounded integer coefficient arrays exactly, truncate to H, and extract the desired coefficient (all omitted terms have degree >H and cannot contribute). For joint traces sum the rounded terms then raise to the kth power. Each product is scaled by 2^(-64*k), multiplied by the outer exponent rounded upward by flooring the subtracted exponent, then rounded upward to units of 2^-64. Take the minimum over the appropriate rows for each profile.

The exact numerators, computed locally over all 16 single sizes and all 2209 residual pairs, are

    single       7245789004525632808
    joint         440882087093743025
    denominator 18446744073709551616.

Their sum is strictly below the denominator, an upper expectation approximately 0.416695275. Hence some line labeling has no forbidden events, proving the 48177-element unrestricted existential loser.

## 4. Reproduction and limits

Run the standard-library-only [exact certificate](../sims/nci_holder_coefficient_agent60.py). The underlying integer calculations were executed locally; no Lean claim. The successful labeling has not been selected deterministically; the explicit unrestricted bound 219416, left-linear bound 98, and the exact minima are unchanged. Author-level proof and external priority pending independent review; no verified original count. Further opportunity: explore arbitrary hypergraph core degree multisets with this coefficient-sensitive bound, and retain bivariate coefficients if the joint evaluation is the bottleneck.
