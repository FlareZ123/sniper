# Rare prescribed complement edges: sharp quenched asymptotics

Agent 81, 2026-12-15. Author-level companion to the internally verified Nedela–Seifrtová–Škoviera Problem 1.6, extending A30's growing-prescribed-edge theorem. Independent proof and priority review pending; no additional original-problem count.

## Theorem

Let G be uniform labelled simple cubic on even n, M=3n/2, and r be a nonnegative integer with r=o(n^(3/4)) and n-6r=2 mod 4. Write p_r(G) for the fraction of all r-subsets F of E(G) for which F is a matching and there exists a partition A,J of V(G) such that G[A] is a tree and E(G[J])=F. Then, in probability,
```
p_r(G) / exp(-4 r^2/n - (80/9) r^3/n^2) -> 1.
```
The fraction i_r(G) of induced matchings satisfies
```
i_r(G) / exp(-4 r^2/n - (176/27) r^3/n^2) -> 1.
```
Consequently the fraction of induced r-matchings admitting the required extension is asymptotic in probability to exp(-(64/27) r^3/n^2). At r/sqrt(n)->c the unconditioned success fraction tends to exp(-4c^2). At r/n^(2/3)->c the induced-matching-conditional success fraction tends to exp(-64c^3/27). Both statements include c=0. The assertions are relative asymptotics, including when the fractions tend to zero exponentially. The same in-probability assertions hold under uniform unlabelled simple cubic sampling, by the asymptotic automorphism-expectation transfer used in the original proof.

We prove the stronger deterministic description that the fraction of r-subsets that are induced matchings and have no vertex outside their endpoints with three endpoint neighbours has the asserted asymptotic for every cubic graph sequence with O(1) bounded-radius defects, with quantitative errors below. The random reduction shows that the proportion of those eligible sets that do not extend tends to zero in probability.

## 1. Sparse forbidden-set counting lemma

Let a finite ground set have M elements and a family of forbidden pairs and triples, all triples containing no forbidden pair. Call a subset valid if it contains no forbidden set. Assume there is an absolute bound D on the number of other elements co-occurring in any constraint with a fixed element. Let I_k be the number of valid k-sets, and S_k be a uniform such set. The number of possible one-element extensions of S_k is M-k-B(S_k), where B is the number of excluded outside elements. Since B<=Dk, double counting gives
```
(M-(D+1)k)/(k+1) <= I_(k+1)/I_k <= (M-k)/(k+1).
```
In particular all required I_k are nonzero for k=o(M). For any fixed t and valid t-set T, uniformly in T and k=o(M),
```
P(T subset S_k) = (k)_t/M^t * (1+O(k/M)),                 (1)
```
where falling factorial is zero if k<t. Indeed deletion of T injects into valid (k-t)-sets. Conversely any valid (k-t)-set avoiding T and its at most tD co-occurrence neighbours extends by T. For a uniform valid j-set, deletion of a specified included element gives its inclusion probability at most I_(j-1)/I_j <= j/(M-(D+1)(j-1)); hence the excluded fraction is O(k/M). The ratio bounds above show I_(k-t)/I_k = (k)_t/M^t*(1+O(k/M)). All constants for fixed t depend only on D,t. Invalid T has inclusion probability zero.

Let H be the graph of forbidden pairs, let W=sum_x #{unordered nonadjacent pairs among the H-neighbours of x}, and let T_3 be the number of distinct forbidden triples. Suppose deg_H(x)=d except at O(b) elements, W=wM+O(b), T_3=hM+O(b), with all local degrees bounded. Pair-blocking excludes the union of H-neighbour sets of S_k. Inclusion-exclusion through pair intersections (Bonferroni for the error), together with (1), yields
```
E B_pair = d k - w k(k-1)/M + O(b k/M + k^3/M^2).
```
Explanation: the sum of degrees has error O(b k/M); pair intersections are indexed by W local nonadjacent pairs, each included with probability (k)_2/M^2*(1+O(k/M)); triple intersections have O(M) choices, each with inclusion probability O((k/M)^3). A triple constraint with two elements in S_k blocks its third, necessarily outside S_k. There are 3T_3 possible such occurrences, each with probability from (1). Two distinct occurrences blocking the same element require at least three distinct selected elements; likewise simultaneous pair-blocking and triple-blocking of an element requires three distinct selected elements since the triple contains no forbidden pair. There are O(M) local combinations in either case. Thus, by the same inclusion bound,
```
E B = d k + (3h-w) k(k-1)/M + O(b k/M + k^3/M^2).        (2)
```
No probabilistic independence of occurrences is assumed. The counts also hold for k=0,1. The probability a uniform r-set is valid equals I_r/binom(M,r). The exact ratio of successive probabilities is 1-E B/(M-k). Expanding the logarithm and summing (2) gives, uniformly r=o(M),
```
log P_valid(r)
 = -d r(r-1)/(2M)
   -(d+3h-w+d^2/2) r(r-1)(2r-1)/(6M^2)
   + O((1+b)r^2/M^2 + r^4/M^3).                         (3)
```
For the asymptotic expansion we only use r=o(M^(3/4)), b=O_p(1). The proof of (3) uses (2)/(M-k)=d k/M+(d+3h-w)k^2/M^2+O((1+b)k/M^2+k^3/M^3) (errors may be enlarged harmlessly); the log adds -d^2 k^2/(2M^2). Bounded degree guarantees the argument stays in the uniform Taylor neighbourhood.

## 2. Eligible marked sets in a cubic graph

Necessarily F is an induced matching: its endpoints lie in J, and an additional edge between endpoints would contradict E(G[J])=F. Put U=V(F). If v outside U has all three neighbours in U, v must be in A (otherwise an extra complement edge), and is isolated in G[A]. This is impossible for the regime in question: the cubic counting identity 4|J|=n+2+2r forces |A|>1 for large n.

The induced-matching pair graph on E(G) is H=L(G)^2, with adjacency at line-graph distance one or two. Add the following local forbidden sets to encode the isolated-vertex obstruction. For each v, choose one incident marked edge at each of its three neighbours u, excluding vu; form the set of distinct chosen edges. Keep only induced matchings (others already forbidden); the set has size two or three. Add all size-two patterns to H, deduplicate triples, then discard triples containing a now-forbidden pair. The resulting valid r-sets are exactly the eligible F. For if a valid induced matching has such a vertex v, the marked edges at its neighbours give a forbidden pattern. Conversely any contained pattern forces all three neighbours into U, with v outside U: if v were an endpoint, induced matching would prohibit its other two neighbours from also being endpoints. Each edge participates only in patterns centred at a neighbour of an endpoint, and the number of patterns at each centre is at most 8, so the co-occurrence degree bound is absolute.

Let b be the number of vertices of G whose radius-10 ball is not a tree. Away from O(b) edges, all local counts in the pair graph agree with the infinite cubic tree (including the added size-two patterns, which occur only at centres on triangles). There are d=12 conflicting neighbours of a root edge: four adjacent and eight at line distance two. Among the 66 unordered pairs of those twelve neighbours, exactly 26 are adjacent in the pair graph: on either side of the root edge, the two first edges contribute one adjacency, first edges to child edges contribute eight, and sibling child edges contribute two, giving eleven per side; between opposite sides only the four pairs of first edges conflict. Hence w=40. The enlarged pair graph has the same d,w away from O(b) elements, since any new pair constraint originates from a triangle centre and all the local data lie in bounded-radius balls.

Each tree-like centre v gives eight distinct triples, choosing one of the two edges away from v at each neighbour. These are pairwise nonconflicting. No triple can be produced by two centres with one centre tree-like: the second centre must lie within distance three via a shared marked edge; in the tree ball, contract the three marked edges. The two centres would each be incident to all three contracted vertices, creating a cycle. Nor can a tree-like centre's triple be removed by a new size-two constraint from a triangle centre: sharing a marked edge places the latter within distance three, contradicting the tree ball. There are therefore T_3=8n+O(b)=(16/3)M+O(b) distinct minimal triples. Thus h=16/3, and d+3h-w+d^2/2=60. With h=0 the same count for induced matching alone gives 44.

For a uniform simple cubic graph b=O_p(1): for each fixed cycle length the expected number of cycles in a uniform cubic pairing is bounded by counting the ordered distinct vertices and two designated stubs at each, then multiplying by the probability of those prescribed pairs. Conditioning on simplicity costs a bounded factor. Every non-tree radius-10 ball has its centre within bounded distance of a cycle of length at most 21 (take a breadth-first tree and an extra edge); bounded degree bounds the number of such centres per cycle. Formula (3), r=o(n^(3/4)), gives, if e_r(G) denotes the eligible fraction,
```
log i_r(G)=-4r^2/n-(176/27)r^3/n^2+o_p(1),
log e_r(G)=-4r^2/n-(80/9)r^3/n^2+o_p(1).                 (4)
```
These estimates include their absolute logarithmic errors; they are not merely leading rates.

## 3. Exact annealed marked-pair experiment

In the cubic configuration model choose uniformly 2r of the 3n stubs, pair them uniformly into r marked pairs, and pair the remaining stubs uniformly. Each pairing with an unordered r-subset of its pairs marked has the same probability, so this is precisely the uniform pairing with a uniform r-edge subset. Let I mean the marked endpoints are distinct and there is no further pair between their stubs. The exact probabilities for these two successive conditions are
```
P(distinct) = prod_(i=0)^(2r-1) (3n-3i)/(3n-i),
P(no internal | distinct)
 = prod_(j=0)^(4r-1) (3n-6r-j)/(3n-2r-2j-1).
```
The second product exposes the four remaining endpoint stubs per marked edge. On I their mates are a uniform injection into the 3(n-2r) outside stubs; conditional on the entire transcript the residual pairing is uniform.

Expanding the two product logarithms uniformly for r=o(n^(3/4)) gives the quadratic contributions -4r^2/(3n) and -8r^2/(3n), and cubic contributions -32r^3/(27n^2) and -16r^3/(3n^2), respectively, with total error O(r/n+r^2/n^2+r^4/n^3)=o(1). For the second cubic contribution, the leading sum of squared numerator/denominator offsets is sum_(j<4r)(32r^2+4rj-3j^2)=96r^3+O(r^2), multiplied by -1/(18n^2). Hence
```
P(I)=exp(-4r^2/n-(176/27)r^3/n^2+o(1)).
```
Let Z count outside vertices with all three stubs hit by the injection. Conditional on I, the set of 4r hit stubs is uniform among K=3(n-2r) outside stubs. The event Z=0 forbids the disjoint triples of stubs at each vertex. Apply (3) with d=w=0,h=1/3,b=0 and ground size K, selection size 4r:
```
P(Z=0|I)=exp(-(4r)^3/(3K^2)+o(1))
        =exp(-(64/27)r^3/n^2+o(1)).
```
The replacement of K by 3n changes the exponent by O(r^4/n^3). In particular
```
P(I,Z=0)=exp(-4r^2/n-(80/9)r^3/n^2+o(1)).               (5)
```
Importantly this is a relative estimate even when Z=0 is rare. Conditional on I,Z=0, the hit set is a uniform valid 4r-set in the disjoint-triple system. The inclusion bound (1) for pairs gives expected number t of vertices with exactly two hits at most O(r^2/n). Hence t/sqrt(n)->0 in probability under this conditioning, using r=o(n^(3/4)). This estimate does not divide by the small probability of Z=0.

## 4. Collision-tolerant cubic kernel and exact extension

After deleting the 2r marked endpoints and their incident pairs, the outside graph has t vertices of degree one, s vertices of degree two, and n-2r-s-t vertices of degree three, where s+2t=4r. Conditional on the exact endpoint transcript it is a uniform pairing of the residual stubs, also under I,Z=0.

Prune each original leaf by following its sole stub through any degree-two chain until a degree-three vertex is reached. Delete the leaf and its chain, and keep the terminal degree-three vertex with its two other stubs. Abort if another unprocessed leaf or an already-used terminal vertex is reached. In this exploration each next mate is uniform among the unexposed stubs. On nonaborted paths there are at most s degree-two steps and t terminal steps, with denominator at least 3n-O(r). The conditional chance to meet an unvisited degree-two vertex is at most O(r/n)=o(1); the conditional chance of an abort target at any step is at most O(t/n), since the leaf and used-terminal stubs number at most 3t. If L is the number of steps before completion/abort, each path has at most one terminating step, so E L <= t+O(r/n) E L, hence E L <=2t for large n (this also holds t=0). The chance of abort is O(t^2/n), truncated at one. Since t/sqrt(n)->0 in probability, this tends to zero conditional on I,Z=0. The argument allows arbitrary adjacent degree-two vertices and leaf paths of arbitrary length. On success all remaining vertices have degree two or three and the number of degree-three vertices is exactly
```
m=n-2r-s-2t=n-6r.
```
The remaining pairing is uniform conditional on the entire successful exploration transcript (a list of exposed pairs), not on any later condition.

Erase all remaining degree-two vertices, in deterministic order given that transcript. Use the exact A81 erasure operation: delete its two stubs, pairing their old mates if distinct; if they were paired together just remove that pair. For a prescribed output pairing on the surviving stubs, the preimages consist of one mutual-pair insertion and one split insertion per surviving stub. The number of preimages is thus constant, so each output pairing is exactly uniform. In particular the final pairing Q on 3m stubs is uniform conditional on the transcript, without conditioning on any erasure outcome.

For later lifting, flag a bad erasure if the erased stubs were mutually paired (a detached cycle after earlier erasures), or their joined mates create a new loop or parallel edge. At any erasure the input marginal pairing is uniform. The mutual-pair probability is at most 1/(3m+1); given distinct mates, the probability they lie at the same vertex is O(1/m); given different mate vertices, the chance there is an existing edge between them among the other pairs is at most 9/(3m-O(1)), by bounded degree and uniform residual pairing. There are O(r) erasures. Thus the chance of any flagged outcome is O(r/n), by union bound without conditioning on unflagged outcomes. If the original graph was simple and nothing flagged, all intermediate graphs and Q are simple (leaf pruning creates no edges).

By Bau–Wormald–Zhou (2002), on m=2 mod 4 the uniform simple cubic graph has, with probability 1-o(1), an induced tree with independent complement. Indeed optimal decycling number (m+2)/4 forces both by exact cubic degree counting, as in the original proof. Write q_m=o(1) for its failure probability and s_m for the pairing simplicity probability. Since Q is uniform conditional on any successful leaf transcript, P(Q simple and bad)=s_m q_m under that transcript.

Suppose the original graph is simple, the leaf pruning succeeded, erasures unflagged, and Q has such a partition A0,J0. Invert all erasures, putting every restored degree-two vertex in A. Each inversion subdivides an edge, at least one of whose endpoints is in A because J0 remains independent; it either subdivides a tree edge or adds a leaf. Therefore the induced tree property is preserved throughout. Every terminal vertex of a pruned path was among the erased degree-two vertices and is now in A. Restore each pruned path by successive leaf insertion from that terminal; put all restored vertices in A. Finally restore the marked endpoints in J, along with their original attachments. All outside neighbours of those endpoints were originally degree one or two, so are in A. The endpoints have only their designated marked edges among themselves by I, and no edges to J0. This gives E(G[J])=F and G[A] a tree exactly. No assumption of disjoint radius-two marked-edge neighbourhoods is made.

Consequently, conditional on I,Z=0, the probability of (original simple AND no extension) is o(1): the abort probability, erasure flag bound and uniform Q simple-bad probability above suffice. In particular one never conditions the kernel uniformity on original simplicity, which could bias it.

## 5. Relative quenched transfer

Let s_n->e^(-2)>0 be the usual cubic pairing simplicity probability. Conditioning a uniform pairing on simplicity gives the uniform labelled graph. Conditional on that graph the selected marked pairs give a uniform r-subset of its edges. For simple graphs the event I,Z=0 is exactly eligibility. From Section 4,
```
E_G(e_r(G)-p_r(G))
 = P(I,Z=0,original simple,no extension)/s_n
 = o(P(I,Z=0)).
```
Let a_n=exp(-4r^2/n-(80/9)r^3/n^2). By (5) the expectation is o(a_n), so Markov gives (e_r-p_r)/a_n->0 in probability. By (4), e_r/a_n->1 in probability. This proves p_r/a_n->1 and all the theorem's ratios. The unlabelled transfer uses the same E|Aut(G)|->1 fact as the original verified proof, applying it to each isomorphism-invariant exceptional event. No quantitative rate for BWZ is required.

## Scope, next frontier, and prior work

The parity n-6r=2 mod 4 is necessary by degree counting; the reduction uses it exactly. At r=o(sqrt(n)) the theorem recovers A30's conclusion; it resolves its critical success fraction and extends into the rare-event regime, up to o(n^(3/4)). The new scale n^(2/3) is explained by forced isolated vertices. The present proof does not cover r comparable to n^(3/4): distinct degree-one paths may collide, and fourth-order terms in the forbidden-set count need explicit treatment. An adjacent pair of outside vertices each having two marked endpoint neighbours is then a further genuine obstruction. There is no claim to solve the distinct deterministic Conjecture 1.5.

Inputs: [A81 original proof](../results/agent81-proof.md), [A30 growing-edge proof](../results/multi-edge-agent30.md), BWZ, *Decycling numbers of random regular graphs*, RSA 21 (2002), 397–413, DOI 10.1002/rsa.10069, and standard fixed-degree pairing simplicity and asymptotic automorphism estimates. A scoped web search on 2026-12-15 located Duckworth–Wormald–Zito, *Maximum induced matchings of random cubic graphs*, JCAM 142 (2002), 39–50, DOI 10.1016/S0377-0427(01)00457-5, concerning maximum induced matchings, and the original Nedela–Seifrtová–Škoviera article DOI 10.1016/j.disc.2024.114039. Neither retrieved abstract/excerpt states the prescribed-complement relative asymptotic. This is limited author priority screening, not an exhaustive independent novelty clearance. All proofs above are analytic; any subsequent computational checks are supporting diagnostics.
