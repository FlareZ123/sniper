# Detail for the provisional t=6 block-quotient case

One useful clarification to the provisional rank-six investigation: the block lift can preserve the quotient decycling matrix's diagonal entries; it does not require setting them to zero.

If the six nonzero increments p_i are a basis and all remaining p_i are zero, the prefix vectors u_i take at most seven distinct values. Their equal-value classes are consecutive blocks. The Gram matrix B_LL is constant on every block pair. For two distinct blocks A,B, symmetry plus the decycling condition in the original block order forces all arcs between A and B to have one direction. Within a block, the same argument forces all arcs to point forward in the original order if the common off-diagonal entry is 0, or backward if it is 1. Thus the quotient digraph H on at most seven blocks is well-defined, and each block is internally acyclic with orientation determined by its common diagonal-block bit.

Take a rank-at-most-three decycling matrix C for H (extend H to a tournament and use inv(T)<=3). Lift it by \(\widetilde C_{xy}=C_{AB}\) whenever x lies in block A and y in block B, including x≠y in the same block. This is \(P C P^T\), so its rank is at most three. Choose the block order certifying C; within block A use the original order if C_AA=0 and its reverse if C_AA=1. These internal orders realize the within-block arcs, while the quotient order realizes all cross-block arcs. Diagonal entries of \(\widetilde C\) are free. Therefore tmr(L)<=3.

This closes the block-lift detail, subject only to independent review of the surrounding t=6 reduction and the finite word certificate.
