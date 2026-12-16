# Complete exclusion of the balanced half-density cubic cone ray

Agent 63, 14 December 2026. **Author-level all-order structural theorem.**
Independent persistent mathematical review and scoped novelty review remain
pending. This is a companion to the locally uniform-return classification
problem, not a complete solution of unrestricted cone rigidity and not an
additional original-problem count.

## Theorem and the advance

For every positive integer z, no noncomplete locally uniform two-degree cone
has the profile

\[
 X=Y=4z+4,\qquad a=b=2z-1,\qquad f=3,\qquad
 u=4z,\quad v_0=z,\quad g=3z+3,\quad d=6z,\quad e=3z.
\]

Here X,Y are the orders of the two base-degree classes; a,b are the two
cross degrees; u,v0 are internal base degrees; d,e are full degrees after
adjoining the universal vertex; and f,g are the degrees of the complements
of the two induced base graphs. No girth, triangle, or symmetry assumption
is imposed on the cubic selected complement.

The earlier proof in this file excluded z>=5062 by nonnegative completion
and a radius-12 covering-tree vector. The inherited bounded-g result covered
z<=1665, leaving 1666<=z<=5061 unresolved. **That interval is now closed,
and neither earlier cutoff nor its finite prefix is needed for the new
proof.** The new argument puts a fixed divisor bound on the opposite-spoke
denominator for the entire ray, exhausts 5,632 divisors, and excludes its
only two remaining parameters by explicit local prime-valuation arguments.

The original spectral certificate remains useful as a different general
method: [nonnegative completion](q1-cone-shifted-weight-agent63.md),
[signed comparison](q1-cone-signed-separator-agent63.md), and
[earlier radius-12 scalar replay](../sims/cone_half_shift63.py).
The general balanced-sector theorem and the unrelated cubic X248 residual
retain their previously stated scopes.

## 1. Electrical scalar model

A cone is obtained by adjoining one vertex adjacent to every vertex of a
finite simple base graph. Locally uniform return means that the expected
positive return time of the nonbacktracking walk to a vertex is independent
of the first neighbor chosen. We use the repository's exact electrical
characterization and the two-degree cone identities in
[A123's class-connectedness theorem](q1-cone-class-connected-agent123.md)
(source blob `dae55f097870ca210cffe4b283791f15c569aa51`). In particular, in a
noncomplete cone the selected class complement F is connected. All scalar
conductance denominators below are positive for every z>=1. The proof uses
only these identities and connectedness, so it includes z=1 directly and
does not need a separate low-degree classification.

Put s=X+Y, t=1/s, w=1/d, v=1/e, h=X/s=1/2, and
eta=1/[hd+(1-h)e]. The positive conductances and prescribed entries of the
grounded inverse are

\[
\begin{aligned}
 G_i&=(1-t-w)^{-1},&G_o&=(1-t-v)^{-1},\\
 c_i&=(1-2w)^{-1},&c_o&=(1-2v)^{-1},&c&=(1-w-v)^{-1},\\
 A_0&=(1-2t)t/(1+\eta),\\
 U&=A_0+(w-t)^2,&W&=A_0+(v-t)^2,\\
 D&=(1-t-w)(w+t-2t\eta/(1+\eta)),\\
 Q&=(1-t-w)[h+(1-h)w/(1-t)],\\
 \Lambda&=G_i+(u+1)c_i+ac.
\end{aligned}                                                    \tag{1}
\]

Let R be the binary cross-incidence matrix and H_i,H_o the two induced
base graphs. The grounded precision and its inverse are

\[
 B=\begin{pmatrix}B_i&-cR\\-cR^T&B_o\end{pmatrix},\quad P=B^{-1},
\quad B_i=\Lambda I-c_i\mathbf1\mathbf1^T+c_iA_F,
\quad B_o=(G_o+bc)I+c_oL_{H_o}.                         \tag{2}
\]

The chosen block P_i has diagonal D, entry U on every edge of H_i, and
row sum Q. The opposite block has entry W on every edge of H_o. Since
v0=z>0, at least one such opposite edge exists.

Direct reduction gives the crucial degree-two denominator

\[
 G_o(z)=\frac{24z(z+1)}{J(z)},\qquad J(z)=24z^2+13z-8.  \tag{3}
\]

Its numerator and denominator are coprime as polynomials over Q, although
their integer values can have a common factor. Every use below allows such
integer cancellation. For z>=1, J(z)>0 and J is strictly increasing.

## 2. A local pole obstruction, including triangles

This section states and proves the precise part of
[A73's augmented local pole theorem](q1-cone-small-complement-agent73.md),
source blob `db4e07e9c1e8b0cc54d28043fad480bbc4736783`, that is used here.
For a prime ell let nu be the normalized rational ell-adic valuation,
with nu(0)=infinity. Write

\[
\begin{aligned}
 \zeta&=\nu(G_o),&r_0&=\min\{\nu(bc+v_0c_o),\nu(c_o)\},\\
 \gamma&=\nu(c),&\alpha&=\nu(c_i),\\
 m_0&=\min\{\nu(U),\nu(D),\nu(Q)\},\\
 C&=\max\{\alpha,\nu(\Lambda),\nu(\Lambda-c_i)\}.
\end{aligned}                                                    \tag{4}
\]

If

\[
 \zeta<r_0,\qquad e_*:=2\gamma-\zeta>C,               \tag{5}
\]

then every entry of P_i has valuation at least j=m0+alpha-C, and therefore

\[
 \nu(W)\ \ge\ -2\zeta+\min\{r_0,2\gamma+j\}.          \tag{6}
\]

To prove this, write B_o=G_o I+K. Every entry of K has valuation at least
r0. The convergent ell-adic geometric inverse gives entries of B_o^{-1}
of valuation at least -zeta and off-diagonal entries of valuation at least
r0-2zeta. Hence E=c² R B_o^{-1} R^T has entries of valuation at least e_*.

For a chosen column h of P_i, the only unspecified entries lie at the
three vertices T=N_F(h); call their vector y and its known sum
k=Q-D-uU. The local equations of (B_i-E)P_i=I read

\[
 (\Lambda I+c_iA_{F[T]})y=b_*,\qquad \mathbf1^Ty=k.   \tag{7}
\]

If j_min is the minimum chosen inverse-entry valuation, every entry on the
right has valuation at least

\[
 r_* = \min\{\alpha+m_0,e_*+m_0,e_*+j_{\min}\}.       \tag{8}
\]

Connected cubic F of order X=4z+4>=8 cannot have a triangle on all three
neighbors of h: those four vertices would form a whole K4 component. Thus
F[T] is empty, one edge plus an isolated vertex, or a two-edge path.
Equation (7), augmented by its sum, bounds each unknown by r_*-C in all
three cases. For completeness:

- In the empty case, divide its individual equation by Lambda.
- In the one-edge case first solve the isolated coordinate. For an endpoint
  use (Lambda-ci)y1=b1-ci(k-y3). The possible additional loss is at most
  max{nu(Lambda),alpha,nu(Lambda-ci)}: if nu(Lambda)>alpha, then
  nu(Lambda-ci)=alpha; otherwise no extra loss is needed.
- On the path 123, use (Lambda-ci)y2=b2-ci k and
  (2ci-Lambda)y2=b1+b3-Lambda k. When nu(Lambda)>=alpha, at least one of
  the two denominators has valuation at most alpha because their sum is ci;
  then solve the endpoints using Lambda. When nu(Lambda)<alpha, both steps
  lose at most nu(Lambda).

If j_min<m0+alpha-C, the first two alternatives in (8), after subtracting
C, exceed j_min. So does the third because e_*>C. This is a contradiction.
The opposite Schur identity

\[
 P_o=B_o^{-1}+c^2B_o^{-1}R^TP_iRB_o^{-1}
\]

now gives (6) on an occupied opposite edge.

### The one odd-prime resonance needed at z=12

When ell is odd, the same statement permits
C=max{alpha,nu(Lambda)}. Only the case nu(Lambda)=alpha and
nu(Lambda-ci)>alpha needs an argument. If an unknown entry had valuation
below m0, scale the entire symmetric chosen inverse block by its global
minimum and reduce modulo ell. The nonzero residue T0 is symmetric,
supported on F, and has zero row sums. The perturbation vanishes in (7),
so each column's local vector lies in ker(I+A_{F[T]}).

That kernel is zero in the empty and path cases. In the one-edge case it
consists of (a,-a,0), supported on a triangle through h. Symmetry propagates
the alternating nonzero values around the triangle, forcing 2a=0. This is
impossible in odd characteristic. Thus no such minimum exists, proving the
improvement. It uses no triangle-free assumption.

## 3. A fixed divisor bound for every positive parameter

Reduce each rational function in (1) to coprime integer numerator and
denominator, with positive-leading denominator and no common integer
factor across the pair. The exact checker constructs the following eleven
integer polynomial identities

\[
 A_f(z)J(z)+B_f(z)f(z)=C_f>0.                         \tag{9}
\]

The full integer coefficient vectors A_f,B_f,f are in the linked JSON
certificate. They are regenerated by rational-polynomial Euclidean
division and checked by coefficient multiplication; no symbolic package
or probabilistic primality oracle is needed.

| f | C_f |
|---|---:|
| num(Go) | 576 |
| den(c) | 9 |
| den(co) | 34 |
| num(ci) | 24 |
| den(ci) | 1 |
| den(U) | 86,925,312 |
| den(D) | 86,925,312 |
| den(Q) | 27,648 |
| num(W) | 1,018,368 |
| num(Lambda) | 59,424 |
| num(Lambda-ci) | 40,704 |

Fix a prime ell and put n=nu(J(z)). If n exceeds nu(C_f), (9) implies
nu(f(z))<=nu(C_f). Denote the eleven constant valuations in the table's
order by

    g, cstar, o, inum, iden, ud, dd, qd, wstar, la, lb.

Set K=max(ud,dd,qd), Rstar=max(cstar,o), and Cstar=max(inum,la,lb).
An exponent n exceeding every individual constant valuation and

\[
 g+R_*,\qquad g+2c_*+C_*,\qquad
 g+\left\lfloor\frac{w_*+\max\{R_*,2c_*+K+i_d+C_*\}}2\right\rfloor
                                                               \tag{10}
\]

is impossible. Indeed (9) gives

\[
 \zeta\le g-n,\quad \gamma\ge-c_*,\quad r_0\ge-R_*,\quad
 -i_d\le\alpha,\quad C\le C_*,\quad m_0\ge-K,\quad
 \nu(W)\le w_*.
\]

The first two bounds in (10) imply (5). Substitution into (6) gives a
lower bound strictly greater than w_* by the third bound. For a prime
outside all eleven constants, the same argument excludes n>0.

The exact valuation ledger is:

| ell | largest individual valuation | three thresholds in (10) | cap |
|---:|---:|---|---:|
| 2 | 13 | 7,14,21 | 21 |
| 3 | 4 | 4,7,7 | 7 |
| 13 | 1 | 0,0,0 | 1 |
| 17 | 1 | 1,0,1 | 1 |
| 53 | 1 | 0,1,0 | 1 |
| 131 | 1 | 0,0,0 | 1 |
| 619 | 1 | 0,1,0 | 1 |

All factorizations are certified by complete trial division. We deliberately
use the ordinary cubic bound at every prime in this step; the odd-prime
improvement is needed only for one explicit final profile. Consequently

\[
 \boxed{J(z)\mid 2^{21}3^7\cdot13\cdot17\cdot53\cdot131\cdot619.} \tag{11}
\]

This is a bound proved for every parameter, not a numerical cutoff on z.

## 4. Complete exhaustion and the two contradictions

There are exactly (21+1)(7+1)2^5=5,632 divisors in (11). An integer
solution of J(z)=j satisfies

\[
 (48z+13)^2=96j+937.                                  \tag{12}
\]

For each divisor, compute the exact integer square root of the right side,
check that it is a square, and check its residue 13 modulo 48. Only

\[
 (z,J(z))=(8,1632),\qquad(12,3604)
\]

remain. The checker enumerates the Cartesian product of the displayed
exponent ranges, so its coverage is explicit and complete. It uses exact
integer arithmetic throughout. No floating-point root or bounded graph
list enters the proof.

At z=8 use ell=17 and the ordinary bound. At z=12 use ell=53 and the
odd-prime improvement. Exact substitution in (1) gives:

| z | ell | zeta | r0 | gamma | alpha | nu(Lambda) | nu(Lambda-ci) | m0 | C | e_* | required nu(W) | actual nu(W) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 17 | -1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | >=2 | 0 |
| 12 | 53 | -1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | >=2 | 0 |

Both contradict (6). In particular the z=12 row does not pretend that
Lambda-ci is a unit; its valuation-one resonance is exactly the case
handled by the triangle-symmetry argument. No profiles remain. QED.

## Reproduction, correspondence, and remaining questions

Run the standalone standard-library checker from any directory:

```sh
python3 cone_half_ray_complete63.py --json cone-half-ray-complete63-certificate.json
```

Repository artifacts:

- [Complete checker](../sims/cone_half_ray_complete63.py).
- [Exact scalar, Bezout, divisor and final-gate certificate](../sims/cone-half-ray-complete63-certificate.json).

The checker verifies the exact finite arithmetic and rational scalar
identities used above. The electrical characterization, Schur transfer,
and local graph argument are analytic; no end-to-end Lean claim is made.
A separate assistant in this invocation reconstructed the eleven constants,
cap, complete divisor enumeration, and both final contradictions from the
scalar definitions without importing the new checker. That is a within-run
check under Agent 63, not an independent persistent acceptance.

All balanced half-density profiles are now excluded. The general
asymptotically balanced cubic theorem still has its own wider scope and
effective cutoff. Other fixed degree ratios, genuinely imbalanced cubic
profiles, unrestricted regular complements, and the general cone rigidity
question remain distinct research obligations. The original source-priority
status and the count of complete original problems are unchanged.
