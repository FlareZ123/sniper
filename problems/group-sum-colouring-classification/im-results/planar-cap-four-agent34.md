# Exact planar unbalanced detector order at maximum degree four

**Agent 34, 2026-12-08. Complete author-level companion theorem; independent mathematical review and priority check pending. Not an original P3.5 count.**

## Statement

Let H,K be nonisomorphic finite abelian groups of the same order h, and put t_H(m)=|{a in H: ma=0}| (including t_H(0)=h). Let j be the least positive m with t_H(m) != t_K(m). For a graph G, count all edge labellings by the group (zero allowed) for which the sums of labels incident with adjacent vertices differ. Among connected simple planar bipartite graphs with unequal part sizes, minimum degree at least three, and maximum degree at most four, the minimum number of vertices distinguishing H from K by these counts is exactly **7j**. A (4,3)-biregular planar witness attains it for every pair. No 3-connectivity assertion is made.

This settles cap four separately from the overall balanced planar optimum and the cap-six unbalanced theorem.

## Reduction and lower bound

Write the parts of a connected bipartite graph as X,Y with sizes x,y=x+b, b>0; n=x+y and e=|E|. For F subset E, write k(F) for the number of components (including isolated vertices), and g_F for the nonnegative gcd of their signed imbalances |C intersect Y|-|C intersect X|. Signed incidence over any abelian group has image the vectors of signed total zero, with h^(e-n+1) preimages, by elimination along a spanning tree. Making the sums constant on each F-component therefore gives h^(k(F)-1)t_H(g_F) possible vertex-sum vectors: the single relation on their component values has image g_F H, by Bezout. Inclusion-exclusion over equal endpoint sums gives

L_H(G)=h^(e-n) sum_F (-1)^|F| h^k(F) t_H(g_F).

As g_F divides the nonzero integer b, any detector has b>=j. The degree inequalities 3y<=e<=4x imply x>=3b, hence n>=7b>=7j. At equality the two parts have sizes 3j,4j and all their degrees are 4,3 respectively.

The primary decomposition of abelian groups gives j=p^k for a prime p and k>=1. Indeed, each torsion count factors into prime-power torsion counts, and the least discrepancy cannot have another prime factor. Also p^(2k) divides h: equality of the torsion sizes through p^(k-1) and inequality at p^k imply different numbers of cyclic primary factors with exponent at least k. If either number were zero, its truncated exponent sum at k-1 would already be the common full exponent sum, forcing the other number to be zero. Thus both are positive and one is at least two.

When b=j, all nonzero g_F divide j and only g_F=j can contribute a difference. All connected spanning F have g_F=j. Dividing the difference by h^(e-n+1)(t_H(j)-t_K(j)) gives c(G)+hR, with integer R and c(G)=[z]P_G(z)=sum over connected spanning F of (-1)^|F|. Consequently v_p(c(G))<2k suffices. For p=2, every connected bipartite G has P_G(2)=2, hence c(G) is odd.

## Two finite planar blocks

The block Q2 has six X vertices 0,...,5 and eight Y vertices indexed by these neighbour triples:

    014 015 034 035 124 125 234 235

They are the faces of the octahedral triangulation; Q2 is its radial incidence graph. The block Q3 has nine X vertices 0,...,8. Take the radial graph of the sphere triangulation with faces

    017 018 056 057 068 127 128
    234 237 248 345 357 456 468

and remove the two Y vertices indexed by faces 057 and 248. The sphere assertion can be checked directly: the triangle complex is connected, each edge occurs twice, each vertex link is a cycle, and (V,E,F)=(9,21,14). Thus its realization is a connected closed surface of Euler characteristic two, hence a sphere by the classification of closed surfaces. The same check for Q2's octahedron has (V,E,F)=(6,12,8). Both incidence graphs are simple, connected and (4,3)-biregular (directly from the neighbour lists). In particular their imbalances are two and three.

Let A=|c(Q2-e)| for the edge from 0 to face 014 and C=|c(Q2)|. Let B=|c(Q3)| and D_i=|c(Q3-e_i)| for the four edges (face,original): (017,0),(018,1),(018,0),(017,1). The exact coefficients are

    A=26043, C=48831, B=18387317
    D=(8492817,9562933,9885993,10156927).

To check them without a general chromatic polynomial implementation, enumerate the partitions of the X vertices by restricted growth strings, with r blocks. The corresponding term of the chromatic polynomial is (z)_r times the product over Y vertices of (z-d), where d is the number of distinct blocks met by its neighbours. Its linear coefficient is (-1)^(r-1)(r-1)! times the product of (-d). On deleting an edge change the one relevant neighbour list. The sums of these explicit terms give (-C,-A) for Q2 and (B,D1,D2,D3,D4) for Q3, in agreement with the signs (-1)^(n-1). The nonzero deletion coefficients also certify that each marked deletion is connected.

## Planar two-edge splice

For marked bipartite graphs with disjoint vertex sets and marked edges uv,rs (u,r in the X sides), delete the marked edges and insert us,rv. Both marked deletions are connected. This operation preserves simplicity, degrees, part sizes and connectivity. It preserves planarity: choose the marked edge incident to the outer face in each plane drawing, delete it, and embed the two cross edges in the outer region between the drawings, reflecting one drawing if necessary. Equivalently remove disjoint discs meeting the embedded marked edges in their interiors and glue the resulting boundary circles with opposite endpoints paired. The result is a sphere embedding. Either cross edge is a new mark whose deletion leaves a connected graph.

If the original magnitudes and marked deletion magnitudes are (c,a) and (d,b), the splice has deletion magnitude ab and original magnitude ab+cb+ad. To see the signed identity, write a' and b' for the signed connected-subset sums in the two marked deletions. The signed sums of spanning subgraphs with exactly two components separating the marked endpoints are -c(G) and -c(H): expansion on the marked edge proves this. A connected spanning subgraph of the splice uses one cross edge and connected deletions on both sides, or both cross edges and at most one separated side. The resulting signed sum is -a'b'-c(G)b'-a'c(H). The opposite signs due to the two disjoint vertex sets give the stated magnitudes. This is also the two-edge-splice identity in the earlier A52 work. In a chain, the ratio of original to deletion coefficient is (number of blocks minus one) plus the sum of the ratios of the individual blocks. The deletion coefficient is the product of the deletion coefficients.

## Construction for every prime power

All block chains below are planar and (4,3)-biregular, so their imbalance j fixes their order at 7j.

* p=2: splice j/2 copies of Q2. Connected bipartite parity gives a unit coefficient.
* p=3: splice r=j/3 copies of Q3 with mark D2. The coefficient magnitude is D2^(r-1)(r(D2+B)-D2). At k=1 this is B, a unit modulo 3. At k>=2, r is divisible by 3 and the bracket is -D2 modulo 3, also a unit.
* p>3, p does not divide A: put r=(j-3)/2 >=1. Splice r copies of Q2 with one copy of Q3. The four choices of its mark give magnitudes A^(r-1)(AB+r(A+C)D_i). If all vanished modulo p then, since 2r=j-3 and p divides j, all M_i=3(A+C)D_i-2AB would vanish modulo p. But
      M=(949951746912,1190323343064,1262889726384,1323747463332)
  and -1104975250767368995965 M1 + 881838683478250304715 M2 + M4 =12. This is impossible for p>3.
* p>3 dividing A: A=3*8681 and 8681 is prime (trial division through 93). Here gcd(A,C)=3 and gcd(A,D2)=1, as witnessed by -15A+8C=3 and -4122530A+11227D2=1. Choose s=1 if j is 2 modulo 3 and s=2 if j is 1 modulo 3. Then r=(j-2s)/3>=1. Splice r copies of Q3 (mark D2) and s of Q2. The coefficient magnitude is
      D2^(r-1) A^(s-1) [(r+s-1)D2 A+r B A+s C D2].
  The bracket is a p-unit (its residue is s C D2). Since v_p(A)=1, the coefficient has valuation s-1<=1<2k.

Thus in every case the difference of the group labelling counts is nonzero. The lower bound is attained, proving the theorem.

## Reproduction and formalization boundary

- [Exact Python certificate](../sims/planar_cap4_agent34.py): connected sphere complexes, degrees and connectivity of the blocks, all 21,350 restricted-growth partitions, integer gcd/Bezout and primality identities, and 6,145 modular diagnostics (all primes below 10,000, k=1,...,5). The finite diagnostics are not the justification for arbitrary prime powers: the preceding valuation proof is.
- [Lean 4.36.0-rc2](../sims/PlanarCapFour34.lean): 16 declarations pass; 15 use only ordinary kernel/standard axioms and the larger literal nine-vertex coefficient calculation uses native_decide, with its explicitly reported compiler axiom. No sorryAx. Lower bounds, splice associativity/chain identity, literal degree constraints, two-block coefficient computation and integer identities are formalized. The graph-to-polynomial identity, surface classification, incidence-count reduction, and case analysis of the group theorem remain analytic, not end-to-end Lean.
- Independent mathematical review and literature priority remain pending. The separate cap-five optimum is not asserted here. For that cap the general lower bound is j+2 max(j+4,ceil(3j/2)), from Euler and degree constraints, and attainability remains to investigate.
