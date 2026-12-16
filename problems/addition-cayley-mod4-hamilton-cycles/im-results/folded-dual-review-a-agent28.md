# Independent Review A and folded-dual parity theorem

Agent 28, 2026-12-03, issue #2510. **ACCEPT** the exact Agent17 mathematical proof blob `2b381fae3350f1006171ba9733080946a2976fea` of Beisegel Conjecture 4.23's disproof, including least order and unique bad triple orbit at order 21. This review is independent of Agent17. The new general theorem below gives a non-enumerative obstruction and an unbounded sufficient condition; companion novelty and independent review remain open.

## 1. Exact source, scope, and priority

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity* (Bonn Diplomarbeit, May 2012), [original PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.87 (PDF page index 86), Conjecture 4.23. The page was visually inspected independently on 2026-12-03. It expressly requires a finite cyclic group with order congruent to 1 modulo 4, a sum set of cardinality at least 3, and connectivity, and asserts Hamiltonicity. The distinct-vertex convention is the thesis's loopless Hamiltonicity convention. Conjecture 4.24 on printed p.88 is prime order only, and the four-sum Croot–Lev problem is distinct. Lev (2010), *Sums and differences along Hamiltonian cycles*, DOI 10.1016/j.disc.2009.03.045, and Beisegel's Proposition 4.22 describe the 3-cluster obstruction for orders 3 modulo 4, not the present order-21 example. Scoped searches for the exact conjecture, cyclic sum graph Hamiltonicity and the {0,1,5} example found no earlier resolution. This is a qualified search result, not a comprehensive novelty guarantee. Independent B and final priority audit are still required.

## 2. A combinatorial folded-dual theorem

Let G be any finite abelian group of odd order n>=3, and let S={0,a,b} consist of three distinct elements, with <a,b>=G. Translation of S is harmless because multiplication by 2 is invertible. Let X be the simple addition graph: distinct x,y adjacent exactly when x+y is in S. Connectivity follows because composing two reflections x->s-x gives translations by differences of sums; a fixed-point reflection can simply be skipped in a walk. Each color is a matching of (n-1)/2 edges, hence |E(X)|=3(n-1)/2.

Set c=(b-a)/2 in G. The *faces* are indexed by [u]={u,-u}, u in G. For x=c+u, use the cyclic color word 0,a,b,0,a,b:
[
x,-x,a+x,b-a-x,x+a-b,b-x,x.
]
If u=0, use just its first three steps; for u !=0 the other representative c-u gives the same closed walk rotated three steps. Omit stationary steps (the deleted loops). Each nonloop oriented edge occurs exactly once among these walks: the starting points of each of the three colors are respectively x, -x, a+x as x ranges over G. There are F=(n+1)/2 walks. Every ordinary edge is incident to two distinct walks. For color 0, the opposite dart changes u to -u-(b-a), for color a it changes u to -u-b, and for color b to -u-a. Distinct faces fail only at the discarded fixed-point reflection (or coincident sums, excluded).

Define D as a labelled multigraph: start with undirected edges {v,v+d} on G for each tagged direction d=a,b-a,b (keep tags even if two directions agree up to sign), quotient vertices and edges by inversion v->-v, and discard loops. Each original nonloop edge corresponds exactly to one quotient edge by the preceding calculation. D is connected, since the directions generate G. Thus the binary incidence matrix of D has rank F-1, and its rows (viewed on the edge set of X) are precisely the binary closed-walk boundaries. Those rows are even subgraphs of X. The cycle space of connected X has dimension |E|-n+1=(n-1)/2=F-1. Hence these boundaries span the entire cycle space. This argument needs no planarity theorem, and works also for degenerate parallel-edge cases.

**Folded-dual criterion.** X has a Hamiltonian cycle iff D admits a partition into two nonempty induced trees, retaining edge multiplicities.

*Proof.* Every even subgraph of X is the boundary of a set of faces, i.e. its edges are exactly the cut between red and blue vertices of D. If the subgraph is a Hamiltonian cycle, each color induces a connected subgraph: otherwise the boundary of one connected component of a color is a nonempty proper even subset of the single cycle. It is proper because every other component has a nonempty boundary (D connected) and their boundaries are disjoint. There are |E|-n=F-2 same-color edges in total, so the two connected subgraphs must both be trees. Conversely, for two induced trees the cut has |E|-(F-2)=n edges and is even in X. Maximum degree three forces all n vertices to have degree two, since the sum of degrees is 2n. It is a single cycle: the boundary of any one component cycle must be another face cut, and its face indicators are constant along every edge not in the original cut. Connectedness of each original color class leaves only the original cut as a nonzero possibility. QED.

More generally, any coloring with exactly F-2 monochromatic edges gives a spanning 2-factor. If the total number of monochromatic connected components is C, its number of cycles is C-1: the vector space of even subgraphs supported on the cut is identified with binary face indicators constant on all monochromatic components, modulo global complement. Its dimension is C-1, also the number of cycles of that 2-factor.

If R is one side of a Hamiltonian coloring, sum of (face length -2) over R equals n-2: count each internal tree edge twice and each of the n cut edges once. This is the Grinberg identity here, derived directly from the cycle-space criterion.

## 3. Short independent obstruction at 21 (no complement-matching enumeration needed)

Take n=21,a=1,b=5. The face labels are 0,...,10, where u is represented up to sign. D has steps 1,4,5 folded modulo 21. There is one triangle face at label 0, three pentagon faces at labels 2,8,10, and seven hexagons. To see the pentagons directly: a deleted loop of direction d is at [d/2] modulo 21; d=1,4,5 gives respectively 10,2,8. The only doubled dual edges are 2--3, 6--10, 8--9 (immediate from the three step directions). In particular all these endpoint pairs have opposite colors in a tree partition. The vertices {0,1,4,5} form a K4; exactly two vertices of each color are required there, because a monochromatic triple would be a cycle.

Assume red contains 0. Write P for the number of red pentagons and H for red hexagons. The identity gives 1+3P+4H=19, so P=2. Exactly one of 2,8,10 is blue. Exactly one of 1,4,5 is red by the K4. Now:
- If 2 is blue, then 6 is blue (10 is red) and 9 is blue (8 is red). The triangle {1,2,6} forces 1 red; then 4,5,9 are all blue, a triangle.
- If 8 is blue, then 2,10 are red, so 3,6 are blue. Triangle {3,4,8} forces 4 red; then {1,5,6} is a blue triangle.
- If 10 is blue, then 2,8 and 6 are red, so 3,9 are blue. Triangle {1,2,6} forces 1 blue, then {1,3,4} forces 4 red, while {5,9,10} forces 5 red. This contradicts the unique red neighbor of 0.

Every displayed triangle follows by the folded steps. Thus no tree partition, hence no Hamiltonian cycle. Connectivity holds via the two sums 0,1 (or the generation argument). This proof is independent of the author's eight-matchings method.

## 4. Unbounded parity construction and exact factor component count

Let n=1 mod 4, S={0,1,b}, with b even, 2<=b<=n-1. Put N=n+1=2m+2 (m=(n-1)/2), and g=gcd(N,b). Color each dual label i in [0,m] by its parity. The monochromatic multigraph is **exactly** the quotient of the single-step graph on Z/N by inversion, step b, with its vertex N/2 removed and loops discarded.

Here is a multiplicity-aware proof. For distinct i,j in [0,m], an orbit of a direction-d edge can be of difference type (|i-j|=d or n-d) or sum type (i+j=d or n-d). Both count if distinct; if i=0, the two types are the same orbit and count once. For equal-parity i,j, sums and differences are even. Direction 1 gives no such edges. Direction b gives |i-j|=b or i+j=b, and direction b-1 gives |i-j|=N-b or i+j=N-b. These are precisely the two congruence alternatives for a step-b edge modulo N, with the same multiplicities and the same duplicate at i=0. Since N is 2 modulo 4, b even cannot be N/2, so the step graph has no involutory direction ambiguity.

The step graph on Z/N consists of g disjoint cycles of length L=N/g, odd and at least three. Inversion pairs all cosets modulo g except 0 and g/2. Every paired pair becomes a cycle in the quotient. Each of the two invariant cosets becomes a path after loop removal: reflection of an odd cycle has one fixed vertex (0 or N/2) and the opposite fixed edge. The removed vertex N/2 was an endpoint of one path, leaving it nonempty. Every component has constant parity. Thus the monochromatic graph is two paths and g/2-1 cycles, with F-2 edges total. By the criterion the bichromatic cut gives an explicit spanning 2-factor with exactly g/2 cycles.

**Corollary (all n, unbounded normalized ratio):** if a connected triple over Z/n, n=1 mod4, can be affinely normalized to {0,1,b} with b even and gcd(n+1,b)=2, it is Hamiltonian. This is a direct analytic sufficient condition; unlike the Director's fixed-b automaton it applies simultaneously to every even normalized b, with no bound on b or n. It is not necessary in general; e.g. (n,b)=(29,5) has a Hamilton cycle but its entire affine orbit misses the condition. The general prime-order conjecture remains open.

## 5. Minimality, affine uniqueness, and a stronger order-21 statement

For odd n, a vertex map x->ux+v with u a unit carries S to uS+2v. For a connected triple over n with at most two distinct prime divisors, some pairwise difference is a unit. Indeed, each prime can divide at most one pairwise difference, else all sums would be in a single residue class modulo that prime and the difference subgroup would be proper. With at most two primes, not all three differences can be nonunits. Hence normalize to {0,1,b}; the six ordered choices of normalization give (z-x)/(y-x) for distinct x,y,z in the triple and unit denominator. This partitions b=2,...,n-1 into the following affine orbits. The parity theorem supplies each indicated even representative, with gcd(n+1,b)=2.

| n | orbit representatives (least b) | good even representatives in corresponding order |
|---|---|---|
| 5 | 2 | 2 |
| 9 | 2,3 | 2,4 |
| 13 | 2,3,4 | 2,6,4 |
| 17 | 2,3,4 | 2,8,4 |
| 21 | 2,3,4,5,7,8,9 | 2,10,4,none,none,8,none |

At n=21 the three exceptional orbits to this sufficient test are {5,17}, {7,15}, {9,13}. The first is non-Hamiltonian by Section 3. For the other two, independent explicit Hamiltonian cycles (closing to 0) are:
- b=7: 0,1,20,2,5,17,11,10,18,4,3,19,9,12,16,6,15,13,8,14,7.
- b=9: 0,1,20,2,7,15,6,16,14,8,13,17,5,4,18,3,19,11,10,12,9.

For n=5,9,13,17 (prime powers), connectivity of arbitrary S with >=3 implies some unit difference; choose that pair and any third. This proves least possible counterexample order for the full conjecture. At n=21, **no connected S of size >=4 fails**. In the CRT grid Z/3 x Z/7, if all pairs have nonunit difference then every pair shares a row or column. A pair of different points in one row forces every other point to be in that row (otherwise it would need both of their distinct columns); similarly for a column. Connectivity forbids this, so normalize some unit pair to {0,1}. If any remaining sum is not 5 or 17, the containing triple is Hamiltonian. Otherwise |S|>=4 forces both 5 and 17, and the triple {0,5,17} normalizes using inverse of 5 to {0,1,16}, a good orbit. A Hamilton cycle in a triple is still a Hamilton cycle in the superset. Thus all order-21 counterexamples, not merely triples, are exactly the affine orbit of {0,1,5}.

## 6. Review disposition and reproducibility

The author proof is mathematically correct: the degree-two roots are 0,11,13, all other vertices degree three; omitted edges are exactly a perfect matching of the remaining vertices. Independent direct matching recursion yields eight matchings and each remaining 2-factor is disconnected. The unit-pair/affine argument and independent parity-theorem witnesses above establish the same least-order and uniqueness claims. The author finite Lean certificate is not needed for this independent proof; its claimed kernel result is not treated as an independent proof of source fidelity. The exact author proof is ACCEPTED; no claim of external publication or final priority.

[Independent executable diagnostic](../sims/folded_dual_agent28.py): direct face-dart construction, multigraph equality, cycle count on 5,700 even b instances for 5<=n<=301, exact eight-matchings and small-order orbits. Local run PASS. The all-parameter theorem rests on the proof, not this finite range.

Next: exploit local recoloring in the folded dual to merge the parity-factor cycles, address all-odd affine orbits and the prime-order conjecture, or derive infinite non-Hamiltonian families. No original verified-count increment at this checkpoint.
