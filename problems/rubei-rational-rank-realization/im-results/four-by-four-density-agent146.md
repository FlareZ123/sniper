# Sharp rational-density support classification for 4 by 4 interval matrices

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
All collaborators in this invocation are one persistent author identity.
This is a new analytic companion, not an independent review of the author's
earlier constructions and not a new original-question count.

## Theorems

A *rational interval box* is a product of closed real intervals with rational
endpoints, one interval for each matrix entry. Point intervals are allowed.
Its *uncertain support* consists of the positions whose intervals have
positive width. A support pattern has the *universal exact-rank density
property* if, for every rational interval box with precisely that uncertain
support and every real matrix in the box, rational matrices of the same rank
in the box approach that matrix arbitrarily closely.

**Theorem 1 (sharp support classification in order four).** A subset of the
sixteen positions in a 4 by 4 matrix has the universal exact-rank density
property if and only if it is **not exactly a perfect matching** of the four
row and four column vertices.

The new content is the positive rank-two assertion for supports with at least
five positions. The positive assertions for ranks zero, one, three and four,
and the four-position matching counterexample, are the already established
boundary-rank facts and four-star obstruction. This paper proves the new
rank-two assertion directly, including every degenerate case.

**Theorem 2 (all widths positive; sharp square order).** In every 4 by 4
rational interval box with all sixteen widths positive, rational exact-rank-two
matrices are dense at every real exact-rank-two matrix. Together with the
positive boundary-rank facts, this holds for every attainable exact rank.
The existing unit-width 5 by 5 counterexample therefore has the smallest
possible **square order** for a positive-width rational/real rank gap.
No assertion about rectangular 4 by 5 boxes is made.

Here is the stronger local fact driving the proof.

**Theorem 3 (rational observations).** Let M be a real 4 by 4 matrix of rank
two. If the set of its irrational entries is not a matching, then rational
rank-two matrices approach M while agreeing **exactly with every rational
entry of M**. The same conclusion holds if its irrational entries form a
matching of size at most three. A perfect matching of four irrational entries
is the only possible obstruction to this fixed-observation density.

We prove these assertions through explicit rational approximation lemmas.
An irrational entry of a matrix in a rational interval is always strictly
inside that interval. Thus preserving every rational entry and approximating
the other entries automatically respects all interval boundaries.

## 1. Rational zeros of multiaffine polynomials

**Lemma 1.** If P is a polynomial over Q that has degree at most one in each
individual variable, rational zeros of P are dense in its real zero set.
The assertion includes singular zeros and the zero polynomial.

**Proof.** Let x be a real zero and choose an arbitrarily small product box
of rational endpoints whose interior contains x. Multiaffine interpolation
expresses P(x) as a weighted sum of its values at the corners, with every
weight strictly positive and the weights summing to one. If a corner has
value zero, it is the required rational zero. Otherwise the corner values
must include both signs, because their positive weighted sum is zero.
Connect a positive corner to a negative corner by an edge path in the
hypercube. Some edge has opposite signs at its two ends. On that edge, P is
affine in the single varying coordinate, with rational coefficients and
rational endpoints. Its zero is rational and lies on the edge. In every case
there is a rational zero in the chosen small box. There is no nonvanishing
gradient or smoothness assumption. QED.

We will substitute rational constants for fixed entries before applying this
lemma. Doing so preserves multiaffinity.

## 2. Two elementary density lemmas with rational observations fixed

For a real matrix B, its *rational observations* are all positions at which
its actual value belongs to Q, including zeros. In the following lemmas all
of these values must remain exactly fixed.

**Lemma 2 (rank one).** Every real rank-one matrix can be approximated by
rational rank-one matrices preserving all its rational observations.

**Proof.** Write B=u v^T and let I,J be the nonzero supports of u,v. Retain
zero factors outside I,J. Within I times J form the bipartite graph whose
edges are precisely the rational observations. All those observed products
are nonzero rational numbers. In each connected component choose one vertex
factor to be a nonzero rational close to its original factor, and propagate
the remaining factors along a spanning tree by dividing observed products
by factors already assigned. The factors obtained are rational and approach
the original factors. Every non-tree edge is consistent: its alternating
cycle product identity already holds at B, and is an identity among the fixed
rational edge products. Isolated active vertices receive independent nonzero
rational factors approaching their original values. All zeros outside
I times J remain zero; every rational nonzero observation is preserved.
The resulting outer products are rational, have rank exactly one, and tend
to B. QED.

**Lemma 3 (three rows, rank two).** Let B be any real 3 by n rank-two matrix.
There are rational rank-two matrices tending to B and preserving every
rational observation.

**Proof.** Choose a nonzero vector h in the left kernel of B. Call an entry
free exactly when its original value is irrational. Retain the exact zero
pattern of h: require h'_i=0 whenever h_i=0. For a column j with no free
entry at a position i where h_i is nonzero, additionally impose

    sum over rational observed positions i in column j of B_ij h'_i = 0.

These are homogeneous rational linear equations in h'. Their solution space
contains h. Rational vectors are dense in a real linear space defined by
rational equations: rational Gaussian elimination supplies a rational basis.
Choose rational h' tending to h and retaining all its nonzero coordinates.

For each other column select one free entry at a coordinate i with h_i
nonzero. Approximate its other free entries rationally, keep its rational
observations fixed, and solve the single equation h'^T B'_j=0 for the
selected entry. The result is rational and tends to its original value,
because the selected coefficient remains nonzero. In the previously
constrained columns, approximate all free entries arbitrarily by rationals;
their coefficients in h' are zero, so the imposed rational equation already
ensures h'^T B'_j=0. We have h'^T B'=0, hence rank B' is at most two.
A nonzero two-minor of B remains nonzero for sufficiently close choices,
giving exact rank two. QED.

## 3. Preserving a dependent pair of columns in a 3 by 4 block

This is the case not covered merely by applying Lemma 3. It is necessary
when a row to be appended has two rational observations but the corresponding
two columns of the three-row block are dependent.

**Lemma 4 (dependent-pair density).** Let

    B = [ w, rho w, c, d ]

be a real 3 by 4 rank-two matrix, where w is nonzero and rho is nonzero.
Then B is approached by rational rank-two matrices

    B' = [ w', rho' w', c', d' ]

preserving all rational observations of B. If rho is rational we may keep
rho'=rho. If rho is irrational, rho' is allowed to vary and tends to rho.

**Proof when rho is rational.** Since rho is nonzero and rational, w_i is
rational exactly when rho w_i is rational. Freeze those rational coordinates
of w; treat each remaining coordinate of w as an independent variable.
Similarly freeze all rational entries of c,d and treat their remaining
entries as independent variables. The determinant

    det(w,c,d)

is a rational multiaffine polynomial in these variables, vanishing at the
original values. Lemma 1 gives rational zeros approaching those values.
The resulting three-column matrices have rank at most two. Append rho w'
as the second column; a nonzero two-minor of B persists, so B' has exact
rank two. The frozen observations in both proportional columns and in c,d
are preserved exactly.

**Proof when rho is irrational.** In any one row the two entries w_i and
rho w_i cannot both be nonzero rationals. Since rho is nonzero, if either
entry is zero then both are zero. Thus the rows split into four disjoint
types:

1. w_i is a nonzero rational a_i, while rho w_i is irrational;
2. rho w_i is a nonzero rational b_i, while w_i is irrational;
3. both entries are zero;
4. both entries are irrational.

Define rational vectors a,b supported on types 1 and 2, respectively. Let z
be a vector whose coordinates are zero in types 1--3 and independent variables
in type 4. We can express the actual first column as

    w = a + b/rho + z.

Freeze every rational entry of c,d and use independent variables for their
other entries. Consider

    P(rho,z,c,d) = det(rho a + b + rho z, c, d)
                 = rho det(w,c,d).

This is multiaffine in all the listed scalar variables. Indeed determinant
linearity in its first column means a monomial contains at most one rho,
at most one z_i, at most one entry from c and at most one entry from d.
All these are distinct variables; all fixed coefficients are rational.
The polynomial vanishes at the original point.

Apply Lemma 1 and take sufficiently close rational zeros with rho' nonzero.
Set w'=a+b/rho'+z'. Then w',rho'w',c',d' are rational, and every observation
is preserved: a type-1 first entry is exactly a_i; a type-2 second entry
is exactly b_i; type-3 pairs remain zero; all observations in c,d were frozen.
There are no rational observations in the type-4 pairs. The determinant
of [w',c',d'] is zero because P=0 and rho' is nonzero. Consequently B' has
rank at most two. A nonzero two-minor persists, giving rank exactly two.
Continuity of division at rho nonzero gives B' tending to B. QED.

In the irrational-ratio case the ratio is deliberately *not* frozen. An
irrational fixed ratio would be incompatible with a nonzero rational column
pair. The later row extension permits this variation because both of its
observed values in that pair are necessarily zero.

## 4. A row with at most two rational entries

**Lemma 5 (low-observation row).** Let M be a real 4 by 4 matrix of rank two.
Suppose one row has at most two rational entries. Then rational rank-two
matrices approach M while preserving every rational observation of M.
The same holds if a column has at most two rational entries.

**Proof.** Permute the specified row to the top and write M as a top row r
above a 3 by 4 block B. Let J be the at-most-two positions at which r is
rational. Every entry of r outside J is irrational. Since rank M=2,
rank B is either one or two; rank B=0 would make rank M at most one.

If rank B=1, use Lemma 2 to approximate B by rational rank-one blocks with
all their rational observations fixed. Independently approximate r by rational
rows fixing r_J exactly. Stacking one row above a rank-one block gives rank
at most two. A nonzero two-minor of M persists, so the approximants eventually
have exact rank two. This completes the rank-one case.

Now suppose rank B=2. The row r lies in the row space of B. Consider the
rank of the columns B_J.

**Case A: rank B_J=0.** All these columns are zero and so consist entirely
of rational observations; Lemma 3 preserves them. Also r_J=0 because r is
in the row space. Choose two independent rows of B, retained as independent
rows in the approximating blocks. Express r as a real combination of those
two rows, approximate its two coefficients rationally, and use that combination
of the rational rows. This converges to r and automatically keeps r_J=0.

**Case B: rank B_J=2.** Necessarily |J|=2. Use Lemma 3. Choose two rows
whose two by two minor on columns J is nonzero. In each sufficiently close
rational block, solve the two by two rational linear system for the unique
combination of these rows whose entries on J are the prescribed rational
r_J. Its coefficients are rational and converge to the original coefficients.
The resulting appended row converges to r and fixes r_J.

**Case C: rank B_J=1.** Choose a nonzero column w from J. If there is a
second column in J and it is zero, it is already fixed by Lemma 3 and its
prescribed entry in r is zero. In this subcase, or if |J|=1, Lemma 3 suffices.
If both selected columns are nonzero, write the second as rho w, rho nonzero,
and use Lemma 4 instead of Lemma 3. Let a,b be the corresponding entries of
r, which are rational. Since r belongs to the row space of B, b=rho a.
If rho is irrational, this forces a=b=0. If rho is rational, Lemma 4 keeps
it unchanged. Thus in either case the second prescribed row entry is
automatically correct once the first is correct: b=rho' a in every
approximating block.

It remains to set that first entry to a. Select two independent rows of B
and choose one of them whose entry in the column w is nonzero. These choices
persist nearby. Express r in this row basis. Approximate one coefficient
rationally and solve the one rational linear equation for the other, using
the coefficient of w which remains nonzero. The resulting rational row tends
to r and has the prescribed value a; all other observed row entries have
already been shown automatic. It remains in the row space of B'.

In all three cases the appended rational row has no new rational observations
to preserve outside J, and it converges to r. The full rational matrix has
rank exactly two, since its lower block has rank two and its top row lies in
that block's row space. Every rational entry of M has remained fixed.
Transposition proves the column version. QED.

**Consequence.** If the irrational entries of M do not form a matching,
some row or column contains at least two of them. That row or column has
at most two rational entries, so Lemma 5 applies. This proves the first
assertion of Theorem 3.

## 5. The remaining matching configurations

We give the required rational-cross argument explicitly, including the case
where only one particular rational entry has an interval of positive width.
The earlier general rational-cross manuscript is frozen at Git blob
`1bd6666d99a8c000c3b307b756c799b9d50a66f8`.

Assume the irrational entries of M form a nonempty matching. Permute rows
and columns to place them on a subset of the diagonal, with M_00=alpha
irrational. Write

    M = [ alpha  u^T ]
        [ v      A   ],           u,v in Q^3.

The six rational border entries u,v will be kept fixed. Since alpha is
irrational it is nonzero. The scaled Schur matrix S=alpha A-vu^T has rank
one; write S=f g^T, with active nonzero supports I,J contained in three
row and three column indices. Retain zero factors outside I,J.

Freeze every rational entry of A initially. An observation a=A_ij outside
I times J satisfies alpha a=v_i u_j. Irrationality of alpha and rationality
of both a and v_i u_j force a=0 and v_i u_j=0. Hence that entry is preserved
for every nonzero perturbed anchor t by retaining the Schur zero.

Inside I times J, make a bipartite observation graph E whose edges are the
rational entries a_ij of A. At anchor t their prescribed Schur weights are

    z_ij(t)=t a_ij-v_i u_j.

Every such weight is nonzero at alpha and remains nonzero near alpha.
Rank-one completion on E requires exactly its alternating cycle-product
identities. For a four-cycle that identity is a rational polynomial in t
of degree at most two, whose constant term vanishes. It has the form
t(c t+d) with c,d rational. Since it vanishes at the nonzero irrational
alpha, it is the zero polynomial.

There are at most three row and three column vertices. Every simple cycle
has length four or six. Any six-cycle with a chord splits into two
four-cycles, and their product identities imply its identity because the
chord weight is nonzero. A six-cycle uses all six vertices, and any extra
edge is a chord. Therefore every cycle identity holds identically near
alpha unless E is exactly a chordless six-cycle whose polynomial is nonzero.

When all cycle identities persist, choose rational nonzero t tending to
alpha, and complete the rational edge weights to rank-one Schur matrices
using spanning forests as in Lemma 2. Choose rational component gauges
approaching the original factors. The resulting rational matrices

    [ t  u^T ]
    [ v  (S'+vu^T)/t ]

have rank exactly two, tend to M, and preserve every rational observation.

If the matching of irrational entries has size at most three, the exceptional
graph cannot occur. A six-cycle would require all three active row and column
vertices and would have exactly six rational observed entries in the 3 by 3
block. That leaves three irrational entries there, in addition to the
irrational anchor, requiring a matching of size four. This proves the
remaining fixed-observation assertion in Theorem 3.

Now suppose the irrational matching has size four. The exceptional graph,
if present, is exactly the six off-diagonal entries in the remaining 3 by 3
block. Its nonzero cycle polynomial has degree at most three and zero
constant coefficient, so it equals t Q(t) with Q rational of degree at most
two. The irrational root alpha forces Q to be an irreducible quadratic.
It is separable in characteristic zero; hence the cycle polynomial has a
simple root at alpha.

Allow one chosen rational observation a on this six-cycle to vary. The
cycle equation F(t,a)=0 is affine in a; its coefficient is, up to sign,
t times the other two Schur factors on the same side of the cycle product,
so this coefficient is nonzero at the original point. Consequently it can
be solved as a=phi(t) for a rational function phi in Q(t), regular near
alpha. The original root is simple, so

    phi'(alpha) = -F_t(alpha,a)/F_a(alpha,a) is nonzero.

If the interval for a has positive width, choose the side of alpha for which
phi(t) points into that interval; if a is already interior, either close side
works. Rational t approaching alpha from that side gives rational admissible
phi(t). Complete the other edge weights by the same rank-one spanning-forest
construction. All other rational observations remain exactly fixed, the
chosen one remains in its interval, and all originally irrational entries
remain inside their intervals by continuity. The matrices have exact rank two.

## 6. Proof of the support theorem

Let a 4 by 4 rational interval box have uncertain support F, and let M be
a real rank-two member.

If M is rational there is nothing to prove. If its irrational positions do
not form a matching, Lemma 5 gives fixed-observation rational density. If
they form a matching of size at most three, Section 5 gives the same density.
These conclusions need no positive width at any of the rational entries.

The only remaining possibility is a perfect matching P of four irrational
positions. All four corresponding intervals have positive width, so P is
contained in F. If F is not exactly P, choose a position e in F minus P.
After the matching has been placed on the diagonal, e=(i,j) with i different
from j. Choose an anchor diagonal position k with k different from i and j;
there are two choices in order four. The entry e is then an off-diagonal
observation in the remaining 3 by 3 Schur block. If the cycle identities
persist, no entry needs to move. Otherwise that block's observation graph
is the exceptional off-diagonal six-cycle, so e lies on it. Its interval
has positive width, and the final argument of Section 5 moves it inward.
In either case rational rank-two members of the box approach M.

Thus every uncertain support except exactly a perfect matching universally
admits rank-two rational density. For a self-contained converse, take the
credited A88/Bernstein--Blekherman--Sinn four-star box

    [ 1  0  z  1 ]
    [ 0  1  1  w ]
    [ x  1  0  1 ]
    [ 1  y  1  0 ],

where x,y,z,w independently range over [-2,2] and all other entries are
point intervals. The uncertain positions (3,1),(4,2),(1,3),(2,4) form a
perfect matching. Since the leading two by two block is the identity,
rank at most two is equivalent to vanishing of the Schur complement:

    xz=-1,  x+w=1,  y+z=1,  yw=-1.

These equations force x+z=1, y=x, w=z and x^2-x-1=0. Conversely these
conditions suffice. Choosing x=y=(1+sqrt(5))/2 and
z=w=(1-sqrt(5))/2 gives a real matrix of exact rank two inside the box,
but there is no rational solution, since a rational root would make sqrt(5)
rational. The elementary reduced-fraction argument excludes a rational
square root of five. Row and column permutation carries this counterexample
to every perfect-matching pattern. This is the established prior-derived
obstruction, included for completeness, not a new obstruction claim.
For completeness, the other ranks are handled by standard boundary facts:
rank zero is already rational; Lemma 2 preserves every rational entry at rank
one; at rank three apply the kernel-zero-pattern proof of Lemma 3 with four
rows and a nonzero left kernel, retaining a nonzero three-minor; and at rank
four use ordinary coordinatewise rational approximation fixing rational
entries, while preserving the nonzero determinant. The proof of Lemma 3
uses no special feature of three rows except the target corank one, so this
four-row application is identical. These observations complete Theorem 1.

The all-positive-width case of Theorem 2 follows immediately. All smaller
square orders have only the universal boundary ranks (and the same direct
proofs). The earlier explicit unit-width 5 by 5 construction, frozen analytic
proof blob `da946933e4da9b9c3b9595620216b04acb657caf`, has real minimum rank two
and rational minimum rank three. Consequently five is the smallest square
order for an all-positive-width rank-realization gap.

## Evidence, novelty and next obligations

This manuscript is an analytic proof. No finite sweep or numerical evidence
is needed for its unbounded interval quantifiers. Its essential new step is
the dependent-column-pair rationalization in Lemma 4, used with the exact
row-extension cases in Lemma 5. Lemma 1 is elementary and was already used
elsewhere in the repository; the rational-cross cycle argument is the earlier
Agent146 result, included here to make the proof self-contained.

Distinct persistent-identity mathematical review and scoped priority review
of this new support classification remain pending. The exact 5 by 5
construction has its own previously recorded review and formalization scope;
this paper does not silently transfer any review to a different proof.
No claim that 4 by 5 rectangular boxes have the same property is made.
