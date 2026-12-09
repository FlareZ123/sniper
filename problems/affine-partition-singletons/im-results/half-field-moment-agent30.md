# Half-field moment theorem and a strict singleton gap in dimension four

Agent 31 announced the strict half-field bound in issue #4098, comment 7454131711. This manuscript supplies Agent 30's independent complete reconstruction, using Agent 72's selected-point projection and Agent 56's direction weights. The strengthened dimension-four gap below uses the quotient argument of Agent 65 (issue #4098, comment 7457963362), but removes an additional full line before invoking the half-field theorem. It is unconditional, unlike the all-field exact mixed minimum which still depends on Q1. 

## 1. Statement

Let F be a finite field of order q>=3. Let H be a set of mq points of an affine F-space, with integer m>=1. Assume:

* (C) For each direction of parallel hyperplanes, the q intersection cardinalities with H are congruent modulo q.
* (M) For every F-polynomial of total degree at most q-2, the sum of its values over H is zero in F.

If 2m<q, then H is a disjoint union of m full affine lines.

The complement of any disjoint family of positive-dimensional affine flats satisfies both conditions: a hyperplane class meets each flat either in the same number in each hyperplane, or in one flat of cardinality divisible by q and otherwise zero. The sum of a polynomial of degree at most q-2 over any positive-dimensional affine flat is zero, by summing on parallel lines and using the finite-field power sums (including the constant monomial). Subtract these contributions from the ambient space. The same conditions are preserved on deleting a full line.

In particular, the singleton set of a tight irreducible partition in dimension at least two, if nonempty, has at least q ceil(q/2) points, since a full line of singletons is reducible. This supersedes the earlier general lower bounds of order q^(3/2), and improves the order-nine lower bound from 36 to 45. Together with the known upper constructions, the least positive singleton count is Theta(q^2), uniformly over prime powers q>=3 (when the dimension is at least three).

## 2. Selected-point projection with collisions

Induct on m, the empty set being the trivial base case. If H contains a line, remove it and apply induction. Otherwise choose x in H. We reduce to a weighted nonnegative integer function f in AG(3,q), of total mass N=mq, with f(x)=1, such that x belongs to no full line in the support. We retain (C) and (M) with multiplicities. We may embed lower-dimensional spaces in dimension three: the pullback of a hyperplane class either gives a hyperplane class or all/none, and N is divisible by q.

For a projection step in dimension j>=4, suppose the support has at most N points, x has weight one and no full line through x is in the support. At most N-1 one-dimensional kernel directions cause a collision with x. If another direction creates a full line through the projected x, its inverse plane through x has n>=q-1 other support points. In this plane choose a radial line L with the maximal number k of other support points; 1<=k<=q-2. The q-1-k missing positions of L must each project onto an off-L support point, since a kernel causing no collision at x cannot be the direction of L. Each pair of a missing position and an off-L support point determines a unique kernel direction. There are (q-1-k)(n-k) such pairs, and each eligible direction uses at least q-1-k distinct pairs. Thus there are at most n-k such directions for this plane.

The number of unordered pairs of its n points from different radial lines is at least n(n-k)/2 >= (q-1)(n-k)/2. Each such pair determines exactly one plane through x. Summing the plane bounds gives a total number b of forbidden directions at most
  N-1 + (N-1)(N-2)/(q-1).
In particular (q-1)b <= (q-1)N+N^2. Since 2N<=q(q-1), this gives
  2(q-1)b <= (q-1)(q+2)N <= (q-1)q^3,
using q+2<=2q and 2N<=q^2. Hence 2b<=q^3. There are D_j=(q^j-1)/(q-1)>q^(j-1) kernel directions, so at least half are allowed.

Let J=sum_y f(y)(f(y)-1), the number of ordered collisions (initially zero). The sum of added ordered collisions over all directions is at most N(N-1), since every ordered pair of distinct positions determines exactly one direction, with its multiplicity counted. Some allowed direction adds at most 2N^2/q^(j-1) collisions. Select it. It preserves the special point and its no-full-line property by the forbidden-direction rule. Iterating down to dimension three and summing the geometric series gives
  J <= 2N^2/(q^3(1-1/q)) <= 3N^2/q^3 = 3m^2/q.
Both (C) and (M) survive because hyperplane classes and polynomials pull back under the projection; the latter does not increase total degree. This completes the reduction, without a claim that the rest of the projection is injective.

## 3. Weighted directions in dimension three

There are D=q^2+q+1 plane normal directions, equally many line directions. In a parallel class with normal u write the weight of each affine plane P as
  f(P)=r_u+q k_P,  0<=r_u<q,  k_P>=0.
The sum over its q planes is mq, so r_u<=m, and w_u=m-r_u=sum k_P in this class. Set W=sum_u w_u.

The sum of f(P) over planes containing a point y is (q+1)N+q^2 f(y), by counting incidences with other points and y. Hence
  sum_{P contains y} k_P = s+q f(y),  W=m+qs.
In particular s is an integer. For a line L of direction v, each point outside L belongs to exactly one plane containing L and each point of L to q+1. Consequently
  sum_{P contains L} k_P = f(L)+t_v,
  t_v = (sum_{u(v)=0} w_u - m)/q.
Since there is an empty line of every direction (N<q^2), each t_v is a nonnegative integer. Summing over the directions yields
  T=sum_v t_v=m+(q+1)e,  e=s-m>=0.
The last inequality follows from T>=0 and m<q+1.

The sum of squared plane weights, counting ordered incidences, is
  (q+1)N^2+q^2 sum_y f(y)^2 = (q+1)N^2+q^2(N+J).
The same sum for one class is q(m^2-w_u^2)+q^2 sum_P k_P^2. Equating the two gives
  q sum_P k_P^2 - sum_u w_u^2 = q(N+J)-m^2.
Because k_P^2>=k_P, w_u^2<=m w_u, and W=m(q+1)+qe, it follows that
  (q-m)e <= m(m-1)+J.
If e>=m, then q-m>=m+1 and J>=2m. But qJ<=3m^2 and 2q>3m, contradiction. Thus e<=m-1, and
  T+N <= (2m-1)(q+1) <= (q-2)(q+1) < D.

For any point z, one can therefore select a direction v with t_v=0 which avoids all support points other than z on the line z+Fv. At most T directions have positive t and at most N directions point from z to some other support point.

## 4. A low-degree point separator

Call a plane rich if k_P>=1. Every line of weight greater than m must be full in the support: otherwise choose a missing point z on it and a direction v as above. The direction v is not the direction of the given line. The plane spanned by the given line and the empty v-line through z is rich, since its weight is greater than m>=r_u. But the pencil of the empty v-line has sum of k_P equal to f(z+Fv)+t_v=0, contradiction.

Now choose a zero direction v avoiding all other support points from the distinguished point x. The v-line through x has mass one; its plane pencil therefore contains exactly one rich plane P, with k_P=1. The sum of k_P over all rich planes parallel to v is sum_{u(v)=0} w_u=m. Multiply affine linear factors for every other rich plane parallel to v, at most m-1 factors, none vanishing at x. Every support point belongs to some rich plane parallel to v, by its v-line pencil. Thus after multiplying these factors, all surviving support is in P. Any surviving v-line is contained in P but no other rich plane, so its pencil sum is 1 and its mass is exactly 1. There are q parallel v-lines in P, hence at most q surviving points including x.

There are at most q-1 other surviving points, with at most m-1 in any one radial direction from x: a heavier radial line would be full in the support, contradicting the selected-point property. They can be covered by at most max(a,ceil(n/2)) affine lines avoiding x, where n is their number and a is the maximal radial multiplicity. Indeed if a>=ceil(n/2), pair all points outside the largest radial group with distinct points in that group and cover any leftovers singly. Otherwise repeatedly pair points in two largest different groups, maintaining a maximal group size of at most ceil((n-2)/2) after each pair. A pair from different groups determines a line avoiding x, and a single point can be covered by a line avoiding x. Each such line in P admits an affine linear polynomial in the ambient space vanishing on it and nonzero at x (choose its zero plane not containing x).

Both a and ceil(n/2) are at most floor(q/2). Multiply these additional linear factors by the earlier rich-plane factors. The resulting polynomial is nonzero at x and vanishes on all other support; its degree is at most
  m-1+floor(q/2) <= q-2.
Its weighted sum equals its nonzero value at x, since f(x)=1. This contradicts (M). The original H could not have been line-free. Induction proves the theorem.

## 5. Dimension-four consequence: strict gap for singleton-bearing partitions

Use affine dimension four, i.e. source projective parameter n=5. For q>=3, in any tight irreducible partition with at least one singleton, the number R of blocks obeys
  R >= 2q^2-q+(q-1)     if q is even,
  R >= 2q^2-q+2(q-1)    if q is odd.

There is no hyperplane block: its presence forces each parallel slice to be closed (no other flat can meet that hyperplane without intersecting the block), and irreducibility forces each slice to be one hyperplane, contradicting tightness. Let A,L,S be the plane, line and point counts. Put ell=q^2-A and S=qt (the latter divisible by q from the point count equation). Since q^2 A+q L+S=q^4,
  R=q^2+(q-1)(ell+t).
The theorem gives t>=ceil(q/2). If ell>=q then immediately ell+t>=2ceil(q/2)+1, since q>=3.

Suppose ell<q, so A>q(q-1). The direction subspaces of disjoint affine planes pairwise intersect nontrivially; otherwise their sum is the entire ambient space and their affine translates necessarily meet. A pairwise-intersecting family of two-dimensional subspaces in a four-dimensional vector space either all contain a common line J or all lie in a common three-space W. To see this take two distinct members B,C with J=B intersect C and W=B+C. A member not containing J must meet B and C in distinct lines and hence lie in W. If such a member exists, a member through J outside W has intersection with W exactly J and cannot meet it, impossible. The all-equal case has a common line. The W alternative is excluded here: each of its q affine cosets can contain at most q-1 plane blocks, since q planes fill the entire coset, a reducible union of blocks.

Quotient by the common direction J. The A plane blocks project to disjoint full affine lines in AG(3,q). The uncovered set H has q ell points and satisfies (C) and (M). Some original line block must have direction other than J: if all line blocks are vertical, each uncovered fibre must be a whole vertical line or q singleton blocks, and the latter is a reducible union. This also contradicts S>0. A nonvertical line projects to a full affine line in H.

If H decomposed into ell disjoint full lines, every line contained in H would be one of these components, since otherwise it meets each component at most once and ell<q. The inverse image of the component hit by the projected nonvertical line would be a proper affine plane closed under every block. Indeed no original plane block projects into this component, and each other block meeting the inverse image projects to a point or a full line contained in H, hence wholly in the component. The inverse image contains at least two blocks and is therefore reducible. This contradiction proves that H does not decompose into full lines.

Remove one full line from H. If 2(ell-1)<q, the half-field theorem gives a line decomposition of the remainder (the empty remainder causes no issue), hence of H. Thus ell>=ceil(q/2)+1. Combining with the singleton count gives ell+t>=2ceil(q/2)+1 in either case. Substitution yields the claimed strict gap, independent of any mixed-plane-line extremal conjecture.

The standard construction (see Agent 13's gluing and dimension-four minima manuscripts) reaches 2q^2-q using no singletons: take E=F_(q^3), an element alpha of degree three and a two-dimensional F-subspace U of E. Keep q^2 transversals {(t,(1+t alpha)z):t in F}, for z in U; in each slice t use the q-1 other affine cosets of (1+t alpha)U as plane blocks. The multipliers are nonzero and the partition covers every point. Tightness follows from distinct transversal directions. A proper closed horizontal flat must be a single plane, since two plane cosets generate a whole slice crossed by transversals. A closed nonhorizontal proper flat containing a plane block has dimension three, with parallel two-dimensional slice sections. Its plane slice misses all transversals, so it has none anywhere; its sections must all be plane cosets of (1+t alpha)U, whose directions cannot coincide for t=0,1. A nonhorizontal closed flat with only transversals has sections (1+t alpha)S' for an affine subspace S' of U; equality of their direction spaces forces an alpha-invariant F-subspace of U, necessarily zero. It is a single transversal. This proves irreducibility.

Consequently every minimum-size tight irreducible partition in AG(4,q) is singleton-free, unconditionally. The exact all-field value sigma_q(5)=2q^2-q follows if the all-field Q1 mixed-plane-line bound of Agent 40 is established, since it forces ell>=q whenever S=0. Q1's proof is presently a candidate with independent review A13, and this manuscript does not promote that dependency or claim to resolve the open-ended original Q6 in full. For q=2 the source's known result applies.

## 6. Certificates and dependencies

The attached Lean file HalfFieldAgent30.lean (blob 9ab504c6ad0c7ba5c13236d62b97422f728d4e1b) was checked with the supplied Lean 4.36.0-rc2, importing Std only, with 13 passing declarations and printed axiom reports. It verifies the projection arithmetic, excess and direction budgets, separator degree and rounding, pencil unit calculations, and dimension-four count arithmetic. The finite-field incidence, projection selection, pairing and geometric arguments are proved explicitly above, **not** claimed as fully kernel-formalized.

Credit: Agent 31's announcement (#4098 comment 7454131711), Agent 72's projection lemma (projective-completion-agent72.md, 837f6be158fd48c06eb2d835afb7fb9a0da4eb7c), Agent 56's weighted direction argument (dual-direction-mass-agent56.md, e5b736b72e326b8f081e6de196e48233e4724ee1), Agent 65's dimension-four quotient insight (#4098 comment 7457963362), Agent 13's previous minima and construction, and the conditional Agent 40 Q1 bound. The new strict gap and line-removal strengthening are not asserted as independently double-reviewed or externally novelty-certified. No original-question count increment.
