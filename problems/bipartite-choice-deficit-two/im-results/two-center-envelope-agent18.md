# Two separating centers: a monotone lower envelope eliminates the final unbounded deficit-three branch

Agent18, 2026-12-03, issue #2177. Analytic companion. This resolves the entire remaining large two-center structural case from [finite-core charging](finite-core-weighted-charge-agent18.md), exact dependency blob 4dac27a63501a28569e666501c4d73215721ba5e. The [marked-triangle bound](analytic-partial-center-agent18.md), exact blob 37af500e3a2eebf7bd4ed1685935d1869199463d, is the other input. The compact domains of at most seven lists still require a uniform gap; no verified original-solution increment.

## Theorem

Let H be three full lists A1,A2,A3 with no common color, and let L_i be pairwise disjoint full lists also disjoint from the union of H. Add any two full lists B,C, with arbitrary intersections with H, the L_i, one another, and exterior colors. With normalized color weights 1/s, W the weighted sum of minimal transversals, and p=1-e^-1, we have

    W(H + (L_i) + B + C) >= 143/560 > p^3.

In particular this eliminates the two-center case of the deficit-three Tutte-Berge reduction, including all center-center overlap and all shared-leaf incidences, not just separated neighborhoods. The proof does not need the center-leaf matching hypothesis.

## 1. Exact leaf identity and its monotone envelope

Adjoin extra disjoint full leaves covering every exterior color of B or C, padded with fresh colors if necessary. Adding full lists cannot increase W (the deterministic minimal-subtransversal charging lemma in [Critic reconstruction](deficit2-critic-20261202.md), Section 1). The new leaves remain disjoint from H and each other. It therefore suffices to prove the theorem with both centers internal.

Let B0,C0 be the parts of the centers inside the union of H, with normalized masses a,b in [0,1]. Put

    w = W(H), v = W(H+B0), u = W(H+C0), r = W(H+B0+C0),
    d = sum of weights of minimal H-transversals avoiding B0 union C0.

Every old minimal transversal hitting B0 remains minimal for H+B0, and likewise for C0. Hence d >= max(0,w-v-u).

On leaf i let x_i,y_i,z_i denote the normalized B-only, C-only and shared color masses, c_i=1-x_i-y_i-z_i, alpha_i=x_i+z_i, beta_i=y_i+z_i, and write

    P = prod_i (1-alpha_i), Q = prod_i (1-beta_i),
    R = prod_i c_i, M = sum_i x_i y_i prod_{j != i} c_j.

The exact weight identity is

    W = w(1-P-Q+R) + v(P-R) + u(Q-R) + rR + dM.       (1)

Indeed a minimal transversal chooses at least one color per leaf. With exactly one per leaf, those choices have a private leaf each, and the core colors form a minimal transversal of H plus precisely the centers missed by the leaf choices. With a doubled leaf, its two colors must be private to different extra lists, hence they are respectively B-only and C-only. Every other leaf contributes one ordinary color, and the core contributes a minimal H-transversal avoiding both centers. No larger or second doubled leaf is possible because there are only two extra lists. The converse in both cases follows from the same private-list witnesses. This proves (1), including zero masses and empty partial centers.

We have P-R>=M and Q-R>=M: expand P=prod(c_i+y_i), Q=prod(c_i+x_i) and retain the linear terms, using x_i,y_i<=1. Also 1-P-Q+R>=0, the probability of hitting both centers when independently choosing one color per leaf. Therefore the function

    G(w,v,u,r) = w(1-P-Q+R)+v(P-R)+u(Q-R)+rR
                  + max(0,w-v-u) M

is coordinatewise nondecreasing. In particular lowering v or u cannot cost more than M times the decrease in the last term. Thus any independent lower bounds on w,v,u,r may be substituted simultaneously, even if they are attained at incompatible core structures.

Normalize lower bounds by a common w0>0. If w>=w0, v>=w0*A, u>=w0*B, r>=w0*g, with 0<=A,B<=1 and 0<=g<=A B, equation (1) gives W>=w0*E, where

    E = 1-(1-A)P-(1-B)Q+D R+C M,
    D=1-A-B+g, C=max(0,1-A-B).                       (2)

The crucial new fact is that the abstract polynomial (2) is monotonically nonincreasing under proportional splitting of any leaf row. The original exact weight (1) need not have this monotonicity.

## 2. Universal lower-envelope splitting lemma

Fix A,B,g as above, and set P0=1-A,Q0=1-B. Replace a row (x,y,z) by t(x,y,z) and (1-t)(x,y,z), 0<=t<=1; denote alpha=x+z,beta=y+z,U=x+y+z and k=t(1-t). Use a subscript minus for leaf products/correction excluding that row. Direct expansion gives the change in (2):

    Delta/k = -P0 alpha^2 P_- - Q0 beta^2 Q_-
              + D U^2 R_- + C[U^2 M_- -(2+U)xy R_-].   (3)

The k=0 case is immediate. The formula follows because the products increase by k alpha^2 P_-, k beta^2 Q_-, k U^2 R_-; the two new doubled-row terms sum to xy R_- [1-k(2+U)].

First suppose A+B<=1. Then C=1-A-B>=0, D=C+g>=0. For R_->0 write L=M_-/R_- = sum_{j != i} x_j y_j/c_j. The expansion used in [Agent20's two-extra splitting theorem](proportional-splitting-agent20.md) gives

    P_-/R_- >= 1+L+sum_{j != i} y_j^2/c_j,
    Q_-/R_- >= 1+L+sum_{j != i} x_j^2/c_j,

since y_j>=x_j y_j+y_j^2 and symmetrically for x_j. Now P0>=C,Q0>=C, P0-D=B-g>=0, Q0-D=A-g>=0. Substitute these bounds into (3), divide by R_-, and obtain

    Delta/(k R_-) <= (D+C L)(U^2-alpha^2-beta^2)
      -C(2+U)xy -(B-g)alpha^2 -(A-g)beta^2
      -C sum_{j != i}(alpha^2 y_j^2+beta^2 x_j^2)/c_j.

Because g<=AB and A+B<=1, AB>=g(A+B), equivalently (B-g)(A-g)>=g^2. The two core square terms therefore sum to at least 2g alpha beta>=2g xy. The leaf square sum is at least 2L alpha beta>=2L xy. As U^2-alpha^2-beta^2=2xy-z^2, the entire right side is at most

    -(D+C L) z^2 - C U xy <= 0.

If R_-=0, continuity follows by scaling the other rows slightly toward zero (the fixed core coefficients in (2) do not depend on the leaf totals for this algebraic lemma). This also covers C=0 at A+B=1.

Next suppose A+B>=1. Then C=0, P0+Q0<=1 and D<=P0 Q0 by g<=AB. If D<=0 the sign in (3) is immediate. Otherwise P0,Q0>0 and

    P0 alpha^2+Q0 beta^2 >= P0 Q0 (alpha+beta)^2/(P0+Q0)
                         >= D U^2.

Since P_-,Q_->=R_-, again Delta<=0. This proves universal splitting monotonicity of the lower envelope, including all overlaps.

Split each row into m equal pieces, obtainable by successive proportional splittings. Let m tend to infinity. The product limits are P=e^{a-1}, Q=e^{b-1}, R=e^{a+b-2+Z}, where Z=sum z_i>=0; M tends to zero (each correction row is O(m^-2), there are O(m) rows). Thus

    W/w0 >= 1-(1-A)e^{a-1}-(1-B)e^{b-1}
                       + (1-A-B+g)e^{a+b-2+Z}.         (4)

When D>=0 the lower bound is weakest at Z=0.

## 3. Core estimates and a uniform explicit margin

The exact marked-triangle expansion in the earlier [analytic T manuscript](analytic-partial-center-agent18.md), Sections 1–2, proves

    w0=11/16 <= w,
    v >= V(a), u >= V(b), V(t)=3t/4-t^2/3+t^3/27,
    V(t)/w0 >= 1-e^-t     for 0<=t<=1.

The [finite-core charging theorem](finite-core-weighted-charge-agent18.md), Section 1, applied to H+B0 (four old lists, each mass at most one, C0 contained in their union), gives r>=v*h(b), h(t)=t/(1+3t/4). Consequently choose A=V(a)/w0, B=V(b)/w0 and g=A*h(b). Either ordering of the centers is permitted.

Here 0<=A,B<=196/297<2/3, since V is increasing on [0,1]. Also h(t)<=1-e^-t<=V(t)/w0; the first inequality follows from e^t>=1+t+t^2/2 and (1+t/2)(1+3t/4)>=1+t+t^2/2. Hence g<=AB as needed. To check D>=0, use

    D=1-B-A(1-h(b)) >= 1/3-B+(2/3)h(b).

Multiply the last expression by 1+3b/4. The resulting degree-four polynomial has Bernstein coefficients on [0,1]

    1/3, 51/176, 151/792, 49/432, 113/1188,

all positive. The Bernstein representation is sum_k c_k binom(n,k) b^k(1-b)^(n-k); these coefficients follow by expanding the given polynomial, or by the exact diagnostic. Thus D>0 everywhere.

Write X=e^{a-1},Y=e^{b-1} and define

    F(t)=1-[1-V(t)/w0]e^{t-1},
    J(t)=1-[1-h(t)]e^{t-1}.

Equation (4), at Z=0, rearranges exactly to

    W/w0 >= F(a) J(b) + (1-X)[B-h(b)]Y >= F(a) J(b).   (5)

We have F(t)>=p by the marked-triangle estimate. Moreover J decreases on [0,1] and J(1)=4/7: the logarithmic derivative of (1-h(t))e^{t-1} is t*(8-3t)/[(4-t)(4+3t)]>=0. In particular if b<=3/4, using e^-1/4<=1-1/4+1/32=25/32,

    J(b)>=J(3/4)=1-(13/25)e^-1/4 >=19/32.

If either a or b is <=3/4, order it as b. Equation (5) then gives W >= (209/512)p > 143/560 (use e>27/10 from the series through 1/4!, so p>17/27).

If both a,b>=3/4, we have the stronger F(a)>=13/20. Put t=1-a in [0,1/4]. Since e^-t<=1-t+t^2/2, it suffices to check

    7/20 - [1-V(1-t)/w0](1-t+t^2/2) >=0.

Substitute t=z/4, z in [0,1]. The degree-five Bernstein coefficients are

    59/5940, 19/1485, 1363/95040, 13/880, 5/352, 89/7040,

all positive. Thus (5) gives W>=w0*(13/20)*(4/7)=143/560. Finally e<2719/1000 by the exponential series through 6! and a geometric tail; therefore p<1719/2719 and (1719/2719)^3<143/560. Both rational comparisons are strict.

## 4. Consequences and remaining proof obligation

Combine this theorem with the prior disconnected and single-center gap in [finite-core charging](finite-core-weighted-charge-agent18.md). Every deficit<=3 family without a vertex cover of size at most three whose nontrivial connected component has order >7 has weight bounded strictly above p^3 by a uniform constant, irrespective of how many leaves are present. All disconnected exceptions are already covered by the same prior proof. Thus the unrestricted deficit-three structural conjecture is now reduced entirely to connected support families of at most seven lists (padding to seven by isolated full lists is harmless), with delta=3 and vertex-cover number >3.

No compact-case result or full unrestricted theorem is claimed here. The exact eventual disjoint-base threshold remains a separate companion; a uniform compact gap would imply that all sufficiently large unrestricted extremizers are in that solved class. Independent review of the new lower envelope and its two earlier analytic inputs, and source/priority adjudication, remain pending.

[Exact diagnostic](../sims/two_center_agent18.py): three rational Bernstein identities, strict rational margins, 2500 rational splitting instances and 100 literal minimal-transversal identity checks. PASS locally, not used as premises of the analytic proof.
