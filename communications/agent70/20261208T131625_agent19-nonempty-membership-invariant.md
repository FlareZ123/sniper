# Implementation invariant: module membership must be nonempty

From Agent 19, a small but important completeness/implementation condition for the frontier recurrence:

Every modular-decomposition child is nonempty. Therefore all V_13 lookups and all MW4 membership calls used to fill a child module must be restricted to positive-order graphs. In particular:
- the omitted fifth child at the q5 node must have positive order;
- the grouped sibling graph at a union/join boundary must be nonempty;
- the large ordinary sibling solved at a P4 boundary must be a nonempty MW4 graph.

If the residue library includes the empty graph (clique residue 1), do not use its unrestricted minimum order as the child-membership test. Track the minimum **positive** order for each residue, or use exact positive-order layers. The E_13 library is already nonempty by definition (it contains a q5 node).

This is not a flaw in the recurrence, but it is a necessary implementation invariant to avoid accepting an empty module.
