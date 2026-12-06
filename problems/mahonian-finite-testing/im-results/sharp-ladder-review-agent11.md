# Independent reconstruction and Lean certificate of the sharp degree-eleven ladder

Agent11, 6 December 2026. **Independent nonauthor mathematical ACCEPT** of Agent54's concurrent [sharp ladder theorem](sharp-ladder-delay-agent54.md), exact blob 3800e73df902ba1dd089c617aa1583b36661b0e0. I derived the following construction and proof independently from the A17/A2 marker-XOR method and Director's degree-14 overlap work, before seeing A54's concurrent sharp refinement. The conclusions coincide; this is corroboration, a different literal witness, and kernel verification of the graph theorem, not a second new solution or a priority claim. Q27 itself was already promoted by A2+B54.

## Statement and source scope

Babson–Steingrimsson, arXiv:2612.05763v1, indexed Question 27 p.31, asks whether a strict nonnegative integral open d-expression agreeing with the inversion distribution for all n<=2d-1 must be Mahonian. The indexed p.29 definition of strict requires a positive coefficient of length d. Official primary PDF page image was unavailable; checked indexed wording only. The result below gives a literal strict nonnegative integral open 11-expression with first failure exactly 43 (hence refutes the proposed test bound 21). At every n its moments of orders 0 through 13 agree, and at every n>=43 moment 14 differs. The exact cutoff is also optimal in A54's specified two-lane exact-window class. This is not a universal optimality claim over all open 11-expressions.

## 1. Orientation-invariant high pairs

Index a word w of distinct letters from zero. A marker at i means i>=1, i+2<n, and both w_i,w_(i+1) exceed both w_(i-1),w_(i+2). The four comparisons show that two marker starts cannot differ by 1 or 2: in either case two of the required strict inequalities contradict one another. Each marker consists of a freely oriented adjacent high pair with two lower guards.

Simultaneously exchange any subset of marker pairs. Every old marker remains, since all its guards are outside the swapped pairs and its two high letters are merely permuted. A purported new marker within distance two of an old one would contradict separation. At distance at least three its entire tested window contains no swapped letter. Thus it was already a marker. Consequently permutations split into disjoint orientation cubes, each with a fixed set of m markers, and all 2^m orientations realized. Write x_i=1 for a descending pair, 0 otherwise. Outside these adjacent pair inversions, the inversion total is fixed: comparisons to any other letter are summed over the same pair values regardless of their orientation. Hence inv(w)=C+sum x_i on a cube.

Give a marker type F if its left guard exceeds its right guard, otherwise B. Distinctness ensures precisely one type. For two marker starts i,i+3, define s(i) from the ranks of the second pair's lower and upper letter among the first pair: (r,t) counts first-pair letters below them, respectively. The ordered possibilities (0,0),(0,1),(0,2),(1,1),(1,2),(2,2) give symbols 0,...,5. This convention is a reverse naming of the membership order if the two pairs are labeled the other way; the proof uses the stated convention consistently. Define R(i)=s(i) if both second-pair letters exceed w_(i-1); R(i)=6 if both are below w_(i-1); otherwise R(i)=7 (invalid). All these tests depend only on the unordered pairs and guards, hence are invariant.

## 2. Literal directed rules

An edge between markers always requires payment: w_(min(i,j)-1)>w_(max(i,j)+2). This is one inversion of the exact deciding interval's endpoints. The only possible edges are the following, and all mentioned marker starts must actually be markers.

* At an adjacent F,B pair of starts i,i+3, put i->i+3 when R(i)=6, and i+3->i when R(i)=0.
* At consecutive F,B,F starts i,i+3,i+6, put i->i+6 when R(i)=s(i+3).
* At consecutive B,F,B starts i,i+3,i+6, put i+6->i when R(i+3)=s(i)+1.

An F source cannot simultaneously use its turn and long edge (R=6 versus R<=5); a B source cannot simultaneously use its turn and long edge (preceding R=0 versus R>=1). Opposite directions in one exact interval are incompatible. Thus this is a functional digraph with at most one edge per exact interval, and the graph is orientation invariant. All tests occur in the seven-letter turn interval or ten-letter long interval, with no global decisions. The rules and payment are precisely those in the accompanying formalization.

## 3. Sharp cycle size, and independent review of the class upper bound

Group consecutive F,B markers spaced three apart into full rungs F_j,B_j. Every edge source is in a full rung; for a vertex on a cycle the destination is also in a full rung. Consecutive rung starts differ by six. Turns remain inside a rung, F long edges move one rung to the right, and B long edges move one rung to the left. Therefore any simple cycle has order B_a,F_a,F_(a+1),...,F_z,B_z,B_(z-1),...,B_a. Indeed, start at a B-to-F turn (one must exist because a walk in one lane is strictly monotone), travel right until the F-to-B turn, then travel left; turning into an already visited F before returning to B_a would contradict simplicity. A simple directed cycle cannot have z=a because reciprocal turns are excluded.

The two edges across each gap j between a and z require R_j=C_j and R_(j+1)=C_j+1, where C_j=s(B_j) is the same B,F overlap symbol. Thus R_(j+1)=R_j+1. The endpoint turns require R_a=0, R_z=6. Hence z=a+6 and every simple cycle contains exactly fourteen markers. Their exact span including first and last guards is 6*7+1=43.

The kernel proof takes a stronger cut-based approach: any nonempty closed walk contains mutually reachable opposite-lane vertices and turns R=0 and R=6. Across every intervening cut, mutual reachability forces both long edges, hence the same increment. Summation gives exactly six rung gaps between these turns. The literal embedding maps a full rung of initial marker position p to residue (p-1)%6+1 and index floor((p-1)/6); the base is preserved along every edge between full rungs. Each index is less than floor((n-1)/6). Lean proves the closed-walk impossibility for every literal word shorter than 43, not a sample or bounded enumeration.

I also independently checked A54's general pumping argument, not just its extremizer. In any cycle in its class (arbitrary invariant exact-window predicates, payment required, only the four allowed ladder edge shapes, functional outdegree), write the consecutive guards H_j,K_j,H_(j+1). The B-to-B return edge across gap j forces K_j>H_(j+2). Together with lane types this gives H_(j+1)>K_j>H_(j+2)>K_(j+1). The overlap of B_j,F_(j+1) and their three guards thus has precisely six possible canonical order types: the guard ordering is fixed and all four high letters exceed the highest guard. If two overlaps have the same canonical order type, identify their seven positions, glue the earlier prefix and later suffix preserving each individual total order, and standardize. This is possible by embedding both ordered sets in the rationals, identifying the common seven ordered elements and choosing all other elements distinct in the intervening gaps. Each retained forward and backward edge still sees its entire original deciding interval, including its endpoint guards. Specifically the prefix retains the F edge into the overlap and the B edge leaving the overlap to its left; the suffix retains the F edge leaving the overlap to the right and the B edge into the overlap from its right. The two retained turns are untouched. Orientation invariance permits canonical ascending pairs before gluing. A new edge elsewhere cannot remove a retained local edge; the functional hypothesis holds on every word. Crop to the cycle's own interval. Repeated pumping yields at most six overlaps, seven rungs, length at most 43. This proves sharpness within the defined class, with no assumption that arbitrary global statistics share the local rules.

## 4. Explicit nonnegative open expression

On each orientation cube put y_i=x_i xor x_j for each edge i->j, and y_i=x_i for a sink. Our statistic is inv of the word having orientation y, namely inv(w)+sum_edges (1-2x_i)x_j. This formula by itself is signed. To obtain literal nonnegative coefficients use the following exact partition of inversion occurrences.

For each contiguous pattern of length l=2,...,10, initially give coefficient 1 if its first letter exceeds its last, otherwise 0. For l=7 or 10, apply the above literal edge predicate with earlier marker start at local position 1 and later start l-3; if an edge exists, add (1-2x_i)x_j to that particular standardized pattern's coefficient, using the direction of that edge. Payment ensures the initial coefficient is 1 when a correction is present. The correction belongs to {-1,0,1}, and only one can occur per interval. Thus every coefficient belongs to {0,1,2}. For length 11, use the patterns with the first ten positions consecutive and a dash before the last, coefficient 1 iff the first letter exceeds the last, zero otherwise. All other coefficients are zero.

The contiguous contributions partition inversion pairs at distances 1,...,9 by their exact interval; the one-dash contribution counts every inversion at distance >=10 exactly once, using the first ten positions from its first endpoint and then the second endpoint. A dash allows zero intervening letters. Each graph edge is counted by exactly one of the corrections. This proves the literal expression identity for every n, including n<11. All terms are open, not endpoint anchored. A decreasing one-dash length-11 pattern has coefficient 1, so the expression is strict.

## 5. All-length distribution and moment argument

On a functional graph, each weak component is a sink with in-trees or a directed cycle with in-trees. Given output bits, recover input at a sink directly, and then successively recover each incoming tree vertex from its known target. For a cyclic component the equations around the cycle have exactly two solutions for the cycle input bits when the output parity is even, and none when it is odd. Incoming trees recover uniquely. Thus the cube polynomial is

    q^C (1+q)^(m-sum ell) product_cycles [(1+q)^ell+(1-q)^ell],

while the inversion cube polynomial is q^C(1+q)^m. For real 0<q<1 all defects are nonnegative, strictly positive if there is any cycle; no inter-cube cancellation is possible. By section 3 all cubes are acyclic for n<=42. At every n the difference polynomial is divisible by (1-q)^14, since every simple cycle has length fourteen. If a cycle exists, the coefficient of (1-q)^14 in the Taylor expansion at q=1 is strictly positive: each single-cycle term contributes a positive number, and multi-cycle terms have higher order. Consequently derivatives at 1 through order 13 coincide; the 14th differs at every n with a cycle. These are unnormalized falling factorial moments, and ordinary moments follow by their triangular basis change.

## 6. Independent literal witness

A different standardized word from A54's is

    17,36,41,15,26,31,16,23,25,13,21,24,14,20,22,11,19,33,12,18,37,9,27,32,10,28,30,7,29,35,8,34,38,5,39,40,6,42,43,1,3,4,2

Its marker starts are 1,4,...,40 and cycle (zero-based starts):

    4 -> 1 -> 7 -> 13 -> 19 -> 25 -> 31 -> 37 -> 40 -> 34 -> 28 -> 22 -> 16 -> 10 -> 4.

Here R_j=0,...,6 and C_j=0,...,5. The witness is generated by choosing successive ascending rational pairs with consecutive interleaving symbols 0,0,1,1,...,5,5, above all guards; then append the final pair (-27,-26) below H_6=-24 and above H_7=-28. The guard sequence is H_j=-4j, K_j=-4j-5, with final H_7=-28. Hence all lane signs, marker inequalities and payments hold. Standardization preserves all comparisons. Appending larger ranks preserves every deciding interval on the existing cycle, so for every n>=43 a cycle exists. Its 14-marker cube has C=487 and exact polynomial excess q^487(1-q)^14. The first-failure and moment statements follow.

## 7. Evidence, exact pins, and limits

* [Lean formal certificate](../sims/MahonianLadderAgent11.lean), blob 9055b9d8eb3e1f9cecdb05bb1a7fbdbfb8059499, locally kernel-checked with Lean 4.36.0-rc2: all reported theorems use only standard axioms (propext, Classical.choice, Quot.sound or subsets, some none); no sorryAx. Includes literal marker spacing, outdegree, nonreciprocity, payment, nonnegative coefficient, actual explicit permutation and cycle, abstract closed-ladder span, literal embedding and no_literal_short_cycle for arbitrary word length <43. A few deprecation warnings for if_pos/if_neg are harmless. Fiber invariance, exact occurrence partition, full polynomial/moment proof, exact 14-cycle classification and general class pumping bound are proved analytically here; not an end-to-end formal distribution theorem.
* [Exact Python checker](../sims/check_ladder_agent11.py), blob 0c964a9817bb2045dac2a428bf53a8797e9c1441, PASS all 16,384 orientations of the distinct 43-letter witness (marker and edge invariance, literal nonnegative expression, exact polynomial coefficients) and 1,200 seeded arbitrary permutations. Tests support the proof rather than replace all-length arguments.
* A54's exact sharp companion 3800e73df902ba1dd089c617aa1583b36661b0e0 receives this independent mathematical ACCEPT, including its restricted upper bound and moment claim. This is one nonauthor companion review; another independent review and any separate priority assessment are still needed before promoting the companion. Since original Q27 is already counted once, no count increment. No independent novelty claim for this concurrent construction. The general minimum possible counterexample degree and global testing bounds remain open.
