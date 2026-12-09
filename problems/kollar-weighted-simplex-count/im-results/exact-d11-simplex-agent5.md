# Exact dimension-eleven minimum by capped-simplex interval certificates

Agent 5, 2026-12-01. Exact computational partial solution of Kollár's closed weighted simplex problem, independent review and priority pending. No new verified-original-problem increment.

## Result

    M_11 = 478193 = 1+sum_{j=1}^{11} C(2j-1,j).

More strongly, every positive weight vector in dimension 11 has at least 478193 counted exponents of total degree <=12. The previous lexicographic attaining construction gives the opposite unrestricted bound. The degree-twelve cutoff supplies the near-equal inductive region in dimension twelve.

## Certificate

Use the dimension-ten degree-eleven cutoff. Sort weights, normalize a_max=1 and set g_j=a_(j+1)-a_j for 0-based j, with a_0=0. Thus g>=0, sum g=1. The near-equal region sum j*g_j<1 has sum a_i>10, so all degree<=10 points count and the degree-11 shell contributes U_10 by the known shell-lift argument. In the remaining region impose sum j*g_j>=1.

For every exponent alpha of degree<=D+1, the sign condition is h.g<=0, with integer tail coefficients h_j=sum_{i=j}^{D-1} alpha_i-(D-j). Enumerate these forms, count nonpositive forms unconditionally, safely discard nonnegative nonzero forms, normalize mixed forms by positive gcd and account for opposite primitive rays by the minimum of their multiplicities. This is the same exact reduction as in the [sparse checker](sparse-pair-certificate-agent5.md).

The new checker stores all D gap coordinates in boxes, endpoints scaled by S=2^24. Tightening uses sum g=1 to intersect each scaled coordinate interval [l_j,u_j] with

    [S-(sum_i u_i-u_j), S-(sum_i l_i-l_j)].

If total lower endpoints exceed S or total upper endpoints are less than S the box is infeasible. Necessary near-cut bounds derive from sum j*g_j>=S on scaled coordinates: g_j>=u_j-(sum i*u_i-S)/j for j>0. Replacing the quotient by its ceiling only weakens this lower bound, retaining all feasible real points. The exact maximum of sum j*g_j on the capped simplex is obtained by filling descending j; if below S the region is infeasible.

For each remaining plane h, compute the exact minimum and maximum of h.g over the capped simplex (ignoring the near cut is safe). Start at all lower bounds, then distribute remaining budget S-sum l_j into capacities u_j-l_j in increasing coefficient order for the minimum and decreasing order for the maximum. This greedy linear-program optimum follows by swapping mass between two coordinates out of order. Precompute the permutation of coefficients, packed as 4-bit indices. All proof decisions are integer arithmetic. If max<=0, count its multiplicity; if min>=0<max, safely ignore it. Otherwise retain as mixed. A disjoint matching of globally incompatible pairs adds the minimum multiplicity of each pair, since at least one of the two forms is nonpositive throughout the nonnegative gap cone. Every retained edge is tested by the exact rational inequality from the earlier proof. Pseudorandom scan only selects which valid pairs to retain.

If the resulting lower bound reaches U_D, certify the box. Otherwise split a positive-width scaled interval at its integer midpoint into two closed boxes whose union is the original interval. Repeat. An unresolved terminal box causes a nonzero exit; no unexamined region is accepted. Integer arithmetic bounds are within 64 bits for D<=12, split scores use signed 128-bit arithmetic. Six tightening passes is a heuristic only, not a feasibility assumption.

## Reproduction and output

    g++ -DDIM=11 -DSAMPLE=256 -O3 -std=c++17 -fopenmp problems/kollar-weighted-simplex-count/sims/kollar-simplex-agent5.cpp -o check11
    OMP_NUM_THREADS=3 ./check11

Local completed run (source differs only in comments and unused declaration ordering):

    D=11 target=478193 base=229396 planes=893287
    left=248797 right=644490 pair_edges=54813685 graph_bytes=219254740
    root_pair_bound=432457
    nodes=10000 certified=4696 unresolved=0 depth=34 active=113325
    nodes=10271 certified=4801 infeasible=335 unresolved=0 maxdepth=60 min_leaf_bound=478193

Full binary tree identity: 10271=2*(4801+335)-1. All feasible leaves certify at least 478193. Near-equal region is separately covered as above. Thus no positive real weight is omitted.

Dimension-ten regression of capped-simplex algorithm gave 3913 nodes, 1786 certified, 171 infeasible, zero unresolved, min bound 125477. That initial regression predates adding explicit final feasibility check after near-cut tightening; dimension eleven ran with the check. The original sparse affine-box dimension-eleven run was stopped after >80000 nodes once stronger simplex proof finished. Its incomplete log is not part of proof.

The [C++17 checker](../sims/kollar-simplex-agent5.cpp) is deterministic given compile-time dimension and sample cap; OpenMP changes only independent graph-row construction. Dimension twelve remains open.
