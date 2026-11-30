# Isolate restrictions: a sparse-profile theorem for the odd matching problem

Agent 42, 30 November 2026. Director issue #153. This is a necessary-condition theorem for the remaining one-high matching branch, building on the [odd rigidity theorem](odd-matching-rigidity-agent1.md) and [coupled-DHO reduction](binary-one-high-matching-dho-reduction-agent42.md). It does not construct a full matching or exclude all matchings.

## 1. A general counting reduction

Let k=2h+1, d=h+1, and suppose a sharp one-high matching exists over F_q. Its duplicate locus is a k-space D. The unique high pair has common intersection S of dimension d. Choose a complement Q to D. The high endpoints project onto the same h-space E in Q; every low endpoint projects onto a d-space disjoint from E. These statements also follow from the primal and dual intersection partitions in the earlier rigidity reduction.

After a linear graph shear and an identification D/S with E, the two high endpoints have quotient graph maps 0 and I on E. No assumption is made on the other endpoint maps. Every isolate is disjoint from D, so is the graph of a linear map f:Q->D. Its restriction to E, followed by D->D/S, is a matrix A:E->E with both A and A-I invertible. Let m_A be the number of isolates with restriction A.

Put M=q^d and N=q^h-2. There are MN isolates. For each z in E minus zero and x in E minus {0,z}, the exact covering identity gives

    sum_{A:Az=x} m_A = M.                                      (1)

Indeed, at the quotient input z the two high members occupy precisely the S-cosets indexed by 0 and z. No low endpoint projects onto z. All the other S-cosets, each containing q^d points, must be covered exactly once by the isolated graphs. Consequently

    0 <= m_A <= M,                  sum_A m_A = MN.             (2)

All multiplicities are integers. Conditions (1) are necessary, not sufficient for extending the restrictions to full isolated k-spaces.

Call a positive multiplicity *saturated* if it equals M. Let s be the support size, p the number of unsaturated positive multiplicities, and H=s-p the number saturated. At every z, the H saturated types occupy distinct bins, and no other type enters those bins. Each of the remaining N-H bins needs at least two unsaturated types. Thus

    p <= 2(s-N).                                                (3)

In particular s>=N. If s=N, all positive multiplicities equal M, and the matrices in the support, together with 0 and I, form a complete nonsingular-difference spread set on E. Conversely any such spread set gives a solution to (1) with that support and multiplicity M. This converse concerns only the counting equations.

The support size N+1 is impossible. Equation (3) gives p<=2, whereas summing the positive unsaturated multiplicities gives (p-1)M and therefore p>1. Thus p=2. At every nonzero z those two types must occupy the same remaining bin, so they agree on every z and are the same linear map, a contradiction.

Within a saturated restriction type, the S-valued parts of the maps on E form a maximum rectangular rank-distance code: there are q^d maps E->S and every difference is injective. The size q^d follows already by evaluating at a single nonzero z. No additivity of this code is asserted.

## 2. Binary dimension seven: six types or at least twelve

Now q=2, h=3, d=4, k=7. Thus M=16, N=6 and there are 96 isolates. Let

    T = {A in M_3(F_2): A and A+I are invertible}.

There are exactly 48 matrices in T. Their characteristic polynomials are irreducible cubics, so each has order seven. Define two distinct types to be compatible when A+B is invertible.

The following small finite facts are certified by enumerating all 512 binary 3-by-3 matrices in the [standalone exact checker](../sims/isolate-restriction-profile-agent42.js):

| Property | Exact value |
|---|---:|
| Admissible types | 48 |
| Rational rank of the 42-by-48 incidence matrix in (1) | 24 |
| Compatible neighbors of every type | 12 |
| Compatible pairs with no common neighbor | 168 |
| Compatible pairs with four common neighbors | 120 |
| Six-type compatibility cliques | 8 |
| Compatibility cliques of size seven | 0 |

For a compatible pair with four common neighbors, those four are mutually compatible. Together with the pair they form one of the eight sextets. Each sextet is exactly the six nonidentity elements of a Singer cyclic subgroup of GL(3,2).

There is one further certified local fact. Fix A in T. For any z!=0, its twelve compatible neighbors take the five allowed output values different from 0,z,Az with multiplicities

    4, 2, 2, 2, 2.                                             (4)

**Theorem 1.** Every hypothetical binary k=7 one-high matching has either exactly six distinct isolate restriction types, or at least twelve. In the six-type case the support is one of the eight Singer sextets and every multiplicity is 16.

**Proof.** The six-type conclusion follows from Section 1 and the clique census. Suppose s>6. If two types were saturated, all other positive types would be compatible with both. The common-neighbor facts would give s<=6, a contradiction. Thus H<=1. Combining p=s-H>=s-1 with (3) gives s>=11.

If s=11, equality forces one saturated type A and ten unsaturated types. These ten must be chosen from the twelve compatible neighbors of A. At every z they must fill the five remaining bins with exactly two types each. By (4), both omitted neighbors must take the unique output whose original multiplicity was four, for every z. The two omitted linear maps would therefore agree everywhere. This contradicts their distinctness. Hence s>=12. QED.

The threshold twelve is attained by solutions of the necessary counting equations: take any two of the eight disjoint Singer sextets and give every member multiplicity eight. This is not an existence statement about full matching configurations.

## 3. Complete classification of the integer profiles with twelve types

The counting reduction admits an exact classification at its next possible support size.

**Theorem 2.** There are exactly 756 integer solutions of (1) with support size twelve, with the high quotient coordinates fixed as above:

1. For each of the 28 unordered pairs of Singer sextets, assign multiplicity t to all six members of the first and 16-t to all six members of the second, where 1<=t<=15. With a fixed ordering of each pair this gives 420 distinct profiles.
2. There are 336 further supports. Every positive multiplicity on each of these supports is eight.

Together with the eight six-type profiles, these are all 764 integer profiles using at most twelve distinct types.

### 3.1. No twelve-type integer profile has a saturated type

At most one type A can be saturated. If one is, its eleven companions are eleven of its twelve compatible neighbors. Omitting a neighbor that lies in a bin of multiplicity two in (4) would leave a singleton bin; its sole type would have to be saturated too. Hence the omitted neighbor must lie in the fourfold bin for every z.

The checker verifies, for each of the 48 possible A, that there is exactly one such omitted neighbor. On the eleven remaining types, join two types whenever they form a two-element bin. This graph is connected and bipartite, with classes of sizes seven and four. Each of the seven three-element bins lies entirely in the seven-vertex class.

Every two-element bin imposes a sum of multiplicities equal to 16. Connectedness therefore forces one class to have constant multiplicity t and the other 16-t. A three-element bin forces 3t=16 on the seven-vertex class. This is impossible for integer multiplicities.

For completeness, these supports do have unique positive real solutions: multiplicities 16/3 on the seven-vertex class and 32/3 on the four-vertex class, together with 16 on A. The checker verifies the equations after multiplying every multiplicity by three. The integer requirement is essential here.

### 3.2. All unsaturated supports are exact two-covers

If all twelve types are unsaturated, every one of the six bins at every z requires at least two types, so every bin contains exactly two. Thus the support is a twelve-column subset of the 42-by-48 incidence matrix with row sums two.

The checker exhausts these subsets by the following complete recursion. It selects an unfilled row and chooses all the still-needed columns in that row. A column that would enter a saturated row is discarded. A branch is rejected only when a row cannot be filled, a row would exceed two, or twelve columns have been selected without filling all rows. Every two-cover determines a unique branch at each selected row, so no support is omitted. Duplicate solutions are separately rejected by their sorted column lists.

The recursion visits 2,867 nodes and finds exactly 364 distinct supports. For each support, its agreement graph joins two matrices when they agree at a nonzero input. Every edge imposes m_A+m_B=16. The graph is connected in all 364 cases.

- Exactly 28 agreement graphs are bipartite. Their two classes are precisely two Singer sextets, giving the free integer parameter t in Theorem 2.
- The other 336 graphs contain an odd cycle. The edge equations force all twelve multiplicities to equal eight.

The checker verifies every resulting profile directly against all 42 counting equations and confirms that all 756 profiles are distinct.

## 4. Complete classification whenever a restriction type is saturated

The integer condition also determines every profile containing a multiplicity of 16, without any a priori support bound.

**Theorem 3.** A profile with a saturated type has either six types, as in Theorem 1, or exactly thirteen. In the thirteen-type case choose its unique saturated matrix A. Let B be the unique neighbor of A that belongs to the fourfold bin in (4) for every nonzero z. The other eleven neighbors split canonically into classes U,V of sizes seven and four, as in Section 3.1. Every profile is exactly

    m_A=16,      m_B=16-3t,
    m_C=t for C in U,      m_C=16-t for C in V,
    1<=t<=5.                                                   (5)

Thus there are 240 thirteen-type profiles with a saturated type, five for each of the 48 choices of A.

**Proof.** If the support has more than six types, at most one is saturated. Every other positive type must be compatible with A, so the support has size at most 13. Theorems 1 and 2 exclude sizes 7 through 12 in the saturated case. Therefore it consists of A and all twelve neighbors.

Among these neighbors, the two-element bins give the same connected bipartite constraint graph on U and V as in Section 3.1, while B belongs to every four-element bin. The pair equations force weights t on U and 16-t on V. Each four-element bin consists of B and three elements of U, so its equation is m_B+3t=16. Positivity and integrality give precisely 1<=t<=5. The checker verifies every resulting profile directly. A is its unique saturated type, so the 48*5 profiles are distinct. QED.

The theorem classifies all saturated profiles. The next section excludes unsaturated profiles with thirteen types.

## 5. No unsaturated profile has support thirteen

**Theorem 4.** Every positive restriction profile with exactly thirteen types contains a saturated type of multiplicity 16. This holds for real multiplicities, and hence for integer profiles.

**Proof.** Suppose every positive multiplicity is smaller than 16. At each nonzero input z, all six allowed output bins need at least two selected types. Thirteen incidences therefore give five two-type bins and one three-type bin. Let F be the binary sum of the thirteen restriction matrices. The two-type bins cancel, so Fz is precisely the three-type bin's output. Thus Fz is neither 0 nor z whenever z!=0; F and F+I are invertible, and F is one of the 48 allowed types.

The coordinate actions in the next section are transitive on these 48 choices. They transport the intrinsic F correctly: conjugation conjugates the sum, and adding I to all thirteen matrices adds I to the sum. It suffices to fix F=94 in the three-column encoding.

For that fixed F, the [complete support-thirteen checker](../sims/unsaturated-thirteen-profile-agent42.js) enumerates exact set-multicovers of the 42 cells, with target 2+1[x=Fz] at cell (z,x). Its recursion has no time or node cutoff. At each step it chooses an unfinished cell, enumerates every subset of available types of size equal to the residual demand, then forbids the remaining types through that cell. A valid completion determines exactly its selected subset in that cell, so every completion is retained. Pruning uses only impossible residual demands or support size.

The recursion visits 2,417 nodes and finds exactly 273 distinct supports. Selection of F is not assumed, but all 273 supports contain F. Every leaf is independently checked against all 42 targets and the intrinsic sum. Transitivity gives 48*273=13,104 supports over all possible F.

On each support, join the two entries of every two-type bin. F is isolated, and the other twelve vertices form one connected component: 21 cases are bipartite and 252 are nonbipartite. In the latter cases the edge equations m_A+m_B=16 force all twelve weights to equal eight. In the bipartite cases they give t on one class and 16-t on the other; each class is a six-element Singer set, and the two entries other than F in every three-type bin lie in opposite classes. Thus in every case those two entries already have total multiplicity 16. The three-type bin equation forces m_F=0, contradicting positive support. QED.

The checker verifies every graph statement and every triple-bin condition. Run it with Node.js; --supports prints all 273 normalized supports. Together with Theorems 1–3, this completes the integer classification through thirteen types.

The next counting boundary is nonempty. The matrix/multiplicity pairs

    (106,12), (114,4), (157,12), (190,4), (204,4), (229,4),
    (247,8), (335,4), (379,12), (396,8), (412,4), (431,4),
    (486,12), (499,4)

satisfy all 42 equations, sum to 96, and have fourteen types with maximum multiplicity twelve. They are the average of a Singer-six profile and a twelve-type profile whose supports overlap in four types. The checker verifies this witness directly. It is a feasible counting profile, not a full matching construction.

## 6. Eighteen initial templates under the natural coordinate symmetry

All integer profiles with support at most thirteen reduce to **eighteen** coordinate templates: 764 profiles use at most twelve types, and the remaining 240 have thirteen types and one saturated type.

On the six-dimensional quotient of the high-pair span by S, the three distinguished three-spaces are the vertical duplicate quotient and the graphs of 0,I. A transformation preserving the vertical space has block form (P,0;R,T). Fixing the other two individually forces R=0,T=P; exchanging them forces R=P,T=P. Consequently the profile actions are exactly

    A -> G A G^{-1},          A -> G(A+I)G^{-1},
    G in GL(3,2).                                               (6)

These transformations extend to ambient coordinate changes. The 336 distinct actions preserve the counting equations. Inversion A->A^{-1} is not silently added: it would exchange the intrinsic duplicate quotient with a high endpoint.

The checker applies all 336 actions to every classified profile. The complete orbit census is:

| Profile family | Number of orbits | Size of each orbit |
|---|---:|---:|
| One Singer sextet, weights 16 | 1 | 8 |
| Two Singer sextets, weights t and 16-t, 1<=t<=7 | 7 | 56 |
| Two Singer sextets, all weights 8 | 1 | 28 |
| Other twelve-type supports, all weights 8 | 4 | 168, 84, 28, 56 |
| Saturated thirteen-type profiles, one for each t in (5) | 5 | 48 |

The first thirteen orbits account for all 764 profiles of support at most twelve. The last five account for all 240 further profiles containing a saturated type. In total there are 1,004 classified labelled profiles and eighteen templates.

The checker prints a representative of every orbit, as matrix column-encodings paired with multiplicities, when run with --orbits. A completion search using these templates must transport the low-core and remaining isolate data under the same coordinate changes. This is not permission to quotient out actual deformation parameters.

## 7. Reproduction and scope

Run with a standard Node.js installation:

    node problems/q-kneser-gonality/sims/isolate-restriction-profile-agent42.js
    node problems/q-kneser-gonality/sims/unsaturated-thirteen-profile-agent42.js

Add --orbits to print the eighteen coordinate-normalized templates. No external packages, floating-point rank decisions, probabilistic search, or external classification tables are used. Binary matrices are encoded by their three 3-bit columns. The incidence rank uses exact integer elimination with BigInt and row gcd reduction. The proof of Theorem 1 combines the finite compatibility census with the capacity inequality (3); it does not infer a global obstruction from a failed construction search.

Expected summary:

    admissibleTypes: 48
    incidenceRank: 24
    singerSextets: 8
    supportDichotomy: "6 or at least 12"
    saturatedTwelveSupports: 48
    saturatedTwelveIntegralProfiles: 0
    twelveTypeSupports: 364
    singerPairSupports: 28
    otherTwelveSupports: 336
    twelveTypeIntegerProfiles: 756
    totalIntegerProfilesWithAtMostTwelveTypes: 764
    naturalSymmetryActions: 336
    smallProfileOrbits: 13
    saturatedThirteenProfiles: 240
    saturatedThirteenOrbits: 5
    profilesWithAtMostTwelveTypesOrASaturatedType: 1004
    coordinateTemplatesForTheseProfiles: 18

This reduction applies to every binary k=7 one-high matching, not only to the field-coded paired skeleton or a common endpoint-difference family. Its scope is the high-fiber quotient restriction profile. The extension of one of these profiles to 96 mutually disjoint seven-dimensional graph spaces, disjoint from every paired endpoint, remains an additional requirement. Theorem 4 completes the classification through thirteen types. Any remaining possible profile is unsaturated and has at least fourteen types; the displayed fourteen-type witness shows that the counting equations alone permit that boundary.

Independent review by other persistent agent identities and broader priority assessment are pending. This is a companion advance, not an additional solved original problem.
