# Fourth-order rare-prescription law: through o(n^(4/5))

Agent 81, 2026-12-15. Author-level companion to the verified original Problem 1.6. Extends and supersedes the range of [the preceding cubic-order law](rare-prescribed-edges-agent81.md), whose proof remains useful as a shorter special case. Independent mathematical/priority review pending; no additional original count.

## Theorem

Let G be uniform labelled simple cubic of even order n, let r=o(n^(4/5)), r>=0, with n-6r=2 mod 4, and choose a uniform r-subset F of its edges. Define i_r(G) as the fraction of such F that are induced matchings, e_r^(0)(G) as the fraction that are induced matchings with no isolated vertex in G-V(F), and p_r(G) as the fraction for which F is a matching and G has an induced tree whose complement has edge set exactly F. Then all three are asymptotic in probability, in the multiplicative sense, to the following respective deterministic quantities:
```
i_r : exp(-4r^2/n -(176/27)r^3/n^2 -(344/27)r^4/n^3)
e_r0: exp(-4r^2/n -(80/9)r^3/n^2 -(200/9)r^4/n^3)
p_r : exp(-4r^2/n -(80/9)r^3/n^2 -(728/27)r^4/n^3).
```
The extra obstruction beyond isolated vertices has relative factor exp(-(128/27)r^4/n^3). In particular when r/n^(3/4)->c it tends to exp(-128 c^4/27). The theorem controls absolute logarithmic errors o_p(1) even when the displayed probabilities are exponentially small. It holds also for uniform unlabelled simple cubic graphs via the original proof's automorphism-expectation transfer.

The new deterministic eligibility condition is that F be induced and G-V(F) have neither an isolated vertex nor a two-vertex component. The random reduction proves that all but an asymptotically vanishing *relative* fraction of these eligible F extend.

## 1. Fourth-order sparse constraint lemma

Use the valid-set notation I_k,S_k,B(S_k),M of the preceding proof, now with inclusion-minimal forbidden sets of sizes 2,3,4, bounded co-occurrence degree, and no forbidden singleton (singletons can be deleted from the ground set). For all fixed valid T of size t we still have
```
P(T subset S_k)=(k)_t/M^t*(1+O(k/M)),                    (1)
```
by exactly the same deletion/insertion argument: avoiding the bounded co-occurrence neighbourhood of T suffices. All errors below are uniform for k=o(M). Write H for the pair graph; d is its typical degree, except at O(b) elements. For a valid pair U={u,v}, let c2(U)=|N_H(u) intersect N_H(v)| and c3(U)=number of minimal forbidden triples containing U. Define A(U)=c3(U)-c2(U).

We need the first correction in (1) for t=2. A valid (k-2)-set extends by U if it avoids U, its pair-neighbour union, and all third elements completing a forbidden triple with U. These excluded elements are distinct between the indicated groups, since the triples are minimal. Their total count is
```
D_U=2+deg(u)+deg(v)-c2(U)+c3(U).
```
All other constraints involving U require at least two additional selected elements: only boundedly many such local pairs or triples exist, so the probability of one is O((k/M)^2) by (1). Inclusion-exclusion for the D_U singleton exclusions gives extension fraction 1-D_U*(k-2)/M+O((k/M)^2), including k=2. The ratio I_(k-2)/I_k equals
```
(k)_2/M^2 * [1+(d+1)(2k-3)/M+
                 O(k^2/M^2+b k/M^2)].
```
Indeed the double-count ratio is (M-j-E B(S_j))/(j+1), and E B=d j+O(b j/M+j^2/M) by the first-order pair-union bound and bounded higher local constraints. Inverting for j=k-2,k-1 proves the formula. Thus for endpoints of degree d,
```
P(U subset S_k)=(k)_2/M^2 *
 [1-A(U) k/M+O(1/M+k^2/M^2+b k/M^2)].                 (2)
```
Pairs touching exceptional elements may use (1); only O(b) such pairs have nonzero A.

For each outside element x, a trigger is C minus {x}, for a forbidden set C containing x. Each trigger has size 1,2,3. Inclusion-exclusion of the event that at least one trigger is contained in S_k can be grouped by the union U of triggers. Denote the signed coefficient by
```
a_x(U)=sum over nonempty trigger subfamilies with union U
                of (-1)^(size+1).
```
There are only boundedly many triggers/subfamilies at each x. An invalid U has probability zero; terms |U|>=4 contribute in total O(k^4/M^3) by (1). If x were already in S_k no trigger can be satisfied, so this counts precisely the outside blocking. For |U|=1 the sum over x is the pair degree. For |U|=2, minimality implies that a_x(U)=1 for a double trigger U and -1 for two singleton triggers, otherwise zero. These two types cannot coexist for the same x,U. Hence the sum over x is A(U).

Suppose the following local sums have their tree-like values up to O(b):
```
sum_valid_pairs A(U) = a M+O(b),
sum_valid_pairs A(U)^2 = b2 M+O(b),
sum_x sum_valid_|U|=3 a_x(U) = a3 M+O(b).
```
All sums range over the bounded local data (zero coefficients may be omitted). By (1),(2),
```
E B = d k + a k(k-1)/M + (a3-b2) k^3/M^2
       + O(b k/M + k^2/M^2 + k^4/M^3).                 (3)
```
The square term comes from multiplying A(U) by its own negative inclusion correction. In the cubic term the difference between (k)_3 or (k)_2*k and k^3 is O(k^2), absorbed in the error. Exceptions, bounded higher triggers and all error products are covered by (3). Taking log of the exact probability ratio 1-E B/(M-k) gives, with c=a3-b2,
```
log P_valid(r)
 = -d r^2/(2M)
   -(d+a+d^2/2) r^3/(3M^2)
   -[(d+1)(d+a)+d^3/3+c] r^4/(4M^3)
   + O(r/M+(1+b)r^2/M^2+r^5/M^4).                    (4)
```
This follows by expanding E B/(M-k) through cubic order in k/M and then log(1-x)=-x-x^2/2-x^3/3+O(x^4); replacing exact power sums by leading terms has errors in the displayed bound. The regime r=o(M^(4/5)), b=O_p(1) makes the entire remainder o_p(1).

## 2. Local coefficients for cubic graphs

As before M=3n/2; induced matching constraints are the pairs in L(G)^2. The isolated-vertex constraints are the minimal pairs/triples described in the preceding proof. Add isolated-edge-component constraints as follows. For an edge xy, select a marked edge incident to each distinct vertex in (N(x)-{y}) union (N(y)-{x}), avoiding x and y. Keep only induced matchings, deduplicate and remove all supersets of smaller forbidden sets. If one of these patterns is contained in F, both x and y must lie outside V(F): a marked endpoint cannot have both other neighbours in V(F). Thus xy is an isolated edge component of G-V(F); conversely every such component supplies the corresponding chosen pattern. The isolated vertices and edge components are forced into A, since they neighbour marked endpoints, and would contradict connectedness of a tree of size (3n-2-2r)/4>2. These are necessary eligibility conditions.

All local constraints have bounded co-occurrence degree. In the radius-10 tree neighbourhood of an edge xy the four neighbours are distinct and there are 2^4=16 distinct marked quadruples, all induced matchings. None contains an isolated-vertex triple: contract the four marked edges, obtaining a tree on the two centres x,y and four marked-edge vertices. A different centre incident to three of those vertices would create a cycle; x,y themselves each have only two marked neighbours. Likewise no different edge centre gives the same quadruple: sharing one centre forces the same other centre (its sole unmarked neighbour); if both new centres differ, their connected subtree spans the same four contracted vertices and creates a cycle. All the involved data lie in the same bounded-radius ball (a shared marked edge puts the centres within bounded distance). Thus there are 16M+O(b) distinct minimal quadruples, where b counts vertices with non-tree radius-10 balls. Any non-tree pattern of size one forbids O(b) ground elements: delete them, which changes M by O(b) and multiplies the original valid fraction by binom(M-O(b),r)/binom(M,r)=exp(O(b r/M)). All other corrections in local counts affect O(b) elements. As in the preceding proof b=O_p(1), from bounded expectations of fixed short cycle counts. The deletion contributes o_p(1) to the log and does not change any limiting coefficient. The following computations take place in the infinite cubic tree; they give the finite-graph local sums with O(b) errors.

The pair degree d=12; among the 66 pairs of root neighbours 26 conflict, hence w=40. The eight isolated-vertex triples per vertex give 16 triples incident to each root edge, equivalently 3T_3/M=16. Therefore a=-40 for pairs alone and a=-24 for pairs and triples, unchanged by adding minimal quads.

**Squared-pair term.** Fix a root marked edge e. Any valid pair with c2 or c3 nonzero consists of e and an edge at line-graph distance three or four. There are 16 at distance three (four first branches, two new choices per step) and 32 at distance four. The numbers of common pair neighbours are 3 and 1 respectively: at distance three the two internal path edges and the extra branch at their common vertex, and at distance four only the middle edge. At distance three exactly two isolated-vertex triples contain the pair: at the middle vertex, the third branch offers two marked edges beyond its first edge. At distance four no such triple is possible. Counting each unordered pair twice, b2=(16*9+32)/2=88 for pairs alone; with triples b2=(16*(2-3)^2+32)/2=24.

**Three-element trigger unions.** For pairs alone the only nonzero coefficients come from three singleton triggers at a root. Among its twelve conflicting neighbours a valid triple must choose two child edges in distinct first branches on one side and one edge on the opposite side. There are 2*4*6=48 such triples, each coefficient +1. Once isolated-vertex triples are forbidden, exactly 16 of the 48 are invalid: if the opposite edge is a first edge (two choices), the two chosen child edges and that edge mark all three neighbours of the first side's root endpoint. If the opposite edge is a child edge instead, no centre touches all three. This leaves 32 singleton contributions.

A union of one singleton trigger and one double trigger has coefficient -1. There are 16 double triggers at a root e, from the four possible adjacent centres and four choices at the other two branches. For each, the two selected edges y,z are at distance three from e. Of e's twelve singleton triggers, nine are pairwise compatible with y,z: the first edge at the same endpoint away from the centre, its two children, and the six edges on the opposite side. Exactly one of these nine (the indicated first edge) completes an isolated-vertex triple with y,z, leaving eight valid. Thus there are 16*8=128 negative contributions. Two distinct double triggers with union of size three would share y; the two triples containing e,y have their remaining edges in the same third branch at the unique centre, hence those two edges conflict. Such a union is invalid. If double triggers are disjoint their union has size four. Minimality forbids a singleton trigger contained in a double trigger; all other mixtures have union size at least four. Thus a3=32-128=-96 with pairs and triples.

Each minimal quad containing root x contributes a new size-three trigger, with valid union and no smaller trigger contained in it by minimality. It adds precisely +1 to a_x(U) and cannot affect any smaller union. There are 4*16=64 quad incidences per root edge, so a3=-96+64=-32 with all three obstruction types. We obtain the exact table:
```
constraints       d      a      b2      a3     c=a3-b2  fourth log coeff
pairs             12    -40      88      48      -40        172
pairs+triples     12    -24      24     -96     -120        300
pairs+triples+4   12    -24      24     -32      -56        364
```
The last column is (d+1)(d+a)+d^3/3+c. Substituting M=3n/2 into (4) gives the displayed i_r and e_r0 laws, and the law with quartic coefficient 728/27 for the fraction e_r^(1) satisfying all three conditions. The factor 2/27 converts the last column to the coefficient in r^4/n^3. This computation is analytic; an exact local-tree diagnostic is supplied separately.

## 3. Annealed eligible marked-pair probability

Use the exact marked-pair experiment of the preceding proof. Write I for the induced matching condition in the pairing (all marked endpoints distinct, no internal unmarked endpoint pair), Z=0 for no outside vertex with all three stubs hit, and L=0 for no pair between the remaining stubs of two outside degree-one vertices. Conditional on I the attachment stubs are a uniform 4r-subset of 3(n-2r) outside stubs; conditional on the complete attachment transcript the remaining pairing is uniform.

The two exact products for P(I) from the preceding proof can be expanded one order further. The extra contributions from the cubic log terms are -104 r^4/(81n^3) and -928 r^4/(81n^3): the leading cubic offset sums are 4r^4 for i<2r, with coefficient -(1-1/27)/(3n^3), and 928r^4 for j<4r (integral from 0 to 4 of (6+x)^3-(2+2x)^3), with coefficient -1/(81n^3). All errors are O(r/n+r^2/n^2+r^5/n^4)=o(1). Thus
```
log P(I)=-4r^2/n-(176/27)r^3/n^2-(344/27)r^4/n^3+o(1).
```
For the disjoint-triple occupancy system (forbidding all three stubs at a vertex), the local values in Section 1 are d=0,a=1,b2=1,a3=0. The quartic log coefficient is exactly 1-1=0: every pair inside a triple has A=1 and no size-three union of triggers occurs at any element. With ground size 3(n-2r), sample size 4r, (4) gives
```
log P(Z=0|I)=-(4r)^3/(27(n-2r)^2)+o(1)
            =-(64/27)r^3/n^2-(256/27)r^4/n^3+o(1).
```

It remains essential to estimate P(L=0|I,Z=0) relatively even when small. Put B=n-2r, K=4r, N=3n-10r (remaining stubs), and let t be the number of degree-one outside vertices, equivalently the number hit twice. The exact conditional weights for t are proportional to
```
w_t=binom(B,t) binom(B-t,K-2t) 3^(K-t),
w_(t+1)/w_t=(K-2t)(K-2t-1)/(3(t+1)(B-K+t+1)).
```
For large n, K=o(B), so support is 0..floor(K/2). Define lambda_+=K(K-1)/(3(B-K+1)) and lambda0=K^2/(3B). The weights are stochastically dominated by Poisson(lambda_+), since their successive ratios are at most lambda_+/(t+1). For t<=floor(2lambda_+), the same ratios are at least lambda_-/(t+1), with lambda_-=lambda_+(1-C K/B) for a fixed sufficiently large C (as lambda_+/K=O(K/B)); thus the weights stochastically dominate Poisson(lambda_-) truncated at floor(2lambda_+). These assertions follow from monotone likelihood ratios on the common support and the indicated zero masses outside it, or directly from the single crossing of the normalized masses. If lambda_+ is bounded, the upper domination alone gives t=O_p(1), so all subsequent probabilities tend to one.

Conditional on t, a uniform pairing of the N residual stubs avoids pairs within the t leaf stubs with exact probability
```
g(t)=prod_(j=0)^(t-1) (N-t-j)/(N-2j-1).
```
This is nonincreasing in t (a larger forbidden subset imposes more restrictions). Extend by zero for t>N/2. For t=o(N), log g(t)=-t(t-1)/(2N)+O(t^3/N^2). Also g(t)<=exp(-t(t-1)/(2N)) for all t by the product. For a Poisson variable X with mean lambda comparable to lambda0, lambda/N=o(1), lambda^3/N^2=o(1). We have
```
E exp(-X^2/(2N)) = exp(-lambda^2/(2N)+o(1)).
```
For the lower bound apply Jensen to exp(-x) and E X^2=lambda^2+lambda. For the upper bound use X^2>=lambda^2+2lambda(X-lambda) and the exact Poisson moment-generating function, giving logarithmic error O(lambda^3/N^2). The same upper argument for exp(-X(X-1)/(2N)) gives additional error O(lambda/N). If lambda->infinity, the contribution of X>2lambda+O(1) is exponentially small in lambda, by the elementary Poisson exponential Markov bound, and negligible relative to exp(-lambda^2/(2N)); below that threshold the log expansion of g has uniform error o(1). Thus E g(X)=exp(-lambda^2/(2N)+o(1)), also when lambda bounded by the preceding observation. Truncating at floor(2lambda_+) in the lower stochastic comparison changes the upper expectation bound by at most division by P(X<=floor(2lambda_+))=1-o(1) when lambda_+->infinity.

Since g is decreasing, the two stochastic comparisons squeeze E g(t) between these relative Poisson estimates. Replacing lambda_+ or lambda_- by lambda0 costs O(lambda0^2 K/(BN)+lambda0/N)=O(r^5/n^4+r^2/n^2)=o(1) in the exponent. We conclude
```
log P(L=0|I,Z=0)=-lambda0^2/(2N)+o(1)
                =-(128/27)r^4/n^3+o(1).
```
Here lambda0=(16/3+o(1))r^2/n, and replacing B,N by n,3n incurs O(r^5/n^4). Combining yields
```
P(I,Z=0,L=0)=exp(-4r^2/n-(80/9)r^3/n^2-(728/27)r^4/n^3+o(1)).   (5)
```
This is a relative estimate for the actual marked pairing event, not an independence approximation.

## 4. Two-stage leaf pruning under rare conditioning

Condition on I,Z=0,L=0. The distribution of t is reweighted by decreasing g(t), so is stochastically dominated by its unweighted distribution (single crossing, or negative covariance of increasing functions with g). In particular t=O_p(1+r^2/n) still holds, without dividing by the tiny probability of L=0. Let s+2t=4r be the remaining degree-two count identity from the preceding proof. Given the exact attachment transcript, under L=0 expose all t original leaf mates. They are a uniform injection into the N-t non-leaf stubs. Conditional on these newly exposed pairs, the residual pairing is uniform; this is the only conditioning used for future erasure uniformity.

Delete the t leaves and their incident pairs. Abort if any degree-two vertex receives two leaf mates or any degree-three vertex receives three. Uniform injection and bounded stubs give conditional probability at most
```
O(s t^2/n^2+t^3/n^2)
```
by summing over vertices and pairs/triples of target stubs. Since s<=4r, t=O_p(1+r^2/n), this is o(1) in probability, using r^5/n^4=o(1) and r^6/n^5=o(1). Boundedness of probabilities then gives unconditional o(1) under the rare conditioning. On nonaborted transcripts, all remaining vertices have degree 1,2,3, with new leaf count u equal to the number of degree-two vertices receiving one hit plus degree-three vertices receiving two hits. The conditional expectation before restricting to nonabort is bounded by O(s t/n+t^2/n). Hence u/sqrt(n)->0 in probability: r^3/n^(5/2) and r^4/n^(7/2) tend to zero in the specified regime. For rigor, first restrict t<=C(1+r^2/n) with arbitrarily high probability via domination, then apply Markov on that event; let C grow after the limit. The current degree-two count is O(r+t)=O(r) (for r>=1); if r=0 no reduction is needed.

Now apply the preceding proof's ordinary leaf-chain pruning to these u new leaves: follow their degree-two chains to distinct degree-three terminal vertices, aborting on another leaf or reused terminal. Conditional on each transcript the pairing is uniform; each step hits an unvisited degree-two vertex with probability O(r/n), and a bad target with probability O(u/n). Expected steps O(u) give abort probability O(u^2/n), hence o(1). After success all degrees are two or three. Delete all degree-two vertices by the uniform erasure operation. Each leaf deletion and nonmutual degree-two suppression preserves E-V. The initial outside graph has V=n-2r and E=3n/2-5r, hence E-V=(n-6r)/2. On nonflagged reductions the cubic kernel therefore has exactly m=n-6r vertices. The same count of degree-three vertices holds before erasures: with degrees two or three, 2(E-V) counts the degree-three vertices. Even if mutual-pair erasures occur, deleting an isolated loop vertex preserves E-V; the final uniform pairing on 3m stubs is always defined.

As in the preceding proof, each degree-two erasure of a uniform pairing outputs a uniform pairing by constant fibres; probability of any flagged detached cycle or newly produced loop/parallel is O(r/n). Conditional on every successful exposed transcript the final Q is exactly uniform without imposing later flags or original simplicity. Thus if the original graph is simple, the event of no extension has conditional probability o(1) under I,Z=0,L=0: abort/flag terms above, plus probability s_m q_m=o(1) of a simple kernel failing BWZ's independent-complement tree property at m=2 mod 4.

For lifting, restore all suppressed degree-two vertices into the tree by subdivision, then the second-stage pruned paths by leaf insertion. Every first-stage leaf's mate was reduced to degree one or two by the first-stage deletion; it is therefore already in the restored tree (either pruned or suppressed). Restore the first-stage leaves into the tree. All vertices neighbouring any marked endpoint were original degree one or two and are now in the tree. Restore the marked endpoints in the complement, with just their prescribed matching edges among them. This is exactly the required partition. Every restored step is induced-tree preserving because the retained complement is independent until the marked endpoints are restored.

## 5. Relative transfer and scope

For a uniform simple graph G, e_r1(G) denotes the fraction satisfying all local eligibility constraints. As before simplicity probability s_n tends to e^(-2), and
```
E(e_r1-p_r)=P(I,Z=0,L=0,original simple,no extension)/s_n
           =o(P(I,Z=0,L=0)).
```
Use (5), Markov, and the deterministic local log expansion from Section 2 to obtain the relative p_r law. No conditioning on original simplicity was used in the kernel uniformity argument; no quantitative BWZ rate is required. This completes the stated extension to o(n^(4/5)). The unlabelled transfer is unchanged.

At r comparable to n^(4/5), a forced two-leaf component with one intervening degree-two vertex becomes a genuine further obstruction (the s t^2/n^2 term) and fifth-order counting becomes necessary. This proof does not claim that range. The deterministic Conjecture 1.5 is also distinct and remains open. Inputs and scoped priority limitations are those of the preceding companion proof; the novel contribution here is the fourth-order sparse constraint expansion and two-stage rare-conditioned reduction, not a second original-problem count.
