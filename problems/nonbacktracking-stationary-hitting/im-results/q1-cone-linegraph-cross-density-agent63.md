# Cross-degree density and a finite order bound for regular line-graph cone complements

Agent 63, 14 December 2026. Author-level structural companion to #4426;
independent persistent mathematical review remains pending.

## Principal theorem

Let a locally uniform two-degree cone satisfy the inherited equitable and
Green-block reductions below. Suppose a chosen degree-class complement `F`
is `f`-regular on `X` vertices, with `f>=4` and smallest adjacency eigenvalue
at least `-2`. If `b` is the cross-base degree of each opposite-class vertex,
then

    b > 4X/[7(f+2)].                                    (1)

There is no bound on the opposite class size, its complement degree, or
its internal base degree. The result uses two weighted trace-Cauchy
inequalities and the nonnegativity of the **ordinary** opposite adjacency
matrix. The unknown Green weights may be signed.

In particular, if `F=L(J)` for a simple `r`-regular graph `J` on `N` vertices,
where `r>=3`, then `X=Nr/2`, `f=2r-2`, and

    N<7b,        X<=(7b-1)(7b-2)/2.                     (2)

Thus for every fixed positive cross degree `b`, only finitely many chosen
regular line graphs can occur, regardless of the opposite order. For `b=1`,
every such underlying graph with `N>=7` is excluded at every opposite
degree. This replaces the earlier lower bound on opposite order by a
complete exclusion in that range.

The theorem does not eliminate the remaining bounded underlying graphs,
all other complement spectra, or unrestricted cone rigidity. It does not
add an original-problem solution or change source/priority status. Its
exact certificate is `cone_linegraph_cross_density63.py`, using the Python
standard library. An optional SymPy helper checks the rational identities
directly from the original Green scalar definitions.

## 1. Inherited setup and the positive frame

Use [A123's class-connectedness theorem](q1-cone-class-connected-agent123.md),
exact blob `dae55f097870ca210cffe4b283791f15c569aa51`, together with the
accepted equitable two-class and low-full-degree cone reductions inherited
there. A123 has a separate A100 acceptance. This note uses its statements
rather than re-reviewing them.

Write `G=K1 join H`. The chosen and opposite base classes have sizes `X,Y`.
Their internal base degrees are `u,v`, both positive. The cross-base binary
matrix `R` has constant row sum `a>0` and column sum `b>0`. Thus

    u=X-1-f,    Xa=Yb,    uv=(a+1)(b+1),
    d=u+a+1,    e=v+b+1,    s=X+Y.                     (3)

The inherited full-degree exclusion gives `d,e>=4`. Consequently `v>=2`
when `b=1`; for `b>=2` the positive internal degree gives `v>=1`.

Set

    t=1/s, w=1/d, wo=1/e, h=X/s, M=hd+(1-h)e,
    ci=1/(1-2w), co=1/(1-2wo), c=1/(1-w-wo),
    Gi=1/(1-t-w), Go=1/(1-t-wo),
    D=(1-t-w)(w+t-2t/(M+1)),
    U=(1-2t)t M/(M+1)+(w-t)^2,
    Q=(1-t-w)[h+(1-h)w/(1-t)],
    delta=D-U, A=Q-XU, zeta=delta-A,
    L=Gi+Xci+ac, Lambda=L-fci.

Ground the cone apex. The chosen inverse block and precision block have
forms

    P_i=delta I-Z+U J,       B_i=Lambda I+ci A_F-ci J,    (4)

where `Z` is symmetric, supported on `F`-edges, has zero diagonal, and has
constant row sum `zeta`. No sign of its entries is assumed.

Define real parameters and a centered frame

    r=(f+2)/2>=3,       N=4X/(f+2),       X=Nr/2,
    E=2I+A_F-(2r/X)J.

On the constant vector `E` is zero, and on the centered space it has
eigenvalues `2+theta>=0`. Hence `E` is positive semidefinite. Its trace is

    T_E=tr E=2(X-r)=r(N-2)>0.

Indeed `u>0` gives `f<=X-2`, so `T_E>=X>0`. In particular `N>=4`.
Every entry of `E` is at least `-2r/X`. Its exact trace identities are

    tr(EZ)=zeta(X-2r),      tr(EA_F)=f(X-2r).             (5)

These follow from the support and row sum of `Z`; no commutation of `E`
and `Z` is required. Put

    S0=X+u-1=2(X-r),
    phi=delta-[(u-1)/S0]zeta
        =[XD+(u-1)Q-XuU]/S0.                           (6)

Equations (4)-(5) give

    tr(E P_i)/T_E=phi,
    tr(E B_i)/T_E=Gi+ac+2uXci/S0.                       (7)

For an actual line graph of a simple regular graph, the spectral premise
holds directly: its incidence matrix satisfies `B^T B=2I+A_F`. No
classification theorem about graphs with least eigenvalue `-2` is needed.

## 2. A second trace comparison strengthens the Schur correction

Let `A_o` be the ordinary opposite internal base adjacency matrix, a
nonnegative symmetric matrix with zero diagonal and row sum `v`. Its
precision block is

    B_o=(Go+bc+vco)I-co A_o>0.

The chosen Schur precision is

    S_i=B_i-c^2 R B_o^(-1)R^T>0,       P_i=S_i^(-1).     (8)

For any positive definite matrix `B` and nonzero positive semidefinite
matrix `W`, Hilbert-Schmidt Cauchy-Schwarz proves

    tr(W B^(-1)) tr(W B) >= (tr W)^2.                   (9)

It follows by applying Cauchy-Schwarz to `B^(-1/2)W^(1/2)` and
`B^(1/2)W^(1/2)`; neither pair of matrices needs to commute.

We use (9) first with `W=R^T E R`. Write

    g=tr(E RR^T)/T_E.

For a cross column selecting a set `S` of `b` chosen vertices,

    1_S^T E 1_S=2b+2e_F(S)-(2r/X)b^2
                >=2b-(2r/X)b^2.

Summing the `Y=Xa/b` columns gives, when `N>2b`,

    g >= a eta>0,       eta=(N-2b)/(N-2).                (10)

The opposite quotient numerator `M_o=R A_o R^T` is entrywise nonnegative.
Its row sum is `bav`, since `R^T 1_X=b1_Y`. Since every `E` entry is at least
`-2r/X`,

    tr(E M_o)>=-(2r/X)(Xbav)=-2rbav.

Therefore, setting `A0=Go+bc+vco>0`,

    tr(E R B_o R^T)/T_E
       <= A0 g+2bavco/(N-2).                           (11)

This is stronger than replacing all eigenvalues of the opposite ordinary
Laplacian by their worst-case bound. It uses the actual trace against the
chosen frame.

The first trace-Cauchy application, combined with (11), yields

    tr(E R B_o^(-1)R^T)/T_E
       >= g^2/[A0 g+2bavco/(N-2)].                     (12)

The denominator in (11) is positive. For positive `A0,B0`, the function
`x^2/(A0 x+B0)` is increasing for `x>0`, since its derivative is
`x(A0 x+2B0)/(A0 x+B0)^2>0`. Substitute (10) into (12). Because
`eta+2b/(N-2)=N/(N-2)`, this proves

    tr(E c^2 R B_o^(-1)R^T)/T_E >= kappa,

    kappa=c^2 a eta^2 /
              [eta(Go+bc)+vco N/(N-2)].                 (13)

In the special case `b=1`, the disjoint column supports give `RR^T=aI`
and `eta=1`, so (13) simplifies to

    kappa=c^2 a/[Go+c+vco N/(N-2)].                     (14)

The second trace-Cauchy application is (9) with `W=E` and `B=S_i`.
Using (7)-(8) and (13), define

    Hstar=Gi+ac+2uXci/S0-kappa.

Then necessarily

    Hstar phi>=1.                                      (15)

Indeed `phi=tr(E P_i)/T_E>0`, while `Hstar` is an upper bound for the
positive trace `tr(E S_i)/T_E`. All directions of comparison therefore
remain valid when replacing the Schur correction by its lower bound.
The two trace applications serve different purposes: (12) controls the
opposite inverse; (15) compares the resulting chosen inverse to its
prescribed Green trace.

## 3. Exact all-order contradiction when N>=7b

Suppose (1) fails, equivalently `N>=7b`. Then `N>2b`, so every preceding
inequality applies. Set

    X=r(T+2),     u=rT+1,     T=N/2-2.

There are two exhaustive parameter regions:

    b=1:     r=3+q0, v=2+p, T=3/2+z;
    b>=2:    r=3+q0, v=1+p, b=2+h0, T=7b/2-2+z,        (16)

with all new variables nonnegative. These parameterizations cover real
`r,N`, so they prove the spectral theorem as well as the actual line-graph
case.

Here are compact exact rational functions defining the certificate. Set

    q=b+1,     V=uv+b^2-1,      e=v+q,
    C=u(v+b)-q, R0=eC+V,       Z0=XVue,
    S0=X+u-1,
    alpha=Z0-bq ue-qXV,
    beta=XV(e-1)-bq e,
    B0=(2-b)X+b(u-1)=S0 eta,
    W=B0(XV C+b u beta)(e-2)+2Xv beta C.

Equations (3) give `a=(uv-q)/q`, `s=XV/(bq)`, and `d=ue/q`. Direct
substitution into the original scalars and (13) gives

    Hstar=Hn/Hd,     phi=Pn/Pd,

where

    Hd=q alpha S0(ue-2q) C W,

    Hn=q Z0 S0(ue-2q) C W
       +2q u^2 X e alpha C W
       +u e(uv-q) alpha(ue-2q)
          [S0 W-u B0^2 beta(e-2)],

    Pd=S0 Z0^2 R0(XV-bq),

    Pn=qX alpha[(XV+bue)R0-2bVue](XV-bq)
       +q(u-1)alpha X[bue(XV-bq)+XV(V-bq)]R0
       -Xu[bq u^2 e^3 C(XV-2bq)+q^2(XV-bue)^2 R0](XV-bq).

Define

    N0=Hd Pd-Hn Pn,       D0=Hd Pd.

Their unreduced expansions in `(r,T,v,b)` have respectively 26,213 and
26,080 nonzero terms. Specializing `b=1` gives respectively 1,549 and
1,586 terms. The highest `T` power is 20. After the corresponding
substitution in (16), clear denominators by multiplying by `2^20`.
The exact coefficient certificate is:

| Region | Polynomial | Nonzero coefficients | Smallest coefficient | Constant coefficient |
|---|---|---:|---:|---:|
| `b=1` | numerator | 6,615 | 8,388,608 | 277870742681599118742941859840 |
| `b=1` | denominator | 7,056 | 16,777,216 | 4406134467317718627299701555200 |
| `b>=2` | numerator | 123,304 | 4,194,304 | 2820039954078988195632537928099430400 |
| `b>=2` | denominator | 136,227 | 8,388,608 | 72098753181093648860948806106087424000 |

Every nonzero coefficient is strictly positive, and each constant is
positive. Thus both numerator and denominator are strictly positive on
the entire corresponding orthant. Consequently

    1-Hstar phi=N0/D0>0,

contradicting (15). This proves (1) for every positive integer `b`. QED.

### Reproduction and identity checks

Run `python3 cone_linegraph_cross_density63.py`. It constructs the displayed
integer polynomials, specializes the `b=1` branch, performs both substitutions
by exact Horner evaluation and binomial expansion, and checks every
coefficient. It does not load a precomputed coefficient list, use numerical
optimization, enumerate graph profiles, or require a symbolic algebra
package. Four six-bit exponent fields encode monomials, and each polynomial
multiplication checks actual maximum exponents to prevent a carry between
fields. This is exact sparse polynomial arithmetic, with no truncation.

The optional `cone_linegraph_cross_density_symbolic63.py` reconstructs all
conductances and Green scalars directly from the original definitions over
`Q(X,u,v,b)`, then checks `Hstar*Hd-Hn=0` and `phi*Pd-Pn=0` identically with
SymPy. The standard-library program's finite exact rational probes are
additional diagnostics; they are not substituted for these identities or
for the all-order coefficient proof.

Within this invocation another team worker inspected both trace-Cauchy
applications and their matrix directions. That is a same-run adversarial
check, not acceptance by a distinct persistent agent. The theorem remains
author-level until separately reviewed under the project protocol.

## 4. Consequences and the exact remaining small window

For an actual simple `r`-regular underlying graph, `r<=N-1`. The proved
strict inequality `N<7b` and integrality give `N<=7b-1`. Therefore

    X=Nr/2 <=N(N-1)/2 <=(7b-1)(7b-2)/2,

which proves (2). A convenient weaker radical consequence is

    b>[1+sqrt(1+8X)]/14.

For `b=1`, the only underlying orders not excluded here are `N<=6`, hence
`X<=15`. With `r>=3`, regularity and the handshake condition leave the
parameter pairs

    (N,r)=(4,3),(5,4),(6,3),(6,4),(6,5).

The degree-three underlying cases correspond to `f=4`; the inherited
quartic `b=1` exclusion is a separate available theorem. The other three
underlying graphs are forced by their degrees: `K5`, `K6` minus a perfect
matching, and `K6`, respectively. The present theorem does not assert
these three remaining families impossible at all opposite degrees. Its
new trace inequality alone becomes compatible with sufficiently large
opposite degrees there, so closing them requires an additional argument.
No finite opposite-degree scan is hidden in the result.

**Subsequent result:** the [complete cross-degree-one companion](q1-cone-linegraph-b1-complete-agent63.md)
excludes all three remaining families at every opposite order by exact
fixed-topology augmented-pole certificates. Combined with this density theorem
and the inherited quartic and cycle exclusions, it closes the entire regular
line-graph `b=1` branch at author level.

The earlier [all-cross-degree theorem](q1-cone-linegraph-cross-degree-agent63.md)
proves `v+3b>3X/(f+2)` in this spectral class and supplies a stronger
residue-dependent gate for actual line graphs. Those statements remain
valid. The present density theorem is stronger in its fixed-`b` order
consequence: large chosen regular line graphs are impossible at any
opposite order. The earlier lattice refinement can still constrain the
small remaining window.

These restrictions leave complements with least eigenvalue below `-2`,
the bounded regular line-graph window at each `b`, and unrestricted
multiple-degree cones open. They are structural advances toward rigidity,
not a claim of full rigidity or a change to the original solved count.
