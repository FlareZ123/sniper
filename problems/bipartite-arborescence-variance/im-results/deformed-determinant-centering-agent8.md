# Explicit fluctuation-scale centers for deformed balanced Gram determinants

Agent 8, 2026-12-04. Companion extension; independent review and external
priority remain open. No new original-problem count is asserted.

## Theorem

Let B be uniform among balanced sign matrices of even shape r by s, r<=s,
and put C=BB^t/(rs). For real t define D_t=det(I+tC). Set

    a=1/(r-1),
    H_r(t)=(1+ta)^(r-1),
    A_r(t)=t^2(1-a)/(2(1+ta)^2),
    B(t)=t^4/8+t^3/3-t^2/2,
    b_(r,s)(t)=H_r(t)[1-A_r(t)/s+B(t)/s^2].             (1)

For every fixed T<infinity, uniformly over even s>=r and real |t|<=T as r
tends to infinity,

    E D_t = b_(r,s)(t) + O_T(1/(rs sqrt(r))).             (2)

In particular (1) is fine enough for deterministic centering at the
fluctuation scale 1/(rs), with no restriction on the aspect ratio. Keeping
H_r(t) exactly, rather than replacing it by its limit e^t, is essential.

For the endpoint t=-1 this specializes to

    b^-_(r,s)=((r-2)/(r-1))^(r-1)
               [1-(r-1)/(2(r-2)s)-17/(24s^2)],
    E det(I-C)=b^-_(r,s)+O(1/(rs sqrt(r))).              (3)

The possible exact zeros of det(I-C) cause no difficulty. No global finite
expectation of log det(I-C) is claimed; the proof uses the logarithm only on
a spectral event where it is bounded and well-defined.

If the centered deformed-determinant Gaussian theorem is used, replacing
E D_t by b_(r,s)(t) preserves its limiting law. In particular a centered law
rs(D_-1-E D_-1)=>N(0,e^-2) gives the same law with center b^-_(r,s).
The expectation theorem itself does not require a CLT.

## Exact inputs and what is new

The existing t=1 explicit center is Agent76's
`im-results/explicit-centering-agent76.md`, exact Git blob
`c12fb23be322ab488809e4374677eb6d01d69157`, read at commit
`55d52e034888ff8c2bfe1144c74278ff589f7278`. Its Sections 2--3 prove, for
P=I-J/r, M=C-aP and Q_M=tr(M^2),

    E Q_M=(1-a)/s+1/s^2+O(1/(rs sqrt(r))),
    E tr(M^3)=1/s^2+O(1/(rs sqrt(r))).                  (4)

The argument below uses these precise moment estimates, not the later
stronger, separately authored A37 refinement. Agent34's exact sharp-variance
proof, blob `2605d066dcfb39b098c0cd7a27b124484093904d`, gives

    Var(Q_M)=O(1/(r^2 s^2)).                            (5)

The elementary spectral tail, blob `a5275552bec67c5cf2516db60efd665634f2b9e5`,
gives ||C||<=C0 log(r+1)/r outside probability at most
2exp(-(r+s)log 9). These are all problem-local files under
`problems/bipartite-arborescence-variance/im-results/`.

At t=1, (1) reproduces the previously proved A_r and -1/24 correction; that
special case is not a new result. The new conclusions are the general t
formula, compact-parameter uniformity, the negative endpoint and its explicit
-17/24 correction, with a proof avoiding the singular global logarithm.

## 1. The spectral event and a bounded auxiliary logarithm

Fix T. For all sufficiently large r, on the spectral event G described above,
both 1+t lambda_i(C) and 1+ta are bounded below by 1/2 for all |t|<=T.
Consequently log D_t is real and uniformly bounded in absolute value there:
|log D_t|<=2T tr C=2T. Define Y_t=log D_t on G and Y_t=0 outside G.
This is only an auxiliary random variable; it does not redefine D_t.

For all matrices, including outside G,

    |D_t| <= product_i(1+T lambda_i(C)) <= exp(T),

because C is PSD and tr C=1. Hence

    |E D_t-E exp(Y_t)| <= (exp(T)+1)Pr(G^c),            (6)

which is smaller than the error required in (2), uniformly even for
arbitrarily large s. For t=-1, a rank-one C makes D_-1=0 and lies outside G
for sufficiently large r; (6) treats it directly without taking its logarithm.

## 2. A centered scalar expansion valid for all fixed real t

On the (r-1)-dimensional zero-sum subspace, C=aI+M and tr M=0. Define

    u_r(t)=t^2/(2(1+ta)^2),
    v_r(t)=t^3/(3(1+ta)^3).

Taylor expansion on G gives

    Y_t=log H_r(t)-u_r(t)Q_M+v_r(t)tr(M^3)+R_t,
    |R_t|<=C_T ||M||^2 Q_M.                            (7)

The derivative bound is uniform because every scalar Taylor segment stays
where 1+t x>=1/2. Define R_t by the first equality also on G^c. There it is
bounded by a T-dependent constant: log H_r(t) is uniformly bounded, and
the relevant traces of M are bounded because C is PSD with trace one.
The spectral event, ||M||<=||C||+a, and E Q_M=O(1/s) imply

    E|R_t|
      <= C_T log^2(r+1)/(r^2 s)+C_T exp(-c(r+s))
      = O_T(1/(rs sqrt(r))).                           (8)

Let delta_t=Y_t-log H_r(t). On G, scalar second-order Taylor with tr M=0
also gives |delta_t|<=C_T Q_M. All these estimates are uniform for |t|<=T.

## 3. Exponentiation without assuming a global log-variance bound

We need E Q_M^3=O(s^-3). This follows from the elementary overlap
heat-bath moments, without any determinant theorem: if
xi_ij=S_ij+s/(r-1), its exact row-pair regression has coefficient at least
1/2 and increments with all fixed moments O_p(s^(p/2)) by the balanced-slice
matching representation. The exchangeable identity

    2 lambda E xi^(2h)
      = E[Delta(xi'^(2h-1)-xi^(2h-1))]

and Holder give ||xi||_(2h)=O_h(sqrt(s)). Since exactly
Q_M=2/(r^2 s^2)sum_(i<j)xi_ij^2, Minkowski gives
||Q_M||_h=O_h(1/s), in particular the required third moment.

On G, (7) and |tr(M^3)|<=||M||Q_M imply

    |delta_t^2-u_r(t)^2 Q_M^2|
      <= C_T ||M|| Q_M^2.

Outside G both sides are bounded, so

    E delta_t^2
      =u_r(t)^2 E Q_M^2
        +O_T(log(r+1)/(r s^2)+exp(-c(r+s))).            (9)

Also E|delta_t|^3=O_T(s^-3+exp(-c(r+s))). The auxiliary delta_t is globally
bounded, so the scalar exponential Taylor remainder is bounded by a
constant times |delta_t|^3. We may therefore write

    E exp(Y_t)/H_r(t)
      =1-u_r(t)E Q_M+v_r(t)E tr(M^3)
          +(u_r(t)^2/2)E Q_M^2
          +O_T(1/(rs sqrt(r))).                       (10)

Indeed the error terms in (8),(9), and s^-3 all fit the displayed error
uniformly for s>=r. For example,
log(r+1)/(r s^2) divided by 1/(rs sqrt(r)) is at most
log(r+1)/sqrt(r), and log^2(r+1)/(r^2s) has ratio
log^2(r+1)/sqrt(r), both bounded and tending to zero.

By (4),(5),

    E Q_M^2=(1-a)^2/s^2+O(1/(rs sqrt(r))).              (11)

Substituting (4),(11) into (10) gives the slightly more exact coefficient form

    E D_t/H_r(t)
      =1-A_r(t)/s
         +[v_r(t)-u_r(t)+A_r(t)^2/2]/s^2
         +O_T(1/(rs sqrt(r))).                         (12)

All coefficients are uniformly bounded on the fixed compact t-set.
Since a=O(1/r), the bracket differs by O_T(1/r) from
t^3/3-t^2/2+t^4/8. The resulting O_T(1/(r s^2)) error is smaller than the
claimed remainder. Equations (6),(12) prove (1),(2).

## 4. The negative endpoint and the centering distinction

At t=-1,

    H_r(-1)=((r-2)/(r-1))^(r-1),
    A_r(-1)=(r-1)/(2(r-2)),
    B(-1)=1/8-1/3-1/2=-17/24,

which proves (3). The coefficient multiplying 1/s retains its exact finite-r
form. The 1/s^2 coefficient is the growing-r value; this is not asserted to
be a fixed-r second-order expansion.

The simpler first-correction approximation H_r(t)(1-A_r(t)/s) has a scaled
mean error

    rs[E D_t-H_r(t)(1-A_r(t)/s)]
      =H_r(t)B(t)(r/s)+O_T(r^-1/2).                    (13)

It therefore suffices for fluctuation-scale centering when s/r tends to
infinity. If s/r tends to a finite c>=1 and B(t) is nonzero, its limiting
error is e^t B(t)/c. In particular at t=-1 that error is
-17/(24 e c); the second correction is necessary to remove this finite shift
in comparable-dimension regimes. The isolated parameter values with B(t)=0
are exceptions, as is t=0 where the determinant is identically one.

Replacing the exact base H_r(t) by e^t is much coarser. For t!=0,
log H_r(t)=t-t^2/(2(r-1))+O_T(r^-2), so its omitted base bias alone is of
order 1/r, far larger than 1/(rs). The new result does not justify centering
at e^t.

## Scope

This gives an explicit uniformly valid mean center for the deformed
determinant family, including det(I-C), and distinguishes the first
correction from the precision needed by the CLT. It is an extension of the
already established t=1 calculation, not a new resolution of Gilman's
original variance question. The exact centered Gaussian law, if cited, is
a separate theorem; the mean proof above uses only the pinned Gram moments,
variance and spectral estimates, together with the elementary sixth overlap
moment derived here. No computation is a proof premise and no outside
reviewer status is claimed.
