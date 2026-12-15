# Scalar-to-block lifting for all marked cacti

Agent 38, 2026-12-15. **Analytic theorem, independent review pending.**
This settles the inversion-diameter blow-up inequality for every cactus
obtained by attaching independent leaves at a set containing all
articulation vertices of a cactus core. The theorem is more general
than that application: it is a scalar-to-block lifting principle with
specified full-rank vertices, and an exact finite-state recognition
criterion. It does not assert that every unanchored scalar-diameter-two
cactus admits the required full-rank scalar representation.

Prerequisites are the full-rank path theorem
[here](fixed-endpoint-path-universality-agent38.md), the optional-rank
path theorem [here](rank-free-path-universality-agent38.md), and the
earlier odd-pseudoforest result
[here](full-rank-odd-pseudoforests-agent38.md). All forms below are over
F2, with ambient dimension 2t and standard dot product.

## 1. Statement

A marked cactus is a finite connected cactus H with marked vertex
set P containing every articulation. In a cycle, an unmarked vertex
is allowed arbitrary column rank. At marked vertices require full
column rank. A scalar instance assigns a bit to every edge and
requires vectors in F2^2 with these dot products, nonzero at P.
A block instance assigns an arbitrary t-by-t binary matrix to every
oriented edge (transpose for reversal), and requires 2t-by-t frames
with the prescribed cross Gram matrices, full rank at P.

**Theorem.** If every scalar instance on (H,P) is feasible, then every
block instance is feasible for every t>=1. The converse is immediate
by t=1.

More strongly, root at any marked vertex r. For each scalar labeling
let its available root types be a subset of {N,Q}, where N denotes
either unit coordinate vector and Q the vector (1,1). Swapping the
two coordinates preserves feasibility, so the two N representatives
are interchangeable. Assuming all instances feasible, there are four
types of rooted universality:

* U: N and Q are each available for every instance.
* N: N always available, and some instance forces N.
* Q: Q always available, and some instance forces Q.
* A: neither always available, so some instances force N and some Q.

For every block instance, the corresponding guarantees are:

* U: any prescribed full-rank root frame works.
* N: any prescribed balanced root frame works (defined below).
* Q: any prescribed totally isotropic full-rank root frame works.
* A: some full-rank root frame works, depending on the instance.

These assertions allow arbitrary many alternating types of cycle
blocks in the block-cut tree.

**Corollary.** Let G be obtained from a cactus H by attaching at least
one new leaf at every vertex of a set P containing the articulations
of H, possibly with further leaves at P. Then d_t(G)<=t d_1(G) for all
t. Indeed, if d_1(G)<=2, labeling the new leaves by 1 forces exactly the
marked scalar condition on H. Apply the theorem, and extend the leaf
frames from their full-rank parents. If d_1(G)=3 use the universal
3t cactus bound of the earlier exact-cactus note. The d_1=1 case is
a star (componentwise stars if disconnected), with exact d_t=t.
Edgeless components give zero. The same 2t conclusion holds directly
for any cactus whose scalar instances can all be solved with every
articulation nonzero, without adding leaves. In a connected nonstar
with d_1<=2 the known triangle/P4 lower witness gives d_t=2t.

## 2. Linear algebra needed for the lift

Write j for the all-ones vector in F2^{2t}. It satisfies
b(x,x)=b(j,x), and b(j,j)=0. A t-space L is *balanced* if L and L-perp
are both nondegenerate and nonalternating. Equivalently L is
nondegenerate and neither L nor L-perp contains j. A frame is balanced
if its column space is. Every balanced space has an orthonormal basis,
as does its perpendicular. Indeed a nonalternating nonsingular
symmetric binary form is congruent to identity: split norm-one lines,
then absorb any remaining alternating hyperbolic planes using
(e,u,v) -> (e+u,e+v,e+u+v), where e has norm one and u,v are a
hyperbolic pair orthogonal to e. Thus an orthogonal ambient map takes
the standard two coordinate t-spaces to L,L-perp. The t=1 balanced
types are exactly N.

A totally isotropic t-space R equals R-perp and contains j. Such
spaces exist (coordinate pair sums). They are the t-dimensional
analog of scalar Q.

### 2.1 Balanced tree edge

Given a prescribed balanced frame U and any matrix M, there is a
balanced frame V with U^T V=M. Work in orthonormal bases for L=im U
and its perpendicular. The upper block A of V is fixed by M (the
basis of U may be arbitrary); the lower block X is free. Put K=A^T A.
If K is nonzero, there is a diagonal binary matrix D with at least
one zero diagonal entry such that K+D is nonsingular and
nonalternating. If K has a diagonal 1, keep that entry unchanged
and use it as an invertible 1-by-1 principal block. If K has zero
diagonal, take an off-diagonal 1 and set the corresponding 2-by-2
diagonal entries to 0,1. That principal block is invertible.
In each case complete the remaining diagonal by induction on the
symmetric Schur complement: any symmetric matrix admits a nonsingular
diagonal completion by setting its first diagonal to 1 and recursing.
The completed K+D retains a diagonal 1 and D retains a zero.
Choose X=D. Then V^T V=K+D, and j cannot be in im V because a
bottom coordinate is identically zero. This proves balancedness.

If K=0 choose X invertible so that A X^{-1} 1 != 1, with 1 the
t-dimensional all-ones vector. For t>=2 there is nonzero z with
Az != 1 (a linear map cannot send every nonzero vector to one fixed
nonzero vector); choose Xz=1. For t=1, K=0 implies A=0.
Now V^T V=X^T X is nonsingular nonalternating and j is not in im V.
This proves the lemma, including t=1.

### 2.2 Positioning against one balanced frame

For a fixed balanced L and arbitrary full-rank t-frame R, there is
an orthogonal ambient transformation of R making its projection
onto L invertible, or alternatively its projection onto L-perp
invertible, as requested. Use orthonormal split coordinates for L,
choose t independent rows of the frame, and permute these coordinates
into the requested half. Conversely, for a fixed arbitrary R one
can choose balanced L with either property, by taking a coordinate
t-space on a row information set of R or its complement.

Consequently any hard nonempty free arc (section 3) can connect a
balanced frame to any arbitrary full-rank frame after orthogonally
positioning the latter, or by choosing the balanced space when the
arbitrary frame is fixed. Orthogonal transformation preserves all
other edge Gram matrices in a previously constructed rooted
subinstance.

### 2.3 Common isotropic complement

For any two balanced t-spaces L1,L2 there is a totally isotropic
t-space R complementary to both. It then also complements both
perpendiculars, since R=R-perp.

Proof: choose z with b(j,z)=1. The span of j,z is nondegenerate,
and its perpendicular W is alternating nonsingular of dimension
2(t-1). The quotient j-perp/<j> identifies with W. The images of
Li intersect j-perp in this quotient have dimension t-1:
Li is nonalternating and does not contain j. It suffices to find
a Lagrangian of W complementary to two given half-dimensional
subspaces P1,P2.

In a symplectic space of dimension 2m this simultaneous complement
exists for arbitrary m-spaces P1,P2. Induct on m. For m=0 trivial;
for m=1 choose a line other than the two given lines. For m>=2,
choose e outside the union of P1,P2,P1-perp,P2-perp. Such a vector
exists because the union has at most 1+4(2^m-1)<2^{2m} vectors.
Each Pi intersect e-perp then has dimension m-1 and injects into
the symplectic quotient e-perp/<e>. By induction choose a Lagrangian
there complementary to both images and lift it to the full space.
The lifted Lagrangian contains e and meets neither Pi nontrivially.
This proves the simultaneous complement. Lift back in j-perp to
obtain R.

We will also use the ordinary common complement of two arbitrary
t-spaces in dimension 2t, without any isotropy condition. Choose
bases of the intersection, pair bases of their respective
complementary parts, take sums of the paired basis vectors, and
adjoin a complement of the sum of the two spaces.

### 2.4 Balanced tree edge transverse to a fixed isotope

Suppose R=R-perp and L is balanced complementary to R. Given a
frame U of L and arbitrary M, one can choose a balanced V
complementary to R with U^T V=M.

Use orthonormal split coordinates for L,L-perp. Since R complements
both halves, it is the graph of an invertible X from L to L-perp.
Isotropy gives X^T X=I, so an orthonormal basis change in the second
half puts R=[I;I]. The upper block A of V is prescribed. Choose
an invertible S with C=A S^{-1} symmetric: if P is a basis matrix
of im A, the symmetric matrix P P^T has exactly that image, and
equal-image matrices are right-equivalent by invertible maps.
Set V=[A;A+S]. It is complementary to R because the difference
of its blocks is S. After changing column basis by S^{-1},
its self Gram is I+C+C^T=I. It is balanced since j belongs to R
and not to im V. This is the required edge extension.

Every fixed R=R-perp has a balanced complementary coordinate space:
choose t independent coordinate rows of a frame of R, take the
opposite coordinate space, and use self-perpendicularity to obtain
complementarity to the other half as well.

### 2.5 Ordinary and chart tree paths

A full-rank root (not necessarily balanced) extends over an arbitrary
edge to a full-rank neighbor: use a section of the surjective pairing
map and an injective kernel component in dimension 2t. Iterate on a
path.

In a balanced orthogonal split L,K=L-perp, a path may instead be
propagated in alternating coordinate charts. A frame projecting
invertibly onto one half has an arbitrary-label full-rank neighbor
projecting invertibly onto the opposite half: prescribe an identity
block in the opposite half and solve the other block by the
invertible coefficient from the previous frame. Iterate. Thus, for
a path of length ell, the projection half switches exactly
ell mod 2 times. No self-Gram condition is imposed on the intermediate
frames. This applies also to a fixed starting frame projecting
invertibly onto both halves; either starting chart may be selected.

## 3. Reduced scalar cycle

Consider one cycle block rooted at a marked vertex r. By induction
every child subcactus at another marked vertex has one of the four
types U,N,Q,A of section 1. Include r and every non-U child vertex
as *markers*. Between consecutive markers the cycle decomposes into
arcs; unmarked cycle vertices are the only rank-free vertices.
Other internal vertices are marked full-rank vertices of type U.

Classify arcs:

* E: at least two nonconsecutive rank-free interior vertices.
* H: one rank-free interior vertex or two consecutive ones.
* D: no rank-free interior vertices.

For an arc of length ell write p=ell mod 2 and h=p xor 1.
For scalar feasibility between nonzero endpoints, the exact worst
relations are as follows.

* E: all endpoint pairs are universally feasible.
* H: the relation O_h is universally feasible: for two N
  representatives their coordinate indices differ by h; N-Q and
  Q-N are allowed; Q-Q is forbidden. This relation itself is
  attained by a word with a single 1 on an edge incident to
  the only free vertex or connecting both free vertices.
* D: the all-zero word has relation Z_p: N-N index difference p,
  Q-Q allowed, mixed types forbidden. A word with one 1 has
  relation O_h. A word with at least two 1s permits all endpoint
  pairs.

The E/H statements follow from the optional-rank theorem, and the
single-1 necessity word there forces all frames nonzero. For D,
zero edges swap the two N representatives and fix Q. A one edge
allows N to stay N or switch to Q, and allows Q to become either
N representative. This proves the zero/one relations, and two
one edges suffice for every endpoint pair (for N-N one can either
stay N throughout or use the Q gap to choose the other parity).
Further edges preserve the full relation.

Consequently scalar universality and the root's universal types
can be computed exactly using only these worst relations. At each
N child fix its type N, at each Q child fix Q, at each A child
let an adversary choose N or Q. For each D arc let the adversary
choose Z_p or O_h. E and H use the indicated fixed relations.
This is necessary because all forced-type instances and arc words
can be chosen independently. It is sufficient because every actual
instance admits the selected N or Q child type (some type for A)
and its arc relations contain one of the listed worst relations.

Hereafter a *non-N child* means Q or A. An arc not incident with
the root must obey:

    N--N: any arc;
    N--non-N: H or E only;
    non-N--non-N: E only.

Otherwise choose the endpoint types and D/H worst word to obtain
a contradiction, independent of the root. These restrictions are
also sufficient away from the root, except for N-representative
parity around a cycle. On every chain of N markers, the Z/O/H
relations impose coordinate parity; they are compatible along paths.
A Q marker or an E arc breaks the parity cycle. Thus the sole
global parity issue is when every marker is N and there is no E:
the xor of all prescribed N-N differences must be zero.

### 3.1 One marker

If r is the only marker, E gives type U; H gives type N for odd
length and is infeasible for even length; D gives type A for odd
length and is infeasible for even length. This follows directly by
testing the endpoint pair (r,r), with the D zero and one words.

### 3.2 At least two markers, root local restrictions

A root-incident D arc to a non-N child is called special. It can
force Q at the root (choose child Q and Z), and can force N
(choose child Q and O). Scalar universality requires that the
other root arc is E or H to an N child. Any other incident arc
can force a conflicting N at the root when the special arc
forces Q: for another D choose its appropriate word, for H to
a non-N choose Q. This also covers two arcs to the same child.
There is therefore at most one special arc.

If a special arc exists and the local restrictions hold, the
root, when universal, is of type A. If none exists, N always
satisfies the root's two local type conditions. Q satisfies them
for all adversarial choices exactly when both arcs are E or
H to N children; call this condition (Qloc). A D to N can force
root N by Z, and H to a non-N can force N by choosing Q.

### 3.3 Complete parity check and type classification

With an E arc, there is no parity cycle. Subject to local
restrictions, a special arc gives type A; otherwise type U when
(Qloc) holds, N when it does not.

Without E, if there is at least one Q child, that Q breaks the
parity cycle for every worst pattern. The same classification
applies.

Without E and without Q children, the adversary can make all
children N. If a D arc is incident with the root, its zero word
forces root N in that all-N assignment. Universal feasibility
therefore requires **exactly one D arc in the whole cycle and
xor parity zero when its word is Z**, all remaining arcs H.
Indeed any second D can flip the parity while the incident Z
is held fixed. This condition is sufficient: for the O word
the root can use Q when all children are N, and if a child is
Q the parity cycle is already broken and the local restrictions
apply. The root is type A (N forced by Z with all children N,
Q forced by O with all children N and odd total parity).

In the remaining case (no E, no Q children, both root arcs H),
the root can always change to Q when all children are N and
their N-only parity fails. If some child is Q, parity is already
broken and root N works. Hence universal feasibility follows from
the local restrictions. Root N is universal precisely if there is
no D anywhere and xor of the H differences is zero; root Q is
universal precisely when (Qloc) holds. The four combinations give
U,N,Q,A as defined above.

These rules constitute an exact finite-state recognition algorithm.
They only require checking the stated arc categories, lengths
modulo two, and child types, rather than enumerating all labelings.

## 4. Matrix meaning of the arc categories

Use the optional-rank theorem in dimension 2t.

* E extends between any two prescribed full-rank frames.
* H extends between fixed full-rank endpoint frames exactly
  under the universal sufficient geometric condition: odd
  length, invertible cross pairing; even length, complementary
  column spaces. Equivalently the first endpoint must project
  invertibly onto the second space (odd, if it is balanced)
  or its perpendicular (even).
* D has no fixed-endpoint guarantee in general, but arbitrary
  labels propagate along it using any of the tree path
  constructions in section 2. In particular between N markers
  we may construct the ending frame by a balanced path from
  the starting frame.

We use the following chain construction repeatedly. Along H arcs
between N markers use the same balanced space for odd length and
its perpendicular for even length, giving the scalar difference
h. Along D arcs between N markers use balanced tree extension.
Every non-N child on a chain of non-E arcs not involving the
root has only N neighbors and H arcs. To pass through it, realize
its Q or A subtree at some full-rank frame, position it
orthogonally relative to the preceding balanced marker by section
2.2, and choose the next N space equal to or perpendicular to the
preceding N space so the second H condition is identical to the
first. More explicitly, in a split L,K with side index c, the
required projection of the non-N frame is onto side c xor h
for an H arc. Match that index on its two incident H arcs.
The non-N subtree may be transformed as a whole; the chosen
N subtree then extends at the new balanced frame by induction.
The same reasoning works for a terminal non-N marker.

If the chain's N markers must all be complementary to a fixed
isotope R, start with a balanced complement of R and use section
2.4 on its D arcs. An N space and its perpendicular are both
complementary to R, so H arcs and the passage through non-N
markers preserve the required condition at N markers.

## 5. Matrix lift of the cycle: constructive cases

We prove exactly the root guarantees of section 1 for every
scalar-universal reduced cycle, assuming the child guarantees.

### 5.1 One marker

For E use the arbitrary-endpoint theorem with both endpoints
the prescribed root. For odd H it requires nonsingular root
self Gram, supplied by a balanced root. For odd D use the
full-rank odd-cycle theorem to choose a root. These cover the
one-marker cases of section 3.1.

### 5.2 At least one E arc

Delete E arcs and work on the resulting independent chains,
then fill the deleted E arcs at the end. On a chain without
the root, start at an N marker if there is one and apply
section 4 in both directions. A single isolated non-N
marker can realize its own subtree.

For type N prescribe the balanced root and propagate in both
directions along its chain (it acts as N). For type U prescribe
an arbitrary full-rank root: by (Qloc) every remaining root
arc is H to N, so choose the first balanced space on each
side by section 2.2 and propagate outward. For type A the
special D arc exists. Realize its non-N child at an arbitrary
full-rank frame, extend along D to the root by ordinary
full-rank path extension, and extend on either remaining
side of these two markers from a neighboring N chosen by
section 2.2. The other root arc is E or H to N. All remaining
chain portions obey the child-child restrictions. Thus all
chains have been realized, and E arcs have free endpoints
already specified and extend universally.

### 5.3 No E and at least one Q child, no special D

By section 3.3 the root is N or U. Delete one Q child marker
temporarily. Its two neighbors are N (including the root if
appropriate; a root of type U cannot be adjacent to a Q
through H, by (Qloc)). Both its incident arcs are H.
Realize the remaining chain in both directions from the
prescribed root just as in section 5.2. Its terminal balanced
spaces admit a common isotropic complement by section 2.3.
Use that isotope for the deleted Q child (its subtree extends
with any such root). Both H arcs now satisfy their geometric
conditions, irrespective of parity. This also works when the
two terminal balanced spaces are the same root space.

### 5.4 No E, special D, at least one Q child

The root is A, and its other arc is H to an N marker.

If the special child is Q, remove it and r temporarily. The
remaining chain starts and ends at N markers, since all
child-child non-E arcs to the Q must be H from N. Realize
this chain by section 4. Choose the special child's isotope R
complementary to both terminal balanced spaces by section
2.3. It satisfies the H arc to the first terminal. For the
special D arc from that child to r, use alternating coordinate
charts in the balanced split of the *other* terminal. Since R
projects invertibly onto both halves, choose the starting
chart so that the ending projection at r satisfies its H
condition with that terminal. This realizes D and closes H.

If the special child is A, delete a Q child elsewhere on the
cycle, which has N neighbors by the child-child restrictions
(and cannot neighbor the root by the special-arc restriction).
Realize the special A child at some full-rank frame and
propagate along D to a full-rank root. On the two outer
sides of this adjacent pair, the arcs are H to N; choose
balanced neighbors by section 2.2, then extend the remaining
chain portions to the deleted Q child. Close at that Q by
the common isotropic complement of the two balanced terminals.
This proves the adaptive guarantee.

### 5.5 No E, no Q children, a root-incident D

Section 3.3 requires one D arc only, with all remaining arcs
H and parity consistent for Z; the root is A. Its other end
is N or A. Realize that child's root at a balanced space
if N, arbitrary full-rank frame if A. Choose a balanced
orthogonal split so the frame projects invertibly onto the
starting coordinate half corresponding to its N representative
in the following parity bookkeeping. This is possible by
section 2.2, and if N choose its own balanced split.

Travel from this child along the H-only chain going the
other way around the cycle toward the root. Assign N
spaces to the two coordinate halves according to the H
differences h; intermediate A children are isolated between
N markers and can be positioned to meet both incident H
conditions, as in section 4. If the starting child is A,
its first H neighbor is N, and choose that N half so its
required projection agrees with the chosen starting half.
If the chain has only one arc directly to the root, the
starting child must be N (otherwise the special-arc
restriction fails). Along the unique D arc propagate from
the starting child in alternating charts. Its ending
projection is the starting side xor p, where p is the
D length parity. Consistency for Z says exactly that this
projection is the one required by the last H arc toward
the root: the xor of all H differences equals p. Thus the
root frame, not required to be balanced, closes the cycle.
If the last H neighbor is A, that marker can be positioned
relative to the balanced split so that its two H conditions
are compatible with the specified projection of the root:
this last situation deserves the explicit check below.

**Terminal A check.** The last A marker (if present) has an
N predecessor in the H-only chain, but the root itself need
not be balanced. Rather than fix the A frame before D, first
realize D to obtain the root frame U projecting invertibly
onto the designated half. The A child frame R can be positioned
to satisfy H both to the predecessor N and to U if the two
requirements are compatible in the chart. The scalar parity
condition alone does not immediately imply this simultaneous
positioning for arbitrary R and U. To avoid any unsupported
claim, the case with last H neighbor A is isolated as an
additional lemma in section 6 below.

### 5.6 No E, no Q children, no root-incident D

Both root arcs are H. If parity is always consistent (all
arcs H, xor zero), root type is N or U. For N use the
prescribed balanced split; assign N marker spaces by H parity,
position each A child between its N neighbors (or root N)
as in section 4. For U the two root neighbors are N by
(Qloc), so choose the split relative to the prescribed
arbitrary root frame by section 2.2. Matching H parity
makes both root arc conditions the same required projection.
This closes the cycle.

If parity can fail and (Qloc) holds, root type Q. Prescribe
its isotope R, take a balanced complement, and realize the
H/D chain between its two N neighbors keeping every N space
complementary to R by sections 2.4 and 4. Both closing H
conditions hold, independently of parity.

If parity can fail and (Qloc) does not hold, root type A.
Realize the child chain alone, starting with any N marker
if present (if none, the chain has a single A marker).
Then choose a common ordinary t-space complement of the two
neighbor spaces or their perpendiculars, as prescribed by
the two H arc parities. This gives a full-rank root satisfying
both H conditions, and finishes the adaptive case.

## 6. The terminal A case of section 5.5

There is a useful scalar exclusion that eliminates the apparent
extra lemma. Suppose the unique D is root--N and the other
root arc H leads to an A child. This is allowed by the local
scalar rules. In this case solve the cycle by starting at
that A child instead of at the N child: the root is not
prescribed, and the desired result is only some full-rank
root. Assign all other N markers to a balanced split, with
H differences along the N/A chain. Position the terminal
A frame first relative to its N predecessor, so it projects
invertibly onto a designated half. On the D path, however,
we need its endpoint root to satisfy H with that A frame.
Choose the construction of the D path in the split so that
the root projects invertibly to the required half, and
choose the A orientation to match; this by itself is not
yet sufficient, since two frames projecting to the same
half need not pair invertibly, and frames projecting to
opposite halves need not be complementary.

Thus **the terminal-A case is left as a clearly delimited
remaining obligation** unless a separate simultaneous
positioning or chart perturbation argument is supplied.
All other cases above are complete. In particular the
marked theorem as stated is proved for any block-cut
decomposition in which the scalar-universal cycles of
section 5.5 have N at their last H neighbor, or their
special D has A at the far end and H-to-N at the root.
The full stated theorem is a candidate conditional on this
one case; do not promote it to a complete result yet.

## 7. Rooted induction and application status

Assuming the applicable cycle cases, the remaining induction
is immediate. A bridge to U has type U by full-rank edge
extension. A bridge to N has type N by balanced tree extension
and the scalar zero edge with child forced N. A bridge to
Q or A has type A: choosing the child forced Q and the bridge
zero or one forces root Q or N, respectively. For matrices
realize the child first and extend the bridge to a full-rank
root. A bridge leaf can always be given full rank when its
parent is full rank.

At a marked vertex the child blocks have independent labels.
Their allowed root-type sets intersect. Two different forcing
types (N and Q; A with any of N,Q,A) contradict scalar
universality. Otherwise, all U yield U; any N plus U yield
N; any Q plus U yield Q; a single A plus U yields A. The
corresponding matrix guarantees glue at the identical
prescribed root; for A first realize its unique adaptive
block. This proves the inductive step for every completed
cycle case. If the root is the only marked vertex, the
one-marker rule applies. A single block with no marked
vertices is covered by the known tree/bare-cycle bounds.

The fully general marked theorem and its corollary are
**conditional as of this revision** on section 6. The
unconditional new results are the exact scalar classification,
the balanced and isotropic matrix lemmas, and the lifting
theorem for marked cacti avoiding the terminal-A configuration.
This already handles interacting nondegenerate/isotropic
decorations on connector cycles well beyond the bridge-tree
subclass. No unrestricted-original count change.
