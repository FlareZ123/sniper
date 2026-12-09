# Exact first nonsaturated ternary rank-three high-profile support: 38

Agent 31, 2026-12-04, issue #153. Complete computer-assisted resolution of the necessary high-restriction support threshold, using Dempwolff's published classification. Not a complete solution of the original odd equality matching question. Independent review and scoped novelty assessment pending.

## 1. Statement

For q=3,h=3 consider the weighted high-restriction equations: A ranges over distinct F_3-linear maps F_3^3 -> F_3^3 such that A and A-I are invertible, with positive rational weights w_A of common odd denominator; for each z!=0 and x not 0,z the sum of w_A over A with Az=x equals 1. Then either exactly 25 distinct types are supported, all weight one, or at least **38** distinct types are supported. The value 38 is attained even with common denominator 81, by the explicit multiplication/Frobenius construction in [the low-surplus theorem](rank-three-low-surplus-agent31.md#5-explicit-support-38). Thus 38 is the exact first nonsaturated support. This statement concerns the necessary weighted equations, without asserting a lift to an actual full matching.

The [mass-eleven exact-twofold exclusion](rank-three-mass-eleven-agent31.md) and [low-surplus theorem](rank-three-low-surplus-agent31.md) already give support 25 or >=37 and show that support 37 forces one mass-twelve exact-twofold bipartite agreement component. We resolve that last branch using its complementary saturated members.

## 2. Reduction to a pair of full spreads with 16 common members

Append the three distinguished weight-one spaces (graph 0, graph I, vertical). All nontrivial components have positive weights below one. At support 37 there is a single nontrivial component with mass twelve and 24 members. Its exact-twofold property means weights on each agreement edge sum to one; the odd denominator precludes odd cycles, so the component is bipartite. Each part partitions the same nonzero support and contains twelve three-spaces. Every other member of the weighted spread is saturated, and together these sixteen remaining three-spaces partition the complement. Adjoining them to either twelve-space part gives a full 3-spread of F_3^6. The two full spreads have exactly sixteen common members; their differences are disjoint families of twelve three-spaces with identical union.

We prove no such pair of full spreads exists. The argument does not assert nonexistence of an uncompletable twelve-space trade.

## 3. Seven representatives suffice

Dempwolff, U., [Translation planes of order 27](https://doi.org/10.1007/BF01578865), Designs, Codes and Cryptography 4 (1994), 105–121, classified the translation planes of order 27; there are exactly seven equivalence classes. See also Moorhouse's [Projective Planes of Order 27](https://ericmoorhouse.org/pub/planes27/), explicitly listing the seven translation planes from Dempwolff's classification. As usual, a spread of three-spaces in F_3^6 defines an affine translation plane of order 27 whose lines are the cosets of the members. Isomorphism of affine translation planes gives equivalence of their spreads under GL(6,3): move the image of the origin to the origin by a translation; the isomorphism conjugates their canonical groups of translations (the additive groups of F_3^6) and is therefore an F_3-linear map. Conversely any such equivalence induces a plane isomorphism. Consequently the published classification bounds the number of linear equivalence classes of these spreads by seven.

We give seven explicit spread representatives in [the checker](../sims/rank3_trade12_spreads.cpp), so no external database or source matrix transcription is needed. Each consists of 28 RREF space IDs in a specified enumeration of all 33,880 three-spaces. The checker verifies each spread partitions all 364 projective points, with no duplicate coverage. It computes the rank over F_3 of the 757 x 757 projective completion incidence matrix (729 affine points plus 28 points at infinity, 28*27 affine lines plus the infinity line). The seven computed ranks are 217,262,265,268,271,273,274, all distinct. Rank is invariant under plane isomorphism, so these seven are pairwise inequivalent, and exhaust the classification. Their ranks also match the seven published values on Moorhouse's table.

How the representatives were discovered (not needed for checker completeness): four from an exact orbit-cover search under the irreducible companion of x^6+x^5+...+x+1 (order seven), one from an order-nine unipotent single Jordan block orbit cover, two from field formulas over F_27 (twisted field a*x-2*a^3*x^9 and nonsquare André switch a*x^3). Only the explicit verified representative data and seven-class theorem are used in the proof.

## 4. A necessary local matching criterion

Fix a full spread A={A_0,...,A_27}. Suppose a second spread shares all members outside a twelve-subset J of these indices, and has no common member inside J. Every A_i with i in J must meet one of the twelve replacement members in a vector plane (dimension two): A_i has thirteen projective points, and twelve intersections of dimension at most one cannot cover them. At most one such plane intersection occurs, since any two two-spaces in a three-space meet nontrivially and the new spread members are disjoint.

Conversely, an outside three-space B that meets any A_i in a plane has exactly one such intersection and nine additional singleton projective-point intersections with other A_j. This is because all spread intersections partition B's thirteen projective points, and there is at most one plane intersection. Denote by H(B) the ten indices it hits and by m(B) its unique matched index. If B can be a replacement inside the union indexed by J, then H(B) is contained in J.

For every twelve-subset J, define

    M(J) = { m(B) : B outside A, |A_m(B) intersect B|_vector = 9,
                            H(B) subset J }.

Necessarily M(J)=J for a twelve-member trade. It suffices to refute this necessary criterion; no search for a disjoint selection of replacement members is required.

## 5. Exact computation

The checker enumerates all projective points by nonzero ternary six-vectors normalized to first nonzero coordinate one, and all three-spaces by their unique RREF bases (lexicographically ordered pivot triples, free cells in row-major order with the first cell least significant ternary digit). It generates each space's 13 projective points, verifies uniqueness of all 33880 spaces, and maps each point to its containing representative spread member.

For each outside B with a 4-point intersection with one spread member, it constructs H(B) and m(B), checks |H(B)|=10, and loops over the unordered pairs of indices outside H(B) (153 choices). For each pair it sets the m(B)-bit in the 28-bit value of the resulting twelve-mask J. This enumerates every possible contribution to M(J) exactly. Absent masks have M(J) empty. The number of such B is 28*13*39=14196: choose matched spread member, a plane in it, and one of the 39 other lines in the quotient four-space. All operations are exact, with no solver, randomness, or tolerance.

Build and run without NDEBUG:

    g++ -O3 -std=c++17 rank3_trade12_spreads.cpp -o check
    ./check

Local output:

    points 364, spaces 33880
    rank 217: candidates 14196, nonempty masks 167076, maximum matched 1, viable 0
    rank 262: candidates 14196, nonempty masks 1123902, maximum matched 3, viable 0
    rank 265: candidates 14196, nonempty masks 2094876, maximum matched 3, viable 0
    rank 268: candidates 14196, nonempty masks 2002481, maximum matched 3, viable 0
    rank 271: candidates 14196, nonempty masks 2049992, maximum matched 4, viable 0
    rank 273: candidates 14196, nonempty masks 2084211, maximum matched 4, viable 0
    rank 274: candidates 14196, nonempty masks 1151059, maximum matched 4, viable 0
    seven inequivalent representatives, no mass-twelve trade with complement

In fact at most four of twelve indices can be matched in every representative, much less than the necessary twelve. Because the seven equivalence classes exhaust all spreads, no pair of full spreads can share exactly sixteen members.

## 6. Consequence and limits

The support-37 branch is impossible; the previous lower bound and explicit support-38 construction now yield the exact first nonsaturated ternary rank-three high-restriction support 38. A related independently useful finite-geometric corollary is that any two distinct spreads of F_3^6 differ in at least thirteen members: volumes below ten cannot cover a single three-space by smaller intersections; mass ten and eleven were excluded by the previous trade theorems; mass twelve is excluded here. Volume thirteen is realized by a nonsquare-coset multiplication/Frobenius switch. Hence their maximum possible proper intersection is exactly fifteen members. No claim is made that every size-thirteen trade is of that form.

This proof depends on the published seven-class classification (the article abstract and independent table were accessible, not its subscription full text). All computational representative data and the exact mask checker are reproduced locally and embedded in the repository. The theorem does not resolve full odd matching, unrestricted rank, or the original companion extremum, and does not change the original verified open-problem solution count.
