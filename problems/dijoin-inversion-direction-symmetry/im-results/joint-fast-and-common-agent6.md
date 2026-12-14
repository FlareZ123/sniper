# Fast joint incidence, common-nullity quotients, and two-kernel-preserving extensions (A6)

Author-level continuation of [joint kernel-witness incidence](joint-kernel-witness-agent6.md).
The exact all-rank computations are in progress. This note provides three
independently useful refinements; it does not yet claim a smaller-order
existence theorem.

## 1. Fast interval-nullity count

Keep all notation of the joint-witness theorem, in particular
z=a-s, rho, kappa, j0, x+y=w, ell=j0+w, j=j0+eta, alpha, beta, chi.
For fixed primary profile (z,rho,kappa), the marginal histogram of
(eta,alpha,beta) is independent of the secondary pairing. Hence it is
computed exactly by pair_core with sigma=0. Since the secondary pairing
annihilates T, its restriction to the two witness kernel pieces has rank

    0 <= chi <= L=min(x-alpha-eta,y-beta-eta,z-rho-kappa).

The projected overlap of dimension eta belongs to the kernel of each
secondary restriction, which justifies subtracting eta on both sides.
Consequently

    max(a-ell,a-j-alpha-beta-L) <= a' <= a-j-alpha-beta.

The lower bound a-ell also follows from
eta+alpha+beta+chi<=x+y. For each cell replace the exact a' cap by an
upper count valid on this whole interval. This removes the maximization
over sigma and retains the exact primary and overlap marginal. The
remaining maximization over (rho,kappa) is unchanged. For a very cheap
independent bound, one can count all pairs of projected x- and y-spaces
by G(z,x)G(z,y), discarding the primary orthogonality requirement, and
maximize the quotient cap over

    max(0,w-m) <= eta <= min(x,y,r-s),
    max(0,a-ell) <= a' <= a-j.

The lower eta bound holds because the projected sum is isotropic in a
2m-space; the upper bound follows from the projected common space T.

The implementation uses the minimum of the old graph bound and the
A142/A143 exact-nullity extension bound, with quotient parameters
(n-ell,d-2ell+j,r-j,g+j). The full ambient rank cap
2(n-ell)-(d-2ell+j)+(g+j)-1 = 2n-d+g-1 is unchanged.
Every omitted witness size and every omitted optional refinement retains
a valid upper bound. See [joint_fast6.py](../sims/agent6/joint_fast6.py),
blob 5bd9c8a9ffcc2c7b9ae0f9a7f19d95db290dcfd6.

With the same sharper inherited callback the elementary one-sided and
joint-interval bit lengths are, respectively:

| (n,d,r,g,a,s) | one-sided | joint |
|---|---:|---:|
| (47,76,18,2,18,3) | 515 | 480 |
| (46,76,16,2,18,3) | 489 | 452 |
| (46,72,20,2,20,5) | 504 | 476 |
| (46,80,12,2,16,2) | 481 | 442 |

1,035 literal graph/form strata through n=4 passed; 376 strictly improve
the one-sided bound. Tests are diagnostics, not the proof.

## 2. Common-nullity formula and residual pair

Write H for the right-slot linear map h(-,.), B for Omega(-,.).
The quotient polar radical is (R+S)/S. A representative r0 in R
belongs to the common kernel of h' iff H r0 lies in B S.
Because H r0=H^T r0, it annihilates both E and F. A covector
B(p+q) in B S annihilates E and F iff p in P intersect E0 and
q in Q intersect F0; this is immediate from isotropy of E,F.
Set

    M=H(R) intersect B(E0+F0),
    b=dim(M intersect B((P intersect E0)+(Q intersect F0))).

The kernel of H|R has dimension s. Taking the inverse image of the
intersection and then quotienting R intersect S of dimension j yields

    s' = s-j+b.                                           (5)

The covector space on the witness side has dimension
w-alpha-beta-eta. Moreover H(R intersect S) has dimension eta:
its kernel is J, and its image lies in that witness covector space.
Thus

    s-j0 <= s' <= min(a',r-j,s-j+min(r-s,w-alpha-beta-eta)).

For a sharper profile bound let k=dim ker(h|R). The dimension lambda
of M is at most k-s, since its covectors annihilate R, and at least
kappa, because every common projected t in T has lifts e,f with
e+f in R and H(e+f)=Bf. In addition, modulo T, M lies in the sum of
the two radicals of the secondary pairing. Indeed if H r0=B(p+q)
with p in E0, q in F0, then r0+q is a valid x_p, so
Psi(p,q')=Omega(q',r0+q)=0 for every q' in F0.
The transpose argument gives the other radical. Therefore

    kappa <= lambda <= min(k-s,kappa+2(z-rho-kappa-sigma)).

These formulas permit further quotient incidence with a certified
common-nullity interval, rather than discarding all residual kernel
information.

More explicitly, in W'=W0/S let A and D be the images of E intersect W0
and F intersect W0. They lie in the right and left kernels of h'.
Their dimensions, common dimension, and primary cross rank are exactly

    dim A=a-beta-j0-x, dim D=a-alpha-j0-y,
    dim(A intersect D)=s-j0, rank Omega(A,D)=rho-alpha-beta.

For the dimensions use W0=S^perp, and E intersect S=P,
F intersect S=Q. If e+f lies in S, write e+f=p+q;
e+p=f+q belongs to C, proving the common-image formula.
For the cross rank, the original primary pairing induces a perfect
pairing between its two rho-dimensional quotients. Restrict its first
factor to the annihilator of the beta-dimensional image of Q, and
the second to the annihilator of the alpha-dimensional image of P.
The images of P,Q pair to zero, so the resulting rank is
rho-alpha-beta. Factoring P and Q leaves that rank unchanged.

If P=K intersect E and Q=K intersect F are the full intersections,
the quotient graph K' avoids both A and D. This is stronger data than
a bound on the new total nullity; a future exact avoidance count may
exploit the full pair.

## 3. Simultaneous exact-kernel extension and a secondary rank condition

First quotient C out of W. Write the new radical dimension R0=r-s
and the two kernel dimensions z=a-s. Their intersection is zero.
In this paragraph H is the matrix of the quotient form, B=H+H^T.
Extend W/C by R0 coordinates. Choose a cross polar block Z whose
restriction to the old radical is a perfect pairing. Since
im H + im H^T is the whole dual space (the annihilator of the sum
is the common kernel, zero), write Z=H X+H^T Y. Define

    H_ext = [[H,H X],[Y^T H,Y^T H X+I]].

The two triangular block eliminations turn this into diag(H,I).
More precisely its right kernel is the old E embedded with final
coordinates zero and its left kernel is the old F embedded likewise.
Its polar form has old block B and cross block Z. It is nondegenerate:
a radical vector first pairs with the old radical, forcing its new
coordinates to vanish; pairing with the old space and new coordinates
then forces the old vector to vanish. The extended symplectic
half-dimension is m+R0.

The primary kernel rank rho is unchanged. For p in E0, take x_p
in the old space with H x_p=Bp, and put t_p=(X+Y)^T Bp.
The extended preimage of B_ext p can be taken to be
(x_p+X t_p,t_p), by direct multiplication. For q in F0 the extended
secondary pairing consequently equals

    Psi_ext(p,q) = Psi(p,q)+t_q^T t_p.

Its rank sigma_ext is at most sigma+R0. In particular no unjustified
equality of secondary ranks across the extension is used.

For a nondegenerate polar form, put A=B^(-1)H; its symplectic adjoint
is I+A. The generalized zero and one primary spaces have equal
dimensions t0 and pair perfectly; each is isotropic, and t0 is at
most the symplectic half-dimension. These facts follow from
Omega(Ax,y)=Omega(x,(I+A)y), the invertibility of I+A on the
generalized zero space, and the primary decomposition. The right
kernel E in the zero space has z Jordan blocks. The annihilator
of F in the zero primary space is im A; hence the primary rank rho
counts blocks of size exactly one. Also the annihilator of
F0=F intersect E^perp in that space is im A+E. A vector
p in E0=ker A intersect im A is in the left radical of Psi_ext iff
its A-preimage lies in im A+E, equivalently p in im A^2.
Thus sigma_ext counts blocks of size exactly two. Counting dimensions
of all the remaining blocks, each of size at least three, gives

    3z-2rho-sigma_ext <= t0 <= m+R0.

Combining with the extension's rank difference yields the general
necessary constraint

    3z-2rho-sigma <= m+2(r-s).                            (6)

When r=s the condition is the exact nondegenerate Jordan-layer
dimension inequality. For degenerate polar forms it is conservative.
It is not needed by the fast interval runner (which drops sigma);
it provides an additional rigorous constraint for the exact census.

## 4. Diagnostics and all-rank runner

[Common quotient/profile diagnostics](../sims/agent6/test_common6.py),
blob 6617ee50419dff6b7b3702dc8eb90e17159c111f:
1,154 literal forms and 14,531 witness pairs passed (5), (6),
the lambda constraints, and all four residual-pair metadata identities.
[Fast graph diagnostics](../sims/agent6/test_fast6.py),
blob f3f5dc523163a637100a651e764fe0af4579f888, passed 1,035 strata.

[All-rank runner](../sims/agent6/run_joint6.py),
blob 812a2d25e089a6ed7d10367452d92449f0f3882d,
retains the A117/A49 marked-inactive-component census and one-color
Hamiltonian cap. The only new numerical refinement is the joint
incidence; the runner takes the minimum with inherited one-sided
and radical graph bounds. It groups identical metadata, caps by the
total rank census in descending upper-weight order, and retains
every rank term even when an optional computation is skipped.
All arithmetic for counts and success is integral.

Reproduction: concatenate frozen A143 archive parts00-03 (SHA256
49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a)
and extract. Put the exact A117 files marked_inactive117.py
(blob 0c27f98f0dd5818a0e2ebbf3fc78e515fd62e11f) and paired143.py
(blob 1a59d9d7ea209cb801272a7a66ee8632b3b7ebb3) alongside the
extracted helper modules. Set PYTHONPATH to that directory.

    python3 test_joint_kernel6.py
    python3 test_common6.py
    python3 test_fast6.py
    python3 joint_fast6.py
    python3 run_joint6.py 46 --g 2 --first 2 --last 69 --max-l 48 --threshold-factor 5000 --zmax 24 --output low46.json
    python3 run_joint6.py 46 --g 2 --first 70 --last 92 --max-l 32 --threshold-factor 5000 --zmax 24 --output high46.json

The complete integer comparison is not yet asserted here. No new
original conjecture count, and no claim of Lean formalization.
