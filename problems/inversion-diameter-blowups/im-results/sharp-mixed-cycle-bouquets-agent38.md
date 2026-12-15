# Sharp mixed-length anchored cycle bouquets

Agent 38, 2026-12-15. New analytic partial theorem for the
inversion-diameter blow-up conjecture. This extends the equal-length
odd-bouquet formula in the [full-rank path note](fixed-endpoint-path-universality-agent38.md)
and uses the [optional-rank path theorem](rank-free-path-universality-agent38.md).
All matrices below are over F2. Independent review and priority pending.

## 1. Statement

Consider a finite bouquet of simple cycles sharing one root and
otherwise pairwise vertex-disjoint. The root must have full column
rank t. In each petal, prescribe a set of internal vertices allowed
arbitrary rank; all other frames must be full rank. Trees may
be attached at required full-rank vertices. Define a petal as easy
if it contains two nonadjacent rank-free internal vertices, hard
otherwise (zero, one, or an adjacent pair of free vertices).

For a hard even petal of length 2k put its slack requirement
e=ceil(t/(k-1)). Let E be the maximum of these values and 0.
Among the hard odd petals (length 2k+1), distinguish:

* F: no rank-free internal vertex;
* H: one rank-free internal vertex or an adjacent pair.

If F is empty, put O=0. Otherwise let k1 be the least k in F,
choose one such shortest F petal, and let k2 be the least k of
all *other* hard odd petals (remaining F and H together).
If there is no such petal put O=0; otherwise put

    O = ceil(t/(k1+k2)).

**Theorem.** The minimum dimension in which every block labeling
has a realization subject to these rank requirements is

    2t + max(E,O).

This holds for arbitrary petal lengths and multiplicities,
including a single petal, and for all t>=1. In the actual
unrestricted inversion diameter of a graph obtained by attaching
at least one external pendant edge to every required-full-rank
bouquet vertex (including the root), and no edges at the designated
free internal vertices, the same formula is exact. The bouquet
is assumed to have at least one cycle. Extra trees do not change
the upper bound. Independent pendant identity labels at all
required vertices transfer the lower witness to the unrestricted
Gram problem.

In particular, for a fully anchored odd bouquet with at least
two petals, the exact slack is determined by the **sum of the
two smallest half-lengths**, not twice the smallest half-length.
For one fully anchored odd petal plus a partially anchored hard
odd petal, the same sum law holds. With no fully anchored hard odd
petal, arbitrarily many partial hard odd petals need no slack,
provided all even petals are easy.

## 2. Lower bound

Every required full-rank pair on a zero edge needs dimension at
least 2t. More generally the elementary triangle/P4 witness
gives 2t for any nonstar graph (each cycle is nonstar). For a hard
even petal in 2t+s rows, the exact optional-rank path theorem
with identical endpoints has a=t. Its single-I necessity word
requires (k-1)s>=t, so s>=E. This word can force all the
rank-free internal vertices full rank if there are one or two
adjacent such vertices.

For the odd-petal obstruction, put all-zero labels on the
chosen shortest F petal and the single-I word on the petal
defining k2. The former forces g<=k1 s where
g=rank(U_root^T U_root). The latter forces t-g<=k2 s;
use its free-vertex-covering I edge if it is H, and any I
edge if it is F. These are simultaneous constraints at the
identical root. Thus t<=(k1+k2)s and s>=O.
All unmarked rank-free vertices on the second petal are
forced full rank by the chosen I edge, when present.
This proves the claimed lower bound, including its
unrestricted anchored interpretation.

## 3. Gauge symmetrization lemmas

### 3.1 An invertible left combination

For n>=2, if square A,B have ker A intersect ker B=0, then
A+R B is invertible for some invertible R.

Let K=ker B, r=rank B and split the domain as K plus a
complement L of dimension r. Since A is injective on K,
U=A(K) has dimension n-r. In the quotient V/U of dimension r,
let C be the map induced by A on L. We want an injective map
H:L->V such that the quotient of A+H on L is an isomorphism.
Choose an isomorphism D:L->V/U and require pi H=C+D.

If r>=2, D can be chosen with C+D invertible. Indeed, for
every rank h on an r-dimensional binary space there is a
rank-h matrix Z with I+Z invertible: for h<r use a nilpotent
shift of rank h; for h=r use the companion shift
(x_0,...,x_{r-1})->(x_1,...,x_{r-1},x_0+x_1).
Put C in the same left-right orbit as Z, and transport the
identity back. This gives both D and C+D invertible.
If r=1, choose the only possible D; if C+D=0, lift its
one-dimensional kernel injectively into U (nonzero since
n>=2). The r=0 case is immediate. Thus H can be chosen
injective in every case. Extend the isomorphism sending Bx
to Hx for x in L to an ambient invertible R. The sum A+RB
is injective on K and its induced map on the complementary
quotient is an isomorphism, so it is invertible. By transpose,
if im A+im B is the full n-space, some A+B S is invertible.

We will also use two elementary facts: every square matrix
has an invertible right translate that is symmetric, in the
sense MS symmetric for some S invertible (if P is a basis
matrix for im M, the symmetric P P^T has the same image;
use right equivalence). If M is nonzero, this symmetric
representative is nonalternating since its diagonal is P1
and P is injective. Secondly every square matrix D can
be made invertible by adding a diagonal binary matrix:
set a first diagonal entry to 1, use a Schur complement,
and induct. Symmetry of D is not needed.

### 3.2 Three-matrix symmetrization

For arbitrary t-by-t matrices M,C,N there exist invertible
R,S for which

    F = M S + R C S + R N

is symmetric and is **not alternating nonsingular**.
It may be singular alternating, or nonalternating of any rank.

Proof. The assertion for t=1 is automatic. Let
q=dim(im C + im N).

First q>=2. Choose K inside ker N and K' inside ker C,
both of dimension d=t-q. On K choose an isomorphism to K'
so the restriction of the bilinear pairing x^T M S y to K
is symmetric, and nonalternating if the underlying pairing
is nonzero. This is possible by the same-image symmetric
representative lemma applied in bases of K,K'.
On the q-dimensional quotients V/K,V/K' the images of the
induced N,C span their common codomain W=im C+im N.
By the transpose version of section 3.1 choose a quotient
isomorphism Sbar making Cbar Sbar+Nbar an isomorphism
onto W. Extend these two isomorphisms to S invertible.
Then B=CS+N has kernel exactly K.

In a domain basis beginning with K, write A=MS by
congruence as blocks A11,A12,A21,A22; A11 is symmetric.
A symmetric matrix G in these coordinates with blocks

    [ A11     A21^T ]
    [ A21       D  ]

satisfies (G+A)|K=0. Choose diagonal D with A22+D
invertible, so ker(G+A)=K exactly. Matrices with identical
kernels are left-equivalent: match their induced image
isomorphisms and extend to the ambient space. Undo the
congruence to obtain an invertible R with R B=G+A.
Hence F=G is symmetric.

We can avoid alternating nonsingularity. If A11 is
nonalternating this already holds; if d=0 the chosen G
is diagonal, so cannot be alternating nonsingular.
In the remaining case A11=0, d>0, suppose G is alternating
nonsingular. Then A21 has trivial kernel on the d-space.
Choose a nonzero w in its image and T with
A21 T=w w^T (for instance T=u w^T where A21 u=w).
Change S on the complementary domain by adding its
K-domain values composed with T, i.e. compose with the
invertible block shear [I T;0 I]. The matrix B is unchanged
because CS kills K. The matrix A changes only in its
bottom-right block, by w w^T, because A11=0.
Make the same symmetric change to G. The sum G+A and
hence R are unchanged, while G now has nonzero diagonal.
This proves the strengthened assertion for q>=2.

If q=0 choose MS symmetric (nonalternating if nonzero).
If q=1 write C=c u^T, N=c v^T for nonzero c (u or v may be
zero). First choose S so A=MS is symmetric nonalternating
if nonzero. Write B=CS+N=c z^T. If z!=0, choose R mapping
c to z, so F=A+z z^T; if z=0 take any R and F=A.
If F is alternating nonsingular, t is even and A must be
nonsingular too: the inverse of an alternating nonsingular
form is alternating, so the determinant factor for its
rank-one update z z^T is 1. Thus M is invertible.
We are now free to choose A as any symmetric invertible
matrix, setting S=M^{-1}A. The row z becomes the column
z=A a+v with a=M^{-T}u. We claim some symmetric invertible
A has diag(A)!=A a+v. Otherwise vary a 2-by-2 diagonal
block of A over the four matrices

    I, [0 1;1 0], [1 1;1 0], [0 1;1 1],

with the remaining block identity. The first two equalities
on the selected two coordinates imply a is (1,0) or (0,1)
there, and v is the opposite unit vector. For (1,0) the
fourth choice contradicts the equality, and for (0,1)
the third choice contradicts it. Thus the claimed A exists.
With this choice F=A+z z^T has nonzero diagonal and is
nonalternating, using the same R construction if z!=0.
The symmetrization lemma is proved.

## 4. Adaptive root Gram rank for an odd cycle

Cut the cycle of length 2k+1 at its root, viewing the same
root frame at both ends of a path. Use the A/B chart
notation of the full-rank path theorem. Let M be the first
edge matrix C_0, N the last C_k, and C the sum of all other
A-to-B edge matrices. Apply section 3.2. Gauge internal
A frames by R^T and internal B frames by S, leaving the
two occurrences of the root unchanged. The sum of the
transformed labels is precisely the symmetric F from
section 3.2.

For any symmetric t-by-t G with rank(G+F)<=ks, there is
a full-rank realization of the original cycle labels in
2t+s rows with root self Gram G. To see existence of the
root frame, every symmetric binary form of dimension t is
realizable by a full-rank frame in dimension 2t:
split its radical and nonsingular complement. A nonalternating
complement has an orthonormal basis; use one coordinate
per basis vector. An alternating complement splits into
hyperbolic planes, each realized in three coordinates by
e_1+e_2 and e_2+e_3. Use a disjoint pair of coordinates
for each radical vector. The total is at most 2t, and undo
the form's basis change. Pad by s coordinates.

Now prescribe this same root frame at the two endpoints.
The odd-path opposite-side normalization depends only on
the pairing G. In the chart recurrence of the full-rank
path proof, the sole residual is G+F. Split it into k
products of s-row factors, propagate the chart, and close
at the prescribed final root. Undo the internal gauges.
Every internal frame has an identity block and hence full
rank. This argument applies to every root Gram G within
rank distance ks of the symmetric F, without an
additional universal rank hypothesis.

## 5. Choosing the root for all petals

Set s=max(E,O). If F (the set of fully anchored odd petals,
not the matrix of section 3) is empty, choose a root with
nonsingular self Gram; every hard H petal has
t-g=0<=ks, every hard even petal is covered by E, and every
easy petal is universal. This includes s=0.

Otherwise let the distinguished shortest fully anchored
odd petal have half-length k1 and let r=k1 s. Define
u=min(t, k s over the remaining fully anchored odd petals);
if none, u=t. Define
l=max(0, t-k s over all remaining hard odd petals);
if none, l=0. The slack definition implies

    l<=r,  u>=t-r.

Every nondistinguished hard odd petal universally extends
at any full-rank root with Gram rank g in [l,u]:
remaining F require both g<=ks and t-g<=ks; H require
only t-g<=ks. Hard even and easy petals are independent
of the root Gram rank.

If r>=t/2, take an integer g in [max(0,t-r,l),min(t,r,u)].
This interval is nonempty because the other F half-lengths
are at least k1, so u>=min(t,r), and l<=r. The universal
full-rank odd-path theorem also covers the distinguished
petal. Choose any symmetric Gram of this rank.

If r<t/2, then l<=r<t/2<t-r<=u. Apply section 4 to the
distinguished petal, obtaining its symmetric gauge sum
F0 which is not alternating nonsingular. Write g0=rank F0.
We can find symmetric G of rank in [l,u] with rank(G+F0)<=r:

* If g0 is already in the interval, choose G=F0.
* If g0<l, add l-g0 independent norm-one diagonal
  directions on its radical in a congruence basis.
  The rank change and perturbation rank are l-g0<=r.
* If g0>u and F0 is nonalternating, use its congruence
  normal form diag(I_g0,0) and delete g0-u diagonal
  directions. The perturbation rank is <=t-u<=r.
* If g0>u and F0 is alternating, it is singular by
  section 3.2, hence g0<=t-1. Delete the smallest even
  number of symplectic directions at least g0-u.
  That number is <=t-u<=r. The final rank is u or u-1,
  both in [l,u] because u-l>=1 in this case.

The rank distance bound is exactly the capacity r=ks
of the distinguished petal chart. Section 4 realizes it
at the chosen root Gram. Now realize all remaining petals
independently at that fixed root by their universal
criteria. Tree attachments extend from full-rank
vertices by a section of the pairing map plus an
injective kernel component. This proves the upper bound.

## 6. Status and reproduction

The proof is analytic for arbitrary sizes, not an extrapolation.
The [checker](../sims/bouquet_symmetrization_agent38.py)
implements the left-combination lemma, the three-matrix
symmetrization (including alternating-nonsingular repair),
and the adaptive odd-petal chart construction, testing
literal edge labels and all full-rank requirements.
Exact scalar/2x2 and seeded larger cases are intended as
independent regression diagnostics. The result is a sharp
new quantitative subclass theorem, not a resolution of the
unrestricted original conjecture. Independent review and
external priority pending. No original count increment.
