# All D=7 nine-vertex templates, arbitrary stub degrees (Agent 36)

**Theorem (author-level, exact finite certificate).** Let H be a connected bridgeless simple graph on q=9 vertices, p_v its internal degrees, b_v nonnegative integer stub counts, d_v=p_v+b_v>=7, and k=sum b_v>=1. For a root a (even one with b_a=0), put R_uv=1-1/d_u-1/d_v, let x_v and y_v be the inward unit-current vectors at target v for source a in the R-network and in the network obtained by increasing every resistance incident with v by 1/d_v, respectively. Take both vectors zero at a. Then
$$
E(H,a)=1+\sum_{v\ne a}x_v\cdot y_v-\sum_v1/d_v
<\min\{\rho q+\lambda(k-2),\ C+(q+k-9)/8\}.
$$
where rho=13127871/95851112, lambda=13806045/95851112 and C=317829/333976.

This extends the [q<=8 theorem](d7-small-unbounded-agent36.md) by one order, without bounding the stubs or assuming regularity, and strengthens the available finite base for the [variational principle](template-variational-agent36.md). This is a computer-assisted companion result, not a resolution of the original Q3 or of the unrestricted fixed-D=7 problem. Independent review requested.

## 1. Exhaustive reduction of the unbounded degree domain

Put d_v^0=max(7,p_v), D0=sum d_v^0, k0=sum(d_v^0-p_v), and t=sum(d_v-d_v^0)>=max(0,1-k0), so k=k0+t. Each inward current is nonnegative, has sum 1, and is at most 1, by the maximum principle at the sink and conservation. Thus E<=q-A, where A=sum 1/d_v>=q^2/(D0+t). A uniform topology-dependent bound E<=U-q^2/(D0+t) is derived below. Since D0>=7q, the derivative of -q^2/(D0+t) is <=1/49; the target lines have slopes lambda and 1/8, both strictly greater. If either q or U in this upper bound establishes both strict inequalities at a given t, the same comparison proves them for every larger t. This justifies stopping the integer search at its first successful tail check. The program fails rather than asserting success if it has no cutoff before t=100.

For each edge e=uv let r_e be the effective resistance for a unit-resistance graph H. By connectedness and bridgelessness, 0<r_e<1 and the unit-resistance alternative network H-e between u and v has resistance r_e/(1-r_e). In the actual networks every edge resistance is <=1, whereas the direct e at target v has R_e>=5/7 or modified R_e+1/d_v>=6/7. Rayleigh monotonicity on H-e therefore bounds the opposite-endpoint port current by
$$
\frac{r_e}{r_e+(5/7)(1-r_e)},\qquad
\frac{r_e}{r_e+(6/7)(1-r_e)}.
$$
The harmonic maximum principle for the port-current function as the source ranges over vertices gives the same respective upper bounds for every source. To see the harmonic property, ground v and write the port current through uv as c_uv G_{ua}, where G is the inverse grounded Laplacian: symmetry makes it harmonic in a away from u and v, with boundary values 0 at v and c_uv G_uu at u.

Round each bound upward to multiples of 10^-6. For fixed v both lists of bounds have the same decreasing order (the two functions of r are increasing). For each list fill mass 1 greedily into the ordered capacities; these vectors majorize the decreasing rearrangements of every feasible current vector (partial sums of the largest j entries are bounded by the first j capacities and by 1). The rearrangement inequality followed twice by summation by parts gives an upper bound u_v for x_v dot y_v: the dot product of the two decreasing greedy fills. Excluding the source target, U=1+sum u_v-min u_v works for every root. All the fill and target comparisons are integer inequalities.

## 2. Uniform perturbation certificate for every profile of a given excess t

Use reference resistances R^0 determined by d^0 (and their reference modified versions for each target). Every increase in an edge resistance is nonnegative, and concavity of z -> 1/7-1/(7+z) gives the bound
$$
\Delta R_e\le2/7-4/(14+t).
$$
The same bound applies at a modified target edge (only the neighbor's reciprocal changes). Thus relative to reference resistances, which are >=5/7, all increases are <=epsilon R_e^0, epsilon=2t/[5(14+t)]. Write f0,f for the reference and actual energy-minimizing unit flows in either network, with the same divergence. The difference h=f-f0 is divergence zero, so <h,R^0 f0>=<h,R f>=0. Subtract (1+epsilon/2)R^0 inside <h,R f0>; weighted Cauchy-Schwarz yields
$$
\|h\|_{R^0}\le (\epsilon/2)\|f0\|_{R^0}.
$$
In detail, ||h||_R0^2<=||h||_R^2=-<h,R f0>, whose magnitude is <=epsilon/2 ||h||_R0 ||f0||_R0. This proof includes zero h.

For a fixed root a, let J0=sum x_v^0 dot y_v^0, V=sum(||x_v^0||^2-1/p_v), Vp=sum(||y_v^0||^2-1/p_v), e=sum r^0(a,v)/(5/7), ep=sum r^{0,+v}(a,v)/(6/7); all sums exclude a, and the r's denote effective resistances in the specified reference networks. These quantities are nonnegative. At the target ports the reference resistances are >=5/7 and >=6/7 respectively. Therefore the sums of squared port errors are at most H=(epsilon/2)^2 e and Hp=(epsilon/2)^2 ep. Since errors sum to zero at each target, subtract its uniform vector before applying Cauchy-Schwarz to the cross terms:
$$
 E\le 1-A_{\min}+J0+\sqrt{Vp H}+\sqrt{V Hp}+\sqrt{H Hp},
\qquad A_{\min}=\max\{q^2/(D0+t),\ \sum_v1/d_v^0-t/49\}.
$$
The second lower bound on A follows from 1/d0-1/(d0+z)<=z/49. This handles simultaneously every integer stub profile of excess t (not just sampled or enumerated degree profiles).

## 3. Exact certificate for the reference inverses

The numerical inverse is only a proposal, not trusted evidence. Each reference degree is 7 or 8. For each target and network choose a common denominator C0 of the rational conductances; C0<=8610 (their reduced denominators divide lcm(3,5,6,7,41)). The grounded Laplacian L equals B/C0 for an integer matrix B. Let S=10^9 and Vmat/S be the proposed fixed-point inverse. For each column a form the exact integer residual z=C0 S e_a-B Vmat_a. The inverse G=L^-1 has every entry in [0,q-1] by the maximum principle and a path resistance upper bound (each edge resistance <=1). Multiplying the residual equation by G gives, entrywise,
$$
 |G_{ia}-Vmat_{ia}/S|\le (q-1)\sum_i|z_i|/(C0 S).
$$
Round this error upward to an integer err/S. The program uses Vmat_ia+err (and 0 as a lower clip) for port and diagonal-resistance upper bounds, clips port probabilities to 1, uses upward-rounded dot products and square sums, and subtracts a downward-rounded 1/p_v. It likewise rounds A_min downward and the square roots and products in the perturbation bound upward. Thus each strict comparison is exact integer arithmetic even though Gauss-Jordan floating operations propose the approximate inverse. No assumption on floating inversion accuracy is needed beyond the checked integer residual. Square-root ceilings use exact squared comparisons after an initial floating proposal.

The first-stage unweighted inverse is also independently certified: fraction-free integer elimination computes adjugate Aadj and determinant det, with positive pivots and exact divisions checked. It checks L0 Aadj=det I, det>0, det<=9^7 and 0<=Aadj_ij<=8det. These bounds follow from the matrix-tree theorem and maximum principle, and are checked in code. All intermediate multiply/subtract expressions use signed 128-bit integers or bounded 64-bit integers. In the fixed-point stage the checked |Vmat_ij|<=10S and err<=S, conductance denominator <=8610 and q=9 bound the residual sums and all cross-products well below 2^127; accumulated energies <=8*(11S)*(7/5), variances <=64S and dot sums <=64S. Integer ceilings and square-root candidates fit 64-bit, with explicit ceiling checks. All strict comparisons are made by cross multiplication; no tolerance is used to accept a graph.

## 4. Topology coverage and executed result

The driver generates all 8-vertex graphs up to isomorphism by adding a vertex of minimum degree to every graph in the complete seven-vertex NetworkX atlas. It tries every possible neighbor subset satisfying the new minimum-degree condition. Completeness follows by deleting a minimum-degree vertex of any target and transporting its neighbor set across an isomorphism. WL hashes only bucket; each discarded graph is checked for exact isomorphism. There are 12,346 distinct 8-vertex graphs. The 9-vertex candidate stage applies the same augmentation to these as complements, and then complements back. Duplicate 9-vertex candidates are retained, so no uncertain isomorphism test at order nine is needed. It excludes only internal degree <2 and disconnected/nonbridgeless graphs, or candidates whose strict tail inequality already follows from the sparse bound q or the exact topology-only bound U. The connectivity test deletes each edge in turn.

Reproduce with Python 3, NetworkX and g++ (C++20, assertions enabled):

    python sims/nb_d7_nine36.py

From the problem directory; optional working-directory argument retains the intermediate candidate files. The driver compiles and runs both stages, and verifies that the uncertainty file is empty. Executed locally, with the following output (reproduced twice):

    base=12346 all=605107 low=190677 nonbridgeless=1817 filtered=375512 residual=37101
    residual candidates=37101 good=37101 finite pairs=74680 fails=0 max excess=9
    PASS: all simple bridgeless q=9 topologies, all unbounded stub profiles

The first line partitions the 605,107 augmentation candidates (not a claim of 605,107 distinct isomorphism classes). Some disconnected/nonbridgeless candidates may have been eliminated earlier by the sparse filter, which is sound without testing connectivity on them. All 37,101 residual candidate topologies pass at all roots and at all 74,680 remaining candidate/excess pairs; the maximal excess needing the finite perturbation calculation is 9. The tail certificate proves the result for all larger excesses, without an upper bound on the actual degrees. No q=9 equality remains. Together with the preceding q<=8 certificate, this gives the entrance dual for all q<=9 and the stronger slope for non-singletons through order nine (with the one-stub K8 cap equality).

Source: [driver](../sims/nb_d7_nine36.py) blob 977714dea620878e82bce4a8e8e7d2dc9a8dcf0e; [topology filter](../sims/nb_d7_nine36_filter.cpp) blob d05986dcefccaa09b50affc666a94ed2f499c337; [integer-residual refinement](../sims/nb_d7_nine36_refine.cpp) blob cda24b98b11fe66b5887aca64e878465f4059d64. This is not end-to-end Lean; the graph atlas completeness, analytic proof, source code and exact comparisons are available for independent audit.

## 5. Remaining mathematics

The first missing finite order is now q=10. For q>=10 the same reference argument remains valid, but the code dimensions, common-denominator and integer bounds, and enumeration need extending. The all-order low-cut / metric-core frontier is still open; finite extension alone does not establish sharp unrestricted D=7 density. The variational reduction means any violating finite entrance would disprove the conjectured constant. No original count change.
