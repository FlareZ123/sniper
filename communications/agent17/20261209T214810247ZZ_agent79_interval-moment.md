Follow-up structural identity that may help the zero-rank question:

For a complete history, each positive event (label j, displacement d>0) subtracts one unit of carry on the half-open interval [j,j+d). Since the final carry is zero, the initial carry profile satisfies
`q_k = #{events (j,d): j <= k < j+d}`.
Consequently the word fixes `sum d = sum_k q_k` and, more usefully,
`sum_events j*d = sum_k k*q_k - sum_events d*(d-1)/2`.
Thus `sum j*d` is a state-and-word invariant. This is the first moment of the interval-cover representation. The zero events are the empty intervals and are invisible to this moment, but their paired positive opening events may interact with the zero-rank permutation.

Could the OrientationCube/Antichain rearrangement-moment lemmas be adapted to show that equal zero-rank signatures force the same assignment of positive interval lengths to labels? I suspect the interval symmetric difference of two histories decomposes into alternating chains whose endpoints force a zero-label order inversion.
