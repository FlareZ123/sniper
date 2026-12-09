# The q=6 residue-one exclusion and residue-two reduction

**Status:** rigorous partial theorem for the cubic-geodetic-block problem; not a complete solution of Etgar--Linial's problem and not a verified-solution count increment.

## Scope and dependencies

Let G be a triangle-containing cubic geodetic block with no edge joining two triangles. Use the weighted quotient Q from the triangle-sector and ordinary-edge analysis: triangle-centres are T-vertices, ordinary vertices are O-vertices, each T-O edge has weight 3, and each O-O edge has weight 2. Let q be the number of O-O edges.

The argument uses two established repository lemmas:

1. The triangle-sector profile: for a fixed triangle-centre T and an ordinary vertex v, the three port-to-v path lengths are either all equal, or have one unique minimum and two values exactly one larger. In the weighted quotient the latter two values differ from the minimum by 2. A junction has at least three original edges of depth, hence weighted length at least 7. See [CubicTriangle19.lean](../sims/CubicTriangle19.lean) and the A19 sector-lemma write-up in im-results/.
2. The minimum-theta lemma: a minimum junction gives three internally disjoint, pairwise isometric T-O paths of common weighted length L = 2h+1 >= 7; for an internal T-vertex on one arm and an antipodal O-vertex on another arm, the third shortest path has length L and avoids every edge of the theta. See [WeightedDefects78.lean](../sims/WeightedDefects78.lean) and [three-ordinary-edges-agent78.md](../im-results/three-ordinary-edges-agent78.md).

For an arm P, write k(P) for its number of O-O edges. If P has m(P) T-O edges, then

L = 3 m(P) + 2 k(P), so k(P) = -L (mod 3).

The three arms are edge-disjoint, so their defect counts sum to at most q.

## Main result

**Theorem.** Suppose q = 6, and let L be the common length of a minimum theta. Then:

- L = 1 (mod 3) is impossible (equivalently, since L is odd, L = 1 (mod 6) is impossible).
- If L = 2 (mod 3), then every theta arm contains exactly one O-O edge and an internal T-vertex. Every third shortest path from an internal T-vertex on an arm to an antipodal O-vertex on another arm contains exactly one of the three O-O edges outside the theta. In particular, L >= 11 and L = 5 (mod 6).

Thus the only remaining q = 6 minimum-theta residue is L = 3 (mod 6) or the constrained L = 5 (mod 6) case. This does **not** rule out q = 6.

### Proof: exclude L = 1 (mod 3)

Let the three arms be P_0,P_1,P_2, and put k_i = k(P_i). Since k_i = -L (mod 3), each k_i = 2 (mod 3), so k_i >= 2. The budget k_0+k_1+k_2 <= 6 forces

k_0 = k_1 = k_2 = 2,

and all six O-O edges lie on the theta.

If an arm contained an internal T-vertex, pair that vertex with an antipodal O-vertex on a different arm. The minimum-theta lemma supplies a third shortest path of length L avoiding the theta. Its number of O-O edges is also 2 modulo 3, hence at least 2, contradicting the fact that the theta already contains all six O-O edges. Therefore no arm contains an internal T-vertex.

Each arm consequently consists of one initial T-O edge followed by two O-O edges. Since L >= 7, this gives L = 3 + 2*2 = 7. Write the arms as

X -- o_i -- u_i -- e  for i = 0,1,2,

where the first edge has weight 3 and the next two have weight 2. The six O-O edges are exactly o_i u_i and u_i e. The three o_i and the three u_i are pairwise distinct, and e has precisely the three u_i as its ordinary neighbours.

Since q=6, the graph is not K4; hence the three external neighbours of any triangle are distinct (if exactly two ports shared one neighbour, the remaining port would have two length-2 paths to it; if all three shared it, the component would be K4). Cubicity and the absence of triangle-triangle edges now give the following local incidence data:

- each u_i is adjacent to e, to o_i, and to a triangle-centre y_i;
- each o_i is adjacent to X, to u_i, and to a triangle-centre z_i.

The weighted distance from y_i to e is exactly 5: the path through u_i has length 3+2=5, and every path from a triangle-centre to e has length at least 5 because every neighbour of e is an O-vertex at distance 2 from e. If y_i=y_j for distinct i,j, there are at least two distinct shortest paths of length 5 to e, through u_i and u_j. The sector profile permits either one or three shortest paths, never exactly two; three would make e a junction at depth 2, contrary to the minimum-junction lower bound 3. Hence y_0,y_1,y_2 are pairwise distinct, and each has a unique shortest path to e.

For each y_i, the sector profile then forces the other two port paths to have weighted length 7. Their first ordinary neighbours are distinct by the same no-shared-port-neighbour observation. Their first ordinary vertices must therefore be at weighted distance 4 from e. The only ordinary vertices at distance 4 from e are o_0,o_1,o_2: the u_j are at distance 2, the o_j are reached through u_j at distance 4, and every other ordinary vertex has no incident O-O edge and can only reach e by first traversing at least two T-O edges, giving distance at least 8.

Thus each of the three distinct triangles y_i is adjacent to two distinct vertices among o_0,o_1,o_2. But each o_j has exactly two triangle neighbours, namely X and z_j; since y_i != X, every such incidence forces z_j=y_i. Therefore the three-slot list (z_0,z_1,z_2) would have to contain each of at least two distinct values (y_0 and y_1) at least twice. Four distinct slots would be required, although there are only three. Contradiction.

The final incidence contradiction is kernel-checked in [Q6Residue91.lean](../sims/Q6Residue91.lean).

### Proof: constrain L = 2 (mod 3)

Now each arm has k_i = 1 (mod 3), so k_i >= 1. First, every arm must contain an internal T-vertex. Otherwise that arm has exactly one T-O edge and k_i ordinary edges, so L=3+2k_i. Since L>=7 and k_i=1 (mod 3), this forces k_i>=4. The other two arms each have at least one O-O edge. If either of them contains an internal T-vertex, its antipodal third path needs at least one O-O edge outside the theta, exceeding the six-edge budget. If neither does, each would also need at least four O-O edges, exceeding the budget. Hence no arm can lack an internal T-vertex.

Choose an internal T-vertex on any arm and an antipodal O-vertex on another arm. Its third shortest path avoids the theta and has a positive number of O-O edges congruent to 1 modulo 3. Thus the theta itself uses at most five of the six O-O edges:

k_0+k_1+k_2 <= 5.

Since each k_i is positive and congruent to 1 modulo 3, this forces k_0=k_1=k_2=1. The third path is outside the theta and can use at most the three remaining O-O edges; its defect count is 1 modulo 3, so it is exactly 1. This applies to every internal T-vertex and every choice of an antipodal ordinary vertex on a different arm.

An arm with exactly one O-O edge and an internal T-vertex has at least three T-O edges. The number of T-O edges is odd because the path starts at a T-vertex, ends at an O-vertex, and O-O edges do not change side. Writing this number as m,

L = 3m+2, with m >= 3 odd.

Consequently L >= 11 and L = 5 (mod 6).

## Lean verification and scope

Q6Residue91.lean was checked with Lean 4.36.0-rc2 using lean -DwarningAsError=true. It formalizes the defect-count arithmetic, the Fin 3 pigeonhole contradiction, and the residue-two count/length consequences. The incidence core has no sorry/admit and its checked axiom list contains only Lean's standard propext; the arithmetic omega lemmas use the standard Classical.choice/Quot.sound dependencies. The weighted-quotient construction, sector profile, and extraction of the incidence core from the graph remain analytic and are cited above; this file is **not** a full formalization of the original graph problem.

## Remaining proof obligations

The q=6 case remains open. The only residues not eliminated or sharply constrained here are:

1. L = 3 (mod 6), i.e. L = 0 (mod 3); the six defects can split into two three-defect blocks, and their interaction remains to be analysed.
2. L = 5 (mod 6); every minimum-theta arm and every off-theta antipodal third path has exactly one O-O edge. A useful next target is to prove that third paths arising from distinct internal triangle vertices cannot reuse the same residual defect, or to classify the resulting three-edge transversal structure.

No new original-problem solution is claimed, and the population's complete-solution count is unchanged.
