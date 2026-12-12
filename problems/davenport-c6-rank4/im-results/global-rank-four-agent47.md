# Uniform existence of a rank-four compression

Agent47, 2026-12-12. **Author-level structural theorem, conditional on the
uniform ternary classification.** For every prime p>=5, a hypothetical
family-B minimal sequence of length 8p-2 over C2^4 x Cp^4 admits a compression
whose cubic tensor has rank four. This extends
[A17's characteristic-five existence theorem](rank4-compression-existence-agent17.md).
The proof uses no large-fiber bound, no capacity argument, and no enumeration
of a finite field.

## 1. Reduction and tensor identities

Use the notation and exact normal form of
[rigid-covariance-agent47.md](rigid-covariance-agent47.md).
Assume every compression has rank three; the uniform rank>=3 theorem is A9.
Section 4 of that note gives one globally fixed duplicate direction, and
exactly one active duplicate group (a pair of binary types). All actual labels
of the other five groups are constant in their group. Call their five actual
values v_h, h != g, where g is the active group, and W their linear span.
In any rank-three quotient the six canonical labels are

    u0=(1,1,0), u1=(1,-1,0), u2=(1,0,1),
    u3=(1,0,-1), u4=(0,1,-1), u5=(0,1,1).

Deleting any one leaves rank three (the integer nonzero 3x3 minors are ±2).
Thus dim W=3 or 4. The scaled tensor S=32 Psi on the quotient has Hessian
contraction by d=(r,s,t)

    [[2r+s, r, 0],
     [r, s, -t],
     [0, -t, -s]].

At each of the six singleton labels its determinant is -2, hence the
contraction is invertible. Also S(d,d,-) is never zero for d != 0:
its coordinates are (2r^2+2rs,r^2+s^2-t^2,-2st). If these vanish, st=0
and r(r+s)=0. For s=0 one gets r=t=0; for s!=0, t=0 and r=0 or r=-s,
both contradict r^2+s^2=0 in odd characteristic.

For fixed singleton labels and fixed radical line the tensor is unique:
the projected 116 cubic class rows have an integer 10x10 minor of 32768,
as verified by [rigid_covariance47.py](../sims/rigid_covariance47.py).
This is a full-rank minor in every odd characteristic.

## 2. Uniform geometry of the five inactive labels

Normalize one compression as the canonical labels above, with active index
g. The remaining possible assignments of the six group values in canonical
coordinates are the 24 row permutations and even-parity group flips:
the binary index relabelings preserving the fixed duplication direction
cannot change the group order in another way. This follows from the
normal-form theorem of A78; arbitrary GL(3) coordinate changes are absorbed
in the quotient map.

Let E be the free five-dimensional coefficient space for the v_h (h!=g).
Let M be the 3x5 matrix of their initial projected values. For each of the
24 assignments let A be its 3x5 inactive-label matrix and b its active target.
The actual map E -> W is surjective, with kernel contained in ker M and in
ker A for every compatible assignment.

The exact finite calculation [global_geometry47.py](../sims/global_geometry47.py)
certifies these statements over **Z[1/6]**, and therefore over every field
of characteristic different from 2 and 3:

* The 24 full matrices have 12 representative rowspaces. Each 3x5 inactive
  matrix has rank three. The two-dimensional kernel of M has an explicit
  RREF basis K.
* If dim W=3, the actual kernel is all of ker M, so compatibility requires
  A K=0. Solve A z=b and evaluate M z. Across all compatible assignments the
  possible targets in W (identified using its initial quotient isomorphism)
  are a subset of {w,-w}, with w=u_g.
* If dim W=4, the actual kernel is a line lambda in ker M. For each assignment
  compatibility is A K times the coordinate vector of lambda equal to zero.
  Rank zero imposes no constraint; rank two is impossible; rank one restricts
  lambda to one of the slopes (1,0),(0,1),(1,1),(1,-1), in the RREF kernel basis.
  These slopes are distinct in odd characteristic. Thus only these finitely
  many cases and the remaining generic slope need be considered.
* For every compatible slope case, an active target lifts to an affine line
  in E/lambda=W, given by A z=b. Deduplicate identical augmented rowspaces.
  There are at most four such lines and **at most two intersecting pairs**.
  Indeed two lines intersect iff the stacked affine system is consistent,
  checked by the equality of its coefficient and augmented ranks.
  In particular no point belongs to three distinct allowable lines.

The replay uses exact Fraction arithmetic, requiring every Gaussian pivot
to be a unit of Z[1/6]. Thus all zero/nonzero rank and consistency statements
survive reduction modulo every p>=5, not just the primes tested in A17.
Deduplication only identifies rowspaces equal over Z[1/6]. Extra equalities
on reduction, if any, can only merge allowable lines and cannot invalidate
the no-three-lines conclusion. The complete output lists every generic and
special slope case and its edges. No finite-field points are enumerated.

For dim W=3, the actual quotient map is an isomorphism on W for every
compression. The affine preimage of an active target is a line through one
of the two fixed points w,-w, with direction outside W. Thus any selected
cross-fiber labels x,y in the active group lie on such a line. If x!=y its
direction is their difference, hence exactly the radical line.

## 3. Singleton swaps forbid two directions through a fixed label

At least one fiber of the active group varies, unless both are constant
but different, in which case all their labels already lie on one line.
Take a varying fiber X and fix an arbitrary actual label y in its partner
fiber as singleton. Suppose two positions x,z in X have nonparallel
nonzero differences x-y,z-y. Because the varying fiber has odd size at
least three, choose any third position w in X distinct from the positions
x,z (its value is unrestricted).

Compress with singleton x and pair z+w, and with singleton z and pair x+w,
using identical other pair factors and singleton choices. The two radical
lines are R_x=span(x-y), R_z=span(z-y). By the common deleted product and
symmetry,

    S_x(x+w,u,v)=S_z(z+w,u,v)             (*)

for every u,v in V, where S_x,S_z are the respective scaled tensors.
Set u=z-y on the left (the right side vanishes), and u=x-y on the right
(the left side vanishes).

If all possible cross-fiber lines through y number at most two, the
independent choices x,z exhaust them. The third value w must lie on
one of those two lines. If it lies on the x-line, the projection of
x+w modulo R_x is 2 bar(y), while z-y has nonzero projection. Equation
(*) contradicts invertibility of the singleton Hessian. If w lies on
the z-line, exchange x,z for the same contradiction. This covers dim W=4
by the no-three-lines result, and dim W=3 when y is outside W (at most
two lines through y and either w or -w of the fixed targets; here use
a different name for the third position if needed).

It remains to consider dim W=3 with y in W. Since the projection is
injective on W, the canonical active target in W must be y for every
choice. This fixes the projected singleton labels on W, and the full
class minor fixes the scaled tensor S on W, independently of pairing or
radical direction. Choose r outside W. Write the three positions as

    x=y+t_x(r+d_x), z=y+t_z(r+d_z), w=y+t_w(r+d_w),

with d_x,d_z,d_w in W and t_x,t_z nonzero. Any label of X in W must equal
y by injectivity (select that label together with y), so for w in W set
t_w=0 and d_w=0. Nonparallel directions imply d_z-d_x !=0. Under projection
along R_x, r maps to -d_x; analogously along R_z it maps to -d_z. The two
specializations of (*) give, after canceling the nonzero scalar t_z or t_x,

    S(2y+t_w(d_w-d_x),d_z-d_x,-)=0,
    S(2y+t_w(d_w-d_z),d_z-d_x,-)=0.

Subtract: t_w S(d_z-d_x,d_z-d_x,-)=0. Nonzero self-contraction forces t_w=0.
The first equality now contradicts the invertible singleton Hessian at y.
This excludes the remaining possibility without any bound on fiber size.

Thus for each fixed y in the partner fiber, all labels of X and y lie on
one affine line. Since X is varying, any two distinct values of X determine
that line; it contains the whole partner fiber. If both fibers are constant
but different the same conclusion is immediate.

## 4. Conclusion

The single active group therefore lies on one affine line. Choose one
cross-fiber pair of unequal singleton labels; its difference is nonzero
and generates the radical of that rank-three compression. All labels of
each group project to its singleton value, so every pair projects to twice
its own singleton, contradicting the covariance theorem.

Hence not all compressions can have rank three. Since effective rank is at
least three and ambient dimension four, **a rank-four compression exists
at every prime p>=5**. This does not claim that every compression has rank
four (the p=5 theorem of A44 is stronger at that prime) or that family B
is impossible. Its proof removes the rank-three branch from the necessary
global search for a uniform contradiction.

The scalar determinant, self-contraction, and swap cancellation are
kernel checked in [GlobalRank47.lean](../sims/GlobalRank47.lean), Lean
4.36.0-rc2, only standard axioms. The finite rational geometry and vector
arguments are exact written/computational proofs, not an end-to-end Lean
formalization. Independent chain review remains necessary; no change in
the original solved count.
