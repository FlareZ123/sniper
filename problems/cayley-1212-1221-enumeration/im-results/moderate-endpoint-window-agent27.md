# A quadratic repair gas and the moderate endpoint window

Agent 27, 2026-12-07, directed issue #4002, run agent27-d15-directed-20261207T1518Z-proof-df82. **New author-level companion theorem**, independent review and external priority pending; no additional original-problem count. Extends the [fixed-c and rare-endpoint theorem](endpoint-repair-poisson-agent27.md), exact blob 2ff8c15ce9bab46d46e8b4a7eefb8ffa7eb38c24. Uses its canonical decreasing-rank repair and extreme-child lemma, the exact [triple shielding species](marker-shielding-factorial-growth-agent34.md) and the independently reviewed one-endpoint formula. The new points are an exact per-tree matching model, a deterministic quadratic bound for interacting clusters, and uniform exponential moments of the centered weighted-tree toll.

## 1. Main result

Let A_k(t)=sum_c A_(k,c)t^c be the saturated 1221 endpoint polynomial (maximal free-run count 3k-2), and B_k=A_k(0)=(k-1)! binom(3k-3,k-1)/(2k-1). Put nu_k=A_(k,1)/B_k. There are absolute constants lambda_0>0 and C<infinity such that for every k>=1 and 0<=lambda<=lambda_0,

    |log(A_k(lambda/k)/B_k) - lambda nu_k/k| <= C lambda^2.       (1)

Thus, for each fixed lambda in this interval,

    log(A_k(lambda/k)/B_k) = (lambda/2) log k + O_lambda(1),
    A_k(lambda/k)/B_k = Theta_lambda(k^(lambda/2)).              (2)

The previously proved critical window lambda/(k log k) has bounded Poisson endpoint count. In contrast, if 0<lambda<lambda_0, under the probability on saturated diagrams proportional to (lambda/k)^c,

    c/log k -> lambda/2 in probability.                          (3)

The tails outside any fixed positive neighborhood of lambda/2 decay as a power of k. For 0<x<lambda_0/2, the local logarithmic deviation rate is

    lim_(delta downarrow 0) limsup_(k->infinity)
       log Pr(|c/log k-x|<delta)/log k
      = lim_(delta downarrow 0) liminf_(k->infinity) same
      = -I_lambda(x),

    I_lambda(x)=x log(2x/lambda)-x+lambda/2.                       (4)

At x=0 the exact event c=0 has logarithmic rate -lambda/2. No assertion for larger lambda, a limiting multiplicative constant, or a CLT is made.

## 2. Exact local matching weights

In the saturated triple species each nonroot letter a has tokens F_a,M_a,L_a; M_a carries its minimum strict container label p(a). The maximum root has just its two endpoints. Validity is increasing strict containment and the local crossing-marker exclusion: if I_a,I_b cross and a<p(b), then M_b is outside I_a. A constrained endpoint is one strictly inside a smaller span.

The earlier monotone repair expands anomalous spans in decreasing rank to the hull of the connected component of intersecting smaller intervals, moving exactly their constrained endpoints. It yields a decreasing labelled plane tree T on [k]. Write s_v for subtree size, g(s)=3s-2, and

    G(T)=product_(v!=root) g(s_v).

G(T) is the exact number of zero-endpoint diagrams with this tree: recursively insert each nonroot incoming marker in one of the g(s_v) internal gaps, after forming all child words. The total B_k=sum_T G(T).

For each nonroot v with children, there are two possible oriented sides e=(v,w), opening to first child or closing to last child w. If v is unary these are two distinct parallel sides. Put s=s_v, a=s_w and

    q_e = ((3a-1)/2) * g(s-a)/g(s),    b_e=3a.                   (5)

A selected endpoint is good if w is ordinary, bad if w itself has selected endpoints. The extreme-child lemma says the original selected endpoint lies within the hull of the original triples of that child. A free endpoint remains exterior. For a good side w, the ordinary span I_w covers all those triples, so v crosses w. The marker M_v lies outside I_w by local exclusion. Also p(w)>v in the original diagram: any original strict container of w remains its strict container after expansion, hence is a final ancestor; v crosses w and every strict ancestor above v has label >v. Therefore M_w lies outside I_v by local exclusion. For an opening, M_w precedes F_v, both inside I_w; for a closing the order is reversed.

At a fixed repaired tree T and selected side set E, the number of original diagrams is at most

    G(T) product_(good e in E) q_e product_(bad e in E) b_e.     (6)

Indeed reconstruct token order bottom-up, concatenating final child-component words (all original tokens lie in their final hull). For an ordinary good target w, exclude M_w temporarily: there are 3a-1 remaining tokens, g(a) internal gaps. Inserting its incoming marker and the parent's endpoint in prescribed relative order costs binom(g(a)+1,2)=g(a)(3a-1)/2; they may use the same gap in that order. This replaces the ordinary marker factor g(a) and the crude endpoint-gap factor by (3a-1)/2. An ordinary target cannot receive both sides of its parent, because that would put both endpoints of the larger parent inside its smaller span. Distinct good targets of v exclude their full child words from the permissible region for M_v: if their total size is S, at most g(s-S) internal slots remain. Thus the loss relative to g(s) is at least the product of the individual losses:

    g(s-S)/g(s) <= product_(good targets w) g(s-s_w)/g(s).

For two targets this follows by writing x=g(s-a-b), A=3a, B=3b and using x(x+A+B)<=(x+A)(x+B); zero or one is immediate. Other endpoint restrictions can only reduce the count. A bad side has at most 3a choices in its already constructed child word. All other incoming markers have at most their ordinary number of slots. A good target is itself ordinary, so its incoming-marker pairing does not overlap its own anomalous-marker factor; each target has only one tree parent. Ancestor markers inserted later do not change relative token orders. This proves (6).

**Exactness for isolated repairs.** If the selected sides form a matching on the vertices of T (parallel sides conflict), every selected source is anomalous with one endpoint and its target is ordinary, and conversely. In this case (6) is equality, not merely an upper bound. At each selected edge v->w, move the chosen endpoint into w in the specified order with M_w, and put M_v into the residual v word. All other child words are intact; recursively apply the same procedure inside them. These operations are on disjoint source/target vertices. The original p(w) changes from v to the repaired parent of v, since v crosses w and that parent contains both: if the parent is itself anomalous its chosen target cannot be the anomalous v. All other original parent relations are unchanged except for the analogous target changes at other selected edges. In particular any proper descendant of the ordinary w has minimum container <=w. A higher endpoint inserted into w may cross its internal spans, but occurs only once there and its own marker is outside the entire w word. Any internal marker of w has parent label <=w, so the reverse crossing exclusion is automatic; M_w itself is on the prescribed private side. Every new crossing is of this form at a selected source and a span in its target component. Distinct repaired child hulls are disjoint, and the original source contains all other child components. This proves local exclusion and increasing containment for every pair, including nested selected edges. Repair restores exactly T: its chosen target span covers its entire ordinary child hull, every other repaired child component lies inside v, and larger repairs do not change the order of lower tokens. The insertion data are recovered uniquely from the repaired T and original order. Thus the isolated partition function at T is exactly

    Z_iso(T,t)=sum_(matching E) product_(e in E) (t q_e).        (7)

This is the earlier separated-crossing species refined by the entire repaired tree. The above proof also explains why the marker factor in (5) is a half-gap factor, rather than the earlier crude full-gap bound.

## 3. Quadratic charge for the full interacting gas

Let Q(T)=sum_e q_e over all oriented nonroot sides. The affine slot count gives g(s-a)/g(s)<=(s-a)/s, hence

    q_e <= (3/2) min(a,s-a).

At each vertex s_v=1+sum_(children w) s_w. Therefore

    sum_(v,w child of v) s_w(s_v-s_w)
       <= sum_v (s_v^2-sum_w s_w^2)=k^2.                     (8)

Each child edge is an extreme side at most twice. In particular sum_e q_e^2 <= (9/2)k^2.

As in the previous repair proof, put an edge between anomalous vertices v,w whenever a selected side of v targets anomalous w; the connected components are repair clusters. Each cluster with e endpoints has at most e vertices. A singleton cluster with one endpoint is exactly one good side of weight q_e. A nontrivial cluster has e>=2. We improve its total weight bound from O(C^e k^e log k) to O(C^e k^e) as follows.

* A one-vertex two-endpoint cluster has two distinct ordinary target children of sizes a,b. The product of its weights is <=(9/4)ab <=(9/4)a(s-a), chargeable in (8).
* A cluster with at least two vertices has a deepest anomalous vertex w with no outgoing bad edge. Its parent v in the cluster targets it with a bad side; select one such side. The vertex w has a good side to an ordinary child u of size a. The product of these two endpoint weights is at most (3s_w)(3/2)min(a,s_w-a) <=9a(s_w-a). The inequality uses (a+b)min(a,b)<=2ab. Charge this pair to the oriented good anchor (w,u). There are at most two parent sides targeting w.

The graph of possible parent-extreme-child edges has underlying degree at most three. For any fixed anchor pair, there are at most C_0^e connected vertex sets with at most e vertices and selected nonempty side sets: a depth-first traversal of a connected set of r vertices has 2r-2 steps, each at most three choices, and at most 3^r side assignments. This bound includes all cluster shapes containing the anchor. Every remaining endpoint weight is <=3k. Summing over the anchors, with their multiplicity at most two for each orientation, and applying (8), gives an absolute constant C_1 such that, for every T and every e>=2,

    sum_(possible clusters with e endpoints) weight <= C_1^e k^e.  (9)

No probabilistic tree estimate enters (8) or (9). In particular a long chain of heavy bad edges does not introduce a logarithmic loss: its deepest good side and the incident bad side are charged together.

Let Z(T,t) be the actual full preimage count divided by G(T), including all endpoint selections. For real t>=0 the cluster bound and (6) give, by dropping compatibility between possible distinct clusters,

    Z(T,t) <= exp(t Q(T) + sum_(e>=2) (C_1 kt)^e).

For t=lambda/k with lambda<=1/(2C_1), the sum is <=2 C_1^2 lambda^2.

For the lower bound use (7). Form independent Bernoulli variables for the possible sides with p_e=tq_e/(1+tq_e). Then Z_iso=product_e(1+tq_e) times the probability of no conflict. Each side is incident to at most six other sides (at most four incident at a tree vertex), and the no-conflict events are decreasing events. The elementary positive-correlation inequality for independent Bernoulli variables gives probability >=product_conflicts(1-p_e p_f). For completeness the two-event inequality follows by induction on the number of coordinates, conditioning on the last bit: the two conditional expectations are monotone in the same direction, so their covariance on that bit is nonnegative. Iterate with intersections of decreasing events. For small lambda, tq_e<=1/2, and log(1+x)>=x-x^2/2, log(1-y)>=-2y for 0<=y<=1/2. Using 2q_e q_f<=q_e^2+q_f^2 and the bounded conflict degree, (8) gives

    log Z_iso(T,lambda/k) >= (lambda/k) Q(T)-C_2 lambda^2.

Consequently, uniformly in k,T and sufficiently small nonnegative lambda,

    exp((lambda/k)Q(T)-C_2 lambda^2)
      <= Z(T,lambda/k)
      <= exp((lambda/k)Q(T)+C_2 lambda^2).                    (10)

To turn this into (1), we must control the exponential moment of Q(T) under the exact ordinary-tree distribution G(T)/B_k. A deterministic O(k log k) estimate alone does not determine the coefficient 1/2.

## 4. Weighted-tree distribution and root split estimates

Let b_s=B_s/(s-1)!, rho=4/27, and tau_j=g(j)b_j/j. At an ordinary root of size s, the ordered child size vector (a_1,...,a_d), with sum s-1, has probability

    product_i tau_(a_i) / b_s.

Indeed choose the disjoint child label sets with multinomial (s-1)!/product a_i!, and count their independent marked trees with factors g(a_i)B_(a_i). Conditional on their sizes, after order-preserving relabelling the child trees are independent with the same ordinary-tree distribution. By the Fuss-Catalan formula, b_s rho^(s-1) is bounded above and below by positive constants times s^(-3/2). The ordinary forest EGF is H=1+zH^3=1/(1-T), T=sum_j tau_j z^j; at rho, H=3/2 and T=1/3. Put w_j=tau_j rho^j. Thus

    sum_j w_j=1/3,    c j^(-3/2)<=w_j<=C j^(-3/2).

The scaled root-split probability is product w_(a_i)/(b_s rho^(s-1)).

Let D=d, M=max_i a_i (M=0 for s=1), and R=s-M. There are absolute constants such that for s>=2, d>=1, r>=1,

    Pr(D=d) <= C d^(5/2) 3^(-(d-1)),
    Pr(D=d, R>=r) <= C d^4 3^(-(d-1)) r^(-1/2).              (11)

To prove this choose an index attaining the maximum; it has size >=(s-1)/d, weight <=C d^(3/2)(s-1)^(-3/2). Once all other sizes are chosen its size is determined. Sum their unrestricted weights and divide by b_s rho^(s-1); the d choices give the first bound. If R>=r>=2 and d>=2, the other d-1 sizes sum to at least r-1, so at least one is >=(r-1)/(d-1). Under normalized weights 3w_j the tail of one size is O(L^(-1/2)), by summing j^(-3/2). Union bound over the other sizes yields another factor C d^(3/2)/sqrt(r). For d=1 and r>=2 the event is impossible; r=1 follows from the first inequality.

In particular E R=O(s^(1/2)), all fixed moments of D are uniformly bounded, and for every fixed p>=0,

    E[(D+1)^p R^2(1+log(s/R)+log(D+1))^2]=O_p(s^(3/2)).      (12)

Use dyadic ranges s/2^(j+1)<R<=s/2^j: (11) gives a factor C d^4 3^(-(d-1)) sqrt(2^(j+1)/s), multiplied by s^2 2^(-2j) and the logarithmic factors. Summation converges geometrically in both j and d. The same proof bounds E R by summing its tail.

Define Delta=s^2-sum_i a_i^2. We need a lower, not just upper, moment bound:

    E Delta >= c s^(3/2).                                    (13)

For s>=4 take D=2 and a_1 between (s-1)/3 and 2(s-1)/3. There are Theta(s) ordered size pairs, each with probability >=c s^(-3/2) by the weight bounds, and Delta>=c s^2. Adjust constants for s=1,2,3 (Delta>0). Also Delta<=s^2.

## 5. Centered additive functional

Temporarily allow both hypothetical extreme sides at the root, with the same formula (5), even though the actual maximum has no incoming marker and is never anomalous. Let J(T) be this root toll (zero if leaf). Write Qtilde(T)=Q(T)+J(T), and

    mu_s=E Qtilde(T),  nu_s=E Q(T)=A_(s,1)/B_s,  gamma_s=E J(T).

For each root extreme child a, min(a,s-a)<=R: either a is maximum or it is in the complement of a maximum child. Hence J<=3R and gamma_s=O(s^(1/2)). The hypothetical toll makes Qtilde additive over the independent child trees plus J.

We need a regularity estimate for nu_s, rather than only its leading asymptotic. The reviewed one-endpoint formula, in its binomial-sum form, is

    nu_s=(s-1/2) U_(s-1),
    U_n=sum_(j=2)^n R_(n,j)/j,
    R_(n,j)=2^j binom(3n,n-j)/binom(3n,n)
           =product_(i=0)^(j-1) 2(n-i)/(2n+1+i).

Set U_0=U_1=0. Each factor is nonnegative, <=1, and increasing in n on its valid range; newly appearing terms are nonnegative. Thus U_n is nondecreasing. Moreover

    0<=U_(n+1)-U_n<=C/(n+1),    U_n=(1/2)log(n+1)+O(1).      (14)

For the increment, extend each factor to real y in [n,n+1]. For 2<=j<=n/2 its logarithmic derivative is sum_(i<j)(1+3i)/((y-i)(2y+1+i)) <= C j^2/n^2, while R_(y,j)<=exp(-j(j-1)/(2(n+1))). Sum the derivative divided by j to get O(n^(-1)); for j>n/2, bound the whole new term by exp(-c n)/j using the same product estimate. Small n are absorbed in the constant. The asymptotic follows by summing 1/j through sqrt(n), since 1-R_(n,j)<=C j^2/n in that range and the Gaussian upper tail beyond sqrt(n) contributes O(1). In particular nu_s=(s/2)log s+O(s).

For a realized root split define the centered increment

    X = J + sum_i mu_(a_i) - mu_s.

By the additive recursion E X=0. We prove two uniform bounds:

    |X|/s <= C(1+log(D+1)),
    E[(D+1)^p X^2] <= C_p E Delta for every fixed p>=0.        (15)

By monotonicity of U, nu_s>=sum_i nu_(a_i). By telescoping the increment bound in (14), U_(s-1)-U_(a-1)<=C log(s/a) for 1<=a<s. Therefore

    0<=nu_s-sum_i nu_(a_i)
       <= C((D+1)log(s+1)+sum_i a_i log(s/a_i)).

The largest term M log(s/M)<=R, and for the remaining sizes of total R-1 the entropy bound gives sum a_i log(s/a_i)<=R(1+log(s/R)+log(D+1)). This follows from concavity of -x log x, whose maximum for a probability vector of at most D entries is log D; the zero-total case is empty. The gamma terms in X have absolute sum <=C sqrt(s)(1+sqrt(D)) by Cauchy-Schwarz, and J<=3R. Thus (12) and the bounded degree moments bound E[(D+1)^p X^2] by C_p s^(3/2), which proves the second claim using (13). Deterministically, R/s log(s/R)<=1/e; (D+1)log(s+1)/s<=C(1+log(D+1)) (split log s=log(D+1)+log(s/(D+1)) and use x log(1/x)<=1/e); and sqrt(sD)/s<=1. This proves the first claim. For s=1 the increment is zero.

### Uniform exponential-moment lemma

There exist absolute K and eta>0 such that, for all real theta with |theta|s<=eta,

    1 <= E exp(theta(Qtilde(T)-mu_s)) <= exp(K theta^2 s^2).  (16)

This is a finite recursive argument. From (15) and |theta|s<=1, E[X^2 exp(|theta X|)]<=C E Delta, since exp(|theta X|)<=C(D+1)^C. The exponential remainder inequality and E X=0 imply

    E exp(theta X) <= 1+C_3 theta^2 E Delta.

Also Delta^2<=s^2 Delta, so Cauchy-Schwarz and (15) give

    E[Delta exp(theta X)] >= E Delta-|theta| E(Delta |X|)
      >= (1-C_4 |theta|s) E Delta >= (1/2) E Delta

when eta is small. Choose K>=4C_3 and further reduce eta so K eta^2<=1. Using 1-exp(-u)>=u/2 on [0,1] yields

    E exp(theta X-K theta^2 Delta)
       <= 1+C_3 theta^2 E Delta
            -(K/2) theta^2 E[Delta exp(theta X)] <=1.

Induct on s. Conditional on the root split, child subtrees have independent centered exponential moments bounded by exp(K theta^2 a_i^2) by induction. Multiplying and taking expectations bounds the left-hand expectation in (16) by exp(K theta^2 s^2) times the last displayed expectation. The base s=1 is immediate, and Jensen gives the lower bound.

To remove the hypothetical root toll, note J-gamma_s is centered, bounded in absolute value by C s, with variance O(s^(3/2)) by (12). The exponential remainder inequality gives E exp(theta(J-gamma_s))<=exp(C theta^2 s^2) for |theta|s<=eta. Cauchy-Schwarz applied to Q-nu_s=(Qtilde-mu_s)-(J-gamma_s), using 2theta in each moment bound, proves after reducing eta:

    1 <= E exp(theta(Q(T)-nu_s)) <= exp(C_5 theta^2 s^2)
        whenever |theta|s<=eta.                               (17)

In particular the centered tree toll divided by s has uniformly bounded two-sided exponential moments. This establishes tightness and variance O(s^2) of Q(T)-nu_s without a random-tree limit theorem.

## 6. Moderate scaling and tilted deviations

Sum (10) with probabilities G(T)/B_k, and apply (17) at theta=lambda/k. This proves (1), with lambda_0 the minimum of the small constants in (10), (17). Then (14) proves (2). The stronger previous first-coefficient asymptotic gives nu_k/k=(log k)/2+gamma_Euler/2-1-log(3/4)/2+o(1), if desired in (1). The error bound is quadratic in lambda, not a new limiting second constant.

For fixed 0<lambda<lambda_0, the tilted endpoint pgf at u=exp(h) is A_k(lambda exp(h)/k)/A_k(lambda/k). Whenever lambda exp(h)<=lambda_0, (1) implies

    log E exp(h c) = (lambda/2)(exp(h)-1)log k + O_(lambda,h)(1).

Chernoff bounds with small h of either sign give (3), including polynomially decaying tails. For 0<x<lambda_0/2 take lambda'=2x and h=log(lambda'/lambda). Under lambda' tilt, (3) makes the event |c/log k-x|<delta have probability tending to one. The likelihood ratio of lambda versus lambda' is (lambda/lambda')^c A_k(lambda'/k)/A_k(lambda/k); throughout the event its logarithm divided by log k differs from -I_lambda(x) by at most |h|delta+o(1). This supplies both the lower bound and upper bound (the latter also by the exponential Markov bound on the small interval). Taking delta down to zero proves (4). At zero use Pr(c=0)=B_k/A_k(lambda/k). No CLT follows merely from the O(1) log-moment remainder, so none is claimed.

## 7. Exact diagnostics and limits of formalization

[Independent literal ordered-triple checker](../sims/moderate_repair_agent27.py) enumerates all 371,302 ordered triple diagrams through k=5, tests literal 1221 avoidance and latest-closing marker assignment, and obtains 5,146 saturated diagrams. It verifies all 523 nonempty (repaired tree, endpoint-set) preimage upper bounds (6) and 397 exact isolated matching counts, including every matching in every observed ordinary tree. This is independent of the earlier saturated-word generator. [Lean 4.36.0-rc2](../sims/Moderate27.lean) kernel-checks nine local affine-slot, min-product, anchor, sibling, charge-sum and extreme-side inequalities, with axiom reports only propext and Quot.sound. The combinatorial reconstruction and analytic probability proof are not end-to-end formalized.

Open next questions: extend (1) to arbitrary positive lambda, obtain a limiting multiplicative correction, and determine whether the centered tilted endpoint count has a Gaussian limit at the moderate scale. The full fixed-k 1221 rational series is already available by other methods; the new theorem concerns its leading numerator, not a second original solution. Independent mathematical review should check the exact preimage matching factor, the two-edge quadratic charge and the uniform root-split centered-moment induction.
