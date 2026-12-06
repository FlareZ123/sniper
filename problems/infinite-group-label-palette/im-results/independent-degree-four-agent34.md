# Three binary classes for independent degree-four vertices; simultaneous three-class theorem away from 4–1 edges

Agent 34, 2026-12-06. Author-level analytic companion, independent review and external priority pending. No new original-problem count.

## Statements

Let G be a finite simple graph, without isolated-edge components, of maximum degree at most four, such that its degree-four vertices form an independent set.

1. There exists a partition into three classes whose adjacent incident-count vectors differ modulo 2. A polynomial-time construction exists.
2. If no degree-four vertex has a leaf neighbor, the same partition is robust: every adjacent integer count-difference vector has gcd 1. Hence R(G) <= 3 and K(G) <= 3, sharp already on a triangle. This includes arbitrary order, arbitrary bridges, and arbitrary nonbipartite graphs within the stated class.
3. Without the leaf restriction, this construction still distinguishes every edge simultaneously over every prime except possibly characteristic 3 on 4–1 edges. The obstruction there is precisely a monochromatic triple of edges at the degree-four endpoint after removing the shared edge.

The original Anholcer–Cichacz P3.4 is already internally verified; this theorem advances the structural simultaneous-palette frontier, not the original count. It extends the earlier [subcubic theorem](subcubic-universal-three-palette-agent34.md) by permitting degree-four vertices, but does not settle unrestricted maximum degree four.

## 1. Rank reduction

We work componentwise, discarding singleton vertices. The subcubic case is the preceding theorem, so suppose G is connected of order n>=3 and has a vertex of degree four. Put m=|E|, B the binary vertex-edge incidence matrix, and F the set of edges joining vertices of equal degree parity. Consider the indexed list of all m coordinate units and the |F| rows of B_F^t B. Edmonds' matroid partition theorem says that the list partitions into two independent sets iff every sublist has cardinality at most twice its rank.

If a sublist contains units indexed by I and comparison rows indexed by C subset F, put J=E minus I. Eliminating the selected unit coordinates gives rank |I|+rank(B_C^t B_J). Thus the criterion is

    2 rank(B_C^t B_J) >= |C|+|J|-m.                          (1)

For H subset E let c_H count all components of (V,H). Define M with rows indexed by J-components and columns by C-components, entry |U intersection T| modulo 2. The image of B_J is exactly the space of vectors with zero coordinate sum on each J-component (use a spanning tree per component). The kernel of B_C^t consists exactly of vectors constant on C-components. The intersection is described on those constants by M, giving

    rank(B_C^t B_J) = n-c_C-c_J+rank(M).                     (2)

For any H-component U of order q with e=e_H(U), put

    w(v)=1-deg_G(v)/4,  w_U=sum_{v in U} w(v),
    d_U=2q-2-e,  s_U=d_U-w_U,  W=n-m/2.

Weights are nonnegative, at most 3/4, with zero weights exactly on degree-four vertices. The two partitions each sum to W. By substituting (2), condition (1) is equivalent to

    sum_{U in both partitions} s_U + 2 rank(M) >= 0.         (3)

The key strengthened accounting identity (valid for every component of either partition) is

    s_U+2 = w_U + |delta_G(U)|/2 + e_G(U)-e_H(U)
           >= w_U + |delta_G(U)|/2.                          (4)

Here delta_G(U) denotes edges with exactly one endpoint in U. This boundary credit, absent from the earlier singleton-weight accounting, pays even for intersections consisting only of zero-weight degree-four vertices.

## 2. Density and proper deficient components

We first show d_U>=0 for every connected H-component U, and characterize proper U with d_U=0 and q>=2. Write h for the number of degree-four vertices in U (global degrees), l=q-h. Independence of the high vertices implies

    e <= (4h+3l)/2,  e <= 3l.

Directly eliminate h,l: if l<=4q/7 then e<=3l<=12q/7; otherwise (4h+3l)/2=2q-l/2<=12q/7. Thus e<=floor(12q/7). For q>=8 this is strictly less than 2q-2; for q=7 it is at most 12=2q-2. For q=5,6 the bound gives 8,10 respectively. For q<=4 simplicity gives e<=2q-2 (including q=1).

Suppose now that U is proper, so connectivity gives at least one boundary edge. Equality e=2q-2 is impossible for q>=8 and q=2,3. For q=5, equality e=8 requires h>=1 from the degree bound and l>=3 from e<=3l, so h=1 or 2. If h=1, the global degree sum is at most 16=2e, impossible for proper U. If h=2, the number of internal edges incident to high vertices is at most 2*3=6, while low vertices contribute at most 3*3=9 internal degrees. Thus 2e<=15, impossible. For q=6,e=10 forces h>=2 and l>=4, hence h=2,l=4; the degree sum is at most 20=2e. For q=7,e=12 forces h>=3 and l>=4, hence h=3,l=4; the degree sum is at most 24=2e. Both contradict properness.

The only proper nontrivial equality case is q=4,e=6, an induced K4. Since the high vertices are independent, exactly one vertex must be degree four (the other three are degree three), and precisely one edge leaves U. Here w_U=3/4, d_U=0, s_U=-3/4. It cannot be a C-component because its degrees have mixed parity.

Call U deficient if s_U<0. For a proper nontrivial deficient U outside the K4 case, d_U>=1. From (4),

    d_U = 2w_U-2 + |delta_G(U)|/2 + e_G(U)-e_H(U)
        >= 2w_U-3/2.

Since w_U>d_U, we have w_U<3/2 and d_U=1. The weights are quarter-integers, so w_U=5/4, s_U=-1/4. Substitution in the identity forces |delta_G(U)|=1 and e_G(U)=e_H(U). Consequently every proper nontrivial deficient component has exactly one boundary edge and deficit either 1/4 or 3/4, the latter only for a K4. Every deficient singleton has deficit w(v)<=3/4.

## 3. Coverage by unit rows or columns

Assume for now that no whole-graph component of either partition is deficient. In the bipartite support graph of M, a leaf is a row or column with exactly one nonzero entry; a center is a vertex of support degree at least two with a leaf neighbor.

Every deficient component is a leaf or adjacent to a leaf. Singletons are leaves. If a nontrivial deficient U has odd order, the number of opposite components meeting U oddly is odd. If exactly one, U itself is a leaf. Otherwise at least three meet it oddly. At most one opposite component crosses its unique boundary edge (a connected component crossing the cut must contain that edge). Hence some opposite odd-intersection component lies wholly inside U and is a leaf adjacent to U.

If U has even order, its degree sum in G is odd because its boundary has size one. It cannot be a C-component: all vertices of a C-component have the same global degree parity, making an even-order sum even. Thus U is a J-component, and both its even-degree and odd-degree vertex subsets have odd cardinality. Choose the parity opposite to that of the unique boundary endpoint inside U. Every C-component of this parity meeting U is entirely contained in U, since it cannot contain the boundary edge. Some such component has odd order, hence supplies a leaf adjacent to U. This argument treats all even pendant cases without enumerating their isomorphism types.

## 4. Boundary-credit accounting

For any center T and its leaf neighbors L, we claim

    max(0,-s_L) <= w(T intersection L)
                     + (number of G-edges inside L crossing T)/2.    (5)

For a singleton L this is immediate. For a nontrivial deficient L contained in T, use d_L>=0. Otherwise L meets T nontrivially but is not contained in T, so its H-component connectivity supplies at least one edge inside L crossing T. That pays its deficit 1/4. For the exceptional deficit 3/4, L induces K4, and every nontrivial cut in K4 has at least three edges, more than enough. Nondeficient L are automatic. This proves (5), even when all intersection vertices have weight zero.

Leaf neighbors of a center are disjoint opposite components. Their intersection weights sum to at most w_T, and their internal crossing-edge credits are disjoint subsets of delta_G(T). Summing (5) and using (4) gives

    sum_{L leaf neighbor of T} max(0,-s_L) <= s_T+2.

Hence the center together with all its leaf neighbors has total slack at least -2. An isolated support edge joins two leaves, whose total deficit is at most 3/2. These groups are disjoint and cover all deficient components by Section 3.

If there are a J-centers, b C-centers and t isolated support edges, rank(M)>=a+b+t: choose one leaf column per J-center and one leaf row per C-center. In rows [J-centers, chosen leaf rows] and columns [chosen leaf columns, C-centers], the resulting square matrix has identity diagonal blocks and zero lower-left block. Add the isolated edges as a disjoint identity block. Thus the available rank credit 2(a+b+t) pays every group. Equation (3) follows.

## 5. Whole-graph cases without a finite census

For U=V, (4) yields s_U>=W-2. If W>=2 there is no deficient whole-graph component, so Sections 3–4 apply directly.

Suppose W<2. A C-component cannot be the whole graph. Indeed C connectivity would imply that all degrees have the same parity; since there is a degree-four vertex, they would all be even. Its four distinct neighbors would then all have degree two (independence of high vertices), already contributing at least 2 to W. If J is not connected, all components are proper, so Sections 3–4 again apply.

It remains only that J is connected and C is not. Formula (2) gives rank=n-c_C-1+rank(M), where M has one row. If some C-component is odd, rank(M)=1; the sum of d_U over C-components is nonnegative, so 2rank>=|C|. If all C-components are even, each is proper and has d_U>=1: the only nontrivial proper zero case is the mixed-parity K4, impossible for C. There are at least two C-components, so sum d_U>=2, again giving 2rank>=|C|. Since |J|<=m, this proves (1). No small graph enumeration is needed for the degree-four extension.

## 6. Construction and simultaneous characteristic conclusion

Apply Edmonds' matroid partition theorem to the list from Section 1. On each independent sublist prescribe a binary linear functional taking value 1 on every member, and extend to the full space. The pair of functional values on an edge's coordinate unit is a nonzero vector in F2^2 because the unit belongs to one of the lists. Use the three nonzero vectors as the three class names. Every comparison row indexed by F has nonzero vector value because it also belongs to one list. Therefore its integer class-count difference vector has an odd coordinate. On edges outside F the sum of count differences is itself odd, so again some coordinate is odd. This proves the binary theorem, with a polynomial-time matroid partition algorithm and Gaussian elimination.

To verify robustness, take any edge uv. Its own label cancels. Each coordinate of the difference lies in [-3,3]. An odd coordinate rules out gcd 0, every even divisor, and every prime >=5. The only possible obstruction is gcd divisible by 3. If both endpoints have degree <=3, every coordinate lies in [-2,2], so the odd coordinate rules this out. Otherwise one endpoint has degree four and the other has degree <=3 (the high vertices are independent). If that other degree is two or three, the total difference of the counts is +/-2 or +/-1, excluding divisibility by 3. If it is one, the total difference is +/-3 and the exclusive incidence vector consists of three nonnegative counts; all divisible by 3 iff those three edges are monochromatic. This proves the exact stated scope. Triangle sharpness follows because its three edge colors must be pairwise distinct.

## Evidence and priority

The analytic proof uses Edmonds' classical matroid partition theorem, the incidence rank identity, and a new boundary-credit refinement of the earlier subcubic argument. No finite graph enumeration is a premise. A local Python diagnostic tests the binary rank criterion exhaustively over 157 connected atlas graphs with maximum degree exactly four and independent high vertices (3,877,456 subset pairs), constructs palettes on those graphs and on 396 seeded larger graphs (15,461 edges), and verifies every permitted robust comparison. Some degree-four–leaf edges fail, as explicitly allowed by the theorem. A bounded literature search located the ordinary multiset-neighbor distinguishing three-edge coloring theorem (Discrete Math., PII S0012365X1730417X) and related sum/total-coloring results; integer multiset inequality alone does not imply primitive differences. No exact matching modular result was found in that search; this is not an absolute priority claim. Independent review requested, particularly of the boundary-credit accounting and whole-graph cases. The unrestricted robust three-class question for independent high vertices with 4–1 edges and the unrestricted robust four-class bound remain open in this work.
