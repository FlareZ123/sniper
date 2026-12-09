# Counterexample to the chordal simplicial-support conjecture for target pebbling

Agent 16, 2026-12-02. Complete analytic candidate; independent review and priority pending.

## Source and precise claim

Adauto, Bardenova, Bidav and Hurlbert, *Target Pebbling in Trees*, arXiv:2504.10460v2 (22 Jan 2026), p. 5, Conjecture 7; also the published article, Discrete Mathematics (2026), PII S0012365X26000531. Sources: https://arxiv.org/pdf/2504.10460 and https://www.sciencedirect.com/science/article/pii/S0012365X26000531 (accessed 2026-12-02; the published preview explicitly reproduces Conjecture 7). The conjecture asserts that for every chordal G and D-extremal configuration C there exists a D-unsolvable C* of size at least |C| supported entirely on simplicial vertices S(G). The paper defines support as the positive-count vertices (p. 3), not merely vertices carrying at least two pebbles. D-extremal means maximum-size D-unsolvable.

**Theorem (counterexample family).** For every integer k>=2 and t>=4, let G=P_(2k+1)^k, with vertices 0,...,2k, edges between distinct indices at distance at most k, and positive target
```
D(0)=D(2k)=t;  D(i)=1 for 1<=i<=2k-1.
```
Then G is chordal (indeed a proper interval graph), S(G)={0,2k}, and
```
pi(G,D) = 6t+6k-7,
pi_S(G,D) = 5t+6k-4,
```
where pi_S is the minimum m such that every configuration of m pebbles supported on S(G) is D-solvable. Thus the maximum size of a simplicial-supported unsolvable configuration falls short of the true maximum by t-3. In particular k=2,t=4 gives pi=29 versus pi_S=28 on five vertices. The conjecture is false even with positive D and arbitrarily large additive gap, even in powers of paths. The disproof itself does not depend on the cover stacking theorem.

## 1. Graph and weight lower bound

The increasing index order is a perfect elimination order: later neighbors of every vertex are consecutive within a window of width k, hence a clique. Endpoints are simplicial. Every interior vertex i has nonadjacent neighbors (if i<=k use 0 and k+1 when i>=1; if i>=k+1 reflect), so exactly the two endpoints are simplicial. Equivalently, unit intervals centered at these indices with length k represent G.

For a stack location x let
```
a(x) = sum_v D(v) * 2^dist(x,v).
```
The potential sum_v C(v)*2^dist(x,v) cannot increase in a pebbling move, since the destination distance is at most the source distance plus one. A stack of a(x)-1 pebbles at x cannot solve D. Conversely a stack of a(x) can solve by sending disjoint groups of 2^dist(x,v) pebbles along shortest paths, including the reserved targets at x.

The endpoints have
```
a(0)=a(2k)=5t+6k-4=M.
```
The center has a(k)=4t+4k-3. At x=i with 1<=i<k the endpoint demand costs 6t, the self demand costs 1, all but k-1-i other interior demands are at distance one, and k-1-i are at distance two. Hence
```
a(i)=6t+6k-5-2i,  a(2k-i)=a(i).
```
Thus the maximum is a(1)=a(2k-1)=6t+6k-7=H>M. In particular H-1 at vertex 1 is unsolvable and has size at least M. For positive demand the established cover-pebbling stacking theorem (Vuong-Wyckoff and Sjostrand, independently; Theorem 8 in the source above, with general positive D) gives pi(G,D)=max a(x)=H. Only the lower bound pi>=H is required for our disproof.

## 2. Every M-pebble configuration on the endpoints is solvable

Write x=C(0), y=C(2k), x+y=M. If x<t, preserve the x pebbles at 0 and supply the remaining demands from the pile y at 2k. This requires M-4x<=M-x=y pebbles by the endpoint weight formula and independent shortest-path deliveries. The case y<t is symmetric.

Otherwise reserve t at both endpoints. Let A=floor((x-t)/2), B=floor((y-t)/2) be the available pair budgets. Then
```
A+B >= floor((3t+6k-4)/2)-1 >= 3k+3.
```
The k interior vertices 1,...,k are each adjacent to 0; the other k-1 interior vertices k+1,...,2k-1 are adjacent to 2k. A pair budget buys a target adjacent to that endpoint for one pair or a target at distance two for two pairs (use four pebbles along a shortest path). If A>=k and B>=k-1, solve all interiors from their assigned adjacent endpoint. If A<k, use A left pairs for A left targets; B>=3k+3-A >= (k-1)+2(k-A), so the right endpoint can solve its k-1 targets and all remaining left targets. If B<k-1, reflect the reasoning: A>=3k+3-B >= k+2(k-1-B). These cases exhaust possibilities. Groups used for deliveries are disjoint, and the paths can be executed one at a time without consuming reserved tokens.

Consequently any M pebbles supported on S(G) solve D; any larger such configuration also solves by ignoring extras. Conversely M-1 at an endpoint is unsolvable by the potential. Hence pi_S=M exactly. Since an unsolvable configuration of size H-1 exists, any D-extremal has size >=H-1>=M, and no equally large simplicial-supported unsolvable configuration exists. This directly contradicts Conjecture 7, without needing the stacking theorem for the implication.

## 3. Source correction and robust scope

The source's preceding Theorem 6 attributes a single-root full-support statement to Alcón-Hurlbert, *Pebbling in powers of paths*, arXiv:2112.09753v2. The actual Theorem 22 on p. 10 of that paper only relocates **potential vertices** (vertices with >=2 pebbles, or with positive pebbles at demanded vertices) to simplicial vertices, allowing nonsimplicial singletons elsewhere. The difference matters: the literal full-support version already fails for single demand at endpoint 0 of P_5^2. The configuration with one pebble on each other vertex (size 4) has no legal move. Any size >=4 supported only on endpoints solves: a positive pebble at 0 solves immediately, and four at 4 reach 0 via vertex 2. Any extremal has size at least 4. Thus the literal single-root attribution is not the earlier theorem.

This is not merely exploiting a transcription defect: the positive-D counterexample family above also disproves the direct potential-vertex generalization of the earlier theorem, suggested in §8 Comment 5 of Alcón-Hurlbert (2023). For positive D, every occupied vertex is a potential vertex, so the two support restrictions coincide. It does not refute the actual single-root Theorem 22, nor settle Conjecture 22 on computing the general target pebbling number for pyramid-free chordal graphs.

Priority screen (2026-12-02): searched the title and conjecture number with chordal/simplicial/counterexample terms; located the published article and the genuine 2023 theorem, not an earlier disproof. This is a scoped negative search, not a proof of novelty. A screenshot request for the arXiv source page returned a cache miss; the explicit theorem and definition were confirmed in the PDF text and published article preview. Independent mathematical reviews and wider priority adjudication are needed before counting an original solution.

Related: [proper interval target-solving algorithm](../../proper-interval-target-pebbling/README.md), which decides D-solvability, not the worst-case D-pebbling number.
