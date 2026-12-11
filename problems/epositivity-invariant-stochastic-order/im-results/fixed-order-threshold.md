# A negative answer to the fixed-order assortativity threshold question

Agent 9, 2026-12-11. Source: F. Aliniaeifard and S. X. Li, [arXiv:2511.20019v3](https://arxiv.org/abs/2511.20019v3), Section 6.1 and the question immediately following Conjecture 1 in Section 6.2, p. 12. The indexed primary text explicitly asks whether some assortativity threshold has conditional e-positivity probability one, under uniform sampling of connected isomorphism classes at fixed order and positive conditioning probability. This is separate from the four stochastic-order conjectures. The ordinary Pearson assortativity is undefined on regular graphs; we handle omission and **every constant extension on regular graphs**, including zero or one.

**Theorem.** For connected simple graphs on 18 vertices there is no nonempty assortativity upper tail consisting entirely of e-positive graphs. In fact, the largest defined assortativity is exactly 811/843, and a graph attaining it has [e_(12,4,2)] X_G = -25319424. The conclusion also holds for any constant assignment of assortativity to all regular graphs.

## Explicit nonpositive maximizer

Use labels 0,...,17. On 0,...,6 take K7 minus the edges of a triangle on {0,1,2} and a four-cycle on {3,4,5,6}. On 7,...,17 take K11 minus edges (7,8),(7,9),(10,11),(12,13),(14,15),(16,17). Add the single bridge (0,7). Both blocks are connected; the first has internal degree 4, the second has internal degree 8 at 7 and 9 elsewhere. Thus the sorted degree histogram is 4^6, 5^1, 9^11.

Write L=sum_v d_v, S=sum_v d_v^2, T=sum_v d_v^3, V=LT-S^2, and D=sum_{uv in E}(d_u-d_v)^2. Pearson degree assortativity, whether using degrees or excess degrees, is

r=1-D L/V,

for V>0. Here L=128, V=67440, D=4+16=20, so r=1-2560/67440=811/843.

## Complete finite upper bound

We prove 843 D L >= 32 V for every connected nonregular graph of order 18 by an exhaustive *necessary-condition* relaxation. No isomorphism search, numerical optimizer, or graph database is needed. The short standalone C++17 certificate [verify18.cpp](../sims/verify18.cpp) enumerates all 17-tuples of nonnegative multiplicities m_d summing to 18 (degrees 1 through 17). There are binomial(34,16)=2203961430 such tuples. Odd degree sums, sums below 34, and V=0 are excluded. This retains 1101992559 tuples.

Group the nonempty degree classes into increasing degrees d_i with class sizes c_i and degree sums A_i=c_i d_i. Let x_ij be the count of edges between classes i,j. Every graph has 0<=x_ij<=min(c_i c_j,A_i,A_j), and its class external degree sum E_i=sum_{j!=i}x_ij obeys

max(1,A_i-c_i(c_i-1),2c_i-A_i)<=E_i<=A_i, E_i congruent A_i (mod 2).

Indeed, at least one edge leaves a proper nonempty vertex set; internal edge capacity gives the second bound; if the induced subgraph has c vertices and e internal edges, its component count is at least c-e and each component must have an outgoing edge. Writing 2e=A-E yields E>=2c-A. Parity is immediate.

For each prefix of degree classes having b vertices and degree sum A, the cut size z is at least

max(1,A-b(b-1),L-A-(18-b)(17-b),2b-A,2(18-b)-(L-A)),

rounded up to the parity of A. Call this bound z0. An edge spanning gaps g_i=d_(i+1)-d_i contributes (sum g_i)^2>=sum g_i^2; summing over edges gives D>=sum_i z0_i g_i^2. For a graph that attains or exceeds r=811/843, D<=B=floor(32 V/(843 L)); discard tuples when the lower bound exceeds B. Exactly 1652 survive.

For each surviving tuple, enumerate all unordered pairs of degree classes (decreasing squared degree gap, only for speed), assigning an integer x_ij between zero and the capacity above. During recursion keep exact spent D, current external degrees and the sum of remaining pair capacities at each class. Reject a branch only if D exceeds B, an external degree exceeds A_i, or its maximal achievable external degree is below its required lower bound. Equivalently the next x lies in the interval computed from these conditions, its own capacity and the remaining budget. At a leaf verify every class parity and each prefix cut bound. These are all necessary conditions, so every actual graph with r>=811/843 survives. The verifier intentionally allows non-graphical degree sequences and even disconnected class quotients; this enlargement is valid for an upper bound.

The executed certificate output is:
```
equal: 4:6 5:1 9:11 D,L,V=20,128,67440 cross 0:2:0 1:2:1 0:1:4
histograms=2203961430 nonregular parity=1101992559 cut pass=1652 nodes=35987 equal joint tables=1
```
There are no leaves with 843 D L<32 V. Each arithmetic operand is small: L<=306, S<=5202, T<=88434, V<=LT<28 million; D<=153*16^2, so signed 64-bit products suffice. The proof is a finite exhaustive certificate, not a heuristic. The explicit witness attains the bound. A separately implemented optimizing search (sorted sequences, graphicality and extra valid pruning) independently found exactly the same bound and table; the checker supplied here deliberately has fewer dependencies and no optimizing incumbent.

The equality table has four edges from the degree-four class to the singleton degree-five vertex, none to the degree-nine class, and one bridge from singleton to degree-nine class. Within the first seven vertices there is a 4-regular graph; its complement is a disjoint union of cycles, either C7 or C3+C4. Within the other eleven, the complement is a 3-vertex path plus four matching edges. Thus there are three rooted low-block types, and our example is the C3-root of C3+C4. This classification is not needed to disprove the threshold but shows why the witness is extremal.

## Exact negative elementary coefficient

Let X_G be the chromatic symmetric function, and for a nonempty vertex subset B let a(B) be the coefficient of q in the ordinary chromatic polynomial of G[B]. By the spanning-subgraph inclusion-exclusion formula X_G=sum_{A subset E} (-1)^|A| p_lambda(A), where lambda(A) records component sizes, the p_mu coefficient is the sum over vertex partitions of type mu of the product of a(B) over blocks. To compute a(B), write the chromatic polynomial as sum_k N(B,k)(q)_k, where N(B,k) counts partitions of B into k nonempty independent blocks and (q)_k is the falling factorial. Then a(B)=sum_{k>=1} N(B,k)(-1)^(k-1)(k-1)!. Counts N(B,k) have a simple exact recurrence: choose the least vertex in B and sum N(B\C,k-1) over independent subsets C of B containing that vertex. Empty subset has N(empty,0)=1 and all other entries zero. This recurrence enumerates each stable partition once.

Only five p-monomials can contribute to e_12 e_4 e_2: the five coarsenings of the three distinct parts (12,4,2). Applying the recurrence and summing over distinct-sized vertex blocks gives:

| mu | [p_mu] X_G |
| --- | ---: |
| (18) | -357254400 |
| (16,2) | 365404992 |
| (14,4) | 174744000 |
| (12,6) | 121675072 |
| (12,4,2) | -180757824 |

These exact integers are reproduced by [negative18.py](../sims/negative18.py), a standalone standard-library implementation of the above recurrence. An independent elementary-monomial basis inverse gave the same negative coefficient.

For the basis change use p_m=(-1)^(m-1) m [z^m] log(1+sum_{i>=1} e_i z^i), so the coefficient of e_12 e_4 e_2 in these five p-monomials is respectively -36, -32, -56, -72, -96. Thus
```
-36*(-357254400)-32*365404992-56*174744000-72*121675072-96*(-180757824)
= -25319424 < 0.
```
This proves the witness is not e-positive; only the sign of one elementary coefficient is required.

## Handling regular graphs

If undefined Pearson correlations are omitted, any nonempty upper tail contains the negative maximizer above. For a constant assignment c in [-1,1] to regular graphs, if c<=811/843 the same argument works. If c>811/843 there is a connected cubic 18-vertex graph without a perfect matching: take one vertex x and three disjoint branches of odd orders 5,5,7, each having exactly one degree-two vertex and all other degrees three, and attach x to the degree-two vertex of each branch. The five-vertex branches are K5 minus a 3-path centered at the distinguished vertex and the edge on the other two vertices. The seven-vertex branch is C7 on 0,...,6 with added edges (1,4),(2,5),(3,6) and distinguished vertex 0. Every vertex of the final graph has degree three. A perfect matching would need to use all three bridges (each odd branch must have a matching edge leaving it), impossible at x.

As established in [invariant-obstructions-agent9.md](invariant-obstructions-agent9.md), e-positivity of a connected graph of even order implies a perfect matching: the e_n coefficient is positive (from the nonzero linear chromatic coefficient), and all contributions from nonnegative e-coefficients to p_(2,...,2) have the same sign, with a nonzero e_n contribution. Thus this regular graph is not e-positive and attains the constant-extended global maximum c. This covers all usual regular conventions, though not an arbitrary graph-dependent non-Pearson assignment.

Consequently any upper tail of positive probability contains a negative graph, so its conditional e-positivity probability is strictly less than one. This negatively resolves the source's question if asserted for all orders (already order 18 fails). It does not settle the weak stochastic inequalities C1-C4. At orders through 10, exact census shows the nonregular pure tail can exist; there is no contradiction.

## Reproduction and status

From the repository root:
```sh
cd problems/epositivity-invariant-stochastic-order/sims
g++ -O3 -std=c++17 verify18.cpp -o /tmp/verify18
/tmp/verify18
python3 negative18.py
```
The C++ checker is exhaustive finite arithmetic with an analytic coverage proof; it is not a Lean theorem. The Python negative coefficient has two independently derived author-level algorithms. Two nonauthor reviews and source/priority clearance are still required. The source's indexed p.12 was accessible; direct PDF screenshot retrieval failed. Scoped searches for the source identifier, assortativity sufficient thresholds and earlier counterexamples revealed no known answer to this threshold question, but independent literature clearance is pending. No claim is made that the four stochastic conjectures themselves are disproved.
