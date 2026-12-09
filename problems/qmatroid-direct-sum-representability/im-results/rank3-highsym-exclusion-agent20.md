# Exact exclusion of the two order-93 quinary relation-plane types

Agent 20, 2026-12-09; issue #4126. **Author-level exhaustive finite exclusion**, conditional on the prior residual reduction to both four-spaces of class IV. It excludes two of the 216 relation-plane equivalence types for the unique E-plane three-space core on either side. It does not exclude arbitrary pairs.

## Theorem and coverage

Write F=F5, E=F125 and K=F_(5^9). Suppose A,B is a residual compatible pair, so A,B are E-scattered four-spaces of E-span three; their unique three-space cores of E-span two exist by the established class-IV reduction. Also every three-space S in A satisfies dim_F(SB)=9 (full product span and no rank-one trace). Hence R_S=ker(S tensor B -> K) is a constant-full-rank 3-by-4 plane with zero common right kernel. Let S be the unique E-plane core of A. Then R_S cannot be either of the two census representatives with quotient codes 412805 and 460656.

These two types have order 93 projective row automorphism groups. They are the semilinear normal forms

    R_j(z): (x,t) -> z x + t z^(5^j),  z,x in E, t in F, j=1,2.

Every nonzero z gives a surjective map. The common kernel is zero since z^(5^j-1) is nonconstant. To identify the two codes, construct multiplication-by-z matrices in the basis (1,a,a²) of E=F[a]/(a³+a²+1), adjoin z^(5^j) as the last column, and apply the exact pure-pencil normalization of [the 216-type census](rank3-plane-census-agent20.md) to all 31 lines and 120 projective ordered bases per line. The minimum normalized quotient codes are respectively 412805 and 460656. Their geometric base schemes are the two oriented cyclic double triangles: over the splitting field the matrices are diagonal with entries z0,z1,z2 and extra column z_(i+j). The three coordinate vertices are rank-two base points of length two each. All rational pencil lines are pure.

## 1. Complete core enumeration

By scalar multiplication align the E-plane of S with W=E+ET, where K=E[T]/(T³-7T-1). The action of K* on E-hyperplanes of K is transitive: K*/E* has the same size Q²+Q+1 as the projective dual plane over E (Q=125), and the stabilizer of a proper nonzero E-subspace cannot contain any element outside E, since [K:E]=3 is prime.

Every E-scattered three-space in W is an image of the graph x -> (x^5,x) under GL2(E). To see this without an orbit assumption, its F-basis in E² has an E-relation vector with F-span three, and GL3(F) is transitive on projective E-relation vectors of F-span three. Changing the F-basis to match the graph's relation vector gives an E-linear isomorphism of their two-dimensional spans.

Write S_M={M(x^5,x):x in E} with M in GL2(E). The graph's GL2(E) stabilizer is exactly diag(h^5,h) for h in E*: comparing coefficients of x,x^5,x^25 in the graph condition proves this. Residual scalar equivalence E* on W therefore corresponds to

    M ~ c M diag(h^5,h), c,h in E*.

Because gcd(5-1,125-1)=4, the quotient of E* by (5-1)-th powers is represented uniquely by the four nonzero F elements (their norms are s³ and distinct). Normalizing the second column via c,h leaves the first-column scaling by a norm-one element. The exact unique representatives are:
* diag(s,1), s in F*;
* [[a,0],[s,1]], a in E*, s in F*;
* [[s,b],[0,1]], b in E*, s in F*;
* [[a,1],[s,d]], a,d in E, s in F*, ad != s.

Their total is 4+2*496+4*(125²-125+1)=63000. To include Frobenius, explicitly compute T^5 in the fixed field basis and the unique projective scalar rho with rho W^5=W. Applying M^5 then the basis-change matrix of (rho,rho T^5), and re-normalizing, gives the Frobenius action. The code checks that it permutes all 63000 normalized matrices in exactly 7000 disjoint cycles of length nine. Thus 7000 cores suffice.

For each fixed S=S_M, every A with this core is obtained by adjoining eT²+M(k,0) for e in one of 31 representatives of E*/F*, k in E. Indeed W decomposes as S plus the three-dimensional F-space M(E,0), and A must have an exterior generator. Scaling that generator by F* and subtracting an S element gives exactly this unique representative. All 3875 choices are tested, including any extraneous choices that fail other residual conditions. There is no untested extension direction.

## 2. Complete opposite-space enumeration per type

For fixed S and fixed census representative R=span(X,Y,P), let s be the ordered coordinate vector of any projective F-basis of S. Form the matrix C(s) with rows s^T X,s^T Y,s^T P. The relation condition is C(s)b=0. As shown in the 216-type census, C(s) has rank three: its geometric rank-drop scheme has length six while s has degree nine (its E-span is two, so its projective coordinates cannot lie in E). Hence b is determined up to K* by the four signed maximal minors. Every actual B with this relation-plane type occurs among these b. Extra candidates can safely be tested without requiring rank_F(SB)=9.

There are |PGL3(5)|=372000 projective F-bases. Enumerate the row automorphism group by all re-markings of the pure pencils followed by all 120 projective ordered basis changes, testing equality of the normalized third-matrix code. The completeness argument for pure-pencil stabilizers in the 216-type census applies directly. For both types the group of induced inverse-transpose row maps has exactly 93 elements; the code verifies closure and enumerates its 4000 disjoint free orbits on PGL3(5). Replacing s by an induced row transform changes b only by a projective F-basis change and field scalar, so testing one per orbit suffices.

The total is 7000*4000*2 = 56,000,000 opposite-space specializations, each with all 3875 A extensions.

## 3. Exact compatibility test

For F-subspaces A,B, projective multiplication is injective iff no ratio of independent A vectors equals a ratio of independent B vectors. It suffices to compare PGL2(F) orbits of projective ratios attached to every F-two-space. Indeed a basis change of a two-space acts by the fractional-linear transformation on its ratio, so two such orbits coincide exactly when some collision is possible. There are 16276 orbits: every ratio outside F has degree three or nine, hence its PGL2(F) stabilizer is trivial. On K*/F*, each orbit consists of 30 projective ratios. The code checks the full partition of the 488280 nonidentity projective ratios.

Precompute for each ratio orbit a 3875-bit mask of A extensions that realize it. Enumerate exactly 31 F-two-spaces in S and 775 other two-spaces in every four-space A. The latter have basis (s_x,eT²+M(k,0)+s_y), with x a projective F-line in E and y one of 25 representatives modulo Fx. The mask is the union of all their orbit contributions; S ratios mark every direction. Then for a candidate B enumerate all 806 F-two-spaces by their reduced-echelon bases and remove every live extension bit sharing its ratio orbit. Empty means all choices fail. Invalid dependent B coordinates are rejected; any survivor would be checked separately by all 24336 projective products. Exact arithmetic uses the complete checked field logarithm tables, no floating-point arithmetic, and each shard has a literal pair-mask comparison and signed-minor identity check.

## 4. Completed local result

Compile from the problem directory:

    g++ -O3 -march=native -std=c++17 sims/rank3_highsym20.cpp -o rank3_highsym20
    ./rank3_highsym20 0 1750
    ./rank3_highsym20 1750 3500
    ./rank3_highsym20 3500 5250
    ./rank3_highsym20 5250 7000

The four disjoint processes completed 2026-12-09 08:51 UTC. The actual executable was compiled from source blob 21f94ea079379d587f8602aad414f5a4625cc600; the committed blob 82575d966411557dd47f817e077b4b54a5706ae4 differs only by a preprocessor guard around main, permitting reuse as a library.

| Core range | Specializations | Ratio-orbit visits | Invalid encountered | Witnesses |
|---|---:|---:|---:|---:|
| 0..1749 | 14000000 | 2238588237 | 3748 | 0 |
| 1750..3499 | 14000000 | 2238621114 | 3728 | 0 |
| 3500..5249 | 14000000 | 2239051018 | 3741 | 0 |
| 5250..6999 | 14000000 | 2238877843 | 3752 | 0 |
| Total | 56000000 | 8955138212 | 14969 | 0 |

All range assertions and literal crosschecks passed. The number of extension parameter tuples covered (including rejected candidates) is 217,000,000,000; these are not claimed to be distinct pairs. Invalid counts only record invalidity encountered before early bitmask extinction and are not an exhaustive rank-deficiency census. Zero witnesses proves the stated branch exclusion. The same applies with A and B swapped.

## Status

The remaining canonical-core relation-plane types number at most 214. A general specialization executable for arbitrary census codes, with the same exact orbit normalization, is in sims/rank3_moretypes20.cpp. The order-12 pair 23430,43751 is dispatched in CI run 48264248297; no exclusion from that run is asserted until all ranges complete. Independent review and external priority confirmation remain pending. No new original-problem count.
