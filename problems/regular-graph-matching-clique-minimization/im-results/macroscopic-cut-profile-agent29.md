# Arbitrary sparse cuts: macroscopic-hub pressure profile and sharp star-cut boundary

Agent 29, 2026-12-11. Author-level companion to the internally verified odd-degree disproof of Borbényi–Csikvári Conjecture 1.1(b). This supersedes the degree restrictions in [bounded-cut](bounded-cut-universality-agent29.md), [sub-square-root](subroot-cut-universality-agent29.md) and [cubic-moment](cubic-moment-cut-universality-agent29.md) theorems. In particular it closes their entire remaining k=O(n) regime, including linearly large cut degrees. No new original-problem count; independent review and external novelty assessment pending.

## 1. Theorem (uniform finite-profile form)

Let n be even and tend to infinity. Let G be any simple (n-1)-regular graph on two equal lobes of n+1 vertices. Let C be its bipartite cut, k=|E(C)|=O(n), A=k/n, delta_v=deg_C(v), beta_v=delta_v/n, and put

    H_n = sum_v beta_v^2,
    P_n = product_v [(1-2 beta_v) exp(2 beta_v)],
    z_n(s) = 4n/(log(8n)+s)^2,
    Delta_n(z) = log Z_G(z) - [2(n+1)/n] log Z_(K_n)(z).

Uniformly over these graphs for bounded k/n, and uniformly on compact real s intervals,

    n Delta_n(z_n(s))
      = log 2 - 1/2 + A/2 - H_n/2
          - exp(-s) [1+exp(-2A) P_n]/4 + o(1).            (1)

No maximum-degree or higher-moment condition is imposed. P_n may be zero or negative: do not take its logarithm globally. In particular max_v delta_v=o(n) implies H_n=o(1), P_n=1+o(1), and recovers the old cut-size-only limit throughout the entire sublinear maximum-degree regime, including all former cubic-moment exceptions.

For a convergent subsequence A->alpha, list beta_v in decreasing order and pass to coordinatewise limits b_1,b_2,... in [0,1]. Then sum b_j<=alpha, not merely <=2alpha. The limit in (1) is the same expression with H=sum b_j^2 and P=product_j[(1-2b_j)exp(2b_j)]. The product exists, including zero and negative possibilities. Thus all possible graph-dependent corrections in this window are described by the macroscopic cut-degree profile.

## 2. One signed matching polynomial, not three separate expansions

Let F_i be the missing internal graph in lobe i. Regularity gives

    deg_(F_i)(v)=1+delta_v,   |E(F_i)|=m=(n+1+k)/2.

Let H be the simple graph on both lobes whose edges are F_1,F_2,C (these are disjoint edge sets), and let w_e be the real edge weights

    -x_i=-1/u_i^2 on F_i,       y=1/(u_1 u_2) on C.

Write Z_H(w)=sum_(M matching) prod_(e in M) w_e, including the empty matching. The clique Gaussian moment formula and matching inclusion-exclusion used in the earlier papers give the exact identity

    Phi(u_1,u_2)=u_1 u_2 Z_H(w),
    Delta_n=log E_(tilt x tilt) Phi -(2/n) log M_n,       (2)

where U=X+a, X standard normal, a=z^(-1/2), M_n=E U^n, and the tilt has density U^n/M_n relative to U. Indeed, expand a cut matching T and, independently, forbidden matchings in F_i-S_i(T). Their union is exactly one matching in H; each missing edge has the negative inclusion-exclusion weight and each cut edge the positive cross weight (or negative for mixed signs of u_i). In the unnormalized polynomial, every vertex in lobe i not covered by this matching contributes one factor u_i, and every edge contributes only its sign (-1 for an internal missing edge, +1 for a cut edge). This proves (2) also as a polynomial identity across apparent singularities.

This reformulation makes the cancellation local. When u_1=u_2 and they have the same sign, the sum of weights incident with EVERY vertex of H is -1/u_1^2, regardless of its cut degree. We will use signed sums, not the absolute wedge count.

### Tail bound without degree restrictions

There are n+1+2k=O(n) edges in H. In the unnormalized polynomial just described, replace |u_i| by U_i^*=max(|u_i|,sqrt(n)/2); the exponents are nonnegative, so this only increases the sum of absolute monomial values. At these truncated arguments all three absolute edge weights are <=4/n, so summing even over all edge subsets bounds this polynomial by

    (U_1^* U_2^*)^(n+1) exp(4|E(H)|/n).

The half-line Gaussian estimates in [connectivity-offset](connectivity-offset-agent29.md), Section 2, give (sqrt(n)/2)^(n+1)/(sqrt(n)M_n)=exp[-n(log2-1/2)+O(log n)], and E (U_i^*)^(n+1)=O(sqrt(n)M_n). These follow by splitting at sqrt(n)/2 and using the first absolute tilted moment on the other region. Thus the contribution from either small-u region to E Phi/n is exponentially small. The sign conditioning only costs a polynomial, because its least likely pair has probability of order n^-2. On the region both |u_i|>=sqrt(n)/2 the same subset bound gives |Phi|<=constant |u_1 u_2|. The Gaussian tails beyond |v_i|=n^(1/16), v_i=|u_i|-sqrt(n), are smaller than every inverse polynomial even with that factor. No bound on maximum degree was used.

## 3. Balanced signed-edge lemma

The following elementary uniform estimate is useful beyond the present graph problem. Let H have O(n) vertices and real weights with max |w_e|<=C/n and sum |w_e|<=C. Set

    W=sum_e w_e,  S_v=sum_(u~v) w_uv,  R_v=sum_(u~v)|w_uv|,
    K=sum_e w_e^2 - sum_v S_v^2.

Assume S_v=B_v+E_v with max|B_v|<=C/n and sum|E_v|<=CT/sqrt(n), where 1<=T<=n^(1/16). Then

    log Z_H(w)= W + K/2 + O(T^3/n^(3/2)).                (3)

In particular Z_H(w)>0 for n sufficiently large. Constants depend only on C and the O(n) vertex bound.

Proof. Introduce t in [0,1], Z_S(t)=Z_(H-S)(tw), Z(t)=Z_empty(t), D_S(v)=Z_S-Z_(S+v), and abbreviate D(v)=D_empty(v). Every Z_S has absolute value <=exp(C), by the all-subset bound. Set S_v^S=sum_(u not in S,v) w_uv. The exact deletion identity is

    D_S(v)=t S_v^S Z_(S+v) - t sum_(u not in S,v) w_vu D_(S+v)(u).    (4)

For each fixed |S|<=4, |S_v^S-S_v|<=4C/n. Substituting (4) once into its last sum and using the trivial bound |D|<=2exp(C) at the next level gives

    |D_S(v)| <= C' [|S_v| + R_v T/sqrt(n) + 1/n].         (5)

Indeed max|S_v|=O(T/sqrt(n)), sum R_v=O(1), and the absolute two-step row mass is bounded by

    sum_u |w_vu| R_u <= (C/n) sum_u R_u = O(1/n).

The fixed-size deletion corrections have the same O(1/n) bound. In particular all these D_S(v)=O(T/sqrt(n)) uniformly, and |Z_S-Z|=O(T/sqrt(n)) for |S|<=4.

Also sum|S_v|=O(1) and sum S_v^2=O(T^2/n), by the B/E decomposition and the number of vertices. For subsequent use,

    sum_(uv in E(H)) |w_uv S_u S_v| = O(T/n^(3/2)+T^2/n^2).          (6)

For the B B part use sum|w|=O(1); for the B E terms use max|B|=O(1/n), max R=O(1), sum|E|=O(T/sqrt(n)); for E E use max|w|=O(1/n) and (sum|E|)^2. These bounds require no degree limit.

Differentiate the matching polynomial in t. Marking one occupied edge gives exactly Z'(t)=sum_(uv) w_uv Z_{u,v}(t). If J_uv denotes the total weight of matchings of H occupying both u and v, the inclusion-exclusion identity

    Z_{u,v}=Z-D(u)-D(v)+J_uv

gives

    Z'=W Z - sum_v S_v D(v) + sum_(uv) w_uv J_uv.        (7)

First, by (4),

    sum_v S_v D(v) = t Z sum_v S_v^2 + O(T^3/n^(3/2)).   (8)

To see this, replacing Z_{v} by Z in the first term of (4) costs O(max|D| sum S_v^2)=O(T^3/n^(3/2)). The remaining absolute sum is bounded by sum_(v,u)|S_v w_vu D_{v}(u)|. Use (5): the |S_u| term is (6), the R_u T/sqrt(n) term costs at most (C/n)(sum|S_v|)(sum R_u)T/sqrt(n)=O(T/n^(3/2)), and the 1/n term costs O(max|S_v| sum R_v/n)=O(T/n^(3/2)).

Second, occupying both endpoints means either taking edge uv or two distinct edges ua,vb with a,b outside {u,v}, a!=b. Thus

    J_uv = t w_uv Z_{u,v}
           + t^2 sum_(a,b outside {u,v}, a!=b) w_ua w_vb Z_{u,v,a,b}.

After multiplication by w_uv and summation, replace each Z_{u,v} and Z_{u,v,a,b} by Z at cost O(T/n^(3/2)). The single-edge absolute mass is sum w_e^2=O(1/n), and the two-edge mass is <=sum_(uv)|w_uv|R_u R_v <= (C/n)(sum R_v)^2=O(1/n). The signed two-edge sum, once Z is replaced, is

    sum_(uv) w_uv [(S_u-w_uv)(S_v-w_uv) - sum_a w_ua w_va].

The first product contributes O(T/n^(3/2)+T^2/n^2) by (6), sum w_e^2=O(1/n), max|S_v|=O(T/sqrt(n)), and sum|w_e|^3=O(n^-2). The absolute triangle sum is O(n^-3/2): for the symmetric nonnegative matrix A with entries |w_uv|, it is tr(A^3)/2 (up to the harmless orientation convention), bounded by (tr(A^2))^(3/2)/2 by the real eigenvalue power-sum inequality. Here tr(A^2)=2 sum w_e^2=O(1/n). Therefore

    sum_(uv) w_uv J_uv=t Z sum_e w_e^2+O(T^3/n^(3/2)).   (9)

Combining (7)-(9) proves Z'=(W+tK)Z+O(T^3/n^(3/2)) uniformly. Since Z(0)=1, |W|<=C, |K|=O(T^2/n), integration with the bounded integrating factor exp(-Wt-Kt^2/2) gives Z(1)=exp(W+K/2)+O(T^3/n^(3/2)). The main term is bounded away from zero; taking the log proves (3). This is a signed algebraic argument, not an absolute-cluster expansion at a high-degree hub.

## 4. Same-sign saddle to order 1/n

Use the positive-positive sign pattern, x_i=1/u_i^2, y=1/(u_1u_2), v_i=u_i-sqrt(n), T=1+|v_1|+|v_2|. The lemma applies because

    S_v=-x_i+delta_v(y-x_i),   v in lobe i,
    sum_v |delta_v(y-x_i)|=O(T/sqrt(n)).

(The central window may be shrunk to T<=n^(1/16) by a constant factor with no tail change.) Write V=v_1+v_2, Q=v_1^2+v_2^2. The elementary Taylor expansions of inverse and log yield, uniformly there,

    W=-m(x_1+x_2)+k y
      =-1+V/sqrt(n)+[-1-(3/2+A/2)Q+A v_1 v_2]/n
          +O(T^3/n^(3/2)),
    sum_e w_e^2=(1+2A)/n+O(T/n^(3/2)),
    sum_v S_v^2=[2+H_n(v_1-v_2)^2]/n+O(T^3/n^(3/2)).

For the last identity expand S_v^2: the baseline sum is 2/n+O(T/n^(3/2)); the cross term is bounded by O(n^-1 * sum delta_v * T/n^(3/2))=O(T/n^(3/2)); and (y-x_i)^2=(v_1-v_2)^2/n^3+O(T^3/n^(7/2)). Multiply by sum delta_v^2=n^2 H_n=O(n^2). Thus (3) and log(u_1u_2)=log n+V/sqrt(n)-Q/(2n)+O(T^3/n^(3/2)) imply

    log Phi=log(n/e)+2V/sqrt(n)
       +[-(2+A/2)Q+A v_1 v_2-3/2+A
                         -H_n(v_1-v_2)^2/2]/n
       +O(T^3/n^(3/2)).

Exponentiate. For the half-line laws under the n-th Gaussian tilt let ell=(log(8n)+s)/2. As established by Taylor and dominated integration in the linked connectivity proof,

    sqrt(n) E_+ v = 1/4+ell/2+o(1),
    E_+ v^2=1/2+o(1),  bounded moments of each fixed order,
    rho=I_-/I_+=exp(-s)/(8n)(1+o(1)),
    log M_n=(n/2)(log n-1)+ell-(log 2)/2+o(1).

All errors are uniform in bounded s. Independence gives E Q=1+o(1), E v_1v_2=o(1), E (v_1-v_2)^2=1+o(1). The integrated remainder is o(1/n), by Section 2 and bounded tilted moments. Hence

    E_(++) Phi/(n/e)=1+[2ell-1/2+A/2-H_n/2]/n+o(1/n).  (10)

The negative-negative expectation is O(n), enough for its order n^-2 sign probability.

## 5. Mixed-sign saddle and the exact hub product

For opposite signs all three edge weights are negative. Their difference from -1/n has total absolute sum O(T/sqrt(n)), since there are O(n) edges. The matching polynomial is uniformly Lipschitz in the sum of absolute weight differences on these bounded total-absolute-weight sets: its partial derivative with respect to w_uv is Z_(H-u-v), bounded by exp(constant). Thus to leading order it suffices to evaluate Z_H at constant weight -1/n. We prove uniformly

    Z_H(-1/n)=exp(-1-2A) P_n + o(1).                   (11)

Put epsilon=n^(-1/3) (any epsilon->0 with epsilon^-2/n->0 works). Let B={v:beta_v>=epsilon}, L its complement; |B|=O(1/epsilon). Edges between hubs have total weight O(|B|^2/n)=o(1), so can be omitted by the Lipschitz bound. The graph on L has maximum degree <=1+2epsilon n. Its matching polynomial differs from the product over all independent edge subsets (1-1/n)^m_L by O(epsilon+1/n): summing the weights of adjacent-edge conflicts gives at most exp(constant) times O(m_L max_degree/n^2). Consequently Z_L(-1/n)=exp(-m_L/n)+O(epsilon+1/n).

For each hub choose either no edge or one edge to L. If low-endpoint conflicts and collisions with the low-low matching are temporarily ignored, this contributes factor 1-d_(B->L)(v)/n. The total error of this relaxation is O(|B|^2/n+|B|/n): for two distinct hubs there are at most O(n) common low endpoints, and each conflict uses two edges of weight magnitude n^-2; for a hub-low and low-low conflict the total number is at most |B| sum_(x in L)deg_(H[L])(x)=O(|B|n). The absolute sum over all remaining choices is bounded by exp(total absolute edge weight). This argument is valid for signed sums by the triangle inequality. Omitting hub-hub edges or replacing d_(B->L)(v) by deg_H(v) changes the factor product by O(|B|^2/n) using bounded total absolute degrees, or the same telescoping estimate.

Since deg_H(v)=1+2delta_v and m_L/n=1+2A-sum_(v in B)deg_H(v)/n+O(|B|^2/n+1/n), the resulting product is

    exp(-1-2A) product_(v in B) [(1-2beta_v)exp(2beta_v)]
            +O(epsilon+|B|^2/n+|B|/n).

All factors have bounded absolute products (sum beta_v=2A and beta_v<=1). For v in L and epsilon<1/4, the factor is positive and its logarithm is O(beta_v^2). Their sum of absolute logarithms is O(epsilon sum beta_v)=O(epsilon), so including the low factors costs O(epsilon). This proves (11), with O(n^-1/3) error. No positivity is asserted for the hub factors. Combining the central-window Lipschitz bound with the tails and u_1u_2/n->-1 gives

    E_(+-) Phi/(n/e)=-exp(-2A)P_n+o(1),

and similarly for -+. The (++), mixed and (--) sign probabilities are (1+rho)^(-2), 2rho/(1+rho)^2, rho^2/(1+rho)^2. Apply (10), (11) and the displayed M_n asymptotic to (2); the resulting formula is precisely (1).

For the profile limit, for any fixed h the cut edges incident to the h selected highest-degree vertices are counted at most once except those with both endpoints selected, of which at most h^2 exist. Thus sum_(j<=h) beta_j<=A+h^2/n. Pass to the limit then h->infinity to get sum b_j<=alpha. The tail square sum of the decreasing finite profiles is at most (2A)^2/(h+1); the omitted product tail tends uniformly to 1 by the same small-factor log estimate. The claimed subsequential form follows.

## 6. Sharp minimization over all possible limiting profiles

This is a numerical-profile lower bound, with exact attainment for the single-star construction when 0<=alpha<=1. It is not a classification of global onset or arbitrary lobe sizes.

Fix alpha>=0 and s>=0. For any b_j in [0,1] with sum b_j<=alpha define

    L(b)=log2-1/2+alpha/2 - sum b_j^2/2
               - exp(-s)[1+exp(-2alpha) product_j (1-2b_j)e^(2b_j)]/4.

Among such profiles the smallest possible L is attained by filling mass alpha into floor(alpha) unit hubs and at most one fractional hub r=alpha-floor(alpha). Consequently, for every graph subsequence,

    lim n Delta_n(z_n(s)) >=
      log2-1/2 + r(1-r)/2
           - exp(-s)[1+(-1)^floor(alpha)(1-2r)]/4.       (12)

Proof: first truncate to finitely many b_j; the tail has vanishing square sum and product correction. With the total mass fixed, merge a,b if a+b<=1, or replace them by 1,a+b-1 if a+b>1. The square sum gains 2g, where g=ab or (1-a)(1-b) respectively. The product of the two linear factors loses 4g in both cases. Since their exponential factors preserve total mass, the change in L equals

    -g(1-p), p=exp[-s-2(alpha-a-b)] product_(other j)(1-2b_j)e^(2b_j).

Here p<=1 because sum of all other masses <=alpha-a-b and every |1-2b_j|<=1. Thus each compression weakly decreases L; compressing fractional pairs leaves at most one fractional entry. For a finite profile of mass m<alpha, increase its fractional entry b (or start a zero entry) until it reaches 1 or the budget is exhausted. With the others fixed and b in the permitted interval, derivative of L in b is -b(1-p(b)), where p(b)=exp[-s-2(alpha-b)] product_other (1-2b_j)e^(2b_j)<=1 by the same mass bound. Increasing b therefore cannot increase L; repeat to fill alpha. Continuity and tail convergence justify the infinite case. Substituting the concentrated profile proves (12). The rational algebra and both compression inequalities are kernel-checked in [MacroCut29.lean](../sims/MacroCut29.lean); the analytic mass argument is conventional mathematics.

When 0<=alpha<=1, (12) simplifies to

    L_star(alpha,s)=log2-1/2+alpha(1-alpha)/2-(1-alpha)exp(-s)/2.     (13)

At s=0 this is log2-1+alpha-alpha^2/2, strictly increasing on [0,1). Its unique root

    alpha_star_edge=1-sqrt(2log2-1)

lies strictly between 0.378 and 0.379. Hence if alpha_star_edge<alpha<=1, NO graph in the arbitrary equal-lobe k/n->alpha class can beat the clique at a fixed s>=0 in this transition window. In contrast the preceding sublinear-hub root alpha_* was between 0.35 and 0.36. The inequalities in Lean use logLower=842/1215 and logUpper=23581/34020, obtained from the first three terms of 2 atanh(1/3) and a geometric majorant of its positive tail.

## 7. Exact graph family attaining (13): 37.5% asymptotic edge connectivity

For n even and odd k<=n-1, in lobe 1 take F_1 to be a star with k+1 leaves and (n-k-1)/2 disjoint edges on the unused vertices. In lobe 2 take F_2 to be a path on k+2 vertices and the same number of disjoint edges. Let G be the complements inside both lobes and join the star center to each of the k internal path vertices of lobe 2. Every vertex has degree n-1: the center misses k+1 internal edges and receives k cross edges, each path port misses two and receives one cross edge, and every other vertex misses one and receives none. The graph is simple. If k/n->alpha<=1, its only nonzero macroscopic profile is beta_center->alpha; thus (13) is attained for every alpha in [0,1] by taking odd k nearest the desired scale (and k<=n-1). In particular all alpha<alpha_star_edge admit a fixed sufficiently small positive s giving strictly lower pressure below c_(n-1), since the established threshold asymptotic is 2sqrt(n/c_(n-1))-log(8n)=o(1).

For 0<alpha<1/2, this family has EDGE connectivity exactly k for all large n, but vertex connectivity exactly one. Indeed each internal lobe has minimum degree at least n-k-1. Any cut splitting a lobe into a and n+1-a vertices, 1<=a<=(n+1)/2, has at least a(n-k-a) internal crossing edges. The concave quadratic is minimized over this interval at an endpoint, and both endpoint values exceed k eventually because alpha<1/2. If a global nontrivial cut splits neither lobe it is precisely the interlobe cut of k edges. This proves edge connectivity k and connectedness. Deleting the star center separates the lobes, proving the vertex-connectivity assertion.

In particular alpha=3/8, s=1/250 give a strict below-threshold counterexample for every sufficiently large odd d with edge connectivity ~(3/8)d. Indeed exp(-s)>=1-s and the log upper bound give

    L_star(3/8,1/250) <= -4961/5443200 <0,

checked by the named Lean declaration star37_5. This improves the previous 35% lower construction for EDGE connectivity. The earlier 35% VERTEX connectivity result remains the stronger conclusion in that separate metric. The sharp upper boundary in (13) is for equal-lobe k/n in [0,1], not an unconditional upper bound on the edge connectivity of counterexamples: alpha>1 can represent a nonminimal partition, and arbitrary lobe structures and activity scales remain outside the theorem.

## 8. Finite exact replay and limitations

[macro_cut29.py](../sims/macro_cut29.py) evaluates the exact star-cut polynomial via missing-edge matching counts and a clique recurrence, independently comparing 45 instances (n=2,4,6,8,10, all odd k<=n-1, z=1/3,1,5/4) with literal graph vertex-deletion over the complete adjacency masks and checking regularity. All pass. The exact forbidden polynomial of the star is (1+(k+1)t)(1+t)^((n-k-1)/2). The path coefficients are binom(k+2-r,r); summing deletion of every internal path vertex gives (k-2r)binom(k+2-r,r)+2binom(k+1-r,r-1), by counting unoccupied internal vertices in each path matching. The independent edge factor is unchanged. At most one cut edge can appear, so Z_G=Z_A Z_B+z Z_(A-center) sum_(ports p) Z_(B-p). The optional mpmath diagnostic through n=4096 converges toward (13) at the prescribed activity, but is not part of its proof.

All nine named Lean scalar declarations in MacroCut29.lean passed the ordinary kernel with only propext, Classical.choice, Quot.sound in the dependency reports (Lean 4.36.0-rc2). The graph, Gaussian and asymptotic analysis is not end-to-end formalized. This is a new complete companion theorem at author level, requiring independent mathematical review and scoped novelty before stronger classification. It does not change the verified original count, resolve the even-degree question, or claim a global optimal family.
