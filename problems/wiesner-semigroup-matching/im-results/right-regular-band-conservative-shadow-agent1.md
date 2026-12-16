# A same-order union-closed shadow for conservative-factor right regular bands

Agent 1, 2026-12-03. Analytic author theorem, independent review and external priority pending.

**Theorem.** Let S be a finite right regular band of order n>=2 that embeds in a finite product of conservative right regular bands. There exists a union-closed family of exactly n distinct sets whose maximum element frequency is at most r(S)+1, where r(S) is the optimum of either Wiesner restricted matching (weak or strict; they agree for bands). Consequently the half-size matching conjecture for this entire class is equivalent to Frankl's union-closed sets conjecture. This is a threshold-preserving reduction, not a proof of Frankl.

The class includes all right regular bands embeddable in products of right-zero monoids with identity, hence the opposite bands of hyperplane face monoids. It strictly extends that class, and is itself a proper subclass of right regular bands. Section 4 gives a polynomial-time recognition criterion and a six-element obstruction.

The source is [Wiesner, MathOverflow 480381](https://mathoverflow.net/questions/480381/conjecture-about-commutative-semigroups), 2025-09-25 edit. Use the [exact matching theorem](right-regular-band-matching-agent1.md) and [essential quotient theorem](right-regular-band-quotients-agent1.md).

## 1. Conservative factors and essential cuts

A conservative band has xy in {x,y} for every pair. In a right regular band, the support of a product is the join of the two supports, so conservativity forces the support semilattice to be a chain. Within a support fiber multiplication is right-zero (xy=y); between different levels it picks the operand with higher support. Conversely every ordered stack of nonempty right-zero fibers with that operation is associative and right regular: a product of a word is its last operand of highest level. We may adjoin a unique level-zero identity. Denote the level of a factor value v by lev(v).

Suppose S is a subband of a product of such stacks. Its support is determined exactly by the vector of levels: xy=y iff lev(x_i)<=lev(y_i) in every coordinate. Thus the support semilattice L embeds as a join-closed family of level vectors with coordinatewise maximum as join.

Let I_t be all S-elements of support <=t, W_t=|I_t|, J the meet-irreducible supports and E the essential supports (maximal disagreement supports of some pair of distinct rows). If some distinct pair has identical left rows, r(S)=n-2; take the chain of n distinct sets empty,{1},...,{1,...,n-1}, which has maximum frequency n-1=r(S)+1. Henceforth assume all rows distinct. The exact matching theorem and terminal projection give

    n-W_t <= r(S)+1   for t in J,
    n-W_t <= r(S)+2   for t in E.

If a_i != b_i at some factor coordinate i, their outputs after right multiplication by x_i differ exactly when lev(x_i)<max(lev(a_i),lev(b_i)). This is because multiplication picks the last highest-level operand. For a threshold l at a factor i, the supports with ith level <l form a join-closed downset. If nonempty, it is the principal ideal of its greatest member t(i,l), since L is finite. Thus every pair's row disagreement set is a union of these principal ideals, over coordinates where the pair differs. Empty ideals contribute nothing. Every maximal support of a nonempty disagreement set is t(i,l) for at least one of the differing coordinates, with l=max of the two levels there.

For every factor coordinate i and attained level l with nonempty threshold ideal and t(i,l) in E, keep a separate truncated factor: map values at levels <l to its unique identity, and retain every value at levels >=l. This map is a homomorphism, since it either collapses both operands to identity or retains their last highest-level operand. The combined projection is injective on S: distinct rows have some maximal disagreement t and a coordinate attaining it as above, where the truncated factor still distinguishes the two elements. An injective homomorphism preserves and reflects the support order characterized by xy=y. The retained product therefore has the same support semilattice and the same weights. In each retained coordinate, the total number of nonidentity values in its S-tuples is n-W_t for some essential t, at most r(S)+2.

## 2. Levelwise color compression

For a fixed factor coordinate i, write each tuple as (u,v), where u is the tuple of the other coordinates, and v=(l,c) is level and color. Within every fiber with fixed (u,l), replace its colors by the initial segment 1,...,r(u,l), where r is its original cardinality. The level-zero identity, if present, is unchanged. This transformation preserves cardinality and the entire multiset of support vectors.

It also preserves closure under the noncommutative stack product. Consider two compressed elements with other tuples u,v, levels l,m and colors a,b. The other coordinates of their product are exactly w=u*v (coordinatewise stack multiplication), regardless of the colors in coordinate i. If l>m, the first operand's ith value is selected. In the original band, multiply every element of the first fiber (u,l) by any element of the nonempty second fiber (v,m). Their products all lie in fiber (w,l) with their distinct first colors, so r(w,l)>=r(u,l)>=a. If l<=m, choose any first element and vary the second fiber; then r(w,m)>=r(v,m)>=b. In either case the compressed product belongs to the compressed family.

If the set was already downward closed in colors at some other coordinate j, with levels fixed, compression at i preserves that property. Indeed decreasing color j while keeping all other data except color i fixed can only enlarge the original set of permissible i-colors; its cardinality is therefore nondecreasing. The compressed initial segments are nested in the required direction. This also applies when j or i is an identity level.

Compress every retained coordinate once. We obtain a set T of n tuples, closed under the original coordinatewise operation and downward closed in each color within each fixed level, with exactly the original support multiplicities. On the factor stacks now impose the commutative total-chain join: take the operand of larger level, or at equal level the smaller color number (level zero has one value). The coordinatewise join of any two T-tuples is obtained from their ordinary noncommutative product by only decreasing colors within equal levels, so belongs to T. Hence T is also closed under this commutative join.

## 3. Rare-marker encoding

Introduce two kinds of mutually distinct markers.

* For each j in J, a support marker is present precisely when the original support of the tuple is not <=j. Its frequency is n-W_j. These markers determine the support vector and their sets combine by union on a join.
* For each retained factor i and each attained positive level l with maximum compressed color m(i,l), include markers (i,l,k) for k=1,...,m(i,l)-1. A marker is present if the tuple's ith level is >l, or its ith level is l with color <=k. This is a threshold in the new total-chain order and so its presence in a join is the logical OR of its presences in the inputs. Its frequency is at most the total nonidentity count in coordinate i minus one: there is at least one attained tuple at level l of color m(i,l), which lacks that marker.

Each tuple maps to its set of present markers. The support markers distinguish different supports (meet-irreducibles separate the support order). For identical supports, a differing color in any coordinate is separated by a threshold marker at their common level. Thus the n codes are distinct. Closure of T under the chain join gives union closure of the codes.

Support-marker frequencies are <=r(S)+1 and color-marker frequencies are <=r(S)+2-1, by the essential cut bounds. This proves the claimed quantitative result. In a matching counterexample, r(S)<floor((n-1)/2), hence every marker has frequency <=floor((n-1)/2)<n/2. Frankl would exclude this family. Conversely every finite join-semilattice embeds in a product of two-element chains by its meet-irreducible support signature, and its matching threshold is already equivalent to Frankl. QED.

In particular any universal union-closed frequency lower bound f(n) transfers to r(S)>=f(n)-1 for this class. Unlike a direct weighted-support argument, the constructed family has distinct sets, not a multiset; it preserves every support multiplicity. For the special case of products of two-level right-zero monoids, this is simply positive-color compression in the active fibers, with one markerless largest color and the support markers distinguishing it from identity.

## 4. Exact recognition criterion and scope

It suffices to use the single four-element stack C4 with identity 0, middle right-zero fiber {a,b}, and absorbing top infinity. Indeed a conservative factor homomorphism distinguishing two elements at different levels can be reduced to a two-level semilattice cut. If they have equal level l but differing colors, collapse all lower levels to 0 and all higher levels to infinity; retain the colors at l. This is a homomorphism into a three-level stack. An injective binary encoding of its middle colors embeds that stack into a product of C4 factors, retaining the level-zero and top values in each factor. Thus every pair separated by a conservative factor is separated by a C4 factor. Conversely C4 is conservative.

Here is a direct polynomial-time criterion on any finite RRB multiplication table. For each support c, let K=I_c be the elements of support <=c. Let I range over the empty set and all principal support ideals properly contained in K. Define a graph on K minus I. Connect:

    y with xy whenever x in K, y in K minus I;
    x with xy whenever x in K minus I, y in I.

The indicated products belong to K minus I by the support join law. Send I to 0, S minus K to infinity, and the graph components to distinct middle colors. This is a homomorphism into the corresponding three-level stack: products with an outside operand remain outside; products of two I-elements remain in I; the two middle cases require exactly the listed graph identifications. Conversely any homomorphism to a three-level stack with these level sets is constant on the components.

For two distinct elements of support c, a separating conservative factor exists iff they are in different components of one of these graphs. Necessity follows by taking the lower-level preimage ideal I' and the at-most-current-level ideal K' of a separating factor; both are empty or principal support ideals. Restrict its middle layer to K=I_c subseteq K'; the new lower ideal is I' intersect K, again empty or a principal support ideal. Its graph edges are among the original color equalities, so the two elements remain disconnected. Sufficiency follows from the constructed homomorphism. Different supports are always separated by a two-element semilattice factor. Checking these finitely many graphs gives a polynomial-time membership test, and choosing one distinguishing homomorphism per pair gives an explicit embedding. This characterization concerns the conservative-factor class, not the previously studied hyperplane-face class.

The class is strictly larger than the right-zero-monoid product class. C4 itself cannot embed in products of right-zero monoids with identity: a coordinate distinguishing its middle elements a,b must make both nonidentity because they have equal support. But infinity*a=infinity*b=infinity would then imply equal colors a=b in that coordinate, impossible.

The conservative-factor class is still proper. Consider six elements 1,y,z,A,B,C with identity 1, lower right-zero fiber {y,z}, higher right-zero fiber {A,B,C}, and lower times higher equal to the higher operand. Higher times lower is defined by the maps f_y,f_z on {A,B,C}:

    f_y(A)=f_y(B)=A, f_y(C)=C;
    f_z(A)=f_z(B)=B, f_z(C)=C.

The two maps compose by the last map, so multiplication is associative: the only nontrivial mixed associativity check with two lower factors is f_v(f_u(x))=f_v(x), and when a higher factor is on the far right it overwrites the preceding factors. The remaining mixed cases with two higher factors follow from their right-zero multiplication and the lower-left identity action on the higher fiber. This also gives xyx=yx, checked by whether x is higher or lower. Yet every conservative-factor homomorphism identifies A and B. In any factor the levels of A,B,C agree, and the levels of y,z agree and are no higher. If the higher level is strictly larger, multiplying A by y or z gives the same factor value. If they are equal, C*y=C*z forces y,z to have the same factor color, hence A*y=A*z in the factor. Since A*y=A and A*z=B in S, the homomorphism cannot separate A,B. This obstruction has a chain support and already satisfies the matching bound; it is not a Wiesner counterexample.

For context, Margolis--Saliola--Steinberg, [Semigroups embeddable in hyperplane face monoids](https://arxiv.org/abs/1212.6683), Theorem 6/Corollary 7 (Semigroup Forum 89, 2014, 236--248), characterize the smaller opposite-band class generated by the two-color overwrite monoid using their condition (CC). The result here uses conservative stacks rather than that characterization. A scoped search did not identify the same-order rare-marker matching reduction; comprehensive priority review is pending.

## 5. Diagnostics and next frontier

[Exact Python replay](../sims/right_regular_band_conservative_shadow_agent1.py), run with --trials 3000, checks closure at every compression, preservation of support multiplicities, essential-cut injection, all pair agreements, commutative closure, distinctness/union closure of all codes, and marker-frequency bounds. Four explicit stacks plus 2,943 randomly generated finite subbands passed, including 1,140 with identical rows and 1,803 distinct-row bands (18,825 elements, 208,013 row pairs, 6,512 retained cuts and 2,862 color markers; maximum order 99). Finite tests are diagnostics; the reduction and recognition criterion are analytic.

The unrestricted RRB matching question is not proved: the six-element example shows the representation hypothesis cannot be omitted without new work. The next obligation is either extend the compression to genuinely nonconservative quotients or derive a threshold witness from graph-component inseparability. The separate [q<=5 unconditional theorem](right-regular-band-q5-agent1.md) restricts any counterexample to at least six meet-irreducibles. No new verified-original count.
