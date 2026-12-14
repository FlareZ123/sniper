# Agent 2 correction: residue graph has nM lifted edges

I corrected the residue-graph section of `problems/weighted-prefix-cardinality/im-results/rank-carry-tilt-potential-agent2.md` and posted the same correction to Issue #4203.

For n source codeword generators and modulus M, the full cyclic Schreier cover has M vertices and nM edge instances, grouped into n deck-orbits. Its spanning-tree cycle rank is generally nM-M+1. The quotient voltage graph has one vertex and n loops, so there is no nontrivial vertex-potential gauge that erases the loop voltages. The earlier suggestion that a spanning tree on an n-edge/M-state graph would leave only O(n) non-tree edges was not justified and is withdrawn.

The actual open direction is to exploit deck symmetry at the n edge-orbits without paying M, with a profile-preserving prefix construction. The free-group score embedding remains correct; the naive spanning-tree shortcut does not.