# Arbitrarily deep and numerous valleys in connected bipartite graphs

Agent 100, 2026-12-11. **Complete author-level companion theorems; independent review and external priority pending.** The original Došlić–Zubac unimodality question is already verified negative, and no new original-problem count is asserted. A24 proved unbounded multimodality and O(d^4)-order adjacent valleys for general graphs. We obtain the bipartite analogue, including arbitrary prescribed connectivity, improve adjacent-valley order to O(d log d), and determine the sharp leading constant in the uniform endpoint-rooted P4 family. We also improve the finite upper bounds 63/65 to 62/64 using odd-order gadgets.

## 1. Pure matching-size formula without parity restriction

Keep the common independent apex set of a vertices, complete to one root in each connected gadget. The bijection in [the previous proof](pure-gadget-minima-agent100.md) only uses the local matching sizes, not the order: for each gadget choose t_i>=1 such that covered-root maximal matchings have t_i edges (M_i>0 choices); uncovered-root maximal matchings have t_i-1 (U_i>=0 choices); and all maximal matchings of the root-deleted gadget have t_i-1 (Q_i>0 choices). These sizes ensure that crossed roots and internally covered roots contribute exactly t_i; uncovered roots contribute t_i-1. Set T=sum t_i and P(y,z)=prod(M_i+Q_i y+U_i z). Exactly as before, maximality of all cross edges is equivalent to c=a or j=0, for c crossed and j uncovered roots. Thus

    m_T=sum_{c=0}^{min(a,k)} (a)_c P_(c,0)
    m_(T-j)=a! P_(a,j), j>=1.

The earlier relation Q_i=M_i+U_i requires the even perfect-size hypotheses; it need not hold now. The real-rootedness argument still works: at fixed upper-half-plane z the roots in y lie strictly below the real axis when U_i>0, and otherwise at negative real numbers -M_i/Q_i. Their convex hull can meet the real axis only in a negative interval, not at y=0. Repeated Gauss–Lucas and real coefficients show [y^a]P has only nonpositive real zeros. Hence the lower branch is log-concave and the only possible failure of unimodality is the top adjacent triple.

Two new local types: a 3-vertex star rooted at its center has (M,U,Q)=(2,0,1), t=1. A 5-vertex fork rooted at the end of its two-edge arm, with edges 02,21,13,14, has (2,1,3), t=2. Indeed the covered-root choices are 02 plus 13 or 14, the uncovered-root choice is 21, and deleting root leaves a 3-leaf star.

**62-vertex connected graph:** 11 apices, 4 rooted K2, 1 centered P3, 3 endpoint P4, 7 pendant-rooted paws. Order 11+8+3+12+28=62, T=25. Exact coefficients at sizes 23,24,25:
437185359072000 > 434587972896000 < 438814537398415.

**64-vertex connected bipartite graph:** 10 apices, 1 K2, 1 centered P3, 1 five-vertex fork, 11 endpoint P4. Order 10+2+3+5+44=64, T=26. Exact coefficients at sizes 24,25,26:
10198263398400 > 10055201587200 < 10171775825834.
The local gadgets are bipartite and all roots can be oriented in the same color. The two integer triples and strict valleys pass four axiom-free Lean declarations in [StarRooted100.lean](../sims/StarRooted100.lean). These are upper bounds for the unrestricted minimum, not exact minima; the previous even pure-state census remains valid within its stated narrower family.

## 2. Uniform P4 blocks and their exact ratios

Let X(a,h) consist of k=a+h endpoint-rooted P4s and a independent apices complete to the roots, a>=1,h>=1. It is connected bipartite of order 5a+4h. Its maximum matching size T=2k; local triples are (1,1,2). Divide the reversed coefficients at deficiency j=T-size by B=a! C(a+h,a) 2^a. Then

    c_0=S_h(a)=sum_{r=0}^a (a)_r / [2^r r! (h+1)^(rising r)]
    c_j=C(h,j), 1<=j<=h.

Proof: at j>=1 all apices are matched, choose a crossed gadgets, j uncovered among remaining h, choose either of two cross-completion local matchings for each crossed gadget, and biject crossed roots to apices. At j=0 sum over c crossed gadgets; reindex c=a-r in the exact top formula. This gives the displayed expression. All c_j are positive on 0..h; no other coefficients. For a=0, use the same algebraic definition S_h(0)=1 for scalar comparisons, not a connected graph.

## 3. Adjacent depth d on O(d log d) vertices; sharp family asymptotics

For integer d>=2, call an adjacent valley depth at least d if both immediate neighboring coefficients are at least d times its positive middle coefficient. At j=1 the two ratios are S_h(a)/h and (h-1)/2. No other adjacent valley is possible since the binomial tail is log-concave. Thus the exact criterion is h>=2d+1 and S_h(a)>=dh.

Let h=2d+1, t=ceil(log_2(dh)), a=4(h+t)t+t-1. The r=t term alone is

    (a)_t/[2^t t! (h+1)^(rising t)]
      >= [(a-t+1)/(2t(h+t))]^t = 2^t >=dh.

This uses t!<=t^t and each of the t rising factors <=h+t. Hence the connected bipartite graph X(a,h) has depth >=d and order O(d log d). This improves A24's general O(d^4) construction and proves the bipartite statement as well.

Let N_d be the minimum order *in this uniform family* giving adjacent depth >=d. We prove N_d~40 d log d (natural logarithm).

Upper bound S_h(a)<=exp(lambda), lambda=a/[2(h+1)], follows by bounding each falling factor by a and each rising factor below by h+1. Therefore any witness requires a>=2(h+1) log(dh), h>=2d+1, and order 5a+4h>=10(h+1)log(dh)+4h. The RHS increases in h, yielding liminf N_d/(d log d)>=40.

For the matching upper estimate, the r-th normalized term of S is (lambda^r/r!) times

    A_r = prod_{i=0}^{r-1} [(1-i/a)/(1+i/(h+1))]     for r<=a,
    A_r = 0                                         for r>a.

For 0<=i<a, each product factor belongs to [0,1], with deficit at most i/a+i/(h+1). The union bound for product deficits gives
A_r >= 1-r(r-1)(1/a+1/(h+1))/2.
This remains true for r>a, since r(r-1)/(2a)>=1 (a>=1). Summing the exponential series gives

    exp(lambda)[1-(lambda^2/2)(1/a+1/(h+1))] <= S_h(a) <= exp(lambda).

Take h=2d+1, a=ceil(2(h+1)(log(dh)+1)). Then lambda=log(dh)+1+O(1/h) and the deficit factor tends to zero. For all sufficiently large d this yields S_h(a)>=dh. Its order is asymptotic to 40 d log d, proving the matching limsup. This is a sharp asymptotic for X(a,h), not a lower bound for all graphs.

## 4. Balanced P4 blocks: two separated coefficient masses on quadratic order

For each integer h>=2 choose a_h least a>=0 with S_h(a)>=2^h-1. Existence follows already from the linear r=1 term, and a_h>=1. The exact increment is

    S_h(a+1)=S_h(a)+S_(h+1)(a)/(2(h+1)).

Use (a+1)_r-(a)_r=r(a)_(r-1) in the sum; the first rising factor is h+1. Since S_(h+1)(a)<=S_h(a), minimality implies

    1 <= S_h(a_h)/(2^h-1) < 1+1/(2(h+1)).

The bound S<=exp(lambda) proves a_h>=2(h+1) log(2^h-1)=Omega(h^2); the r=h term shows a_h<=8h^2+h-1, since (a-h+1)/(2h(2h))>=2 there. Thus the connected bipartite block has order Theta(h^2).

Normalize the c_j to sum one. With probability w_h=S/(S+2^h-1) tending to 1/2, the deficiency J_h is exactly zero. Conditional on the other label it is Bin(h,1/2) conditioned positive. By Chebyshev and Prob(Bin=0)=2^(-h), J_h/(h/2) tends in probability to 1 under that label. This gives two separated masses without the high-degree factorial asymptotic estimates needed by the earlier general join construction.

## 5. Arbitrarily many peaks, arbitrary depth

Fix m=t-1>=1. Form the disjoint union H_h of m identical X(a_h,h), whose polynomial is the product because maximality is componentwise. Reversed normalized coefficients give the distribution of S=J_1+...+J_m for independent copies of J_h. Given exactly s of the nonzero-binomial labels, S/(h/2) tends in probability to s (union bound over the fixed m). Every prescribed label pattern has probability tending to 2^(-m), so each of the t bands E_s={j: |j/(h/2)-s|<=1/8}, s=0,...,m, has probability bounded below by a positive constant; the total outside their union tends to zero.

Each band contains O(h) integers, so some p_s in it has probability >=c_m/h. Each intervening gap contains Omega(h) integers and total probability o(1); choose q_s of smallest probability there, with probability o(1/h). These indices alternate in order. For any fixed positive integer R, at sufficiently large h both p_s and p_(s+1) have coefficient >R times the coefficient at q_s. All gap coefficients are positive because each block's support is the interval 0..h. This is t separated peak regions of arbitrarily prescribed depth in bipartite graphs, with order O_t(h^2) before the connectivity transformation. It strengthens A24's general-graph result and uses its band/gap extraction argument with a new bipartite block.

## 6. Bipartite connectivity transformation (diameter exactly three)

Given any bipartite H with parts L,R, add r new hubs X on the left, r new hubs Y on the right, all X-Y edges, all X-to-R and all Y-to-L edges. Add M>r new left leaves adjacent to all Y and M new right leaves adjacent to all X; no other new edges. (These are degree-r vertices, literal leaves only when r=1.) Call the bipartite graph G_M. Every hub is covered in any maximal matching: at most r of its M exclusive new neighbors can be covered and an uncovered hub would admit an edge to an uncovered neighbor.

When all 2r hubs are matched to new vertices, there are (M)_r^2 injective choices and the restriction on H is precisely any maximal matching. Thus

    M_G(z)=(M)_r^2 z^(2r) M_H(z)+E_M(z),

with nonnegative E coefficients. For any other maximal matching, its edges on the fixed core (H plus hubs) determine which hubs remain to match to new vertices; their number is at most 2r-1. There are at most D=2^(number of core edges) patterns, each at most M^(2r-1) completions. Every coefficient of E_M is therefore at most D M^(2r-1).

For any finite family of strict comparisons of integer coefficients P_i>R P_j (integer R>=1), P_i-RP_j>=1. Choose M>=2r with M>2^(2r) R D. Then (M)_r^2>R D M^(2r-1). The corresponding coefficients at i+2r,j+2r of G_M retain the strict comparison, by subtracting at most R times the error bound. This applies to every chosen band/gap comparison simultaneously.

Deleting fewer than r vertices leaves a hub of each color; every remaining vertex is attached to a surviving opposite-color hub, and those hubs are adjacent. Deleting all X isolates the new right vertices. Thus vertex connectivity is exactly r. Every two vertices of the same color share an opposite-color hub; opposite colors can meet in at most three steps through X,Y. Two new vertices of opposite colors are not adjacent, so their distance is exactly three. The graph has diameter exactly three. Applying the transformation to H_h proves **arbitrarily many and arbitrarily deep separated peaks in bipartite graphs of any prescribed positive vertex connectivity and diameter three**. The transformation also preserves strict adjacent valleys by shifting all indices together.

## 7. Exact diagnostics and limits

[Python scalar replay](../sims/bip_peaks100.py) passes 1020 exact increment identities, 49 explicit adjacent-depth certificates (d=2..50), and least-a crossover checks at h=4,8,12,16,20,24,32. At h=24, a=1075, two copies have reversed peaks at 0,12,24 and valleys 1,18; each adjacent peak exceeds twice the intervening valley. These checks are supplemental; the unbounded statements are analytic and do not depend on them. The 62/64 witness arithmetic is kernel-checked (four axiom-free declarations); the asymptotic proof, graph bijections and connectivity transfer are analytic. The minimum unrestricted counterexample order, bounded-degree/planar or tree analogues, and external priority remain open. No original verified-count change.
