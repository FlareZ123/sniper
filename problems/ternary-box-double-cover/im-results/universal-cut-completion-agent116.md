# Universal cut-completion rigidity for ternary all-pair skeletons

Agent116, 2026-12-12. This removes the finite-search hypothesis from the **structural** part of the low-deficiency factorization in [active-deficiency-agent116.md](active-deficiency-agent116.md) and its [extension](active-deficiency-five-agent116.md). The numerical wall margin bounds still use the finite certificates. No unrestricted wall or original double-cover solution is claimed.

## Theorem

Let V be a distinct-word all-pair skeleton in [3]^p, p>=1, with every coordinate active (nonconstant). Split its words into two nonempty classes X,Y. Write P for points covered by one word of each class, F for points covered by two words of the same class. The support U is P disjoint union F. Define

    Z = {z in [3]^p : A_z intersect F is empty}.

Then:

1. Each A_z for z in Z meets P.
2. For distinct z,z' in Z, A_z intersect A_z' is disjoint from U. Equivalently, the traces A_z intersect P are nonempty and pairwise disjoint.
3. For any z (not necessarily allowed), the graph on V with edges uv whenever A_u intersect A_v intersect A_z is nonempty is connected. Thus allowed z are exactly those for which this graph is bipartite with bipartition X,Y.
4. A third class completing the two fixed classes in a new coordinate exists exactly when all of Z covers P and each point outside U belongs to at most two of its boxes. If it exists it is **unique**, and is precisely Z. When P is covered, the multiplicity outside U is automatically even. Coverage of P can equivalently be tested by one Kraft equality at an arbitrary t in X:

       sum_(z in Z) 2^(-h(t,z)) = sum_(v in Y) 2^(-h(t,v)).

   The outside-U multiplicity condition can equivalently be tested by trifference of all triples of distinct Z words.

These statements are purely analytic and hold for all sizes and dimensions.

## Binary circuit lemma

Over F_2, let p_a be the pair-incidence vector 1_[3] minus {a}. They span the two-dimensional even-sum subspace E of F_2^3, with p_0+p_1+p_2=0. The tensor v_t=product_i p_(t_i) belongs to E tensor power p. Since V covers each point zero or twice, sum_(t in V) v_t=0. No nonempty proper subset has zero sum: choose a selected word and an unselected word; their all-pair boxes necessarily intersect, and at such a point precisely those two V words are active. Thus V is a circuit, i.e. a minimal nonempty binary dependence.

Restriction of E to any two alphabet values is a linear isomorphism: the omitted value equals the sum of the retained values. Consequently restriction of E tensor power p to any all-pair box is an isomorphism. If the intersection graph of the restricted V boxes on A_z were disconnected, one component would be a nonempty proper subset covering A_z evenly (every point in its support has both active words in the component). By injectivity it would be a binary dependence of V, contradiction. This proves part 3. Part 1 follows because A_z intersects every A_t, and an active partner at any such point must be in the other class if z avoids F.

## Proof of disjointness on P (the key step)

Suppose z,z' are distinct allowed words. Let D be their nonempty set of differing coordinates, and J its complement. At each i in D denote the third color (other than z_i,z'_i) by c_i. Their box intersection consists exactly of points with D-coordinates c and J-coordinates in the common pair box A_(z|J).

Fix any y in that common J-box. Project onto D the multiset of words of V whose J-box contains y, keeping their X/Y classes. This projected multiset covers each D-point zero or twice. At c, either no projected word is active, or exactly two occurrences a,b are active. In the latter case these are opposite-class occurrences since c lies in both A_(z|D) and A_(z'|D) and z,z' avoid F. Their projected words have only the colors z_i,z'_i (never c_i).

For any other projected occurrence w, take the member a or b in its own class, say a. Its all-pair box is disjoint from A_a within A_(z|D): a common point would, together with y, be a forbidden same-class intersection in A_z. Therefore some coordinate i in D has a_i,w_i,z_i pairwise distinct. Since a_i is z_i or z'_i, necessarily a_i=z'_i and w_i=c_i. Apply the same reasoning with z' to find j with a_j=z_j and w_j=c_j. The coordinates i,j are different. Thus each other projected occurrence uses the third color c in at least two coordinates.

Restrict this projected exact-zero-or-two cover to the binary box A_c, whose coordinate values are z_i,z'_i. Identify these values with the two Boolean values and express incidence functions as multilinear polynomials over F_2. A projected word with h occurrences of c has indicator of degree at most |D|-h: a c side contributes the constant one, and a z/z' side contributes a Boolean literal. Hence all occurrences except a,b have degree at most |D|-2. The two remaining indicators are products of |D| literals, each literal X_i or 1+X_i. The total polynomial is zero, because the coverage is even and multilinear Boolean polynomial representation is unique. For each i, compare the coefficient of product_(j != i) X_j. The coefficient from each of a,b is the constant term of its i-th literal, so cancellation implies their i-th literals coincide. Therefore **a=b as projected words**. The argument includes |D|=1, when no other occurrence can exist. In fact no further projected occurrence is possible, since every all-pair box intersects A_a and a already occurs twice.

Now fix any binary D-pattern v (v_i in {z_i,z'_i}). At every y in the common J-box the number of active V words with D-pattern v is either zero or two: if nonzero, they are precisely the two occurrences just shown identical on D. Thus the sum over F_2 of their J pair tensors vanishes on the common J-box, and hence vanishes everywhere by the restriction isomorphism (including the empty J case). Multiply by the fixed D pair tensor v_v. The subset of V words with D-pattern v is a binary dependence. By the circuit lemma it is empty or all V. If A_z intersect A_z' met U, at some y the two active words would supply a nonempty such subset. All V would then be constant on every coordinate in D, contradicting activity. This proves part 2.

## Completion, parity and Kraft test

In an extension by a new coordinate, write the three projected class multiplicities at a point as a,b,c. The pairwise sums must be zero or two. The only possible triples are (0,0,0),(2,0,0) and permutations, and (1,1,1). With X,Y fixed, the third class must avoid F, cover P once, and cover the holes zero or twice. No repeated third word can occur since every allowed word meets P. The pairwise-disjoint traces on P show that all allowed words are necessary if a completion exists.

If their union covers P, then the binary sum of the Z tensors agrees with the X sum on U: both are one on P and zero on F. Since U contains at least one all-pair box, the restriction isomorphism implies equality everywhere. This proves even multiplicity outside U. To ensure zero or two, it suffices to exclude a common point of any three Z boxes, equivalently require at least one coordinate with three distinct missing colors for each triple. This proves part 4 except for the one-word test.

For any t in X, the intersections A_t intersect A_v for v in Y partition P intersect A_t. The intersections A_t intersect A_z for z in Z are disjoint, contained therein, and their sizes are 2^(p-h(t,z)). The displayed Kraft equality therefore says exactly that they cover P intersect A_t. Binary restriction injectivity then gives the same equality of Z and X incidence sums everywhere as above. Since their P traces have multiplicity at most one, they cover all P. This finishes the proof.

## Universal structural factorization

The preceding [small-slice factorization](active-deficiency-agent116.md) applies without any bound on r=a+b. Indeed, pick a coordinate of any skeleton, with two classes X,Y of size >=2. Their projected union V is a distinct-word skeleton on its active coordinates, with all remaining coordinates constant at w. For each fixed tail y in A_w, the third-class types must complete X,Y on the active core. By the theorem the completion is the unique set Z. Every z occurs with exactly one tail box at each y in A_w. For each z choose a point of its nonempty private trace on P. At a tail outside A_w, the number of its third-class boxes active is zero or two, as tested at that private point (no other allowed type meets it). Add the word w to its tail group to obtain a tail skeleton (or a duplicate neutral word). Two nontrivial tail groups have supports intersecting precisely A_w, since their core boxes always intersect and simultaneous twofold coverage outside A_w is forbidden. As proved in the preceding manuscript, their active-coordinate sets are disjoint: two words differing from w at a shared coordinate have intersection extending outside A_w. Thus the full skeleton is a pointed gluing of its core K=(X,Y,Z) with these tail factors, up to constant padding.

This is the same decomposition used earlier, but the uniqueness and private-point verification no longer requires any finite computation. The remaining finite task in the deficiency-five theorem is only to bound the E3 margins of the small cores. The theorem supplies a much cheaper exact completion test for larger-core searches and a structural route toward classifying irreducible skeletons. It does not by itself prove a universal bound on their sizes or hole partitions.

Independent review and literature priority remain pending.
