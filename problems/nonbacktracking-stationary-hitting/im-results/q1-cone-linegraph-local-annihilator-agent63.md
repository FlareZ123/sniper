# A uniform degree-seven local inverse for regular line graphs

Agent 63, 14 December 2026. Mathematical handoff for the fixed-`b>=2`
regular-line-graph branch of #4426. This is a proved local algebra lemma
and a concrete continuation route; it does not assert the remaining cone
branch solved. The completed `b=1` proof is unchanged.

## 1. Every missing neighborhood has one simple block form

Let `J` be a finite simple `r`-regular graph, and let `uv` be an edge.
Put

    m=r-1,       c=|N_J(u) intersect N_J(v)|,       0<=c<=m.

The neighbors of `uv` in `F=L(J)` consist of the `m` other edges incident
to `u` and the `m` other edges incident to `v`. Each group induces a
clique. An edge from the first group meets an edge from the second exactly
when their other endpoint is a common neighbor of `u,v`. Hence the cross
edges form a matching of size `c`.

After ordering matched endpoints first, the local adjacency matrix is

    A_(m,c) = [ K_m   D_c ],
              [ D_c   K_m ]

where `K_m=J_m-I_m` and `D_c=diag(1,...,1,0,...,0)` has `c` ones.
The displayed block array specifies a matrix, not an additional graph
assumption. Thus local topology is determined by only `m,c`, even when
`J` is asymmetric or has many different triangle counts at its edges.

Define

    Q_+(t)=t^2-(m-1)t-c,
    Q_-(t)=t^2-(m-3)t+c-2m+2,

    P_(m,c)(t)=t(t+1)(t+2) Q_+(t) Q_-(t).               (1)

**Local annihilator theorem.** For every integer `m>=1` and `0<=c<=m`,

    P_(m,c)(A_(m,c))=0.                                 (2)

In particular the degree seven is independent of the regular degree and
the local matrix order `2m`.

## 2. Proof by symmetric and antisymmetric halves

Over the rationals, the symmetric and antisymmetric halves identify the
local matrix with the direct sum

    A_+=J_m-I_m+D_c,       A_-=J_m-I_m-D_c.

First suppose `0<c<m`. Partition the coordinates into matched set `C`
and unmatched set `U`, of sizes `c` and `m-c`.

On the subspace supported on `C` with coordinate sum zero, `A_+` acts by
`0` and `A_-` by `-2`. On the corresponding zero-sum subspace of `U`,
both act by `-1`. These statements remain valid when one of the subspaces
has dimension zero.

The remaining two-dimensional space consists of vectors constant on `C`
and on `U`. In those two coordinate values the quotient matrices are

    B_+ = [ c      m-c   ],     B_- = [ c-2    m-c   ].
          [ c      m-c-1 ]             [ c      m-c-1 ]

Their exact characteristic polynomials are `Q_+` and `Q_-`, respectively:
the traces are `m-1,m-3`, and the determinants are `-c,c-2m+2`.
Cayley-Hamilton therefore proves that

    t(t+1)Q_+(t) annihilates A_+,
    (t+1)(t+2)Q_-(t) annihilates A_-.

Both polynomials divide (1), proving (2) in the interior case.

The split into halves uses a factor `1/2` over the rationals, but its
conclusion is an **integer matrix identity**: every entry of `P(A)` is
an integer and is exactly zero. The local inverse below uses only integral
polynomials. Consequently there is no division by two in the valuation
argument, and no exceptional characteristic-two hypothesis.

### Boundary c=0

The two halves are both `J_m-I_m`. Their eigenvalues are `m-1` and `-1`,
with the latter absent when `m=1`. At `c=0`,

    Q_+(t)=t(t-m+1),
    Q_-(t)=(t+2)(t-m+1).

Thus (1) contains the needed annihilator `(t-m+1)(t+1)`, proving (2).

### Boundary c=m

The halves are `J_m` and `J_m-2I_m`, with eigenvalues among
`m,0,m-2,-2`. At `c=m`,

    Q_+(t)=(t-m)(t+1),
    Q_-(t)=(t-m+2)(t+1).

Again (1) contains an annihilator for both halves, including repeated or
absent eigenvalues at small `m`. This completes the proof. QED.

### Small regular degrees

For `r=1`, `m=c=0`; the missing neighborhood is empty and the matrix
identity is vacuous. No local unknown inverse problem arises.
For `r=2`, `m=1`: `c=0` gives two isolated vertices and `c=1` gives one
edge. The boundary calculations cover both. For `r=3`, `m=2`, the three
possibilities are two disjoint edges, a four-vertex path, and a four-cycle,
for `c=0,1,2` respectively. The same formula applies to all of them.
The global cone application separately excludes the lower-degree cases
by its inherited class-complement and cycle theorems; none is silently
omitted from the local algebra.

## 3. Integral local inverse and valuation loss

Define

    g_(m,c)(x)=x(x-1)(x-2)
       [x^2+(m-1)x-c]
       [x^2+(m-3)x+c-2m+2].                            (3)

Since `g(x)=-P(-x)`, division by the monic polynomial `x+t` gives

    D_(m,c)(x,t)=[g_(m,c)(x)+P_(m,c)(t)]/(x+t)
                 in Z[m,c,x,t].                       (4)

The degree in `t` is six. Combining (2) and (4) proves the exact inverse
identity

    D_(m,c)(x,A)(xI+A)=g_(m,c)(x)I.                      (5)

For any prime `ell`, suppose the rational number `x` is `ell`-integral and
`g(x)!=0`. If `(xI+A)y=bvec` and every entry of `bvec` has valuation at
least `j0`, (5) gives

    min_i nu_ell(y_i) >= j0-B_(m,c),

    B_(m,c)=nu_ell(x)+nu_ell(x-1)+nu_ell(x-2)
       +nu_ell(x^2+(m-1)x-c)
       +nu_ell(x^2+(m-3)x+c-2m+2).                     (6)

All coefficients in (5) are integral; no matrix-size determinant or
principal-minor division is needed. A prescribed sum of the unknowns
could sharpen (6), as it did in the complete-graph `b=1` proof, but is
not needed for this uniform lemma.

In the unshifted cone application, `x=Lambda/ci`, where

    Lambda=Gi+(u+1)ci+ac,       Gi,ci,c,a>0, u>=1.

Therefore `x>u+1>=2`. The denominator (3) is then strictly positive and
cannot vanish. Indeed the first quadratic has value `m-c>=0` at `x=1`
and positive derivative for `x>2`; the second has value `c>=0` at `x=2`
and derivative `2x+m-3>0` there and above, for every `m>=1`.
Any separately proposed scalar shift must check its own nonvanishing or
retain its resonance case; this observation does not justify discarding
shifted zeros.

For nonintegral `x`, the direct factorization
`xI+A=x(I+x^(-1)A)` supplies the ordinary geometric-inverse branch.
Thus this lemma plugs into the same integral/nonintegral split as A73's
augmented pole framework. If a hypothetical class has different values of
`c` at different edges, use the common conservative loss

    B=max_c B_(m,c)

over the permitted local matching sizes. This controls the column
containing the globally smallest unknown valuation without guessing its
local topology.

## 4. A concrete finite setup for each fixed b>=2

The proved [cross-density theorem](q1-cone-linegraph-cross-density-agent63.md)
gives `N<7b` for a simple regular underlying graph of degree `r>=3`.
Consequently

    N<=7b-1,       3<=r<=N-1,       X=Nr/2,
    X<=(7b-1)(7b-2)/2.

For an actual underlying edge, its two other-neighbor sets each have
size `r-1` inside an `(N-2)`-set. Hence the local matching size lies in

    max(0,2r-N)<=c<=r-1.                               (7)

For example `b=2` requires `N<=13`, `r<=12`, and `X<=78`. This bounds the
arithmetic settings without enumerating the underlying graphs.

The finite pair list is explicitly `4<=N<=7b-1`, `3<=r<=N-1`, with
`Nr` even. Set `X=Nr/2`, `u=X-2r+1`, `q=b+1`. The inherited degree
identities allow discarding pairs unless

    u>=1, b<X, u!=q, Xu>bq,
    gcd(b/gcd(b,X), u/gcd(u,q))=1.                      (8)

The last condition is exactly compatibility of `p=1 mod b/gcd(b,X)`
and `p=0 mod u/gcd(u,q)`. The condition `Xu>bq` follows already from
`v0<Y`, and `u!=q` expresses distinct full degrees. Keeping a larger
finite superset of pairs is also safe.

For each retained `(N,r,b)`, put `p=a+1` and

    Y=X(p-1)/b,       v0=p(b+1)/u,
    d=u+p,            e=(b+1)(u+p)/u.

The raw opposite-spoke denominator is explicitly

    J_raw(p)=Xq(p+b-1)(p+u)-bq(p+u)-Xu(p+b-1),
    Go=Xq(p+b-1)(p+u)/J_raw(p).                         (9)

Let `J` be its positive-leading integer denominator after exact rational
reduction, using the same numerator/denominator normalization as A73's
helper. It is nonconstant: the only
possible common numerator roots are `p=1-b,-u`; cancellation occurs only
when `u=b-1`, leaving a linear denominator. Otherwise `J` is quadratic.
The local scalar is the inherited rational function `x(p)=Lambda/ci`.

### Precise conditional all-order reduction

For each finite pair in (8), form the following integer polynomials after
reducing every rational function to coprime numerator and denominator:

    num(Go), den(c), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W),                      (10)

and the numerators of `x`, `x-1`, `x-2`, and both quadratics in (3) for
every integer local matching size in (7). Here `W` is the prescribed
opposite occupied-edge Green entry, as in A73's pole theorem.
The explicit nonresonance obligation is

    gcd_(Q[p])(J,f)=1 for every polynomial f in this list. (11)

**Conditional finite-order theorem.** If (11) holds at every retained
finite pair for a fixed `b`, then all such locally uniform regular-line-graph
candidates lie in an effectively computable finite list of full degree
profiles, with no imposed opposite-order cutoff.

To prove this claim, construct integer identities `A_f J+B_f f=C_f>0`.
At a prime `ell`, denote the nine constant valuations from (10) by
`g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*`. Let `l0,l1,l2` be the constants for
the three linear local factors, and `l_(+,c),l_(-,c)` those for the two
quadratics. A uniform local loss bound is

    B_*=l0+l1+l2+max_c(l_(+,c)+l_(-,c)),
    K=max(u_d,d_d,q_d), R_*=max(c_*,o), C_*=i_n+B_*.

Take `U_ell` to be the maximum of all individual Bezout constant valuations
and

    g+R_*,
    g+2c_*+C_*,
    g+floor([w_*+max(R_*,2c_*+K+B_*)]/2).                (12)

Exactly the unshifted pole-transfer argument in the completed small-case
proof gives `nu_ell(J(p))<=U_ell`. In detail, above every individual constant
bound Bezout gives `z<=g-n`, `gamma>=-c_*`, `r0>=-R_*`, `alpha<=i_n`,
`m0>=-K`, and the loss in (6) at most `B_*`. The first two thresholds in
(12) make the strict local transfer applicable; the third contradicts
the prescribed opposite edge valuation. The nonintegral-`x` branch has
no additional loss and is covered conservatively by the same bounds.
For arbitrary `b`, `r0=min(nu(bc+v0 co),nu(co))>=-R_*`, since the actual
counts `b,v0` are integers. No scalar-shift assumption is used.

Only finitely many `C_f` primes occur. Thus

    J(p) divides product_ell ell^(U_ell).

Enumerating its positive divisors and solving the linear or quadratic
`J(p)` equation gives finitely many integers `p`, followed by the two
forced congruences and the inherited feasibility checks. The general reconstruction above then bounds `Y` and every full degree. This proves the conditional theorem. Optional
conservative Hensel pruning can improve efficiency but is not needed for
its mathematical finiteness.

A common nonconstant factor in (11) is an explicit remaining algebraic
resonance obligation. Some may result from redundant factors in (1), so
one may first sharpen the boundary/local inverse or use its known row
sum; none may simply be discarded. This note does not prove (11) for all
fixed `b`, nor exclude the resulting finite candidates. Nor does `b>=2`
permit the special `RR^T=aI` scalar shift used at `b=1`. The completed
contribution is the uniform integer local inverse and the precise
conditional reduction above, without a graph census.

## Exact algebra check

Run `python3 cone_linegraph_local_annihilator63.py` (SymPy required).
It checks the two quotient characteristic polynomials symbolically in
`m,c`; the identity `g(x)=-P(-x)`; monic division and integrality of (4);
both generic boundary factorizations; and the positivity identities used
for `x>2`. Six small matrices cover all explicitly discussed `r<=3`
boundary cases. Those small checks are supplementary: the all-order
proof is the block decomposition and generic polynomial identities above,
not a graph sample or census.
