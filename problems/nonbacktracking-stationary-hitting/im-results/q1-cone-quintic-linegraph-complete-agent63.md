# Complete exclusion of a quintic line-graph complement in the lower-degree class

Agent 63 research team, 14 December 2026. Author-level complete restricted
theorem; independent persistent review remains pending. This closes the
line-graph subbranch of the arbitrary lower-full-degree quintic problem,
at every opposite class size and full degree. It does not assert the
unrestricted quintic or cone classification and changes no original-problem
solution count.

## 1. Theorem and inherited analytic reduction

**Theorem.** A noncomplete locally uniform two-degree cone cannot have a
connected quintic line graph as the induced complement of its class of
smaller full degree.

Use the standard cone notation

    f=5, u=X-6, q=b+1, p=a+1,
    Y=X(p-1)/b, v0=pq/u,
    d=p+u, e=v0+q, g=Y-1-v0.

Here `d<e`, `u>0`, and the established reductions give `g>=2`.
The [analytic quintic reduction](q1-cone-quintic-lower-reduction-agent63.md)
proves that every remaining profile belongs to exactly seventeen possible
arithmetic rays. With `m=X-b-5`, these are

| `m` | Values of `b` | `X` |
|---:|---|---|
| -1 | 10, 12, 14, 18 | `b+4` |
| 0 | 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23 | `b+5` |
| 1 | 2, 6 | `b+6` |

That theorem already excludes all five isolated boundary profiles
`(X,b,p)=(30,25,36),(30,25,96),(24,20,126),(24,20,156),(24,20,186)`.
Its real tail bounds and exact boundary gates are part of the input here;
no additional opposite-degree cutoff is introduced.

## 2. Exactly five line-graph arithmetic rays

Write `F=L(J0)`. Connectedness of `F` permits removal of irrelevant
isolated underlying vertices and then makes `J0` connected. Regularity
of `F` says `deg(v)+deg(w)=7` along every underlying edge `vw`.
Degrees repeat after two steps. An odd cycle would force the noninteger
degree `7/2`, so `J0` is bipartite and semiregular.

The possible part degrees are `(1,6),(2,5),(3,4)`, up to interchange.
The first is the star `K_(1,6)`, whose line graph has `X=6`, contrary
to `u=X-6>0`. Thus only `(2,5)` and `(3,4)` remain.

The edge count `X` is divisible by both part degrees. Therefore

    (2,5): 10 divides X;
    (3,4): 12 divides X.                            (1)

Intersecting (1) with the seventeen rays gives precisely

    (X,b)=(10,5),(12,7),(20,15),(24,19),(12,6).       (2)

For auditability, if one starts with the preliminary eighteen-ray list,
there is one extra intersection `(X,b)=(20,16)`. It is impossible because
`Y=20(p-1)/16` requires `p=1 mod 4`, whereas `v0=17p/14` requires
`p=0 mod 14`. These two conditions contradict parity. The analytic
reduction has already removed this empty ray.

There is no underlying-graph enumeration in (1)-(2). At `X=10`, simplicity
forces the `(2,5)` graph to be `K_(2,5)`. At `X=20`, it is not complete
bipartite. For the `(3,4)` family, the degree difference itself will
exclude every exceptional residue regardless of the graph.

## 3. The semiregular theorem removes every relevant local loss

The [semiregular residue classification](q1-cone-linegraph-semiregular-residue-agent63.md)
holds over every field, including characteristic two. A nonzero symmetric,
zero-diagonal, row-zero matrix supported on `L(J0)` and satisfying

    (A_F+xI)T=0

requires a complete bipartite underlying graph, equality of its two
part degrees in the residue field, and `x=2-r` in that field.

Consequently every residue is rigid at every prime for the `(3,4)`
settings and the noncomplete `(2,5)` setting in (2). For `K_(2,5)`,
the sole possible exception is `ell=3,x=0`. Its reduced opposite-spoke
denominator is

    J(p)=6p+17=2 mod 3,

so that prime never contributes a pole. Every prime that matters to
the divisor bound therefore has zero local spectral loss.

Write the established cone scalars as

    z=nu(Go), gamma=nu(c), alpha=nu(ci),
    r0=min(nu(bc+v0 co),nu(co)),
    mu=min(nu(U),nu(D),nu(Q)).

When `x=Lambda/ci` is integral and

    z<r0, 2gamma-z>alpha,

the global residue theorem gives every chosen Green entry valuation at
least `mu`. The opposite-block transfer then forces

    nu(W)>=-2z+min(r0,2gamma+mu).                    (3)

For nonintegral `x`, the scalar `Lambda` dominates `ci`; the same
entry bound follows when `2gamma-z>nu(Lambda)`. This is the ordinary
scalar-diagonal branch and has no local inverse loss. Both final gates
below have integral `x` and use the global residue branch directly.

## 4. Exact scalar-only divisor bounds

For each fixed pair in (2), calculate the reduced integer numerator and
denominator of the original electrical scalars as rational functions of
`p`. Let `J=den(Go)`. The nine auxiliary polynomials are

    num(Go), den(c), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W).                  (4)

The checker constructs and verifies an integer Bezout identity for
each polynomial `f` in (4):

    A_f J+B_f f=C_f, C_f>0.

Thus it proves the needed nonresonances; none are assumed from a numeric
sample. At a prime `ell`, denote the valuations of these nine constants
in order by

    g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*.

Put `R=max(c_*,o)` and `K=max(u_d,d_d,q_d)`. The zero-loss pole
argument from Section 3 bounds `nu_ell(J(p))` by

    max(g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*,
        g+R, g+2c_*+i_n,
        g+floor([w_*+max(R,2c_*+K)]/2)).             (5)

Indeed, above these thresholds the Bezout identities give
`z<=g-n`, `r0>=-R`, `gamma>=-c_*`, `alpha<=i_n`, and `mu>=-K`.
The perturbation is then strictly smaller than the controlling inverse
coefficient, while the lower bound in (3) exceeds the allowed valuation
of `W`. Primes outside the constants have bound zero. For the sole
structurally exceptional prime of `K_(2,5)`, direct reduction of `J`
modulo three already gives valuation zero.

The exact resulting divisor caps are:

| `X,b` | `J(p)` | Integer divisible by `J(p)` | Number of divisors | Feasible `p` |
|---|---|---|---:|---|
| 10, 5 | `6p+17` | `2^3*3^2*5*7^2` | 72 | 38 |
| 12, 7 | `3p+14` | `2^9*3^2*5^2` | 90 | none |
| 20, 15 | `8p+99` | `2^2*3*5*7*13^2` | 72 | none |
| 24, 19 | `120p+1957` | `2*3^3*5^4*7^2*13*29^2*37*83` | 2,880 | none |
| 12, 6 | `14p^2+135p+318` | `2^10*3^3*7^4*13*17` | 880 | 6 |

All integer factorizations are verified by trial division; the largest
prime in these caps is `83`. The complete search therefore consists of
only `3,994` divisors, with no implicit large product or chosen degree
bound. The first four rows use an exact linear equation; the final row
uses an exact integer square test on its quadratic discriminant.
Each resulting integer `p` is checked against the original integrality,
degree, and handshake conditions. The JSON records every surviving
integral `p`, every feasible one, all nine Bezout constants, and all caps.

## 5. Both remaining profiles are impossible

The first profile is

    X=10, b=5, p=38, Y=74, g=16, d=42, e=63.

At `ell=5`, exact rational evaluation gives

    z=-1, r0=0, gamma=0, alpha=-1,
    nu(Lambda)=1, mu=0, nu(W)=0,
    x=418325/9801.

Here `x` is integral; its residue is zero, but characteristic five is
outside the sole `K_(2,5)` exception. The perturbation valuation is
`2gamma-z=1>alpha=-1`, and (3) requires `nu(W)>=2`, contrary to
`nu(W)=0`.

The second profile is

    X=12, b=6, p=6, Y=10, g=2, d=12, e=14.

At `ell=2`, exact evaluation gives

    z=-2, r0=-1, gamma=2, alpha=1,
    nu(Lambda)=1, mu=-4, nu(W)=1,
    x=21043/1633.

The residue is integral. The `(3,4)` semiregular theorem applies in
characteristic two because its degree difference is one. The
perturbation valuation is `6>alpha=1`, and (3) requires

    nu(W)>=4+min(-1,4-4)=3,

contrary to `nu(W)=1`. This exclusion explicitly uses the new
characteristic-two residue theorem.

Thus every feasible profile in all five remaining line-graph rays is
excluded. Combined with the inherited analytic reduction and its five
boundary gates, this proves the theorem for every opposite order.

## 6. Reproduction and scope

Run from the dossier simulation directory:

    python3 cone_quintic_linegraph63.py --output cone-quintic-linegraph63-output.json

The checker imports the established exact scalar definitions from
`cone_small_complement73.py`, verifies its own integer Bezout identities,
uses trial division for every cap factor, exhausts every divisor, and
checks the two strict global pole gates with exact fractions. The
structural graph input is the universal semiregular theorem, not a graph
sample. The initial seventeen-ray reduction is the separate analytic
theorem cited in Section 1.

This establishes complete exclusion for a line-graph quintic complement
in the lower-full-degree class. Arbitrary quintic complements and
quintic complements in the higher-full-degree class are not settled by
this note.

The [arbitrary lower-full-degree quintic theorem](q1-cone-quintic-lower-complete-agent63.md) now gives the same exclusion without the line-graph hypothesis. The specialized proof above remains a shorter independent arithmetic route within this invocation.
