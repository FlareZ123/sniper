# A split-graph transform and complexity separation

A95, 2026-12-13. Author-level proof; independent review and scoped priority pending. The unrestricted odd-prime evaluation problem and general degree NP-hardness are prior results, not claimed here.

## 1. Exact polynomial transform

For a finite simple graph G with m edges put
$
f_G(X)=\sum_{U\subseteq V(G)}(X-1)^{|U|}X^{m+c_G(U)-|N_G[U]|},
$
where c_G counts induced components (zero on the empty set). Rossmann's formula gives the number of graphical-group conjugacy classes at every prime power. Each exponent is nonnegative: a spanning forest of G[U] plus one edge from each outside neighbor to U contains |N[U]|-c(U) distinct edges.

Let G be split with clique C, |C|=n, and independent part I, |I|=b. Let B be its bipartite incidence graph (remove all clique edges). For S subset C define u(S)=|{i in I : N(i) intersects S trivially}|. Let I_B(Y)=sum over independent A in B of Y^{|A|}.

**Theorem 1.** As a polynomial identity after cross-multiplication,
$
 X^n f_G(X) = X^m\{(X+1)I_B(X-1)-X^{b+1}\}.
$

Proof: set w=X-1. Let U=S union T, S subset C, T subset I. If S is nonempty, all clique vertices lie in N[U]. The vertices of T outside N_I(S) are isolated in G[U]; every other selected vertex is in the component containing S. Thus c(U)=1+|T\\N_I(S)| and |N[U]|=n+|N_I(S)|+|T\\N_I(S)|. Summing w^{|T|} over all T gives X^b. After multiplying the normalized f_G/X^m by X^n, the S contribution is X w^{|S|} X^{u(S)}.
If S is empty, the contribution is sum_T w^{|T|} X^{n-|N_C(T)|}. Expand the last power as the sum of w^{|S|} over S disjoint from N_C(T), and reverse summation. The result is I_B(w)=sum_S w^{|S|} X^{u(S)}. Combining the nonempty S terms with it gives (X+1)I_B(w)-X^{b+1}, as the S=empty term in I_B(w) is X^b. All operations can be done in the Laurent polynomial ring then cross-multiplied; no restrictions on n,b,m or X. QED.

In particular for integer q>=2 and w=q-1, write
Z=I_B(w). Then q^n f_G(q)=q^m((q+1)Z-q^{b+1}). Exact recovery of Z uses one oracle call and rational arithmetic, and vice versa.

## 2. Exact evaluation and a one-query reduction

**Theorem 2.** For every fixed integer q>=2, exact computation of f_G(q) is #P-complete under polynomial-time Turing reductions even when G is split and each vertex of I has exactly two neighbors in C. There is a one-query reduction from counting independent sets of arbitrary simple graphs.

Membership: guess U, branch w times per selected vertex and q times for each unit of the nonnegative exponent in Rossmann's sum. Components, neighborhoods and exponent are polynomial-time computable. This is a #P machine for each fixed integer q.

Hardness: given a simple graph H on N vertices, put C=V(H), add an independent vertex with the two endpoints of e as its neighborhood for each edge e of H, and replicate each such independent vertex t=N+1 times. This is a simple graph G even with the replicas. Let A=q^t. From the oracle compute
$
 Z=\sum_{S\subseteq V(H)}w^{|S|}A^{e(H[V(H)\\S])}.
$
All coefficients are nonnegative integers with total q^N<A. Thus Z mod A is W(H)=sum over vertex covers S of w^{|S|}; in fact all coefficients are recoverable as base-A digits. For q=2, W(H) equals the number of independent sets of H, by complementation.

For general fixed q use the following one-query weighted-to-unweighted decoding before the above construction. For H with N vertices, replace every vertex by r=w(N+2) mutually nonadjacent twins and every edge by a complete bipartite graph between its two clusters, obtaining H^[r]. Let I_H(Y)=sum_{J independent}Y^{|J|}=sum_{j=0}^N a_j Y^j. In a vertex cover of H^[r], the clusters containing at least one uncovered vertex form an independent set J of H. A cluster with no uncovered vertex has weight w^r; one with at least one uncovered vertex has weight q^r-w^r. Hence
$
 W(H^{[r]})=w^{rN} I_H(L),\qquad L=(q/w)^r-1.
$
By the binomial theorem (1+1/w)^w>=2, so L>=2^{N+2}-1>2^N>=sum a_j. Recover all integer coefficients by descending rational digit extraction: the floor of I_H(L)/L^N equals a_N since the lower-order tail is less than 1; subtract and repeat. Exact rationals have polynomial bit length (r=O(N) for fixed q). Summing a_j gives #IS(H), a standard #P-complete problem. The combined replicated-incidence graph, integer powers, answer lengths, and all arithmetic are polynomial in N for fixed q. For q=2 the blowup is unnecessary. QED.

## 3. Twin-free degree-two hardness, even with simple bipartite incidence-edge graph

**Theorem 3.** Hardness still holds with G twin-free (distinct open and distinct closed neighborhoods) and each independent vertex of degree exactly two. Moreover the simple graph on C whose edges are the independent-vertex neighborhoods can be bipartite.

It suffices to obtain W(H) for arbitrary simple H. Remove isolated vertices, accounting for their known factor q in W; trivial small/edgeless cases are computed directly. For integer k>=1, replace every edge uv of H by k internally vertex-disjoint length-two paths u-z-v, removing uv. Call this simple bipartite graph H_k; all internal vertices are distinct. Construct G_k by cliquing V(H_k) and adding one independent vertex for each edge of H_k (no replicas). From f_{G_k}(q) recover Z(H_k) via Theorem 1, now the two-spin partition sum with covered weight w, uncovered weight 1, and edge multiplier q iff both endpoints are uncovered.

Fix the spins on V(H). A single internal path vertex sums to A=q, B=2q-1, or C=q^2+q-1 according as its endpoints are both covered, mixed, or both uncovered. Indeed a covered internal vertex contributes w in each case, an uncovered one contributes respectively 1,q,q^2. If the H-edge counts of these types are a,b,c (a+b+c=M), then the k paths multiply by (A^a B^b C^c)^k. Thus
$
 Z(H_k)=\sum_{a+b+c=M} d_{abc}(A^a B^b C^c)^k,
$
where d_{abc} is the sum of w^{|S|} over the corresponding original spin configurations. All D=(M+1)(M+2)/2 bases are distinct positive integers: any prime divisor of q divides neither B nor C, so its valuation determines a; then b+c is fixed and B<C, determining b and c. Evaluate k=1,...,D and solve the invertible Vandermonde system (ordinary Vandermonde with nonzero column scalings). Integer/rational bit sizes and all graph sizes are polynomial. The sum of d_{ab0} is W(H). Combine with the blowup from Theorem 2.

There are no isolated vertices or isolated-edge components in H_k. Distinct vertices of H_k cannot have identical incident edge sets unless both isolated or the endpoints of an isolated edge. Hence distinct clique vertices of G_k have distinct independent neighborhoods. Distinct independent vertices have distinct two-element neighborhoods because H_k is simple. Clique vertices have degree at least |V(H_k)|-1 and for |V(H_k)|>=4 have degree >2; cross-part twins are impossible. Handle the bounded small graph case separately. Thus G_k is twin-free and the edge graph H_k is simple bipartite. QED.

## 4. Approximation on all split graphs: AP-equivalence to #BIS

**Theorem 4.** For each fixed integer q>=2, multiplicatively approximating f_G(q) on split graphs is AP-equivalent to #BIS (counting independent sets of bipartite graphs).

First the affine transformation of Theorem 1 is approximation-safe. Because Z>=q^b, the quantity F=(q+1)Z-q^{b+1} satisfies Z<=F<=(q+1)Z. Thus a relative error delta on Z induces relative error at most (q+1)delta on F; conversely a relative error delta on F induces error at most delta on Z. Multiplication by the exact rational q^{m-n} preserves relative error. A split partition can be supplied or found in polynomial time. We are left with the weighted #BIS partition function at activity w=q-1.

For completeness any two fixed positive rational activities lambda,lambda_0 on bipartite graphs are AP-equivalent. To simulate lambda_0 using lambda, replace every original vertex by r independent twins on its own side, connect adjacent groups completely, and attach k private leaves to every twin. Summing the leaves gives each twin activity a=lambda/(1+lambda)^k and an overall factor (1+lambda)^{krN} on N original vertices. A group is active if at least one twin is occupied, so its effective activity is t=(1+a)^r-1. Choose k least with a<=delta lambda_0/(1+lambda_0), delta=epsilon/(10 max(1,N)); choose r least with t>=lambda_0. Then t-lambda_0<=a(1+lambda_0)<=delta lambda_0 and r=O(1/a) polynomial in N/epsilon (the activities are fixed; the least k ensures inverse a grows by at most the fixed factor 1+lambda). One may choose r by exact rational comparisons. For any original graph the partition sum at t lies between that at lambda_0 and (1+delta)^N times it. The constructed graph is bipartite, its size polynomial, and the known overall factor has polynomial bit length. An approximation oracle at lambda with adjusted accuracy therefore yields one at lambda_0. Apply in both directions with 1 and w. QED.

## 5. Degree-two approximation separation

**Theorem 5.** If every independent vertex has degree two, f_G(q) has an FPRAS for fixed q>=2. If its clique-side edge graph is simple (no duplicate independent neighborhoods), it even has an FPTAS.

Theorem 1 reduces the task to the two-spin model on a possibly parallel-edge graph H with vertex weights w for covered and 1 for uncovered and edge matrix [[1,1],[1,q]]. For the randomized approximation claim, strip leaves and isolated vertices exactly: if a leaf has positive covered/uncovered weights c,u, multiply its neighbor's covered weight by c+u and uncovered weight by c+qu. The uncovered/covered ratio at any remaining vertex never decreases, initially 1/w. Isolated vertices give a known scalar. In the remaining graph every degree (including multiplicities) is at least two. Write spins sigma=+1 for uncovered, -1 for covered, and remaining weights c_i,u_i. Each edge factor is q^{(1+sigma_i+sigma_j+sigma_i sigma_j)/4}; each vertex weight is sqrt(c_i u_i) (u_i/c_i)^{sigma_i/2}. Thus the resulting model is a ferromagnetic Ising partition function, up to a known positive scalar, with couplings (log q)/4 per edge and fields h_i=(d_i/4)log q+(1/2)log(u_i/c_i). These fields are strictly positive since q^{d_i/2}u_i/c_i>=q/w>1. Parallel edges combine by summing couplings. The Jerrum–Sinclair FPRAS applies to consistent nonuniform local fields; equivalently add a ghost vertex with coupling h_i to each i, use spin symmetry and divide the zero-field partition function by 2. All rational weights have polynomial bit length; the required positive algebraic interaction factors (square/fourth roots) and scalars can be approximated to polynomially many bits with relative accuracy divided by the number of factors, preserving nonnegative ferromagnetic couplings. The known positive scaling and Theorem 4's stable affine transformation preserve an FPRAS. See Jerrum–Sinclair 1993 and Goldberg–Jerrum 2007 for the consistent-field result.

For the deterministic claim, directly use Guo–Lu, APPROX/RANDOM 2016, Theorem 2: for beta gamma>1, beta<=1 and uniform vertex activities at most lambda<lambda_c=(gamma/beta)^((Delta_c+1)/2), Delta_c=(sqrt(beta gamma)+1)/(sqrt(beta gamma)-1), the ferromagnetic two-spin model on graphs has an FPTAS. Here beta=1, gamma=q, lambda=w=q-1<q<lambda_c, with spin 0 covered. This applies to the simple H; the above FPRAS separately handles parallel edges. Transfer accuracy via Theorem 4. In particular the twin-free #P-hard family of Theorem 3 admits deterministic approximation. QED.

## 6. Degree and leading term: direct starting point

Separate the S=empty term of the transform:
$
 X^{n-m}f_G(X)=X^b+(X+1)\sum_{\emptyset\ne S\subseteq C}(X-1)^{|S|}X^{u(S)}.
$
Each summand has positive leading coefficient 1. Put D=max(b, max_{S nonempty}(|S|+u(S)+1)), where empty maxima are -infinity. Then deg f_G=m-n+D and lc(f_G)=1_{D=b}+#{nonempty S:|S|+u(S)+1=D}. For each possible selected clique vertex v, the maximum |S|+u(S) with v in S equals 1 plus the independence number of B-N_B[v]. Since B is bipartite, maximum matching computes it in polynomial time. The degree is therefore polynomial-time computable on split graphs, consistent with prior polynomial-time scattering-number computation (Li–Zhang–Zhang 2008) combined with Carnevale–Prosperi–Rossmann 2026. We do not count this as an original solution. The subsequent [rank-threshold theorem](leading-coefficient-rank-threshold-agent95.md) classifies leading and fixed-distance coefficients.

## Verification and novelty limits

The exact regression script checks 20,232 split identity instances (all labeled incidence matrices with n<=4, b<=3, at q=2,3,4,5), and 5,500 exact reduction cases (all simple labeled H on <=5 vertices at q=2,3,4,5,7). It directly computes Rossmann's subset/component sum, weighted incidence independence sum, radix and rational decoding, and the path gadget sum on small graphs. The Lean file proves general subset-sum, base-digit and path-weight arithmetic lemmas in Lean 4.36.0-rc2, only standard axioms; it is not a full formalization of graph theory, complexity, or the cited algorithms. These are checks of the accompanying complete mathematical arguments, not novelty certificates.

The literature screen (2026-12-13) found Rossmann 2022, Pak's 2026-11-30 Hexagon preprint (general fixed odd prime #P-completeness), and Carnevale–Prosperi–Rossmann 2026-12-10 (degree NP-hardness). Pak's own positive-two-spin interpolation resembles the path technique in section 3; we claim the split-specific transform/restrictions, not a novel interpolation method. Guo–Lu and Jerrum–Sinclair are explicitly used prior results. No overlapping exact split-specific identity or simultaneous restricted hardness/approximation classification was found in the scoped searches, but this is not conclusive priority clearance. Source links in the dossier README. No original-question count claimed.
