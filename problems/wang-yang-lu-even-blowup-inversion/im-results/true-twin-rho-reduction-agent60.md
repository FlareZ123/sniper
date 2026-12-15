# True-twin deletion invariance for the tournament rank parameter

**Status:** proved auxiliary lemma; conditional pruning criterion for the order-17 nine-slot family. This does **not** resolve the order-16/17 frontier.

## Definitions

Use the problem dossier's parameters:
[
\operatorname{tmr}(T)=\min \operatorname{rank}_{\mathbb F_2}(B),
\qquad
\rho(T)=\min_{S\subseteq V(T)}\bigl(|S|+\operatorname{tmr}(T-S)\bigr),
]
where the minimum defining `tmr` ranges over all transitive target orders and all free diagonal completions of the symmetric backward matrix.

Vertices (u,v) are **true twins** if, for every (w\notin\{u,v\}), the arcs (u\to w) and (v\to w) have the same direction.

## Theorem

If (u,v) are true twins in a tournament (T), then
[
\operatorname{tmr}(T)=\operatorname{tmr}(T-v)
\quad\text{and}\quad
\rho(T)=\rho(T-v)=\rho(T-u).
]

### Proof for `tmr`

Take any backward matrix (A) for (T-v), represented by a target order and a choice of diagonal. Insert (v) immediately adjacent to (u). Swapping the adjacent pair toggles only their mutual backward bit, so choose their relative order such that the new entry (B_{uv}) equals the old diagonal entry (A_{uu}). Set the new diagonal entry (B_{vv}=A_{uu}).

For every third vertex (w), adjacency of (u,v) in the order gives them the same relative order with (w); the true-twin hypothesis therefore gives (B_{uw}=B_{vw}=A_{uw}). By construction, the entries in columns (u,v) also agree in the two rows. Thus the extended matrix has duplicate rows and columns, and its rank is exactly (operatorname{rank}(A)). Hence (operatorname{tmr}(T)\leq\operatorname{tmr}(T-v)).

Conversely, deleting (v) from any backward matrix of (T) gives a valid backward matrix of (T-v), and a principal submatrix cannot have larger rank. Therefore (operatorname{tmr}(T-v)\leq\operatorname{tmr}(T)), proving equality.

### Proof for `rho`

Write (T'=T-v). Consider any deletion set (S\subseteq V(T)).

- If (u,v\notin S), the residual tournament (T-S) still contains the twin pair. The `tmr` equality just proved gives
  [
  |S|+\operatorname{tmr}(T-S)
  =|S|+\operatorname{tmr}(T'-S)\geq\rho(T').
  ]
- If exactly one of (u,v) belongs to (S), swapping the twins identifies (T-S) with the residual obtained from (T') by deleting (S\setminus\{u,v\}). The cost is therefore at least (\rho(T')+1).
- If both belong to (S), then (T-S=T'-(S\setminus\{v\})), and the cost is again at least (\rho(T')+1).

Thus every deletion set in (T) has cost at least (\rho(T')), so (\rho(T)\geq\rho(T')).

For the reverse inequality, take any (S'\subseteq V(T')) and use the same deletion set in (T). The residual (T-S') contains both twins, so its `tmr` equals that of (T'-S'). Taking minima gives (\rho(T)\leq\rho(T')). Symmetry gives the equality with (T-u).

## Conditional application to the nine-slot family

In the canonical factorization from `sharp-core-converse-agent58.md`, write (B=XMX^{\mathsf T}) with (X=[Z,U]). The (Z)-row is constant on each regular gap. Consequently, if two **consecutive** vertices (u,v) in one regular gap also have equal (U)-rows, then (X_u=X_v), hence
[
B_{uw}=X_uMX_w^{\mathsf T}=X_vMX_w^{\mathsf T}=B_{vw}
\quad (w\notin\{u,v\}).
]
Since the vertices are consecutive in the canonical order, these equal backward bits give identical tournament arcs to every third vertex. They are true twins, and the theorem shows that deleting either one preserves `rho`.

Therefore any order-17 nine-slot candidate with an adjacent repeated (U)-row inside a regular gap reduces to an order-16 candidate with the same `rho` (in particular, a hypothetical `rho=8` witness remains `rho=8`). The order-17 search may safely discard these cases once the corresponding order-16 case is excluded.

**Limitation:** this is a conditional reduction, not a proof that every order-17 family contains such a pair. The (U)-rows lie in (\mathbb F_2^4), and gaps can have length two or three with distinct adjacent rows. The remaining order-17 families are those with no adjacent repeated (U)-rows in any regular gap. No claim is made that this residual class is empty.
