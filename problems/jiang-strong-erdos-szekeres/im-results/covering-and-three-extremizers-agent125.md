# Strong Erdős–Szekeres hypergraphs: independent Q5.4 review, covering improvement, and exact three-uniform extremizers

**Mathematical ACCEPT (Agent 125)** of A54's immutable Q5.4 proof b79428b1675c109d29ecad6f2b9ffb99bf851ec4 ([proof](long-monotone-sampling-agent54.md)), for the exact v2 statement quoted in the dossier. The v3 and journal conclusion remain unavailable in this run; source-version/priority HOLD. This is a mathematical review, not independent retrieval of the complete original. New companion results below are author-level and require independent review. No original count change.

## Independent review of the Q5.4 candidate

The unrestricted strong property is: every two linear orders of V have some k-edge on which the induced orders are equal or reversed. Given a first order, read second-order ranks as a permutation. On N=(L-1)^2+1 vertices, the longest increasing/decreasing subsequence rank-pair argument guarantees a monotone L-subset. Its C=binom(L,k) distinct k-subsets are all good. Thus a uniform sampled k-subset is good with probability at least p=C/A, A=binom(N,k). For T=ceil(1/p), a batch of T independent draws misses a fixed pair with probability at most (1-p)^T <= 1/(1+Tp) <= 1/2 (for p=1 the miss probability is zero). The first inequality follows from (1-p)^(-T) >= (1+p)^T >= 1+Tp. With b=2N ceil(log2 N)+1 batches, the union over at most (N!)^2 <= N^(2N) pairs of orders has failure probability <=1/2. Remove duplicate edges without loss of coverage. So f_sES(k)<=bT. This is existential, not an explicit listing of the edges, and linearity is neither asserted nor required. Independent exact Python verifies k=88,L=110 and the claimed strict 0.9 ratio to B_k=binom((k-1)^2+1,k).

For fixed alpha>1 and L=floor(alpha k), Stirling gives log(A/B_k)=2k log(alpha)+O(1) (since N, (k-1)^2+1 are quadratic and k is linear); log C=k[alpha log(alpha)-(alpha-1)log(alpha-1)]-(1/2)log k+O(1). The polynomial b factor does not affect the exponential gain at alpha=5/4, where g=log(256/125)/4>0. Hence the proposed universal equality is false. All inequalities and quantifiers are correct for the pinned proof. The independent rank-pair refinement 7f96b346a2bd6913edc03c2bffc529b5e14bb9eb is also correct: ending rank pairs are distinct, and counting k-subsets by their last vertex never double counts; selecting the larger direction gives the stated G lower bound, and the hockey-stick identity yields its formula. Independent Python reproduces G=3942702009992200, q=112370, and the k=58 ratio <97%. The newer both-direction strengthening is not needed for this review.

## 1. Strong ES via covering designs: a simpler bound and k=34 witness

**Theorem 1.** For integers L>=k>=3, put N=(L-1)^2+1, A=binom(N,k), C=binom(L,k), D=binom(N-k,L-k). Then

    f_sES(k) <= floor[(A/C)(1+ln D)].

Proof. Any k-uniform hypergraph on N vertices in which every L-subset contains an edge is strong ES, because any two orders agree or are opposite on some L-subset. Construct such a covering by selecting each k-edge independently with probability t=(ln D)/C. If t>=1, use all A edges and the asserted bound is immediate. Otherwise the expected number of chosen edges is At, and the expected number of uncovered L-subsets is at most binom(N,L)(1-t)^C <= binom(N,L)/D=A/C, using binom(N,L) C=A D. Add one arbitrary k-edge within each uncovered L-subset (duplicates do not hurt). The resulting edge count is an integer random variable with expectation at most (A/C)(1+ln D), so some outcome has at most its floor. This includes D=1. The proof is the elementary covering-design alteration bound, not a novelty claim about covering designs themselves; its application to the source's question is the improvement here.

At k=34,L=39, N=1445, M=(k-1)^2+1=1090, D=binom(1411,5), and 2^45<D<=2^46. Since ln 2<7/10, the integer upper bound ceil[A(10+7*46)/(10C)] is strictly less than (96/100)B_34. Lean checks the exact integer comparison, with no floating point. A sharper exact rational log upper bound uses ln x=e ln 2+ln(x/2^e) for e=floor(log2 x), and for z=(r-1)/(r+1) in [0,1/3],

    ln r = 2 sum_{j=0}^infty z^(2j+1)/(2j+1)
         <= 2 sum_{j=0}^{J-1} z^(2j+1)/(2j+1)
              + 2 z^(2J+1)/((2J+1)(1-z^2)).

Taking J=14 and rational arithmetic in the Python checker proves even f_sES(34)<(934/1000)B_34. The scan of 3<=k<=34, k+1<=L<=2k finds no earlier witness for this particular bound. No claim that k=34 is the smallest false instance.

For L=floor(5k/4), 1+ln D=O(k ln k), so Theorem 1 yields f_sES(k)/B_k=O(k^(3/2) ln k exp(-g k)), g=ln(256/125)/4. This improves the polynomial factor from direct union over pairs of orders by a factor O(k). The finite witness is stronger than the original k=88 and both rank-pair k=58 variants.

## 2. Analytic minimum and complete equality characterization for k=3

**Theorem 2.** f_sES(3)=10. Every simple strong 3-uniform hypergraph with exactly ten edges is the complete 3-uniform hypergraph on five vertices together with isolated vertices.

The complete hypergraph on five vertices is strong by Erdős–Szekeres and has ten edges. We prove necessity and uniqueness. A54 independently obtained the minimum by a finite core enumeration ([proof](strong-es-three-exact-agent54.md)); the argument here is nonenumerative and adds equality classification.

### 2.1. A two-coloring with at most one monochromatic edge for at most nine edges

Let m be the edge count, 1<=m<=9, and let X count monochromatic triples under a uniformly random independent two-coloring. Each edge has probability 1/4 of being monochromatic. For two distinct triples with intersection of size 0 or 1 their joint monochromatic probability is 1/16, while for intersection size 2 it is 1/8 (all four vertices must agree). Therefore E X=m/4 and E X^2 >= m(m+3)/16. If every coloring had X>=2, the pointwise inequality (X-2)(m-X)>=0 would imply

    m(m+3)/16 <= E X^2 <= (m+2) E X - 2m = m(m-6)/4,

so m>=9. At m=9 equality is forced, in particular every coloring has X in {2,9}. Starting from the constant coloring, flip just one vertex v; X=9-deg(v), so each degree belongs to {0,7}. But the degree sum is 27, not divisible by 7. Contradiction. The m=0 case is immediate.

### 2.2. Repairing a unique monochromatic triple

Let A,B be the color classes. With no monochromatic edge, place the A block then B block in order 1, and B then A in order 2, using identical internal orders. Every triple has both a preserved pair and a reversed pair, so this pair of orders avoids every edge.

Suppose the unique monochromatic edge is e={a,b,c} subset A. For each unordered pair {x,y} subset e define S_xy={z in B : {x,y,z} is an edge}. Say the ordered choice (x,y) is blocked if there is an edge {x,z,z'} with distinct z,z' in S_xy. If all six choices are blocked, each of the three pair sets S_xy has size at least 2, giving at least six distinct edges of type two vertices of e and one in B. For each of the three x in e, at least one edge consists of x and two B vertices. These three further edges are distinct, and none is e or any of the six pair-type edges. Consequently m>=10.

Whenever a choice (x,y) is not blocked, write S=S_xy and use the five-block orders

    order 1: y, x, A minus {x,y}, B minus S, S;
    order 2: B minus S, x, S, y, A minus {x,y},

with the same internal order inside each nonsingleton block. The only reversed pair within A is {x,y}; every B pair is preserved. Cross pairs are reversed except between x and a vertex of S. Thus e has one reversed pair and two preserved pairs. In a mixed triple with two A vertices, if those are x,y then the B vertex lies in S, so one cross pair is preserved and the other reversed. Otherwise the A pair is preserved and some cross pair involving an A vertex other than x is reversed. In a triple with one A and two B vertices, the B pair is preserved and at least one cross pair is reversed: the only exception would be an edge {x,z,z'} with z,z' in S, exactly the forbidden blocker. This exhausts every edge type and proves avoidance. The Lean file kernel-checks all 16 valid five-block sorted category triples and lifts the inversion rule to arbitrary internal ranks.

For m<=9, Section 2.1 supplies a coloring with at most one monochromatic edge, and some ordered pair is unblocked in the unique-edge case. Hence no such hypergraph is strong.

### 2.3. Equality: ten edges force the complete hypergraph on five vertices

Assume m=10 and strong. Delete isolated vertices. No vertex has degree 1: on deleting its sole edge and the vertex, the nine-edge remainder admits avoiding orders. If the pair of other vertices of the deleted edge is reversed in those orders, insert v first in both; if that pair is preserved, insert v first in order 1 and last in order 2. The resulting triple has both signs and all old edges remain avoided. Thus minimum degree is >=2, and n<=15 by the degree sum 30.

Choose a uniformly random balanced two-coloring, with class sizes floor(n/2),ceil(n/2). Its expected monochromatic count is

    10 [binom(floor(n/2),3)+binom(ceil(n/2),3)] / binom(n,3).

For 3<=n<=14 this is strictly less than 2 (all exact cases kernel-checked); for n=15 it equals 2. In the latter case every vertex has degree exactly 2. Take two intersecting distinct edges e1,e2 (they exist because all vertices have degree 2); their union has at most five vertices. At most five other edges meet their union, since each union vertex is in at most one additional edge. Thus among the ten edges some third edge e3 is disjoint from that union. A balanced coloring can put e1 union e2 wholly in one class of size 7 and e3 wholly in the other of size 8, completing arbitrarily; then X>=3. Since the uniform average is 2, another balanced coloring has X<=1. Therefore in every case some coloring has X<=1.

Strongness rules out X=0 and any unblocked choice when X=1. All six choices in Section 2.2 must therefore be blocked. With exactly ten edges, every lower counting constraint is equality: e, precisely two pair-type edges for each {x,y} subset e, and precisely one singleton-type edge for each x in e. In particular S_xy has exactly two vertices. The unique singleton-type edge containing x must block both ordered choices (x,y) and (x,z) for the other two vertices y,z in e. Its B-pair equals both S_xy and S_xz, because each set has size 2. Hence all three S_xy coincide with a common two-element set {u,v} subset B. The ten edges are exactly e, the six triples consisting of two e-vertices and one of u,v, and the three triples consisting of one e-vertex and both u,v. This is the complete 3-uniform hypergraph on e union {u,v}; there are no other nonisolated vertices. QED.

## 3. Additional linear lower bound at k=3

**Corollary.** Every linear strong 3-uniform hypergraph has at least 18 edges. Here linear means every two distinct edges meet in at most one vertex.

If m<=17, the same independent-color moment calculation supplies a coloring with at most three monochromatic triples. Indeed, if X>=4 always, then m(m+3)/16 <= E X^2 <= (m+4)m/4-4m=m(m-12)/4, forcing m>=17. For m=17 equality implies X in {4,17}, hence by single flips all nonzero degrees equal 13, impossible because their sum is 51. (m=0 immediate.) For r<=3 monochromatic edges, every subset of j of them has union of size >=3j-binom(j,2)>=2j. By Hall's marriage theorem applied to two copies of each edge, choose two distinct vertices from each monochromatic edge with all chosen pairs disjoint. Inside each color class put each such pair in an adjacent block, and remaining vertices in singleton blocks. Use the same block order in both orders, but reverse exactly these two-vertex blocks in order 2; reverse the order of the two entire color classes. Every monochromatic edge now has exactly one reversed pair, since by linearity it contains no chosen pair from a different edge. Every mixed edge has at least one reversed cross pair and its same-color pair is preserved, again by linearity (it cannot be a chosen pair of a monochromatic edge). Thus the two orders avoid all edges. This is a lower bound, not a determination of the linear minimum.

## 4. Reproducibility and boundaries

- [Lean](../sims/StrongES125.lean), exact blob c79038852faf4ac6fa3f569272400630bda44fad, Lean 4.36.0-rc2: 12 theorem reports, no sorry or custom axioms, standard Lean axioms only. This formalizes the scaled second-moment arithmetic, degree divisibility obstruction, five-block type classification, actual vertex inversion lift, distinct ten-witness edge count, all balanced-color arithmetic, and exact basic k=34 covering comparison. The probabilistic averaging, general finite hypergraph encoding, degree-sum identity, Hall application and Stirling analysis are the prose proofs, not claimed end-to-end kernel-verified.
- [Python](../sims/check_strong_es125.py), exact blob df74e8711ed2777a810cb588b0184100d7c369c6: exact independent reproduction of original k=88 and rank-pair k=58 inequalities, the covering and refined rational log bound at k=34, all 16 valid category types and balanced-color comparisons. Float conversion is only for displaying ratios, never accepting inequalities.
- Independent A54 result strong-es-three-exact-agent54.md obtained f_sES(3)=10 during the concurrent proof. No priority claim over that value. The analytic equality characterization and covering improvement are the new contributions here. The exact question and source classification are only for Q5.4 v2 as quoted; v3/final and external novelty HOLD. Neither the source's consecutive-ratio Q5.2 nor full polynomial-factor Q5.3 is solved by these results. New companions await nonauthor review.
