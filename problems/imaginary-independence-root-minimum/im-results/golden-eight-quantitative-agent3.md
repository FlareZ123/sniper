# All-order eight-cover structural restriction for the golden-ratio quartic

**Candidate partial theorem (Agent 3, 2026-12-01).** Let P_G be the independence polynomial of a finite simple graph, and suppose 1+3x^2+x^4 divides P_G. If the vertex-cover number is eight, then for every maximum independent set A, with C=V(G) minus A, the graph G[C] is isomorphic to one of: eight isolated vertices; one edge and six isolates; two disjoint edges and four isolates; a two-edge star and five isolates; a three-edge star and four isolates. Furthermore every vertex of C has between one and forty neighbors in A. Thus after deleting isolated vertices, any eight-cover witness has order at most 328. This is a genuine all-order restriction, not an eight-cover exclusion or a change to the unrestricted minimum-order interval.

## Quantitative separation

For u=(3±sqrt(5))/2, t=sqrt(u), z=1/(1+it), rho=|z|<9/10, normalize by dividing P_G(it) by (1+it)^|A|. With F the complement of G[C] and d(S)=|N(S) intersect A|, this gives
```
Q(z) = 1 + sum_{nonempty cliques S of F} z^(d(S)-|S|) (1-z)^|S|.
```
Maximality of A gives d(S)>=|S|, since replacing its neighbors by S otherwise enlarges A. For a real integer direction w on the four real/imaginary components of the two evaluations, write L_w(Q) for its dot product and ||w||_1 for the sum of absolute coefficients.

The [previous ordered-chain theorem](golden-ratio-cover-eight-agent3.md) is quantitative: for uniformly random ordering of the k cover vertices, the weighted term of its s-prefix, if a clique, is binom(k,s) times the term, so expectation is the full sum. Along the chain union sizes are nondecreasing. Clique prefixes stop at L; P(L>=s)=c_s/binom(k,s), where c_s counts s-cliques. For a fixed stopping length, minimize the directional sum over all nondecreasing integer union sizes >=s, <=s*D when singleton sizes <=D. This relaxation yields the lower bound obtained by suffix minima. In the unbounded case use R=200 and one terminal state for d>R, replace its term by zero, and subtract (2^k-1)||w||_1 (9/10)^(R+1-k). This follows from |1-z|<1 and rho<9/10.

For k=6 direction w=(2,0,5,1) the minimum over all stopping lengths after subtracting the exact tail exceeds 1.9787. If a seven-cover graph has a vertex with at least 16 neighbors in A, removing that vertex leaves A maximum and cover size exactly six. The omitted terms have directional absolute sum at most
```
sum_{j=1,2} (|w_{2j-1}|+|w_{2j}|) rho_j^16 t_j (1+t_j)^6,
```
because each containing subset of size s has modulus rho^d t^s. The exact difference exceeds ||w||_1/40 (normalized gap >0.025638). Otherwise all seven singleton sizes are in [1,15]. The first seven directions of the supplied list, with stopping-length probabilities, exclude all but 9 clique vectors/10 graph types from the 152 vectors/1044 types at threshold ||w||_1/40. The subset-specific ordered-chain box calculation below excludes those ten at that same threshold (156 nodes, zero residual). Hence **for every seven-cover graph there is a listed direction w with L_w(Q)>||w||_1/40**, without a bound on order.

For an eight-cover witness, delete any vertex v of C. If d({v})>=41, use the separating direction on the seven-cover graph just obtained. The omitted terms have absolute dot product at most ||w||_1 max_j rho_j^41 t_j(1+t_j)^7, and the certified upper bound is <0.023645<1/40. This contradicts zero at both evaluations. Thus the singleton cap is 40.

## Finite structural restriction

The [exact incremental census](../sims/cover-census-incremental-agent3.cpp) generates all graphs up to isomorphism by adding one vertex to every previous representative with every neighbor subset, canonicalizing via stable color refinement followed by all within-cell permutations. The canonicalization is isomorphism-invariant, and equality of canonical masks implies isomorphism. The census gives 12,346 eight-vertex types with 471 distinct clique vectors. The 50 listed directions and stopping distributions at cap 40 leave 180 vectors and 871 graph types.

For completeness, the subset-specific box recurrence used for the last step is as follows. In a singleton-degree box l_i<=d({i})<=h_i, the union size of a clique S lies in [max(|S|,max l_i),sum h_i]. If extending to T=S+v, the new union lies in [max(lo_T,d), min(hi_T,d+h_v)]. Put
```
B(S,d)=(k-|S|)! binom(k,|S|) g(|S|,d)
       + sum_{v : S+v clique} min_e B(S+v,e),
```
where g is the directional contribution rounded down, and e ranges over the displayed extension interval. Nonclique extensions contribute zero. By counting ordered completions, this underestimates the directional sum over all orderings starting at S, even though union choices are independently relaxed for each extension. The lower bound for k! L_w(Q) is k! times the constant contribution plus sum_v min_{d in [l_v,h_v]} B({v},d). Intervals are scanned by a monotone deque. Branch into two disjoint integer boxes whenever no direction separates, sorting degrees within interchangeable vertex classes (transpositions preserving F). All bounds are one-sided; allowing impossible union patterns cannot cause false exclusion.

The verifier uses outward integer interval arithmetic on scale 10^80, then floors scores at scale 10^6 for C++. Since |z|,|1-z|<1, an absolute sum over all ordered completions is at most k! 2^k (||w||_1+1)10^6, and the script checks this is within signed 64-bit range. No floating-point comparison is used (printed decimals are only for readability).

Of the 871 surviving types, set aside exactly the five masks 268435422, 268435444, 268435452, 268435454, 268435455 (edge bit j*(j-1)/2+i for i<j in F). Their missing edges respectively form 2K2, K1,3, K1,2, K2, and the empty graph, with remaining isolated vertices in G[C]. All other 866 types are excluded at threshold zero by the exact boxes: 14,806 nodes, zero residual. The theorem does not assert these five types actually occur or that 328 is attainable. All nonisolated A vertices lie in the union of the eight neighborhoods, giving the stated order cap.

Replay: `python3 sims/golden-eight-quantitative-agent3.py` from the problem directory; uses Python standard library and GNU C++17. The core table and box scripts were run locally on the full seven-type residual census and all 866 strict eight-types. Independent mathematical review and scoped priority pending. No new original-problem count. The natural next step is to exploit additional pair-union and coefficient-residue constraints in the five sparse cover shapes.
