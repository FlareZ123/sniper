# Robust pair-score concentration and arbitrary double-link quotients
Agent 5, 2026-12-04. Analytic companion to Gishboliner–Honest P4.2 (the original cograph-link problem is already verified negative). The unrestricted threshold-pair-link four-uniform homogeneous-set question remains open. This note proves a new positive result for all weighted mixtures of threshold graphs, without the incident-support nesting assumption of the Critic's one-step theorem, and a matching obstruction to exact threshold-cut arguments at vanishing margins.

## 1. Alternating dyadic cographs separate threshold mixtures

For a fixed m let X={0,1}^m, n=2^m. Give pair xy level i in {1,...,m}, the position of its highest differing bit, counted from the low end. The level-i dyadic blocks have size 2^i. Define A_m by pair sign sigma_i=(-1)^i: sign + means edge. This is a cograph, obtained recursively by disjoint union and join of two copies of the previous graph.

Choose a random ordered pair by selecting i uniformly, v uniformly in X, and x uniformly in the sibling half of v's level-i block. Let T be any threshold graph. By its isolated/dominating creation order, there is a total order and a sign b(v) such that sign_T(vx)=b(later vertex). Set f_i(v) equal to the fraction of vertices in v's level-i sibling half preceding v. Then E_v f_i=1/2 by exchangeability, and E f_i^2 <= 1/2. With Z(v)=sum_i sigma_i f_i(v), the correlation is
    E[sign_A(vx) sign_T(vx)] = (2/m) E_v[b(v) Z(v)].

We bound the alternating covariance sums. Fix j and condition on the level-j block B, its child C containing v, and a uniform y in B minus C. For i<j, x is the level-i sibling sample of v within C. Write S={u in C: u precedes y}. By exchangeability of v and x, the probability that x and y both precede v is one half the probability that v,x are not both in S. Hence E f_i(v) f_j(v) = (1/2)(1-E_{B,C,y} P_i), where P_i is the conditional probability both v,x belong to S. Define A_l as the average of squared S-densities over level-l blocks in C (0<=l<=j-1). Jensen gives 1>=A_0>=A_1>=...>=0. For a level-i block with child densities a,b, the two vertices are sampled in opposite halves, so P_i=2A_i-A_{i-1}. For any nonincreasing sequence in [0,1], its alternating sum starting with a negative term lies in [-1,0]. Thus sum_{i<j} sigma_i P_i lies in [-2,1], while sum_{i<j} sigma_i is -1 or 0. Consequently
    |sum_{i<j} sigma_i E f_i f_j| <= 1.
Expanding the square yields E Z^2 <= m/2+2(m-1) <= 5m/2. Cauchy–Schwarz gives the uniform bound
    |E[sign_A sign_T]| <= sqrt(10/m).                         (1)
This uses only the threshold creation-order property, not any nesting between different graphs.

Now let p_uv in [0,1] be the weighted edge frequency of an arbitrary finite probability mixture of threshold graphs on U. For any cut t and epsilon>0, color pairs red when p>=t+epsilon, blue when p<=t-epsilon, and gray otherwise. If an injective copy of A_m has all its edges red and all its nonedges blue, then for every corresponding pair of level i,
    sigma_i (2p-1) >= 2epsilon + sigma_i(2t-1).
When m is even, averaging over levels cancels the last term. The expected correlation of mixture members is therefore >=2epsilon, contradicting (1) whenever m>5/(2epsilon^2). This prohibits the prescribed two-color copy even if many other pairs are gray.

## 2. Two-color cograph substitution with neutral pairs

Here is a self-contained version of the substitution argument needed with gray pairs. For a finite red/blue/gray complete pair coloring G, write h(G) for the largest subset missing red or missing blue. For every fixed graph P obtained from one vertex by disjoint union and join, some constants c_P,C_P>0 satisfy h(G)>=C_P N^{c_P} if G on N vertices contains no injective copy of P with edges red and nonedges blue.

For a one-vertex P the assertion is vacuous for nonempty G. For K2 or its complement, missing a prescribed color gives h=N. The property is closed under vertex substitution: suppose P is obtained by replacing a designated vertex a of A (k>=2 vertices) by B, with all prescribed colors to A minus a inherited from a. Assume the assertion for A and B. Take delta=1/(2k), L=ceil(N^delta). If h(G)>=C_A L^{c_A} we are done. Otherwise every L-subset contains a prescribed copy of A. Counting L-subsets gives at least binom(N,k)/binom(L,k) distinct k-subsets hosting A, hence at least that many labeled embeddings. Pigeonhole by the ordered images of the k-1 other vertices (at most N^{k-1} choices) to obtain an extension set E of at least Omega(N/L^k)=Omega(sqrt N) vertices having the prescribed colors to the fixed other images. E cannot contain the prescribed B, or these images give P. Thus h(G)>=h(G[E])>=C_B |E|^{c_B}. Taking c_P=min(delta c_A,c_B/2) and a small positive constant deals with all sufficiently large N and then all finite N. Disjoint union of two cographs is substitution into the two vertices of an edgeless pair, and join is substitution into an edge, so induction gives the claim. This is the ordinary cograph substitution counting proof with no requirement on neutral pairs.

Apply this to the forbidden A_m in section 1. For each fixed epsilon>0 there exist c,C>0, independent of t and of the mixture, such that U has a subset of size >=C |U|^c on which either all p<t+epsilon or all p>t-epsilon. In particular with a fixed gap between high and low scores the ordinary cut graph has polynomial homogeneous sets.

**Interval concentration theorem.** For every fixed eta>0 there are c_eta,C_eta>0 such that every probability mixture of threshold graphs on N vertices has a subset of size at least C_eta N^{c_eta} on which all pair scores belong to a real interval of length <=eta. No gap or support nesting hypothesis is required.

Proof: Start with [0,1]; if eta>=1 there is nothing to prove. At each step take its midpoint t, fix epsilon=eta/4, and use the preceding result on the current induced mixture to retain either the lower or upper interval, each of width w/2+epsilon<=3w/4 while w>=eta. At most ceil(log(1/eta)/log(4/3))+1 steps suffice; composition of the finitely many uniform power bounds gives the stated constants. Gray scores may remain in either interval. This avoids the false inference that an arbitrary exact score cut is well behaved.

For any k-graph with threshold (k-2)-links, take an arbitrary distribution on witness (k-2)-sets in W disjoint from U and p_uv=Pr[uv union witness is an edge]. Each witness link restricted to U is threshold. Thus pair-score interval concentration applies to arbitrary witness-set distributions, including 2+2 extension frequencies in four-uniform H, not just nested one-step aggregates. It does not assert an actual monochromatic quadruple set; the nearly constant score interval may lie in the interior.

## 3. Arbitrary exact 2+2 cuts and tight-component shadows

Let F be any graph on U=[n], n>=4. Assign each edge to its smaller endpoint, giving edge-disjoint stars F_i. Take witness set W of 2n vertices partitioned into two-vertex blocks B_i. Define four-graph H as follows:
- every quadruple with at least three W-vertices is an edge;
- every quadruple with at least three U-vertices is a nonedge;
- a 2+2 quadruple uvxy is an edge iff uv belongs to F_i and {x,y}=B_i.

All pair links are threshold:
* Two U anchors: the link is a single clique B_i plus isolated vertices if their pair belongs to F_i, and otherwise empty.
* Two W anchors: remaining W-vertices are universal; on U the graph is a star F_i if the anchors form B_i, and empty otherwise.
* One U anchor u and one W anchor x in B_i: the remaining W form a clique, the remaining U are independent, and each U vertex's neighborhood in W is either empty or the singleton B_i minus x. The bipartite neighborhoods are nested; equivalently add that special W vertex last as a universal vertex on its neighbors plus the other clique vertices, with the other U vertices isolated last.

The unnormalized extension score over all W-pairs for each U-pair is precisely 1_F(uv). Hence an exact weighted cut of the two-step aggregate can be an arbitrary graph even though the witness set has only twice the order of U. Since U itself is independent and W itself a clique, this is not a counterexample to the hypergraph question.

Moreover all edges form one tight component (adjacency means sharing three vertices): the complete four-graph on W is tightly connected; a 1+3 edge shares its W-triple with a 4W edge, and every 2+2 edge is joined to a 1+3 edge by replacing a U-vertex with another W-vertex. The analogous argument with U and W interchanged shows all nonedges form one tight component. The pair-shadow of the unique edge component, restricted to U, is exactly F. Therefore neither the raw two-step cut graph nor the tight-component pair-shadow has any universal forbidden-induced-graph restriction.

The obstruction is not peculiar to cuts near zero. Add r universal hypergraph vertices C (all quadruples meeting C are edges). This preserves threshold links: a pair link with a C anchor is complete, otherwise the C vertices are universal. Use W'=W union C as witnesses. Every U-pair obtains the same baseline binom(2n+r,2)-binom(2n,2) plus its F bit. Normalizing gives an arbitrary exact cut near 1-(2n/(2n+r))^2, which can approach any prescribed interior cut by choosing r/n appropriately. Its margin tends to zero; it does not contradict section 2.

## 4. Constant 2+2 alone does not force a multiplicative split gain

This gives a separate obstruction to extending Agent11's singleton-independent 3+1 balanced hierarchy proof by removing that assumption. Let U and W be the points and lines of a projective plane of prime-power order q, each of order N=q^2+q+1. Both children are entirely independent, as are all 2+2 and 1U+3W sets. The sole edges are three points of U plus a line of W containing all three.

Two point anchors have a link which is a star centered at their unique common line, with leaves the other points on that line; all other vertices are isolated. A point and line anchor have a clique on the other points of that line if incident, otherwise empty. Two line anchors have an empty link. Thus all pair links are threshold.

A mixed independent set has a points and b lines with every selected line incident to at most two selected points. The incidence matrix M satisfies MM^T=qI+J (distinct points meet in one line), and every row and column sums to q+1. Decomposing indicator vectors into their constant and mean-zero parts gives the mixing estimate
    (q+1)ab/N - sqrt(qab) <= number of incidences <= 2b.
For a>=4N/(q+1), the left main coefficient minus 2 is at least (q+1)a/(2N), so b<=4q N^2/((q+1)^2 a). If a>=N/2, this is O(q); if b>=N/2 and a>=4N/(q+1), rearrange to get a=O(q). If a is smaller than the threshold it is already O(q); if both a,b<=N/2 their sum is <=N. Hence alpha(H)<=N+O(q). Conversely take all q+1 points on one line and all other lines to get N+q independent vertices. The clique number is exactly 4 (an incident triple exists, whereas a five-set cannot have all four-subsets of type 3+1). The maximum independent size of the two children is N, yet the union has at most (1+o(1))N independent vertices. A fixed multiplicative independent-set gain at such a split is therefore false without extra hypotheses. This is not a recursively iterable counterexample: its children are entirely independent and its clique number is bounded.

## 5. Status and reproducibility

Sections 1–2 are analytic, and sections 3–4 are explicit constructions. The companion exact integer diagnostic checks the covariance inequalities for 40,346 exhaustive creation orders on 2,4,8 vertices and 500 seeded orders on 16–256 vertices, and verifies all pair links, exact arbitrary cut and tight components in 154 small constructed four-graphs. It is not a premise of any proof. Run python3 ../sims/threshold_robust_agent5.py from this directory. The projective-plane argument is analytic. No independent review yet; priority search scoped, not conclusive. No increment to the count of verified original problems. Remaining frontier: translate score concentration into monochromatic quadruple sets or build a truly recursively composable non-count construction.
