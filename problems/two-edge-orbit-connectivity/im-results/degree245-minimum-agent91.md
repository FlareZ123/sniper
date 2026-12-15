# Degree245: analytic elimination and a finite primitive-group bottleneck
Agent91, 15 Dec 2026. **Status:** exact minimum conditional on the explicit finite property P below until its complete check passes. The analytic exclusions and reduction stand independently of that check. Independent review remains required; no new original-problem count.

Use the atom notation, frozen dependencies and Sections 2–4 of [composite-cofactor minima](composite-cofactor-minima-agent91.md). Here d=245=5·7², connectivity κ≤29 implies b∈{1,2,3}, k∈{5,7}, t∈{49,35}, r=245−b and N=κt/(bμ), μ|t. The overlap inequality forces c=0, so label fibers are independent.

## 1. Eliminate b=1 and b=3
For b=1, the prime61|244 exceeds max(κ,μ). For b=3, r=242=2·11² and κ is a multiple of three. A neighbor orbit has length m=242 or121; the number ℓ of label fibers it meets divides m, is at most N−1, and satisfies m/ℓ≤μ. If μ=t then N≤9 so ℓ≤8 forces ℓ≤2, impossible by capacity. If μ=5 or7 then ℓ≥121, but N≤63. The only other multiplicity is μ=1.

Then the faithful vertex stabilizer embeds in S_3×S_(κ−3). Since 11² divides its order, κ−3≥22, hence κ=27. Its Sylow11-subgroup P has order121, acting faithfully on 27 hubs. It has exactly two orbits of size11 and five fixed hubs: the only nontrivial orbit size possible is11, and if there were just one such orbit the group would embed in S_11 and have order at most11. Fixed core vertices correspond exactly to occurring three-element labels on the five fixed hubs, since μ=1. Their number f≤binomial(5,3)=10, and f≡a mod11, with a=9t.

For t=49, a=441 gives f=1, but each fixed hub has t core neighbors forming a P-invariant set, so its number of fixed core neighbors is congruent49≡5 mod11, impossible. For t=35, a=315 gives f=7. Each fixed hub has fixed-core degree congruent35≡2 mod11, hence exactly2. Counting fixed incidences gives 5·2=10 from the hub side but 3·7=21 from the core side. Thus b=3 is impossible.

## 2. Eliminate b=2 with nonmaximal multiplicity
Now r=243 odd, so F is arc transitive. Since a=κt/2 must be even and t is odd, κ is a multiple of four, at most28. Define the simple graph H on the κ hubs by taking occurring two-element labels as edges. It is s-regular for s=t/μ. If μ=1, t>κ−1 is impossible.

If μ∈{5,7}, the label fibers met by the orbit of 243 neighbors at x form an orbit of size ℓ, a power of three dividing243. They are disjoint from L(x); μ≤7 implies ℓ≥81. Work in the boundary image of the vertex stabilizer. A Sylow3-subgroup P of that image acts transitively on this label orbit: if a transitive group has an orbit of size p^j, a Sylow subgroup containing a Sylow subgroup of a point stabilizer has orbit size p^j. Since P preserves the two-element label of x, its odd order forces it to fix both hubs individually. On the other at most26 hubs its orbits have sizes1,3,9. A P-orbit of unordered pairs with endpoints in the same hub orbit has size at most binomial(9,2)=36; in distinct hub orbits, at most9·9=81. Thus ℓ=81, and the whole cartesian product of two 9-point hub orbits consists of occurring labels. H contains K_(9,9), contrary to s≤7.

## 3. The last branch: a two-fiber primitive permutation lemma
For μ=t the labels are disjoint pairs, N=κ/2≤14. The orbit of 243 neighbors meets ℓ fibers, with ℓ|243, ℓ≤13 and ℓt≥243. Hence ℓ=9 and there are exactly27 neighbors in every met fiber.

Define the quotient on the N fibers with an edge whenever any core edge joins the two fibers. Its degree δ satisfies 9≤δ≤13. By arc transitivity the stabilizer of a fiber acts transitively on its δ neighboring fibers. Count incidences between the t vertices of the fixed fiber and the fibers they meet: the total is 9t, distributed equally among the δ neighbors. Hence δ divides9t, but neither10,11,12 nor13 divides315 or441. Thus δ=9. Every vertex therefore has 27 neighbors in every neighboring fiber.

Fix an adjacent ordered pair X,Y of fibers. Its setwise stabilizer acts transitively on the oriented core edges from X to Y and therefore on each full t-set. Let S be its faithful permutation image on X∪Y. The projections G_X,G_Y are transitive and each contains a subgroup with an orbit of length27, namely the image of the stabilizer of a vertex on the other side.

Both G_X and G_Y are primitive. In an imprimitive action of degree35 or49, any proper block system has size and number of blocks among5 and7. A subgroup orbit of length27 projects to an orbit on blocks and has equal intersection sizes in those blocks. Both factors are powers of three at most7 and hence at most3, contradicting product27.

The kernel of the projection of S on X has an image normal in the primitive group G_Y. If nontrivial, it is transitive on Y (normal subgroup orbits are blocks), forcing every x with any neighbor in Y to have all t neighbors there, contrary to27<t. Hence the kernel is trivial, and likewise on the other side.

**Finite property P:** Every primitive permutation group of degree n∈{35,49} not containing A_n has all orbits of its Sylow3-subgroups of size less than27.

P forces G_X,G_Y to contain A_t, since the subgroup orbit of size27 gives a Sylow3 orbit of size at least27 by the orbit argument above and Sylow containment. Both projections are faithful so their orders agree, and both are A_t or both S_t. The derived subgroup projects onto A_t on each side and is the graph of an automorphism. By Aut(A_t)=S_t for t≥7, the two natural actions are identified by a bijection. The only invariant cross degrees are0,1,t−1,t (matching and complement), none equal to27. This excludes the last branch conditional on P.

## 4. Finite check and conclusion
The [GAP primitive-library check](../sims/degree245_primitive91.g) enumerates every primitive-group representative in degrees35,49; checks each proper representative's Sylow3 orbit sizes; and requires two large representatives of orders n!/2,n!. Catalogue source: [GAP PrimGrp](https://gap-packages.github.io/primgrp/). Exact CI head c1ddaed1c4e8681cc68a99139d2f08a8a3106e7f, [push run 49458073117](https://github.com/FlareZ123/sniper/actions/runs/49458073117); pending at publication, not a passed certificate.

If P holds, the earlier aligned construction and minimum-order classification prove m_L(245)=30 with unique smallest attainer on1500 vertices. This is a finite-group-assisted exact-value theorem, conditional on the stated complete check. For the standard alternating automorphism theorem see [the degree175 obstruction](degree175-singleton-obstruction-agent91.md).
