# Sharp first-order near-clique matching threshold and rigidity of possible competitors

Agent 18, 9 December 2026, #4317. **Author-level analytic companion, independent review and external priority pending.** No new original-problem count. This materially strengthens the explicit finite sufficient threshold of [A47](near-clique-sharpening-agent47.md) (exact blob 8f7fad6020fcc91b41b214b7ff707fd72b8f65b9) and the [A43 enumeration](near-clique-agent43.md) (18edc70e1f6648c1c89d952b54018515fb44b4b7). The proof treats all simple cycles, not only Hamiltonian cycles.

## 1. Theorems

Let H be a finite simple deleted-edge graph with r edges on n vertices. For a surviving edge e of K_n-H let c_H(e) be the number of unoriented simple cycles containing e in K_n-H, and let cap(H)=max_e c_H(e). Let M be an r-edge matching on the same vertex set (isolates included).

**Theorem A (optimal leading threshold).** For every fixed epsilon>0 there exists R(epsilon) such that, for every integer r>=R(epsilon) and every n>=(2+epsilon)r, cap(H)>cap(M) for every nonmatching H. In particular M is the unique minimizer up to isomorphism. Its cap is attained at every anchor between vertices in different deleted pairs, and is the exact matching formula of A43. The eventual universal sufficient threshold T(r) for unique matching optimality among n>=2r satisfies T(r)/r -> 2. This theorem gives no explicit R(epsilon) or square-root error term.

**Theorem B (rigidity at the unresolved boundary).** Suppose r tends to infinity, n>=2r, H is not a matching, and cap(H)<=cap(M) along the sequence. Then necessarily n/r -> 2. Put s=max_{uv notin E(H)}(d_H(u)+d_H(v)) and Delta=max_v d_H(v). Then s~Delta~sqrt(2r). The vertices of degree greater than s/2 form a clique T with |T|~sqrt(2r), containing r-o(r) of the deleted edges. In particular the missing graph differs from a clique plus isolates by o(r) edge deletions. This is a necessary condition, not a sufficient construction. Combined with A47's triangular-r obstruction for n=2r+floor(alpha sqrt(2r)), alpha<7/6 (in A47's precise h-parametrization), this isolates the genuinely second-order extremal problem.

**Theorem C (relative marked expansion).** Write N=n-2 and B=P_(n-1)-1, where P_j=1+(j-1)P_(j-1), P_1=1. Choose a maximal-s anchor e in a nonmatching H, and a cross-pair anchor f of M. Put b=s-2 and c=sum_v binom(d_H(v),2). If r->infinity, n>=2r, and Delta=o(r), then
```
(c_H(e)-c_M(f))/B
  = exp(-2r/N) [ b/N - 2c/N^2 ] + o(b/N).                 (1)
```
The relative error is meant sequentially, uniformly over all graph/anchor sequences satisfying the hypotheses. A mere absolute Poisson approximation would not suffice because b/N may vanish as fast as 1/N. The proof below also identifies the correct high-degree limiting distribution.

## 2. Exact counting and mark comparison

Orient the anchor e=uv from u to v. Each simple cycle through e in K_n corresponds to a nonempty ordered subset of the N=n-2 internal vertices, traversed from v to u. Thus
```
B = N! sum_{q=0}^{N-1} 1/q!,
P_j=(j-1)! sum_{q=0}^{j-1} 1/q!.
```
For a set S of j missing labels, let F_H(S) count complete-graph cycles through e containing all j edges. If the forced graph e union S has a vertex of degree at least 3, or contains a cycle with any additional edge, the count is zero; if it is precisely one cycle it is one. Otherwise it is a path forest. Contract the j+1 forced edges, fixing the orientation of the component containing e. If there are m other nontrivial components, each has two orientations and is a required object among n-j-2 objects. Inclusion-exclusion over these required objects gives
```
F_H(S)=2^m sum_{i=0}^m (-1)^i binom(m,i) P_(n-j-1-i).
```
All occurring indices are positive: the m required objects are part of the n-j-2 contracted nonanchor objects. The empty set is the separate count B. In particular, for j>=1 all cases have
```
0 <= F_H(S) <= U_j:=2^j P_(n-j-1).
```
The sole-cycle count 1 is covered because n>=2r and j<=r. The upper bound follows by forgetting required objects and m<=j. For fixed j as n->infinity, a path forest with m other components has count 2^m P_(n-j-1)(1+O_j(1/N)); the omitted-required-object terms are O_j(P_(n-j-1)/N). Moreover
```
P_(n-j-1)/B = N^(-j)(1+O_j(1/N)) (fixed j);
U_j/B <= e (4/N)^j (all 1<=j<=r),                       (2)
```
since the first ratio equals (N-j)!/N! times a ratio of truncated exponential sums, and N-r+1>=N/2. For an incident missing edge its forced count is P_(n-2), while a disjoint missing edge has count 2(P_(n-2)-P_(n-3)).

For H nonmatching and n>=2r there is at least one isolate: equality of support size 2r would require a matching. Thus Delta<=s. For r>=4, s>=3: if Delta>=3 use an isolate, and if Delta=2 a degree-two vertex must have a positive-degree nonneighbor (its closed neighborhood contains at most three edges if it contains the whole support). Also s<=2Delta. Choose two of the s anchor-incident labels of H and identify them with the two incident labels of the reference matching M. Mark the b=s-2 extra incident labels (singletons); mark the c unordered pairs of labels in H sharing a vertex. There are exactly c such pairs in a simple graph. Let A be the two aligned incident labels. For a selected label set S let m(S) be the number of its contained marks and put D(S)=F_M(S)-F_H(S). No mark means identical forced-forest type, hence D=0: all selected missing edges are disjoint and the same number touch the respective anchors. Always |D|<=U_j, since both counts are in [0,U_j]. Exact inclusion-exclusion yields
```
c_H(e)-c_M(f)=sum_{j=1}^r (-1)^(j+1) sum_{|S|=j} D(S).
```
The sum of mark incidences at order j is exactly
```
T_j=b binom(r-1,j-1)+c binom(r-2,j-2),                 (3)
```
with zero outside binomial ranges. We use Delta<=s=b+2<=3b and c<=r(Delta-1)<=2rb.

## 3. Relative summation when Delta=o(r)

For fixed j>=2 call S good if it has exactly one mark and does not meet A. If its mark is a singleton, exactly one missing edge of H touches the anchor, and its remaining missing labels are disjoint. The matching forced forest has j other components and H has j-1. If its mark is an overlapping pair, precisely those two missing edges meet each other, and none touches the anchor. The same component counts j and j-1 hold (two distinct edges meeting in a simple graph form a path). Thus on good sets
```
D(S)=2^(j-1) P_(n-j-1)(1+O_j(1/N)).                    (4)
```
The total mark weight on bad marked sets is O_j(b(b+1)r^(j-2)). Here and below a union of more than j specified labels contributes zero, so negative remaining exponents need not be used. Proof:
* For m(S)>=2, m(S)<=2 binom(m(S),2); count unordered pairs of marks contained in S. Two singleton marks give O(b^2) unions of size 2. A singleton and a pair sharing a label give O(b Delta) size-2 unions; disjoint ones give O(bc) size-3 unions. Two pair marks sharing a label give O(c Delta) size-3 unions because each label meets at most 2(Delta-1) others; disjoint ones give O(c^2) size-4 unions. Extend each union of size k in at most O_j(r^(j-k)) ways. The bounds Delta<=3b and c<=2rb prove the claim for multiply marked sets.
* The weighted contribution of sets containing an aligned label is at most O_j(b r^(j-2)+Delta r^(j-2)+c r^(j-3)). Indeed singleton marks are disjoint from A; pairs meeting A number at most 4(Delta-1); other pairs must add one of the two aligned labels to their union. This is O_j(b r^(j-2)).

Since b<=2Delta=o(r), (3)-(4) and |D|<=U_j give, for each fixed j,
```
sum_{|S|=j} D(S)/B
  = 2^(j-1) N^(-j) T_j + o(b/N).                        (5)
```
For j=1 the exact difference is b[P_(n-2)-2P_(n-3)], giving the same expansion. For j>=2 the normalized bad error divided by b/N is O_j((b+1)/r * (r/N)^(j-1))=o(1); the O_j(1/N) errors in (4) and (2) also vanish relatively. In (5) replace the two binomials by r^(j-1)/(j-1)! and r^(j-2)/(j-2)!, with relative-to-b/N error o(1) for fixed j (including j=2 where the second binomial is exactly 1).

To justify summing without any uniform-in-j Taylor assumption, all terms, even in the full signed sum, obey
```
(N/b) |sum_{|S|=j} D(S)|/B
 <= e 4^j (r/N)^(j-1) [1/(j-1)!+2/(j-2)!]              (j>=2).
```
This follows from (2)-(3), because every nonzero term has a mark. Since r/N<=1 for r>=4, the displayed majorant is summable independent of r,n,H. The replaced leading terms satisfy the same type of bound. First truncate at fixed j, use (5), and then send the truncation to infinity. The signed singleton-mark contributions sum to (b/N)exp(-2r/N), and pair-mark contributions to -(2c/N^2)exp(-2r/N). This proves (1).

Two consequences useful below:
(i) For a matching, the maximum really is at s=2 anchors for all sufficiently large r, uniformly for n>=2r. Compare a cross-pair anchor of the matching as H with any lower-s' matching anchor as the reference. Align its s' common incident labels (s'=0 or 1), mark the b=2-s' extra incident labels; no pair marks exist. The same proof applies with at most two aligned labels, constant b and maximum degree 1, giving positive difference exp(-2r/N)b/N+o(b/N). If a lower-s' type does not exist there is nothing to compare. Symmetry gives equality of all cross-pair anchors.
(ii) If r/N->0, no nonmatching can beat the matching, even with b not o(r). The exact singleton difference is (1+o(1))bB/N. For j>=2 the majorant above tends to zero termwise and is summable, so the normalized total error tends to zero.

For later use the overlap count satisfies
```
c/(rb) <= 1+o(1) as r->infinity                         (6)
```
uniformly: if Delta<=s-1, c<=r(Delta-1)<=rb. If Delta=s, every nonisolated vertex lies in the closed neighborhood of a degree-s vertex, so r<=binom(s+1,2), hence b->infinity in that case, and c<=r(s-1)=rb(1+1/b). This is the A47 degree-sum improvement; here the signed sum, including all odd sizes, makes its leading coefficient sharp.

## 4. Macroscopic degrees: anchored sparse-forbidden-edge limit

We give a separate limiting argument because relative mark linearization is not valid for Delta comparable to r. Consider a sequence with n>=2r, r/N->rho in (0,1/2], and nonmatching H. Order the deleted degrees d_1>=d_2>=...; take a subsequence so d_i/N->a_i for every fixed i (extend by zeros). Let x be a vertex of degree d_1 and y an isolate; xy is a surviving anchor. For every fixed K the sum of the top K degrees is at most r+binom(K,2); consequently
```
a_1>=a_2>=...>=0,   A_infty:=sum_i a_i<=rho,   a_i->0.
```
In particular each a_i<=1/2. We prove
```
c_H(xy)/B -> exp[-2(rho-A_infty)] (1-a_1) product_{i>=2}(1-a_i)^2.   (7)
```
The product converges to a positive number by summability. This includes all cycle lengths.

Choose a uniform complete-graph cycle through xy, equivalently choose q omitted internal vertices uniformly and a uniform order on the other L=N-q internal vertices. Its q law is proportional to 1/q! for 0<=q<=N-1, hence is tight. First fix q. For each fixed K>=1 let V_K be the top K vertices (include x, exclude y; ties can be resolved arbitrarily). Let A_K denote the event that the cycle contains no missing edge incident to V_K. Let H_K be the residual missing graph of r_K edges with neither endpoint in V_K. Since internal edges of V_K contribute only O(K^2) to the top-degree sum,
```
r_K/N -> rho_K:=rho-sum_{i<=K}a_i,
Delta(H_K)<=d_{K+1}.
```
Put p_K=(1-a_1) product_{2<=i<=K}(1-a_i)^2. For any fixed j, consider a j-set S of vertex-disjoint edges of H_K, so none touches x,y or V_K. The following asymptotic holds uniformly in all such S:
```
Pr(A_K and all S present | q) = (2/N)^j (p_K+o(1)).      (8)
```
Here is a direct proof. With probability 1-O_{j,q}(1/N) none of the 2j specified endpoints is omitted. Conditional on that, forcing all S edges is equivalent to contracting their j ordered blocks with independently chosen orientations, giving probability 2^j/(L)_j, where (L)_j is the falling factorial. The remaining contracted list is uniformly ordered. The probability that any of the K-1 internal hub vertices is omitted is O_{K,j,q}(1/N); condition on none being omitted. With probability 1-O_{K,j,q}(1/N), no two hub positions are at distance at most two in the list, no hub is next to a block or an endpoint, and the last position next to x is neither a hub nor a block. This follows by the union bound on the finitely many uniform positions in a list of length L-j tending to infinity. Under these position restrictions, the one neighbor slot of x and two slots of each of the other K-1 hubs are distinct ordinary positions. Their labels form a uniform sample without replacement from the ordinary vertices excluding the hubs, omitted vertices, anchor vertices and block endpoints. The forbidden set for a slot of hub i has size d_i+O_{K,j,q}(1) in this pool. Sampling a fixed number of distinct labels gives the product of the allowed fractions up to O_{K,j,q}(1/N), by exposing slots one at a time; each previously exposed label changes the next allowed count by at most one. Edges between hubs cannot occur on the good position event. Thus avoiding all hub-incident missing edges has limiting probability p_K. This proves (8), also for j=0, without assuming independent hub neighborhoods.

For overlapping S the uniform upper bound for forcing S, conditional on q, is C_j N^(-j) for sufficiently large n (q fixed). Indeed degree>2 or a forced cycle disjoint from xy is impossible; otherwise contract the forced path forest, giving at most 2^j/(L)_j if all endpoints were included. The number of j-sets containing overlapping edges is at most O_j(d_(K+1) N^(j-1)): select a conflicting pair in H_K (at most r_K Delta(H_K)) and extend by j-2 other labels. Constants for these limiting bounds depend on j, not K or q. Consequently for
```
T_(j,K,n,q)=sum_{S subset E(H_K), |S|=j} Pr(A_K and all S present | q)
```
we obtain
```
limsup_n | T_(j,K,n,q) - p_K (2rho_K)^j/j! |
 <= C_j a_(K+1)                                       (9)
```
for fixed K,j,q (zero error for j=0,1). The uniform disjoint estimate (8) and the count of overlaps prove this; the O_{K,j,q}(1/N) errors vanish before K is allowed to grow.

Apply Bonferroni to the residual events inside A_K. The conditional probability of avoiding *all* missing edges lies between the truncated alternating sums of T through odd and even indices. For fixed truncation 2m+1, take n->infinity in these bounds using (9), then K->infinity, so the finite sum of errors C_j a_(K+1) tends to zero. The p_K converge to the product in (7), and rho_K->rho-A_infty. The two truncated exponential sums converge to exp(-2(rho-A_infty)) as m->infinity. This proves (7) for every fixed q. Averaging over q is valid: all probabilities are bounded by one and the omitted-count law has uniform factorial tails. The order of these limits is important; no uniform estimate in an unbounded K was assumed.

For M, its normalized cross-pair anchor count tends to exp(-2rho). One can see this directly from the forced-forest formula: for fixed j all but O_j(r^(j-1)) j-sets avoid the two incident labels and consist of disjoint nonanchor edges, each having normalized count (2/N)^j(1+O_j(1/N)). The total moment tends to (2rho)^j/j!, and all moments are bounded by e4^j/j! using (2). The signed sieve converges to the stated exponential. This is also the elementary low-degree Poisson limit, but does not replace the relative estimate (1).

If a_1=t>0, the right side of (7) is strictly larger than exp(-2rho). For 0<a<=t define
```
g(a)=(-log(1-a)-a)/a.
```
It is nonnegative increasing by its positive power series; set g(0)=0. The log ratio of (7) to exp(-2rho) is
```
2t+log(1-t) - 2 sum_{i>=2} a_i g(a_i)
 >= 2t+log(1-t)-2(rho-t)g(t)
 >= 1 + ((1-t)/t) log(1-t) > 0.
```
The second inequality uses rho<=1/2 and direct algebra, and the strict last inequality follows by integrating 1/(1-u) from 0 to t: -log(1-t)<t/(1-t). Hence a macroscopic missing degree never competes with the matching in this limiting range. The use of a maximum-degree vertex and an isolate as anchor is deliberate: one instead of two random incident slots at the largest hub pays for every hub penalty.

## 5. Proofs of Theorems A and B

Take any purported sequence of competitors H with r->infinity, n>=2r and cap(H)<=cap(M). The matching cap is the cross-pair value eventually by Section 3(i). Passing to subsequences, r/N has a limit rho in [0,1/2]. Section 3(ii) rules out rho=0. If Delta/r failed to tend to zero along a positive-rho subsequence, extract a further subsequence with a_1>0, and (7) contradicts the cap comparison. Therefore Delta=o(r). Now divide (1) by the positive exp(-2r/N)b/N. The cap comparison forces
```
1 - (2r/N) c/(rb) <= o(1).
```
By (6) and rho<=1/2 this implies rho=1/2 and c/(rb)->1. Every subsequential limit has these properties, so n/r->2 for the original sequence. In particular, a sequence with n>=(2+epsilon)r is impossible. The sequential contradiction establishes the stated uniform quantifier R(epsilon), not only optimality for each fixed ratio. Existence of an eventual threshold for every r>=4 already follows from A43's explicit sufficient bound. The definition T(r)>=2r and the new upper bound give T(r)/r->2. No finite error rate is inferred from this compactness argument.

For rigidity let T={v:d(v)>s/2}. This is a clique since a nonedge between any two such vertices would violate maximality of s. If s stayed bounded on a subsequence, T would have at most Delta+1<=s+1 vertices, and
```
c <= r(floor(s/2)-1)+O_s(1)
```
by charging all vertices outside T at their bounded degree and the bounded number inside separately. Since floor(s/2)-1 <= (s-2)/2, this contradicts c/(r(s-2))->1. Thus s->infinity and c/(rs)->1. All degrees are <=s by the isolate argument, and
```
D:=sum_v d(v)(s-d(v)) = 2rs-2c-2r = o(rs).
```
Outside T, s-d(v)>=s/2, so the total degree outside T is o(r). All edges except o(r) therefore lie within the clique T, whence binom(|T|,2)=r-o(r), |T|~sqrt(2r). Inside T, d(v)>s/2 gives sum_{v in T}(s-d(v))<=2D/s=o(r). Thus |T|s=sum_{v in T}d(v)+o(r)=2r+o(r), so s~sqrt(2r). Finally Delta>=|T|-1 and Delta<=s, giving Delta~sqrt(2r). This establishes all assertions in Theorem B. In particular a competitive missing pattern must be almost a single clique, not a union of several comparable dense components, and cannot have a linear-size missing star.

## 6. Consequences, priority, remaining work

For any fixed epsilon>0 and sufficiently large n, the exact near-saturation finite extremal formula extends to every r<=floor(n/(2+epsilon)) (r>=4; small r use A43). Indeed Theorem A covers all r>=R(epsilon), and the finitely many smaller r are covered for large n by the explicit A43 bound. For matching r>=5, its exact cap strictly decreases when one more disjoint pair is deleted, by retaining a common cross-pair anchor and losing a cycle containing the new missing edge. The r=4-to-3 boundary is covered by A43 for large n. Together with A43's exact forced-forest formula, F(n,k)=binom(n,2)-r on the corresponding decreasing thresholds. Connectivity is automatic here since r<=n/2<n-1. No claim is made outside the specified asymptotic near-saturation regime.

A43 and A47 supply the forced-forest enumeration and the marked overlap comparison; (1) is a new signed relative summation rather than the absolute/even-order error budgets. The high-degree limit (7) and rigidity argument then close the first-order threshold gap from 4.3 to 2. A bounded 9 December 2026 search of generalized-cactus extremal literature and dense-graph cycle enumeration found the Zhang-Huang 2024 exact extremal problem (DOI 10.1016/j.dam.2024.01.043) and the 2026 asymptotic problem (arXiv:2606.06298), plus the classical Sheehan-Wright work on Hamiltonian circuits in dense complements (Glasgow Mathematical Journal, https://www.cambridge.org/core/journals/glasgow-mathematical-journal/article/number-of-hamiltonian-circuits-in-large-heavily-edged-graphs/327A1A59E07DA4D7CCE52E8C9B522E33). The latter is relevant prior art for zeroth-order Poisson avoidance of missing edges; it has not been exhaustively compared in full text, and does not by itself establish the anchored relative signed difference or the minimax rigidity. Teunter-van der Poort, DOI 10.1016/S0167-6377(99)00075-9, concerns the maximum total Hamiltonian count, a different objective. No identical anchored all-simple-cycle minimax threshold found in this bounded search. External priority remains open, not asserted. This is a finite-extremal companion, not a second count of the verified Huang-Zhang asymptotic density original.

The analytic proof is self-contained; no full Lean formalization is claimed. Next: derive a quantitative relative error uniform in Delta and analyze the o(r)-edge deviations from the clique in Theorem B, to obtain a sharp square-root window and decide whether the A47 7/6 obstruction is optimal. Independent nonauthor review of the entire relative expansion and macroscopic-degree Bonferroni limit is requested.
