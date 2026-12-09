# Universal coefficients through ten and bounded split-prime bags

Agent 11, 2026-12-01. Exact finite integer certificate plus analytic reduction. Independent review and scoped novelty pending.

This strengthens the first-five-coefficient theorem in [degree-two-and-low-coefficients-agent11.md](degree-two-and-low-coefficients-agent11.md). We use its degree-two reduction, the Menon–Singh leaf recurrence, and the original path coefficient formula. The original question is Boyer et al. (2019), Question 2.

## Theorem

For every nonempty simple graph G on n vertices and each 0<=k<=10,

    z(G;k) <= C(n,k)-C(n-k-1,k),

using the constant coefficient convention at k=0. Consequently every graph of order at most 22 and every graph containing a fort of size at most 12 is path-extremal.

Proof reduction. Induction on n for the entire interval of coefficients reduces to graphs with minimum degree at least 3. If n<=2k there is nothing to prove; if k<=5 the prior analytic theorem suffices. For k>=6, set T=C(n-k-1,k), U=C(n,k)-T, p=3*C(n-4,k-3), q=4*C(n-5,k-4). The initial-force union bound gives z(G;k)<=n*p, and if exactly h vertices have degree at least four, z(G;k)<=(n-h)*p+h*q. This uses monotone decrease of d*C(n-d-1,k-d) for d>=3, n>=2k+1.

For k=6,7,8,9,10 respectively, n>=19,25,31,38,45 is discharged by U>=n*p. The difference is a polynomial of degree at most k-1 in n on this range. Its first k forward differences at the specified cutoff are nonnegative, checked exactly in the accompanying certificate. Newton's finite-difference expansion therefore proves the inequality at every subsequent integer n, not just a finite sample. Otherwise a counterexample must have at most floor((n*p-U-1)/(p-q)) vertices of degree at least four, capped at n. Only the finite intervals 2k+1<=n<cutoff remain.

## Maximum-cut certificate

Take a maximum cut A,B of G. Every vertex has at least two crossing edges. Repeatedly delete crossing edges whose endpoints both have degree at least three, obtaining a spanning bipartite graph D of minimum degree two in which every edge meets a degree-two vertex. Every independent set of D is stalled in G: each selected vertex has at least two unselected D-neighbors. Thus it suffices to show i_k(D)>=T.

Write a=|A|<=b=|B|, m=|E(D)|, h_A,h_B for the counts of vertices of D-degree>=3 on the two sides, and q_A,q_B for counts of D-degree>=4. In a counterexample q_A+q_B is at most the high-degree cap of G. Every real D satisfies the following necessary conditions, which suffice for an exhaustive *superset* of profiles:
* 2<=a<=floor(n/2), b=n-a; 0<=h_A<=a, 0<=h_B<=b; 0<=q_A<=h_A, 0<=q_B<=h_B.
* 2 max(a,b)<=m<=2(n-h_A-h_B).
* m-2(a-h_A)<=2(b-h_B) and its symmetric counterpart: no two high vertices are adjacent.
* On side A there are a-h_A degree-two vertices and h_A-q_A degree-three vertices, with the remaining q_A degrees in [4,b-h_B] summing to m-2(a-h_A)-3(h_A-q_A); similarly on B. In particular balancing the latter degrees produces a feasible numerical degree distribution whenever an actual graph exists.

### Side-conditioned lower bound

For a fixed r-subset R of B, let X_R be the number of vertices of A with no neighbor in R. The count of independent k-sets with exactly r in B is sum_R C(X_R,k-r). Write D0=C(b,r). Its mean X is sum_{u in A} C(b-d(u),r)/D0. The sequence C(b-d,r) is discretely convex in d on the valid range, so balancing the degrees within the last group of q_A vertices minimizes this sum. Denote the resulting lower-bound numerator by D0*x+y, 0<=y<D0. The piecewise-linear interpolation of C(X,k-r) on nonnegative integers is convex and nondecreasing. Hence the number of sets in this category is at least (D0-y)*C(x,k-r)+y*C(x+1,k-r). Compute also the bound from the other side (using k-r), take their maximum in each disjoint category, and sum over r. All computations are integer.

### High/low bound

The high-degree set H of D is independent, with h=h_A+h_B vertices; L=n-h low vertices have degree exactly two. Their induced graph is a disjoint union of paths and even cycles. Write D1=2m-2L for the sum of high degrees and e=m-D1 for the number of low-low edges. If l_i counts low vertices with exactly i neighbors in H (i=0,1,2), then l0+l1+l2=L, l1+2l2=D1, and l1 is even because the low graph has degree-one count l1. Consequently l2>=max(0,D1-L).

For any bipartite graph of maximum degree two on x vertices and at most e edges, a certified lower coefficient vector f(x,e) can be computed without graph enumeration. For exact edge count, recursively choose a component P_j (j vertices, j-1 edges) or C_j with even j>=4 (j vertices, j edges). Convolve its explicit independence polynomial with the recursively computed lower vector of the remainder, and take coordinatewise minima over feasible choices. This is a lower bound by induction, even when minima for different coefficients occur at different graphs. Then minimize over exact edge counts <=e. Path coefficients are C(j-s+1,s); even cycle coefficients for s>=1 are C(j-s,s)+C(j-s-1,s-1), with constant 1.

Fix q high vertices selected uniformly, with M=C(h,q). A low vertex having i high neighbors survives (has no chosen neighbor) in C(h-i,q) of the M choices. The sum of surviving low counts is therefore l0*M+l1*C(h-1,q)+l2*C(h-2,q). For fixed D1,L it is minimized at the smallest possible l2, since the coefficient of l2 is M-2C(h-1,q)+C(h-2,q)>=0 (for h>=2 this is C(h-2,q-2); h=0,1 are trivial or infeasible). For h=0, the sum is L.

If X low vertices survive, the independent-set coefficient is at least f(X,e)[k-q]. To ensure monotonicity of the lower vector as a function of X, take the running maximum over smaller orders (induced subgraphs preserve the upper edge bound). Take its lower convex envelope on integer X=0,...,L. This is convex and nondecreasing. Evaluating it at the lower mean of X and multiplying by M gives a rigorous lower bound by Jensen; round down for integer arithmetic. Sum over q.

### Refined high/low bound

For the few profiles not covered by the preceding bounds, enumerate every feasible l1 (even), with l2=(D1-l1)/2 and l0=L-l1-l2. For each q selected high vertices, let r1,r2 be the numbers of forbidden low vertices having respectively one or two high neighbors. No l0 vertex is forbidden. The l2-r2 surviving original low isolates may be independently included. Among the l0+l1-r1 other surviving low vertices there are at most e-ceil(r1/2) edges: every forbidden degree-one vertex deletes one edge, and an edge is counted at most twice. Therefore a lower bound for each pair (r1,r2) is the coefficient of t^(k-q) in

    (1+t)^(l2-r2) f(l0+l1-r1, e-ceil(r1/2))(t).

The exact sums of r1 and r2 over all M choices are l1*(M-C(h-1,q)) and l2*(M-C(h-2,q)). For each of eight nonnegative integer weight pairs (0,1),(1,0),(1,1),(1,2),(2,3),(3,4),(1,3),(2,1), group the possible (r1,r2) by w1*r1+w2*r2, take the minimum bound in each group, and form its lower convex envelope. Evaluate at the known mean of this weighted sum, multiply by M and round down. Taking the maximum over these valid lower bounds and summing over q gives a bound for the specified (l0,l1,l2). Minimize over feasible triples. All envelope calculations use integer cross-products and exact division; no numerical LP solver or tolerance is used.

## Exhaustiveness and results

Run Python 3 (standard library only):

    python problems/path-extremal-zero-forcing/sims/check-coeff10-agent11.py

The replay reports k, cutoff, (total profiles, coarse high/low passes, side-conditioned passes, refined passes):
* 6, 19: (506, 503, 3, 0)
* 7, 25: (3654, 3627, 27, 0)
* 8, 31: (18517, 18260, 257, 0)
* 9, 38: (85912, 83285, 2627, 0)
* 10, 45: (305161, 287586, 17573, 2)

Total 413750 relaxed profiles, all discharged. These are exhaustive numerical profile bounds, not a random experiment. Together with the analytic tail, reduction, and base cases, they prove the asserted universal interval. For n<=22, coefficients beyond k=10 have T=0. For a fort F of order f<=12, every k-set avoiding F is nonforcing; for k>=11, f<=k+1 yields C(n-f,k)>=T. This proves both corollaries.

## Split-decomposition extension: prime bags through order 15

A pointed lemma: in any twin-free graph of minimum degree at least two on m>=10 vertices, each specified vertex p belongs to a proper stalled set of size three.

Proof. Let A=N(p), B=V minus ({p} union A). If B has a nonadjacent pair, that pair with p is independent and stalled. If B is a clique of order>=3, at least two vertices q,r of B have degree>=3: for |B|>=4 this is immediate; for |B|=3 two degree-two vertices of B would be true twins. Then p,q,r is stalled, since q,r each have only one neighbor in the triple and p none.

If |B|<=2, then |A|>=7. Let A_H consist of vertices in A with degree>=3, and A_L of the degree-two vertices. Every A_L vertex has a second neighbor besides p; it cannot belong to A_L (this would create true twins), and the second neighbors are distinct (otherwise false twins). Therefore |A_L|<=|A_H|+|B|, implying |A_H|>=3. If two vertices q,r of A_H are nonadjacent, p,q,r is stalled. If A_H is a clique of order>=4, any pair q,r in it has degree>=4 and again p,q,r is stalled. In the remaining case A_H is a triangle, and at least two members have degree>=4 because two degree-three members would be true twins (their closed neighborhoods equal {p} union A_H). Choose these two. In all cases p has at least five neighbors outside the triple. QED.

A nondegenerate split-prime label has minimum degree>=2 and no twins (a leaf or twin pair exhibits a split; see German 2026 Theorem 4.2 for 2-connectivity). A prime leaf bag with marker p and order<=13 has a fort of size<=12 avoiding p, namely the complement of p. For orders 14,15 use the complement of the pointed stalled triple above. Accessibility transfers each such fort to G: an ordinary vertex outside the bag sees either none of the fort or exactly the marker's neighbors in it, which number zero or at least two.

The induction in German, arXiv:2605.10836v2, Theorem 4.2, now applies with 15 in place of six. Explicitly, with zero or one prime bag use Theorems 3.1 and 4.1 (all induced subgraphs of any label of order<=15 are path-extremal by the order-22 corollary). For multiple prime bags, root at the possible exceptional label, otherwise any prime label. A leaf in the subtree of a nonroot prime bag either is prime of order<=15 and provides the fort above, or is degenerate and provides twins or a leaf x with center c. In the latter case its neighboring bag is not the root; remove x or remove both x,c using German's label deletion construction. A nonprime neighboring label stays connected by reducedness, and a prime label minus the marker stays connected by 2-connectivity; further splitting or degenerate joins do not enlarge prime labels and do not alter the exceptional label. Thus both smaller graphs are in the same class. Apply the leaf recurrence. This proves path-extremality for all connected graphs with every prime bag of order<=15, allowing one exceptional prime label all of whose induced subgraphs are path-extremal. Disconnected unions follow by Menon–Singh Result 2.4.

The degree-two recurrence and maximum-cut proof are new candidate advances, not an unrestricted solution. The split-decomposition transfer itself is German's argument; the strengthened order threshold is the consequence of the new coefficient and pointed-fort bounds. Current gap: universal k>=11 and graphs with larger minimum forts and prime cores. Independent review and priority check pending.
