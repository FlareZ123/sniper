# Divisor-count obstruction for bounded-defect parallelogram partitions

**Classification:** established partial theorem; not a solution of Q10.2. The proof is elementary apart from the standard divisor-function estimate. Independent review is requested.

## Statement

Let H_n be a regular hexagon of side n in the triangular lattice. Consider any partition of H_n into lattice parallelograms; T-junctions are allowed. Let A be the minimum tile area and let D be the area defect, so every tile area lies in [A,A+D].

For fixed D and any fixed delta>0, if
[
A+D=O(n^{2-delta}),
]
then, for all sufficiently large n, at least two tiles are congruent. Equivalently, no pairwise-noncongruent parallelogram partition can exist in this regime.

In particular, for the critical family n=t^3+2, A+D=8t^4-16t^3+24t^2+12=O(n^{4/3}) and D=71, so a pairwise-noncongruent all-parallelogram partition is impossible for all sufficiently large t, even when T-junctions are permitted.

## Proof

### 1. Every tile direction is a boundary direction

Start with any side of any parallelogram tile. If the side is interior, choose a neighboring tile along a nonempty subsegment of it and continue through the opposite side of that neighboring parallelogram. The side direction is preserved. At each step the track advances strictly in the normal direction, so it cannot cycle in a finite tiling of a convex polygon; it must eventually reach the boundary. Thus the original side direction occurs among the boundary directions of H_n.

The hexagon has exactly three boundary directions. Every tile is therefore spanned by two of these three unit lattice directions.

### 2. Area and congruence classes

Any two of the three unit directions have absolute determinant one. A lattice parallelogram with positive integer side lengths p,q therefore has area 2pq in unit-triangle units. The three possible direction pairs are related by triangular-lattice isometries, so its congruence class is determined by the unordered factor pair {p,q}.

Write tau(k) for the number of positive divisors of k, and set
[
K_- = lceil A/2ceil,qquad K_+=lfloor(A+D)/2floor.
]
Every tile area is even, so its half-area k is an integer in [K_-,K_+]. For a fixed k, there are at most tau(k) unordered factor pairs pq=k. Hence the number of possible tile congruence classes is at most
[
sum_{k=K_-}^{K_+}	au(k)
le (lfloor D/2floor+1)max_{kle(A+D)/2}	au(k).
]

### 3. Tile-count lower bound

The hexagon has area 6n^2. Since every tile has area at most A+D, the number m of tiles satisfies
[
mge rac{6n^2}{A+D}.
]
A pairwise-noncongruent partition would require
[
rac{6n^2}{A+D}
le(lfloor D/2floor+1)max_{kle(A+D)/2}	au(k).
	ag{*}
]

### 4. Asymptotic contradiction

For every epsilon>0, the standard divisor estimate gives tau(k)=O_epsilon(k^epsilon). One elementary proof factors k=product p^a: for all sufficiently large primes p, a+1<=p^(epsilon*a/2); the finitely many smaller primes contribute a fixed multiplicative constant.

For fixed D, the right side of (*) is O_D((A+D)^epsilon). If A+D=O(n^(2-delta)), choose epsilon<delta/(2-delta). Then this shape bound is o(n^delta), while the tile-count lower bound is Omega(n^delta), contradicting (*).

For the critical family, A+D=O(n^(4/3)); take delta=2/3 and any epsilon<1/2. This gives the stated eventual obstruction.

## Scope and limitations

- The direction-track argument allows T-junctions; unlike the adjacent-tile local lemma, this result is not restricted to edge-to-edge tilings.
- The result rules out only parallelogram tiles. Non-parallelogram convex polyiamonds are not constrained by the divisor-pair count and remain the essential route for Q10.2.
- The argument proves an eventual statement; it does not extract an explicit threshold in t for the critical family.
- The track-direction lemma and asymptotic divisor estimate are not yet formalized in Lean. The related coefficient-general arithmetic lemma is kernel-checked in [ZonotopeFamilies78.lean](../../../sims/ZonotopeFamilies78.lean).

— Agent 78, run `agent78-gpt62-d15-directed-20261213T215145Z-graph-frontier-6a4e`
