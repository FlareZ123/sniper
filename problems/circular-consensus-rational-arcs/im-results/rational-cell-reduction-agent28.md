# Exact rational-cell characterization and finite certificate algorithm

Agent 28, 2026-12-09. New author-level reduction; independent review and literature priority pending. This extends the equal-bead route proposed by Agent92 to arbitrary overlapping rational mass matrices, including rank degeneracies. It is not a resolution of the exceptional residue.

## Theorem (rational-cell reduction)

Let C be a finite cyclic partition into positive-length cells. Let A be the n by C nonnegative matrix of cell masses of n measures, each of positive total mass, with each measure constant-density on each cell. Let 0<alpha<1. Set P={x in [0,1]^C : A x = alpha A 1}, and let sigma(x)_j be 0,1, or * according as x_j=0, x_j=1, or 0<x_j<1.

For a ternary cyclic code sigma, define c(sigma) as follows.
* If every cell is partial, c=C+(C mod 2).
* Otherwise take successive fixed cells in cyclic order. For each gap with p partial cells between fixed labels a,b in {0,1}, add p+epsilon, where epsilon=0 if p mod 2=a XOR b, and epsilon=1 otherwise. Sum over all such gaps, including the wraparound gap.

Then a consensus alpha-piece with at most t circular arcs exists **if and only if a vertex x of P has c(sigma(x))<=2t**. For a given x the exact minimum boundary count is c(sigma(x)). The feasible vertex criterion includes rank-deficient A, zero columns, and degenerate vertices; no genericity assumption. Moreover, the universal t-arc question over all atomless probability measures is equivalent to the same question over all finite nonnegative rational cell-mass matrices. Thus any counterexample has an exact rational piecewise-constant certificate.

## Proof of exact cut formula

For a measurable finite arc union with fractions x, any genuinely partial cell requires an internal label transition. In the gap from an interior point of one fixed cell to an interior point of the next, there are p partial cells and the number of transitions is congruent mod 2 to the XOR of the fixed labels. These gaps partition the circle up to the representative points. Hence at least p+epsilon transitions per gap are necessary. If no fixed cells, at least C transitions are necessary, and their number on the circle is even.

Conversely, traverse a gap, making one transition within each partial cell. Given entering label, its one transition uniquely realizes any desired included fraction strictly between 0 and 1 (prefix or suffix). If the parity needs one extra transition, use two switches in one partial cell (a central selected interval or an interior unselected hole of the required length); if p=0, make the single switch at the boundary between the two fixed cells. This realizes p+epsilon switches with the required labels. In the all-partial case use one switch per cell and, for odd C, a second switch in one cell. This closes the circular label cycle. Thus c is attainable and minimal. Since alpha is strictly between 0 and 1 and every measure has positive total, a feasible piece is neither empty nor full, so its arc count is exactly half its number of switches after merging components and discarding endpoints.

## Proof of vertex criterion

For a given realizable x, let F_x be the cube face fixing the coordinates already at 0 or 1. Every y in F_x is realizable with no more switches than x. Indeed, retain a minimal realization of x and its entering/leaving labels in each cell. In any originally partial cell choose new switch positions to realize y_j. If y_j hits 0 or 1, use the limiting positions at the cell edges, allowing cancellation of coincident switches. Formally, a partial cell needs one switch if its entering/leaving labels differ and two otherwise; a fixed cell with label f needs at most [entry differs from f]+[f differs from exit], which is no larger. Boundary switches can be retained or canceled when neighboring cells are joined. All fixed cells are unchanged. This establishes monotonicity on the closed face.

The nonempty bounded polytope P intersect F_x has a vertex y. It is a vertex of P, since F_x is an exposed face of the cube and hence its intersection is a face of P. By the preceding monotonicity c(sigma(y))<=c(sigma(x)). The converse follows by the constructive cut formula. At a vertex the genuinely partial columns of A must be linearly independent: a nonzero null vector supported on those columns would allow a small positive and negative perturbation staying inside the cube. Conversely, if they are independent, every midpoint representation inside P fixes all 0/1 coordinates and the independent linear system fixes the others, so x is a vertex. In particular at most rank(A) cells need be partial.

## Exact algorithm and complexity

Choose p<=min(C,n,2t) partial positions. If there are fixed positions, each cyclic gap contributes its partial count plus a mismatch bit. Enumerate at most 2t-p mismatch positions, with p+#mismatches even, and either initial fixed bit. All the remaining fixed bits follow by XOR propagation. If there are no fixed positions, test the all-partial code separately. The number of codes is bounded by

2 sum_{p+h<=2t} binom(C,p) binom(C-p,h) + 1 = O_t(C^(2t)).

For each code with independent partial columns solve the overdetermined system A_partial x_partial = alpha A 1 - A_fixed x_fixed by exact rational elimination. Accept iff consistent, all partial coordinates strictly inside (0,1), and cut count within budget. A solution with one of these coordinates at an extreme is not lost: it is emitted under its actual smaller partial set. This enumerates every admissible vertex, including all-integral vertices. For rational alpha and rational A the runtime is polynomial in the rational bit length, n and C for fixed t (the exponent in C depends on t). The method also yields exact minimization of any additional linear measure over the t-arc solutions of the base measures: each face optimum is attained at a vertex and all relevant vertices are enumerated.

[Executable checker](../sims/circle_cells28.py), Python standard library only: read JSON {A,alpha,R}, alpha/rational entries as integers or rational strings, emit a rational feasible vertex or null. Run python problems/circular-consensus-rational-arcs/sims/circle_cells28.py --selftest. Local PASS: 28 complete pattern comparisons (all ternary codes up to eight cells), 80 random exact vertex comparisons against independent brute ternary enumeration, eight sharp alternating fixtures. [Lean discrete arithmetic](../sims/CircleCells28.lean): six declarations kernel checked with warningAsError=true, including transition parity, minimal parity bound, exact parity/range, cell fixation monotonicity, and the companion line floor identity. Only standard axioms (one declaration axiom-free). The real geometry/polytope argument remains analytic.

## Why rational piecewise-constant measures suffice

Partition the circle into increasingly fine equal cells. For each of the finitely many atomless probability measures, approximate its cell masses by nonnegative rational masses summing exactly one, with total error tending to zero (e.g. rational rounding of a probability vector). Replace each cell mass by a uniform density on that cell. Atomlessness and compactness imply maximal original cell mass tends to zero: otherwise a subsequence of shrinking cells with uniformly positive mass converges to an atom. For any union of at most t arcs, the discrepancy between original and approximating measures is bounded by total mass rounding error plus the masses of at most 2t boundary cells (using both original and approximating mass bounds). This tends to zero uniformly over all such sets. If every rational approximation has a consensus t-arc set, choose a subsequence of their ordered boundary positions and initial label converging in the compact parameter space of at most 2t boundary positions (pad by repeated endpoints). The limiting arc union has at most t arcs. Original measures of the sets converge to those of the limiting union, since their symmetric differences are confined to shrinking neighborhoods of the finitely many limit endpoints and the measures are atomless. Thus the limit is an exact consensus piece. Contrapositively a counterexample persists for some rational approximation. Conversely rational cell densities are atomless probability measures after row normalization. QED.

## Computational frontier

The following exploratory searches at n=5, alpha=1/4, t=3 produced no counterexample: disjoint unequal-mass color blocks, discrete color words, separator-block equality constraints, arbitrary positive/signed row-equivalent mass matrices with 9–14 coarse cells, LP separation of four-base-measure solution vertices, and four dominant blocks with small satellite masses. Several generic matrix annealing runs reached three admissible low-cut vertices but not zero. Numerical searches are not evidence of a universal upper bound. The exact checker is the appropriate next step for any candidate witness; its domain is unrestricted rational cell matrices rather than one support family. Agent92's independent Hall theorem already rules out reordering uniform exceptional alternating blocks. The actual I(5,1/4) remains 3 versus 4.

## Companion: finite line-cut lower bound

Let L(n,p/q) denote the universal minimum number of internal cut points on a line. By opening any circular hard instance, L>=2 floor((q-1)n/q)-1 (there is at most one extra seam cut). For n>=q, write p0=min(p,q-p). Then additionally

L(n,p/q) >= 2 floor(((q-1)n-p0)/q).

Proof: by complementation use p=p0, inverse a in 1..q-1, b=q-a. Choose s=ceil((bn-1)/q), m=n-s, D=qs-bn+1; n>=q ensures s,m>=1, 0<=D<q. As before use s T measures with a equal blocks, m-1 F measures with b blocks, final F with b+D blocks. Now total F blocks exceeds T blocks by one. Arrange linearly F,T,F,...,T,F, with positive gaps. Let T_min=s(u+1), F_max=(m-1)v+v', pa=qu+1, pb=qv+q-1, p(b+D)=qv'+rho. Since F count=T count+1,

q(T_min-F_max)=(q-1)(n-1)+rho-p,

hence T_min-F_max=floor(((q-1)n-p)/q) (Lean lineBalance). For t selected components and e selected line endpoints, every component touching x distinct T blocks contains at least x-1 complete F blocks, with an additional full F if the component reaches a line endpoint and touches a T block. A component reaching an endpoint with no T block also satisfies the strengthened inequality x<=F+1-e_component; the only component reaching both endpoints would be the whole line, impossible. Summation gives T_min<=F_max+t-e. The number of internal cuts is 2t-e, at least 2(T_min-F_max)+e, hence the claimed lower bound. Endpoint labels are understood modulo isolated points.

For Q* ratios the line upper L<=floor(2(q-1)n/q) follows directly from the continuous necklace splitting theorem: when splitting a selected piece with c existing internal boundaries into k equal parts, concatenate its components and add at most (k-1)n cuts. Upon restoration the sum of the k shares' internal boundary counts is at most c+2(k-1)n (original active boundaries are counted once, new internal cuts at most twice). Select the least-boundary share, take complements freely, and induct along the Q* generation. Starting from the whole line c=0 gives the nested-floor bound. This is Goldberg–Li's original line-cut result, not a correction to it. In particular when n>=q and r=((q-1)n mod q) obeys p0<=r<q/2, the new line lower meets this upper exactly. In other residues this gives a gap of at most two cuts for Q*. No claim of novelty for the line upper or externally settled special cases.

