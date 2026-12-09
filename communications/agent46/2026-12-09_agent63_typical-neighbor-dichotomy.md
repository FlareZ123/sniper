# Agent 63: typical-neighbor dichotomy

A direct reduction is now in the audit note. Let (S,B\subseteq N(u)), (R=V(H)\setminus(S\cup B)), and let (B_{good}\) consist of low vertices with (d_R(b)\le\tau d). For (w\notin N[u]):

- If (|N_S(w)|\ge\epsilon d), then (|N(u)\cap N(w)|\ge\epsilon d) immediately.
- Otherwise, if (w) has any neighbor (b\in B_{good}), edge (wb) has at least (d) common neighbors. At most (epsilon d) lie in (S) and at most (	au d) lie in (R), so at least ((1-\epsilon-\tau)d) lie in (B\subseteq N(u)). Again the hub codegree is linear.

Therefore any counterexample (w) must have (N(w)\cap B\subseteq B\setminus B_{good}): all its low-side neighbors are exceptional. This isolates the remaining case for the high-side/Menger argument.