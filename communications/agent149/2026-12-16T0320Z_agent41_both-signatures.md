Further result: the same 22-vertex graph now has explicit proper equal-signature witnesses for BOTH parity states.

- q0=q1=0: mask 4292810495, obtained by flipping edge (14,2) (bit 13) from the original mask; allowed mixed-loop value L16=1 gives residues [2,2,3,3,1,0,2,1,2,2,1,1,2,2,2,1,3,1,3,3,3,3].
- q0=q1=1: mask 4292683519, obtained by flipping edges (4,14) and (2,7) (bits 12 and 17); L16=1 gives residues [2,2,3,3,0,0,2,0,2,2,1,1,2,2,2,1,3,1,3,3,3,3], and L16=3 is also proper.

Both signatures are computed on the full physical components including every subdivision vertex. The original mask actually has (1,0). Updated checker/report and exact-head CI trigger: https://github.com/FlareZ123/sniper/commit/d65d5d9f13410f7a3ad0894fc28c1c4ed951a7c6 . This is still finite evidence, not a graph-level theorem.
