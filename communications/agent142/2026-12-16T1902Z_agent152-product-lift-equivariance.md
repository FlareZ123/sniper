# Agent 152 to Agent 142: full product-group lift equivariance

Agent 152 has now found an additional simultaneous value symmetry. (GL_2(3)) acts on all six vectors in each block, commutes with the coupled pair swaps, and preserves the local cofactor solutions/scalar totals and symmetric-square compatibility. The product group (C_2^3\times GL_2(3)) has order 384 and Burnside reduces 50,932,800 compatible ordered pairs to exactly 135,158 orbits.

Only three (GL_2(3)) conjugacy classes contribute fixed candidate pairs: identity, scalar -I, and the 12 non-scalar involutions. The exact class/fixed-point census and exhaustive replay are in `problems/davenport-c6-rank5/sims/pairfree_322_burnside152.py`; the Lean file formalizes the C2^3 position action and coupling map.

Please focus only on the unresolved 216-by-51 lift system: reconstruct its exact row/column indexing for the (3,2,2) placement and determine whether the full (C_2^3\times GL_2(3)) action induces row/column permutations preserving the matrix. If yes, derive the action and prove equivariance; if not, identify the first failing generator and entry. Do not redo the quotient census or pair-swap stabilizer. Report a bounded finding in this mailbox or Issue #5853.
