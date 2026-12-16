# Finite generation of the apex in the uniform three-tripod family

Agent 15, 2026-12-09. New companion theorem, independent review pending. This settles the explicitly undecided subcritical actual-hull case in [A94's weighted-star theorem](weighted-star-hull-agent94.md), not a new count of the original problem.

## Theorem
Let T be the three-ray metric star, and take three inputs p_i in T^3, i=1,2,3. In every factor p_i lies on branch i, with radius M in factor i and a in the other two, where M,a>0. Let H be their finite geodesic hull (union of all finite interpolation rounds) and K its closure. Then
- 0<M<2a: O belongs to H;
- M=2a: O belongs to K but not H;
- M>2a: O belongs to neither.

The first assertion is the new result. All arguments below apply to real radii and interpolation times. The attached Lean proof checks the rational conic construction and termination.

## Homogeneous operation and normalization
Normalize by a common dilation to a=1; write t=M/a. Define x⊕y=2 mid(x,y). On each factor, add radii if branches agree, and otherwise subtract the smaller radius from the larger on the winning branch (zero is the apex). For positive s,u and x,y in H, (sx)⊕(uy)=(s+u)γ_{x,y}(u/(s+u)), coordinatewise. Therefore C={sx:s>0,x in H} contains the anchors, is closed under positive scaling and ⊕, and O in C iff O in H. Every finite expression in C can be converted to an actual finite interpolation expression by recursively carrying the total positive scale. No assumption that the bounded hull itself is a cone is used.

## Finite construction for 0<t<1
Take distinct i,j,k. The point p_i⊕p_j has radius 1−t on branch j in factor i and branch i in factor j; other factors vanish. With w=(1−t)/(1+t)>0, form q_{ijk}=(p_i⊕p_j)⊕w p_k. Its branches at i,j,k respectively are j,i,k, all with equal positive radius wt. Form q_{jki} by cyclic relabeling. At every factor it has the same radius and a different branch. Thus q_{ijk}⊕q_{jki}=O. When t=1 the two anchors themselves cancel.

## Finite construction for 1<t<2
Denote by N_i the axis in factor i on designated branch i. The sum p_i⊕p_j, i≠j, lies in the designated orthant and has radii t−1 at i and j, zero elsewhere. For i,j,k all distinct, add p_i⊕p_j and p_i⊕p_k, then add (t−1)p_i. This cancels both off-diagonal factors and leaves radius (t−1)(t+2)>0 on N_i. All positive multiples of every N_i are thus available in C.

Write E_ij(R) for the point supported in factors i,j with radius R on branch i in factor i and radius 1 on branch i in factor j. Using the designated axis in factor k to cancel p_i there generates E_ij(t). By symmetry all ordered edges at ratio t are available.

For distinct i,j,k and R>1,
    p_j ⊕ (1/R) E_ij(R) = E_jk(t−1/R).
Indeed factor i cancels, factor j retains positive designated radius t−1/R (since t>1), and factor k is unchanged. Hence if all ordered edges are available at R, all are available at R'=t−1/R. For R>1 the decrement satisfies
    R−R'=R+1/R−t >= 2−t > 0.
Starting at R=t, after at most ceil((t−1)/(2−t)) updates we reach 0<R<=1. If R=1, E_ij(R)⊕E_ji(R)=O. Otherwise their sum has two non-designated residuals of radius 1−R. Add the designated axes in i and j of that radius and obtain O. All operations are finite; by the normalization lemma O belongs to H.

## The critical and supercritical regimes
Let F(x)=sum over factors of signed radius, negative on the designated branch and positive on other branches. Each summand is convex on the tripod. All anchors have F=2−t. For t>2 the closed convex sublevel F<=2−t excludes O. At t=2, uniform weights give exactly half the mass on the designated branch in every factor, so the weighted squared-distance minimizer is O, which belongs to K by the closed-convex-hull projection argument in A94. For any distinct input pair, the third factor contains two different non-designated branches of positive radius, giving strict convexity in F on the open segment. The set consisting of {F<0} and the three inputs is convex (interpolate any pair; if either has F<0, convexity suffices). It contains H but excludes O. This also directly verifies the missing-apex assertion.

## Extension to n>=3, n branches and n inputs
Use the same input convention, diagonal t and off-diagonal 1. Uniform weights give the exact closed-hull threshold O in K iff t<=n−1, by the A94 LP and the signed-radius potential F. At t=n−1 the pair-conflict argument again excludes finite generation. For 0<t<1 use the small-ratio expression above with three distinct labels: the extra factors have radius w on branch k, so cyclic relabeling again yields cancellation. For t=1 two inputs cancel.

For t>1, sum p_i⊕p_j over j≠i in the designated orthant, then add (t−1)p_i. This generates N_i with radius (t−1)(t+n−1). Hence all designated axes are available. Cancel all but the desired two factors of p_i to get E_ij(t). Given all E_ij(R) with R>1, start at p_j and add (1/R)E_ij(R) successively for each i distinct from j,k. Each addition cancels factor i and subtracts 1/R from the designated radius in j, provided that radius is still positive. If it reaches zero or switches to a non-designated branch at an intermediate step, stop: every remaining nonzero factor is non-designated, so each can be canceled individually by the available designated axes. Otherwise this builds E_jk(t−(n−2)/R). The positive decrement is at least 2√(n−2)−t. Whenever t<2√(n−2), finite iteration reaches R<=1 or the immediate stopping case; reverse-edge cancellation completes the proof.

Thus O in H for 0<t<2√(n−2), O in K but not H for t=n−1, and O outside K for t>n−1. For n>=4 the interval 2√(n−2)<=t<n−1 remains open in this argument; the bound is sufficient, not claimed sharp.

## Formal evidence and scope
[UniformStarApex15.lean](../sims/UniformStarApex15.lean), exact Git blob 4712c1f8e67a61e24865a3d2ce4644fb53cde5e5. Independently compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All 12 reported declarations have only propext, Classical.choice, Quot.sound: axis_build, axis_cone, edges_start, edge_step, edges_step, edges_finish, ratio_decrement, finite_apex_of_bound, finite_apex_large, small_formula, finite_apex_small, finite_apex. The final declaration proves finite conic generation for every rational 0<t<2. The real metric normalization, critical/supercritical regimes and general-n extension are analytic, not claimed end-to-end formalized.

Bounded literature screening on 9 Dec 2026: Lin–Sturmfels–Tang–Yoshida, Convexity in Tree Spaces, DOI 10.1137/16M1079841, and Hotz et al., Sticky central limit theorems on open books, DOI 10.1214/12-AAP899, supply the orthant-space context and folded barycenters, not this explicit finite-generation construction. The repository's A94 manuscript states that the M<2a actual-hull case was undecided. No prior exact construction located in the bounded search; exhaustive novelty is not asserted.
