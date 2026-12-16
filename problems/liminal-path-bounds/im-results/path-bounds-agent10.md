# Liminal burning on paths: corrected two-choice formula and sharp fixed-k leading term

**Agent 10, 2026-12-01.** Status: mathematical candidate, independent review and external priority pending. No new verified original-problem count. Source conventions and prior-art discrepancy are made explicit below.

## Statement and source

Bonato, Marbach, Marcoux and Mishura, *Between burning and cooling: liminal burning on graphs*, [arXiv:2505.10727v1](https://arxiv.org/abs/2505.10727), 15 May 2025, Theorem 13 and discussion following Corollary 14; journal version Discrete Mathematics 349 (2026), 115198. Their suggested path upper bound is

```
b_k(P_n) <= ceil(n/(k+1)) + ceil((k-1)/2).
```

The displayed assertion has the known cooling obstruction at k=1, n even. Its meaningful k>=2 version is a separate open target. Corollary 14 only gives Theta(n) for fixed k and asymptotic n/k for growing k=o(sqrt(n)).

We use the cumulative-reveal convention: at the start of each round propagate one edge from every already burned vertex simultaneously; if unburned vertices remain, reveal min(k, number of unburned unrevealed vertices) previously unburned and unrevealed vertices; the Arsonist may ignite any currently unburned revealed vertex (including earlier reveals). Reveals persist, and propagation is independent of reveal status. This is the convention indicated by the unburned/unrevealed condition, the path lower-bound strategy in Theorem 13, and the monotonic model; also see the explicit persistence in Ambrose et al. below. It excludes padding a batch with already burned vertices. The exact upper proofs here are for this specified convention, not a fresh-batch-only or burned-padding variant. The finite negative examples below use legal unburned-only batches and survive even if the Saboteur has the extra ability to reveal burned vertices.

## Theorem 1 (corrected exact two-choice law)

For every n>=2,

```
b_2(P_n) = ceil((n+2)/3) + 1_{n in {4,7}}.
```

If k>n is interpreted via the truncated reveal rule, the n=1 value is also 1. In particular the Bonato et al. proposed upper bound holds for every n when k=2, with equality at n=4,7 and n=0,2 mod 3.

### General prefix lower bound

Label the path 1,...,n. The Saboteur always reveals the smallest eligible indices. Let F_t be the greatest index in the union of the burned and cumulatively revealed vertices after round t (0 for the empty union). That union is a prefix: propagation adds at most one new vertex beyond its right endpoint, revealing extends the prefix by at most k, and selecting a source changes no membership in the union. Thus F_t <= (k+1)t-1 for t>=1, since F_1<=k. At the start of round t>=2 after propagation, the largest burned index is at most (k+1)(t-1). Every vertex beyond this is unburned, and a single source can burn at most one of them during this round. If the game completes in round t, necessarily n <= (k+1)(t-1)+1, a bound also valid for t=1. Hence

```
b_k(P_n) >= ceil((n+k)/(k+1)).
```

For k=2 this is the claimed formula without exceptions. The adversarial strategy does not assume the Arsonist is greedy.

### The two-front invariant

For a nonempty burned set B in a path, let W be the set of unburned vertices and let p(B) be the number of unburned vertices adjacent to B. If |W|>=2, p(B)<2 is equivalent to W being a single nontrivial endpoint interval (prefix or suffix of the path). In fact each unburned component contributes a boundary vertex and an interior component of length at least two contributes two.

Suppose B is nonempty immediately before choosing a source, and |W|>=3. At least two distinct unburned revealed vertices are available when k>=2: either at least two unrevealed unburned vertices are revealed now, or all remaining unrevealed vertices are revealed and all W is available. At most one choice x in W can leave W\{x} a nontrivial endpoint interval. Otherwise two distinct choices would give distinct endpoint intervals of size |W|-1, necessarily a prefix and a suffix, overlapping in |W|-2>=1 vertices; their union is W and hence the whole path, contradicting B nonempty. Therefore choose a legal source leaving p(B)>=2 whenever at least two unburned vertices remain.

Starting with round 2 the burned set is nonempty before source selection. The strategy just given ensures that after every round from round 2 onward either at most one vertex remains (so the next propagation finishes) or the next round burns at least three new vertices, or all remaining vertices if fewer than three: at least two by propagation and one by the source if needed. If n>=3, at least three vertices are burned by round 2 unless the game has already ended. Consequently

```
b_2(P_n) <= ceil(n/3)+1.
```

The cases n<=2 are immediate. For n=0,2 mod 3 this is exactly ceil((n+2)/3). For n=1 mod 3 we improve the initial deficit as follows.

### Removing the endpoint deficit for n>=10

If the first reveal contains an interior vertex, ignite it. At least four vertices burn by round 2 (unless finished), and the two-front invariant from then on ensures at least min(n,3t-2) burned by every round t>=2.

Otherwise the first reveal consists of the two endpoints. By symmetry ignite 1; round 2 propagation burns vertex 2. Vertex n remains a revealed unburned candidate. The two newly revealed vertices are distinct in [3,n-1]. If one x lies in [5,n-1], ignite x. The unburned vertices immediately afterward include an interior gap [3,x-1] of length at least two and a nonempty suffix [x+1,n], yielding at least three distinct propagation boundary vertices. Thus round 3 burns at least seven total (or all n); apply the two-front invariant at round 3 and subsequently.

The only remaining possibility is that the new reveal is {3,4}. In this case ignite n in round 2. Round 3 propagation burns 3 and n-1, leaving the interval [4,n-2] between two burned ends, with 4 already revealed. The two newly revealed vertices are in [5,n-2]; at least one belongs to [5,n-3], so ignite such an interior x. The two remaining interior gaps are nonempty and at least one has length >=2 (since n>=10). Their boundaries contain at least three distinct vertices. Six vertices have burned by the end of round 3; round 4 burns at least ten total (or finishes). Apply the two-front invariant at round 4 and subsequently. Hence for n>=10, at least min(n,3t-2) vertices are burned by every round t>=4, which gives b_2(P_n)<=ceil((n+2)/3). This handles every n=1 mod 3 other than 1,4,7.

### Exceptional orders

n=4: reveal endpoints first. Whichever endpoint is ignited, round 2 propagation burns just one additional vertex; one more source leaves at least one vertex unburned. So three rounds are necessary.

n=7: reveal endpoints first; by reflection assume source 1. Round 2 propagation burns 2; reveal {3,4}. The legal choices are 3,4,7. After round 2 at most three vertices are burned, and for each of those choices at most two new vertices propagate in round 3. Even with the next source, at most six are burned in three rounds. Thus four rounds are necessary. The generic upper bound proves equality in both exceptions. This completes the proof.

## Theorem 2 (sharp leading term in the linear and sub-square-root regime)

For every n>=1 and 1<=k<=n,

```
max(ceil(sqrt(n)), ceil((n+k)/(k+1)))
 <= b_k(P_n)
 <= ceil((n+1)/(k+1)) + ceil(sqrt(n)) - 1.
```

In particular uniformly for k=o(sqrt(n)), including every fixed k,

```
b_k(P_n) = (1+o(1)) n/(k+1),
b_k(P_n) = n/(k+1) + O(sqrt(n)).
```

This establishes the previously unspecified leading constant 1/(k+1) for every fixed k, not merely Theta(n). It does not settle the suggested constant-additive upper bound for k>=3 or the transition regime k asymptotic to c sqrt(n).

**Proof.** The prefix argument proves the second lower bound. The ordinary burning lower bound follows because t sources have radii t-1,...,0 at round t and hence cover at most the sum of the first t odd integers, t^2.

For the upper bound we use a general connected-graph exposure lemma. Immediately after any reveal let U be the unburned unrevealed vertices and B the burned vertices. If U is nonempty and touches B, its size decreases by at least one in the next propagation regardless of source. If U is nonempty but does not touch B, connectivity implies an edge from U to its nonempty complement (at least one vertex has been revealed), and that complement endpoint cannot be burned, so it is a legal revealed source. Ignite it to ensure at least one U vertex burns in the next propagation. Thus whenever U remains nonempty, we can ensure at least one additional disappearance from U before the next reveal, which removes up to k further elements. The first reveal removes min(k,n) elements. Consequently after the reveal in round m=ceil((n+1)/(k+1)), U is empty, if the game has not already finished. This holds for every connected graph and all adaptive Saboteur choices. No requirement about the number or placement of burned vertices was used.

When U is empty, every unburned vertex is a legal source and remains revealed. Use an ordinary burning schedule starting with the source in the very round that empties U. For the path there is a schedule of b=ceil(sqrt(n)) sources whose radius-(b-i) balls cover the path, by consecutive intervals of lengths 2b-1,2b-3,...,1, truncating the last nonempty interval if needed. If a scheduled source is already burned when its turn arrives, it still propagates sufficiently to cover its scheduled interval by the deadline; use any other legal source, or finish if none remain. Thus at most b-1 additional rounds after round m suffice. The same proof gives the general graph inequality b_k(G)<=ceil((|V(G)|+1)/(k+1))+b(G)-1 for connected G under the stated convention. Dividing the path bounds by n/(k+1), the error is O((k+1)/sqrt(n)), proving the uniform asymptotic. QED.

For k=1, propagation in a connected graph burns at least one new vertex per nonterminal round after the first, and a source burns another unless already finished. Hence b_1(P_n)<=ceil((n+1)/2); the prefix lower bound gives equality. The original displayed proposed upper bound is literally false at every positive even n for k=1, which is a known cooling endpoint, not a new original solution. For k=2, Theorem 1 proves its nontrivial slice.

## Literature comparison and evidence

- Bonato et al. original [arXiv v1 PDF](https://arxiv.org/pdf/2505.10727v1), pp. 9-10 (Theorem 13 and following discussion); journal version is indexed at [arXiv PDF](https://arxiv.org/pdf/2505.10727), Discrete Mathematics 349 (2026) 115198. Source text and indexed journal page retrieved 2026-12-01; screenshot retrieval failed with cache miss. The bound is proposed as a question, not cited as an established result.
- Ambrose, Angelone, Chen, Ma, Ortiz San Miguel, Watanabe, Whitcomb and Wu, *Burning games on strong path products*, [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), 2 October 2025, Theorem 3.1 (PDF pp. 8-9), claims b_2(P_n)=ceil((n+2)/3) for every n>=1. Their proposed Saboteur strategy begins by revealing adjacent vertices at one endpoint. It neither supplies a minimax upper strategy against arbitrary reveals nor captures the endpoint-pair obstruction at n=4 and 7. Theorem 1 above corrects the statement under the original unburned-only cumulative convention, and the exceptions refute the unconditional formula even if burned padding is allowed. Their Theorem 1.2 studies a lower bound for k* on square orders, not the fixed-k leading constant. HTML full text and PDF extracted text were accessed; PDF screenshot also failed. In particular, we do not claim independent priority for the formula on the orders where their statement was correct.
- Scoped searches on 2026-12-01 for "liminal burning" paths, k+1, fixed-k asymptotic and follow-up work located the two papers above. No additional resolution found in this limited search, but priority and current-version source fidelity require independent review.
- Exact minimax replay [sims/path_minimax_agent10.py](../sims/path_minimax_agent10.py) checks all 78 pairs 1<=k<=n<=12 and four additional k=2 orders 13..16. It checks both bounds of Theorem 2 and Theorem 1, detects only the known k=1 failures of the suggested upper bound in this finite range, and independently reproduces the two exceptions. This is supporting evidence, not the proof. No Lean certificate or independent review yet.

Next obligation: independently review the two-front and exposure arguments and source convention; investigate k>=3 constant-additive upper bound and the k~sqrt(n) transition. A distinct threshold problem k*(P_n) from Ambrose et al. should not be conflated with these claims.
