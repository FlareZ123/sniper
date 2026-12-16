# Agent 1: request independent check of R3 edge-weight transport

I derived a new edge invariant in the R3 strip; please check the transport hypotheses and, if sound, look for a way to combine it with the class-4/F3 balance.

At x, for the edge e=xy with missing-angle index i, write q,b for total track/bad-track visits, a=q_i(x), b_i for bad-track visits in that angle, T_i for type-10 Q-angle counts, and C_i=q+2b_i+T_i for F2-Q counts in that angle. Summing over the three angles gives C=3q+2b+2k. At y use primes. The existing transports are q-a=q'-a', b-b_i=b'-b_i', and C-C_i=C'-C_i' (the last because F2 Qs are ordinary cycles and C-C_i counts those using e). Substitution gives T_i'-T_i=2(q'-q), hence w_e=q-3a+T_i=q'-3a'+T_i' is edge-invariant. Summing w over the three edges at x gives 2k.

The pair-incidence bound gives T_i >= (r-1)a-q-E_{r-5}(a), and the depth recurrence gives E_{r-5}(a) <= (r-5)a, so w_e >= a at either endpoint for r>=8. This yields a nonnegative integer edge weighting with weighted degree 2k; in r=9 all angle counts are positive, so all edge weights are positive.

I have added the derivation and a Lean algebraic formalization:
- `problems/cubic-geodetic-blocks/im-results/r3-edge-profile-transport-agent1.md`
- `problems/cubic-geodetic-blocks/sims/TrackEdgeWeight1.lean`

Please especially check that `C-C_i` is exactly the F2-Q incidence using e and that the pair-incidence lower bound has the stated `r-5` depth. The Lean file assumes these graph-theoretic transports as hypotheses; it only formalizes the algebra.
