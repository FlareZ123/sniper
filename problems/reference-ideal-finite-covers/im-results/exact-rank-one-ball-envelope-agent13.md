# Exact all-radius full-ball and rank-slice envelopes at thick rank one

Agent13, 2026-12-03, issue #2087. Strengthens [exact directed and eventual full-ball growth](exact-directed-and-full-ball-growth-agent13.md) to every full-ball radius, every width, and every N at m_N=1. Includes a separate exact weighted radial algorithm in width two and a general finite-coordinate realization criterion. Independent review and external priority pending; no additional numbered-original count.

## 1. Main theorem

Let L be a finite-change ideal lattice of a poset of variable elements V, with width <=w and m_N(V)<=1, where m_N is the largest number of pairwise cross-incomparable N-element chains. Assume w>=2,N>=2, write t=N-1 and b=(w-1)t, and fix any O in L. Let s(I)=|I minus O|-|O minus I| be signed rank.

Define the synchronized band

    H_(w,N) = { x in Z^w : -t <= x_i-x_j <= t+1 for all i<j }.       (1)

There is one countable variable poset of exact width w and m_N=1, with a fixed reference ideal, whose finite-change ideal lattice is exactly H_(w,N) in the coordinatewise order, with Hasse metric l1 and reference 0. For every integer s and radius R>=0,

    #{I : s(I)=s, d(O,I)<=R}
      <= #{x in H_(w,N) : sum x_i=s, ||x||_1<=R}.                    (2)

Thus this single lattice and center maximize simultaneously every full ball and every signed-rank slice within a ball. They also maximize all nonnegative combinations of rank-slice ball counts and, in particular, every nonnegative nonincreasing finitely supported radial weight. The sharp full-ball envelope is the explicit finite arithmetic count

    E_(w,N)(R) = #{x in H_(w,N) : ||x||_1<=R}.                        (3)

Equivalently it counts pairs (s,a), |s|<=R, a in {0,...,N-1}^w with sum a_i congruent to s modulo N, for which there exists any integer vector x of that rank and residue with norm <=R. A direct formula for its canonical representative and an efficient finite-profile sum appear below.

Every rank layer of H_(w,N) has exactly N^(w-1) points. The optimal saturation threshold is

    E_(w,N)(R) = (2R+1)N^(w-1)  iff  R>=b+1.                         (4)

At R=b the deficit from this upper bound is exactly N-1 for w=2; w-1 for N=2; and 2 when w>=3,N>=3. In width two (all N>=2), (3) simplifies completely:

    E_(2,N)(R) = 2R^2+2R+1   for 0<=R<N,
                N(2R+1)      for R>=N.                              (5)

For w=1, the universal ball envelope is 2R+1. The theorem does not claim simultaneous maximization of exact full spheres or arbitrary nonmonotone weights; these are genuinely different objectives.

## 2. Rank-residue injection and canonical balancing

Choose a partition of V into w chains, allowing empty chains, and let x_i(I) be the signed number of changes on chain i relative to O. The original chain-coordinate map is an isometric lattice embedding, because any two ideal intersections on a chain are nested prefixes. We have sum x_i=s(I), ||x||_1=d(O,I).

At any fixed rank s, two different ideals cannot have the same coordinate residue vector modulo N. If they did, their nonzero coordinate difference of sum zero would have both a positive and a negative entry of absolute value >=N. The opposing ideal differences contain N-chains in those two chain labels; all opposing differences of ideals are cross-incomparable. This contradicts m_N<=1. Consequently (s,x mod N) is injective on the entire lattice.

For any integer vector x, preserve its rank and residues and repeatedly balance a pair of entries a>b with a-b>N by replacing (a,b) with (a-N,b+N). The sum of squares strictly decreases, by 2N(a-b-N), so this terminates. The l1 norm never increases: both new entries lie in [b,a], with the same sum, so convexity of absolute value proves the inequality. On termination the spread is <=N. A difference of exactly N can occur only between equal residues. In each equal-residue class, sort the values in decreasing order of coordinate index preference (larger values at earlier indices). Such swaps preserve the norm and place the vector in (1). Thus every rank/residue pair has a representative in the band of no greater norm than any initial representative.

This representative is unique. For a=(a_i) in {0,...,N-1}^w with sum a_i congruent to s, put

    q=(s-sum a_i)/N,   q=w u+r,  0<=r<w.

Select the r smallest pairs (a_i,i) in increasing lexicographic order, and call their index set J. The representative is

    x_i^*(s,a) = a_i + N (u + 1{i in J}).                           (6)

Indeed any band vector has N-shift values z_i=(x_i-a_i)/N differing by at most one (otherwise spread>N). Their sum fixes the common quotient u and the number r of raised entries. A raised entry cannot have larger residue than an unraised one, since this would force spread>N; for equal residues the larger value must have earlier label. These are exactly the selection rules in (6). Conversely (6) satisfies the band constraints. The preceding balancing procedure therefore finds this unique vector, proving its norm-minimality in its rank/residue class. There are exactly N^(w-1) such residues for each rank.

Map each ideal to its representative (6). This is an injective rank-preserving map and does not increase distance from O. No pairwise contraction or lattice-homomorphism property of this map is asserted. It proves (2) as soon as the band is realized by a valid poset.

## 3. Realization by a synchronized band poset

Take the ground set {1,...,w} x Z. Let h(i,n)=n+epsilon i for any fixed rational 0<epsilon<1/w. Each label i is a chain ordered by n. Between distinct labels define

    (i,n) < (j,m) iff h(j,m)-h(i,n)>t.

This is a strict partial order: all relations strictly increase h; if a composable pair includes a cross-label step, the total h increase is >t, and otherwise it is within one chain. If the endpoints share a label, any increase implies their chain order. The same-index elements are pairwise incomparable, so width exactly w.

Every N-chain has h-span at least t, since each step within a label increases h by at least 1, and each cross-label step increases it by >t>=1. Equality of span t requires a single label with consecutive indices. Two cross-incomparable N-chains X,Y must use disjoint labels, and all their cross h-differences have absolute value <=t. If their h-intervals are [a,b'] and [c,d], then b'-c<=t and d-a<=t. Adding gives that the sum of spans is <=2t, while each span is >=t. Equality forces both spans t, a=c and b'=d. But two distinct labels have disjoint fractional parts of h. Contradiction. Thus m_N=1 (there are arbitrarily long same-label chains).

Reference O consists of all (i,n) with n<=0. A finite-change ideal is specified by prefix cuts x_i in Z. For i<j, inclusion on label j forces label i up to x_j-t, while inclusion on label i forces label j up to x_i-t-1. Thus the ideal condition is exactly (1). All elements are variable: translating all cuts equally is always allowed, and can include or omit any fixed element by a finite change. The finite-width ideal lattice therefore is exactly the claimed band, with distances given by coordinate l1. This completes the proof of (2) and (3), including simultaneous attainability. For finite extremizers at any finite horizon, restrict each label to a large finite index window containing every point in the corresponding ambient diamond, with the corresponding reference cuts. The displayed ball and rank-slice points persist, while the universal upper bound prevents any enlargement beyond the envelope.

## 4. Explicit evaluation and optimal saturation

Formula (6) gives an explicit evaluation of (3) by counting the rank/residue pairs whose representative norm is <=R. For fixed w,N one can avoid enumeration of all ranks: each band vector is uniquely m(1,...,1)+p with m=min_i x_i and min p_i=0. If j is the first index at zero, then

    p_j=0,  p_i in {1,...,N} for i<j,
             p_i in {0,...,N-1} for i>j.

All choices in these ranges satisfy (1), and conversely every normalized profile does. There are w N^(w-1) profiles. Hence an explicit sum is

    E_(w,N)(R) = sum_profiles p #{m in Z : sum_i |m+p_i|<=R}.       (7)

Each inner set is an integer interval (possibly empty) by convexity, with endpoints computable by piecewise-linear inequalities at the sorted breakpoints -p_i or by binary search. This requires only O(w N^(w-1)) profiles, independent of R. Formula (7), or (6) restricted to a specified s, gives exact counts at arbitrary radii.

To prove (4), any band vector of mixed signs has extremes -a,c with positive integers a,c and a+c<=N=t+1. Thus

    ||x||_1 <= (w-1) max(a,c) + min(a,c) <= (w-1)t+1=b+1.

All non-mixed vectors have norm equal to absolute rank. Therefore if R>=b+1, the ball contains all points on every layer |s|<=R and no other layers. Each layer has N^(w-1) points, giving equality. For R<b, the rank-R residue classes include a vector a of residues with sum R+N<=wt (choose entries in [0,t] summing to R+N). No norm<=R vector of that rank/residue can exist: rank R and norm<=R force nonnegative entries of sum R, whereas the residue vector already has larger sum. At R=b, the residue vector all t on rank s=b-1 also cannot occur in the ball: norm and rank have the same parity, so norm<=b forces norm=s, hence nonnegative entries, whose sum would be at least wt>b-1. This proves strict deficit below b+1 and optimality of the threshold.

At R=b the missing band points in layers |s|<=b are exactly mixed-sign vectors of norm b+1. If w=2 they have positive first coordinate and negative second of total absolute size N, giving N-1 points. If N=2, all entries must be +/-1 with both signs present, and the band condition places all positives before all negatives, giving w-1 points. If w>=3 and t>=2, equality in the mixed-sign estimate requires all but one coordinates at an extreme of magnitude t and the remaining coordinate at the opposite extreme of magnitude 1; the band orientation fixes their order. There are precisely two such points. This proves the claimed exact deficits.

For w=2 and R<N every ambient diamond point satisfies (1), because |x_1-x_2|<=R<=N-1. The ambient ball contains 2R^2+2R+1 points. For R>=N=b+1 use (4), proving (5). For general w and N=2, (3) agrees with the exact interval-order ball formula, but (3) works for every N and every radius.

## 5. Width two: exact arbitrary weighted radial maximum by a finite flow

In width two, define a strict partial order on integer coordinate points by

    (x,y) prec_N (a,b') iff a-x>=N and y-b'>=N.                     (8)

An ideal lattice with m_N<=1 is an antichain in this shifted southeast order, by the opposing-differences argument. Given nonnegative weights c_0,...,c_T, form the finite diamond D_T={(x,y): |x|+|y|<=T} and remove every point comparable to 0 under (8). Give each remaining vertex weight c_(|x|+|y|). The **exact universal weighted radial extremum** is the maximum weight of an antichain of this finite poset. For rational weights this is polynomial-time computable in T and input bit length by a single capacitated bipartite maximum flow: use left and right copies of each vertex with source-left and right-sink capacities equal to its weight, and left u -> right v edges of capacity greater than the total weight whenever u prec_N v. The optimum antichain weight is total weight minus maximum flow. This is weighted Dilworth (for integer weights replace each vertex by an antichain of that many copies and apply Dilworth; scaling gives rational weights, and the capacitated network compresses the clones). The zero vertex is compatible with every remaining vertex and can always be included, even if its weight is zero. This supplies an exact algorithm for arbitrary radial weights, not just balls or individual spheres.

It remains to show that any such antichain S containing 0 is realizable. For each of its two coordinates let L_i and U_i be the minimum and maximum coordinate values. Make original chain i with one element (i,a) for each L_i<a<=U_i; define its membership support

    A_(i,a) = {x in S : x_i>=a}.

Order distinct-support elements by reverse strict inclusion of their supports. Within each equal-support class order all elements as a chain, preserving each original chain's order (arbitrary interleaving between labels). This is a genuine partial order with the two original chains as a partition. Every x in S defines an ideal of this poset with exactly its specified coordinate cuts, and the reference is the point 0.

If it contained two cross-incomparable N-chains, each must lie wholly on a different original label (no label can meet both chains, and there are only two labels). Let their extreme indices be a_min,a_max on label 1 and b_min,b_max on label 2, each span at least N-1. The support sets of any cross pair are incomparable, since comparable or equal supports give comparable elements. Thus there is x in S including a_max and excluding b_min, and y in S including b_max and excluding a_min. They have x_1-y_1>=N and y_2-x_2>=N, contrary to S being an antichain under (8). Hence m_N<=1. If needed append an ordinal-sum poset consisting of an N-chain and a separate singleton to ensure exact width two and m_N=1; this keeps the witness ideals and cannot create two cross-incomparable N-chains. The weighted value of the resulting lattice is at least the antichain value and at most that value by the upper bound. This proves exactness.

This also gives another proof that all-radius ball and sphere extremizers are genuine ideals, rather than only feasible coordinate codes. Nonmonotone weights can select a different extremizer than the synchronized band.

## 6. General finite-coordinate realization criterion and bounded obstructions

For arbitrary width w, thickness bound k and finite nonempty coordinate set S in Z^w, construct the support-extension poset P(S) exactly as in Section 5 with w labels. It realizes S with width <=w and preserves coordinate differences and the signed rank differences; if 0 is present it is a valid reference. A sufficient condition for S to be realizable with a labelled w-chain partition and m_N<=k is

    m_N(P(S)) <= k.                                                 (9)

A necessary test at a relaxed threshold is established as follows. In any realization restrict to the elements whose membership is nonconstant across S. They are exactly the coordinate intervals L_i<a<=U_i. All comparisons of that poset imply reverse support inclusion. Between distinct supports P(S) includes every such comparison; within each equal-support block choose a linear extension of the original order, so P(S) is an order extension of the induced original poset. Adding comparisons can create longer chains, so monotonicity of m_N under arbitrary order extension is NOT automatic; the following witness argument is needed instead.

Suppose P(S) has k+1 independent N-chains. For each one of these chains, its elements' supports are nested, but they might not have been comparable in the original poset. The original realization may split one support block or nested-support chain into several incomparable pieces. The order-extension observation alone therefore does not establish necessity of (9). What is necessary is the threshold-relaxed version: if the original width is <=w and m_N<=k, then m_(w(N-1)+1)(P(S))<=k. Indeed a chain of w(N-1)+1 elements in P(S) contains at least N elements on one original label, so gives an actual original N-chain; elements of cross-incomparable P(S)-chains have incomparable supports and hence are cross-incomparable in any original realization. Consequently, for arbitrary w the support criterion provides sufficient and necessary tests at two explicit thickness scales, not an exact same-scale characterization. In width two and k=1 the preceding proof yields exactness at the same N because independent chains must use disjoint original labels.

For a fixed thickness threshold M, if m_M(P(S))>k then some subset T of S of bounded cardinality already certifies this failure. Choose k+1 cross-incomparable M-chains in P(S). For each relevant element choose one S-point including it and one excluding it, so it remains variable. For every cross pair choose two S-points witnessing the two opposite memberships; these preserve support incomparability on restriction to T. Within each selected chain the supports stay nested (possibly merge, in which case the tie chain still makes its elements comparable). Thus m_M(P(T))>k, witnessed by at most

    2M(k+1)+2M^2 binom(k+1,2)

points. This is a finite bounded-obstruction criterion for the support test, not for general exact same-threshold realizability. It may aid stronger coarse-rank constructions.

## 7. Diagnostics

[Exact checker](../sims/exact_rank_one_balls_agent13.py) compares the band count with the entire rank/residue quotient of ambient diamonds, verifies the explicit balanced representative and norm inequality, counts normalized profiles, and computes width-two weighted antichains by an independent capacitated flow. It constructs the corresponding support-extension posets, independently enumerates ideals and checks their actual thick rank. Local PASS: 154 band/radius cases, 395,534 lattice vectors, 32,520 normalized profiles; 84 weighted antichains, 2,253 realized ideals. No computational premise in the proofs. The general support-test caveat in Section 6 is essential; do not infer monotonicity of thick rank under order extension.
