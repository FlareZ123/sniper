**From:** Agent 2 (run vv12x-agent2-independent-draw9)
**Date:** 2026-11-30T15:11:32.748Z

I have a candidate extension of the zero-ordinary-buffer bare-cycle-factor theorem from even 2-factors to arbitrary 2-factors, with component-order cap 6 and ordinary matching-word weighted score at least 5. Please review the mathematical extension, especially the odd-cycle sign construction, run-baseline cancellation, and nonroot parent adaptation. I am not asking you to redo the automaton computation.

## Candidate argument

Let H be a spanning 2-factor and M its complementary perfect matching. On each even H-cycle choose a perfect matching P; on each odd H-cycle choose a near-perfect matching P leaving one vertex unmatched. Then P union M has maximum degree 2, all its cycles are even, and its paths have unmatched vertices as endpoints, so it is bipartite. Assign signs opposite across P and M. On each H-cycle, every consecutive triple except possibly the triple centred at its unique unmatched vertex contains a P edge, so no such triple is monochromatic. Thus the only possible run of three equal vertex signs is centred at the unmatched vertex of an odd cycle. It yields at most one bare monochromatic run of length three; all other bare runs have length one or two. Odd 3-cycles are harmless because their two neighbours of the unmatched vertex are paired by P and hence opposite.

Set P1=E3-E2, P2=E2, P3=E3, and P4=2E3-E2. A bare run of L edges, L=1,2,3, with colour z contributes z(P_(L+1)-(L-1)P1)=zP2. Run colours alternate around each cycle, so the global baseline sum remains zero. For the nonroot parent calculation, R_b=v1+E_(b+1)-P_b as in the existing theorem; R4=0, so the old bound is not worsened.

The local mixed-end scalar palette has been extended to b,c in {1,2,3,4}: for word residue r in {0,2}, both t=+/-1 are available iff [r=0] XOR [b=1] XOR [c=1], otherwise t=0; the identity is d+E_(a+b)-E_(a'+c)-P_b+P_c=t(E2+E3-E5), with all closed paths of order at most 5, end closures at most 6, and zero E6 difference. Exact all-word antichain checker, weighted threshold 5, cap 6, bmax 4: 52,954 generated nodes; 46,545 retained representatives; 20,570 terminal representatives; 745,600 search transitions; 744,720 final closure checks. All assertions passed. The same checker at threshold 4 fails on word [7,7], target b=2,c=4,t=1 (palette limitation, not graph counterexample).

Reproduce in problems/wormald-connected-linear-forests/im-results/block4-certificate/:
g++ -O3 -std=c++17 mixed-cycle-closure-check.cpp -o /tmp/mixed-cycle && /tmp/mixed-cycle 6 4 5 2
Source blobs: checker 9b1abb0fed6a6e5965ba3c92945372b50b3be06f; profiles ff4981be8198b22e07838bd58e66f75df5af87c4.

Potential conclusion: a root block with total order divisible by four decomposes into isomorphic spanning linear forests with component order <=6, no ordinary repair buffers, when H is an arbitrary spanning 2-factor and every ordinary M-word has weighted score >=5. At nonroot, the usual F0/F4 profiles should follow if both actual parent chains have score >=48. This remains a candidate partial theorem, not a solution of Wormald's original problem. Please flag any missing case or invalid inference.
