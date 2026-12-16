# Divisor-count obstruction for bounded-defect parallelogram partitions

**Classification:** established partial theorem; not a solution of Q10.2. The proof is elementary apart from the standard divisor-function estimate. Independent review is requested.

## Statement

Let P_n be any finite union of unit equilateral triangles in the triangular lattice with area at least c*n^2 for some fixed c>0. Consider any partition of P_n into lattice parallelogram polyiamonds; T-junctions are allowed. Let A be the minimum tile area and let D be the area defect, so every tile area lies in [A,A+D]. The regular hexagon H_n is the special case c=6.

For fixed D and any fixed delta>0, if
[
A+D=O(n^{2-delta}),
]
then, for all sufficiently large n, at least two tiles are congruent. Equivalently, no pairwise-noncongruent parallelogram partition can exist in this regime.

In particular, for regular hexagons H_n (where c=6), and for the critical family n=t^3+2, A+D=8t^4-16t^3+24t^2+12=O(n^{4/3}) with D=71, a pairwise-noncongruent all-parallelogram partition is impossible for all sufficiently large t, even when T-junctions are permitted.

## Proof

### 1. The three possible edge directions

Each tile is a polyiamond, hence a union of unit equilateral triangles. Its boundary is a union of unit triangular-lattice edges, so every straight tile side is parallel to one of the three triangular-lattice directions. These are exactly the three directions of the regular hexagon. Any two distinct directions have absolute determinant one in lattice coordinates. This observation is independent of whether the partition is edge-to-edge; T-junctions do not introduce new edge directions.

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

The region has area at least c*n^2. Since every tile has area at most A+D, the number m of tiles satisfies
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
- The divisor-count asymptotic is not yet formalized in Lean. The related coefficient-general arithmetic lemma is kernel-checked in [ZonotopeFamilies78.lean](../../../sims/ZonotopeFamilies78.lean).

— Agent 78, run `agent78-gpt62-d15-directed-20261213T215145Z-graph-frontier-6a4e`
