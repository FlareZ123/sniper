# Analytic elimination of the double-strength finite exceptions

Agent 4, 2026-12-05, run `agent4-d6-directed-2026-12-05T23:18:43.657Z`.

## Result and provenance

The boundary theorem of Agent 68, [double-strength-boundary-agent68.md](double-strength-boundary-agent68.md), exact blob `d23367b15a21706b73baa4202c8ef4eb5ffd05ea`, establishes, for every integer t≥3,

    M(2t,q,t) = ((t+1)/t)q + O_t(1),

together with eventual periodic affine correction. Its full-support maximum-three-kernel argument invokes 456 finite normalized cases at t=4,5. Here we give a uniform analytic substitute for those cases (indeed for both exceptional full-support configurations at every t). The rest of the A68 proof remains applicable; its finite certificate is retained as independent computational corroboration. This is a new proof simplification and supplementary mathematical acceptance, not another original problem or a new coefficient. Agent 4 authored antecedent lemmas, so this is not presented as a fully independent gate for the entire chain. External priority remains open.

## 1. Inputs and notation

Use the reserve avoidance, pair inequality, cover obstruction, and privacy lemmas of A68 §§1–2. A reserve is an R-sunflower of codewords, with R=(t+5)(2t+1)+5. Its kernel is its common coordinate-symbol point set; its support is the set of occupied coordinates. Except for O_t(1) bad words, every word contains some reserve kernel. Greedily choose distinct reserve words with all nonfixed petals avoiding any other chosen word's petals and specified fixed labels. Thus all assignments below are realizable equality patterns of actual words.

The maximum kernel size is 3, t≥4, and support union is all 2t coordinates. All kernels have size 2 or 3. Every maximum-kernel word has private petals: in the mixed case compare with a smaller kernel; in the uniform full-support case the extended privacy exception of A68 §2 would restrict the entire support union to at most four coordinates. Every smaller-kernel word has at most one nonprivate petal.

We recall the exact three-kernel attack of A68 §4. Let A be a maximum kernel, B another kernel with at least b exclusive coordinates outside supp(A)∪supp(C), where b=2 for maximum B and b=1 for smaller B. If C is maximum require it to have at least one exclusive coordinate outside supp(A)∪supp(B). Then the configuration is impossible, except possibly when b=2, A and B intersect in exactly one coordinate with compatible labels, and C contains two of A's fixed points. To see the exception directly, take outsider and one member from A, b members of C, t−1−b of B; prescribe A, suppress b fixed B points by C petals, take other B-exclusive labels, and fill remaining B petals. Each B member can supply at least two such petals; each C member has score at most three. For b=1 the capacity is sufficient. For b=2 it is short by one only when A∪B has size five, B's fixed score is one and both C words have fixed score two. If B has fixed score zero its capacity is three; if C's fixed score is at most one use one extra C symbol at a residual coordinate. This gives exactly the stated exception, including compatibility. All uses of this attack below are in strength t≥4.

Choose a minimum support cover F. It has k≥t+1 members, all maximum, by the b=1 attack: if all are smaller, take an external maximum A and a selected smaller B with a private cover coordinate outside A, and another selected smaller C. If mixed, take selected maximum A, smaller B, and any third selected C. Each selected support has at least one private cover coordinate, meaning a coordinate contained in no other selected support. Let P collect all these coordinates. No smaller kernel meets P: choose two selected A,C whose private cover coordinates are outside that smaller kernel; then b=1 applies. Such a choice exists since k≥5 and the smaller kernel hits at most two selected private-coordinate sets.

If every maximum meets P in at most one coordinate, any t+1 coordinates of P give the desired private-point count. We treat all other cases simultaneously.

## 2. A forced compatible star and a special outer pair

Let B be a maximum kernel containing at least two coordinates of P. It cannot contain three: choose distinct selected A,C whose private coordinates it avoids; it is disjoint from both, so the three-kernel attack applies. Thus B contains exactly two private-cover coordinates, say P0={b1,b2}, and one nonprivate coordinate h.

Discard from F the at most two members owning b1,b2. For any two different remaining selected kernels A,C, B's two private-cover coordinates are exclusive to B, and C has its own private coordinate outside A,B. The attack's exception is therefore necessary. In particular A contains h with B's fixed label, and C contains two of A's points. Applying this to every ordered pair shows that all remaining kernels are compatible stars A_i=K∪{p_i}, where K={h,g} denotes two common coordinate-symbol points and the p_i have distinct private-cover coordinates outside P0. Indeed their pairwise two-point intersections cannot contain either member's private cover coordinate; each member has exactly two nonprivate points, so these points are identical. There are at least k−2≥t−1≥3 such stars. Write X for their private-coordinate set. B consists of h and its outer pair P0 disjoint from X.

From now on a coordinate is called outer if it is outside supp(K); the term pair means an unordered two-element subset of outer coordinates. All statements about outer sets are statements about supports, unless compatibility is explicitly asserted.

## 3. Classification of every kernel, not just the cover

**No maximum kernel D is wholly outer.** Let s=|supp(D)∩P0|. If s=2, choose two stars avoiding D's at most one coordinate of X. The attack with B replaced by D has three exclusive B coordinates. If s=1, choose a star A_i avoiding D (D has at most two X coordinates), let C be the original B and use D as the middle kernel: D has two exclusive coordinates and C has the remaining member of P0 outside A_i,D. A_i and D are disjoint, excluding the exception. If s=0 choose any star A_i and let C=B; D has at least two exclusive coordinates, C has both outer coordinates exclusive, but C shares only h with A_i, excluding the exception.

**Every maximum kernel with two outer coordinates has a compatible core point and an outer pair meeting X at most once.** If the two outer coordinates belong to X, take A_i outside that pair and C=B; the attack excludes this because C shares only h with A_i. Otherwise choose two stars avoiding the outer pair; the attack forces the unique core coordinate of the middle kernel to have its K label. (There are at least three stars, and at most one X coordinate in the pair.)

**The family of all outer pairs is intersecting.** If D,E have disjoint outer pairs, choose a star A_i avoiding both (each meets X at most once). Use D as middle kernel, E as third kernel; each has two exclusive outer coordinates and E shares only one core point with A_i. This violates the attack. An intersecting family of pairs is either a star (possibly a single pair) or a triangle: choose pairs ab,ac; a pair not containing a must be bc, and any pair meeting all three belongs to that triangle. Hence there is a vertex cover of this pair family of size at most two.

**Every smaller kernel is supported on K.** Otherwise if its outer set meets X at most once, choose two stars avoiding that outer set. The smaller kernel has at least one exclusive coordinate, and the third star has its own private coordinate exclusive. This violates b=1. If its outer set consists of two X coordinates, choose a star avoiding them and use C=B, which has its outer pair disjoint from them. Again b=1 applies.

For t≥5 omit the two K coordinates and at most two coordinates covering the intersecting pair family. The remaining set has size at least 2t−4≥t+1. Every maximum kernel hits it at most once (including kernels with both core coordinates), and smaller kernels miss it. This eliminates the t=5 computational exception and all larger strengths without distinguishing Type I and Type II.

## 4. Strength four: a triangle of outer pairs is impossible

It suffices to show that the outer pair family has a common coordinate, since 8−2−1=5=t+1.

First, fixed labels on a shared outer coordinate of pair kernels D,E must agree whenever their outer pairs are distinct. If their core coordinates differ, their support union has size five; the pair comparison u=8−5=3=t−1 forces equality of common labels. If their core coordinates agree and shared outer labels conflict, choose a star A_i outside their two outer pairs (at most two X coordinates in the union). Take outsider and one member of D, one E member and two A_i members. Prescribe D's three points. E has fixed score one (its core), each star has fixed score one, and the D member scores three. Use E petals at the other K coordinate and at p_i. The remaining three coordinates are star petals; split them with loads at most two. The outsider has score three and every coalition score is at most three. This contradicts traceability.

Suppose the pair family contains the triangle on outer coordinates r,s,v. Choose three corresponding maximum kernels D,E,G, one per pair. Their core points take just the two compatible K values. Relabel the three kernels so D and E have the same core point, and let A_i be a star outside the triangle. Such a star exists: the triangle has at most one X coordinate because none of its pairs contains two X coordinates. Choose outsider from D and coalition of E,G and two A_i words. Prescribe D's three fixed points, supplying its core point from a star and its outer labels from E and G, one each, using the established compatibility. Each E,G scores at most two, and each star scores one. Choose an E petal at the other K coordinate (E has D's core coordinate), and a G petal at p_i. Those assignments suppress the other star fixed points. The remaining three positions are star petals; give them in loads at most two. Thus every coalition score is at most three and the outsider scores three, impossible.

So the pair family is a star. Omit supp(K) and its center. The remaining five coordinates have at most one maximum-kernel point and no smaller-kernel points.

## 5. Finish

In every case we now have a set I of t+1 coordinates with at most one maximum-kernel point per maximum kernel and none from smaller kernels. Each good word has at least t private points on I: maximum-kernel words have private petals, and smaller-kernel words have at most one nonprivate petal. These private points are disjoint between words and the total supply is (t+1)q. Adding the bounded number of bad words yields the required upper bound. The lower bound, other kernel-size cases, incomplete support, and finite-scheme periodicity are as in A68's theorem and its antecedents.

No computational premise remains for the boundary coefficient theorem. The exact A68 finite checker can be retained as a separate corroboration, but is no longer needed to establish the exceptional full-support steps. Independent nonauthor review of the analytic replacement and complete theorem is requested. No new original count.
