# The exact degree threshold for unbounded PArcK temperature

Agent110, 2026-12-12. **New companion theorem, author proof; independent review pending.** In conjunction with the binary construction in this dossier, the minimum maximum degree that permits unbounded Partizan Arc Kayles temperature is exactly three. More precisely, every finite simple edge-colored graph of maximum degree at most two has temperature at most two. The constant two is an upper bound, not asserted sharp; an alternating four-edge path has temperature one. No new original-problem count.

## 1. Literal conflict-graph model

The conflict graph has one vertex per original edge, with the original edge color; adjacency means sharing an endpoint. A move picks a vertex of the mover's color and deletes it and all its neighbors. This is precisely PArcK on the original graph, not an approximation: surviving edges and every possible subsequent move are identical under this bijection. For original maximum degree <=2 the conflict graph is a disjoint union of paths and cycles (and isolated vertices). Write G(w) for the value of a path with color word w. The empty path has value 0.

We use ordinary short-game order, negation, disjunctive addition and the following elementary copycat fact. For two colored induced subsets of a common conflict graph, adding blue vertices or deleting red vertices can only increase the value. In the comparison weaker minus stronger, Left's move on either summand is matched by Right on the opposite summand at the same vertex. Matching deletes the same closed neighborhood in both subsets, maintaining blue and red inclusion. Finite induction proves Right wins second. Isolated extra vertices of either color have values +1 or -1.

## 2. Uniform endpoint influence: strict order bound

For a nonempty blue-first word w define D(w)=G(w)-G(tail w). For a word beginning with two blue vertices define E(w)=G(w)-G(drop2 w). We prove, simultaneously by length:

* 0 <= D(w) < 2;
* if w has length one or starts BB, D(w) <= 1;
* 0 <= E(w) <= 2.

Color reversal gives the signed red-first / red-red versions. The nonnegative lower bounds follow from the copycat inclusion fact. Compare the full path with the negative of its suffix. Every move at a vertex shared by the two copies can be matched at the same vertex by the other player. After the matched moves, identical components away from the beginning cancel. What remains is either zero or the corresponding endpoint difference of a strictly shorter path. In the two-extra-vertex case, the two extra blue vertices either remain adjacent (a smaller E), just the first remains as an isolated blue vertex (+1), or neither remains. A shared move at vertex three, for example, removes vertex two but not vertex one. A move farther inside leaves either the shorter two-extra-vertex difference or its isolated prefix. This is true on both boards regardless of which board supplies the opening.

First prove D(w)<=2 by the second-player Right strategy in D(w)-2. Represent -2 by two red isolated vertices. Left cannot open in this numeric summand. A shared move is mirrored as above and leaves a smaller difference <=2. The only other opening is the extra blue vertex at position one. It deletes positions one and two, leaving -D(tail w)-2 (or -2 if there is no tail), strictly negative by the signed shorter endpoint bound. Right therefore wins when next to move. This proves the weak upper bound. If w starts BB or has length one, exactly the same proof with -1 works: the unpaired opening leaves -D(tail w)-1<=-1, and all mirrored residual differences still have a blue-blue start or are a single blue vertex or zero. Hence D(w)<=1 in this subcase.

Next prove E(w)<=2. In E(w)-2, shared openings are mirrored as before. Left opening at extra position one leaves exactly -2; opening at extra position two deletes positions one, two, three and leaves -D(drop2 w)-2 (if the suffix is empty, simply -2). Both are strictly negative by the shorter bound. Right wins second. No strict bound on E is needed.

Finally strengthen D(w)<=2 to D(w)<2. The BB and one-vertex subcases are already strict. Otherwise w starts BR. In D(w)-2 with Right starting, Right chooses vertex two in the full board. Write q=tail w. This leaves G(drop2 q)-G(q)-2, with drop2 allowing the empty word. If q has just one vertex, the difference before -2 equals one. If q starts RR, it is the negative of its two-red endpoint deletion difference and is <=2 by the just-established shorter E bound. If q starts RB, it is -D(q)-D(tail q)<=2 since the red endpoint difference is >=-2 and the blue endpoint difference nonnegative. Thus Right's opening leaves a nonpositive position with Left to move, which wins for Right. Since Right also wins second, D(w)-2 is strictly negative. All uses of D and E on suffixes precede w in the common length induction. The base cases follow directly. This proves the literal all-length order bounds, including the empty and singleton boundary cases.

By monotonicity and additivity of mean value mu, it follows that inserting or removing a path endpoint changes mu in absolute value by at most two (indeed a strict game order bound does not necessarily imply strict mean inequality). The direction is that of its color. This also applies if the extra endpoint is an isolated singleton.

## 3. Thermograph lemma for raw options

Use the usual short-game cooling/thermograph convention, with temperature of numbers nonpositive, and all temperature bounds here nonnegative. Denote by l_H(t), r_H(t) the left and right walls, eventually both equal to the mast mu(H). For t>=0 they are respectively nonincreasing and nondecreasing, each with absolute slope at most one. For a nonnumeric form prior to and at freezing the raw envelopes are max_L (r_L(t)-t) and min_R (l_R(t)+t); for a number its thermograph is its mast. These facts, additivity/monotonicity of mean, and the comparison of stops with numbers are the standard short-game thermograph rules (e.g. Berlekamp, Conway and Guy, *Winning Ways*, cooling; or the lecture notes https://www.math.kth.se/matstat/gru/sf2972/2015/gametheory.pdf, Section 9). They apply to arbitrary equivalent forms, with the numeric case explicitly separated below.

**Lemma.** Suppose G and every raw follower H of G have temperature <=T, T>=0. Then every Left option A and Right option B satisfy
mu(A)<=mu(G)+T, and mu(B)>=mu(G)-T.

If G is nonnumeric, let s in [0,T] be its freezing temperature. At freezing r_A(s)-s<=mu(G). Since r_A reaches its mast by T and rises at most one per unit height, mu(A)-r_A(s)<=T-s. Combine to get the first bound. The left-wall dual gives the second. If G is numeric with value m, no raw Left option A can be >=m by the reflexive game-order comparison of G to itself. Consequently its right stop r_A(0)<=m (strictly greater right stop would imply A>m). Thus mu(A)<=r_A(0)+T<=m+T. Dually for B. This handles dominated/reversible raw moves and numbers without assuming that all their options are numeric.

## 4. Induction on the total conflict vertices

Prove simultaneously that temperature is <=2 for every disjoint union of colored paths/cycles and that each of its raw options satisfies the mean bounds of Section 3 with T=2. The empty position and all-one-color positions have integer values and temperature <=0; the latter are single-player games (the integer counts the maximum possible moves). For the option-bound part in all cases use the lemma and the inductive bound on their followers.

At the induction step consider any Left vertex a and Right vertex b in a position G. Let A and B be their followers.

* If a,b are nonadjacent, both moves remain legal after the other, even if they have a common deleted neighbor. Deleting their two closed neighborhoods commutes and gives the identical double follower W. By induction on A and B, mu(W)>=mu(A)-2 and mu(W)<=mu(B)+2. Hence mu(A)-mu(B)<=4.
* If a,b are adjacent, their closed neighborhoods differ only at the two outward neighbors, each possibly absent. Both followers consist of the identical common residual conflict graph, with at most one extra endpoint in each. For a path these are the outward neighbors on the two sides of the pair; for a cycle of length >=4 they extend opposite ends of the common residual path (if the residual is empty each is isolated); for the triangle both followers are empty in that component. All other components are unchanged. By Section 2 each endpoint change has mean magnitude <=2, so again mu(A)-mu(B)<=4.

The two cases cover every pair of opposite-color legal moves. All followers of G freeze by T=2 by induction. At any t>2 their walls equal their means. If G is not a number and has not yet frozen, its raw left envelope is max_A mu(A)-t and its raw right envelope is min_B mu(B)+t. The pairwise inequality makes the former strictly less than the latter, impossible below freezing. Therefore G freezes by 2. Numeric positions already satisfy the bound. Applying the lemma of Section 3 to G now proves the raw-option mean inequalities needed for the next induction step. This argument includes disconnected graphs, all cycle lengths, and all colorings.

## 5. Consequences and limitations

Every original PArcK graph of maximum degree at most two is therefore temperature-bounded by 2. By the binary all-height construction of this dossier, maximum degree three permits arbitrary positive integer temperatures simultaneously with monochromatic degree <=2. The exact degree threshold is three. The bound 2 for degree-two positions could be sharpened; a direct enumeration through twelve conflict vertices using exact short-game arithmetic suggests a bound of 1, but this is not proved here. The alternating four-vertex conflict path BRBR has Left and Right maximal/minimal numeric options +1 and -1, with other options zero or dominated, hence temperature one (the corresponding original path has four edges). This gives 1<=sup temperature<=2 at degree two. Grid embeddability remains a separate question.

The main order and degree proofs are analytic. The independent verification request is for these precise claims, not for unproved sharp constant one or a grid statement.
