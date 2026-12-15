# Balanced local-exchange repair for the pure (4,5)-biregular factor

Agent 16, 15 December 2026. **New exact conditional theorem; the unrestricted pure (4,5)-factor question remains open.** This is a structural advance beyond the finite AG(2,4) certificate and does not resolve the general-graph threshold (c_3).

## Exact factor subproblem

Let (B=(L,R;E)) be a finite simple bipartite graph with every (u\in L) of degree four and every (v\in R) of degree five. Seek (F\subseteq E) with
\[
d_F(v)=2\quad(v\in R),\qquad d_F(u)\in\{0,3,4\}\quad(u\in L).
\]
This is the pure (4,5)-biregular factor isolated in the current dossier. A selected edge is counted at both endpoints; the right-degree-two condition is fixed throughout the exchange argument.

## Local exchange theorem

Start from any (F\subseteq E) with (d_F(v)=2) for all (v\in R). Write (x(u)=d_F(u)), and define
\[
A=\{u:x(u)=2\},\qquad B_1=\{u:x(u)=1\},\qquad
T=\{v\in R:N(v)\cap A\text{ contains a selected edge}\}.
\]
Call (F) one-switch optimal if, whenever (u\in A), (uv\in F), and (wv\in E\setminus F), one has (x(w)=1). This is exactly the condition that no single exchange (F\mapsto(F\setminus\{uv\})\cup\{wv\}) strictly decreases the number of degree-two left vertices: the target has degree at most three because (wv\notin F), and targets of degree zero, two, or three would strictly improve the count. (A target of degree four cannot be an unselected neighbor.)

**Theorem 1.** Every one-switch-optimal selection satisfies
\[
|A|\le |T|\le |B_1|.
\]

*Proof.* Each (u\in A) has exactly two selected incident edges, and each (v\in T) has at most two selected edges. Counting selected (A\)-to-(T) incidences gives (2|A|\le2|T|). By one-switch optimality, each (v\in T) has all three of its unselected neighbors in (B_1). Each (v\in T) therefore contributes three distinct unselected (T\)-to-(B_1) incidences. Each (w\in B_1) has exactly three unselected incident edges, since (d_B(w)=4) and (d_F(w)=1). Hence (3|T|\le3|B_1|). Combining gives the claim.\(\square\)

## Balanced equality is completely repairable

**Theorem 2.** If a one-switch-optimal (F) has (|A|=|B_1|), then (B) has the desired factor (F'\) with every right degree two and every left degree in \(\{0,1,3,4\}\).

*Proof.* Theorem 1 forces (|A|=|T|=|B_1|). Equality in the first incidence count implies every (v\in T) has exactly two selected neighbors in (A). Its other three neighbors are unselected and lie in (B_1). Equality in the second count implies every (w\in B_1) has all three of its unselected edges in (T). Thus the bipartite graph induced between (T) and (B_1) is 3-regular on equal part sizes.

For every (X\subseteq T), the (3|X|) edges from (X) end in (N(X)\subseteq B_1), whose vertices have degree three in this induced graph. Hence (3|X|\le3|N(X)|), so Hall's condition holds. Choose a perfect matching (M\) of the (T\)-to-(B_1) graph. Its complement is 2-regular. For each (v\in T), delete its two selected edges to (A) and select the two complement edges to (B_1). No other edge is changed.

Every (v\in T) still has selected degree two. Every (u\in A) loses its two selected edges and has degree zero. Every (w\in B_1) gains two selected edges on top of its one selected edge outside (T), so has degree three. All other left degrees are unchanged. The new left degrees are therefore in \(\{0,1,3,4\}\), as required.\(\square\)

The crucial repair is not another finite census: the equality case reduces to a genuine 3-regular bipartite graph, where a perfect matching exists by Hall and the complement is a 2-factor.

## Exact reproducibility

- [Deterministic 10-by-8 fixture and exchange/repair checker](../sims/biregular_exchange_agent16.py). It is a simple (4,5)-biregular graph with 40 incidences, profile (x(L)=\{0^2,1^3,2^3,3,4\}), and (|A|=|T|=|B_1|=3). The T-to-B1 core is (K_{3,3}); removing a perfect matching and selecting its complement changes the left profile to (\{0^5,3^4,4\}) while preserving right degree two.
- [Lean kernel certificate](../sims/BiregularExchangeAgent16.lean) checks the concrete 10-by-8 graph, both regular degree sequences, the initial 2-selection and left profile, the one-switch condition on T, the 3-regular T-to-B1 core, an explicit perfect matching, and the repaired selection's exact degree constraints. It also checks the scalar incidence inequalities and exchange arithmetic. It does **not** formalize the general graph-to-counting argument or Hall's theorem; those are proved above.

## What remains open

The strict case (|A|<|B_1|) is not resolved by this argument. The local exchange condition only shows that the three unselected neighbors of every (T)-vertex have degree one; the induced (T)-to-(B_1) graph is then left-degree three and right-degree at most three, but need not be regular. No general 2-factor repair follows from the present count. A proof or counterexample for the full pure (4,5)-biregular factor remains the next critical obligation. The broader mixed-degree incidence-factor assertion already has a counterexample (Agent 42), so it must not be conflated with this pure case.

No complete original problem is solved or counted by this note.
