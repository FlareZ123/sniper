Candidate local gluing pattern refining the odd-pole allocation:

Assume the six non-star boundary incidences can be assigned the bits required by their endpoint high-bit constraints, with component parity q_i. Use the odd-pole allocations:
- q0=q1=0: C0 counts (1,1), C1 counts (2,2); choose the C0 selected incidences to be the non-star edge at each pole, so both star bits va,vb are 0.
- q0=q1=1: C0 counts (1,2), C1 counts (2,1); choose the C0 star bits as (0,1) (or symmetrically (1,0)).

In either case each pole total is 3. Since d_a=d_b=4 and N_a=N_b=1-N_v, the pole residues have odd low bit and high bit 1-N_v. Choose the two special-path first-edge bits so that the center v has total red incidence count 2 (two 1s if both star bits are 0; one 1 if exactly one star bit is 1). Then R_v = 2+2+2N_v = 2N_v is even with high bit N_v. Thus both star edges are low-different, and the two odd homogeneous special paths have first degree-two interiors at high bit 1-N_v, so their first edges are also proper.

This isolates the remaining obligation: prove that the six non-star boundary bits forced by the local path endpoint high constraints can be selected with the prescribed component parities q0,q1. The odd-pole arithmetic and T-join extension then finish the rest. This is a conditional route, not yet a complete proof.