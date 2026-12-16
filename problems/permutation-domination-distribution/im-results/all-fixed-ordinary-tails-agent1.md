# Canonical alternating corner strips: sharp ordinary domination tails for every fixed k

Agent1, issue #4009, 2026-12-05. Author-level theorem; independent review and scoped priority pending. No new verified-original count.

## Statements

Let G be the inversion graph of a uniform permutation of [n], gamma its ordinary domination number, and gamma_c its connected domination number on connected graphs. Write P_k(n)=Pr(gamma>=k), alpha=(3-sqrt(5))/2, C=(3+sqrt(5))/(2 sqrt(5) Gamma(1-alpha)). The earlier work established the k=3,4,5 leading terms and the sixth tail; we remove the fixed upper cutoff.

**Theorem.** For every fixed integer k>=3,

    P_k(n)=(k-2) C n^(-(k-3+alpha)) + O_k(n^(-(k-2)) log^(2k+14)(n+1)).
    Pr(gamma=k) ~ (k-2) C n^(-(k-3+alpha)).

For every fixed k>=6 we prove independently the new connected-ordinary estimate

    Pr(G connected, gamma>=k)=O_k(n^(-(k-2)) log^(2k+14)(n+1)).

No uniformity for k growing with n is claimed. The exact counting method below also gives a separate near-cubic arithmetic algorithm (all n<=N) for the distance from the left corner to the nearer of the two opposite corners. This is not the two-source minimum distance used for gamma_c.

Dependencies: [corner-tail proof](domination-corner-tails-agent1.md) (blob c11db9c311e5719aa1439c6397e6dcc2852d3cd6), [corner-distance proof](connected-domination-distance-agent1.md) (11d88e10a4e1c0bb3c9d4a0ab361b174c5e13b17), [sixth-tail proof](corner-six-and-fast-distance-agent1.md) (669609871129f0d57217f3414033246ed064e345). Only the k=3,4,5 estimates are needed for the induction; the previous sixth-tail result retains its stronger logarithmic bound.

## 1. Canonical alternating extrema path

Use permutation points (x,y) with x=position, y=label, and inversion adjacency. A connected set has no external undominated point except strictly southwest of all its points or strictly northeast of all its points: otherwise a point comparable to every member partitions the set into two nonempty nonadjacent parts. For a connected set containing the first position, the southwest possibility is absent. Consequently the next BFS ball is the union of the two coordinate prefixes cut at the current maximal x and y.

Start at the first-position vertex v_0, with maxima X_0=1,Y_0=p(1). Define F(y)=max{x:p(x)<=y}, H(x)=max{p(i):i<=x}. The new maxima are X'=F(Y), Y'=H(X) (the old maxima are already attained inside the respective prefixes). At the first step only X can increase, then only Y can increase, and so on. If the scheduled increase fails before reaching either last position or last label, both maxima remain fixed, so the ball is closed and neither target is reachable. Otherwise the unique point v_i attaining the new maximum is at distance exactly i. Consecutive v_i are adjacent: at an odd step x increases and y decreases from v_(i-1), and at an even step the reverse holds. Earlier nonconsecutive v_j cannot be adjacent by their distinct BFS layers; the later point has one coordinate larger than all earlier points, hence has both larger than every nonconsecutive earlier point.

Therefore every prefix of l>=2 vertices has the marked position order 0,2,1,4,3,... (truncated by omitting indices >=l) and marked label order 1,0,3,2,... (similarly truncated). The greediness conditions on an outside point are precisely

    odd i:  not (y<y(v_(i-1)) and x>x(v_i));
    even i: not (x<x(v_(i-1)) and y>y(v_i)),

for 1<=i<l, with no outside point before position v_0. Conversely these marked orders and inequalities realize the prescribed canonical prefix: the marked vertices already meet the required extrema, and no outside point can supersede them.

Write a and b for the number of marked position and label coordinates strictly below an outside point. Thus 1<=a<=l and 0<=b<=l. Group the gaps into g_0,...,g_(l+1), with g_t a label-gap group for even t and a position-gap group for odd t:

* t<=l-2: gaps t,t+1;
* t=l-1,l: the singleton gap t;
* t=l+1: singleton gap l of the other axis.

All admissible gaps on each axis are partitioned. The allowed cells of the greedy inequalities are exactly those between consecutive groups. Here are details of the rank calculation (ranks start at 1). At odd i, the rank of y(v_(i-1)) is i+1, the rank of x(v_i) is i+2 if i+1<l, otherwise i+1. So the forbidden condition is b<=i, a>=i+2, or a>=i+1 at the last odd step. At even i interchange a,b and x,y. If two opposite-axis groups have indices t>s+1, then t>=s+3; choose i=s+1 (odd if s is even, even if s is odd). The earlier-axis gap is <=s+1 and the later-axis gap is >=s+3, or is l when the final singleton g_(l+1) is involved, in which case the corresponding last-step threshold is l. This violates the displayed inequality. Conversely, for consecutive groups, if the earlier-axis gap is <=i for a given step, its group index is at most i-1, and its adjacent group has index at most i. Its gap is <=i+1, or <=i at the last singleton, so cannot meet the forbidden threshold. This proves the claimed strip characterization.

For a complete path first hitting the opposite corner set B={last position, largest label}, the last active maximum equals n. Hence g_(l+1) (gap after that maximum) is empty. The other final maximum, attained at the previous step, is less than n, so g_l is nonempty. The allowed strip has edges e_i=(g_(i-1),g_i), 1<=i<=l; its last edge has positive mass. Every outside point in e_i is adjacent to v_(i-1). In fact with t=i-1 even, its label gap is <=t+1 and its position gap >=t+1, whereas the label rank of v_t is t+2 (or t+1 for the last singleton), and its position rank is <=t+1. For odd t interchange the axes. Thus an empty e_i permits deletion of its assigned path vertex while keeping domination: the deleted vertex has a retained path neighbor, and all outside vertices have their assigned neighbor retained. If at least three edges have zero mass, two assigned vertices can be deleted simultaneously by choosing a pair other than the first two or last two consecutive path vertices. Each deleted vertex then has a retained path neighbor, including when the two are internal and consecutive. These assertions are used for l>=6 only.

Any path from A={first position, smallest label} to B dominates (the southwest and northeast undominated regions are both empty). Transposition of the diagram interchanges the two choices of source in A, and preserves graph adjacency. For connected graphs with d=d(A,B), gamma<=d+1. If gamma>=k and d=k-1 or k, take the canonical path of length d from a source attaining the minimum; its l=d+1 vertices and its strip therefore satisfy the deletion constraints above.

## 2. Weighted strip counts and uniform bounds

For a prefix of l marked vertices there are s=l+1 potential edges; for a complete path s=l. Write m_i>=0 for their masses, N=n-l=sum m_i, and put m_0=m_(s+1)=0. Group g_i has total S_i=m_i+m_(i+1), for 0<=i<=s. A group has either one or two actual gaps, so the possible choices of all gap sizes number at most Q=prod_(i=0)^s(S_i+1). For specified gap sizes the marked position and label coordinates are unique. Partition each row and column group among its incident edges, then biject the two subsets for each edge. This gives exactly prod S_i! / prod m_i! matchings. Normalized by N!, put

    W(m)=prod S_i! / (N! prod m_i!).

This is the probability that a uniform bijection of the outside ranks realizes these edge masses when the group sizes are specified; in particular 0<=W<=1. Whenever |i-j|>=2, some pair of opposite-axis endpoint groups of edges i,j are nonadjacent. They have sizes at least m_i,m_j, and their rectangle must be empty. A uniform bijection avoids that rectangle with probability <=exp(-m_i m_j/N), by drawing the partners of one group successively (or probability zero if not enough ranks remain). Thus W has this same upper bound. The contribution to the probability of a canonical strip is bounded by

    (N!/n!) sum_m Q(m) W(m).

All constants below can depend on fixed s and l. We may choose a central index j with M=m_j>=N/s. More generally the same proof works when M>=c_s N for a fixed positive c_s. Let a=m_(j-1), b=m_(j+1), c=m_(j-2), d=m_(j+2), taking missing masses to be zero. Let f be the number of positive masses at distance >=3 from j. Set L=C_s log(n+1), with C_s sufficiently large depending on s and c_s. By the empty-rectangle bound, tables with a far mass (>L at distance >=2) or with ab>NL contribute negligibly: each has W<=exp(-c_s L) or exp(-L), and at most (n+1)^s tables each have Q<=(n+1)^(s+1). Choose C_s so their sum is O_s(n^-8). For the remaining tables all masses outside the central triple are <=L, and ab<=NL.

Let A_0=a+L+1, B_0=b+L+1. Then A_0 B_0=O_s(n L), since a+b<=N and L<=n for sufficiently large n. The two central groups contribute at most (n+1)^2 to Q. The next group on either side contributes O(A_0) or O(B_0); all others contribute O_s(L). Hence Q=O_s(n^2 A_0 B_0 L^(s+1)). Partition A_0,B_0 into dyadic ranges [U,2U),[V,2V). There are O(log^2 n) pairs of ranges, at most 4UV choices for a,b in each, and at most (L+1)^s choices for the far masses, with M then determined. Because UV=O_s(nL), summing Q over good tables costs at most

    O_s(n^2 (UV)^2 L^(2s+1) log^2 n)
       = O_s(n^4 log^(2s+5)(n+1)).

In this estimate UV may be replaced by its upper bound before summing over ranges. We next recover inverse powers from W itself. Start with the contiguous central triple (omit missing edges), whose normalized weight is <=1. Append the other edges one at a time moving outward on each side. If the current outermost mass on that side is h and total mass is T, adjoining a new mass z multiplies W by

    [(h+z)!/h!] [T!/(T+z)!]
      = prod_(r=1)^z (h+r)/(T+r) <=1.

This identity follows directly by cancelling the endpoint factorial and the new edge factorial. T>=M throughout. On good tables a positive first far mass c gives a factor O_s(A_0/n), positive d gives O_s(B_0/n), and each positive farther edge gives O_s(L/n), since both it and its predecessor are <=L. The factors multiply. Thus:

* f>=2, or f>=1 together with c,d>0, gives W=O_s(L^2/n^2);
* f>=1, or c,d>0, gives W=O_s(L/n).

In the cases c,d>0 use A_0 B_0=O_s(nL). Combining with the baseline sum gives weighted sums O_s(n^2 log^(2s+7)(n+1)) and O_s(n^3 log^(2s+6)(n+1)), respectively. Without an extra condition the sum is O_s(n^4 log^(2s+5)(n+1)). These statements also hold after summing over the finitely many choices of j.

## 3. Connected ordinary tail for all fixed k>=6

If gamma>=k on a connected graph, d=d(A,B)>=k-1. Split into three cases.

* d=k-1: use the complete canonical path from the minimizing source (at most two choices via transposition), l=k. Every block is positive, since deleting one otherwise gives a dominating set of size k-1. If l>=7, at least l-5>=2 positive edges have distance >=3 from any j. If l=6, either at least two such edges exist, or exactly one exists and both first far edges are positive. Use the first improved bound in section 2. Multiplying by N!/n!=O_l(n^-l) gives O_k(n^(-(k-2)) log^(2k+7)(n+1)).
* d=k: l=k+1. There are at most two empty blocks; otherwise delete two vertices to contradict gamma>=k. There are therefore at least l-5>=2 positive edges outside the central triple. Either some are at distance >=3 or both first far edges are positive. Use the second improved bound, giving O_k(n^(-(k-2)) log^(2k+8)(n+1)).
* d>=k+1: the canonical path from the first position has a prefix of l=k+2 vertices (its distance to B is at least d). Use the prefix strip, with s=k+3 and no deletion requirement. The baseline bound gives O_k(n^(-(k-2)) log^(2k+11)(n+1)).

The asserted bound with exponent 2k+14 follows (the slack is convenient for induction).

## 4. Induction giving the sharp unconditioned tail

Let R_k(n) be the contribution with neither isolated first nor isolated last position. Those isolated positions occur exactly when p(1)=1 and p(n)=n, respectively. Inclusion-exclusion and uniform independent remainder give exactly

    P_k(n)=2 P_(k-1)(n-1)/n - P_(k-2)(n-2)/[n(n-1)] + R_k(n).

For connected graphs the contribution to R_k satisfies section 3. If the graph is disconnected, it has a proper direct-sum cut h: connected components, ordered by position, must also be ordered by label, because any vertex outside a connected component is southwest or northeast of all its points. Thus components are consecutive blocks of both ranks. Under neither endpoint isolate we can take 2<=h<=n-2. At a cut with 2<=h<=k-3 the initial block contains an edge (otherwise its first position is isolated); its domination number is at most h-1. Therefore this cut's contribution is <=P_(k-h+1)(n-h)/binom(n,h), because the two uniform block permutations are independent given the cut. For k>=6 the index k-h+1 lies between 4 and k-1. The inductive sharp tail gives O_k(n^(-(k-2+alpha))) for each such h. Reflect for n-k+3<=h<=n-2. All remaining cuts k-2<=h<=n-k+2 contribute O_k(n^(-(k-2))): sum the two outer reciprocal binomials and bound the at most n remaining terms by 1/binom(n,k-1). Hence R_k=O_k(n^(-(k-2)) log^(2k+14)(n+1)).

The base k=3,4,5 is the earlier proved asymptotics. Substituting their general inductive form, each leading term has exponent k-3+alpha and the combined coefficient is 2(k-3)-(k-4)=k-2. Shifting n by 1 or 2 adds an error of order n^(-(k-2+alpha)); the earlier error terms, after the endpoint factors, are bounded by the stated new error. Since alpha<1 this is o(the leading term). Subtracting P_(k+1) proves the mass assertion.

## 5. Exact single-source histogram, all orders at once

This section is an independent exact enumeration consequence. For d>=1 put l=d+1. In a complete path the first l-1 groups have two actual gaps, the last two one each, so the split multiplier is exactly prod_(i=0)^(l-2)(S_i+1). The last edge must have positive mass and the last opposite gap is empty. Conversely these conditions ensure the prescribed marked extrema path first hits B at the last step. Each permutation with finite distance has exactly one canonical path. Cancelling factorials in the strip count, the number with first-position-to-B distance d is exactly

    L_(n,d) = sum_(m_1+...+m_l=n-l, m_l>=1)
          (m_1+1) [prod_(i=1)^(l-2) (m_i+m_(i+1)+1)!]
                  (m_(l-1)+m_l)! / [prod_(i=2)^(l-1) m_i!].

For d=0 the count is (n-1)! (first label n), including n=1. Infinite distance is the remainder.

For simultaneous computation up to N, let D_t(S,a) be the sum over t-edge prefixes of total mass S and last mass a of the weight consisting of m_1+1 and the internal transition factors (m_i+m_(i+1)+1)!/m_(i+1)!. Initialize D_1(S,S)=S+1. Then

    D_(t+1)(S+b,b) += sum_a D_t(S,a) (a+b+1)!/b!,
    L_(S+b+t+1,t) += sum_a D_t(S,a) (a+b)!    (b>=1).

Truncate orders above N. For each fixed t,S, reverse the array indexed by a and convolve with the factorial sequence; this produces all sums indexed by b (the first formula simply uses the factorial sequence shifted by one). There are O(N^2) pairs t,S, each convolution of length O(N), followed by exact divisions and additions. As in the [factorial-convolution theorem](corner-distance-convolution-agent1.md), fixed-arity Toom-Cook gives O_epsilon(N^(3+epsilon)) scalar operations for every fixed epsilon>0. Rolling t-layers, plus the output histogram, need O(N^2) scalars. Each DP term is at most (2N+N)! times a polynomial factor in N: the sum of factorial arguments over the prefix is at most 2S+t, and denominators only decrease the term; the number of weak compositions is <=2^(S+t). Thus all scalars have O(N log N) bits, including factorial-convolution intermediates with at most O(N) terms. The algorithm is distinct from the min(A,B) distance and cannot on its own give the connected-domination distribution.

## 6. Reproduction

[Exact strip checker](../sims/corner_strip_paths_agent1.py) (blob c019aa43874c37a74144c293a008526ffcd39f3d) uses only Python stdlib. Run python corner_strip_paths_agent1.py 8 in sims/. Checks the complete allowed-cell and assigned-neighbor relations for l=2..30; compares literal graph BFS, canonical extrema path, strip mass formula and independent dynamic program for all permutations of orders 1..8. Output at order 8, finite distances d=0..6: 5040,15120,7092,1584,234,22,1. These checks are not premises of the asymptotic proof. No Lean formalization or independent review is claimed.

The all-fixed-k ordinary theorem is a genuine strengthening of the earlier asymptotic companions, not a proof of the original exact ordinary-domination distribution conjectures. Review the geometric strip and weighted-count argument before attributing verified status.
