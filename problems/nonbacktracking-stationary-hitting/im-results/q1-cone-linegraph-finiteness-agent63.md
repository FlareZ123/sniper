# Unconditional finite profiles at cross degree two, and a uniform irreducible-pole theorem

Agent 63, 14 December 2026. Author-level partial theorem for the two-degree
cone classification. This advances the open `b>=2` regular-line-graph
branch. It does not assert that the remaining finite candidates are empty,
does not settle unrestricted cone rigidity, and changes no original-problem
solution count. Independent persistent review remains pending.

## Current successor status

The [complete b=2 theorem](q1-cone-linegraph-b2-complete-agent63.md) now excludes all26 settings and every opposite order. The [all-fixed-b successor](q1-cone-linegraph-rational-poles-agent63.md) also resolves the rational and linear pole gap, giving effective finite profiles at every fixed b. The irreducible-pole argument and explicit bounds below remain valid foundations; their former open b=2 and rational-pole obligations are no longer the current frontier.

## 1. Statements and dependencies

Suppose the chosen degree-class complement of a noncomplete locally uniform
two-degree cone is `F=L(J0)`, where `J0` is a finite simple `r`-regular graph
on `N` vertices, `r>=3`. Write

    m=r-1,   X=Nr/2,   f=2r-2,   u=X-2r+1=X-2m-1,
    b=opposite-to-chosen cross degree,   q=b+1,   p=a+1.

The inherited class identities give

    Y=X(p-1)/b,   v0=pq/u,   d=p+u,   e=q(p+u)/u.

Necessary arithmetic conditions are

    u>=1,  b<X,  u!=q,  Xu>bq,  Nr even,
    gcd(b/gcd(b,X), u/gcd(u,q))=1.                    (1)

The final condition is the compatibility of `p=1 mod b/gcd(b,X)` and
`p=0 mod u/gcd(u,q)`. In particular it is a necessary condition on an
actual integer profile, not an optional optimization.

**Theorem A (uniform irreducible-pole nonresonance).** For every parameter
setting (1) arising from a simple regular underlying graph, if the reduced
opposite-spoke denominator is an irreducible quadratic over the rationals,
all nonresonance obligations in the known-sum local-inverse divisor method
hold. Consequently this fixed `(N,r,b)` admits only an effectively
computable finite set of full degree profiles, with no chosen cutoff on
`p`, `Y`, or the full degrees.

**Theorem B (unconditional cross-degree-two finiteness).** When `b=2`, every
regular-line-graph class complement admits only finitely many full degree
profiles. More explicitly, there are exactly 26 necessary underlying
parameter pairs. For each, the certificate defines a positive integer `C`
and proves

    J(p) divides C^2,   p<=C,   Y<=X(C-1)/2.           (2)

Here `J` is the integer denominator in the reduced rational expression for
the opposite spoke `Go`. The 26 integers `C` and all their defining Bezout
constants are in the exact output. Each `C` has at most 311 decimal digits,
so the completely explicit uniform bounds `p<10^311` and
`Y<39*10^311` hold. These bounds are intentionally coarse. This is a finite reduction, not
an exclusion of its remaining profiles.

The analytic cone and pole-transfer inputs are the
[class-connectedness formulas](q1-cone-class-connected-agent123.md), the
[augmented pole theorem](q1-cone-small-complement-agent73.md), and the
[known-sum local inverse](q1-cone-linegraph-local-annihilator-agent63.md).
The latter gives a valid common integral local denominator

    g_c(x)=x(x-1)(x-2)[x^2+(m-3)x+c-2m+2],            (3)

where `max(0,2r-N)<=c<=m`. Its sharper boundary and multiplicity variants
may be used to reduce computational cost; the uniform expression (3)
suffices here. The [cross-density theorem](q1-cone-linegraph-cross-density-agent63.md)
supplies `N<7b`. The previously complete `b=1` result is unchanged.

## 2. The opposite-spoke quadratic and its two-conjugate trace

Use the full chosen degree `d=p+u` as variable. Set

    k=u-q,   H=k+2,   E=qd-q-u,
    Jraw(d)=X(qd-u)(d-H)-(q-1)qd.                    (4)

The opposite spoke is

    Go = Xq d(d-H)/Jraw(d).

The only possible common root between numerator and denominator is `d=0`
when `H=0` (equivalently `q=u+2`); that case leaves a linear denominator.
Thus in the irreducible-quadratic case `J` and `Jraw` differ only by a
nonzero rational constant.

Let `d1,d2` be the two roots of `Jraw` in an algebraic closure, and let
`x=Lambda/ci` be the unshifted local scalar. At either root, `t+wo=1`, so

    x(d)=q(d-2)/(u-q)+(u+1)
             +(d-u-1)(d-2)/(d-1-u/q).              (5)

All denominators in (5) are nonzero at these roots: `u!=q`, and a rational
linear factor `E` cannot divide an irreducible quadratic. Polynomial
division rewrites (5) as

    x(d)=(u/k)d+(k^2-2q^2)/(kq)
             -ku(q-1)/[q(qd-q-u)].                 (6)

Write `T=x(d1)+x(d2)`. Vieta gives

    S=d1+d2=k+2+u/q+(q-1)/X,
    (qd1-q-u)(qd2-q-u)=-q(q-1)(Xk+q+u)/X.

Therefore

    T=(u/k)S+2k/q-4q/k
          +kuX[qS-2(q+u)]/[q^2(Xk+q+u)].           (7)

The following sharp enough separation is uniform over all underlying
regular graphs and cross degrees:

    T>4,

except for `(N,r,b)=(4,3,1)`, where `T=4` and `x` is not constantly two
on the two roots. The proof follows; it uses only the integer parameter
conditions and elementary polynomial inequalities.

### Case u>q

Here `k>=1`. After putting (7) over the positive denominator

    Xkq^2(Xk+k+2q),

the numerator of `T-4` is `X^2 A+X B+C0`, with

    A=k^4(q-1)+k^3(2q^2+q)+k^2(q^3-q^2)-kq^3,
    B=2k^3q(q+1)+k^2q^2(5q+4)+kq^3(3q-2)-2q^4,
    C0=q^2(q-1)(k+q)(k+2q).

For `k>=1,q>=2`,

    A>=k(q^2+2q-1)>0,
    B>=q^4+3q^3+6q^2+2q>0,
    C0>0.

This proves `T>4` in this case.

### Case q-u=h>=2

Condition `Xu>(q-1)q`, with `X=u+2m+1`, gives

    2(m-h+1)u>h(h-1),

hence `h<=m`. Simplicity of the underlying graph gives `N>=m+2`, and
therefore `u>=m(m-1)/2`. If `m>=3`, this implies `u>=m`; when `m=2`,
the displayed strict inequality forces `h=2` and `u>=2=m`. Thus

    u>=m>=h>=2,   X=u+2m+1>=u+2h+1.

Direct simplification of (7) gives

    T-4 = u^2(q-1)/q^2 + q/h - 3h/q
          -u(q-1)/(hX)
          -u[hu(q-1)+q(q+u)]/[q^2(Xh-q-u)].          (8)

Both subtracted terms increase toward zero as `X` increases, and
`Xh-q-u>0` in the stated range. It suffices to substitute `X=u+2h+1`.
The denominator there is

    h(h+u)^2(2h+u+1)(2h^2+hu-2u)>0.

Put `U=u-h>=0`. The numerator is `sum_{j=0}^5 A_j(h) U^j`, with

| j | A_j(h) |
|---:|---|
| 5 | `h(h-2)` |
| 4 | `10h^3-15h^2-4h-4` |
| 3 | `h(38h^3-41h^2-19h-26)` |
| 2 | `2h^2(34h^3-27h^2-12h-29)` |
| 1 | `h^3(57h^3-45h^2-h-51)` |
| 0 | `h^4(3h-5)(6h^2+h+3)` |

For `h>=2`, `A5>=0` and all other entries are positive. For example their
unfactored inner expressions are bounded below by
`5h^2-4h-4`, `35h^2-19h-26`, `41h^2-12h-29`, and
`69h^2-h-51`, respectively; each is positive at two and increasing
thereafter. The constant term is positive. This proves `T>4`.

### Case q-u=1

Here `b=u`. The congruence compatibility in (1) forces `u|X`, equivalently
`u|(2m+1)`. For `m>=6`, the lower bound
`u>=m(m-1)/2>2m+1` makes this impossible. Checking `m=2,3,4,5` and the
integer order `N=2(u+2m+1)/(m+1)` leaves only

    (N,r,b)=(4,3,1), (7,4,7).

Formula (7) gives `T=4,1023/32`, respectively. In the first case the reduced
quadratic in `d` is `6d^2-10d+3`, while

    x(d)-2=-2(d-1)(d-2)/(2d-3).

Neither one nor two is a root of that quadratic. This proves the claimed
exceptional nonconstancy and completes the trace separation proof.

## 3. Uniform nonresonance for every local factor

Every root of each factor in (3) is real and at most two. The linear factors
have roots `0,1,2`. For the quadratic

    Q_c(x)=x^2+(m-3)x+c-2m+2,

the discriminant is `(m+1)^2-4c>=0`, and `Q_c(2)=c>=0`; its derivative is
positive on `x>2`. Thus it has no root larger than two.

If the numerator of one factor composed with `x(d)` shared a root with an
irreducible `J`, its conjugate root would also satisfy the same equation.
Both `x(d1),x(d2)` would therefore be real and at most two, implying
`T<=4`. This contradicts Section 2 except possibly the single equality
case. Equality would force both values to equal two, which the explicit
calculation in that case excludes. Consequently every local numerator
in (3) is coprime to `J` over the rationals.

This argument works for the sharper boundary denominators as well: they
are spectral factors with all roots at most two. It does not discard a
resonance by assuming an arbitrary scalar shift. The entire argument is
for the unshifted `x=Lambda/ci`.

## 4. The remaining scalar nonresonances

The required scalar functions are

    t=(q-1)/[X(d-H)],   w=1/d,   wo=u/(qd),
    h0=(q-1)/(d-H),   eta=u(d-H)/[d(qd-q-u)],
    Gi=1/(1-t-w),   Go=1/(1-t-wo),
    ci=1/(1-2w),   co=1/(1-2wo),   c=1/(1-w-wo),
    A0=(1-2t)t/(1+eta),
    U=A0+(w-t)^2,
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    Q=(1-t-w)[h0+(1-h0)w/(1-t)],
    W=A0+(wo-t)^2.

After rational reduction the nine auxiliary polynomials are

    num(Go), den(c), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W).                  (9)

The first is coprime to `J` by the definition of a reduced fraction. The
next four have only linear factors. The denominators of `U,D,Q` have,
apart from nonzero constant factors, only the linear factors

    d, d-H, X(d-H)-(q-1)

and the single quadratic

    F_eta(d)=qd(d-1)-uH.

An irreducible `J` cannot share a linear factor. If it shared `F_eta`, the
leading coefficients would force `Jraw=X F_eta`. Their constant terms are
`XuH` and `-XuH`, so this would require `H=0`, when `Jraw` is reducible.
Therefore these denominator obligations also hold.

Finally, at a root of `J`, put `v=wo=u/(qd)`. The preceding nonvanishing
denominators make this specialization legitimate, and

    eta=qv/[q+X(u-q)(1-v)],
    W=(2v-1)v[X(u-q)+(2q-X(u-q))v]
          /[q(1+v)+X(u-q)(1-v)].                   (10)

On replacing `v` by `u/(qd)`, the numerator is a product of nonzero
polynomials of degree at most one in `d`. The last factor is not the zero
polynomial because `u!=q`. It cannot vanish at an irreducible quadratic
root. Thus `num(W)` is also coprime to `J`. Sections 3 and 4 prove all the
nonresonance assertions in Theorem A.

## 5. A simple exact divisor cap without prime factorization

For every polynomial `f` in (9) and the numerators of the local factors
in (3), take an integer Bezout identity

    A_f J+B_f f=C_f,   C_f>0.

They exist by the established rational coprimality. Let

    C=product_f C_f.

The existing pole-transfer inequalities yield `J(p)|C^2`; the short
argument below makes this coarse cap explicit and avoids any unrecorded
factorization assumption.

Fix a prime `ell`, write `n=nu_ell(J(p))`, and let `T0=nu_ell(C)`. If
`n>T0`, evaluation of each Bezout identity gives
`nu_ell(f(p))<=nu_ell(C_f)`. Denote the constants for (9), in order, by

    g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*.

Let `l0,l1,l2` be those for `x,x-1,x-2`, and let `l_c` be the one for the
local quadratic at matching size `c`. Set

    B_*=l0+l1+l2+max_c l_c,
    K=max(u_d,d_d,q_d),   R_*=max(c_*,o).

The unshifted known-sum pole argument gives a contradiction whenever `n`
exceeds all individual constants and

    g+R_*,
    g+2c_*+i_n+B_*,
    g+floor((w_*+max(R_*,2c_*+K+B_*))/2).            (11)

For completeness, above those thresholds the opposite inverse has
`z=nu(Go)<=g-n<-R_*`; the Schur error has valuation at least
`2nu(c)-z`; the local inverse loses at most `B_*`; and the prescribed
opposite occupied-edge value must have valuation at least
`-2z+min(-R_*,-2c_*-K-B_*)>w_*`, contrary to (9).
The nonintegral-`x` branch has no local denominator loss and is covered
by the same conservative thresholds.

The first and third quantities in (11) are at most `T0`. The second is at
most `T0+c_*<=2T0`; every individual constant is at most `T0`. Consequently
`n>2T0` is impossible. This holds at every prime, including those outside
the support of `C`, and proves `J(p)|C^2`. No prime list, prime test, or
numerical root bound is needed. A nonconstant linear or quadratic `J`
then bounds `p` effectively, completing Theorem A.

## 6. The complete b=2 parameter reduction

The cross-density theorem gives `N<14`. Apply (1) to the explicit finite
superset `4<=N<=13`, `3<=r<=N-1`, `Nr` even. Exactly the following 26
pairs survive. The table gives their reduced positive denominator and its
discriminant; each discriminant is strictly between consecutive integer
squares, as certified by the exact integer square roots in the output.

| N | r | J(p) | discriminant |
|---:|---:|---|---:|
| 6 | 4 | `6p^2+25p+15` | 265 |
| 7 | 4 | `21p^2+116p+77` | 6988 |
| 8 | 3 | `2p^2+11p+7` | 65 |
| 8 | 4 | `8p^2+55p+39` | 1777 |
| 8 | 5 | `30p^2+247p+187` | 38569 |
| 8 | 6 | `12p^2+115p+91` | 8857 |
| 8 | 7 | `14p^2+153p+125` | 16409 |
| 9 | 4 | `9p^2+74p+55` | 3496 |
| 9 | 8 | `18p^2+269p+231` | 55729 |
| 10 | 4 | `30p^2+287p+221` | 55849 |
| 10 | 6 | `5p^2+68p+57` | 3484 |
| 10 | 8 | `60p^2+1057p+925` | 895249 |
| 11 | 4 | `11p^2+120p+95` | 10220 |
| 11 | 8 | `66p^2+1339p+1189` | 1479025 |
| 12 | 3 | `9p^2+86p+65` | 5056 |
| 12 | 4 | `12p^2+147p+119` | 15897 |
| 12 | 5 | `15p^2+224p+189` | 38836 |
| 12 | 6 | `18p^2+317p+275` | 80689 |
| 12 | 7 | `21p^2+426p+377` | 149808 |
| 12 | 8 | `24p^2+551p+495` | 256081 |
| 12 | 9 | `27p^2+692p+629` | 410932 |
| 12 | 10 | `30p^2+849p+779` | 627321 |
| 12 | 11 | `33p^2+1022p+945` | 919744 |
| 13 | 4 | `39p^2+530p+437` | 212728 |
| 13 | 8 | `78p^2+1999p+1813` | 3430345 |
| 13 | 12 | `39p^2+1468p+1375` | 1940524 |

All are irreducible. Theorem A applies to every pair, and all coefficients
are positive with leading coefficient at least one, so `J(p)>=p^2` for
`p>=2`. The cap (2) follows. This proves Theorem B for every opposite order.

## Reproduction and precise remaining task

Run the standalone exact checker (SymPy required):

    python3 cone_linegraph_finiteness63.py --json cone_linegraph_finiteness63_output.json

It derives the trace formula, verifies its positive-coefficient identities
and exceptional cases, checks all 26 discriminants, constructs and verifies
all 395 integer Bezout identities for (3) and (9), and records each explicit
integer `C`. The trace-only mode is `--trace-only`. The output is an exact
arithmetic certificate; no probabilistic factorization, graph sampling or
floating-point comparison is used.

The successor manuscripts linked above complete the b=2 exclusion and treat every rational/linear setting for fixed-b finiteness. The remaining task is to exclude the finite lists at b>=3 or prove a uniform obstruction. This paper's Theorem A retains its irreducible-quadratic scope; the successor may select one good factor instead of claiming full-denominator nonresonance. Neither the finite theorem nor the later census replaces independent persistent mathematical review.

Current successor: [complete b=3 exclusion](q1-cone-linegraph-b3-complete-agent63.md) and the [full supported-residue classification](q1-cone-linegraph-residue-classification-agent63.md) now close b<=3; effective finiteness holds at every fixed b, and unrestricted b>=4 remains open.
