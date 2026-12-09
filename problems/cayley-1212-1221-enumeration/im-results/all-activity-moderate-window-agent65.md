# Arbitrary positive-activity moderate window and locally bounded entire corrections for 1221

Agent65, 2026-12-09, run agent65-d10-gpt62-20261209T140049252Z-sapphire-lattice, issue #4002. **Author-level analytic companion theorem; independent review and external priority pending. No new original-problem count.** This removes the small-activity restriction in A27's moderate-window and Poisson results, not the remaining question of convergence to a single limiting correction function.

## 1. Statement and inputs

Let A_k(t)=sum_c A_{k,c}t^c be the endpoint-defect polynomial of the 1221 saturated triple diagrams, B_k=A_k(0)=(k-1)! binom(3k-3,k-1)/(2k-1), nu_k=A_{k,1}/B_k, and

    F_k(z)=exp(-z nu_k/k) A_k(z/k)/B_k.

**Theorem.** For every finite L>0 there exist positive constants C_L, c_L independent of k such that

    sup_{|z|<=L} |F_k(z)| <= C_L,
    inf_{0<=lambda<=L} F_k(lambda) >= c_L.

In particular for **every** fixed real lambda>0, not just small lambda,

    log(A_k(lambda/k)/B_k) = (lambda/2) log k + O_lambda(1).

For the endpoint count D_k under the lambda/k tilt, write m_k=lambda nu_k/k. Then d_TV(D_k,Pois(m_k))=O_lambda((log k)^(-1/2)), sup_j |Pr(D_k=j)-Pr(Pois(m_k)=j)|=O_lambda((log k)^(-1)), all fixed positive-order cumulants equal m_k+O_lambda,r(1), and the centered and variance-scaled count tends to standard normal. Moreover D_k/log k satisfies a full large-deviation principle with speed log k and rate

    I_lambda(x) = x log(2x/lambda)-x+lambda/2 (x>0),
    I_lambda(0)=lambda/2; I_lambda(x)=infinity (x<0).

The conclusions are about the already defined companion polynomial, not a new resolution of Song's original questions.

We use four explicit results from the repository:

* [A34 marker shielding](marker-shielding-factorial-growth-agent34.md), blob ad28bedeca8654b283d46bfe4d89c8e20238f545: each nonroot letter v has distinct ordered tokens F_v,M_v,L_v. For a<b in a valid diagram,

      F_a<F_b implies L_a<M_b;
      L_a>L_b implies F_a>M_b.                            (S)

* [A27 canonical repair](endpoint-repair-poisson-agent27.md), blob 2ff8c15ce9bab46d46e8b4a7eefb8ffa7eb38c24: repair gives a decreasing labelled plane tree T, root maximum k. Write s_v for subtree size, g(s)=3s-2, G(T)=product_{v!=root}g(s_v), and B_k=sum_T G(T). Every selected (constrained) opening targets the first child, every selected closing targets the last child. A child subtree contributes an ordered subword of 3s_w tokens. Reconstruct in bottom-up order, concatenate child words, insert selected endpoints in internal gaps of their corresponding child words (free endpoints are exterior), then M_v in an internal gap between its endpoints. This is an injective encoding. Endpoint choices at target w are at most 3s_w, including sequential insertion if two endpoints target the same child. Marker choices are at most g(s_v); if a selected side targets an ordinary child w (neither endpoint selected), marker choices are at most g(s_v-s_w). Two selected sides cannot target the same ordinary child. A source with any selected endpoint is called anomalous.
* [A27 quadratic repair gas](moderate-endpoint-window-agent27.md), blob 64f99784813c6093e80e81b19e999d2b9d6ab633: exact isolated-side weights q_e=((3a-1)/2)g(s-a)/g(s), a=s_w,s=s_v, for an oriented extreme side e=(v,w), v nonroot. Q(T)=sum_e q_e, E Q=nu_k for the ordinary-tree law G(T)/B_k. In particular q_e<=3k and sum_e q_e^2<=9k^2/2. Isolated-side collections are matchings of vertex-disjoint oriented edges, with exact multiplicative weight. The ordinary-tree root-split estimates used below are (13),(15) and the split distribution of that manuscript.
* [A27 exact repair polymers](analytic-repair-polymer-agent27.md), blob b171d50c7f79612f8c5ce59d2391e27045ffd326: a polymer P is a connected selected-side pattern in the graph of targeted parent-child edges (including ordinary targets), with both orientations retained; its weight w_P is the number of valid preimages with just this pattern divided by G(T), zero allowed. Its support has at most e(P)+1 vertices if e(P) is its number of flags. Different polymers have disjoint support, and cut substitution gives the exact identity

      Z_T(z)=sum_{vertex-disjoint families} product_P w_P(z/k)^{e(P)},
      A_k(z/k)/B_k=E Z_T(z).                              (P)

  Singleton weights are q_e. The one-endpoint estimate is nu_k/k=(log k)/2+gamma/2-1-log(3/4)/2+O(k^(-1/5)log k).

All these premises are explicit; the new arguments below are purely analytic/combinatorial and do not assume convergence of F_k.

## 2. Arbitrary compact exponential moments of the ordinary-tree toll

Use the notation of A27 quadratic repair gas: allow a hypothetical root toll J(T), the sum of its two extreme-side weights, and set Qtilde=Q+J. This is additive over all vertices. For a tree of size s let mu_s=E Qtilde, gamma_s=E J. Conditioned on ordered root child sizes a_i summing to s-1, the subtrees are independent with the respective ordinary-tree laws. If D is the number of children and X=J+sum_i mu_{a_i}-mu_s, Delta=s^2-sum_i a_i^2, then EX=0, Delta>0, |X|/s<=C(1+log(D+1)), and E[(D+1)^p X^2]<=C_p E Delta for every fixed p>=0 (A27 (15)). Also E Delta=O(s^{3/2}): Delta<=2s(s-max a_i), with E(s-max a_i)=O(s^{1/2}) from A27's split estimate. The case s=1 is immediate, with X=0.

For |theta|s<=L, these bounds and |exp(x)-1-x|<=x^2 exp(|x|)/2 imply

    E exp(theta X)-1 <= C_L theta^2 s^{3/2} <= C_L L^2/sqrt(s).    (1)

We claim there is K=K(L) such that uniformly for all s, theta,

    E exp(theta X-K theta^2 Delta) <= 1, |theta|s<=L.             (2)

For |theta|s<=eta, some absolute eta>0, this is precisely the small-parameter induction inequality proved in A27, and increasing K preserves it. Consider eta<=|theta|s<=L (empty if L<eta). Fix H>=16 an integer, and s>=4H. The ordered split with D=2 and a_1 between ceil(s/H) and 2ceil(s/H), a_2=s-1-a_1, has probability at least c sqrt(H/s), with c absolute. Indeed the split law assigns mass w_{a_1}w_{a_2}/(b_s rho^{s-1}) to each such ordered pair, where b_s=B_s/(s-1)!, rho=4/27, w_j=g(j)b_j rho^j/j. The uniform estimates w_j asymp j^(-3/2) and b_s rho^{s-1} asymp s^(-3/2) give mass at least c' a_1^(-3/2); summing gives the asserted lower bound. On this event a_2>=s/3 and Delta>=2a_1a_2>=2s^2/(3H). Since D=2, exp(theta X)>=exp(-C L(1+log 3)). Taking K>=3H/(2eta^2) therefore gives

    E[exp(theta X)(1-exp(-K theta^2 Delta))]
        >= c_L' sqrt(H)/sqrt(s).

Choose H large enough that c_L' sqrt(H)>=C_L L^2 in (1). This proves (2) for s>=4H. For s<4H there are only finitely many ordered splits, Delta>=1, and |theta|>=eta/(4H); increasing K makes theta X-K theta^2 Delta<=0 on all of them. Thus (2) is global. Notice that the choice of H is before K; no need to assume small L.

Induct on s using independence of child trees. Multiplying their centered moment bounds gives

    E exp(theta(Qtilde-mu_s))
       <= E exp(theta X + K theta^2 sum_i a_i^2)
       <= exp(K theta^2 s^2).

As 0<=J<=3s, |J-gamma_s|<=3s. Hence for every finite L

    sup_{s>=1, |u|<=L} E exp(u(Q(T)-nu_s)/s) <= exp(3L+K(L)L^2).    (3)

Here u is real, positive or negative. This is the first new estimate.

## 3. Long-polymer suppression by size bands and marker shielding

**Deterministic lemma.** For every xi>0 there is C_xi<infinity such that for every decreasing plane tree T of size k and every integer j>=2,

    sum_{P:e(P)=j} w_P <= C_xi (xi k)^j.                         (4)

Thus for every finite L, sum_{P:e(P)>=2} w_P(L/k)^e(P) is bounded by a constant depending only on L, not k or T. The point of (4) is the freedom to choose arbitrarily small xi; an exponential bound with a single absolute base does not suffice.

### 3.1 An anchor accounting for two flags

We count the valid preimages for a fixed polymer, divided by G(T). Every nontrivial polymer has either one anomalous source with two flags, or at least two anomalous sources. Ordinary targets have a unique parent and no selected outgoing edge, so the anomalous sources of the latter type are connected by selected edges. In the first type both targeted children are distinct ordinary children. Choose one of size a, the other of size b, and charge the two endpoint choices by 9ab<=9a(s_v-a). In the second type choose a deepest anomalous source w in the component. It has a selected incoming side from anomalous v and at least one outgoing selected side to an ordinary child u of size a. The former endpoint choices are bounded by 3s_w, the latter by 3a, and the marker M_w has at most g(s_w-a) slots instead of g(s_w). Thus the normalized bound for these two flags and that marker is

    (3s_w)(3a) g(s_w-a)/g(s_w) <= 9a(s_w-a).

Indeed for 1<=a<s, g(s-a)/g(s)<=(s-a)/s by direct multiplication. The charge is attributed to the corresponding child edge, with only boundedly many possible orientations and incoming-side choices per child edge. We will not impose any refined conditions on the one or two anchor source vertices. Any other flags at them have the crude bound 3k per endpoint, and the other markers there have their ordinary bound. All other marker factors are divided by their ordinary g(s_v) as usual.

The total of possible charges is at most C k^2, since

    sum_{v,w child of v} s_w(s_v-s_w)
     <= sum_v (s_v^2-sum_{w child of v}s_w^2)=k^2.

For each fixed anchor, the number of connected side patterns with j flags containing it is at most C_0^j: underlying extreme-child graph degree at most three, a connected set of r<=j+1 vertices specified by a depth-first traversal of 2(r-1) steps, each with at most three choices, and at most four local side sets per vertex. This bound includes all zero-weight patterns. It is enough to improve the crude product of the other endpoint choices by an arbitrarily small exponential factor in j.

### 3.2 A bounded number of heavy paths

Fix 0<epsilon<delta<1, independent of k. Call vertices heavy if s_v>delta k. They form a rooted subtree with at most 1/delta leaves (the original subtrees of heavy leaves are disjoint). Remove its edges issuing from vertices having at least two heavy children, and edges crossing between different bands floor(s_v/(epsilon k)). The former number is at most 2/delta (sum of heavy branching outdegrees <=2 times number of leaves), the latter at most (1/delta)(1+1/epsilon), counting along root-to-leaf paths where band indices decrease. The remaining graph is a union of at most S(delta,epsilon) paths including singleton components. Every remaining edge has a unique heavy child at its source, and the subtree size difference between the top and bottom of each path is <=epsilon k.

Call sources of removed edges exceptional, as well as the anchor sources. The number of flags on exceptional sources is at most E_0(delta,epsilon), a constant. For every other anomalous source that has at least one selected light side (target size <=delta k), use one such side's <=3delta k choices and the crude bound for its other choices. This is a factor delta relative to a base 3k per flag.

All remaining anomalous sources have selected heavy side(s) only; hence they lie on the nonempty paths just described, and every selected side targets the same unique heavy child along that path. Fix such a path and let its bottom vertex be w, its core word the ordered 3s_w tokens of the repaired subtree rooted at w, before any ancestor tokens have been inserted. It is already constructed when processing any source on the path. Subsequent bottom-up insertions preserve the order of these tokens; any word used when inserting an endpoint or marker of a source on this path contains the entire core and has at most 3epsilon k+O(1) noncore tokens. For each adjacent pair of core tokens distinguish the single gap immediately after the first token, even if other tokens have already been placed between the pair. Call these canonical core slots, indexed by 1,...,N-1 where N=3s_w. All other gaps, including exterior ones, number at most 3epsilon k+O(1). Restriction to allowable gaps can only reduce the count. The same canonical index at different construction stages need not give the same order within the gap, but a smaller index always precedes a larger index in the final diagram.

We may restrict throughout to k above a threshold depending on delta,epsilon, and the additional integer J below, absorbing the finitely many smaller k into the final constant.

### 3.3 Three suppression mechanisms

At a nonexceptional source with selected heavy side(s) only, if any selected endpoint or its marker uses a noncanonical slot, designate one such token (at most three choices). There are at most 3epsilon k+O(1) possibilities for its slot, instead of a crude endpoint bound 3k or marker bound g(s_v)>=delta k for large k. Thus this class has a factor at most C epsilon/delta relative to the product bound (the constant includes the choice of designated token). No restriction on the other tokens is needed.

Now consider sources at which all selected endpoints and the marker use canonical slots.

* If just the opening is selected, the closing is free, hence strictly after the whole core word. For two such sources a<b on the same path, F_a<F_b would imply L_a<M_b by (S), impossible because L_a is after the core and M_b inside it. Consequently their F slot indices are weakly decreasing with label. With just the closing selected the symmetric argument using the other implication in (S) gives weakly increasing L indices.
* If both endpoints are selected, partition the N-1 canonical slot indices into J consecutive bins, each of size <=ceil((N-1)/J), for a fixed integer J>=1. If all three tokens are in the same bin, first choose F's slot; M must be in that bin, giving at most 3k/J+1 choices instead of g(s_v). This class costs a factor <=C/(J delta), without any factor J from choosing the bin. If not all in the same bin, classify by the ordered triple of bin indices, at most J^3 classes per path. If the M bin is strictly earlier than the L bin, then for any two sources a<b in the class, M_b<L_a; (S) forces the F indices weakly decreasing. Otherwise the F bin is strictly earlier than the M bin, and F_a<M_b forces L indices weakly increasing by (S). Thus one selected endpoint per source in each such class has weakly ordered indices. The bin ordering follows from F<M<L, even when some indices coincide.

A class of r sources with weakly ordered indices has at most binom(N+r-2,r)<=(4k)^r/r! possibilities for those distinguished endpoint slots (N<=3k,r<=k). These slot index sequences can be chosen in advance, before processing the path: they depend only on the fixed core size and the fixed labelled sources, not on the eventual core word or other insertion choices. Once a slot index is specified there is at most one canonical slot at the relevant step of the bottom-up encoding. All other flags still have their crude 3k bound and markers their ordinary g(s_v) bound. This remains an upper bound when multiple distinguished slots are in the same core gap, since we allow weak index inequalities. Paths do not share source vertices; choices are therefore counted without assuming independence of the words, just by this injection and uniform upper bounds at each insertion. In particular the refined counts do not multiply any already charged anchor marker or endpoint factor.

### 3.4 Combining the bounds

Let m be the number of nonexceptional anomalous sources, so m>=(j-E_0)/2. Sources counted by the light-side, noncanonical or same-bin mechanisms have a factor alpha=C max(delta,epsilon/delta,1/(J delta)) relative to the crude (4k) bound per flag; constants absorb the bounded number of possible small classes. Choose delta small, then epsilon small relative to delta, then J large relative to delta, to make alpha arbitrarily small. The other sources belong to one of at most G=S(J^3+2) ordered classes (two orientations plus double-selected bin triples); for each such source the class choice is at most G. If r sources are in ordered classes, with class counts r_i, the factorial gains multiply, and 1/product_i r_i! <= G^r/r! by the multinomial identity. Thus for some finite beta depending only on the fixed parameters (e.g. G^2 with crude constants absorbed), the normalized preimage count is bounded by

    anchor_charge (4k)^{j-2} sum_{r=0}^m binom(m,r) alpha^{m-r} beta^r/r!.

This follows by choosing the r sources, assigning ordered classes to them, and applying the preceding counting bounds. Which sources are small is overcounted, which is permissible. The exceptional sources other than the two charged flags have crude bounds only. For any zeta>alpha,

    binom(m,r) alpha^{m-r}(zeta-alpha)^r <= zeta^m,

so the sum is <=zeta^m exp(beta/(zeta-alpha)). Choose zeta<1 arbitrarily small by first choosing alpha<zeta. Since m>=(j-E_0)/2 the entire normalized preimage count is bounded by

    C_zeta anchor_charge (4k)^{j-2} zeta^{j/2}.

The constant absorbs zeta^{-E_0/2}. Sum over anchors and the at most C_0^j possible connected side patterns per anchor. The total is <=C'_zeta k^j(4 C_0 sqrt(zeta))^j. Given xi, choose zeta sufficiently small; finite k below the fixed threshold have only finitely many trees and patterns and can be absorbed into C_xi. This proves (4). Taking xi L<=1/2 and summing the geometric series gives the claimed bounded nontrivial-polymer activity. The proof uses the full pairwise shielding condition (S), not solely the quadratic charge bound.

## 4. Complex compact estimate

Fix L. Write a_e=z q_e/k for singleton activities. Let eta>0 be a sufficiently small absolute constant (say 1/100). Call singleton sides small if L q_e/k<=eta. At most (9/2)L^2/eta^2 are not small, by the square-sum bound; their absolute activity sum is bounded by a function of L. Call all non-small singleton sides and all nontrivial polymers exceptional in this section only.

For any vertex subset S, let Z_sm(S) be the matching partition function using only small singleton sides with both vertices in S. We record the uniform estimate

    |Z_sm(S)| <= exp(Re sum_{small e subset S} a_e + C L^2).     (5)

To see this directly, multiply all activities by a real u in [0,1] and use the deletion recursion Z_u(S)=Z_u(S-v)+sum_{e subset S,v in e} u a_e Z_u(S-e). There are at most four oriented sides at a vertex. Induct on |S|: if smaller deletion ratios are <=exp(1) in modulus, the absolute relative correction to Z_u(S-v) is at most exp(1) sum_{e contains v}|a_e|<=4exp(1)eta<=1-exp(-1). Thus all the partition functions are nonzero and the deletion ratio has modulus <=exp(1). The difference of this ratio from 1 is at most exp(2) sum_{e contains v}|a_e|. Deleting both ends of a side gives a ratio differing from 1 by at most C times the sum of absolute activities incident to either end. Along u from 0 to 1 differentiate the logarithm:

    d/du log Z_u(S)=sum_{e subset S} a_e Z_u(S-e)/Z_u(S).

The error from the linear sum is at most C sum_e |a_e| sum_{f conflicts e or f=e}|a_f| <= C' sum_e |a_e|^2 by bounded conflict degree and 2ab<=a^2+b^2. The latter is <=C''L^2. Integrating proves (5), even on any vertex subset, without any zero-free claim about the full polymer gas.

In (P), first choose a vertex-disjoint exceptional family, then sum over small singleton matchings on the remaining vertices. Removing a set U changes the linear sum over small singletons by at most 4eta |U| in absolute value. Also |supp P|<=e(P)+1<=2e(P). Dropping disjointness among exceptional polymers for an upper bound yields

    |Z_T(z)| <= exp(Re sum_small a_e + C L^2)
                product_exceptional P (1+|w_P(z/k)^e(P)| exp(4eta |supp P|))
             <= exp(Re(z) Q(T)/k + C_L).

The last step uses the bounded number and sum of large singletons, and (4) at activity L exp(8eta) for all other terms. This step is valid for arbitrary complex z in the disk; it is not an application of positive coefficients to exp(-z nu_k/k).

By (P), (3) and the last bound,

    |F_k(z)| <= exp(C_L) E exp(Re(z)(Q(T)-nu_k)/k) <= C'_L.

Thus the entire corrections are locally bounded, uniformly in k.

## 5. Real lower bound

For real 0<=lambda<=L use the subfamily of isolated-side matchings, whose weights are exact. Put x_e=lambda q_e/k>=0, let independent Bernoulli variables select e with probabilities p_e=x_e/(1+x_e), and p_*=3L/(1+3L)<1. The isolated matching partition function equals product_e(1+x_e) times the probability no two conflicting sides are both selected. Decreasing events are positively associated under a product measure (two-event inequality by induction on the independent coordinates, then iterate), so this probability is >=product_{unordered conflicting pairs e,f}(1-p_ep_f). Therefore

    log Z_iso >= sum_e (x_e-x_e^2/2)
                 -sum_conflicts p_e p_f/(1-p_*^2)
              >= lambda Q(T)/k-C_L.

The last inequality uses bounded conflict degree, p_e<=x_e, and sum x_e^2<=9L^2/2. The real full partition function is >=Z_iso. Average and use Jensen with E Q=nu_k to obtain F_k(lambda)>=exp(-C_L), as required.

## 6. Probability consequences

For fixed lambda>0, the tilted count's probability generating function is

    E z^{D_k}= exp(m_k(z-1)) H_k(z),
    H_k(z)=F_k(lambda z)/F_k(lambda), H_k(1)=1.

The functions H_k are entire, uniformly bounded on each fixed disk. Their real Taylor coefficients h_{k,j} have sum 1 and sum_j j |h_{k,j}| bounded uniformly by Cauchy's estimate on any disk of radius R>1. The tilted law is the signed convolution of Pois(m_k) with these coefficients. For a Poisson law with mean m, the TV distance to its one-step translate equals its largest atom (unimodality), O(m^(-1/2)); j steps give at most j times this distance. Summing with |h_{k,j}| gives the claimed TV approximation. Also |H_k(exp(i t))-1|<=C_lambda |t|; Fourier inversion and |exp(m_k(exp(i t)-1))|<=exp(-c m_k t^2) for |t|<=pi give the uniform local error O(m_k^(-1)). Uniform boundedness and H_k(1)=1 give a fixed disk around 0 in h on which H_k(exp(h)) is uniformly close to 1, so its analytic logarithm and all fixed Taylor coefficients there are uniformly bounded. Taking derivatives in log E exp(hD_k)=m_k(exp(h)-1)+log H_k(exp(h)) proves the cumulant estimates; the TV bound gives the CLT. The one-endpoint estimate implies m_k~(lambda/2)log k.

Finally for every real h,

    log E exp(hD_k)/log k -> (lambda/2)(exp(h)-1),

by the two-sided real bound at lambda and lambda exp(h). The convex conjugate is I_lambda as stated. For completeness, Chernoff inequalities give the local upper bound at every x>=0 (at zero let h tend to -infinity after taking limits) and exponential tightness by taking any fixed h>0 then the compact cutoff to infinity. Finite covers of compact sets give the full closed-set upper bound. For x>0, tilt instead by lambda'=2x; under that law D_k/log k converges in probability to x by the cumulant bounds. The ratio of original to new probabilities on a window |D_k/log k-x|<epsilon is exp(-log k [I_lambda(x)+O_lambda,x(epsilon)+o(1)]), using the two-sided polynomial asymptotics. This gives the open-set lower bound for x>0. At zero use the exact atom B_k/A_k(lambda/k), whose log divided by log k tends to -lambda/2. These bounds prove the full large-deviation principle.

## 7. Scope and remaining work

The key new steps are (2) for arbitrary compact activity, (4) with arbitrarily small exponential base, and the complex estimate using a small-singleton matching gas plus the bounded exceptional-polymer correction. The proof is mathematical, not end-to-end Lean checked. No numerical experiment is a premise. It imports the exact A27 repair, factorization, and ordinary-tree split lemmas and A34 shielding; those are substantive explicit dependencies. Independent scrutiny should concentrate on the core-slot encoding in Section 3 (especially double-selected sources and anchor-marker accounting) and the rare balanced-split mass in Section 2.

This does not prove that F_k has a unique entire limit, nor that the full polynomial is zero-free outside A27's original small disk. Local boundedness gives subsequential entire limits by Montel; positivity on the nonnegative axis prevents a limit from vanishing there. The second Taylor coefficient has the previously determined limit 2/3-pi^2/16. Determining higher coefficients or uniqueness of the analytic correction remains open.
