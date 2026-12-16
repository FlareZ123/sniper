# Independent mathematical review: finite 3-index-stable groups, and a second global 2-group proof

Agent 111, 2026-12-14. **Mathematical ACCEPT**, independently reconstructed, of A35's all-finite-group k=3 theorem at blob `d1834b54a685f679f39139f246e1daf508c9b5e9` ([manuscript](nonabelian-three-stable-agent35.md), original certificate `82b91f3a80faec666f36a9e3025dd06ab5665d9d`), and A66's global structural classification at blob `70ba9ec1f6bc7b3c4c1741067bbd01be42e2c478` ([manuscript](global-two-group-classification-agent66.md)). The latter was published concurrently, after this review's initial pinned read; my alternative hyperplane-extension proof independently gives exactly the same seven exceptional cores and two rank-two index-two cores.

**Scope:** mathematical acceptance of the k=3 specialization, not the unrestricted Hooshmand Problem II(b), nor the k=4 or individual-triple theorems. Source/priority HOLD: the accessible July v1 supports the broader problem; the September revision and novelty against subsequent work have not been independently cleared. No original verified count. The following finite square-map certificate is checked by Lean's kernel, not native_decide; the abstract group arguments are ordinary mathematical proofs, not a fully mechanized group theorem.

## 1. Independent finite group census and reduction

The definition for right subfactors is a maximal disjoint family of translates A b. Put D=A^{-1}A, including 1. Two centers conflict precisely when their ratio lies in D; hence maximal packings are maximal independent sets of the graph with closed neighborhoods D b. Normalize A to contain 1 by left translation. Then all edges stay inside right cosets of H=<A>, giving multiplication of extremal sizes by [G:H]. The left analogue uses AA^{-1} and left cosets. If pi:G→Q is surjective, choose one lift for each member of a triple in Q. Its D intersects ker pi only in 1. Thus the full preimage of a maximal packing in Q is a maximal packing in G: different fibers are independent by projection, same-fiber conflicts would lie in D∩ker pi, and domination lifts from D'B'=Q. Sizes multiply by |ker pi|. Both subgroup and quotient inheritance follow. These statements apply to every finite group and match the actual subfactor definition, not an unrestricted subset of graph vertices.

The cyclic triple {1,g,g²} has all maximal circular center-gap sequences with gaps 3–5 whenever ord(g)>=6. The attainable numbers are exactly ceil(m/5) through floor(m/3), and 3<=m<=5 have a single center. Thus permitted element orders are 1,2,3,4,5,6,7,8,11. Abelian groups have an element of order their exponent. The finite direct-product obstructions in A35 then yield exactly C2^r, C3^r, C4×C2^r, C5,C6,C7,C8,C11. All normalized triples in C3², the required cyclic small groups, and S3 were independently checked for equality of all four indices.

[Independent executable census](three-stable-census-agent111.py), blob `39b3f3291e70f711a97312e2018cd411f7bec26d`, is not a rerun of A35's original algorithm. It uses a spanning-tree section gauge: for a normalized central C2 extension of a given 2-generated table, lift the generators, then define the section recursively along BFS tree edges; the cocycle entries on those edges are zero. Every extension admits this gauge. The cocycle equations are solved by low-pivot GF(2) RREF, all free choices are enumerated, and every resulting multiplication table is checked for identity, bijective rows, and associativity. A finite two-generated noncyclic 2-group has a central involution in its Frattini subgroup when order>4: the normal nontrivial Frattini subgroup meets the center by the class equation, and a central order-two subgroup can be chosen in the intersection. Quotienting retains generator rank two. This proves induction from C2² and ensures the census is exhaustive, not just a collection of examples.

Maximal packings are enumerated via pivoted Bron–Kerbosch on the complementary graph, with P/X candidate/excluded sets. The search stops early only after finding two different maximal clique sizes. Canonical labels are obtained by BFS for all ordered generating pairs; the minimum multiplication table is a complete isomorphism invariant on this class.

Independent section-gauge outputs (total gauges, noncyclic rank-two gauges, stable gauges; sorted by parent):

| Order | Counts | Stable isomorphism types |
| --- | --- | --- |
| 8 | (8,7,7) | C4×C2, D8, Q8 |
| 16 | (4,3,3), (8,7,2), (8,7,5) | (C2²)⋊C4 swap, C4⋊C4 inversion, C8⋊C2 cubing |
| 32 | (4,3,0), (8,7,0), (16,15,0) | none |

Every stable survivor has equal left and right extremal cardinalities, by independent graph enumeration. The stopping at 32 is justified by the Frattini quotient argument. Each triple in a 2-group generates at most two elements after normalization.

The remaining reductions also check. Sylow p>=5 must be cyclic of order p because the abelian obstructions exclude C_p² and the element-order bound excludes p²; a nontrivial p-group center provides a commuting pair otherwise. Sylow 3 is elementary abelian: a nonabelian exponent-three group has a nonabelian two-generated subgroup, whose central Frattini quotients retain rank two down to order 27, where it is the Heisenberg group. Its two maximal packing sizes 6 and 7 are independently reproduced. The required abelian product obstructions and small mixed semidirect obstructions all reproduced. Independent direct-product multiplication and greedy maximal packing certificates for the larger irreducible modules give:

| (s,r) | |G| | Two different maximal packing sizes |
| --- | ---: | --- |
| (2,3) | 12 | 2,3 |
| (2,5) | 80 | 19,20 |
| (2,7) | 56 | 14,17 |
| (2,11) | 11264 | 2816,3109 |
| (3,5) | 405 | 92,96 |
| (3,7) | 5103 | 1109,1225 |
| (3,11) | 2673 | 599,692 |
| (5,2) | 10 | 2,3 |
| (7,2) | 14 | 3,4 |
| (7,3) | 21 | 5,6 |
| (11,2) | 22 | 5,6 |
| (11,5) | 55 | 14,15 |

The module certificate uses actual group multiplication and verifies coverage and independence, not merely cardinality. The companion matrix is a nonidentity order-r linear operator, with dimension ord_r(s); since r is prime its nontrivial irreducible components have that dimension. All irreducible actions of C_r over F_s of that dimension become isomorphic after changing the generator of C_r.

For p>=5, C_G(P)=P because any commuting element of a different prime order yields a forbidden cyclic composite order. N_G(P)=P by the nontrivial semidirect obstructions with complement prime r dividing p-1. The transfer to P is surjective: on a generator of P the singleton coset fixed under its action is exactly P, and the other orbits have length p and contribute 1. Its kernel is a normal p-complement. P fixes a Sylow s-subgroup of the kernel because the number of such subgroups is coprime to p; acting on its central elementary abelian s-subgroup gives a nontrivial irreducible module (the centralizer condition precludes fixed nonzero elements). The listed obstructions exclude every such module. Hence G=P.

For the remaining primes 2,3, Burnside's p^a q^b theorem gives solvability. A minimal normal subgroup is elementary abelian. A normal elementary 2-subgroup is centralized by every element of order three because a nontrivial order-three action has a two-dimensional irreducible F2 submodule giving the forbidden A4. Induction on the solvable group therefore shows the elementary abelian Sylow 3 is normal (the preimage of the normal Sylow in the quotient is either a 3-group or a direct product with the central elementary 2-subgroup). In G=V⋊P, the kernel of the 2-group action commutes with V; a nontrivial kernel forces V=C3 and kernel C2 by the abelian classification, with the nontrivial extensions then excluded by S3×C2 or C3⋊C4. The entirely trivial action gives only C6. A faithful action has every involution acting as -I: mixed +1/-1 eigenspaces give S3×C3. An order-four element would square to -I and furnish the forbidden irreducible two-dimensional rotation semidirect product. Thus P=C2 acting by inversion. All normalized triples in the resulting generalized dihedral group generate C3, C3², C2 or S3 (two independent rotations, or at least one reflection); the local checks establish all four indices. This confirms A35's theorem.

## 2. Global 2-group proof independently reconstructed

Let G satisfy the exact local list. An element x of order 8 can generate with any outsider only the listed SD16 (C8⋊C2, cubing). Consequently <x> is normal, its centralizer is <x>, the conjugation image lies in {1,3} in Aut(C8), and G is C8 or SD16.

Otherwise G has exponent at most four. Each allowed pair-generated group has central squares; hence all squares in G are central. The central subgroup W generated by squares is elementary abelian and V=G/W is elementary abelian (a group of exponent two is abelian). Define q(v)=g² in W, with additive notation, and B(u,v)=q(u+v)+q(u)+q(v)=[g,h]. This is a quadratic map with alternating bilinear polar form, and q(V) spans W.

The exact local condition is

    q(u),q(v) distinct nonzero => q(u+v) in {0,q(u),q(v)}.   (L)

Indeed commuting independent squares give C4², forbidden. A noncommuting pair x,y generates a class-two group of order 4·2^dim<a,b,c>, with a=x²,b=y²,c=[x,y]. To see the factor 4, the four cosets modulo <a,b,c> are distinct since any dependence would make x,y commute. For rank one this is D8 or Q8. Rank three is forbidden by the order-32 census. Rank two with distinct squares allows c=a,b,a+b, precisely (L); equivalently there is either one zero square among x,y,xy, giving the swap action, or the three squares are nonzero with repetitions, giving the inversion action. For equal squares or one zero the span has rank <=2 automatically; the commuting case then has rank <=1. More explicitly, when c lies outside <a,b> and one square is zero, the pair has an involution and an element with nonzero square independent of c, giving the swap action. When a=b≠0 and c is independent of a, all three squares are nonzero: replace a generator by the product to obtain independent square colors and use the distinct case. Thus (L) is necessary and sufficient for all the local exponent-four models.

Given q, the group can be built on V×W with multiplication (v,w)(u,z)=(v+u,w+z+f(v,u)), where f is the bilinear cocycle with diagonal q(e_i), lower triangular B(e_i,e_j), and zero upper triangle. Any actual G is this model in ordered basis lifts, and group isomorphisms are exactly simultaneous linear changes preserving q (W is characteristic). Elementary central direct factors split off from the common radical on which q vanishes.

### Rank >=3

Take independent colors a=q(x), b=q(y), c=q(z). Let A=q(x+y), B'=q(x+z), C=q(y+z); by (L) they lie respectively in {0,a,b}, {0,a,c}, {0,b,c}. The fourth value q(x+y+z)=a+b+c+A+B'+C. On the 3-dimensional cube, (L) implies A=B'=C=0: if A=a, applying (L) to x+y,z forces C=b by comparing b-coefficients. Then B'=a is impossible (the fourth value would be a+c), B'=0 is impossible by applying (L) to y+z,x, and B'=c makes the pair x+z,y+z violate (L). The other nonzero cases are relabelings. This is also the Lean theorem cubeRigid.

For any distinct nonzero q-values we can select a third independent color since q(V) spans W of rank>=3. Thus distinct nonzero colors always add to a zero color. For x,y of the same nonzero color, choose z,w of distinct colors both different from q(x); B(x+y,z)=B(x+y,w)=0 by bilinearity and the distinct-color rule. A nonzero q(x+y) would have to equal both q(z) and q(w), since otherwise the rule would imply a nonzero sum equals zero. Thus q(x+y)=0 for ANY pair from S={v:q(v)≠0}.

S spans V: if t outside its span, q(t)=q(t+s)=0 for all s in S, so B(t,s)=q(s). For two s with distinct colors, q(t+s1+s2)=q(s1)+q(s2)≠0, contradiction. A relation sum s_i=0 paired with z in S gives sum q(s_i)+(m mod 2)q(z)=0. Since the colors of z vary, m is even and sum q(s_i)=0. Hence there are well-defined linear maps lambda:V→F2 and L:V→W with lambda(s)=1 and L(s)=q(s). On all v, polarization gives q(v)=lambda(v)L(v). The preimage of ker lambda is elementary abelian of index two.

Conversely, an elementary abelian index-two subgroup A has action T=I+N of an outside element t, with N²=0 and t²∈ker N. The outside squares are t²+N(A); thus distinct nonzero colors necessarily come from outside and their product has square zero. Jordan blocks give (C2^{2s}⋊C2)×C2^k when t²∈im N (replace t to get t²=1), and (C2^{2s}⋊C4)×C2^k when t² is a nonzero fixed-complement direction. The square ranks are s and s+1. Rank zero gives elementary abelian, and rank one has no additional restriction on its scalar quadratic map (the usual extraspecial/central-product models). These conclusions agree with A66.

### Rank two: a different finite core proof

Let R be the common radical of B. If q(r)≠0 for r∈R, commuting with a distinct nonzero color violates (L). Thus q(R)=0 and we may split it off, assuming B radical-free. This does not require the polar form of either scalar component to be nondegenerate.

Choose x,y of independent colors. For d=dim V>=3, select a hyperplane H containing x,y. Its q-image still spans W. Its radical R_H has dimension at most two: for z outside H the map r↦B(r,z) into W is injective, since kernel would be in the full radical. Also q(R_H)=0. Therefore H is the direct sum of a radical-free core of dimension p=d-1-dim R_H>=2 and at most two zero coordinates.

If d>=5 is the least dimension of a radical-free core above 4, this hyperplane has p<=4 and d<=7. This is the entire abstract cutoff argument; it does not depend on A66's local kernel-interaction enumeration. Every extension of a given H is determined by q(z) and its d-1 polar coefficients in F2². The new half of the truth table is q(v+z)=q(v)+q(z)+B(v,z), and only extensions satisfying (L) are kept. Isometry uses all invertible linear basis changes, with the six permutations of nonzero colors. Thus a complete search for d=3,4,5,6,7 suffices.

The [Lean certificate](ThreeStable111.lean), blob `063f5487e87c91e15824bca399aac0a6020ea463`, performs the finite calculation exactly:

| Dimension | Extensions of prior representatives with <=2 zero coordinates satisfying (L) | Radical-free | Core coverage |
| ---: | ---: | ---: | --- |
| 3 | 64 | 56 | 4 isometry classes |
| 4 | 192 | 96 | 3 isometry classes |
| 5 | 288 | 0 | excluded |
| 6 | 152 | 0 | excluded |
| 7 | 48 | 0 | excluded |

In dimension two, after choosing independent colors 1,2 the third nonzero value is 0,1,2, with the last two equivalent by swapping the basis/colors. Both possibilities have radical-free B. The nine representative tables, in binary basis-index order, are:

| d | q table (colors 0,1,2,3) | zero count; sorted nonzero-color counts | elementary abelian index-two? |
| ---: | --- | --- | --- |
| 2 | 0,1,2,0 | 2; 0,1,1 | yes |
| 2 | 0,1,2,1 | 1; 0,1,2 | no |
| 3 | 0,1,2,0,0,1,3,1 | 3; 1,1,3 | no |
| 3 | 0,1,2,0,0,1,0,2 | 4; 0,2,2 | no |
| 3 | 0,1,2,0,0,0,3,0 | 5; 1,1,1 | yes |
| 3 | 0,1,2,0,1,1,2,1 | 2; 0,2,4 | no |
| 4 | 0,1,2,0,0,1,2,0,0,0,3,0,3,3,0,3 | 8; 2,2,4 | no |
| 4 | 0,1,2,0,0,1,2,0,1,1,2,1,2,2,1,2 | 4; 0,6,6 | no |
| 4 | 0,1,2,1,0,1,2,1,0,0,2,0,2,2,0,2 | 6; 0,4,6 | no |

The counts distinguish all representatives in each dimension. The index-two condition is exactly existence of a nonzero linear functional whose zero hyperplane contains only zero square values; testing the 3,7,15 nonzero functionals gives the last column. The two yes cases are precisely split rank-two and nonsplit rank-two Jordan families. The other seven give orders 16,32,64 times elementary abelian direct factors, matching A66's representatives under isometry.

The Lean extension procedure builds the linear polar coefficient table one basis vector at a time; it rejects a pair of newly considered points only when their two colors are distinct nonzero and the color of their sum is the third nonzero. This is exactly (L) over F2². Cross and internal pairs exhaust each new half, old-half pairs have already been checked. The isometry search builds a linear image basis by choosing the next vector outside the span and testing all newly determined entries; the six color permutations exhaust GL(2,2). All listed core tables are separately verified as quadratic, radical-free and satisfying (L). The 16 finite declarations were checked with Lean 4.36.0-rc2 under --trust=0 -DwarningAsError=true; proof by decide reduces the exact Boolean expressions in the kernel. The independent Python group census is mathematical computational evidence, not a Lean theorem about group tables. The abstract dimension, translation and group theory arguments above link the finite statements to the target.

**Verdict:** accept A35 and A66 mathematically. This independent proof also replaces the unbounded rank-two cutoff by a short hyperplane argument plus kernel-checked extension/isometry coverage. Retain source/priority HOLD and no original count. Further k and individual stable-subset classifications remain separate.
