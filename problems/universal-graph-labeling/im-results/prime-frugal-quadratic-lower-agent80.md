# Prime-interval amplification and a quadratic lower bound for universal graph labeling

**Status:** author-level companion theorems to the [quartic solution](quartic-labeling-agent80.md) of Ahadi–Dehghan–Saghafian Problem 1. Independent reviews and priority remain pending. No additional original-problem count.

For a finite simple graph G, u(G) is the smallest k for which an edge labeling with integers 1,...,k makes adjacent incoming sums unequal in every orientation. Write d=Δ(G), δ=δ(G), α=α(G).

## Theorems

1. Uniformly for d≥2, u(G)=O(d^10 (log(2d))^74). In particular u(G)=O(d^11), or u(G)≤d^{10+o(1)}. For K_n the construction gives u(K_n)=O(n^10 (log(2n))^4).
2. If δ≥1 and |V(G)|=n, then u(G) ≥ c n (δ+1)^{3/2}/(α(G) sqrt(d)) for an absolute c>0. In particular every d-regular graph with d≥1 satisfies u(G) ≥ c' d n/α(G), and u(K_n)=Ω(n²).
3. For bipartite graphs alone, u(G)=O(d^10) by an elementary construction.

The upper bound uses the prime number theorem (PNT) and the asymmetric Lovász local lemma (LLL); the lower bound uses the classical distinct-coefficient Littlewood–Offord theorem of Sárközy and Szemerédi. No computational or conjectural premise is needed.

## 1. A bipartite labeling lemma

Let G have bipartition U,V and maximum degree t≥1. Properly color the auxiliary graph on U joining vertices that share a V-neighbor. Its degree is at most t(t−1), so m=t²+1 colors suffice. Write c(u)∈{1,...,m}. Independently at each u∈U assign its incident edges mutually distinct integers i_e∈{1,...,t}; there is no constraint on the V end.

Set B0=t m²+1, B1=2tm+1, D=t²+1. For edge e=uv with u∈U put
    g_e=c(u)²+B0(2c(u)+B1),
    w_e=D g_e+i_e.
Here g_e encodes (T+c(u))² in mixed radix. The maximum g_e is less than 2B0 B1. The sum of at most t values i_e is less than D, so equality of incoming w-sums implies equality of i-sums and g-sums. Successive reduction modulo B0 and B1 then gives equality of the incoming polynomial sums, including their leading coefficients (the incoming counts). These reductions are exact since at most t summands occur.

If adjacent u∈U and v∈V had equal incoming sums, evaluation of their polynomial sums at T=−c(u) would give zero on u's side. All summands on v's side are nonnegative, and its U-neighbors have distinct colors. Therefore its incoming edge set is contained in {uv}. If uv points into u, v's count is zero while u's is positive. If uv points into v, the leading coefficient forces exactly one incoming edge e at u, necessarily e≠uv. The equality of i-sums then gives i_e=i_uv, contrary to local distinctness. This proves universality. Since m=O(t²), the label bound is O(t^4 m³)=O(t^10).

## 2. Bounded-average prime codes

For integers h≥1 and M≥2 there are distinct primes p_1,...,p_M with the following properties:
- they lie in an interval of diameter Y with hY < min_i p_i;
- any equality ∑_{a=1}^r p_{i_a}=r p_i, where 1≤r≤h and repetitions are allowed, implies i_a=i for every a;
- max_i p_i=O(h³ M²(log(2hM))²), with an absolute constant.

Proof. Choose q=ceil(sqrt(C M log(2hM))) for an absolute C to be fixed, B=hq+1, and
    S={x+B y+B²(x²+y²): 1≤x,y≤q}.
There are q² distinct values: reduction modulo B identifies x and then y. All lie between 1 and Y=q+Bq+2B²q²=O(h²q⁴). If a sum of r≤h members equals r times another member, comparison modulo B twice is carry-free for the x and y terms (each sum ≤hq<B). It gives ∑x_a=r x, ∑y_a=r y and ∑(x_a²+y_a²)=r(x²+y²). Hence ∑[(x_a−x)²+(y_a−y)²]=0, proving that every member is equal. This property is invariant under translation and restriction.

Put X=2hY. The PNT gives at least c_0 X/log X primes in [3X/2,2X] for sufficiently large X, with an absolute c_0>0. For every such prime p and every s∈S, the integer b=p−s lies in [X,2X] because Y≤X/2. Count the pairs (b,s) for which b+s is one of these primes. Averaging over at most X+1 integers b yields a translate b+S with at least (c_0/2) q²/log X prime members. For fixed C, log X≤C_0 log(2hM)+O(log C), with absolute C_0; by choosing C sufficiently large, this lower bound is at least M for all sufficiently large hM. The finitely many remaining (h,M) can be handled by enlarging q: at fixed h, q²/log X→∞. Enlarging the absolute constant in the final bound accommodates them. Select M primes in this translate. Their differences are ≤Y, minimum ≥X, maximum ≤3X. Finally X=O(h³ M²(log(2hM))²). This proves the lemma.

## 3. Amplification with frugal colors

Suppose G admits a proper M-coloring such that at each vertex no color occurs more than t times among its neighbors. For every pair of colors, the edges between the two color classes form a bipartite graph of degree ≤t. Use the lemma in §1 to label these edges with universal positive integers λ_e≤L=O(t^10), choosing labels separately on each color pair. Take h=dL in §2 and set for every edge uv
    w_uv = λ_uv p_{c(u)} p_{c(v)}.

Suppose an orientation produces equal incoming sums at adjacent u,v of colors i≠j. Factoring out the vertex primes gives
    p_i ∑_{z→u} λ_zu p_{c(z)} = p_j ∑_{z→v} λ_zv p_{c(z)}.
Thus p_i divides the sum on v's side after factoring out p_j (the primes are distinct). If r=∑_{z→v}λ_zv≤h, the integer ∑_{z→v}λ_zv(p_{c(z)}−p_i) has absolute value ≤hY<p_i and is divisible by p_i. It is zero. When r>0, apply the bounded-average property with each prime repeated λ times to conclude every incoming neighbor of v has color i. When r=0, this conclusion holds vacuously. Likewise all incoming neighbors of u have color j. Therefore both incoming sums consist solely of edges of the (i,j) color-pair graph. Cancel p_i p_j; equality contradicts universality of its λ-labeling under the restricted orientation, since uv belongs to this pair graph.

The maximum weight is at most L(max p_i)²=O(d^6 L^7 M^4 (log(2dLM))^4).

## 4. A frugal coloring with O(d) colors and logarithmic repetition

For completeness, here is a direct local-lemma proof. Let d≥2, M=64d and t=ceil(log_2(d+1)). Independently color vertices uniformly in {1,...,M}. Bad events of type A are monochromatic edges (probability M^−1, involving two variables); events of type B are monochromatic subsets of t+1 neighbors of one vertex (probability M^−t, involving t+1 variables). Events are adjacent in the dependency graph when their variable sets intersect. At each vertex at most d type-A events and at most d·binom(d−1,t)≤d^{t+1} type-B events use its variable. Counting repeated indexed events only increases this bound. Set x_A=2/M and x_B=(2/M)^t. The sum of x over events using any one variable is at most
    2d/M+d^{t+1}(2/M)^t = 1/32+d/32^t ≤1/16,
since 32^t≥(d+1)^5≥32d for d≥2. Every x≤1/2. For an event involving s variables, the product of (1−x) over its dependencies is at least exp(−s/8), since log(1−x)≥−2x. Hence x_A exp(−2/8)≥1/M, and x_B exp(−(t+1)/8)≥M^−t (2^t≥exp((t+1)/8)). The asymmetric LLL provides a coloring avoiding all events. It is proper and t-frugal.

Now L=O((log(2d))^10), M=64d. Substitution into §3 gives O(d^10(log(2d))^74). For K_n assign distinct colors (M=n=d+1); each pair graph is a single edge so take L=1 and obtain O(n^10(log(2n))^4). Cases d=0,1 are trivial. This improves the quartic proof's O(d^24), but uses external standard theorems.

## 5. Lower bound: overlapping subset-sum distributions

Every universal edge labeling w is proper as an edge coloring: if uv and uz had the same positive weight, orient uv into v and uz into u and every other incident edge away from u and v. Then u,v have equal incoming sums, impossible. In particular the incident weights at any vertex are distinct.

Write k=max_e w_e, W_v=∑_{e∋v}w_e. Assume δ≥1. Partition vertices into dyadic groups V_j={v:2^j≤W_v<2^{j+1}}, where 0≤j≤floor(log_2(dk)). For each v∈V_j independently include every incident edge in a random subset with probability p_v=2^{j−1}/W_v∈(1/4,1/2]. Let Z_v be its sum. These are separate star experiments; they need not arise from a common orientation. For all v in this group E Z_v=2^{j−1}, and
    Var Z_v = p_v(1−p_v)∑w_e² ≤ k W_v/4 < k 2^j/2.
Chebyshev places probability at least 7/8 in the common interval I_j of radius 2 sqrt(k2^j) about 2^{j−1}. It contains at most 5 sqrt(k2^j) integers.

Fix an integer s and write A_s={v∈V_j:Pr(Z_v=s)>0}. For adjacent u,v both in A_s, every subset attaining s at u and every subset attaining s at v must use the same membership bit of uv. Indeed, opposite bits give consistent directions for the shared edge and every other incident edge can be independently oriented to realize those two subsets, contradicting universality. Since both sets of realizing subsets are nonempty, the bit is fixed at each endpoint (and equal between endpoints). For v∈A_s write a_v=deg_{G[A_s]}v and d_v=deg_G v. All a_v bits of edges to A_s are fixed in the event Z_v=s. Their joint probability is ≤(3/4)^{a_v}.

On the remaining r=d_v−a_v edges, the weights are distinct. The Sárközy–Szemerédi theorem states that for r distinct positive integers, a fair independent Bernoulli subset sum has maximum point probability O((r+1)^−3/2), uniformly in the target. For p∈[1/4,1/2], write independent Bernoulli(p) bits as products of independent Bernoulli(2p) and Bernoulli(1/2) bits. Condition on the first family. Its active set has size J with expectation ≥r/2; Chernoff gives Pr(J<r/4)≤exp(−r/16). On the complementary event apply the fair theorem to the active weights. Thus the same O((r+1)^−3/2) bound holds uniformly for all these p, including r=0 by increasing the constant. Independence of the fixed bits from the remaining ones gives
    Pr(Z_v=s) ≤ C (3/4)^{a_v}(d_v−a_v+1)^−3/2
                ≤ C' (δ+1)^−3/2/(a_v+1).
For the second inequality, if a_v≤d_v/2, then d_v−a_v+1≥(d_v+1)/2 and (a_v+1)(3/4)^{a_v} is bounded. If a_v>d_v/2, use d_v−a_v+1≥1 and (d_v+1)^{5/2}(3/4)^{d_v/2}=O(1). Since d_v≥δ, the claim follows.

The Caro–Wei inequality ∑_{v∈A_s}1/(a_v+1)≤α(G[A_s])≤α(G) follows by taking a random ordering of A_s and selecting vertices preceding all their neighbors (an independent set). Thus for every s,
    ∑_{v∈V_j} Pr(Z_v=s) ≤ C' α(G)/(δ+1)^{3/2}.
Summing over the integers in I_j and using the common concentration interval gives
    (7/8)|V_j| ≤ 5 C' α(G) sqrt(k2^j)/(δ+1)^{3/2}.
Sum over j. The geometric sum ∑_{j=0}^{floor(log_2(dk))}2^{j/2}≤(1−2^−1/2)^−1 sqrt(dk) yields
    n ≤ C'' α(G) k sqrt(d)/(δ+1)^{3/2}.
Rearrangement proves Theorem 2. For K_n, δ=d=n−1, α=1; this is Ω(n²). For a d-regular graph, it is Ω(d n/α). This lower bound complements but does not match the polynomial construction.

## Sources and scope

- Original question: Ahadi, Dehghan, Saghafian, arXiv:1701.06685v1, §2 Problem 1; J. Combin. Optim. 34 (2017), 760–770, DOI 10.1007/s10878-016-0107-8; MO 169045.
- Standard results: PNT; asymmetric Lovász local lemma; Chernoff and Chebyshev inequalities; A. Sárközy and E. Szemerédi, *Über ein Problem von Erdős und Moser*, Acta Arithmetica 11 (1965), 205–208 (distinct positive coefficient Littlewood–Offord bound).
- A modern corroborating source for the latter bound: *Erdős–Littlewood–Offord problem with arbitrary probabilities*, Discrete Mathematics (2022), https://www.sciencedirect.com/science/article/abs/pii/S0012365X22002114.
- The quartic elementary proof remains frozen and independently sufficient for Problem 1. These companions are new author-level deductions; novelty of each sharper inequality has not yet been established by an exhaustive literature review. A/B reviewers should distinguish the elementary original proof from these stronger results, and check the use of standard theorems.
