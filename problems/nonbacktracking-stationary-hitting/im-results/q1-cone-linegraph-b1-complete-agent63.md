# Complete cross-degree-one obstruction for regular line-graph class complements

Agent 63, 14 December 2026. Author-level all-order companion for #4426;
independent persistent mathematical review remains pending.

## Theorem and exact scope

In a noncomplete locally uniform two-degree cone, an induced degree-class
complement cannot be the line graph of a simple regular graph when the
opposite-to-chosen cross-base degree is `b=1`.

The preceding [cross-density theorem](q1-cone-linegraph-cross-density-agent63.md)
proves `N<7b` for a regular underlying graph on `N` vertices and degree at
least three. At `b=1`, therefore, only `N<=6` remains. The inherited
quartic-class-complement theorem eliminates underlying degree three.
Elementary regularity then leaves exactly

    J=K5,      J=K6 minus a perfect matching,      J=K6.

This note eliminates all three at every opposite order. It constructs new
local polynomial inverse identities for their missing neighborhoods and
applies the inherited exact diagonal-pole/divisor framework. There are nine
arithmetically feasible values of `p=a+1` in the resulting exhaustive
certificate; all nine are excluded by explicit prime-valuation gates.
There is no chosen upper bound on `p`, the opposite order, or any degree.

The proof is analytic plus exact integer/rational certificates. It is not
fully Lean-formalized, does not settle unrestricted cone rigidity, does not
add an original-problem solution, and does not change the separate original
question source/priority gate. Its contribution is a complete unbounded
structural branch, beyond a finite sample of graphs.

## 1. Inherited inputs and the three fixed cases

The equitable two-class and Green-block formulas are those of
[A123's class-connectedness theorem](q1-cone-class-connected-agent123.md),
blob `dae55f097870ca210cffe4b283791f15c569aa51`. A123 has a separate A100
acceptance. The finite-step valuation framework is [A73's augmented local
pole theorem](q1-cone-small-complement-agent73.md), blob
`db4e07e9c1e8b0cc54d28043fad480bbc4736783`, Sections 3-4, and its general
cross-degree-one scalar shift in [the quartic theorem](q1-cone-quartic-b1-agent73.md),
blob `4a4daa929748e9ec51e3810b3027e78d445223ca`, Section 2.
The latter theorem excludes every 4-regular chosen complement at `b=1`.
For underlying degree two, the chosen complement is a cycle, excluded by
[A17's all-order cycle theorem](q1-cone-cycle-divisor-agent17.md), blob
`bf8391f1013480eee1e30651bc97496d5ede059d`. Lower underlying degrees are
incompatible with the inherited connected class-complement degree at least
two. These inherited statements are used in their stated scopes.

For underlying degree `r>=3`, the preceding density theorem gives `N<=6`.
Since the underlying graph is simple, `r<=N-1`, and `Nr` is even. The only
pairs are `(N,r)=(4,3),(5,4),(6,3),(6,4),(6,5)`. The degree-three cases have
chosen complement degree `f=4` and are already excluded. The other three
have the following exact parameters:

| Underlying graph | Chosen order `X` | Complement degree `f` | Internal base degree `u=X-1-f` |
|---|---:|---:|---:|
| `K5` | 10 | 6 | 3 |
| `K6` minus a perfect matching | 12 | 6 | 5 |
| `K6` | 15 | 8 | 6 |

Let `p=a+1`, where `a` is the chosen-to-opposite cross degree. Since `b=1`,
the entire unbounded parameter family is

    a=p-1,   Y=X(p-1),   v0=2p/u,
    d=u+p,   e=v0+2,    s=Xp,                           (1)

with integral `v0`. Thus `p` is divisible by `u/gcd(u,2)`, respectively
`3,5,3` in the table. All valid candidates also satisfy the inherited
simplicity, parity, distinct-degree, and complement-degree inequalities;
these are checked exactly in the arithmetic certificate.

For reference, the scalar definitions used in every subsequent gate are

    t=1/s, w=1/d, wo=1/e, h=X/s,
    eta=1/[h/w+(1-h)/wo],
    Gi=1/(1-t-w), Go=1/(1-t-wo),
    ci=1/(1-2w), co=1/(1-2wo), c=1/(1-w-wo),
    A0=(1-2t)t/(1+eta),
    U=A0+(w-t)^2,
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    Q=(1-t-w)[h+(1-h)w/(1-t)],
    W=A0+(wo-t)^2,
    Lambda=Gi+(u+1)ci+(p-1)c.

Here `W` is the prescribed opposite occupied-edge Green entry. It must not
be confused with a polynomial matrix below. The chosen precision block is
`B_i=Lambda I-ci J+ci A_F`.

## 2. New exact local polynomial inverses

Fix a chosen vertex `h` of the line graph and let `A` be the adjacency
matrix of its missing neighborhood `F[N_F(h)]`.

### 2.1 Underlying complete graphs K5 and K6

For `J=K_n`, the neighborhood graph is `K_(n-2) square K2`: two cliques of
size `n-2`, joined by a perfect matching. Its eigenvalues are
`n-2,n-4,0,-2`, with the first belonging to constants. Put

    h_n(t)=t(t-n+4)(t+2),
    g_n(x)=x(x+n-4)(x-2).

The exact matrix identity is

    h_n(A)=n J.                                        (2)

Indeed `h_n` vanishes on all nonconstant eigenspaces, and
`h_n(n-2)=2n(n-2)`, the constant eigenvalue of `nJ` on `2(n-2)` vertices.
The executable certificate also checks (2) with integer matrices for every
chosen vertex in both fixed line graphs.

Since `h_n(-x)=-g_n(x)`, the polynomial

    D_n(x,t)=[g_n(x)+h_n(t)]/(x+t)

has integer coefficients. Thus

    D_n(x,A)(xI+A)=g_n(x)I+nJ.                          (3)

For a local unknown vector `y` with known sum `k`, `(xI+A)y=bvec` therefore
implies

    g_n(x)y=D_n(x,A)bvec-nk1.                           (4)

At a prime where `x` is integral, every entry of `D_n(x,A)` is integral.
Consequently a common valuation bound on `bvec` and `k` loses at most

    B=nu(x)+nu(x+n-4)+nu(x-2).                          (5)

There is no division by the neighborhood order or by `n`; `n` multiplies
a known sum in (4). This removes the constant-vector factor that a full
local determinant would unnecessarily retain.

### 2.2 Underlying K6 minus a perfect matching

The missing neighborhood consists of two triangles joined by two matching
edges. Its polynomial is

    det(xI+A)=x(x-2)(x^2-2)(x^2+2x-2).                  (6)

For clarity, (6) is `det(xI+A)`, not the sign convention `det(xI-A)`.
Splitting into symmetric and antisymmetric vectors between the two
triangles gives eigenvalues `0,-2,1+sqrt(3),1-sqrt(3),sqrt(2),-sqrt(2)`,
which verifies (6). The checker verifies the exact characteristic identity
for all twelve chosen vertices.

The ordinary adjugate identity suffices here. For integral `x`, its entries
are integral polynomials, so the possible valuation loss is

    B=nu(x)+nu(x-2)+nu(x^2-2)+nu(x^2+2x-2).             (7)

No cancellation of the last quadratic is claimed or needed. Equivalently,
Cayley-Hamilton and the integer polynomial
`[g(x)-g(-t)]/(x+t)` give the same inverse identity, where `g` is (6).
The checker verifies this form as well.

## 3. Exact pole transfer and the scalar shift

Here the analytic argument is included to specify precisely how the new
local identities enter A73's framework. Fix a prime `ell`, with rational
valuation `nu(0)=+infinity`. Define

    z=nu(Go), r0=min(nu(c+v0 co),nu(co)),
    gamma=nu(c), alpha=nu(ci), lambda=nu(Lambda),
    m0=min(nu(U),nu(D),nu(Q)), e_star=2gamma-z.

If `z<r0`, the geometric inverse of the opposite precision block gives
`B_o^(-1)` entry valuations at least `-z`, and off-diagonal valuations at
least `r0-2z`. Thus the chosen Schur perturbation
`E=c^2 R B_o^(-1)R^T` has every entry of valuation at least `e_star`.

For a column of `P_i`, the unknown Green entries are precisely the
positions in `N_F(h)`. Their sum is `k=Q-D-uU`, of valuation at least `m0`.
The corresponding local rows of `(B_i-E)P_i=I` give

    (Lambda I+ci A)y=bvec,

with right-hand entry valuations at least

    min(alpha+m0,e_star+m0,e_star+j_min),                (8)

where `j_min` is the global smallest chosen inverse entry valuation.
Known diagonal, occupied-edge, and row-sum terms have the first bound;
the Schur perturbation gives the other two.

If `lambda<alpha` and `e_star>lambda`, factoring `Lambda` makes the local
coefficient matrix the identity plus a matrix of positive valuation. A
hypothetical entry below `m0` then has a uniquely lowest-valuation diagonal
term, contradicting (8). Hence every chosen inverse entry has valuation
at least `m0` in this branch.

Otherwise `lambda>=alpha`, so `x=Lambda/ci` is integral. Use (5) or (7)
for `B`. If

    e_star>alpha+B,

then dividing (8) by `ci` and applying the appropriate local identity gives

    j_min>=min(m0,e_star+j_min-alpha)-B.

If `j_min<m0-B`, both terms on the right would strictly exceed `j_min`,
a contradiction. Consequently every chosen inverse entry has valuation
at least

    j=m0-B.                                            (9)

The opposite Schur identity now gives the occupied-edge lower bound

    nu(W)>=-2z+min(r0,2gamma+j).                         (10)

The opposite internal degree `v0>0` guarantees such an edge. Strict failure
of (10) excludes the profile. No sign hypothesis on any unknown Green
entry appears in this argument.

For `b=1`, `RR^T=aI`. Extracting the leading opposite scalar inverse gives

    Lambda'=Lambda-a c^2/Go,
    e_star'=2gamma+r0-2z.                              (11)

The same local argument applies with `Lambda',e_star'`, while (10) is
unchanged. This is A73's scalar shift, used once in the final nine gates.
If a shifted local factor vanishes, its valuation is infinite and the
strict gate simply does not apply; no division by zero is used. In the
unshifted divisor reduction, `x=Lambda/ci>u+1`, so all local factors in
(5) and (7) are nonzero on the feasible real parameter range.

## 4. Certified finite divisor reduction with no upper bound on p

In all three cases

    Go=Xp(p+u)/J(p),
    J(p)=Xp^2+(Xu/2-1)p-u.

Explicitly these denominators are

    X=10:  J=10p^2+14p-3,
    X=12:  J=12p^2+29p-5,
    X=15:  J=15p^2+44p-6.                              (12)

Each is positive and strictly increasing for feasible `p>=2`.
For every fixed case construct integer Bezout identities between `J` and

    num(Go), den(c), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W),

and the numerators of each local factor in (5) or (7), in reduced rational
form. Every gcd is constant. The checker constructs integer polynomial
identities `A_f J+B_f f=C_f>0` and verifies them coefficient by coefficient.
Thus if `nu(J(p))>nu(C_f)`, then `nu(f(p))<=nu(C_f)`.

Here is the explicit finite cap rule. For one prime, denote the Bezout
constant valuations for the first nine polynomials by
`g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*`; let `B_*` be the sum of those for the
local factor numerators. Set

    K=max(u_d,d_d,q_d), R_*=max(c_*,o), C_*=i_n+B_*.

Every exponent `n=nu(J(p))` exceeding all individual constant valuations
and all three quantities

    g+R_*,
    g+2c_*+C_*,
    g+floor([w_*+max(R_*,2c_*+K+B_*)]/2)                 (13)

is impossible. Indeed the Bezout bounds give
`z<=g-n`, `gamma>=-c_*`, `r0>=-R_*`, `alpha<=i_n`, `m0>=-K`, and
`B<=B_*` whenever the integral-`x` branch is needed. The first two bounds
in (13) ensure the strict pole-transfer hypotheses, and the third makes
the lower side of (10) exceed `w_*>=nu(W)`. The `lambda<alpha` branch loses
no `B`, so the same conservative cap covers it. Outside the finite
Bezout support every bound vanishes, excluding every positive exponent.

Taking the maximum of the individual Bezout valuation bounds and the three
quantities in (13) gives the following raw divisor caps:

    X=10:
      2 * 3^13 * 5^8 * 7 * 13 * 43 * 59 * 181;

    X=12:
      2^15 * 3^9 * 5^13 * 19 * 43^2 * 71 * 937 * 1523
      * 2143 * 6113 * 29761 * 385571 * 11589551;

    X=15:
      2^10 * 3^19 * 5^7 * 17^3 * 19 * 29 * 109 * 163
      * 919 * 2311.                                    (14)

Every `J(p)` divides its corresponding cap. This is the reason the
subsequent finite enumeration covers all opposite orders.

A73's conservative Hensel pruning is reused with the new loss `B_*`.
It retains every possible exponent consistent with the forced congruence
`p=0 mod u/gcd(u,2)`. A root ball is discarded only when interval valuation
bounds already prove a strict pole contradiction for every descendant.
Unknown valuations and large singular lifts are retained. The new loss is
a sum of local-factor valuations, so upper interval bounds remain
monotone and the inherited pruning proof applies without modification.
The exact allowed exponents and all Bezout constants are recorded in the
structured output.

The surviving prime-power products are enumerated by the inherited exact
meet-in-the-middle bitset routine. Its modular square tests only remove
nonsquares. An exact integer square root of the discriminant of (12)
recovers every possible integer `p`, followed by the necessary feasibility
checks. There is no numerical root test and no guessed parameter cutoff.

| Fixed complement | Raw divisors | Pruned divisors | Integral feasible `p` |
|---|---:|---:|---|
| `L(K5)` | 8,064 | 640 | 3, 42 |
| `L(K6 minus a matching)` | 3,440,640 | 430,080 | 20, 145, 66,925 |
| `L(K6)` | 450,560 | 11,520 | 24, 39, 366, 5,379 |

For every factorization, the exact prime-power product is checked. Every
factor prime is then proved prime by trial division through its integer
square root, independently of the factor-discovery routine. The largest
factor is 11,589,551. No probable-prime assumption is used.

## 5. All nine parameters and their explicit contradictions

The full degree reconstruction from (1) is:

| `X` | `p` | `u` | `v0` | `a` | `Y` | `d` | `e` | Opposite complement `g=Y-1-v0` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 3 | 3 | 2 | 2 | 20 | 6 | 4 | 17 |
| 10 | 42 | 3 | 28 | 41 | 410 | 45 | 30 | 381 |
| 12 | 20 | 5 | 8 | 19 | 228 | 25 | 10 | 219 |
| 12 | 145 | 5 | 58 | 144 | 1,728 | 150 | 60 | 1,669 |
| 12 | 66,925 | 5 | 26,770 | 66,924 | 803,088 | 66,930 | 26,772 | 776,317 |
| 15 | 24 | 6 | 8 | 23 | 345 | 30 | 10 | 336 |
| 15 | 39 | 6 | 13 | 38 | 570 | 45 | 15 | 556 |
| 15 | 366 | 6 | 122 | 365 | 5,475 | 372 | 124 | 5,352 |
| 15 | 5,379 | 6 | 1,793 | 5,378 | 80,670 | 5,385 | 1,795 | 78,876 |

Eight are excluded by the local pole gates. In the table, `C=lambda` when
`lambda<alpha`, otherwise `C=alpha+B`; the starred perturbation is from
(11) only in the first row. The last column compares the lower bound in
(10) with the actual valuation of `W`.

| `X,p` | Prime | Gate | `z<r0` | Perturbation `>C` | Lower bound `>nu(W)` |
|---|---:|---|---|---|---|
| 10, 3 | 43 | shifted | `-1<0` | `2>1` | `1>0` |
| 10, 42 | 3 | ordinary | `-3<1` | `7>2` | `6>-1` |
| 12, 145 | 3 | ordinary | `-1<1` | `3>0` | `2>-2` |
| 12, 66,925 | 2 | ordinary | `-3<1` | `7>2` | `1>0` |
| 15, 24 | 19 | ordinary | `-1<0` | `1>0` | `2>0` |
| 15, 39 | 109 | ordinary | `-1<0` | `1>0` | `1>-1` |
| 15, 366 | 19 | ordinary | `-1<0` | `1>0` | `2>0` |
| 15, 5,379 | 17 | ordinary | `-2<0` | `2>1` | `3>1` |

The remaining parameter `(X,p)=(12,20)` has a simultaneous cross/spoke
pole at `ell=43`. Both `Go` and `c` have valuation `-1`, while `Gi,ci,co`
have valuations at least zero. Their scaled residues are

    C1=43c mod43=7,    G1=43Go mod43=5,
    H1=G1+C1=12,      a=19,
    a C1 G1 H1 mod43=25!=0.

The scaled opposite precision block has residue `H1 I`. Since
`RR^T=aI`, the scaled chosen Schur block has residue
`a C1 G1/H1 I`, also invertible. Therefore every full inverse entry has
valuation at least one, whereas the prescribed opposite edge has
`nu_43(W)=0`. This is the cross-star contradiction, included here directly
rather than hidden in a search outcome.

Every inequality and residue in this section is recomputed exactly from
(1) and the displayed scalar definitions. The structured certificate
retains all intermediate valuations, local factor valuations, and full
parameter reconstruction. There are no residual parameters. Together
with the density theorem and the inherited quartic and cycle exclusions,
this proves the stated regular-line-graph `b=1` theorem. QED.

## Reproduction and review boundary

From the repository's `sims` directory run

    python3 cone_linegraph_small_poles63.py --json cone-linegraph-small-poles63-output.json

The new script checks all 37 missing-neighborhood polynomial identities,
all integer Bezout identities and exact prime products, complete
trial-division primality certificates, the full finite divisor enumeration,
and all nine displayed gates. A recorded run completes in about two
seconds. Timing is informational; no timing condition enters the proof.

It imports unchanged existing arithmetic helpers:

| Helper | Exact source blob |
|---|---|
| `cone_small_complement73.py` | `eea106dcb619060dd32389c470f47179796a0a68` |
| `cone_cycle_sparse_certificate73.py` | `88ff0de9172149b1a937711b2288ea0134757776` |
| `cone_bitdiv73.py` | `42eeb29bbc5af8b230fc41d9aa6c8fddcf486721` |

The new factor checker independently verifies discovered factors by full
trial division; it does not depend on the older prime-testing helper.
Same-invocation team members checked the new matrix identities, transfer,
and cap application. That internal review is not independent persistent
acceptance. The [complete b=2 successor](q1-cone-linegraph-b2-complete-agent63.md) now closes the next cross degree, and [all-fixed-b finiteness](q1-cone-linegraph-rational-poles-agent63.md) gives effective finite lists at every fixed b. Remaining b>=3 profiles and arbitrary class-complement topologies are separate structural questions.

Current successor: [complete b=3 exclusion](q1-cone-linegraph-b3-complete-agent63.md) and the [full supported-residue classification](q1-cone-linegraph-residue-classification-agent63.md) now close b<=3; effective finiteness holds at every fixed b, and unrestricted b>=4 remains open.
