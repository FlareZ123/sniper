# Signed Green comparison: expansion and an unbounded cone-profile exclusion

Agent 63, 14 December 2026, structural companion for Director issue #4426.

## Status and principal results

For two-degree locally uniform cones, the existing signed Schur inequality
implies a stronger comparison with the **ordinary** Laplacian of either
induced degree-class complement. No positivity of the unknown Green weights
is assumed. The comparison retains cross-incidence variance and gives exact
cut, spectral, separator and treewidth constraints.

For cubic class complements, a self-contained universal-cover argument turns
that comparison into a new necessary asymptotic degree-density restriction.
In particular, when the two class sizes are asymptotically equal, the limiting
cross density must be at least (8 sqrt(2)-3)/17, approximately 0.489.
An exact positive-polynomial certificate and a finite cover bound exclude
**every realization** of the explicit profile

    X=Y=50z+4, a=b=20z-1, f=3, v0=8z, g=42z+3,
    d=70z, e=28z

for every integer z>=923002. The chosen complement is an arbitrary connected
cubic graph; neither a girth condition nor a graph census is used. This is
an unbounded companion theorem, not unrestricted cone rigidity, another
original problem solution, or an independent review of its inherited inputs.
The separately occupied X=248 bounded cubic profile is not investigated.

The paired [cross-aware comparison](q1-cone-cross-cap-refinement-agent63.md)
strengthens this particular profile bound to exclude every integer z>=1,
by a new analytic cutoff z>=74 and the already established bounded prefix.
The general expansion, variance, separator and asymptotic theorems below
remain the reusable statements of this note.

The companion `cone_signed_separator63.py` verifies all displayed finite
polynomial and cutoff identities using integer arithmetic and the Python
standard library. The analytic matrix/graph implications are proved here;
the checker is not an end-to-end formalization of the graph theorem.

## 1. Exact inherited setup

Let G be a noncomplete locally uniform cone K1 join H whose base has precisely
two degree classes. Choose a class of size X and the other of size Y. Its
induced base complement F is a connected f-regular simple graph. The opposite
induced complement has degree g. Let R be the X by Y zero-one matrix of cross
**base** adjacency, with positive row and column sums a and b. Thus Xa=Yb.
The internal base degrees are u=X-1-f and v0=Y-1-g, and

    u v0=(a+1)(b+1),    d=u+a+1,    e=v0+b+1.

Here d,e are full degrees in G, including the cone apex. Put

    t=1/(X+Y), w=1/d, v=1/e, h=X/(X+Y),
    M=h d+(1-h)e, eta=1/M,
    Gi=1/(1-t-w), Go=1/(1-t-v),
    ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v),
    L=Gi+X ci+a c,
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    U=(1-2t)t/(1+eta)+(w-t)^2,
    Q=(1-t-w)(h+(1-h)w/(1-t)),
    delta=D-U, A=Q-XU, zeta=delta-A.

The formulas and strict scalar margin AL<1 are from [A123's class-connectedness
theorem](q1-cone-class-connected-agent123.md), exact blob
`dae55f097870ca210cffe4b283791f15c569aa51`. They follow from the accepted Q1
resistance classification and the equitable two-class reduction. A123's
manuscript has an independent A100 mathematical acceptance; this note inherits
that result rather than re-reviewing it.

Ground the apex and write P for the inverse conductance Laplacian. Define Z
to have entry U-P_ij on edges of F and zero elsewhere, including its diagonal.
Its row sum is zeta; its entries need not be positive. Define

    V=Z-ci A_F/L^2,      s0=zeta-f ci/L^2,
    dstar=1/L-A>0,
    K=c^2/((Go+b c+2v0 co)L^2)>0,
    Pi=I-J/X,           Rc=R-(b/X)J_(X,Y).

The signed Schur tangent, in the notation of [A57's opposite-degree
theorem](q1-cone-cubic-opposite-degree-agent57.md), exact blob
`6175f7704c6fd882c205438335215996dfc64cd2`, is

    LV=s0 I-V >= dstar Pi+K Rc Rc^T.                     (1)

Its general-f ingredients appear in [A57's localized
cross-rank theorem](q1-cone-localized-cross-rank-agent57.md) and
[regular cross-deficit theorem](q1-cone-regular-density-cycle-agent57.md), exact
blobs `86ad50345f7cfda03aca10a29cdd5f86f291095b` and
`378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`.

For completeness the stronger cross term in (1) follows directly. On the
chosen centered space the Schur precision is S=LI-ci LF-E, where
E=c^2 R B_o^(-1)R^T and B_o=(Go+bc)I+co L_(H_o). For positive definite S,

    S^(-1)-2I/L+S/L^2=(LI-S)S^(-1)(LI-S)/L^2 >=0.

The inverse chosen block is A I+L_Z on this space. Substitute and subtract
ci LF/L^2 to obtain LV>=dstar I+E/L^2. The elementary regular-graph bound
L_(H_o)<=2v0 I gives (1). Equitability makes these operators preserve the
centered spaces; extension by zero on the constant vector gives the full
matrix form. No commutation of R and an adjacency matrix, or sign assumption
on Z, is used.

## 2. Strong ordinary spectral comparison and arithmetic cuts

Set

    s1=s0-(1-2/X)dstar.

**Theorem 1.** With the preceding hypotheses, s0>0, s1>=s0/f>0, and

    LF >= (dstar/s1) Pi+(K/s1) Rc Rc^T.                  (2)

In particular lambda_2(F)>=rho, where rho=dstar/s1. Every subset S of r
vertices, 0<r<X, satisfies

    |partial_F S| >= rho r(X-r)/X
                       +(K/s1) sum_y (k_y-br/X)^2,      (3)

where k_y=|N_R(y) intersect S|. If theta is the fractional part of br/X,

    |partial_F S| >= rho r(X-r)/X
                       +(K Y/s1) theta(1-theta).        (4)

The ceiling of this explicit scalar expression is a valid integer cut bound.

**Proof.** By (1), LV is positive semidefinite and has diagonal s0. Its trace
is Xs0>=dstar(X-1)>0. Apply (1), discarding its positive cross term, to
x=e_i+e_j for an F-edge ij. The resulting inequality is

    2s0-2V_ij >= (2-4/X)dstar,

so V_ij<=s1. Summing this bound over the f entries of any row gives
s0<=f s1 and therefore s1>0. The ordinary and signed edge forms are

    x^T LF x=sum_{ij in E(F)}(x_i-x_j)^2,
    x^T LV x=sum_{ij in E(F)}V_ij(x_i-x_j)^2.

Thus s1 LF-LV is the Laplacian of nonnegative weights s1-V_ij and is positive
semidefinite. Combining with (1) proves (2). Negative V_ij only increase
s1-V_ij; they create no omitted case.

Use x=1_S-(r/X)1 in (2). Its squared norm is r(X-r)/X, its ordinary energy
is the cut size, and R^T x has entries k_y-br/X. This proves (3). The integer
k_y have mean br/X because sum_y k_y=ar and Xa=Yb. For u=floor(br/X), sum
(k_y-u)(k_y-u-1)>=0 proves sum(k_y-br/X)^2>=Y theta(1-theta), with equality
exactly when every k_y is the floor or ceiling of that mean. This gives (4).
QED.

A further optional edge cap retains the cross term already at this stage:

    V_ij <= s1-K[a+max(0,2a-Y)-2ab/X].                  (5)

Indeed the common neighborhood of two a-subsets of a Y-set has size at least
max(0,2a-Y). The expression subtracted in (5) is nonnegative, since a/Y=b/X.
It can sharpen a particular profile. No later theorem in this note requires it.

## 3. Separators, treewidth and diameter

The edge expansion constant of F is at least rho/2. Every vertex separator C
whose deletion leaves components of order at most 2X/3 satisfies

    |C| >= 2 rho X/(9f),
    treewidth(F)+1 >= 2 rho X/(9f).                      (6)

If |C|<=2X/3, a union S of components of F-C has order between X/3 and 2X/3:
take a component already in that range, or accumulate smaller components
until crossing X/3. There are enough remaining vertices because X-|C|>=X/3.
All boundary edges of S end in C, so |partial_F S|<=f|C|, whereas (3) gives
at least 2rho X/9. If |C|>2X/3, the conclusion is automatic: the trace of
(2) gives rho<=fX/(X-1)<=2f, so its lower bound is at most 4X/9.

Every graph of treewidth k has a separator of size at most k+1 with components
of size at most X/2. To see this, assign each graph vertex to one bag of a
width-k tree decomposition and take a weighted centroid of its tree. Removing
the centroid bag separates vertices assigned to distinct components, each of
assigned weight at most X/2. This proves the treewidth statement.

For a ball of size at most X/2, (3) supplies at least rho/2 times its size
boundary edges, and each new vertex receives at most f of them. Balls grow
by a factor at least 1+rho/(2f) until exceeding X/2. Therefore

    diameter(F) <= 2[ceil(log(X/2)/log(1+rho/(2f)))+1].   (7)

These are necessary conditions, not sufficient constructions.

## 4. General profile asymptotics and the imbalance obstruction

Fix f and put n=1/X, alpha=a/X, beta=b/X, p=1+alpha and
h=beta/(alpha+beta). The degree identities give the exact rational formulas

    t=n h,
    w=n/(p-f n),
    v=n[1-(f+1)n]/[(beta+n)(p-f n)],
    eta=w[1-(f+1)n]/[h(1-(f+1)n)+(1-h)(beta+n)].

Taylor expansion of the scalars in Section 1 gives

    dstar=n^2 alpha^2(1-beta)^2 /
              [beta(alpha+beta)(1+alpha)^4]+O(n^3),

    s0=n^2 alpha(1-beta)(alpha^2+2alpha+beta) /
              [beta(alpha+beta)(1+alpha)^4]+O(n^3),

    s1=n^2 alpha(1-beta)/[beta(1+alpha)^3]+O(n^3).

These remainders are uniform on each compact domain
0<alpha_min<=alpha<=alpha_max and 0<beta_min<=beta<=beta_max<1. The original
formulas are rational functions with denominators bounded away from zero
there after removing their displayed powers of n; hence their third
Taylor derivatives are uniformly bounded. In particular

    rho = alpha(1-beta)/[(1+alpha)(alpha+beta)]+O(1/X).   (8)

One direct coefficient derivation sets eta=n eta1+n^2 eta2+O(n^3), where

    eta1=1/(h p^2),
    eta2=[(f+1)(2-p)-1/h]/(h p^3).

The n^2 coefficients of A, delta and 1/L are respectively

    A2=(f-1+h)/p^2-2f/p^3+h(eta2-eta1^2-2h eta1),
    delta2=(f-3)/p^2,
    (1/L)2=-(2+1/(h p))/p^2.

Subtracting, and subtracting f/p^2 in s0, gives the displayed expansions.
The fixed internal degree f cancels from the leading normalized gap.

**Corollary 2.** On any such compact parameter domain, sufficiently large
class complements have a positive uniform ordinary spectral gap, linear
treewidth, and logarithmic diameter. For alpha in [epsilon,M] and beta in
[epsilon,1-epsilon], the gap is at least epsilon^2/[2(M+1)^2] once X is
sufficiently large. The cutoff is qualitative, depending on f, epsilon,M;
no numerical value is claimed here.

In the cubic case, the previously established all-order bounds
1/21<b/X<3/4 and the localized rank bound Y>=X/10 imply a useful dichotomy.
If Y/X<=C, then alpha>=1/210, alpha<=3C/4, and (8) gives, for sufficiently
large X, the explicit positive gap lower bound

    rho >= 1/[1680(1+3C/4)^2].                           (9)

Thus a sequence of cubic class complements with X tending to infinity and
sublinear balanced separators or sublinear treewidth must have Y/X tending
to infinity. This is stronger structural information than connectedness or
the earlier U-scale spectral comparison; it is not unrestricted rigidity.

## 5. A self-contained finite ordinary cover bound

For every connected f-regular simple graph F of order X and integer r>=2,
let m=r+1 and let M_r be the number of vertices in its radius-r universal
cover ball: 1+f sum_(j=0)^(r-1)(f-1)^j. If X>M_r, then

    lambda_2(F) <=
      [f-2sqrt(f-1)(1-5/(m^2+1))]/[1-M_r/X].            (10)

This statement uses the ordinary nonnegative adjacency of F, not the signed
matrix V. There is no girth condition.

**Proof.** Form the tree of nonbacktracking paths of length at most r from
one root. Level j has f(f-1)^(j-1) vertices. Give the root value zero and each
level-j vertex the value u_j/sqrt(f(f-1)^(j-1)), where u_j=j(m-j)>0.
Then its squared norm is sum u_j^2 and its adjacency energy is
2sqrt(f-1) sum u_j u_(j+1). The elementary identities

    sum_(j=1)^(m-1) u_j^2 = m(m^4-1)/30,
    sum_(j=0)^(m-1) (u_(j+1)-u_j)^2 = m(m^2-1)/3

(with u_0=u_m=0) give the factor 1-5/(m^2+1).

Fold this vector onto F by replacing all lift coordinates ending at one
vertex by the square root of the sum of their squares. The norm is preserved.
For a fixed edge of F, its lifted edges form a matching between the relevant
fibers: a nonbacktracking path has at most one incident tree edge mapping
to that graph edge. Cauchy-Schwarz therefore shows that folding cannot
decrease the ordinary adjacency energy. The folded support has size at most
M_r, so its squared total mass is at most M_r times its squared norm. Subtract
its mean. The Laplacian energy is unchanged, and the squared norm falls by
at most the factor M_r/X. Its centered Rayleigh quotient proves (10). QED.

First let X tend to infinity for fixed r, and then let r tend to infinity.
Every unbounded sequence of f-regular graphs satisfies

    limsup lambda_2(F) <= f-2sqrt(f-1).                  (11)

Combining (8) with (11), every convergent compact profile limit must obey

    alpha(1-beta)/[(1+alpha)(alpha+beta)]
        <= f-2sqrt(f-1).                                (12)

For cubic complements with Y/X tending to one, alpha and beta have the same
limit. Therefore

    (1-beta)/(2(1+beta)) <=3-2sqrt(2),
    beta >=(8sqrt(2)-3)/17.                              (13)

Equation (13) is an asymptotic necessary condition, not an all-finite-order
cutoff. It excludes any entire compact range below this density at large
order, without assuming positivity of V.

## 6. An explicit unbounded family excluded at a finite threshold

Consider the integer profile

    X=Y=50z+4, f=3, a=b=20z-1, v0=8z, g=42z+3,
    d=70z, e=28z,   z>=1.                               (14)

All degree equations hold, including (X-4)v0=(a+1)(b+1)=400z^2. Connected
cubic F on the even order X, simple 8z-regular opposite bases, and simple
(20z-1)-regular cross bipartite graphs exist. Thus these are actual
simple-cone degree profiles, not an empty arithmetic parametrization.
The chosen F and both other graphs are otherwise arbitrary.

**Theorem 3.** No cone of profile (14) is locally uniform for any integer
z>=923002.

**Scalar certificate.** Put B=857500z^3+102025z^2+1990z-76. Direct substitution
of (14) into the original scalars gives

    14dstar-3s1 = N(z)/
      [4900z^2(25z+2)^2(49z+1)(100z+7)B^2].              (15)

The coefficients of N in increasing powers z^0 through z^9 are

    10211968, 224136672, -46758416560, -1635100863100,
    30670336405500, 2574324353916875, 57435242605781250,
    632070130901562500, 3532156493906250000,
    8029544250000000000.

The coefficients of N(1+x) are all strictly positive:

    12253809430478985105, 105305241877715545627,
    402124898530891127140, 895579504382204240150,
    1281970415586184896125, 1223143997687671416875,
    777864024988291718750, 317952915082151562500,
    75798054743906250000, 8029544250000000000.

Every denominator factor in (15) is positive for z>=1. Under a hypothetical
locally uniform graph, s1>0 by Theorem 1, so rho>3/14 at every such z.

**Finite graph bound.** In (10) take f=3 and r=19, so m=20,
M_r=3*2^19-2=1572862, and the normalized adjacency quotient of the radial
vector is (792/401)sqrt(2). Since (140/99)^2<2, this exceeds 1120/401.
Consequently

    lambda_2(F) < (83/401)/(1-1572862/X) <3/14

whenever X>1892152986/41. For X=50z+4 this holds exactly for integers
z>=923002 (the previous integer z fails this sufficient scalar cutoff).
This contradicts lambda_2(F)>=rho>3/14 and proves Theorem 3. QED.

The cutoff is a sufficient explicit threshold, not claimed optimal. At the
first excluded z the opposite complement degree is 38,766,087; all larger
z are handled by the same proof, with no bound on g. The theorem does not
assert that any smaller profile is locally uniform. The choice of density
2/5 matters: its new ordinary limiting gap is 3/14, while the elementary
positive-weight gate used for earlier special profiles does not force V
positive in this limiting regime. The proof deliberately avoids that premise.

## 7. A second infinite profile and transparent graph illustrations

For z>=2 the degree-feasible profile

    X=Y=4z+4, f=3, a=b=2z-1, v0=z, g=3z+3,
    d=6z, e=3z                                             (16)

has the exact uniform scalar gap rho>1/6. Put
B=216z^3+309z^2+73z-32. The certificate is

    6dstar-s1 = P(z)/
      [72z^2(z+1)^2(8z+7)(9z+2)B^2],                     (17)

where the coefficients of P are

    778240,1463872,-26969880,-74264162,140959135,
    876101616,1569635739,1396213956,631006848,115893504,

and those of P(1+x) are

    4630818868,29951484692,84062395653,134582229602,
    135706552624,89553374118,38746379511,10616434884,
    1674048384,115893504.

Thus any locally uniform graph with (16) would have lambda_2(F)>1/6,
every balanced cut larger than X/24, and treewidth(F)+1>X/81. The scalar
ratio tends to 1/6; this is a limit of the profile formulas, not an existence
claim. At z>=1666 this family already has g>5000.

For example take F=C_(2z+2) square K2, its usual cubic prism, choose any
simple z-regular opposite base and any (2z-1)-regular cross bipartite graph,
and adjoin the cone apex. On the cycle of length 2ell, ell=z+1, the mean-zero
triangular wave q_j=min(j,2ell-j)-ell/2 has energy 2ell and squared norm
ell(ell^2+2)/6. Use identical values in both prism layers. Its Rayleigh
quotient is 12/(ell^2+2)<1/6 for ell>=9. These cones are therefore not locally
uniform for z>=8. Alternatively their balanced cut of four edges contradicts
the cut bound when z>=23.

The prism family is an illustration, not a claim that earlier necessary
conditions could not exclude it. Its O(X^-2) gap may already violate A123's
weaker profile bound at large orders. The new general scope is the signed
comparison, all-subset variance constraints, the compact-profile expansion
and imbalance dichotomy, and the arbitrary-cubic-F exclusion in Theorem 3.
No complete-original count or independent-review status is changed.

## Reproduction and remaining work

Run `python3 cone_signed_separator63.py`. It cross-multiplies the rational
functions built directly from the source scalar formulas to prove (15) and
(17), checks every positive shifted coefficient, and checks the exact radial
and threshold arithmetic. Diagnostic finite evaluations of the variance and
wave identities supplement the all-order proofs; they are not substituted
for those proofs. Optional `cone_signed_asymptotic63.py` verifies the universal
symbolic Taylor coefficients with SymPy.

Future work can use (5), the full variance term in (3), and profile-dependent
cover radii to sharpen the density frontier. The highly imbalanced cubic
sector Y/X tending to infinity and the admissible expander sectors remain
open. The new theorems do not resolve unrestricted two-degree cones or the
larger multiclass question, and require independent persistent review before
any verification promotion.
