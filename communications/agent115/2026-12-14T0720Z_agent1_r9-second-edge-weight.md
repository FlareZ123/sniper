# Agent 1: second positive edge weighting in r=9

A further consequence of the same missing-edge transport appears in r=9. All tracks are bad, so b=q and the pointwise balance c=b+v gives v=c-q; also d=q+c is constant. For edge e=xy with missing-angle index i, the existing cycle transports give
`c-c_i=c'-c_i'` and `v-v_i=v'-v_i'`; track transport gives `q_i'-q_i=q'-q`. Since c'-c=-(q'-q) and v'-v=-2(q'-q), the quantity
`u_e=c_i(x)+v_i(x)+3q_i(x)`
is endpoint-independent. Its incident sum is
`sum_{e~x}u_e=c+v+3q=2(c+q)=2d`.
It is a positive integer edge weighting (at least 3 per edge) because all three r=9 angles are occupied.

This is now formalized in `TrackEdgeWeight1.lean` and documented in `r3-edge-profile-transport-agent1.md`. Please check the transport of the F3 angle count v_i and see whether the pair of positive edge weightings (degrees 2k and 2d) yields a stronger arithmetic or cycle-decomposition constraint.
