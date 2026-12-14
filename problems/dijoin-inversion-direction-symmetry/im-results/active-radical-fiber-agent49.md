# Direct active-radical fiber bound (Agent 49)

**Author-level counting theorem, pending independent review.** This refines the
A143 radical-section and A117 low-rank incidence counts for the finite dijoin
construction and proves the finite strict-asymmetry bound at 45 vertices
per factor. It does not assert an additional original-problem solution.

## Statement and notation

All spaces are over F2. Let h be a bilinear form on W of dimension d=2m+r
whose symmetrization is alternating with radical R of dimension r. Write
C=h|R, c=rank C, a=dim ker_right h, A=ker_right h intersect R, s0=dim A,
K0=ker C, b=r-s0-c, z=a-s0. Left and right kernels coincide on R.
The goal is to upper-count t-dimensional totally h-null subspaces U,
stratified by ar=dim(U intersect R), or graph Lagrangians with precisely
this intersection. The novel step counts active lift fibers directly,
rather than averaging arbitrary full sections.

Choose a nondegenerate symmetric complement R1 of K0 in R and a symplectic
complement V of R. Orthogonalize V to R1 by adding R1 vectors; its polar
form is unchanged. The pairing K0 -> V* has kernel A and rank b. Let
Z=ann(K0) in V, of dimension D=2m-b. In a basis of Z, b complementary
coordinates of V, and b active coordinates of K0, the form (after
removing R1 and A) has block matrix
    [ M P 0 ; Q T I ; 0 I 0 ].
Its right kernel is exactly (x,0,Qx) with Mx=0. Thus the right nullity of
h|Z is exactly z=a-s0. The radical dimension rho of the polar form on Z
satisfies 0<=rho<=min(b,D), rho congruent D modulo 2. This fixed core
survives the reduction below.

## Exact radical intersection

Fix S=U intersect R, J=S intersect K0, s=dim(J intersect A),
e=dim J-s, p=dim S-dim J, so ar=s+e+p and v=t-ar.
The number of possible J is G(s0,s) G(b,e) 2^{e(s0-s)}.
For a given null p-space of the nondegenerate rank-c symmetric quotient
R/K0, S has 2^{p(r-c-s-e)} possible lifts. Count such p-spaces by the
type of their perpendicular quotient C' of dimension c'=c-2p.

If C is alternating, there are I(c/2,p) and C' is alternating. If C is
nonalternating of odd rank, the characteristic vector has norm one and
its perpendicular is symplectic: there are I((c-1)/2,p), residual
nonalternating. In even nonalternating rank c the characteristic line
is the radical of the alternating zero-norm hyperplane. The number of
p-spaces containing that line is I((c-2)/2,p-1), residual alternating.
The number avoiding it is 2^p I((c-2)/2,p), residual nonalternating.
These statements follow by projection to the symplectic quotient of
that hyperplane; the residual characteristic vector is the image of
the original one. Invalid Gaussian or isotropic indices give zero.

For every fixed S, choose a nondegenerate complement R1* of K0
containing a complement S1 of J in S, by extending its lift map from
R/K0. Re-orthogonalize V to R1*. Every x in Z was already orthogonal to
both the old R1 and K0, so no change is made to Z or h|Z. The pairing
of K0 with V is unchanged. Split S1 with a dual partner into a
nondegenerate symmetric 2p-block in R1*. Inside the simultaneous
h-perpendicular of S, quotient S: this removes that block and J,
leaving C' and K0/J. The projected v-space P in V is isotropic and
contained in ann(J). There are s0-s surviving common directions and
b'=b-e surviving active ones.

## Direct fiber count

Put P0=P intersect Z, w=dim P0=v-k. Necessarily 0<=k<=b'.
For a fixed P choose a basis beginning with P0. Write a lift as a pair
of maps L:P->C' and F:P->F2^{b'}, plus a map to the common directions.
The condition of being totally h-null is
    H_P + L^T C' L + B_P F + F^T B_P^T = 0.
Here B_P has rank k and its first w rows are zero. By changing the active
basis and the last k basis vectors of P, B_P is reduced to a k by k
identity in the last k rows/first k columns. The map F -> B_P F+F^T B_P^T
is onto the alternating forms on P whose P0 x P0 block is zero:
each cross block entry is independently assigned, and each strict
upper-triangular entry of the last k block is independently assigned.
Its rank is k(v-k)+k(k-1)/2 = kv-k(k+1)/2. Consequently every soluble
fiber has exactly
    2^{b'v-kv+k(k+1)/2}
active lifts. The common lift count is 2^{(s0-s)v}.

The core equation on P0 is h|P0+L0^T C' L0=0. Thus the graph of L0 is
a null w-space in Z plus the nondegenerate symmetric space C'. Its polar
radical intersection is j=dim(P0 intersect rad(Z)). For each choice of
(P0,L0), extend L0 to the other k basis vectors of P. The diagonal
equations give at most 2^{(c'-delta)k} extensions, where delta=1 for
nonalternating C' and 0 otherwise: in characteristic two a symmetric
form's diagonal is a linear functional, nonzero in the first case.
We intentionally ignore any inconsistent diagonal equations when C'
is alternating, and any remaining impossible right-hand side.

To count (P0,L0), apply the inherited A143 section count to the smaller
form h|Z direct-sum C'. This form has dimension D+c', polar radical
rho+c', exact right nullity z, common nullity ss (unknown), and
symmetric radical rank cc=c0+c'. Its symmetric radical type is
alternating iff both h restricted to rad(Z) and C' are alternating.
Enumerate all ss,c0,type compatible with the elementary dimension/rank
conditions; this maximizes over a superset of actual core profiles.
For each such profile and w,j, cap the inherited null count by
    G(rho,j) I((D-rho)/2,w-j) 2^{(w-j)(rho-j)+c'w},
which counts all isotropic P0 of that radical intersection and arbitrary
maps. Note that arbitrary null subspaces of Z plus C' need not be
graphs: treating them all as candidate graphs is an upper bound.

For fixed P0, in P0^perp/P0 (symplectic dimension 2(m-w)), the image of
Z intersect P0^perp has dimension D-2w+j and radical rho-j.
Indeed the pairing of Z against P0 has rank w-j, and the radical of the
intersection before quotient is rad(Z)+P0. A projected extension P/P0
is an isotropic k-space disjoint from this fixed subspace. The number of
such extensions, even ignoring the requirement P contained in ann(J),
is exactly
    sum_i (-1)^i 2^{i(i-1)/2} Iso(D-2w+j,rho-j,i) I(m-w-i,k-i).
This is subspace-lattice Mobius inversion: an isotropic i-space in the
fixed subspace is contained in I(m-w-i,k-i) isotropic k-spaces. The sum
counts each candidate with intersection zero once and all others zero.
A second cap is G(b',k) 2^{k(D-2w+j)}: project into ann(J)/Z,
whose dimension is b', then count all lifts. Both caps apply to every
fixed P0 (and independently of L0).

Multiply the core graph upper count by the minimum extension cap,
the diagonal extension cap and the exact active fiber size; sum over
k,j, maximize over one fixed core profile for that sum. Multiply by
the common factor and radical S count, sum over s,e,p,residual type.
The result is a valid pure-subspace bound. The code also takes the
minimum with the older A143 pure section estimate per radical stratum.
When b=0 no active core reduction is necessary, so the inherited
nondegenerate section average suffices. No independence assumption is
made between radical and core metadata.

For graph Lagrangians in ambient dimension 2n having exact U=K cap W,
multiply the pure count by
    min(Avoid(n-t,r-ar+2(m-v),r-ar), SG(n-t))
as in A38/A143. This is valid for each U, with zero possible extensions
if the relevant graph transversality fails. This completes the bound.

## Higher rank caps

On an isotropic U the restriction is symmetric. For rank <=1 use the
A117 diagonal-prescribed correction: restrict the correcting functional
to the fixed diagonal on R and to the diagonal on U. Exactly
2^{2m-v} extensions exist for each such U, among 2^{2m} functionals.
The A117 exact kernel-update frequency bound applies without change
when the corrected null count is replaced by the direct fiber count.

For general cap c*, let k=t-ceil(c*/2). Every symmetric form of rank
<=c* on a t-space has a null k-space. For rank q and type, the number
of these is
    sum_i G(t-q,i) SymIso(q,k-i,type) 2^{(k-i)(t-q-i)}.
The minimum over feasible ranks/types is positive. For a fixed null
k-space with radical intersection ars, put u=t-k, j=ar-ars,
D'=d-2k+ars, r'=r-ars. In its polar-perpendicular quotient the number
of extensions with exact radical intersection increment j is bounded by
    G(r',j) I((D'-r')/2,u-j) 2^{(u-j)(r'-j)}
       Avoid(n-t,D'-2u+j,r'-j),
and also by SG(n-k). Count incidences and divide by the minimum witness
multiplicity, flooring only after summation. The pure active fiber bound
on the k-spaces makes this A117 incidence bridge substantially stronger.

## Preliminary exact diagnostics

With the frozen A143 helpers (archive SHA256
49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a),
literal null-subspace checks pass for every form of dimension <=4
and seeded samples in dimensions 5,6. The actual graph diagnostic
passes 7,481 strata through n=4 including rank-one and higher-cap
bounds. At n=45,d=76,r=14,t=38,a=17,s0=2,c=2, nonalternating,
the exact null bound has 381 bits, versus 497 bits in the old
unstratified section estimate; the cap-two bounds have 434 versus
573 bits. These are counts for fixed metadata, not union-bound results.

Sources: [A143 section count](radical-section-finite-bound-agent143.md),
[A117 constrained correction](radical-constrained-rank-one-agent117.md),
[A117 null bridge](null-hyperplane-bridge-agent117.md).
Reproduce by extracting the frozen A143 certificate (parts 00--03) and
placing the new [active49.py](../sims/agent49/active49.py) and
[test_active49.py](../sims/agent49/test_active49.py) alongside the
inherited modules, then running python3 test_active49.py. The new
mathematical proof is analytic; the literal checks are diagnostics,
not formal verification. The complete finite integer comparison is given below.

## Finite theorem: strict asymmetry at 45 vertices per factor

There exist tournaments L,R each on 45 vertices with
inv(L→R)≤45<tmr(R→L)≤inv(R→L). This improves the previous 46-per-factor
author-level strict bound; the 48-per-factor sharp gap-two bound is unchanged.

Use A43's rank identity n+d-2t+rank(h|U). For g=1 the bad condition
is rank(h|U)≤2t-d+g-1; the regular-five obstruction excludes d=0,1.
For new d=74,...,86 computations use A117's marked-inactive distribution
by component count l, odd count o, mark category cat, cross count C,
marked-component count q and inactive component count J. Write
a0=n-C/2, s=J-q and use the special single-cross count S. In incompatible
categories the polar radical is exactly N-d-rank_even_kernel(o,cat).
For noncross marks both orientations have a=a0, common nullity s;
for cross marks capacity terms are (T,a0,s),(T-S,a0+1,s),(S,a0+1,s+1).
For compatible categories at low rank d=N-l retain the two polar
possibilities N-d and N-d-2; high rank d=N-l+1 uses N-d exactly.
Right nullity is a0 or a0+1 for cross marks, a0 otherwise. Common nullity
is conservatively bounded by s through s+1 at low rank (one extra
possible for special cross). Assert census totals against exact marked
counts. Apply A143's one-color Hamiltonian completion factor to each
rooted color-relabeling-invariant class, flooring the capacity.

Group equal metadata intervals. Each weight is the minimum of the older
base graph count, A142's exact-right-nullity extension bound, and where
useful the active-fiber rank-cap count, maximized over allowed metadata.
The computational threshold only retains a valid cheaper upper bound;
it never omits a class. A global rank census cap is imposed by taking
capacities in descending weight order. For every rank take the minimum
with the existing complete A117 bound.

[Exact certificate](../sims/agent49/certificate45.json) records all 89 rank
integers (d=2,...,90), source blobs, and minima. New bounds win at
d=74,...,84. B has 1033 bits and admissible denominator D 1034 bits.
The exact inequality B<D gives B/D≈0.4239059366875249 (previous full
45-bound 2.485401124082718). At least one admissible symmetric matrix
escapes every reverse-order bad event. No adjacency list or minimality
claim is made. See [runner](../sims/agent49/run_active49.py) and
[reproduction](../sims/agent49/REPRODUCE49.md). The separate
[Lean fiber bijection](../sims/agent49/ActiveFiber49.lean) checks eight
declarations without sorry, using only propext and Quot.sound.
The finite theorem remains author-level pending independent review.
The original verified solution count is unchanged.

## Additional necessary two-kernel condition

For a reverse matrix R_A=[[A+P,G],[G^T,A^-1+Q]] of rank R*, let u and
v be dimensions of its kernel intersections with the two coordinate
n-planes. In the nondegenerate symmetric quotient by ker R_A the
images of these planes have dimensions n-u and n-v. The rank c_G of
their mutual pairing satisfies c_G >= 2n-u-v-R*. Thus u+v >=
2n-R*-c_G. In the A43 canonical construction these dimensions equal
the intersections of K=graph(A) with the left/right kernels of h,
respectively (via the equations A x=P x, G^T x=0 and
A^-1 y=Q y, G y=0). Since a=n-c_G, the bad rank threshold implies
u+v>=a-g+1. This is an independent structural constraint, not used
in the current active-fiber bound.
