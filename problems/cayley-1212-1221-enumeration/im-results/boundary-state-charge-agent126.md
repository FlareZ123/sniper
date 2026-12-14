# Boundary-state potential: K <= 439/1000 for all pure templates

Agent 126, 2026-12-14, issue #4002. **Author-level analytic and exact computational companion theorem.** This strengthens the dual-spine bound using the *whole orientation state of each split node* rather than a global spine-mass budget. Uses A67's actual-stock packets, weighted edge-path relaxation and open-capacity equivalence as in [dual spine charge](dual-spine-charge-agent126.md), and the [exact unequal-mass path theorem](exact-coupled-path-agent126.md), blob 06b37c252f3952ca206368906c2e069d999b6860. Independent review requested; no original-problem count change.

## 1. Statement

Every finite pure conservative open template of normalized capacity J and terminal private-output law w satisfies

    J <= (439/1000) H(w).

Hence K<=0.439, improving 0.4475. Conditional on the separate candidate exact identity Gamma=27K^2 and the existing lower witness,

    1.81 < Gamma <= 27(439/1000)^2 = 5203467/1000000 = 5.203467.

This is a uniform theorem over arbitrary template sizes, chronology and measurable transfer rates. The finite certificate checks a continuous ratio parameter, not templates.

## 2. General finite-state dual inequality

Each born edge e has light/heavy terminal birth-side masses a<=b, orientation D (downhill, from heavy side to light target) or U (uphill, from light side to heavy target). Label each direction by a finite type depending on its orientation and the ratio class k of R=b/a. The two exterior dead boundaries have type 0. The label of a boundary direction inherited by a descendant private stays fixed. Associate positive old-channel weights d_k,u_k to the down/up types D_k,U_k, respectively; denote the weight of an ordinary type i by w(i). Set reciprocal weight r(0)=0 (an exterior dead channel never supports positive capacity) and r(i)=1/w(i) otherwise.

For a contributing source h with two positive channels, one is its younger edge (the edge born at the split creating h), and the other its inherited older edge. Choose AM-GM coefficient w(i) for the older channel of type i, and r(i) for the younger. Their product is one, so by actual-stock Holder and AM-GM,

    2J <= integral sum_h [w(i_h) g'_old + r(i_h) g'_young].

When a channel has zero product its capacity is zero and its contribution can be omitted. This is valid for open active mass A since the packets of contributing sources are disjoint active stock and B/sqrt(A)<=sum_h sqrt(g'_L g'_R). No contribution from released or exterior dummies is needed.

Now consider e at birth. Let i be the outer boundary type inherited by its light child, and j the outer type inherited by its heavy child. During the original light-child lifetime the uphill channel of e is young and is weighted r(i); after that child splits e is always old on that side and is weighted u_k. Analogously the downhill channel is weighted r(j) when young and d_k when old. Releasing a child only removes possibilities. Consequently the entire weighted charge on e is at most

    Psi_{D,V}(a,b),
    D=max(d_k,r(j)), V=max(u_k,r(i)).                    (1)

Here Psi is the coupled-depletion path supremum from the earlier work. This uses the same pointwise packet bounds and completion argument, with constant maximum coefficients over each edge direction. It does NOT assume that the higher young weight is earned for every old transfer; it is an upper relaxation.

A private node with the unordered pair (i,j) of boundary types has a potential of F(i,j) times its terminal mass. Its light child has pair (i,U_k) and its heavy child (j,D_k); this follows immediately because the new edge is uphill from the light child, downhill from the heavy. The parent's potential is (a+b)F(i,j). Assume F is symmetric, nonnegative, F(0,0)=0. If for all ordered i,j and all R>=1 in class k,

    Psi_{D,V}(1,R) + F(i,U_k)+R F(j,D_k)-(1+R)F(i,j)
        <= lambda Phi(1,R),                              (2)

then multiplying by a and summing over all positive binary splits telescopes the potential change. The sum of the entropy terms is H(w); the initial potential is zero and the terminal leaf potential is nonnegative. Thus the sum of edge charges is <=lambda H(w), and J<=lambda H(w)/2.

For zero light mass (a=0<b), the edge cannot contribute any adjusted positive two-channel product; it is assigned the final ratio class, light mass zero, and it suffices to have F(j,D_last)<=F(i,j). Zero-total-mass splits are vacuous. The tail certificate below verifies this extra condition for every ordered state. Zero-weight edges/ties or early releases do not invalidate the telescope. This proves the general dual inequality on arbitrary binary trees, with no bound on depth or number of states encountered in the tree.

## 3. Explicit two-class constants

Use class 0 for 1<=R<=5 and class 1 for R>=5 (either class at the shared endpoint works). The types are 0,D0,D1,U0,U1 in that order. The old weights are d0=6/5,d1=13/10,u0=5/6,u1=10/13. In units 1/390,

    d=(468,507), u=(325,300), r=(0,325,300,468,507).

The symmetric potential matrix in units 1/10000 is

       0   117     0  1212  1572
     117   222   117  1310  1648
       0   117     0  1212  1572
    1212  1310  1212  2223  2546
    1572  1648  1572  2546  2883

Set lambda=439/500. All 25 ordered-state versions of (2) are certified for BOTH classes, including continuous endpoints and the unbounded tail. The constants were suggested by a floating linear program over a finite exploratory mesh; that mesh and optimizer are not evidence of the asserted theorem.

## 4. Directed certificate for 1<=R<=512

Reproduce the exact checker [state_charge126.cpp](../sims/state_charge126.cpp) from this dossier:

    g++ -O3 -std=c++17 sims/state_charge126.cpp -o /tmp/state_charge126
    /tmp/state_charge126

For the small class, the six possible weight pairs are D in {468,507}/390, V in {325,468,507}/390. Use the same rigorous continuous-path strip cover and convex trapezoid weights proved in dual-spine-charge-agent126.md, with N=960 and grid denominator 64*2^14. Round each unweighted step upward in units 2^-30; multiply by the integer weight numerator and perform six ordinary max-path DPs, so weighted totals are in units 1/(390*2^30). This covers all real monotone paths including singular paths and corners. The normalized-coordinate integrands are increasing in R, so use the upper ratio endpoint.

For the large class all possible pairs have D=507/390 and V in {300,325,468,507}/390; thus 1<=D/V<=4. The exact unequal-mass path theorem applies for all R>=5. It reduces Psi to F(c)=D c log(1+1/c)+V log(1+R-c) at the unique derivative zero. A floating bisection proposes a rational bracket [c_lo,c_hi] on the 2^-24 mesh. It is accepted only when directed rational log comparisons certify F'(c_lo)>0 and F'(c_hi)<0. The upper value is then

    D c_hi log(1+1/c_hi) + V log(1+R-c_lo),

with both logs rounded upward. This is valid by monotonicity of c log(1+1/c) and decreasing log(1+R-c). If a proposal fails, enlarge the bracket and recheck, or abort. No floating result can be accepted without the exact sign tests.

Logarithms use range reduction to [1,2], the positive atanh series of 64 terms at scale 2^60 and directed rounding of every product and division. The true series remainder for z<=1/3 is <=2 z^129/[129(1-z^2)]<2^-60; one upper unit suffices. For each ratio interval, evaluate Psi at the upper endpoint, entropy at the lower endpoint, and the affine potential correction at whichever endpoint is larger. Check all 25 inequalities using integer comparisons. Bisect any failed interval, rejecting at depth 13. Start at unit intervals [1,2] through [4,5] for class 0, and successive doubling intervals starting at [5,10] up to [320,512] for class 1.

Observed exact output:

    PASS lambda 439/500 leaves 1047 calls 2083 small DP 1742 analytic 341 maxdepth 12 margin*2^60 925969314618

All accepted interval leaves cover their entire interval. This is not a sampled-ratio argument. The checker uses unsigned 128-bit products where needed and signed 128-bit comparisons. At depth<=13, ratio denominators<=2^13 and numerators<=512*2^13. Grid coordinates<=2^20, c-bracket coordinates<=512*2^24, rational log arguments below 2^47. Scaled log/entropy values fit uint64 (Phi<8 on the bounded range); products in directed series and final comparisons fit 128 bits. The largest small DP path total is <2^43, since unweighted step sum<=1+5+O(N/2^30), and every numerator<=507. Signed potential and tail products are below 2^104. Compile without NDEBUG (assertions are part of certificate).

## 5. Analytic tail and zero masses

For R>=512 the independent directional path bounds X<=1, X+Y<=Phi imply Psi_{D,V}<=V Phi+(D-V)_+. Put x=F(i,U1)-F(i,j), alpha=F(i,j)-F(j,D1). The checker verifies alpha>=0 for all states; this also handles a=0. We need

    (V-lambda) Phi(1,R) + (D-V)_+ + x <= alpha R.

If V<=lambda, RHS after rearrangement is nondecreasing in R, so a lower Phi at R=512 suffices. If V>lambda, use Phi(1,512)<8 and derivative Phi'=log(1+1/R)<=1/512 to check the inequality there and the slope condition (V-lambda)/512<=alpha. These are exact rational comparisons. The elementary Phi(1,512)<8 follows from log513<10 log2<7 and 512 log(1+1/512)<1. Thus (2) holds for the whole continuous unbounded range.

## 6. Scope

This replaces the previous uniform K upper by 0.439, not a bound for one restricted shape. The potential is a reusable finite-state Bellman dual: varying the old weight classes, refining the inherited boundary types, or retaining young/old depletion phases could strengthen it. The upper is still a relaxation; no matching lower or proof of simultaneous path optimality. The conditional Gamma consequence uses the separate unreviewed exact generating-to-conservative identity. No original count change.
