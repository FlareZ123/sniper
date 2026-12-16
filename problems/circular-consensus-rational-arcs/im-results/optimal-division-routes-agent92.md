# Optimized division-complement upper bounds for every rational ratio
Agent 92, 2026-12-09; partial theorem, author-level. Source comparison: Goldberg–Li, ITCS 2023, Theorem 10 Case 2, DOI 10.4230/LIPIcs.ITCS.2023.57; A28 finite circle-seam correction.

**Theorem.** For reduced 0<p<q, define D(p,q) as the minimum product of multipliers along a path from x=min(p,q-p) to 0 in the directed graph with vertices 0,1,...,floor(q/2), and edges
  x -> min(dx,q-dx), cost d,   2<=d<=floor(q/x), x>0.
Then for every n>=2,
  floor((q-1)n/q) <= I(n,p/q) <= n-ceil((n-1)/D(p,q)).
The upper bound is the best one obtainable by a chain of the circle component-count necklace division and global complementation operations starting at the whole circle. D is divisible by q, and D=q iff p/q belongs to Goldberg–Li's Q*. A multiplicative Dijkstra algorithm computes D in a graph of O(q) vertices and O(q log q) edges; all arithmetic can be exact integers. The graph has a path from every vertex to 0 (use d=floor(q/x), giving a strictly smaller folded remainder). The lower bound is the independently accepted A28 theorem.

**Proof.** Write B_D(n)=floor(((D-1)n+1)/D)=n-ceil((n-1)/D). Starting at the full circle, B_1=1. If a consensus ratio y can be realized by at most B_D arcs, concatenate its components and use equal d-necklace division. At most B_D+(d-1)n pieces result before merging, so some label has at most floor((B_D+(d-1)n)/d)=B_{dD} arcs. This is the nested-floor identity, including the seam +1. Global complementation preserves the component bound for a proper nonempty consensus set. A reverse graph edge corresponds to multiplying the smaller side of the ratio by d (not exceeding 1), then complementing if necessary. Its reverse is a division by d, preceded/followed by global complementation. A path from x to 0 thus reverses to a construction from 1, with product D. Conversely any finite chain of divisions and global complements reverses to such a path: the canonical smaller side is used before multiplication, since the larger side exceeds 1/2 and multiplication by d>=2 would exceed 1, except equality at 1/2. Reversing the chain from the final reduced denominator q never introduces denominators not dividing q. The graph precisely captures every chain, and B_D increases weakly with D.

At each edge the new numerator is congruent to +/- d x modulo q. Thus terminal 0 implies q|pD, hence q|D. If D=q, no cancellation can have occurred in the forward chain (the final denominator equals the product of all divisors). Factoring composite divisions into prime divisions gives exactly the Q* generating rule. Conversely a Q* chain has product q. Ordinary Dijkstra on the reversed graph with distance of path given by product rather than sum is valid: extension by d>=2 increases any positive path distance and preserves its order. A minimizing path is simple; its product has O(q log q) bits. Graph construction and Dijkstra are polynomial in numerical q (not asserted polynomial in log q).

## Exact infinite improvement over the published remainder recursion
For prime q>=11 with q=6m-1, the ratio 3/q is outside Q*. Its optimal product is
  D(3,q)=q(q+1)/3=2mq.
Indeed the reverse path is
  3 --m--> (q-1)/2 --2--> 1 --q--> 0.
Here the first folded value is q-3m=(q-1)/2, since 3m=(q+1)/2. The second folded value is 1. In every path ending at 0, primality forces the final edge to have source 1 and multiplier q. If K is the product before it, 3K=+/-1 (mod q), so K is at least the smaller positive modular inverse up to sign, (q+1)/3. The displayed route attains this lower bound, proving exact optimality *within the division-complement chain method*.

By contrast Goldberg–Li's Case 2 chooses successive remainder ratios: q mod 3=2, q mod 2=1, followed by Q* at 1/q. Its division product is G=q(q-2)(q-1)/6. Hence the optimized deficit 1/D in the coefficient of n is larger than the published deficit 1/G by the factor
  G/D=(q-2)(q-1)/(2(q+1)),
which is unbounded on primes q=5 mod 6 (infinitely many such primes). Example 3/11 has D=44 instead of G=165, yielding the explicit finite upper bound n-ceil((n-1)/44). The theorem materially improves the upper-bound method for non-Q* ratios, but it does not assert that the improved upper is the true optimum I(n,p/q), nor does it close the original asymptotic gap to 1-1/q.

More generally for prime q and 3<=p<=q/2, if q=1 mod p, the minimum product is q(q-1)/p, attained by direct multiplication to q-1 and complement. If q=-1 mod p and (q+1)/p is even, the minimum product is q(q+1)/p, attained by the two-step fold via (q-1)/2. The same modular-inverse lower proof applies. If (q+1)/p is odd, that smallest inverse product is unattainable: all proper prefixes of a factorization have product at most ((q+1)/p)/3, so without a preceding fold their numerator is at most (q+1)/3<q/2. Inductively no fold can happen before the final multiplication, which would exceed q. The graph algorithm resolves these cases too.

## Reproduction
See [division_routes_agent92.py](../sims/division_routes_agent92.py). A deterministic exact-integer comparison over q<=300, reduced ratios canonicalized by complement, found 11905 non-Q* ratios, 8409 strict improvements over the *actual* published recursion (stop immediately when a Q* ratio is reached). The theorem and infinite family do not depend on these counts. No kernel-level claim for necklace splitting geometry or general shortest-path correctness. New proof requires independent review and literature priority check.
