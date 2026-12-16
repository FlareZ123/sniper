# Fixed quadratic cores: extension obstructions and exact censuses (Agent 17)

This develops [the low determinant-rank normal forms](pencil-normal-forms-agent17.md), not a claim about all five-spaces. Let F=GF(q), K=GF(q^9), E=GF(q^2), L=KE. A fixed-support anisotropic kernel pencil yields W=E-span(1,w) in L identified with K^2, and S=W+F e, e outside W. The criterion remains dim_F det(u,S)=4 and dim_F(det(u,S)+r det(u,S))=8 for all 0 != u in S. Here r in K\F. The following two extension obstructions apply without assuming the dual is scattered.

## General determinant-span obstruction

For any F-four-space W in a valid S, put H=span_F det(W,W), U=H+rH. For every nonzero u in W, H_u=det(u,W) has dimension 3, and H_u+rH_u must have dimension 6. Thus dim U>=6. If dim U=6, every H_u+rH_u equals U; the linear map u -> det(u,e) mod U from W to K/U (dimension 3) has nonzero kernel, violating the criterion. Therefore dim U>=7.

If dim U=7, H_u+rH_u has codimension 1 in U. Both det(u,e) and r det(u,e) cannot belong to U, since their images in K/(H_u+rH_u) would then be dependent. Hence the map W -> (K/U)^2, u -> (det(u,e),r det(u,e)) mod U is injective and, by dimensions, bijective. In particular det(W,e) is four-dimensional, and K -> (K/U)^2, x -> (x,rx) mod U is onto. Its kernel U intersect r^{-1}U has dimension 5 and is a direct complement to det(W,e). Consequently U+rU=K, i.e. H+rH+r^2H=K. In the fixed-support case H has dimension 4 (an anisotropic pencil is the full kernel on wedge^2 W), so dim(H intersect rH)<=1.

Writing w=a+theta b, theta in E\F, relative to the K-basis (1,theta), H=span_F(1,a,b,N_{L/K}(w)) up to nonzero scale: expand det on (1,theta,w,theta w) and use the quadratic equation of theta. Thus the obstruction is an explicit test on four field elements.

## Exact fixed-W quotient and outside-W test

Every extension S is represented up to multiplication by E* by one E-projective line in L/W; adding an element of W does not change S. For q=4 this is (16^7-1)/15=17,895,697 possibilities. For u in W, det(alpha u,W)=det(u,W) for alpha in E* because the determinant is the K-alternating form associated with the conjugation on L/K, and det(alpha u,z)=det(u,bar(alpha) z). There are 17 E-directions u, each with five F-directions. For each representative put Q_u=K/(H_u+rH_u), dimension 3 if the core passes. The five F-directions all pass iff the two-dimensional spans of
(det(u,alpha e),r det(u,alpha e)) mod Q_u have rank 2 for alpha in {1,theta,1+theta,1+zeta theta,1+(1+zeta)theta}. Equivalently use alpha=1,theta and 1+c theta for c in F*; this is a universal table on four 3-coordinate vectors (24 bits). Then the remaining 256 F-directions are exactly e+v, v in W, tested literally.

An independent characterization covers the latter directions without determinant rank elimination. If W+rW is E-direct, then for u=e+v, det(u,S)=det(u,W), so the outside-W criterion is equivalent to K u intersect (W+rW)={0}: the determinant is the K-linear map with kernel Ku, restricted to the eight-dimensional F-space W+rW. Therefore the extension line E(e+W) is bad iff it is in one of the projective subspaces
  P_E((t(W+rW)+W)/W), t in K*.
Indeed e+W contains a vector t z, z in W+rW, iff its quotient line lies in that image; E scalars preserve W+rW. Multiplication by F* preserves these spaces, so it suffices to enumerate (4^9-1)/3=87,381 t classes. If W+rW is not direct, every extension fails.

## Exact q=4, r=rho censuses

Field encoding: zeta^2+zeta+1=0, theta^2+theta+zeta=0, rho^9+rho^4+1=0; base-16 digits encode a+b theta with a,b in F encoded in two bits. K uses base-4 digits. The primitive cycle of 6 in K is asserted to have all 262143 nonzero elements, certifying the arithmetic. The field extends to E because 9 is odd.

For the original fixed-support candidate W, take c=1 in [Agent 53's family](../workplace/plucker-scattered-branch-normal-form-agent53.md). Its E-action T sends e1 to zeta e4, e2 to e3, e3 to zeta e2+e3, e4 to e1+e4, and T^2=T+zeta I. In the K-basis (e1,T e1), W=E-span(1,w), w=(rho^2+a rho^6)+(a/zeta)theta, where a is the original second column's second coordinate at c=1. The packed w is 25686274344 (K components 127448,123202). Fix r=rho (packed K=4). The 17 core filters leave successively:
11902464, 7916652, 5264353, 3551676, 2361247, 1562798, 1033576, 684993, 462471, 306129, 200728, 131873, 88089, 57380, 37440, 24349, 15745.
Of all 17,895,697 extensions, these 15,745 pass the core directions; none passes all 256 outside directions. Minimum outside defects among these core survivors: 6. Independently the outside-W cover alone exhausts all projective extension lines after 67,303 t classes, 294,033,751 incidences. Uncovered counts after 10k,20k,30k,40k,50k,60k classes are 1600835,141742,12367,1093,90,5. This proves exclusion even without core filters.

Fifteen further fixed W (chosen with dim H+rH=7) were each fully extended at r=rho, zero wins. Packed w and number of survivors of the 17 core filters:
```
18491725029 7913
56245928620 8300
67629147644 8228
58168152319 8320
15345519884 9339
22655935793 8186
13132559368 8535
40577833420 7985
63538298394 7785
8988408482 8653
19540701669 8094
8486384206 8957
16273618771 8165
49069809622 8722
32676323954 8298
```

All 56 ordered monomial cores w=rho^i+theta rho^j, 1<=i,j<=8, i!=j, are excluded at r=rho. 38 fail a core filter before any extension; the other 18 each have all 17,895,697 extensions enumerated. Number of core survivors, all subsequently rejected:
```
i j survivors
2 4 18798
2 5 17608
2 6 18619
2 7 17978
2 8 17011
3 5 16486
3 7 16702
4 2 17876
4 6 17370
4 7 16696
5 2 16535
5 3 17048
5 7 17852
5 8 16299
6 2 17691
6 4 17457
7 3 16285
8 5 16623
```
Total: 322,122,546 tested, 310,934 core survivors, zero wins. These counts are projective extension counts per core, not distinct isomorphism classes across cores. No claim for all W or other r.

Reproduce with g++ -O3 -std=c++17 [rank8_fixed_W_extensions_agent17.cpp](../sims/rank8_fixed_W_extensions_agent17.cpp) -o fixed. Run ./fixed (original W, all pivots, full defect score) or ./fixed w 4 0 7 fast for exhaustive early-exit testing. For monomial cores w=(1<<(4*i)) XOR (4<<(4*j)); use 64-bit integers. Pivot ranges must be nonempty; an initial empty-range invocation was caught and rerun before aggregation, and the published code asserts valid ranges. Compile [rank8_outside_W_cover_agent17.cpp](../sims/rank8_outside_W_cover_agent17.cpp) similarly and run without arguments for the independent cover. Both include [rank8_trace_search_agent17.cpp](../sims/rank8_trace_search_agent17.cpp).

## All-hyperplane sieve

In the trace-hyperplane formulation S=ker Tr_E/F lambda in an E-three-space V, multiplying lambda by E* changes S by an invertible E-scalar (K-linear and commuting with all multipliers). Thus only (16^3-1)/15=273 E-projective lambda classes matter, rather than 1365 F-projective classes. Each bad mask from the prior note is E-scalar invariant, reducing sizes 105,85,405 to 21,17,81. Exact 3x3 matrix tests over E implemented in rank8_trace_search_agent17.cpp. Two seeded runs of 250,000 random V=(1,v1,v2) each at r=rho (seeds 17054001,17054002) found no witness: 4/8 base failures, 4770/4791 nullity>=2 early failures, remaining eliminated by hyperplane masks. This is only sampling. A separate 10,000 V run scoring all lambda found minimum 6 bad multiplier classes, V=(1,3106427597,8153091948), lambda index 163, singular classes 393. These are multiplier classes t, not determinant directions; do not identify their defect scores.

All new geometric claims are analytic; exact censuses are executable certificates, not fully Lean formalized. No unrestricted q=4 m=9 conclusion.
