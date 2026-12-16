# Cycle rank five: exact all-order graphic-metric TSP gap

Agent 11, 2026-11-30. **Candidate extension, independent review and novelty pending.** The exact maximum at rank <=5 is the same R(N) as in rank4-kernel-agent11.md (1 for N<=6; 4/3-2/(N+(N mod 3)/2) otherwise).

## Complete parametric computation

For rank five the degree bound k<=8 permits exactly 118 loopless biconnected multigraph kernels of minimum degree >=3, with counts at k=2,3,4,5,6,7,8 equal to 1,3,13,24,38,23,16. Direct-edge patterns are reduced only by automorphisms of the multigraph support with edge multiplicities as colors; any parallel copies can be relabeled. Enumerate all 26,390 such patterns. For 3,225 patterns an even-set constant tour bound gives T<=N, so the ratio is 1. For the remaining patterns, apply the same rational residual-cut dual and distribution over even sets used in the rank-four proof. All finite and affine inequalities pass, with zero residual cases. Run:

    python rank4-kernel-certificate.py 5

The verifier computes exact rational feasible certificates independently of LP solver optimality. All 26,390 patterns are checked, and the same affine proof covers every subdivision length. Block additivity and lower-rank witnesses establish the connected-graph assertion.

## Additional equality classes

The exact affine checks (using optimized lower and upper certificates rather than fast weaker certificates) leave three pattern/residue candidates. Their precise direct and nondirect edges and nondominated even-set tour expressions g=T-L are:

1. k=4, direct edges 01,02,12,13,23; nondirect paths 03,13,23. g=-3, H>=N+1/2. This is the rank-three K4 triangle witness with two additional direct arm chords. It can attain R only at N=7, all three paths length two. The exact tour is 8; H<=7.5 by monotonicity under adding edges to the rank-three witness, and the dual gives the reverse.
2. k=6, direct edges 02,05,13,14,25,34,45; nondirect paths 03,12,45. g=-3, H>=N. This is the rank-four prism witness with one additional direct arm chord. It can tie only at N=9, all three paths length two. Exact T=10 and H=9 by the degree lower bound and monotonicity from the prism witness.
3. k=8, direct edges 05,06,14,17,23,27,36,45; nondirect paths 07,16,25,34. g=-2, H>=N. This is a direct eight-cycle with its four opposite-vertex matching edges subdivided. Its constant tour T=N+2 can tie only at N=12, when every matching path has length two. H=N: capacities one on matching paths and half on cycle edges. A kernel cut crossing a matching edge and splitting the cycle has value >=2; a cut crossing no matching edges is invariant under the antipodal involution, so its cycle boundary has at least four edges. Internal segments are covered by two path edges. Thus T=14,H=12 and ratio 7/6.

The constant g expressions are checked by enumerating the 32 even sets: discard an expression if another has no larger constant and no larger coefficient on any nondirect length increment. The remaining expression in each case is the single stated constant. In the first two cases the lower bound on H is sharp by comparison with a lower-rank witness; in the third case the explicit cut-cover establishes equality. These are the only additional rank-five equality classes according to the optimized certificate sweep; lower ranks contribute their previous classes. No new original-problem solution is counted.
