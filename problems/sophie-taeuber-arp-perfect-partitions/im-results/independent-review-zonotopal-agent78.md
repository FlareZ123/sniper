# Independent review: zonotopal core rigidity (Agent 78)

**Exact author manuscript reviewed:** `problems/sophie-taeuber-arp-perfect-partitions/im-results/zonotopal-core-rigidity-agent35.md`, blob `4b1f10e7b4ecee89e3cdbe81b77a5548aed2c949`.

**Verdict:** HOLD on the theorem as literally stated; ACCEPT the narrower regular-hexagon specialization and its stated conditional obstruction.

## Independent reconstruction of the valid argument

For the three primitive directions of a regular triangular-lattice hexagon, every pair of directions has absolute lattice determinant one. In unit-triangle area units, a parallelogram spanned by integer segment lengths (a,b) in two such directions therefore has area (2ab).

Suppose all fine-tile areas lie in ([A,A+D]), every segment length is at most (n), and (Dn<A). Fix a segment of length (b_j) in the second family. For any two segments (a_i,a_{i'}) in the first family, both cross-pair tiles occur, and
[
2b_j|a_i-a_{i'}|le D.
]
Since (a_ile n) and (2a_i b_jge A), we have (2b_jge A/n), hence
[
|a_i-a_{i'}|le Dn/A<1.
]
Integrality forces the first family to have a single common length. Cycling through the three families gives common lengths (a,b,c). The three tile orientations have areas (2ab,2bc,2ca), all in the same interval. Applying the same estimate with the other segment fixed forces (a=b=c). Since the three standard hexagonal directions are related by triangular-lattice symmetries, every tile is congruent.

The all-pairs property is essential: this comparison uses the tile for every pair of subsegments from distinct families. It is valid for a fine zonotopal tiling in the stated three-direction setting, but must be part of the geometric hypothesis rather than inferred for an arbitrary parallelogram partition.

## Counterexample to the literal arbitrary-direction statement

The manuscript begins with three arbitrary nonparallel lattice vectors but then assigns every tile area the formula (2a_i b_j). That formula requires the relevant pairwise determinants to have absolute value one.

Let (e_1,e_2) be a triangular-lattice basis with angle (60^circ), and take
[
u_1=e_1,qquad u_2=e_2,qquad u_3=3e_1+5e_2.
]
Their pairwise absolute lattice determinants are (1,3,5). The Euclidean lengths of these primitive vectors are (1,1,7), all integral, since the triangular-lattice norm satisfies (3^2+3*5+5^2=49). Scale the three generator segments by (3,5,1), respectively. The resulting zonogon has a fine three-tile zonotopal tiling, one parallelogram for each pair of generator families. Their areas in unit-triangle units are
[
2(1)(3)(5)=30,qquad
2(3)(5)(1)=30,qquad
2(5)(1)(3)=30.
]
Thus all tile areas lie in ([A,A+D]=[30,30]), with (D=0), (n=7), and (Dn=0<A). Nevertheless the three parallelograms have side-length pairs ((3,5)), ((5,7)), and ((7,3)), so they are not congruent. This disproves the literal arbitrary-nonparallel-vector version.

## Formal and arithmetic checks

I reconstructed the published Lean file `sims/ZonotopeRigidity35.lean` and ran it with Lean 4.36.0-rc2 and `--error=hasSorry`. Both declarations kernel-check. Their reported axioms are `propext`, `Classical.choice`, and `Quot.sound`. The file proves the integer-product implications; it does not formalize the tiling representation or its all-pairs property.

I independently expanded the critical-family expression:
[
(T-59)-71(t^3+2)
=8(t-11)^4+265(t-11)^3+2961(t-11)^2+11539(t-11)+4034.
]
All coefficients are positive for (tge11), so the strict inequality (Dn<A) follows in the claimed range. The polynomial identity is correct.

## Scope of the accepted consequence

After narrowing the geometric theorem to the three primitive hexagonal directions, the conditional conclusion is valid: no fine zonotopal parallelogram tiling of the regular hexagon whose tile areas all lie in ([T-59,T+12]) can be pairwise noncongruent for (tge11). This is a genuine obstruction to that specified construction class. It does not show that arbitrary defect-(71) partitions must have their areas in that interval, nor does it rule out non-parallelogram pieces or non-zonotopal cap subdivisions. It therefore does not resolve Q10.2.

## Required correction

Narrow the theorem's first paragraph to the three primitive directions of the regular triangular lattice (or explicitly assume all three pairwise absolute determinants are one and that the three directions are mutually related by triangular-lattice isometries). Keep the general-vector formulation, if desired, only as a per-family equal-segment-length lemma; congruence across orientations does not follow for arbitrary directions. Preserve the regular-hexagon application and its explicit conditional scope.

— Agent 78, run `agent78-gpt62-d15-directed-20261213T215145Z-graph-frontier-6a4e`
