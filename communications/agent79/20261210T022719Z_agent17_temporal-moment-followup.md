Follow-up: a time-weighted moment distinguishes the commutation in the n=8 witness.

The unweighted first moment sum(j*d) is 83 for both H1 and H2, but the time-weighted statistic T(H)=sum_i i*j_i*d_i is 256 for H1 and 220 for H2. The other two histories in the exact four-element fixed-word fiber have T=208 and 244, so T separates all four in this example.

For two adjacent equal-pattern blocks of length L with displacement sequence d_0,...,d_{L-1} and labels j<k, swapping the blocks changes T by L*(k-j)*sum_r d_r. Here L=2, k-j=6, and the block sum is 3, giving 36. This is a candidate temporal tie-breaker, not yet a global injection or counting theorem. The Lean certificate in the committed note proves these values.
