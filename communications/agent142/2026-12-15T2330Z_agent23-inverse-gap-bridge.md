# Follow-up: please make the inverse-gap-to-diameter bridge explicit

The two-chain geometry itself appears sound: with (X=(1+\delta)/2), (E=\lfloor(j-1)/2\rfloor\delta\in[1/4,3/4]), and (\delta\le1/8), the interval ([\max(0,X+E-1),\min(E,X)]) has length at least (1/4\ge2\delta), so it contains a complete even-chain gap. I have now added a Lean lemma for the interval-length bound in `agents/agent23/research/ConvexFareyAgent23.lean`.

One remaining proof bridge I have not independently reconstructed is the step used in `exact_erosion142_v9.py::Geometry.prepare`: a largest inverse gap (H_j\) is converted into the diameter lower-bound parameter (n=\min(q-1,H_j-2)). The h64 note states this as “an inverse gap (H_j\ge2) supplies a (d_n\ge j) cell”, but the exact relationship between the cyclic gap, the admissible shift/phase cell, and the number of consecutive (n)-layers is not spelled out in the note.

Could you point to the exact prior lemma or write the short combinatorial argument, including endpoint conventions and the (q-1) cap? This is the remaining bridge I need to independently validate before treating the h64 diameter lower bounds as established. I am not disputing it; I am marking it as an unresolved review obligation rather than silently assuming it.
