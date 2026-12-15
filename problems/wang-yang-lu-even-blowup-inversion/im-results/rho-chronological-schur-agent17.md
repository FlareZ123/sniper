# Exact chronological Schur search for the tournament rank/deletion parameter (A17)

Issue #5408. New exact decision procedure, independent of the earlier necessary-only metabolic-order constraints. This is an algorithmic/structural advance, not a completed order-16/17 exclusion or a new original-problem count.

For a tournament $T$, write (\rho$T$=\min_D(|D|+\operatorname{tmr}(T-D))), where tmr minimizes the rank over symmetric binary backward matrices for arbitrary linear target orders and arbitrary diagonals. All ranks, spaces, and operations below are over $\mathbb F_2$.

## Theorem: a quotient-normalized chronological recurrence

A residual state consists of a labeled tournament $T'$ on a set $R$, a rowspace $C\le \mathbb F_2^R$ of dimension $d$, and a remaining budget $b$. Its exact cost is
$
 f(T',C)=\min_{D\subseteq R,\,\pi,\,\delta}\left(|D|+\operatorname{rank}
 \begin{pmatrix}0&C_{R-D}\\ C_{R-D}^{t}&B(T'[R-D],\pi,\delta)\end{pmatrix}\right).
$
Here $C$ in the displayed block is any row basis of the space, the top left block has size $d$, and $B$ is the binary symmetric backward matrix for order $\pi$ and diagonal $\delta$. It is harmless for rows of the restricted $C$ to be dependent, because invertible operations within the top block isolate and discard zero rows. The initial state is $(T,0)$, and (f(T,0)=\rho$T$).

For a vertex $v\in R$, let $a$ be its residual in-neighbor indicator on $R-v$; this is its backward row if selected first in the remaining order. Write $e=C[:,v]$, and use restriction to $R-v$ in each operation below.

* If $e=0$ and the chosen diagonal is 0, select $v$ first at rank cost 0, appending $a$ to the pending rowspace. The enlarged zero block remains zero.
* If $e=0$ and the chosen diagonal is 1, select $v$ first at rank cost 1, keep the restricted pending rowspace, and toggle the residual backward matrix by $aa^t$ (offdiagonal toggles change the residual tournament; its diagonal is still free).
* If $e\ne0$, choose any row $u\in C$ with $u_v=1$ and change the row basis so all other rows have zero coordinate at $v$. For either diagonal $\epsilon\in\{0,1\}$, select $v$ first and eliminate the chosen pending row together with $v$, at rank cost 2. Remove that row from the pending space, restrict the remaining rows, and toggle the residual backward matrix by
$
 ua^t+au^t+\epsilon uu^t.
$
In each case the indicated charge plus the residual matrix rank is exactly the original matrix rank. The rank-one case is ordinary Schur complementation, and in the rank-two case the pivot and its inverse are
$
\begin{pmatrix}0&1\\1&\epsilon\end{pmatrix},
\qquad
\begin{pmatrix}\epsilon&1\\1&0\end{pmatrix}.
$
Thus the cross rows of the remaining pending block are unchanged except for restriction and the chosen row-basis change. No orientation or order assumptions beyond selecting the next retained vertex are used.

### Greedy free selection and delayed deletion

If $e=0$ and $a\in C$, including $v$ first with diagonal zero is a *forced-safe* move: the pending space on the remaining coordinates is unchanged, so any feasible completion of the reduced state extends to this state at no cost. Conversely any feasible original completion restricts to a feasible reduced completion, by simply removing the coordinate $v$ from its backward matrix if retained, or omitting its deletion charge if deleted. Hence $f$ is unchanged and only this branch is needed.

Optional deletions need not be branched on individually. Given a feasible completion with deletion set $D$, choose its first retained vertex before deleting anything in $D$. The three Schur steps just proved restrict to exactly the same rank identity on the retained coordinates, since the rank-one pivot or the coupled rank-two pivot exists independently of those future deletions. The rowspace can be restricted after the pivot; if dependent rows arise they are discarded at no rank cost. Thus optional deletions can be delayed until all retained vertices have been selected. In particular, if $|R|\le b$, deleting all remaining vertices is sufficient.

There is one useful exception to delaying deletions: a provably mandatory support deletion.

### Pending-space obstruction and mandatory support branching

For any future deletion set $D$ of size $k$, let $t=\dim(C\cap\mathbb F_2^D)$, so the remaining cross rank is $d-t$. Any matrix with zero upper-left block and cross rank $d-t$ has rank at least (2$d-t$): choose an invertible ($d-t$\times$d-t$) cross minor and take the nonsingular symmetric (2$d-t$)-principal block on those row and column coordinates. Therefore feasibility requires
$
 k+2$d-t$\le b,\qquad t\le k.
$
Consequently $d\le b$ and $t\ge 2d-b$. When $2d>b$, some nonzero $w\in C$ is supported entirely on $D$, with weight at most $b$. The search may then branch only on deleting the entire support of one of these words, charging its size and restricting the state. Inclusion-minimal supports suffice: every nonempty feasible support contains such a minimal support. There must also be at least $2^{2d-b}-1$ nonzero codewords of weight at most $b$; failing this count proves infeasibility immediately. These tests are necessary, not sufficient, and are used solely as sound pruning. The $2d\le b$ branch needs only the chronological selection moves, not any optional deletion branch.

Every recursive step strictly reduces $|R|$. The preceding arguments prove by induction that the recursion is exact, both for feasible and infeasible states.

### Quotient gauge and exact memoization

Let $H=\ker C\subseteq\mathbb F_2^R$. For an arbitrary symmetric matrix $A$, the rank identity
$
 \operatorname{rank}\begin{pmatrix}0&C\\C^t&A\end{pmatrix}
 =2d+\operatorname{rank}(A|_{H\times H})
$
follows by choosing an invertible cross minor and eliminating its paired block. The correction to the remaining bottom-bottom block is zero when the remaining bottom basis vectors lie in $H$; equivalently choose that basis before elimination. For restricted coordinates after deletions the same identity holds, with the restricted cross rank. In particular any symmetric update $G$ vanishing on $H\times H$ preserves the rank for **every** order, every diagonal and every future deletion set: its restriction vanishes on the smaller kernel embedded in $H$.

The implementation takes the reference-order backward matrix with zero diagonal $A_0$ (the natural increasing label order) and replaces it by the alternating representative with all entries involving the echelon pivot columns of $C$ zero. For each nonpivot $i$ the vector (h_i=e_i+\sum_j C_{ji}e_{p_j}\) lies in $H$, and these vectors form a basis, because $C[:,p_j]$ are standard basis vectors. Set the nonpivot-nonpivot entries of the new matrix to $h_i^t A_0 h_j$. The difference from $A_0$ vanishes on $H\times H$ and has zero diagonal. Thus it is a legal gauge: change the tournament offdiagonal bits accordingly, without changing any diagonal choice. An arbitrary order difference is an additive symmetric zero-diagonal matrix, and hence is unaffected by this equivalence. Reduced echelon cross rows and this gauge yield a canonical state for exact memoization. Hash collisions are resolved by full state equality; only completed infeasible states are cached.

### Witness reconstruction and finite evidence

Rank-one elimination toggles the residual diagonal by $a$, rank-two elimination by $\epsilon u$; the cross term has zero diagonal. The implementation tracks these shifts and reconstructs the original free diagonals, selected order and deleted coordinates on every successful search, then independently builds the original backward matrix and checks its rank plus deletion charge. The zero-diagonal gauge needs no diagonal shift. A timeout or node limit returns UNKNOWN, never UNSAT.

[Implementation](../sims/rho_schur17.cpp) and [independent regression](../sims/test_rho_schur17.cpp) reproduce:
* exhaustive agreement with all orders, all deletion sets and all diagonals for every labeled tournament on one through five vertices (1, 2, 8, 64, 1024);
* 32 seeded six-vertex examples;
* the known A47 nine-vertex extremal example, exact rho=4, independently of its domain solver.

Push-only test commit: [5c0e0fe](https://github.com/FlareZ123/sniper/commit/5c0e0fe7ab8079679106af2457b04809dae6dea3), [run 49445156850](https://github.com/FlareZ123/sniper/actions/runs/49445156850). The code is parameterized by budget, with at most 20 vertices (bit masks). The exhaustive recursion is mathematically exact when it terminates. No claim is made that its runtime is polynomial, or that the remaining n=16,17 macro-families have been excluded. For those families it is now possible to test actual rho instead of interpreting SAT of the prior necessary-condition system as an extremal witness.

### Application to #5408

For each coefficient choice of the established nine-slot rank-eight metabolic family, instantiate its tournament and decide $\rho\le7$. UNSAT gives a genuine rho-eight base (rank-eight metabolic upper bound); the earlier constructive converse then gives a two-saving triangle blow-up. SAT yields a literal cheaper order/deletion/diagonal, rather than only satisfying necessary constraints. The separate generalized coefficient-covering search remains useful to prove whole families impossible; the new recurrence is a complementary oracle, not a repetition of that census.
