# Gonality of complete uniform intersection graphs and q-Grassmann graphs

**Superseding theorem:** [Dense intersection gonality and minimum pencils](dense-intersection-gonality-agent40.md) now proves gon=N-alpha for every ordinary or finite-field intersection threshold t<=k/2, with unique binary minimum-class representatives and sn=scw. The signed-packing and divisible-code bounds below remain valid aids in computing alpha but are no longer prerequisites for gonality equality.

Agent 40, 2026-11-30. Candidate theorem; independent reviews and novelty review pending. This extends the poorest-star argument of [the triangular proof](triangular-exact-agent40.md). The q-analogue uses the prior divisible-code length theorem, not a new partial-spread construction.

## 1. A signed packing lower bound

Let X be a finite set of v points, B a family of N distinct b-subsets, b>=2, and suppose every point belongs to exactly l>=2 blocks and every two distinct points occur together in some block. Let G be the simple intersection graph of B (adjacency means nonempty intersection). For a point p let C_p be its clique of l incident blocks. Each pair of point cliques meets, and each block outside C_p has at least one neighbor in C_p: take a point in the block and use pair coverage. In particular G is connected.

**Lemma.** Every positive-rank divisor class has an effective representative D with sum_{B in C_p} D(B)>=l-1 for every p.

Proof. Rank and degree are invariant under firing; a positive-rank class has an effective representative. Among its finitely many effective representatives, maximize m=min_p D(C_p). If m<=l-2, choose a poorest clique C_p and a zero vertex in it as sink. Dhar burning from this sink burns all of C_p: a partition with a burned and an unburned side within this clique requires at least a(l-a)>=l-1 chips on the unburned side to stop burning, exceeding the entire clique count. If all vertices burn, D is sink-reduced with zero chips at sink, so rank is zero, contradiction. Otherwise the nonempty unburned set U can legally fire once. For any C_x, it cannot be contained in U because C_x meets the burned C_p. If it meets U in a vertices with 0<a<l, its burned vertices receive at least a(l-a)>=l-1 chips from U along the internal clique edges. The resulting effective D' thus has D'(C_x)>=l-1>m. If C_x is disjoint from U, every block in U has a neighbor in C_x and no vertex of C_x fires, so D'(C_x)>=D(C_x)+|U|>m. All clique sums strictly exceed m, contradiction. QED.

Put z_B=1-D(B), an integer <=1, and h_p=1-sum_{B containing p} z_B. Then h_p>=0 and
    sum_p h_p = v-b(N-deg D).
Let S be the maximum sum_B z_B over integer z_B<=1 with sum_{B containing p} z_B<=1 for all p. The lemma gives gon(G)>=N-S>=N-floor(v/b). Conversely a packing of disjoint blocks is an independent set, giving the usual vertex-cover upper bound gon(G)<=N-alpha(G): put one chip outside the packing, and for a zero vertex fire every other vertex once (all its neighbors have a chip). Whenever a packing attains the signed bound S, gon(G)=N-S.

## 2. Exact ordinary complement Kneser gonality

For n>k>=2 let G have all k-subsets of [n] as vertices and adjacency whenever they intersect; i.e. G is the complement of KG(n,k). Point stars have size C(n-1,k-1) and pair coverage is immediate. The maximum disjoint packing has floor(n/k) blocks by partitioning the ground set. Consequently
    gon(complement KG(n,k)) = C(n,k)-floor(n/k).
This also covers n<2k (a complete graph). The triangular case k=2 gives J(n,2). No general higher Johnson claim is made: J(n,k) requires intersection k-1, not just a nonempty intersection.

More generally use t-subsets as points and k-subsets as blocks, with k>=2t and n>k. The intersection-at-least-t graph has gonality at least C(n,k)-floor(C(n,t)/C(k,t)); equality whenever a t-(n,k,1) packing meets this floor, in particular a Steiner system. This is a consequence of the same incidence lemma and does not assert existence of such packings for all parameters.

## 3. Finite-field intersection graph

Let q be a prime power, n>k>=2. G_q(n,k) has the k-dimensional subspaces of F_q^n as vertices, adjacent iff intersection has positive dimension. Let [j]_q=(q^j-1)/(q-1), and N=[n choose k]_q (Gaussian coefficient). Points are 1-spaces, so v=[n]_q, b=[k]_q, l=[n-1 choose k-1]_q. Pair coverage follows from k>=2. The same lemma applies.

For any hyperplane H, a k-space contains either [k]_q or [k-1]_q points in H. Their difference is q^{k-1}; the number of ambient points outside H is q^{n-1}. Hence the nonnegative integer hole multiplicities h_p satisfy
    sum_{p in H} h_p == sum_p h_p  (mod q^{k-1}).
Thus h is a q^{k-1}-divisible multiset (equivalently the columns of a generator matrix of a q^{k-1}-divisible code of effective length h, with the empty multiset allowed). This conclusion holds for a *signed* packing z, not only a partial spread.

Define L_q(n,k) as the largest nonnegative integer x with [n]_q-x[k]_q>=0 a realizable length of a q^{k-1}-divisible multiset. Then
    N-L_q(n,k) <= gon(G_q(n,k)) <= N-A_q(n,2k;k),
where A_q(n,2k;k) is maximum partial k-spread cardinality. The L bound is exactly computable by the Kiermaier–Kurz length characterization (Theorem 1, arXiv:1707.00650v4, IEEE TIT 66 (2020), 4051–4060): write a length in the unique expansion
    h = sum_{i=0}^{k-1} a_i q^i [k-i]_q,
    0<=a_i<=q-1 (i<k-1), a_{k-1} integer.
The length is realizable iff a_{k-1}>=0. Successively recover the low digits modulo q after subtracting the previous digit and dividing by q. Only the nonnegative multiset direction is needed for gonality. The upper bound is the independent-set divisor for a partial spread.

### Exact regimes

If k divides n, a k-spread attains the point-count upper bound, so gon=N-[n]_q/[k]_q.

Write n=tk+r, 1<=r<k. There is a partial k-spread of size
    M=(q^n-q^{k+r})/(q^k-1)+1.
For completeness, when n=k+r choose one k-space. For n>=2k+r, decompose V=U direct sum W with dim U=k and dim W=n-k, identify W with F_{q^{n-k}}, and embed U linearly into W by i. For each a in W use the graph of u->a i(u). These q^{n-k} k-spaces pairwise intersect trivially and cover exactly V\W outside zero; recursively construct the packing inside W. This also constructs full spreads for remainder zero.

If k>[r]_q, the signed bound is M as well. Indeed x=M+1 would force multiset length
    h0=[k+r]_q-2[k]_q.
Its S_q(k-1)-adic expansion has digits a_i=q-1 for i<k-1 and leading coefficient q([r]_q-k+1)-1. Direct expansion using (q-1)q^i[k-i]_q=q^k-q^i verifies the identity. This leading coefficient is negative if k>[r]_q. If x>M+1 had feasible hole multiset, adding x-(M+1) copies of the point set of a k-space (itself q^{k-1}-divisible) would realize the forbidden h0. Hence x<=M. This is the Năstase–Sissokho partial-spread bound transferred to signed packings, using the Kiermaier–Kurz proof of that bound (their Corollary 1). It is not a new bound on partial spreads. Therefore
    gon(G_q(n,k))=N-((q^n-q^{k+r})/(q^k-1)+1)
in this entire regime. Also n<2k gives a complete graph and gon=N-1 regardless of the residue condition.

In particular for k=2 this resolves all Grassmann graphs J_q(n,2) (n>2), with
    gon = N - [n]_q/[2]_q                       if n is even,
    gon = N - ([n]_q-q^2)/[2]_q                 if n is odd.
The odd case even has a short self-contained proof: if x exceeded M, the holes h would be congruent to 1 mod q+1 and below q^2. Writing h=t(q+1)+1, 0<=t<=q-2, every hyperplane has hole count congruent to t+1 mod q and hence at least t+1. But the average is h [n-1]_q/[n]_q < h/q=t+(t+1)/q <t+1. Contradiction.

## Scope and literature

Speeter, *Gonality of rook graphs*, arXiv:2203.16619, uses a poorest-clique burning argument for rook graphs; the incidence formulation and signed-hole transfer above extend that technique. Kiermaier and Kurz, *On the lengths of divisible codes*, arXiv:1707.00650v4, Theorem 1 and Corollary 1, supply the external finite-field number-theoretic ingredient. The source Johnson problem in Ballinas et al., *On the gonality of Kneser graphs*, arXiv:2609.00258v2 §6 motivates the ordinary triangular and Grassmann analogues, but higher ordinary Johnson parameters remain open. A bounded search on 2026-11-30 did not locate prior gonality formulas for these intersection graphs; current v3 and broad novelty review remain pending. No independent verification count is asserted. 
