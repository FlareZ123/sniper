# Complete quintic line-graph exclusions at cross degrees two and three

Agent 63 research team, 14 December 2026. Author-level complete restricted
theorem; independent persistent acceptance remains pending. This result
uses the new semiregular residue theorem and is separate from the
regular-underlying-graph `b=2,3` results, whose line-graph degrees are even.

## 1. Statement and finite chosen-order reduction

**Theorem.** A noncomplete locally uniform two-degree cone has no chosen
class complement that is a quintic line graph of a finite simple graph
when the opposite-to-chosen cross-base degree is `b=2` or `b=3`.
There is no restriction on the chosen class's full-degree orientation,
the opposite order, or either full degree.

Use `u=X-6`, `q=b+1`, `p=a+1`,

    Y=X(p-1)/b, v0=pq/u, d=p+u, e=v0+q.

The [line-graph density theorem](q1-cone-linegraph-cross-density-agent63.md)
applies to every regular complement whose smallest adjacency eigenvalue
is at least `-2`. For `f=5`, it gives the strict inequality

    4X<49b.                                        (1)

The unsigned incidence identity proves the spectral premise for every
simple underlying line graph. As explained in the
[lower-degree quintic line-graph theorem](q1-cone-quintic-linegraph-complete-agent63.md),
a connected quintic line graph with `u>0` arises from a connected
`(2,5)`- or `(3,4)`-semiregular bipartite graph. Its edge count is
respectively divisible by `10` or `12`. Intersecting these divisibility
conditions with (1) gives:

    b=2: X=10,12,20,24;
    b=3: X=10,12,20,24,30,36.

At `(X,b)=(10,3)`, `u=q=4` makes `d=e`, contrary to the two-degree
hypothesis. Thus exactly nine numerical settings remain. No graph
census is used, and the opposite profile parameter `p` is still
unbounded at this point.

## 2. Uniform residue loss, including the sole exceptional prime

The [semiregular residue theorem](q1-cone-linegraph-semiregular-residue-agent63.md)
excludes every symmetric supported leading Green residue over every
field unless the underlying graph is complete bipartite, its two
degrees agree in the field, and `x=2-r` in the field.

Every setting above therefore has zero local spectral loss at every
prime, except possibly `X=10`, whose underlying graph is `K_(2,5)`.
Its only possible exception is `ell=3,x=0 mod 3`. A uniform loss of
one suffices at that prime, as the following integral inverse proves.

For two disjoint local cliques of sizes `r-1,s-1`, write

    (x-1)a_i+L=B_i, (x-1)b_j+M=C_j,
    L=sum a_i, M=sum b_j, k=L+M.

Summing both halves gives the integral identity

    (r-s)L=sum B_i+sum C_j-(x+s-2)k.                (2)

Consequently each coordinate is recovered with a common integral
denominator

    (r-s)(x-1).                                    (3)

For `r=2,s=5`, at the only exceptional residue `x=0 mod 3`, the
valuation of (3) is exactly one. At the other residues in characteristic
three, the global theorem supplies zero loss even if `x-1` is highly
divisible by three. The nonintegral-`x` branch is controlled by the
scalar diagonal and also has zero loss. Therefore the conservative
loss bound

    B*=1 if X=10 and ell=3, and B*=0 otherwise      (4)

is valid uniformly over all possible scalar values and underlying
graphs in the nine settings.

## 3. Exact scalar caps and complete exhaustion

The checker constructs the reduced opposite-spoke denominator `J(p)`
and verifies integer Bezout identities against the nine scalar
polynomials

    num(Go), den(c), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W).

For a prime `ell`, write the nine constant valuations in that order as
`g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*`, and let
`R=max(c_*,o)`, `K=max(u_d,d_d,q_d)`. The pole-transfer argument bounds
`nu_ell(J(p))` by

    max(g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*,
        g+R, g+2c_*+i_n+B*,
        g+floor([w_*+max(R,2c_*+K+B*)]/2)).          (5)

This is the same exact cap used in the lower-degree quintic line-graph
proof, with the sole additional constant loss (4). All nonresonances
and integer Bezout identities are checked symbolically. All integer
factorizations are proved by trial division; the largest prime used
is `1049`.

The complete finite results are:

| `b` | `X` | `J(p)` | Divisors in cap | Feasible `p` |
|---:|---:|---|---:|---|
| 2 | 10 | `15p^2+52p+28` | 11,088 | 16, 344, 872 |
| 2 | 12 | `6p^2+29p+18` | 1,344 | 2, 14 |
| 2 | 20 | `30p^2+307p+238` | 1,520,640 | 126, 238, 5726 |
| 2 | 24 | `12p^2+155p+126` | 107,520 | 6, 18, 1110 |
| 3 | 12 | `4p^2+25p+30` | 1,440 | 6, 78, 90 |
| 3 | 20 | `20p^2+247p+378` | 98,280 | 7, 154 |
| 3 | 24 | `8p^2+123p+198` | 37,296 | 18, 25902 |
| 3 | 30 | `10p^2+199p+336` | 411,264 | 6, 36, 42, 96, 168, 498, 768, 840, 1296, 4272, 6096 |
| 3 | 36 | `12p^2+293p+510` | 282,240 | 75 |

Exactly `2,471,112` divisors are exhausted. For each divisor, an integer
square-root test solves the quadratic equation `J(p)=divisor` exactly.
The original degree equations, integrality, size constraints, and
handshake parity then leave exactly thirty feasible profiles. This is
an exhaustive arithmetic bound, not a search up to a chosen value of
`p`, `Y`, or a full degree.

## 4. All thirty final pole gates

For each feasible profile the checker computes the original rational
scalars and verifies

    z=nu(Go)<r0=min(nu(bc+v0co),nu(co)),
    2gamma-z>C,
    -2z+min(r0,2gamma+mu-B)>nu(W),                  (6)

where `gamma=nu(c)`, `mu=min(nu(U),nu(D),nu(Q))`. For integral `x`,
`C=nu(ci)+B`; for nonintegral `x`, `C=nu(Lambda)` and `B=0`.
The actual loss `B` is one only at the exceptional `K_(2,5)` residue
in characteristic three and otherwise zero.

Every one of the thirty profiles is excluded by (6). No supplemental
real inequality or unclassified residual case is needed. The exact
prime used for each profile is:

| `X,b` | `p : exclusion prime` |
|---|---|
| 10, 2 | `16:5, 344:11, 872:3` |
| 12, 2 | `2:5, 14:2` |
| 20, 2 | `126:2, 238:7, 5726:2` |
| 24, 2 | `6:31, 18:3, 1110:2` |
| 12, 3 | `6:3, 78:17, 90:5` |
| 20, 3 | `7:7, 154:7` |
| 24, 3 | `18:139, 25902:2` |
| 30, 3 | `6:3, 36:11, 42:7, 96:5, 168:3, 498:11, 768:73, 840:7, 1296:2, 4272:2, 6096:2` |
| 36, 3 | `75:857` |

All final gates have actual loss zero. At `X=10,b=2,p=872`, the gate
uses prime three, but `x=2926861161281/3336095293` is a unit there,
so it is outside the exceptional residue. The exact ledger gives
`z=-3,r0=2,gamma=2,nu(ci)=nu(Lambda)=1,mu=-4`; the forced lower
bound is `6`, whereas `nu(W)=-4`. The several characteristic-two
gates are justified by the all-field semiregular theorem.

## 5. Reproduction and scope

Run from the dossier simulation directory:

    python3 cone_quintic_linegraph_small_b63.py --output cone-quintic-linegraph-small-b63-output.json

The checker imports the exact scalar definitions from
`cone_small_complement73.py` and the elementary trial-factor routine
from `cone_quintic_linegraph63.py`. The output records all nine Bezout
constants per setting, complete prime-exponent caps, every surviving
integral `p`, all thirty feasible profiles, and every strict valuation
gate. Its final assertions require all settings to be complete, all
thirty profiles excluded, and the exact total divisor count above.

Together with the separate lower-full-degree theorem, this excludes
all lower-full-degree quintic line-graph profiles and all quintic
line-graph profiles at cross degrees two and three. Higher-full-degree
quintic line-graph profiles at larger cross degrees remain outside
these two theorems. The separate semiregular `b=1` theorem may be
combined with this result without changing its proof.
