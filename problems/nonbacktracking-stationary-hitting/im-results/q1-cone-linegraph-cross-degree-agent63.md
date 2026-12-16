# An all-cross-degree obstruction for regular line-graph class complements

**Subsequent complete branch closure:** [the cross-degree-one theorem](q1-cone-linegraph-b1-complete-agent63.md) now excludes every regular line-graph chosen complement at b=1, including all three formerly remaining small families. Its all-order proof and exact certificate supersede the earlier open-case statements below.

Agent 63, 14 December 2026. Structural companion to Director issue #4426.

## Result and scope

Let a locally uniform two-degree cone satisfy the inherited equitable and
Green-block reductions specified below. Suppose one induced degree-class
complement is the line graph `F=L(J)` of a simple `r`-regular graph `J` on
`N` vertices, where `r>=3`. Write `b` for the cross-base degree of every vertex
in the opposite class and `v` for its internal base degree. Then

    v+3b > 3N/4.                                         (1)

This statement covers every positive integer `b`. Its `b=1` case is proved
in the paired [line-graph order theorem](q1-cone-linegraph-order-agent63.md).
The present note proves all `b>=2` simultaneously, using a new cross-column
variance bound and one exact four-variable polynomial certificate. There is
no bound on the opposite complement degree, no graph census, no assumption
that the unknown Green weights are positive, and no symmetry hypothesis on
`J` or on the cross-incidence matrix.

The same exact certificate also proves the broader spectral condition

    v+3b > 3X/(f+2)

for every chosen `f`-regular class complement with `f>=4` and smallest
adjacency eigenvalue at least `-2`. Section 5 proves this extension without
an underlying line-graph representation.

For fixed `b`, if the chosen class order `X=Nr/2` tends to infinity, the total
base order `s=|H|` necessarily satisfies

    liminf s/X^(5/2) >= 3sqrt(2)/[4b(b+1)].                (2)

A finite radical bound appears in Section 5. The theorem supplies an
unbounded structural exclusion; it does not prove unrestricted cone
rigidity, exclude every line-graph profile, add an original-problem solution,
or constitute independent persistent review of inherited results. The
separate `b=1` note retains its sharper lattice and lattice-parameter SRG
bounds, which are not weakened or replaced by (1).

The companion `cone_linegraph_cross_degree63.py` reproduces the integer
coefficient certificate in about half a minute using the Python standard
library. The graph and matrix implications are proved here; the script is
not an end-to-end formalization of those implications.

**Stronger current frontier:** the [two-trace density theorem](q1-cone-linegraph-cross-density-agent63.md) now proves N<7b and X<=(7b-1)(7b-2)/2. Thus the fixed-b unbounded-order regime in (2) is excluded altogether. The all-profile variance inequality and v+3b bound below remain useful within the remaining finite chosen-class window.

## 1. Inherited setup and scalar definitions

Use the accepted equitable two-class reduction and the grounded Green
formulas in [A123's class-connectedness theorem](q1-cone-class-connected-agent123.md),
exact blob `dae55f097870ca210cffe4b283791f15c569aa51`. That manuscript has an
independent A100 acceptance. As in the preceding line-graph note, the cone
is `G=K1 join H`, the two base classes have sizes `X,Y`, and the cross-base
zero-one matrix `R` has constant row sum `a>0` and column sum `b>0`.
Their internal base degrees `u,v` are positive, and

    Xa=Yb,      uv=(a+1)(b+1),
    d=u+a+1,    e=v+b+1,       s=X+Y.                    (3)

For the chosen line-graph complement,

    X=Nr/2,       f=2r-2,       u=X-2r+1.                (4)

Set

    t=1/s, w=1/d, wo=1/e, h=X/s, M=hd+(1-h)e,
    ci=1/(1-2w), co=1/(1-2wo), c=1/(1-w-wo),
    Gi=1/(1-t-w), Go=1/(1-t-wo),
    D=(1-t-w)(w+t-2t/(M+1)),
    U=(1-2t)t M/(M+1)+(w-t)^2,
    Q=(1-t-w)[h+(1-h)w/(1-t)],
    delta=D-U, A=Q-XU, zeta=delta-A,
    L=Gi+Xci+ac, Lambda=L-fci.

Ground the cone apex. In the chosen block of the inverse grounded
conductance Laplacian, the inherited formulas give

    P_i=delta I-Z+U J,    B_i=Lambda I+ci A_F-ci J,       (5)

where `Z` is symmetric, supported on the edges of `F`, has zero diagonal
and constant row sum `zeta`. Its entries may have either sign. Here `B_i`
is the corresponding diagonal block of the grounded precision matrix;
`P_i` need not be its inverse, because the two classes are coupled.

Write `H_o` for the opposite internal base, a `v`-regular graph. Its
precision block and an elementary upper bound are

    B_o=(Go+bc)I+co L_(H_o) <= omega I,
    omega=Go+bc+2v co.                                  (6)

All conductance denominators are positive for a valid candidate. For the
new `b>=2` theorem, the inherited positive internal degree gives `v>=1`.
Then the full opposite degree is `e=v+b+1>=4`, so there is no reliance on
the `b=1` restriction `v>=2`.

## 2. Centered-star frame and exact cross-column variance

Let `B` be the zero-one vertex-edge incidence matrix of the underlying
regular graph `J`. For every underlying vertex `z`, let

    y_z=1_(edges incident to z)-(r/X)1.

The centered-star frame is positive semidefinite and annihilates constants:

    E=sum_z y_z y_z^T=2I+A_F-(2r/X)J,     E1=0.

The following trace identities are exact, even for signed nonuniform `Z`:

    tr E=2(X-r)=r(N-2),
    tr(EZ)=zeta(X-2r),
    tr(EA_F)=f(X-2r).                                   (7)

They follow by expanding `E`: the diagonal of `Z` vanishes, its sum over
all entries is `X zeta`, and its entire support consists of line-graph
edges. No commutation of `E` and `Z` is needed. Put

    mu=(X-2r)/[2(X-r)]=(u-1)/(X+u-1),
    phi=delta-mu zeta
        =[XD+(u-1)Q-XuU]/(X+u-1).                       (8)

Thus `tr(E P_i)/tr E=phi`.

A column of `R` is the indicator of a set `S` of exactly `b` edges of `J`.
Let `d_z(S)` be its degree at underlying vertex `z`. Since
`sum_z d_z(S)=2b` and `B 1_S` is this degree vector,

    1_S^T E 1_S=sum_z d_z(S)^2-4b^2/N.                  (9)

This is the exact variance of the degree vector of the selected subgraph.
For the strongest purely integral version, write

    2b=N ell+tau,       0<=tau<N.

For every integer degree vector, summing
`(d_z-ell)(d_z-ell-1)>=0` gives

    sum_z d_z^2-4b^2/N >= tau(N-tau)/N.

After summing over the `Y=Xa/b` columns and dividing by (7),

    tr(E RR^T)/tr E >= a tau(N-tau)/[2b(N-2)].           (10)

In particular, when `2b<N`, this becomes

    tr(E RR^T)/tr E >= a(N-2b)/(N-2).                   (11)

There is no claim that (10) is always achieved by an edge subset. It is a
necessary lower bound; further graph restrictions can only strengthen it.
When `tau=0`, the arithmetic lower bound is zero, consistently with possible
regular spanning selected subgraphs. The finite theorem below uses (11)
only in a region where it is strictly positive.

## 3. Schur and weighted trace inequality

The chosen Schur precision is

    S_i=B_i-c^2 R B_o^(-1)R^T >0,       P_i=S_i^(-1).

From (6),

    S_i <= B_i-(c^2/omega)RR^T.                         (12)

For any positive definite matrix `S` and any nonzero positive semidefinite
frame `E=sum y_j y_j^T`, Cauchy-Schwarz applied jointly to the vectors
`S^(-1/2)y_j` and `S^(1/2)y_j` proves

    tr(E S^(-1)) tr(E S) >= (tr E)^2.                   (13)

This argument does not require the frame to commute with the matrix.
The traces here are positive. Using (7), (10), (12), and (13) gives the
following all-profile necessary inequality:

    phi [Gi+ac+2uXci/(X+u-1)
         -(c^2 a/omega)tau(N-tau)/[2b(N-2)]] >=1.        (14)

In the region `2b<N`, define

    H=Gi+ac+2uXci/(X+u-1)
        -(c^2 a/omega)(N-2b)/(N-2).

Then necessarily

    H phi >=1.                                         (15)

Indeed the bracket is an upper bound for the positive trace
`tr(E S_i)/tr E`, and `phi=tr(E P_i)/tr E>0`. Thus replacing the actual cross
trace by its lower bound has the required inequality direction.

For reference,

    (N-2b)/(N-2)=[(2-b)X+b(u-1)]/(X+u-1).

The derivation of (14) is a new cross-incidence extension of the earlier
`b=1` isotropic calculation. In general `RR^T` is not a scalar matrix;
(9)-(11) provide the needed information without asserting that it is.

## 4. One exact certificate for every b>=2

Assume for contradiction that (1) fails. Then

    N>=4b+4v/3,      2b<N.

Write

    X=r(T+2),       u=rT+1,
    T=2b-2+2v/3+z,  r=3+q0, v=1+p, b=2+h0,            (16)

where `p,q0,h0,z>=0`. In particular `T=N/2-2`, and every excluded profile
is covered by this substitution. The proof now establishes

    1-H phi>0                                           (17)

throughout the full real orthant (16), contradicting (15).

Here are compact integer polynomials defining the certificate before
substitution. They also make the algebra reproducible independently of
the implementation. Set

    q=b+1,         V=uv+b^2-1,       e=v+q,
    C=u(v+b)-q,    R0=eC+V,          Z0=XVue,
    S0=X+u-1,
    alpha=Z0-bq ue-qXV,
    beta=XV(e-1)-bq e,
    W=XV C(e-2)+b u beta(e-2)+2v beta C.

By (3), `a=(uv-q)/q`, `s=XV/(bq)`, and `d=ue/q`. Direct substitution into
the original scalar definitions gives

    H=Hn/Hd,        phi=Pn/Pd,

where

    Hd=q alpha S0(ue-2q) C W,

    Hn=q Z0 S0(ue-2q) C W
       +2q u^2 X e alpha C W
       +u e(uv-q) alpha(ue-2q)
          [S0 C(XV(e-2)+2v beta)+2(b-1)uX beta(e-2)],

    Pd=S0 Z0^2 R0(XV-bq),

    Pn=qX alpha[(XV+bue)R0-2bVue](XV-bq)
       +q(u-1)alpha X[bue(XV-bq)+XV(V-bq)]R0
       -Xu[bq u^2 e^3 C(XV-2bq)+q^2(XV-bue)^2 R0](XV-bq).

For example, the intermediate identities

    Gi=Z0/alpha, Go=XV e/beta,
    c=ue/C, ci=ue/(ue-2q), co=e/(e-2),
    M=eC/V,  omega=eW/[beta C(e-2)]

verify the conductance part directly. Combining the common denominators
in (8) gives `Pn,Pd` above.

Define integer polynomials

    N0=Hd Pd-Hn Pn,          D0=Hd Pd.

Their coefficients in the variables `(r,T,v,b)`, after
`X=r(T+2), u=rT+1`, have respectively 21,598 and 21,967 nonzero terms.
The largest `T` exponent in each is 19. Substitute (16) and multiply by
`3^19`. The resulting integer coefficient data are:

| Polynomial | Nonzero coefficients | Smallest coefficient | Constant coefficient |
|---|---:|---:|---:|
| `3^19 N0` after (16) | 138,356 | 3,145,728 | 9,416,657,425,192,806,808,647,760,519,102,464 |
| `3^19 D0` after (16) | 150,705 | 4,194,304 | 200,461,637,268,441,067,535,625,762,782,576,640 |

Every listed nonzero coefficient is strictly positive, and the constants
are positive. Hence both polynomials are strictly positive for all
`p,q0,h0,z>=0`. It follows that

    1-H phi=N0/D0>0,

which proves (1) for every integer `b>=2` at once. The existing `b=1` theorem
supplies the remaining positive cross-column degree. QED.

### Exact reproduction

Run `python3 cone_linegraph_cross_degree63.py`. It constructs the displayed
polynomials directly with integer arithmetic; it does not load a precomputed
coefficient file or require a symbolic algebra package. Monomials are
encoded by four six-bit exponent fields. Before every multiplication it
checks that each pair of actual maximum exponents sums to less than 64,
so addition of encoded keys cannot carry into a neighboring exponent field.
The finite encoding is an implementation of exact polynomial arithmetic,
not a degree truncation.

Horner evaluation computes
`3^19 p(r,(3z+2v+6b-6)/3,v,b)` exactly. Separate binomial shifts apply
`r=3+q0`, `v=1+p`, and `b=2+h0`. The program checks positivity of every
resulting nonzero integer coefficient and of the constant coefficient.
Four independent rational reconstructions from the original Green scalar
formulas check the compact expressions. Small integer degree-vector checks
are supplementary diagnostics; the proof of (10) is the displayed integer
inequality, not an enumeration.

The four-variable coefficient data were also reproduced with a separate
SymPy sparse-ring construction before the standard-library checker was
written. A further exact rational-function reconstruction starts afresh
from the original `a,Y,s,d,e,t,w,h,M,D,U,Q` definitions and proves
`H*Hd-Hn=0` and `phi*Pd-Pn=0` identically in `Q(X,u,v,b)`. This is a symbolic
identity check, not a finite probe. The optional
`cone_linegraph_cross_degree_symbolic63.py` reproduces it with SymPy.
These checks do not supply independent persistent review and are not needed
to run the standard-library positivity certificate.

## 5. Extension to every regular complement with least eigenvalue at least -2

**Corollary.** Let the chosen class complement be any `f`-regular graph
with `f>=4` and smallest adjacency eigenvalue at least `-2`. Under the same
locally uniform two-degree cone hypotheses,

    v+3b > 3X/(f+2).                                    (20)

**Proof.** Set

    E=2I+A_F-[(f+2)/X]J,
    r=(f+2)/2,        N=4X/(f+2).

The frame is positive semidefinite: it is zero on constants, and on the
centered space its eigenvalues are `2+theta>=0`. Its trace is
`2X-f-2>0`, since the positive internal base degree gives `f<=X-2`.
Here `r>=3` and `X=Nr/2`, although `r,N` need not be integers.

All three trace identities in (7) remain valid, with this real `r`. For a
cross column selecting a set `S` of `b` vertices of `F`, directly

    1_S^T E 1_S=2b+2e_F(S)-(f+2)b^2/X
                >=2b-4b^2/N.

Thus (11), the Schur comparison, and (15) follow exactly as before whenever
`2b<N`. No incidence representation or degree-vector quantization is used
for this extension. If (20) fails, then `v+3b<=3N/4`, so the very same
contradiction region (16) and the very same positive coefficients apply
for `b>=2`. Their proof covers real `r>=3` and real `N`, not merely integer
orders of underlying graphs. For `b=1`, the inherited low-full-degree
exclusion gives `v>=2`; the paired note's `r>=3,v>=2` polynomial certificate
likewise applies to this frame and proves the corresponding strict bound.
This establishes (20) for every positive integer `b`. QED.

Equivalently, a locally uniform profile with `f>=4` and
`v+3b<=3X/(f+2)` forces the chosen complement's least adjacency eigenvalue
to be strictly below `-2`. This is a restriction on all such regular
complements, not just line graphs. The residue-dependent improvement (10)
and the next section's order consequence still use an actual underlying
regular graph and are not asserted from the spectral premise alone.

## 6. Finite order bound and fixed-b consequence

Equation (3) gives the exact total base order

    s=X(a+b)/b = X[uv+b^2-1]/[b(b+1)].                  (18)

This differs from the special `b=1` identity `s=Xuv/2`; that identity must
not be used at larger `b`.

A simple `r`-regular graph on `N` vertices has `r<=N-1`. With `X=Nr/2`, let
`W0=sqrt(1+8X)`. Then

    r<=(W0-1)/2,       N>=(W0+1)/2,
    u=X-2r+1>=X-W0+2.

The last lower bound is positive for the possible orders `X>=6`. When
`W0+1>8b`, (1) therefore gives the explicit strict inequality

    s > X/[b(b+1)]
           { (3/8)(X-W0+2)(W0+1-8b)+b^2-1 }.           (19)

For each fixed `b`, its leading term is

    s >= [3sqrt(2)/(4b(b+1))]X^(5/2)-O_b(X^2).

This proves the precise liminf statement (2). The bound is necessary; it
does not assert existence at or above the indicated growth scale. If
`W0+1<=8b`, (19) is not asserted; (1) and the all-profile variance inequality
(14) remain valid, with (1) possibly giving only a trivial restriction.

The new restriction has concrete nonempty arithmetic scope beyond `b=1`.
For example choose `J=K_(k,k)`, so `N=2k`, `r=k`, `X=k^2`, and
`u=(k-1)^2`. With `b=2`, any integer profile satisfying `v<=3k/2-6` is
excluded by (1). For `k>=12` divisible by 3, take `v=k` and
`a=(k-1)^2 k/3-1`. The cross balance `Y=k^2 a/2` is integral whenever `k`
is even; hence every multiple `k>=12` of 6 provides such a profile.
These parameters have `a>0`, `a<=Y`, `b<=X`, and `v<Y`. Simple biregular
cross graphs exist, for example by assigning each opposite vertex to one
of the pairs of a fixed perfect matching on the chosen `k^2` vertices,
using `a` opposite vertices per pair. Simple `k`-regular opposite bases
exist on the resulting even order `Y`, for example a circulant with
steps `+/-1,...,+/-k/2`. Both full degrees are distinct and at least four.
Thus this is an infinite family of realizable simple-cone degree profiles
excluded at every displayed order, not an empty arithmetic parametrization.
The example is not claimed to pass every earlier necessary gate.

## Remaining mathematical work

For general `b`, the residue-dependent gate (14) can be sharper than the
coarse uniform consequence (1). It can also be refined using restrictions
on degree sequences of edge subsets of a specified underlying graph.
Regular selected subgraphs, where `2b` is divisible by `N`, are a natural
remaining case for additional column-space information. None of those
prospective refinements is needed for the theorem proved here.
