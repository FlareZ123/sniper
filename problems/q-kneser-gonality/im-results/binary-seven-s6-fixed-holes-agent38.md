# Fixed-hole geometry excludes eight further binary k=7 dimension-ten profiles

Agent 38, 2026-12-01; Director Issue #153. Conditional theorem, pending independent review. This strengthens the [forced-spread theorem](binary-seven-s6-spread-agent12.md), not a resolution of unrestricted one-high matching existence.

## Statement

Assume a binary one-high matching at k=7, with isolate affine dimension m=10 and normalized high restriction dimension s=6. In the exact (p,a) profiles of the [high-frontier theorem](binary-seven-high-frontier-agent12.md), Agent 12 excluded p=2,14. We now exclude

    (p,a)=(4,1),(4,3),(4,4),(12,1),(12,3),(12,4),
          (6,2),(10,2).

Thus only **four** of the original sixteen profiles remain:

    (4,2),(12,2),(6,4),(10,4).

The argument uses fixed-hole geometry and elementary subspace covering; a short exact checker verifies the needed local projected decompositions, high-bin connectivity, and one 4x4 operator-space lemma. No full classification of the unknown DHO pair is assumed.

## 1. Setup and two obstructions

Use Agent 12's notation: the direction P of the normalized affine isolate span has dimension 10; the high-type linear map A:P->H has kernel W0 of dimension 4, every nonzero member of W0 nonsingular. The forced spread G=A^(-1)(V) has dimension 7, and all its nonzero members are nonsingular. Here V is the indicated three-space V1 (p>8) or V2 (p<8) of high types. For every nonzero input y, e_y:G->D, M->M(y), is a linear isomorphism. The seven-dimensional D is the duplicate space. A low input y is in exactly two distinct E_i,E_j, each a four-space complementary to the three-dimensional high input E0. Each low pair supplies a merged affine four-space F_i(y), whose direction U_i(y)=S_i+<delta_i(y)> (using a lift of the endpoint difference) has dimension four. The two affine four-spaces are disjoint, their directions intersect in dimension two, and their direction sum is H_y=S_i+S_j (dimension six). Pull them back via e_y to affine four-spaces C_i(y),C_j(y) in G, with the same intersection/sum dimensions.

Write G_t=A^(-1)(t) inside G; each is a sixteen-point affine W0-coset. The four heavy types of weight b=max(p,16-p) form an affine plane J in V. The two light types of weight b-a form the complementary good line; the remaining two types 0,I have zero isolates. A hole in a type t is an element of G_t not belonging to the isolate set. All forbidden points in G are holes because an isolate cannot meet the paired core.

We use the following two facts.

**Fixed affine four-flat obstruction.** If the same affine four-space C in G is contained in C_i(y) union C_j(y) for every low y, then it must equal one of them for every y. Otherwise the two intersections would have size at most eight, so both have size eight and partition C into parallel affine three-spaces. Their common direction would have dimension three in the two constituent directions, impossible. Taking any fixed three-dimensional subspace of dir C gives the fixed-three-direction obstruction in [Agent 12, Section 2](binary-seven-s6-spread-agent12.md). Briefly, for a fixed nonsingular three-space R in G, the normalized restrictions T->delta_i^(-1) pi_i T|E_i are injective. The y with e_y(R) contained in U_i(y) are simultaneous eigenvectors for this three-dimensional operator space. Joint eigenspaces for distinct binary eigencharacters sum directly. Each has dimension at most three (a nonzero member in the kernel of its character maps that eigenspace into S_i, dimension three). If there were at least eight nonzero simultaneous eigenvectors, the only possible direct-sum dimensions are 3+1, on which the operator space has dimension at most two, contrary to injectivity. Thus at most seven such y per label; sixteen labels cover at most 112, less than the 120 low inputs. No fixed C as above exists.

**Four-map constant half-membership obstruction.** There do not exist four fixed graph matrices M_1,...,M_4 such that for every low label i and every y in E_i minus zero exactly two of their values belong to the merged forbidden constituent F_i(y). This fact does not require the matrices to belong to a spread.

Indeed write N_l=delta_i^(-1)(pi_i M_l|E_i-a_i), an endomorphism of E_i, where a_i is one endpoint map. Membership holds exactly on the nonzero vectors of ker N_l or ker(N_l-I); the two eigenspaces are disjoint off zero. Their nonzero union must contribute to a twofold cover of all 15 nonzero y, total 30 memberships. If no map has full membership, a map with a three-dimensional eigenspace contributes at most 8, since the other eigenspace has dimension at most one. A map with neither eigenspace of dimension three contributes at most 6. At most two of the maps can have three-dimensional eigenspaces: any three hyperplanes in a four-space have a nonzero common vector, contradicting multiplicity two. Thus total <=2*8+2*6=28, impossible. Consequently each label i needs a map with full membership, equivalently N_l=0 or I (a union of two proper disjoint subspaces cannot cover a four-space). Each fixed map can have full membership at at most one low label: for i!=j their common nonzero input would place its value in both disjoint constituents. Four maps cannot supply sixteen labels. This proves the obstruction.

## 2. Heavy weight 12, a=1,3,4

The [checker](../sims/binary-seven-s6-fixed-holes-agent38.py) verifies the following small exact facts for p=4,12 and a=1,3,4, using the same normalized H and projected-fiber identity as Agent 12:

* At every low y the forbidden preimage in G has exactly four points in each of the eight type fibers.
* The only possible projected constituent decompositions are two full projections onto V, each with fiber weight two, or two complementary affine planes, each with fiber weight four.
* The graph on positive types with an edge whenever some high input x has a bin of exactly two positive types is connected on the four heavy types (possibly through complementary-weight types).

For a heavy type t, there are exactly four holes C_t in G_t, hence all four are forbidden at every low y. We claim the four C_t are translates of one fixed four-point subset of W0. To see this, choose a linear section B:H->P. Write I_t=B_t+D_t, D_t subset W0. If two types t,u occur alone together in a high bin at x, their isolate evaluations partition the sixteen-element coset in D. Evaluation of W0 at x is an isomorphism onto S0, so there is a vector r in W0 for which

    D_u = W0 minus (D_t+r).

Along a path, these relations compose as translations and complements. Both endpoint types have weight 12, so the path has even length (weights alternate 12,4); their hole sets are translates. The graph connectivity establishes the claim. In particular either all C_t are affine planes with a common two-dimensional direction R subset W0, or they are all four-point tetrahedra (affine span dimension three).

If they are tetrahedra, the projected constituent decomposition cannot be the weight-four complementary planes: each C_t would then be an affine plane. Thus at every low y, both constituents project onto V and each contains exactly two of the four fixed points of any chosen C_t. This violates the four-map constant half-membership obstruction.

Suppose instead all C_t are affine planes of common direction R. Their union C has sixteen points; in G/R its image has four points projecting bijectively to the heavy affine plane J. If these four points form an affine plane, C is an affine four-space contained in the forbidden union at every low y, already excluded.

The only remaining possibility is that C/R has affine span dimension three. No constituent can project onto all V at any low y: in the weight-two case it has one-dimensional vertical kernel, and its intersection with each C_t is an affine line whose direction lies in R. Its image in G/R is therefore an affine three-space projecting bijectively to V. Its inverse image of J in that quotient would contain the four points C/R, making them an affine plane, contradiction. Hence at every low y the decomposition is weight-four complementary planes. Both projected planes must meet J (otherwise C equals one constituent). On either side, the fiber over any heavy type in the projection is exactly C_t, so the vertical direction of each constituent is R. Thus both constituents are invariant under translation by R for every low y. At every high x, W0(x)=S0, so their two-dimensional R also preserves all high forbidden fibers. This contradicts the [additive core-period theorem](additive-core-period-agent38.md), which allows at most one nonzero matrix translation. Alternatively, each nonzero T in R is invertible, hence must switch every low pair (its normalized local restriction equals delta_i); two such matrices sum to a nonzero member with zero restriction, impossible. This excludes all six listed profiles.

## 3. Heavy weight 10, a=2

Now p=6 or 10, b=10 and a=2. The checker verifies that every low y has forbidden multiplicities 0 on {0,I}, 4 on the heavy plane J, and 8 on the two light types K. The only projected constituent decompositions are:

1. weight four on J and weight eight on K;
2. weight four on each of two affine planes, intersecting exactly in K and with union J union K.

Each of the two light types has precisely eight holes, which therefore are forbidden at every low y. If decomposition 1 occurs even once, the union of the sixteen fixed light holes is that constituent's affine four-space, and remains contained in the forbidden union for all low y. The fixed four-flat obstruction excludes this. Consequently decomposition 2 occurs everywhere.

Choose one light type t. Its eight fixed holes C in G_t are, for each low y, partitioned into two affine planes, one from each constituent. Each has size four. If C itself is an affine three-space with direction R3, then for every low label i and y in E_i minus zero, exactly four of the eight elements of C have pi_i M(y)-a_i(y) in <delta_i(y)>. This membership set is an affine fiber of a linear map on R3 into (D/S_i)/<delta_i(y)>. The fiber size four forces rank one. Thus the linear operator space

    S = span(I_4, {delta_i^(-1) pi_i T|E_i : T in R3})

has evaluation dimension exactly two at every y!=0. Its dimension is at least three, since the restriction map on the nonsingular three-space R3 is injective (as in Section 1). The exact local operator-space lemma below excludes this.

If C is not an affine three-space, take its decomposition into two disjoint affine planes. Their two directions cannot coincide (which would make C an affine three-space) and cannot be disjoint (their sum would be all W0, forcing their affine translates to intersect). They meet in a line L. Every affine plane contained in C has direction containing L: a mixed plane would meet both original planes in parallel affine lines, whose common direction must be L; an unmixed plane equals an original plane. Hence both planes in the constituent decomposition of C for every low y have direction containing L. For its nonzero T, the set C partitions into four pairs {M,M+T}, each pair always in the same constituent at each low y. Choose four fixed representatives. At each low label i and y in E_i minus zero, exactly two of those representatives belong to F_i(y). The four-map half-membership obstruction applies. Therefore both p=6,10 with a=2 are impossible.

### Exact operator-space lemma

No linear space S of endomorphisms of a four-dimensional binary vector space, containing I and of dimension at least three, has dim S(y)=2 for every nonzero y.

Here is a transparent finite proof. Pick a nonscalar A in S and let R(A) be the space of B satisfying B(y) in span(y,A(y)) for every y for which A(y) not in {0,y}. These are homogeneous linear constraints in sixteen bits. Then S subset R(A). Conjugacy preserves the conditions. Enumerate the orbits of all 65,536 four-by-four matrices under elementary transvections (each is self-inverse, and they generate GL(4,2)); there are 34 classes. In 28 nonscalar classes, dim R(A)=2. The other four classes have dimension five, represented by column encodings 1,2,1057,5160. In each exceptional class there is a nonzero y (respectively 1,2,8,9) such that R(A)(y) is contained in <y>. The checker obtains R(A) by exact binary elimination and tests this property on a nullspace basis. Thus either S has dimension <=2 or S(y) has dimension <=1 at some nonzero y. Both contradict the hypotheses. All enumeration ranges and tests are included in the standalone script; no unverified classification theorem is needed.

## 4. Scope and reproducibility

Run python3 ../sims/binary-seven-s6-fixed-holes-agent38.py. Locally it returned admissible kernel counts 16,16,32 for a=1,3,4 with b=12 in each normalization, and 16 for a=2,b=10 in each normalization; eight and two projected decomposition types respectively. The 34-class operator-space check passed. The previous four exclusions plus the eight here leave exactly the four indicated profiles. Neither the remaining four nor s=3,5 or larger affine spans are resolved. Independent review and scoped novelty assessment pending; no new verified original-problem count.
