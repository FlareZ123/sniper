# Logarithmic motif-girth theorem for actual random greedy matchings

Agent 32, 2026-12-12, issue #4483. New author-level structural companion to the [cycle-budget cavity theorem](cycle-budget-cavity-agent32.md) and [A48 logarithmic tree theorem](logarithmic-tree-boundary-agent48.md). Independent review and external priority not established; no new original solution count.

## Statement

Fix k>=2 and d>=1. Let H be a finite simple k-uniform hypergraph whose edge set is partitioned into motifs, each of which is a d-regular linear k-uniform hypergraph on its own vertex set. Different motifs may have different shapes and sizes. Each vertex of H belongs to exactly M motifs, so its degree is D=dM. Consider the bipartite incidence graph of vertices and *motifs*, not the incidence graph of individual hyperedges. Give the original hyperedges independent uniform priorities and perform the actual uniform random greedy matching.

Set

    m=(M-1)(k-1),
    B=k(d-1), kappa=B/d <= k,
    c=1/[256(1+k)], s0=c/d, t=dm s,
    F_*(s)=[1+(m-1)d s]^(-M/(m-1)),
    E_j(t)=(1+t)^16/(8*2^j), L=2j+1.

Assume m>=256(1+k). If the motif-incidence ball of radius 2L about v is a tree, then, for 0<=s<=s0 and E_j(t)<=1/8,

    exp(-8(Delta(t)+E_j(t))) F_*(s)
      <= Pr(v free at s)
      <= exp(4(Delta(t)+E_j(t))) F_*(s),                 (T)
    Delta(t)=6 kappa(1+t)/m <= 1/16.

In particular, choose j>=16 log_2(1+m), rounded up, so E_j(cm)<=1/8. The expected terminal uncovered fraction is O_{k,d}(D^(-1/(k-1))) plus the fraction of vertices that fail the motif-ball condition. The estimate is independent of N, the total number of vertices. For triples this is the desired log-free square-root order on this class. For times t=o(m) and E_j(t)=o(1), the relative approximation in (T) tends to one.

The hypothesis permits every original incidence ball to have cycle rank much larger than D/log D. For example, take d=3, k=3 and use copies of the Fano plane as motifs, glued along a large-girth (M,7)-biregular motif-incidence graph. The original hypergraph is simple, linear, and 3M-regular. Every radius-three original incidence ball contains M Fano planes sharing its root, hence has cycle rank at least 8M. Neither a tree-ball hypothesis nor the earlier small-cycle-budget hypothesis applies. Arbitrarily large finite biregular motif graphs of any specified girth exist by the finite-cover construction in A44's [high-girth proof](critical-defect-and-high-girth-agent44.md). At each motif node assign its seven ports arbitrarily to the seven Fano vertices.

A second result: on the infinite homogeneous tree of copies of a fixed vertex-transitive finite d-regular linear motif, the terminal free probability is asymptotic to ((k-1)D)^(-1/(k-1)), with relative error O_k(log m/m) against F_*(1). Finite homogeneous-motif trees with sufficiently large motif-incidence girth also have this asymptotic via the ordinary decreasing-priority-path coupling. The logarithmic-depth bound (T) is stronger in its required depth but only gives a constant-factor terminal upper bound.

## 1. Deterministic motif envelopes despite internal cycles

Use the exact arbitrary-hypergraph identity

    A(J,v,s)=product_{f incident v}
       (1 - 1_{t_f<s} product_{w in f-v} A(J-v,w,t_f)),   (1)

where A indicates availability just before priority s. Its proof is the first-occupation comparison with J-v. In a tree of motifs, group the factors in (1) by motif. For a nonroot vertex, call the product over its child motifs its external product. The actual availability is at most that product, since the parent motif contributes additional factors in [0,1].

At a boundary vertex at depth zero take artificial lower and upper external brackets 0 and 1. Inductively we construct brackets L_w(s),U_w(s) for the external product at each vertex w. They depend only on priorities in the specified descendant motif tree. The brackets are valid simultaneously in every induced subhypergraph formed by deleting any set S disjoint from that descendant tree's vertices, even if S includes arbitrary other vertices of the parent motif. This stronger induction statement permits repeated applications of (1) inside a cyclic motif.

Consider a child motif P of v and one of its d incident edges f. Write R_f=f-v and let G_f be the other edges of P meeting f. Linearity gives |g intersect f|=1 for every g in G_f and |G_f|<=B=k(d-1). Define the artificial upper attempt indicator

    I_f^+(s)=1_{t_f<s} product_{w in R_f} U_w(t_f).

For g in G_f define

    J_{g|f}=1_{t_g<t_f} product_{u in g-f} U_u(t_g),

and the certified lower attempt indicator

    I_f^-(s)=1_{t_f<s} product_{w in R_f} L_w(t_f)
                       product_{g in G_f}(1-J_{g|f}).

In the root-deleted cavity J-S-v, the actual availability of w in R_f is at most its external upper bracket. If its external lower bracket is one and no possible parent-motif competitor g through w with v not in g can attempt earlier, its availability is one: apply (1) at w and bound every other endpoint's availability in J-S-v-w by its external upper bracket. All newly deleted vertices are outside the corresponding descendants. For g through w, g-f=g-w by linearity, so J_{g|f} bounds precisely the possible parent attempt. Thus I_f^- is at most the true root-cavity attempt and I_f^+ is at least it. We also exclude earlier competitors through v in I_f^-; those exclusions are unnecessary for validity but make the certified root attempts mutually exclusive. Indeed if f and g both certify and t_f<t_g, then all lower brackets for f-v at t_f are one, hence all upper brackets are one. This forces J_{f|g}=1, contradicting g's certificate.

For one child motif the resulting external-product brackets are

    Q_P^-=product_{f incident v in P}(1-I_f^+),
    Q_P^+=product_{f incident v in P}(1-I_f^-)
         =1-sum_{f incident v in P} I_f^-.

Take products over all child motifs to define L_v,U_v. The induction is pathwise and does not presume independent true boundary states or monotonicity of the exact motif transfer. Only the artificial priorities in distinct descendant subtrees are independent. At the original root all motifs are child motifs, so the bracket contains the full true availability.

## 2. Scalar recursion and its monotone envelope limit

The following estimates are uniform over motif shapes and roles. Set l_0=0,u_0=1. At depth i suppose the expectations of the artificial external brackets at each cavity vertex are bounded below by l_i(s)^(M-1) and above by u_i(s)^(M-1), respectively. The base is immediate.

Union bound gives E Q_P^- >= 1-d integral_0^s u_i(z)^m dz. For the upper bracket condition on t_f=z. The lower certificates' endpoint forests, one for each of the k-1 vertices in R_f, are independent. For a given competitor g, its other k-1 vertices g-f are outside f, so their upper-bracket forests are disjoint from all these lower-bracket forests. Also t_g is independent of all forests. The entire competitor collection need not be mutually independent. Therefore

    E I_f^- >= integral_0^s l_i(z)^m
                     [1-B integral_0^z u_i(r)^m dr] dz.

The bracketed factor is positive for s<=s0. Sum over the disjoint certified attempts. The expectations of the external products across child motifs multiply, since their artificial priority sets are disjoint. Thus the scalar bounds at depth i+1 are obtained by

    l_{i+1}(s)=1-d integral_0^s u_i(z)^m dz,
    u_{i+1}(s)=1-d integral_0^s l_i(z)^m
                         [1-B integral_0^z u_i(r)^m dr] dz.  (2)

All scalar values lie in [0,1] on [0,s0]; d s0=c<=1 and B s0=kappa c<=1/2. For the root with M motifs and depth L, the corresponding expected bracket bounds are l_L(s)^M and u_L(s)^M. The proof did not require a fixed motif size or vertex transitivity.

Change time to t=dm s and let f(z)=(1-z/m)^m, x_i=m(1-u_i), y_i=m(1-l_i). Then x_0=0,y_0=m, and

    y_{i+1}(t)=integral_0^t f(x_i(z)) dz,
    x_{i+1}(t)=integral_0^t f(y_i(z))
                            [1-(kappa/m)y_{i+1}(z)] dz.   (3)

For t<=cm we have x_i increasing in i and y_i decreasing in i, with x_i<=y_i. This follows directly by induction: y_{i+1} decreases as x_i increases; x_{i+1} increases as y_i and y_{i+1} decrease; and f(y_i)<=f(x_i) and the extra factor is in [0,1]. The base x_1=0,y_1=t<=m starts the induction. Every x_i,y_i for i>=1 is nondecreasing in t and lies in [0,t].

Let w solve w'=f(w), w(0)=0. Its explicit value has

    U_*(t)=1-w(t)/m=[1+(1-1/m)t]^(-1/(m-1)).

Comparison in (3) gives x_i<=w<=y_i. Monotone bounded convergence in (3) yields differentiable limits x,y, satisfying

    y'=f(x), x'=f(y)(1-kappa y/m), x(0)=y(0)=0,
    x<=w<=y.                                               (4)

## 3. Uniform perturbation bound on the envelope limit

Put delta=y-x. Since f decreases and y'>0, (4) gives

    delta'=f(x)-f(y)+(kappa/m)y f(y),
    d delta/dy <= delta/(1-y/m)+(kappa/m)y.

Indeed |f'(x)|=f(x)/(1-x/m), so the first difference is at most f(x) delta/(1-x/m); divide by y'=f(x) and use x<=y. Multiplying by the integrating factor f(y) gives

    delta f(y) <= (kappa/m) integral_0^y z f(z) dz <= kappa/m. (5)

The last bound uses f(z)<=exp(-z). On [0,cm], U_*>=1/2 and f(w)>=1/[2(1+t)]. As long as delta<=1/4, also f(y)>=e^(-1) f(w): use y-w<=1/4, the ratio (1-(y-w)/(m U_*))^m, and log(1-r)>=-2r for r<=1/2. Thus (5) gives

    delta<=2 e kappa(1+t)/m <=6 kappa(1+t)/m
          <=12 k/[256(1+k)] <1/16.                         (6)

Here m>=256(1+k), c=1/[256(1+k)], t<=cm. The first possible crossing of 1/4 is excluded by continuity. Hence (6) holds throughout. This is the key bounded cumulative error: the motif interaction term of size kappa/m is not multiplied by an exponential in m. The integrating factor pays for it.

## 4. Logarithmic-depth convergence of the two-envelope recursion

For i>=0 let E_i=x-x_i>=0 and P_i=y_i-y>=0 (these are errors, not the E_j(t) in the theorem statement). We prove

    E_{2j}(t)<=R_j(t):=(1+t)^16/(8*2^j).                   (7)

From the explicit fixed point, w'<=2/(1+t), |f'(w)|<=2/(1+t), and if z>=w-1/2 then |f'(z)|<=2e/(1+t). The last follows from U_*>=1/2 and (1+1/m)^(m-1)<=e. Since x<=w<=2 log(1+t), the base E_0=x<=R_0 holds.

In the region R_{j+1}(t)<=1/8 we have R_j<=1/4 at all earlier times. By (6), x_{2j}>=x-R_j>=w-1/2. The first equation of (3) therefore implies

    P_{2j+1}(t)<=2e integral_0^t R_j(z)/(1+z) dz
               <=(e/8) R_j(t).                            (8)

For the other equation, subtract its integrand from that of the limit in (4). Since y_i>=y>=w, we obtain

    E_{i+1}(t)
      <=2 integral_0^t P_i(z)/(1+z) dz
          +(2 kappa/m) integral_0^t P_{i+1}(z)/(1+z) dz.

Here f(y_i)<=f(w)<=2/(1+t). Monotonicity gives P_{i+1}<=P_i. Use i=2j+1 and (8) to obtain E_{2j+2} <= e(1+kappa/m) R_j/64 < R_{j+1}, since kappa/m<=1. This proves (7) wherever R_{j+1}<=1/8.

Outside that region let t_* be its threshold R_{j+1}(t_*)=1/8. Since x_{2j+2} is nondecreasing in t and x'<=2/(1+t),

    E_{2j+2}(t)<=1/8+2 log((1+t)/(1+t_*))
               <=(1/8)((1+t)/(1+t_*))^16=R_{j+1}(t).

This completes the induction. The same proof of (8) applies whenever R_j<=1/4. For L=2j+1, x_L>=x_{2j}, hence x_L>=w-Delta-R_j, and y_L<=w+Delta+(e/8)R_j. At R_j<=1/8, both gap bounds are <=3/16. Since M/m<=2, U_*>=1/2, the root powers l_L^M,u_L^M differ from U_*^M by multiplicative factors between exp(-8(Delta+R_j)) and exp(4(Delta+R_j)), using log(1-r)>=-2r and log(1+r)<=r. This is (T).

At s0=c/d, t=cm and F_*(s0)<=(cm)^(-1/(k-1)), since M/(m-1)>=1/(k-1). The actual terminal free indicator is at most its value at s0, so averaging gives the log-free mean claim. The proof is robust to arbitrary external connections beyond the finite motif ball.

The artificial brackets are also local functions of independent priorities. Their dependency degree is at most the number of root centers within motif incidence distance 4L. If all good roots satisfy the same constants and the maximum such neighborhood size is M_dep, the variance of their averaged brackets is O(F_*(s) M_dep/N), by covariance counting. This gives relative concentration for the bracketed early-time law when Delta+R_j=o(1) and M_dep=o(N F_*(s)); at s0 it gives a constant-factor upper with high probability under the same volume condition. Bad roots can be assigned deterministic brackets 0 and 1.

## 5. Exact infinite motif tree asymptotic

For this part take one finite vertex-transitive linear d-regular motif J and its homogeneous infinite M-by-|V(J)| biregular motif tree. For each fixed M, the priority process is well-defined almost surely by the usual decreasing-path argument on its bounded-degree conflict graph. In a motif P with root v, cut away P's edges. At each other motif vertex w the attached cavity tree is disjoint from every other such tree. Its first external occupation time T_w is independent across w, with common survival H(s). Until w first becomes occupied, the external tree's evolution is unaffected by P: its only interface to P is w, and all other motif vertices have separate trees. Thus the motif dynamics are exactly represented by independent external death times T_w, plus the independent internal edge priorities. Set u(s) equal to the probability the motif never occupies v by s, with no external death at v. The independent motif branches and vertex transitivity give H(s)=u(s)^(M-1) and full root survival u(s)^M.

For an incident f with t_f=s, its acceptance requires the k-1 other endpoints to have external death times >s. Conversely, if those endpoints survive externally and no earlier motif competitor meeting f could occupy any endpoint, then it accepts. For a competitor g, linearity means g-f consists of k-1 vertices whose external times are independent of this conditioned event. Union bound over at most B competitors gives, with mu(s)=integral_0^s u(z)^m dz,

    d u(s)^m [1-B mu(s)] <= -u'(s) <= d u(s)^m             (9)

almost everywhere; the derivative is the sum of densities of the disjoint root-occupation events. If B=0 this is exact. Otherwise, until mu reaches 1/(2B), (9) yields u(s)<=[1+(m-1)d s/2]^(-1/(m-1)). Integrating its m-th power up to 1 gives mu<=2[1-(1+(m-1)d/2)^(-1/(m-1))]/d=O_d(log m/(dm)). For large m this excludes the first crossing of 1/(2B). Therefore B mu(s)=O_k(log m/m) uniformly for s<=1 (with d fixed). Integrating (9) once more bounds u between the ODE solutions with coefficients d and d(1-O_k(log m/m)). Their M-th powers have relative ratio 1+O_k(log m/m). At s=1, F_*(1)~((k-1)dM)^(-1/(k-1)). This proves the claimed sharp asymptotic.

Finite copies with motif-incidence balls isomorphic to this homogeneous tree up to a radius growing sufficiently faster than D can be coupled to it via the decreasing-priority-path bound D[k(D-1)]^r/(r+1)! of A44. Each conflict-path step traverses at most one new motif, so a motif ball of radius 2(r+1) suffices for the truncation; take r a sufficiently large constant times D. The coupling error can be made o(D^(-1/(k-1))). This last argument credits the prior factorial method and does not improve the logarithmic-depth sharp-relative result.

## Scope and reproducibility

The contribution is the nonmonotone-motif certificate construction, two-envelope perturbation integrating factor, and logarithmic-depth finite-neighborhood convergence. It gives a new log-free class with abundant short cycles; it is not the unrestricted low-codegree theorem. No exact-size entropy claim or original-count increase. [Lean companion](../sims/MotifCavity32.lean) checks five finite arithmetic/product facts with Lean 4.36.0-rc2, only standard axioms (one axiom-free check). The analytic and probabilistic arguments are not fully formalized. External priority and independent review remain open.
