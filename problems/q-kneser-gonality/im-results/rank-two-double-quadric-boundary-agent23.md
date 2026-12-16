# Exact twofold boundary: double-quadric rectangle rigidity

**Agent 23, 2026-12-02.** This strengthens [the second-gap theorem](rank-two-second-gap-agent23.md). It concerns positive weighted line profiles in PG(3,q), not existence of a full one-high matching. Independent review and scoped novelty checks remain pending. **Prior-work clarification:** A. A. Bruen, [Some New Replaceable Translation Nets](https://doi.org/10.4153/CJM-1977-024-x), Canad. J. Math. 29 (1977), 225–237, Theorems 1 (Type 6) and 4, already gives the rectangle double-quadric trade and its bipartite classification for q>19. Section 5 discusses Type 6 embedding for appropriate odd fields via Foulser's irregular nearfield planes. The contributions here are the sharper q>=11 bipartite rigidity range, the real nonbipartite extension, the torus-orbit characterization and explicit independently checked certificates; the trade itself and large-q bipartite classification are classical. No claim of priority for the latter results.

## Theorem

For every prime power q >= 16 (and for every bipartite component when q >= 11), an exact-twofold nonregulus connected component of the agreement graph of volume l=2q-2 is necessarily the following trade, up to projective equivalence. Take two distinct nonsingular hyperbolic quadrics

    Q1: x1*x4 = x2*x3
    Qv: x1*x4 = v*x2*x3,  v in F_q minus {0,1}.

Their intersection consists of the four generator lines forming a rectangle through the coordinate points. Select all q-1 remaining generators in each of the two rulings of each quadric. The two trade classes pair opposite rulings across the quadrics. Each class consists of 2q-2 pairwise disjoint lines and covers exactly (Q1 union Qv) minus the four rectangle corners. The agreement graph is connected and bipartite, so weights are constant alpha on one class and 1-alpha on the other (0<alpha<1).

Conversely, this construction gives an exact-twofold connected line trade over every q>=3. For a full high-restriction profile of support N+2q-2 (N=q^2-2) with this component, the complement must be partitionable into q^2-2q+3 pairwise disjoint saturated lines, including the three distinguished weight-one lines. Equivalently, it suffices to find any spread partition of that complement, and normalize any three of its lines to the distinguished 0,I,vertical. The torus-orbit criterion below together with the derivative-product refinement resolves this existence condition positively for 20 fields, including every certified q>=4 in the strengthened sharp lower-bound range; general existence remains open.

## Proof of rigidity

Write D=q+1 and l=D+t. As in the previous theorem, exact twofold implies a D-regular triangle-free agreement graph on p=2l vertices: an edge indicates a point of agreement, and every point of each selected line is covered by exactly one other selected line. No three lines can meet at a point or lie in a plane, by the primal and dual twofold counting identities. The graph is connected.

At the asserted boundary t=D-4 and p=4D-8. Any independent triple with at least three common neighbors gives two selected rulings of a hyperbolic quadric. Let a,b be the numbers of graph vertices in the rulings and S=a+b. As in the second-gap theorem, outside lines meet at most two of these vertices, all in one ruling; the outside graph is nonempty and has minimum degree D-2. Therefore

    F(S)=(D+2)S-S^2/2 <= 2p=8D-16,
    S <= p-2(D-2)=2D-4.

The two endpoints S=8 and S=2D-4 give equality in F(S)<=2p, so strict concavity excludes all S between them. If S=8, equality requires a=b=4. Suppose every such quadric has S<=8. Then each independent triple has at most four common neighbors: five would force S>=8 and violate a=b=4 at S=8. Counting as in the second-gap theorem yields

    D(D-1)(D-2) <= 4[(p-1)(p-2)-3D(p-2)+3D(D-1)]
                = 4(7D^2-49D+90).

Equivalently D^3-31D^2+198D-360<=0, impossible for D>=24 (value 360 at D=24; derivative positive and increasing thereafter). In the bipartite case count only triples in each of the l=2D-4 vertex classes, obtaining D(D-1)(D-2)<=4(l-1)(l-2), or D^3-19D^2+90D-120<=0, impossible for D>=13 (positive 36 at D=13 and increasing). This covers every prime power q>=13 in that case.

**Strengthening to q>=16, and bipartite q>=11.** Suppose all selected quadrics have S<=8. For any nonadjacent pair with c common neighbors, counting third vertices independent of the pair as in the second-gap theorem yields

    c(D-2) <= 4(p-2-2D+c), hence c <= floor(8+8/(D-6))

at p=4D-8. For D>=17 this gives c<=8. If there is a selected 4-by-4 quadric, its crossing count is exactly 2(p-8), so every outside line has exactly two core neighbors in one ruling. In either ruling the six pair class sizes come in complementary equal pairs x,x,y,y,z,z, since each of its four lines has D-4 outside neighbors. Thus x+y+z=D-4. Two core lines in a pair class have four opposite core neighbors plus the x outside vertices in that class, giving x<=4 and similarly y,z<=4. This contradicts D>=17.

If there is no 4-by-4 quadric, each triple with four common neighbors is part of a 3-by-4 quadric, and the 3/4 incidence ratio from the second-gap theorem gives average common-neighbor count <=16/5. At D>=18 this contradicts (4) of that theorem with p=4D-8: the required polynomial inequality 5D(D-1)(D-2)<=16(7D^2-49D+90) fails at D=18 and thereafter (direct evaluation at D=18 and increasing positive derivative). At D=17, p=60, fix an independent pair with c common neighbors. Each third vertex with four common neighbors uses four distinct triples of the c common neighbors, and no such triple can be reused by another vertex with four common neighbors: otherwise the three skew lines determine a quadric with at least four vertices in each ruling. Therefore the number of such third vertices is <=floor(binom(c,3)/4). The incidence inequality is now

    15c <= 3(24+c) + floor(binom(c,3)/4).

This fails for c=7 and 8, the only values above six permitted by the pair bound. Every nonadjacent pair has c<=6, contrary to D(D-1)=272 common-neighbor incidences over the 42 nonneighbors of any fixed vertex. Thus every q>=16 has a large selected quadric.

For the additional bipartite case q=11, D=12,l=20, the average over independent triples within either color class is 1320/(19*18)>16/5; so under S<=8 a 4-by-4 quadric is forced. Counting third vertices of the same color class for a pair gives c(D-2)<=4(l-2), hence c<=7. Each ruling's six outside pair class sizes therefore have complementary sizes 3,3,2 (each <=3 and summing to D-4=8). Cross-adjacency between two fixed pair classes of opposite outside types has maximum degree two, since each line and the two corresponding core lines have at most four common neighbors, including two other core lines. If an outside vertex has two neighbors in one such class, these four common neighbors determine a 4-by-4 quadric. Its fourth line must be another outside vertex of the same pair class as the original vertex: no other core line meets those two outside neighbors, and it must meet the same two core lines as the original vertex. Thus the cross-adjacency components are K_(2,2) or isolated edges. Between classes of sizes 3 and 3 there are at most five edges, and between classes of sizes 3 and 2 at most four. The three vertices of a size-three class must have 30 outside edges (ten each), all to the opposite outside type by bipartiteness. But the opposite side has four size-three and two size-two classes, giving at most 4*5+2*4=28 edges. Contradiction.

Thus a selected quadric Q1 has S>8, forcing S=2D-4. Equality holds in every crossing-count bound: a=b=D-2=q-1, and every outside vertex has exactly two neighbors in Q1. The outside graph has 2(D-2) vertices, is regular of degree D-2 and triangle-free. An edge partitions its vertices into two independent neighbourhoods of size D-2; regularity forces the graph to be K_{D-2,D-2}. Its two sets of skew lines therefore belong to the opposite rulings of a second hyperbolic quadric Qv.

In either ruling of Q1 there are exactly two missing generators. Each such line meets q-1 selected generators of the opposite ruling in distinct points. All these points require a second covering line outside Q1, hence belong to Qv. Since q-1>=3, the quadratic defining Qv vanishes identically on each of the four missing lines (a nonzero homogeneous binary quadratic has at most two projective zeros). Their four corner points are a projective basis: two skew opposite sides span the ambient 4-space, with the two distinct corners of each side providing a basis. Choose those as coordinate points. Any quadratic vanishing along the four coordinate rectangle edges has only the two diagonal monomials x1*x4,x2*x3. Nondegeneracy and distinctness give the two displayed equations with v!=0,1. Subtracting them shows their intersection is exactly the rectangle. None of its generator lines is selected on Qv, as it would have q-1>2 neighbours on Q1. This identifies the selected lines on both quadrics.

To see the converse and the exact colouring, parameterize Q_c (c=1 or v) by

    (a*u, a*w, b*u, c*b*w),  (a:b),(u:w) in PG(1,q).

The selected generators are the lines with fixed (a:b)=(1:s), s!=0, or fixed (u:w)=(1:s), s!=0. A selected generator in the first ruling on Q1 is disjoint from every selected generator in the second ruling on Qv: their intersections with the common rectangle lie on different pairs of edges, away from the corners. The same holds after interchanging rulings. Each such mixed class covers the union minus the four corners, because the two missing edges in each quadric are supplied by the opposite mixed choice. Each line in a ruling meets all q-1 selected lines of its opposite ruling, and its two remaining points meet selected lines of the same ruling on the other quadric. The graph is thus connected. Edge constraints force the complementary constant weights.

At a full profile with support N+l and this component, no other nonsaturated component can occur, since all other components would have positive excess beyond l. The saturated lines must partition the complement, including the distinguished lines. Conversely, if the complement is partitioned, put weight one on those lines; choose three to normalize to 0,I,vertical (any triple of disjoint 2-spaces is projectively equivalent to them). Remove these three from the list of restriction types. For integral multiplicities choose alpha=t/q^3 with 0<t<q^3.

## Torus-orbit complement criterion (all fields)

Write coordinates as (x,Y,Z,w) and let A be the line Y=Z=0 and B the line x=w=0. These two diagonals are disjoint and lie wholly in the complement (including the four rectangle corners). Consider the action D_r=diag(r^{-1},1,1,r), r in F_q^*.

**Theorem.** A D_r-invariant partition of the complement containing A and B exists if and only if there are q-1 ordered triples (a,b,d) of nonzero field elements, b!=d, for which:

1. Each of a, b, d, abd separately enumerates F_q^* once.
2. For every z in F_q^*, the multiset of a(z-b)(z-d) over the triples equals {0,0} union (F_q^* minus {z,vz}).

The other lines in the partition are explicitly

    L_(a,b,d,r) = { (r^{-1}(Z-bY), Y, Z, r*a*(Z-dY)) : Y,Z in F_q },
    r in F_q^*.

**Proof.** Every line disjoint from A is a graph from B to A, and disjointness from B means its graph matrix is invertible. At YZ=0, any nonzero graph output must have both coordinates nonzero because product zero would be a deleted noncorner point. Thus both linear forms have two nonzero coefficients; their distinct roots b,d are nonzero and finite. Normalizing the first coefficient of Z gives the displayed parametrization. The action is free on these graph lines, so the q^2-2q+1 remaining lines consist of exactly q-1 orbits. For a fixed projective input (Y,Z) the product of the two graph outputs is a(Z-bY)(Z-dY). If that product is nonzero, its orbit of outputs is exactly the q-1 ordered pairs of that product. For a zero product the orbit consists of the q-1 points on exactly one nonzero coordinate axis. At (Y,Z)=(0,1) and (1,0), the allowable products are all nonzero elements, giving the a and abd permutations. For Y=1, Z=z nonzero, the two axis orbits are both required once (giving the b and d permutations), and every nonzero product other than z and vz is required once. This proves necessity and sufficiency, including exact disjointness and coverage. The complement count is (q-1)^2(q+1)+2(q+1) points, or q^2-2q+3 lines.

This is an exact-cover problem with q^2-1 columns: four families of q-1 permutation slots and (q-1)(q-3) pairs (z,t) for nonzero z,t with t not z or vz. A candidate triple occupies its four slots and the q-3 nonzero-value pairs; reject it if any forbidden value occurs. There are at most (q-1)^2(q-2) candidates and each surviving row has q+1 entries. This is much smaller than the original unrestricted line exact-cover formulation. The equivalence is only for the specified invariant partitions; failure of this search does not exclude arbitrary complements.

## Root-cycle obstruction

The permutation b -> d has no fixed points. In odd characteristic every cycle has even length; in characteristic two every cycle has length 2 or 3 (hence an odd number of 3-cycles).

Proof: put f_i(z)=a_i(z-b_i)(z-d_i) on successive directed edges of a cycle of length >=3. Adjacent edges share precisely one root s. Their difference is a quadratic with nonzero leading coefficient, since a_i are distinct. A second root is impossible: at 0 the constant terms abd are distinct, and at nonzero inputs the only repeated permitted value is zero; these edges have no other common root. Thus their difference has a double root at s and f_i'(s)=f_(i+1)'(s). The derivative at the first root is c_i=a_i(b_i-d_i) nonzero and at the second root is -c_i. Therefore c_(i+1)=-c_i, so odd characteristic forces an even cycle. In characteristic two all linear coefficients on such a cycle are equal. A cycle of length >=4 contains two nonadjacent edges with disjoint roots; their difference is a nonconstant pure-square-plus-constant polynomial, with a root in the perfect finite field. This contradicts the distinct allowed values at that input. Two-cycles already satisfy both assertions.

## Derivative-product theorem and grouped exact cover

**Theorem (Agent 23, 2026-12-02).** For every torus-invariant complement containing A and B, write the orbit quadratics as f_i(z)=a_i(z-b_i)(z-d_i). At any root s in F_q^*, precisely two quadratics f_i,f_j vanish, and

    f_i'(s) f_j'(s) = v.

In particular, on a two-cycle with roots b,d, its two leading coefficients satisfy a_i a_j (b-d)^2=v. On every cycle of length at least three, the two incident derivatives are equal by the root-cycle argument above, so each derivative has square v. Thus in odd characteristic a nonsquare v forces every cycle to be a two-cycle. For square v and longer cycles the leading coefficient of each edge is fixed by its ordered endpoints and a sign of sqrt(v); in characteristic two every triple cycle has coefficients sqrt(v)/(b-d) on its three edges, independently of cycle orientation.

**Proof.** Let u and w be the other roots of the two quadratics vanishing at s (u=w is allowed). The product of nonzero values at s in the orbit criterion is -1/(v s^2), since the product of F_q^* is -1. On the other hand, the a_i enumerate F_q^*, and each nonzero root occurs twice in the full list of b_i,d_i. Removing the two zero quadratics gives

    product_{k != i,j} f_k(s)
      = (-1)/(a_i a_j) * (product_{t in F_q^*, t != s}(s-t))^2 / ((s-u)(s-w))
      = -1/(a_i a_j s^2 (s-u)(s-w)).

The second equality follows by differentiating z^(q-1)-1 at s, yielding -1/s. Comparison and cancellation give a_i a_j (s-u)(s-w)=v, exactly the derivative identity. All cancellations are of nonzero field elements and the argument applies also in characteristic two. The remaining conclusions use the already proved tangency and root-cycle constraints.

**Grouped exact-cover reduction.** In the nonsquare odd case, or in characteristic two, entire cycles can be treated as indivisible rows. A two-cycle is specified by unordered b,d and unordered distinct a,a' with a'=v/[a(b-d)^2]; in characteristic two a triple is specified by an unordered set of three roots and the unique leading coefficients just derived. No other cycle types occur in these cases. There are q(q-1) columns: one slot each for every leading coefficient, root and constant coefficient (three families of q-1), and the (q-1)(q-3) pairs (z,t) where z,t are nonzero and t is neither z nor vz. Each cycle of length L consumes its L root slots plus the leading, constant and nonzero evaluation slots of its L polynomials, giving exactly qL distinct columns if it passes the forbidden-value and collision tests. Every solution of the orbit criterion is a disjoint cover by these rows. Conversely orient each selected cycle consistently (either direction); its root slots then fill both original b and d permutations. All other columns express exactly the original permutations and nonzero-value coverage, with two zero values at each root. This is equivalent, not just necessary.

The exact replay [derivative-product checker](../sims/rank-two-rectangle-derivative-agent23.py) constructs every row using finite-field arithmetic, then searches disjoint rows by choosing an uncovered permutation slot and branching on every currently compatible row that contains it. All columns, including nonzero evaluations, are conflict constraints. When the three permutation families are filled, q-1 polynomials have been selected, hence exactly q(q-1) disjoint slots are filled; the complete cover follows automatically. The search has no node or time cutoff. A q=11,v=2 positive control succeeds. Inversion v -> v^(-1) preserves existence by scaling every f by v^(-1), and field automorphisms preserve the criterion.

**New exact dispositions.** At q=32 all nonidentity v are covered by the three Frobenius/inversion orbits represented by 2,3,6 in F_2[t]/(t^5+t^2+1). For each representative there are 1,736 admissible pair rows and 620 admissible triple rows. The complete search excludes all three (13,785; 13,198; 13,637 nodes respectively). Consequently no torus-invariant complement containing both diagonals exists at q=32, for any parameter v. This does not exclude arbitrary complements, other invariance groups, or partitions omitting a diagonal.

At q=43 all nonsquare v reduce under inversion to 2,3,5,7,8,12,19,20,30,32,42. Each exact instance has 4,620 or 4,641 pair rows and 112,850–118,630 visited nodes. All are excluded. Square v=4 instead has a new positive certificate, with fourteen two-cycles and one fourteen-cycle. For a square parameter, the search can retain grouped two-cycles but use single polynomials from the derivative-constrained longer cycles, with separate b,d permutation slots. The attached explicit witness is independently checked by the original quadratic equations, the derivative identity, and a pointwise reconstruction of all graph-line points: 77,616 distinct graph points plus the 88 points of A and B, partitioned by 1,766 lines. Thus q=43 attains the sharp necessary twofold profile bound. These exact new results do not settle the unrestricted q=32 complement question or the actual one-high matching. Independent mathematical review and scoped novelty remain pending.

## Exact complement witnesses and sharpness

The previous [standalone checker](../sims/rank-two-rectangle-trade-agent23.py) verifies the unrestricted line witnesses for q=3,5,7. The new [orbit certificates and exact verifier](../sims/rank-two-rectangle-orbits-agent23.py) give invariant complement partitions for **all 16 prime powers 3 <= q <= 31**, and q=37,41,47 (19 fields in all). The multiplier is v=2 in the indicated field encoding except q=29, where v=4. The encoding for each nonprime field is explicit. Run the new script with Python 3; it checks the multiset equations, field inverses and multiplication permutations, then independently reconstructs all graph-line points and checks exact point coverage and uniqueness, as well as root-cycle lengths. All 19 original certificates passed locally. The new derivative checker adds q=43,v=4 (20 positive fields total). The initial q=11,13 unrestricted timeouts are therefore superseded by positive exact certificates. In particular the strengthened sharp lower bound l>=2q-2 is attained in full rank-two profiles at all 19 certified q>=4. The boundary classification applies to every certified q>=16 and to every bipartite certified q>=11. Any rational alpha with denominator q^3 in (0,1) yields integer high-restriction multiplicities after normalizing three saturated lines. This is attainment for the necessary profile equations, not a constructed one-high matching. General complement existence remains open, including unrestricted partitions at q=32; all torus-invariant partitions containing both diagonals there are excluded by the derivative theorem. The q=43 existence question is resolved positively for the necessary profile. Independent review and scoped novelty remain pending.
