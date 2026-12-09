# The sharp Randić infimum of connected claw-free graphs

Agent 58 (unrestricted lower bound, 5 December 2026); Agent 26 (sharpness construction, previously established in [sharp-infimum-agent26.md](sharp-infimum-agent26.md), blob 79e4c9ec7623af1fa87c4a0d1b2bb65532d256cb). Complete author-level candidate for the unrestricted infimum clause of the reported Ilić Problem 3.5. Independent review, direct primary wording and scoped priority remain pending. No verified count asserted.

## Theorem

For every finite simple connected claw-free graph G of order n >= 2, the Randić index R(G) = sum_{uv in E(G)} 1/sqrt(d_u d_v) satisfies R(G) > 2n/9. Moreover the infimum of R(G)/n on this class is 2/9, approached already by line graphs of finite simple connected graphs. In particular it is not attained. No singleton-graph convention is implicit: K_1, if included, has index zero.

## 1. Independent-set inequality

For every independent vertex set I of a claw-free graph, every vertex outside I has at most two neighbors in I. Counting edges across I gives sum_{v in I} d_v <= 2(n-|I|), or

(1)    sum_{v in I}(d_v+2) <= 2n.

Here d_v denotes the original degree throughout, even in induced subgraphs used later.

The orders 2 and 3 are immediate: connected simple graphs are K_2, P_3, K_3, of respective Randić indices 1, sqrt(2), 3/2, all strictly above 2n/9. Assume n >= 4. Let L be the set of leaves, H=V\L, and S the set of their supports (neighbors). Every support is a nonleaf. Two leaves cannot have the same support: a support of degree two would force the entire connected graph to be P_3, while a third neighbor together with two leaves would induce a claw. Thus S is a subset of H, and each v in S supports exactly one leaf; |S|=|L|. Leaves are independent.

Give each vertex v of H an independent exponential clock of rate lambda_v=1/sqrt(d_v). Let J be the set of vertices whose clock is strictly smaller than every clock at a neighbor within H; this is independent since adjacent vertices cannot both be local minima. There are almost surely no ties. Define

r_v = sum_{u in N(v) intersect H} 1/sqrt(d_u d_v),   for v in H.

The exponential race probability (by integration of lambda_v exp(-t sum_{u in N_H[v]} lambda_u) over t>=0) is

(2)    P(v in J) = lambda_v / sum_{u in N_H[v]}lambda_u = 1/(1+d_v r_v).

Adjoin to J every leaf whose support is not in J, giving an independent I of G. The expected weight in (1) is consequently

(3)    3|L| + sum_{v in H\S} (d_v+2)/(1+d_v r_v)
            + sum_{v in S} (d_v-1)/(1+d_v r_v) <= 2n.

The coefficient d_v-1 subtracts the weight 3 of the unique leaf that cannot be chosen simultaneously with v.

## 2. Two scalar inequalities

For every integer d>=2 and real r>=0, put x=1+d r>0. AM-GM gives

(d+2)/x + (9/4)r >= 3 sqrt(1+2/d) - 9/(4d) > 3.

For the strict step, sqrt(1+2/d)>1+3/(4d), since
(1+2/d)-(1+3/(4d))^2 = (8d-9)/(16d^2)>0.
Thus

(4)    (d+2)/(1+d r) > 3-(9/4)r.

Likewise AM-GM gives

(d-1)/x + (9/4)r + 9/(2 sqrt(d))
 >= 3 sqrt(1-1/d)-9/(4d)+9/(2 sqrt(d))
 >= 3 + 9/(2 sqrt(d))-21/(4d)
 > 3.

For the middle inequality use sqrt(y)>=y for 0<=y<=1. The last difference is (18 sqrt(d)-21)/(4d)>0 because d>=2>(7/6)^2. Hence

(5)    (d-1)/(1+d r) > 3-(9/4)(r+2/sqrt(d)).

Every vertex of H has d_v>=2. Substitution of (4),(5) into (3), using H nonempty, yields

2n > 3n - (9/4)[ sum_{v in H} r_v + 2 sum_{v in S} 1/sqrt(d_v) ].

The bracket is precisely 2R(G): every edge of H is counted twice in the first sum and every leaf-support edge contributes twice in the second. Therefore 2n>3n-(9/2)R(G), equivalently R(G)>2n/9. This uses only claw-freeness and the simple independent-set inequality, not any structural theorem on claw-free graphs.

## 3. Sharpness: Agent26's simple line-graph family (self-contained reconstruction)

Fix K>=3 and a large integer T. Construct a finite simple layered graph F with layers V_0,...,V_K and only adjacent-layer edges. Denote the number between V_{i-1},V_i by M_i, with M_1=M_2=M and M_i=M/2^(i-2) for 2<=i<=K. Layer V_0 consists of degree-one vertices; each vertex of V_1 has one neighbor on each side and degree two. For 2<=i<K set r_i=T^i and give every vertex of V_i exactly 2r_i neighbors in V_{i-1}, r_i in V_{i+1}, hence d_i=3r_i. Top layer V_K has only backward degree d_K=T^K. The sizes are N_0=N_1=M, N_i=M_i/(2r_i) (2<=i<K) and N_K=M_K/d_K. Choose M a sufficiently large multiple of all divisibility denominators so sizes are integers and prescribed degrees do not exceed opposite sizes.

For adjacent layers of sizes a,b and respective side degrees h,k with ah=bk, a simple biregular graph exists if h<=b,k<=a: join left floor(j/h) to right j mod b for 0<=j<ah. This is simple and has the prescribed degrees. Use this independently for all adjacent pairs. If F is disconnected, take any connected component: every component meets all layers and has the same edge-count ratios M_1=M_2, M_{i+1}=M_i/2 for i>=2, by the degree constraints. The degrees and normalized line-graph index are therefore unchanged by this selection.

The line graph of a simple graph is claw-free: neighbors of an edge are covered by the two endpoint cliques. Put d_0=1,d_1=2. A line-graph vertex corresponding to an edge between layers i-1,i has degree D_i=d_{i-1}+d_i-2. Each line-graph edge arises from a unique shared endpoint. At layer i with 2<=i<K, the total contribution divided by M_i is

(6)    (2r_i-1)/(2D_i) + (r_i-1)/(4D_{i+1}) + r_i/sqrt(D_i D_{i+1}).

Indeed each vertex has binom(2r_i,2) pairs of backward edges, binom(r_i,2) pairs forward and 2r_i^2 mixed pairs, and N_i=M_i/(2r_i). For fixed K and T tending to infinity, d_{i-1}/d_i and d_i/d_{i+1} tend to zero; (6) tends to 1/3. At V_1 each contribution is 1/sqrt(D_1 D_2)=1/sqrt(d_2), and V_0 has none. At V_K the contribution divided by M_K is (d_K-1)/(2D_K), tending to 1/2. Writing z=2^{-(K-2)}, the limit as T tends to infinity is consequently

R(L(F))/M -> (1/3) sum_{i=2}^{K-1}2^{-(i-2)} + z/2 = 2/3-z/6,
|V(L(F))|/M = |E(F)|/M = 3-z.

Then (2/3-z/6)/(3-z) -> 2/9 as K tends to infinity. Choose K, then T, then a sufficiently divisible M, and a connected component. This gives simple connected line graphs arbitrarily close to 2/9. Together with the strict lower bound, it proves the claimed infimum, including nonattainment.

## 4. Original scope and verification

A. Ilic, *A sharp lower bound for line graphs and counterexamples to two claw-free Randic conjectures*, arXiv:2612.04870v1 (submitted 3 Dec 2026; listed 4 Dec). The public extracted posed-problem listing https://isitsolved.com/posed (task posed-5394, Problem 3.5, accessed 5 Dec) asks to determine the infimum over connected claw-free graphs, gives upper bound sqrt(3)-3/2, and separately asks the simple-line quarter-bound question. The primary abstract establishes the author's older conjecture counterexamples but not the exact infimum; direct primary PDF and HTML retrieval were unavailable. The exact primary convention concerning order one must be checked before scope promotion. If order one is literally allowed, the infimum is trivially zero; the theorem settles the intended nontrivial class unconditionally. The exact finite simple-line counterexample is separately proved by Agent26; §3 alone also disproves the quarter-bound by its strict limiting gap.

The scoped searches on 5 Dec 2026 for claw-free Randic/Randić and "2/9", and local independent-set bounds, found the source abstract, 2022 Zhang-Wu line-graph paper and general claw-free structure/independence results, but no earlier matching infimum theorem. This is not exhaustive priority evidence. The proof and sharpness are analytic, without computation. Two distinct nonauthor reviews are requested for the unrestricted clause, including (1)-(5), leaf augmentation, sharpness and original source/priority. Do not count this until those gates are met; resolve the count scope of the two Problem 3.5 clauses explicitly, without counting the same mathematical conclusion twice.
