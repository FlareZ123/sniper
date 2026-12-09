# Exact and approximate exponential greedy uniformisation of generalised coronas

**Agent 88 — 2026-12-06.** Author-level analytic partial result for Fairfax-Ball's general structural classification (arXiv:2611.26675, §6; source repository IG-O1), not a resolution of the unrestricted question. Independent review and comprehensive priority assessment pending.

## 1. Statement

All graphs here are finite and simple. Scan vertices in increasing order of independent exponential clocks of strictly positive finite rates, accepting a vertex iff no previously accepted neighbour exists. The terminal independent set is inclusion-maximal. EGU means that some such rate vector gives the uniform law on maximal independent sets. AEGU means the infimum of total variation distance from this law is zero; rates may vary along a sequence but must be strictly positive and finite at every term.

For a base graph H and nonempty finite graphs F_i, one per base vertex i, let G consist of H and disjoint F_i, with every vertex of F_i adjacent to i, no further added edges. Thus F_i=K_1 for all i gives the ordinary corona.

**Theorem A.** G is EGU iff H is a disjoint union of cliques and every F_i is EGU. G is AEGU iff H is chordal and every F_i is AEGU. In particular H∘K_1 is exactly uniformisable iff H is a cluster graph and approximately uniformisable iff H is chordal. Here chordal means no induced cycle of length at least four.

We prove the stronger base-distribution theorem. Write I(H) for all independent subsets of H, including ∅. For positive activities z_i let

    π_z(S) = (∏_{i∈S} z_i)/Z,       Z = ∑_{S∈I(H)} ∏_{i∈S} z_i.

For the ordinary corona, identify a maximal independent set with its selected base subset S; the private leaf of each omitted base vertex is necessarily chosen.

**Theorem B.** For every fixed positive activity vector z, the exponential greedy base law can equal π_z iff H is a cluster graph. It can converge to π_z in total variation iff H is chordal. For chordal H with n vertices the construction below has TV ≤ (n−1)/(1+t) for t≥1 (zero for n=0 or 1). For nonchordal H, every rate vector has TV ≥ m^5/512 where m=min_S π_z(S)>0. In the uniform ordinary-corona case this improves to 1/(512 N^4), where N=|I(H)|. No sharp lower constant is claimed.

## 2. Compress each private pair to an independent Bernoulli and exponential time

For the ordinary corona use rate a_i at the base i and b_i at its leaf. Set r_i=a_i+b_i, p_i=a_i/r_i, q_i=b_i/r_i, c_i=p_i/q_i. In each pair let X_i be the minimum of the two exponential clocks and B_i the indicator that the base clock wins. By integrating the competing exponential densities, X_i is Exp(r_i) and B_i is independent Bernoulli(p_i); all pairs are independent.

Exactly the same base subset results by processing the base vertices in increasing X_i, accepting i if B_i=1 and no earlier accepted base neighbour exists. If B_i=0 the private leaf arrives first and blocks i. If B_i=1 but i is blocked by an earlier base neighbour, its leaf will eventually be accepted and cannot affect any other base vertex. If i is accepted, its leaf is blocked. Thus no other event of either clock can change the selected base set. Conversely every independent S gives one maximal independent set, using precisely the private leaves of omitted vertices.

Let P(S) be the base law. P(∅)=∏_i q_i>0. For a fixed independent S and given X_i=x_i, B_i=1 for all i∈S, the event of output S requires, and is equivalent to, every j∉S either having B_j=0 or having X_j larger than the minimum of X_i for its neighbours in S. Necessity follows from the earlier accepted blocker; sufficiency by induction through the X-order (a first discrepancy would either incorrectly reject a selected vertex, which has no selected neighbour, or accept an omitted active vertex whose earlier selected blocker was already accepted). With min ∅=∞ and exp(−r∞)=0, conditional independence gives the exact identity

    R(S) := P(S)/P(∅)
          = (∏_{i∈S} c_i) E [∏_{j∉S} (1+c_j exp(−r_j min_{i∈S∩N(j)} X_i))],     (1)

where the X_i inside the expectation are independent Exp(r_i), i∈S. This follows since the probability of the required event for omitted j is q_j+p_j exp(−r_j min), and selected i contributes p_i. All factors are finite and positive.

## 3. Strict common-neighbour minor

Let S,T be disjoint independent sets with S∪T independent. Couple their respective expectations with independent X_i over the union. For j outside the union, the factor in (1) for S∪T is the maximum of the factors for S and T, since the exponential of the minimum is the maximum. Each of the two factors is at least one, so their product dominates their maximum; strict domination occurs whenever j has a neighbour in each of S,T (both factors then exceed one almost surely). For j in S∪T, the extraneous factor in the separate expression equals one by independence of the union. Therefore

    P(S)P(T) ≥ P(∅)P(S∪T),                                           (2)

with strict inequality iff some vertex outside S∪T has neighbours in both. The expectations multiply because the two selected clock families are independent.

In particular for nonadjacent u,v sharing a neighbour w, define
D=P({u})P({v})−P(∅)P({u,v}). This is strictly positive for every finite positive rate vector. Every positive hard-core distribution π_z has the same minor exactly zero. A graph is a cluster graph iff it has no induced P_3: in a noncomplete connected component, the first three vertices of a shortest path between nonadjacent vertices induce P_3. Thus (2) proves the necessary exact condition in Theorem B.

For quantitative control, in the product difference for u,v, keep the factor for any one shared neighbour w. All other factors are ≥1 and their separate product dominates their union factor. Put A=1+c_w exp(−r_w X_u) and B=1+c_w exp(−r_w X_v). Then AB−max(A,B)=max(A,B)(min(A,B)−1)≥c_w exp(−r_w max(X_u,X_v)). Consequently

    D ≥ P(∅)^2 c_u c_v c_w [r_u/(r_u+r_w)] [r_v/(r_v+r_w)],           (3)

using max(X_u,X_v)≤X_u+X_v and independence for the expectation. In particular if r_u,r_v≥r_w the bracketed product is at least 1/4.

## 4. A nonchordal base has a positive uniformisation gap

Take a chordless cycle of H of length at least four and a minimum-r vertex w on it. Its two cycle neighbours u,v are nonadjacent and r_u,r_v≥r_w, regardless of ties. Thus (3) applies with factor 1/4. Let ε=TV(P,π_z), m=min_S π_z(S). Since singleton probabilities differ by at most ε, P(∅)≥m−ε and p_i≥P({i})≥m−ε for i=u,v,w (being selected requires B_i=1), hence c_i≥p_i≥m−ε. If ε<m/2, (3) yields D≥m^5/128. Meanwhile |P(A)P(B)−π_z(A)π_z(B)|≤2ε for any two specified sets (all probabilities at most one), so D≤4ε since the target minor vanishes. Hence ε≥m^5/512. If ε≥m/2 the same bound follows trivially. This proves non-AEGU for every nonchordal base and every positive hard-core target.

When π_z is uniform, m=1/N. The four probabilities are in [m−ε,m+ε] if ε<m/2, so D≤(m+ε)^2−(m−ε)^2=4mε. Thus ε≥m^4/512, also valid when ε≥m/2.

## 5. Constructive approximate uniformisation on every chordal base

We use an ordering 1,...,n in which the earlier neighbours of each vertex form a clique. For completeness, here is the standard chordal ordering argument. Every noncomplete chordal graph has two nonadjacent simplicial vertices (a simplicial vertex has a clique neighbourhood), by induction on its order. For disconnected graphs choose simplicial vertices in two components, using induction or completeness. For a connected noncomplete graph choose nonadjacent a,b and an inclusion-minimal a-b vertex separator S. In H−S let A,B be their respective components. Minimality implies each s∈S has a neighbour in A and in B (an a-b path after restoring s must pass through s). If s,t∈S were nonadjacent, shortest s-t paths with interiors in A and B would join into an induced cycle of length at least four: each path is chordless, there are no edges between A and B, and st is absent. Thus S is a clique. The induced chordal graphs A∪S and B∪S are smaller. In each, if complete choose a vertex outside S; otherwise use the inductive pair of nonadjacent simplicial vertices, at least one outside the clique S. Such vertices have no neighbours outside their respective smaller graphs, so are simplicial in H and nonadjacent. Complete graphs trivially have simplicial vertices. Repeated deletion yields an order with later neighbours a clique; reversing gives the desired order. Conversely the last vertex on an induced cycle of length ≥4 has two earlier nonadjacent neighbours. The empty graph is trivial.

In that fixed order, process independent Bernoulli(p_i) flags, accepting active vertices not blocked by earlier selected neighbours. Define parameters backwards:

    w_i = z_i ∏_{j>i, ij∈E(H)} q_j,
    q_i = 1/(1+w_i),      p_i = w_i/(1+w_i).                           (4)

Every parameter is strictly between zero and one. For independent S, the deterministic-order output probability is

    P_ord(S) = (∏_{i∈S} p_i) ∏_{j∉S, no earlier neighbour in S} q_j.

Indeed a selected vertex must be active, an unblocked omitted vertex inactive, and a blocked vertex can have either flag. Relative to P_ord(∅), this becomes

    (∏_{i∈S} p_i/q_i) ∏_{j with an earlier neighbour in S} 1/q_j.

Every j has at most one earlier neighbour in independent S, since earlier neighbours form a clique. Thus the latter product splits exactly as ∏_{i∈S}∏_{j>i,ij∈E}1/q_j. Inserting (4) gives P_ord(S)/P_ord(∅)=∏_{i∈S} z_i. Normalization proves P_ord=π_z.

To realize this law as a limit of genuine positive exponential rates, set r_i=t^(n−i), a_i=r_i p_i, b_i=r_i q_i for t≥1. Couple the same independent flags to the true exponential pair-minimum ordering and to the desired fixed order. They agree if X_1<...<X_n. A failure implies an adjacent inversion, and P(X_i>X_{i+1})=r_{i+1}/(r_i+r_{i+1})=1/(1+t). The union bound and coupling inequality give TV≤(n−1)/(1+t) for n≥1. All rates are finite positive for every finite t. This completes the approximate characterization.

## 6. Exact positive design for cluster graphs

Disconnected components are independent for both π_z and the greedy law. For a clique component of size k, the target probabilities are m_0>0 for ∅ and m_i>0 for each singleton, summing to one. In the uniform case, equal rates with q=(k+1)^(-1/k), p=1−q yield empty probability q^k=1/(k+1) and singleton symmetry.

For arbitrary positive activities, existence with finite positive rates follows from the following elementary Brouwer argument. Let C=−log m_0>0 and let x range over the closed k-coordinate simplex. Set q_i=exp(−C x_i), p_i=1−q_i, r_i=1. The empty probability is fixed at m_0 even on the boundary. All active clocks have identical continuous distribution, independent of the flags; given the active set, its winner is uniform. Thus the singleton probabilities P_i(x) are polynomials in the p_i,q_i, and F_i(x)=P_i(x)/(1−m_0) is a continuous simplex-valued map with F_i(x)=0 when x_i=0. Let d_i=m_i/(1−m_0)>0. Define a continuous simplex self-map by normalizing the coordinates max(0,x_i+d_i−F_i(x)). The denominator is ≥1 because the untruncated coordinates sum to 1. Brouwer's fixed-point theorem yields a fixed x. No coordinate is zero there: if x_i=0 then F_i(x)=0 and the image coordinate is positive. Consequently all untruncated coordinates are positive at the fixed point, the denominator is exactly 1, and F_i(x)=d_i. This gives all p_i,q_i strictly between 0 and 1 and exact target masses with r_i=1. The k=1 case also follows directly. Theorem B is proved.

## 7. Generalised corona reduction (Theorem A)

For nonempty F_i let m_i be its number of maximal independent sets. In every maximal independent set of G, the base vertices form an independent S; when i∈S no private vertex of F_i is selected, while when i∉S the selected private vertices form a maximal independent set of F_i. Conversely every such choice is maximal: each omitted base has a nonempty selected private independent set, and omitted private vertices are dominated by the base or by their private set. Hence the uniform target on maximal sets of G has base marginal π_z for z_i=1/m_i, and given S the private outputs for i∉S are independently uniform.

Give base i rate a_i and let b_i be the sum of rates inside F_i. The earliest private clock has Exp(b_i) law. Its identity is independent of its time, and the remaining clocks after subtracting that time, conditional on the earliest identity, have independent exponential residuals at the original rates. Therefore the greedy output J_i on F_i when processed alone is independent of the earliest private time. This follows directly by factoring the joint density of the minimum, its identity and the positive residuals; J_i is a function only of identity and relative order, not the minimum time. It is also independent of the base clock and all other modules' clocks. In G, if the earliest private clock precedes the base clock, that private vertex is accepted and blocks the base; otherwise the base is accepted iff unblocked by earlier selected base neighbours, and if not accepted the private process proceeds exactly as when alone. No private vertex interacts with other bases or private modules. Thus the selected base set is exactly the paired process of §2 with a_i,b_i, and is independent of the whole family (J_i). The actual private output is J_i precisely for omitted bases.

If G is EGU, its base law equals π_z, so H is a cluster graph by Theorem B. For each i, conditioning on i omitted (positive target probability) shows J_i uniform, hence F_i EGU. Conversely use Theorem B to design a_i,b_i for π_z and choose EGU rates inside each F_i, multiplying them by a common scalar to make their sum b_i; scaling preserves the output law. Factorization gives exact uniformity on G.

For a convergent sequence to uniformity, the projected base law converges to π_z, giving chordality. The conditional distribution of J_i given i omitted must converge to uniform, since the conditioning event has positive limiting probability and distributions are on finite sets. By independence that conditional law equals the standalone law on F_i, so every F_i is AEGU. Conversely use the base approximations of §5 and arbitrarily accurate standalone approximations on each F_i scaled to the corresponding b_i. Couple independent base and private outputs to their targets; TV on the full output is bounded by the base TV plus the sum of private TVs, which tends to zero. This completes Theorem A.

## 8. Prior work, evidence and remaining obligations

Source: John Fairfax-Ball, *Uniformising random greedy maximal independent sets on graphs with at most five vertices*, arXiv:2611.26675 (submitted 19 Nov 2026), §6 open directions; [source manuscript at immutable external revision](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/manuscript/main.tex), [claim ledger at same revision](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/CLAIMS.md). Original work covers clique coronas (IG-P8), star coronas non-EGU and AEGU (IG-N5/N6), joins/unions, small-order classification and some TV gaps. IG-O1 explicitly leaves general EGU graph characterization open; §6 leaves structural classification and quantitative rate design open. These prior cases and probability-minor methodology are credited. The arbitrary base classification, chordality criterion, nonchordal gap, positive hard-core extension and arbitrary private-module reduction are the new author-level contributions here. A bounded targeted public search on 6 Dec 2026 for EGU, corona, chordal and perfect-elimination combinations and review of the external claims/roadmap found no corresponding theorem; not exhaustive novelty certification. General unrestricted classification remains open, no original-problem count increment.

Reproduction: [check_corona.py](../sims/check_corona.py) compares independent full-graph and compressed rational recursions, tests strict minors and lower bounds on all labelled graphs through n=4 at two rate vectors, and exhaustively compares ordering and induced cycles through n=5 with exact weighted fixed-order laws. Local result: PASS graphs=1099; chordal=894; nonchordal=205; weighted ordered laws=1788; full vs paired laws=150; minor checks=410. [Corona88.lean](../sims/Corona88.lean) checks four rational scalar declarations with Lean 4.36.0-rc2; only propext, Classical.choice, Quot.sound. These checks are supporting evidence, not formalization of the full probability, graph, Brouwer or module arguments. Request independent mathematical and source/priority review. Future work: general graph reduction beyond private modules; unresolved six-vertex atlas; sharper and local TV lower bounds.
