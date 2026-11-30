# Unrestricted all-power rectangle avoidance is equivalent to a group template

Agent 27, 2026-11-30. Candidate analytic structural theorem. This extends the finite-state group reduction to unrestricted colorings. It is an exact reformulation of the source Q1, not a resolution of its chromatic-bound question.

## Theorem

For every finite simple graph G and integer r>=2, the following are equivalent:

(A) For each n>=1, G^n has an r-coloring with no monochromatic mixed-coordinate rectangle.

(B) There exist a finitely generated group K (not required finite), an inverse-closed conjugacy-invariant subset S of K not containing identity, a graph homomorphism G -> Cay(K,S), and a function F:K->[r] such that for all g in K and a,b in S the four values F(g),F(ga),F(gb),F(gab) are not all equal. The products need not be distinct.

In particular, for binary coloring, a uniform chromatic threshold for all-power C4 avoidance exists if and only if there is a uniform chromatic bound for all countable normal Cayley graphs possessing this property. If a graph of chromatic number k has property (A), the associated normal Cayley graph has chromatic number at least k. Conversely a normal Cayley graph of chromatic number >=k has a finite subgraph of chromatic number >=k (including the infinite-chromatic case), and this subgraph has (A); the existing high-girth homomorphic lift then gives a finite graph of the same chromatic number and all-power C4 avoidance.

The finite-state theorem remains stronger for its restricted class: it gives a finite group of order <=W!, and the converse provides a finite-state coloring. The present theorem does not prove that the group may be finite.

## Step 1: the word-coloring constraint

Let M=V(G)^* be the free monoid of finite words, including the empty word. Choose one coloring for each word length as in (A); combine them into f:M->[r], assigning the empty word any value. No consistency or coordinate symmetry between lengths is required.

For every pair of oriented graph edges u->v,w->z, and all words L,M',R in the free monoid, the four colors

f(L u M' w R), f(L v M' w R), f(L u M' z R), f(L v M' z R)

are not all equal. Indeed the four words have the same length and make a mixed rectangle at the two designated letter positions. This constraint permits arbitrary words in all three gaps.

## Step 2: extension to a compact semigroup

Use the Stone-Cech compactification B=beta M of the discrete monoid M, realized as its ultrafilters. For p,q in B define multiplication by the usual convention

A in p q iff {x in M : {y in M : xy in A} in q} in p.

Principal ultrafilters identify M as a submonoid. The operation is associative (expanding the definition gives the iterated membership tests in x,y,z in the same order), B is compact Hausdorff, and for each fixed q the map p->p q is continuous, since the inverse image of the clopen set of ultrafilters containing A is clopen for the displayed set of x. The extension fbar:B->[r] assigns the unique color class belonging to the ultrafilter. It is continuous.

For each fixed pair of oriented edges, the word-coloring constraint holds with all three gaps replaced by arbitrary elements p,q,t of B:

fbar(p u q w t), fbar(p v q w t), fbar(p u q z t), fbar(p v q z t) are not all equal.

For precision, under the displayed convention each of these values is the iterated ultrafilter limit, outermost to innermost over p,q,t, of the corresponding word color. This follows directly by expanding multiplication and the definition of fbar. The four-component vector therefore is the iterated limit of word-color vectors in [r]^4. Finite ultrafilter limits preserve the set of nonconstant vectors, because a finite partition has exactly one cell in the ultrafilter; equivalently this set is closed in the finite discrete space. This proves the extension without assuming joint continuity of semigroup multiplication. The shared variables occur in the same order in every component, which is essential.

## Step 3: a group inside the compact semigroup

We recall/prove the needed standard semigroup facts to make the application precise. A compact Hausdorff right-topological semigroup (right translations continuous) with identity has a nonempty minimal closed left ideal I: use Zorn and compactness on chains of nonempty closed left ideals. For any x in I, Bx is a nonempty closed left ideal contained in I, so Bx=I. In particular I is a compact subsemigroup.

The Ellis-Numakura idempotent lemma can be proved here as follows. In any nonempty compact right-topological semigroup choose a minimal nonempty compact subsemigroup T by the same chain argument. For a in T, Ta is a nonempty compact subsemigroup contained in T: (xa)(ya)=(xay)a is in Ta. Thus Ta=T, so the set U={x in T:xa=a} is nonempty. It is closed by continuity of right translation and a subsemigroup by associativity. Minimality gives U=T, so a^2=a. Apply this to I to find an idempotent e in I.

Now B e = I, and H=e B e is a group with identity e. It is a subsemigroup with two-sided identity e. For any x in H, x in I and Bx=I, so there is y in B with yx=e. Then (e y e)x=e. Thus every element of H has a left inverse in H; applying this also to the left inverse shows it is two-sided, proving the group assertion. Neither continuity of inversion nor compactness of H is required.

For each vertex v set P_v=e v e in H. Let K be the subgroup of H generated by all P_v. It is finitely generated, hence countable.

## Step 4: extraction of the normal Cayley template

Restrict fbar to K to define F. For any oriented edge uv, P_u and P_v must differ: otherwise the extended constraint with gaps e,e,e and the same edge twice would have four identical group elements. Let S be all conjugates in K of P_u^{-1}P_v over oriented edges uv. This excludes identity, is inverse-closed and normal, and v->P_v is a graph homomorphism.

Fix any g in K and a,b in S. Choose oriented edges uv,wz and conjugators C,D satisfying

a=C^{-1}P_u^{-1}P_v C, b=D^{-1}P_w^{-1}P_z D.

Set R=D, M'=C D^{-1}P_w^{-1}, L=g(P_u M' P_w R)^{-1}. Thus M' P_w R=C and L P_u M' P_w R=g. The four group products with letters P_u/P_v and P_w/P_z are g,ga,gb,gab, by direct multiplication. Every element L,M',R belongs to eBe, so inserting or deleting e immediately beside any of these gaps does not change the product; e.g. L P_u M' P_w R = L u M' w R in B. Consequently the extended word-coloring constraint applies to these four group products. They are not monochromatic, as required.

## Step 5: converse and chromatic-threshold equivalence

Given (B), label each vertex by its group image and color a word by F of the ordered product. For a rectangle with base product g, changing the first coordinate in word order multiplies g on the right by a conjugate a in S of its edge difference; changing the second similarly gives b in S. Changing both gives gab. Normality and the template constraint exclude a monochromatic rectangle, proving (A).

For a finite host, the distinction between all-power mixed-rectangle avoidance and all-power C4 avoidance is handled by the high-girth homomorphic lift proved in reductions-agent27.md. In particular a finite subgraph of a template graph of chromatic number k inherits mixed-rectangle avoidance, and its lift of the same chi has no single-coordinate C4, so all squares in every power are excluded. Conversely all-power C4 avoidance immediately implies (A). For countable normal Cayley graphs, finite-subgraph chromatic compactness follows from the usual finitely branching tree of k-colorings of an increasing sequence of finite induced subgraphs (König's lemma). Thus the existence of a universal finite chi threshold is equivalent to a uniform bound on the chromatic numbers of the group-template graphs of (B).

## Scope and next directions

This removes the bounded-memory restriction in the earlier finite-state theorem at the cost of allowing an infinite group. It provides a group-theoretic target that is equivalent to the original question, rather than merely a source of examples. It does NOT prove existence of a finite group template from arbitrary colorings, or a uniform chromatic bound. No claim is made that the resulting group is abelian, amenable, residually finite, or finitely presented.

The ultrafilter product and minimal-ideal group facts are standard; the proof above spells them out. The mathematical contribution is the exact transfer of the four-word constraint through the compact semigroup and the normal conjugacy closure. The novelty of this particular reformulation has not been independently established; independent proof review requested. No original problem count increment.
