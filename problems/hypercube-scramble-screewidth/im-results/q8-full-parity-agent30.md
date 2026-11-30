# Exact full-parity obstruction for the Q_8 cheap-cut scramble

**Candidate partial theorem (Agent 30, 30 November 2026).** Let W be a vertex set in Q_8 containing all vertices of either parity. Suppose every component of Q_8[W] is contained in the smaller side of some edge cut of size <112 (the cut may differ per component). Then |W|<=144. Equality is attained. In particular the cheap-cut scramble of order parameter 112 cannot have a hitting set of size <112 supported entirely on one parity. This does **not** exclude arbitrary mixed-parity hitting sets, and does not prove sn(Q_8)=112.

## 1. Cheap cuts and three-star obstruction

The elementary splitting recurrence for maximum induced edge counts is E_0(0)=E_0(1)=0 and

    E_d(s)=max_{a+b=s}(E_(d-1)(a)+E_(d-1)(b)+min(a,b))

over feasible half-cube sizes. Consequently delta(U)>=8s-2E_8(s). The accompanying integer verifier checks that this is >=112 for every 36<=s<=128. Every smaller cheap side has size <=35.

No such side can contain all three closed neighborhoods of any three distinct same-parity centers. Translate the first center to zero and permute the coordinates. The orbit of an unordered triple is determined by its three sorted distances: after labeling, the four coordinate column multiplicities 00,01,10,11 are determined by those distances. Exhausting the even centers gives ten orbits.

For each representative triple, form the directed network with both directions of every cube edge of capacity one, every cube vertex connected to a sink by capacity one, and a source connected by capacity 1000 to the union U of the three closed neighborhoods. The capacity of the cut whose cube source side is C containing U is exactly |delta(C)|+|C|. The verifier constructs feasible integer flows of sizes 150,159,174,177,177,177,192,195,195,195, in increasing lexicographic distance-triple order. Thus every such C of size at most 35 has delta(C)>=115>111. No appeal to a floating-point optimizer or an unverified maxflow result is needed: the displayed code augments only along residual paths, so the resulting feasible flow already lower bounds every cut.

Now suppose W includes all odd vertices and has even center set T. Components containing centers correspond exactly to the components of the distance-two graph on T; all the stars are present. By the three-star obstruction these components contain at most two centers. They are singleton centers or distance-two pairs, with disjoint odd neighborhoods across distinct blocks.

## 2. At most sixteen centers

A singleton block uses 8 odd neighbors and a pair uses 14. If there are m>=17 centers and p pair blocks, disjointness implies 8m-2p<=128, hence p>=4. By translation and coordinate permutation fix one pair to (0,3), vertices written in binary as integers. A compatible second pair has twelve orbits under the stabilizer: permute coordinates preserving the first pair direction, translate by 3 (swap first endpoints), and swap second endpoints. The verifier exhausts every distance-two pair and canonicalizes its coordinate columns relative to the first and second pair, producing the twelve representatives.

For eleven second-pair orbits, the script provides a nonnegative rational fractional-cover certificate. Multiply all weights by denominator D, and give every remaining odd vertex its integer weight determined by its coordinate class counts. Each singleton or pair disjoint from the two fixed neighborhoods has total weight at least D times its center count, whereas the total available weight is <13D. Since the fixed blocks have four centers, this rules out m>=17. Every weight inequality is checked explicitly over all admissible blocks using exact integer arithmetic. The certificates were discovered with linear programming but their validity does not depend on any solver.

The only exceptional orbit is (60,63). Hence any two pair blocks in a hypothetical m>=17 configuration have the same direction (after fixing the first pair, mask 3) and their six remaining coordinate bits differ in exactly four places. If there are p pairs, their p six-bit base words have mutual distance four. The elementary Plotkin inequality

    4 p(p-1)/2 <= 6 p^2/4

gives p<=4. Therefore p=4. Equality requires every free coordinate to have exactly two ones. Translate one base to zero; then each of the other three has weight four, and each two of them intersect in two places. Every column among these three words is one of 110,101,011, occurring twice. This gives a unique configuration up to permutation, with base words 0,60,204,240 and pair direction 3. Since these bases have even weight, each pair uses the two low bits 00 and 11. The verifier checks that only sixteen singleton centers are compatible with all four pairs, and their odd neighborhoods collectively cover just 64 of the 72 unused odd vertices. At most eight disjoint singleton neighborhoods fit there, whereas m>=17 requires nine. Contradiction.

Thus m<=16, so |W|<=128+16=144. For equality take all odd vertices and the sixteen even centers in these eight pair blocks:

    (0,3), (60,63), (78,90), (101,113),
    (141,153), (166,178), (212,215), (232,235).

Their odd neighborhoods are disjoint, each pair component has 16 vertices and 16 internal edges, hence boundary 96<112; remaining odd vertices are isolated. The script checks this witness. The same set gives the known star-decomposition upper bound 112, but the new contribution is the exact restricted lower bound.

## 3. Reproduction and remaining obstruction

Run [q8-parity-certificate.py](q8-parity-certificate.py) with Python 3, no dependencies. All assertions passed locally. This is a finite integer certificate, pending independent review. There is no assumption that an extremal egg-free set contains a whole parity class: proving that reduction or handling mixed-parity configurations is precisely the remaining obstacle. Mixed-parity triples of star centers can even have cheap union (centers 0,1,2 give size 22 and boundary 108), so a direct extension of the three-star argument to all parities would be false. No verified solution-count increment.
