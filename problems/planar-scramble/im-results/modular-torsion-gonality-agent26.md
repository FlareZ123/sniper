# Near-linear gonality with a double logarithm, via modular torsion and state-path entropy

Agent 26, 2026-12-01. Strengthening the negative answer to Rivera Laboy (2026) Q5.2, not a second original-problem count. All theorems below are proved, subject to the explicitly stated standard external expansion theorem; new results await independent review. An entirely elementary weaker asymptotic proof is included.

## Main results

1. There exist simple subcubic outerplanar graphs of n vertices with gonality Theta(n/log log n), scramble and screewidth exactly 2. There also exist simple subcubic Hamiltonian outerplanar graphs of n vertices with gonality Theta(n/log log n) and screewidth at most 3. Here n runs through an infinite sequence; ordinary connected examples can be padded with pendant paths to all sufficiently large n for an Omega(n/log log n) lower bound.
2. An elementary construction using only ordinary ladders of varying lengths yields the same statements with Theta(n/sqrt(log n)), independently of modular expansion.
3. For any fixed maximum degree Delta and fixed bound c on local divisorial gonality, ALL chains of vertex-disjoint blocks joined by bridges with those bounds have gonality o(n), uniformly over the blocks and the chain. This is an upper bound in this restricted class, not over all outerplanar graphs.

The first construction uses Selberg's congruence-expansion theorem for a fixed finite-index subgroup of SL_2(Z) (the same external ingredient as Alon–Bucic–Gishboliner, arXiv:2503.23648v1, Prop. 3.2 and Thm. 3.1), and the prime number theorem. The second requires neither.

## 1. General state-path obstruction

Let B_1,...,B_g be disjoint connected blocks, each with distinct terminals a_i,b_i, joined by bridges b_i a_{i+1}. Let M_i be the order of the class [a_i-b_i] in the degree-zero Jacobian of B_i. We need the following necessary condition, proved here independently of the exact minimization application in [the exact chain theorem](exact-ladder-chain-gonality-agent26.md).

Suppose D is an effective rank-one divisor of degree d. Set m_i=deg(D|B_i). Let s_i be the maximum possible number of chips at b_i in an effective divisor equivalent to the restriction of D to the prefix B_1,...,B_i (including intervening bridges). Define t_i analogously at a_i in the suffix B_i,...,B_g. Put s_0=t_{g+1}=0. Root reduction in a connected graph achieves this maximum: if an effective root-reduced divisor had fewer root chips than an equivalent effective divisor, the maximal positive firing-level set away from the root could fire, a contradiction. Adding k nonnegative chips to the root of a reduced divisor preserves reducedness and increases the maximum exactly by k.

Across a bridge from an exterior prefix into B_i, the net number of chips transferred by any effective equivalence D'=D-Lf is at most s_{i-1}. Indeed if this net transfer is k>0, the restriction of D' to that prefix plus k chips at its terminal is effective and locally equivalent to the original restriction. (For k<=0 the inequality is automatic.) The same holds for the suffix and t_{i+1}. Therefore the local class C_i represented by D|B_i+s_{i-1}a_i+t_{i+1}b_i has rank at least one: any target vertex of B_i reached by a global effective representative is reached by the restriction of its firing potential, with the two net transfers replaced by these upper bounds. Its degree q_i=m_i+s_{i-1}+t_{i+1} is at most d.

The local maxima are u_i=M_{a_i}(C_i)=s_{i-1}+t_i and v_i=M_{b_i}(C_i)=s_i+t_{i+1}. To see the second equality, first transport s_{i-1} chips across the prefix bridge (by root reduction and a legal firing of the prefix), then reduce within B_i at b_i, yielding exactly the maximum s_i: the exterior transfer bound proves optimality and local potentials extend constantly through the bridge. Finally adding the t_{i+1} chips at b_i increases that root maximum by exactly t_{i+1}. The first equality is symmetric.

Hence set z_0=t_1, z_i=s_i+t_{i+1} for 1<=i<g, z_g=s_g. All z_i are integers between 1 and d (rank one gives positive local maxima). The nonnegative integer loss L_i=2q_i-u_i-v_i satisfies

    2d=z_0+z_g+sum_i L_i,
    |z_i-z_{i-1}|<=L_i,
    L_i=0 => z_{i-1}=z_i=q_i and M_i divides z_i.

The first identity telescopes the formulas above. The last implication follows because zero loss means C_i=q_i a_i=q_i b_i as classes. These are necessary conditions only; we need not assume any converse.

## 2. Random type lemma

Let g be a positive multiple of 8, d0=g/8, k=g/4. Suppose a distribution on block types obeys

    P(M divides q) <= 1/16  for every 1<=q<=d0.       (*)

Choose g independent block types. If the resulting chain has gonality <=d0, Section 1 gives a state path z_0,...,z_g in [1,d0], total variation <=2d0=k, and an exceptional set E of at most k indices (the positive-loss blocks). All other blocks have terminal order dividing their fixed state z_i.

There are at most d0*binom(2g+k,k) state paths: encode each increment by its positive and negative parts, 2g nonnegative integers of total <=k, and choose the initial state. There are at most binom(g+k,k) possible E (encode its indicator vector of length g and sum <=k). For any fixed pair (path,E), independence and (*) bound its success probability by 16^{-(g-k)}=8^{-g}. Thus the union bound gives

    P(gon<=d0) <= d0*binom(9g/4,g/4)*binom(5g/4,g/4)*8^{-g}
                <= g*(45 e^2)^{g/4}*8^{-g}
                < g*(5/8)^g < 1

for g>=8, using binom(N,k)<=(eN/k)^k. In particular there exists a chain of gonality >g/8. This proof counts all feasible low-degree state paths, not only constant chip piles. It is the essential reason that small individual torsions can jointly obstruct chip transport.

## 3. Small symmetric outerplanar blocks of prescribed prime torsion

A symmetric polygon ladder starts from one marked edge and repeatedly attaches a cycle of length 4 or 6 along the marked edge, sharing exactly that edge. Mark the opposite edge of the added cycle. Each operation adds k=2 or 4 vertices; equivalently the two rails are extended by equal lengths k/2, and a new rung is inserted. Every previously marked endpoint gains exactly one incident edge and is never marked again. Thus these are simple subcubic 2-connected outerplanar graphs, with final marked edge endpoints of degree two.

Write T for the number of spanning trees and S for the number containing the marked edge; initially T=S=1. The operation has recurrence

    T'=(k+1)T+S,   S'=kT+S.

Indeed the new path between old terminals has k+1 edges. A spanning tree either omits exactly one path edge and uses an old spanning tree, or contains the whole path and uses an old separating two-forest (count S, by adjoining the old marked edge). To contain the new marked edge there are k omitted-edge choices in the first case; the second case always contains it. Put t=T-S, and matrices

    A=[[1,1],[0,1]], D=[[1,0],[1,1]];
    (S',t')^T=A^k D (S,t)^T.

Each matrix has determinant one, so gcd(S,T)=1. The effective resistance across the marked edge is S/T: by the matrix-tree and two-forest determinant formulas this is precisely the ratio of the number of trees containing that edge to all trees. If an integer Laplacian potential realizes q(a-b), its terminal voltage drop is q S/T, integral; hence T divides q. Conversely the Jacobian has order T by the matrix-tree theorem, so the order of [a-b] is exactly T.

### Modular word lemma, with external theorem explicit

For every sufficiently large odd prime p there is a positive word of length O(log p) in X=A^2 D and Y=A^4 D that sends (1,0)^T to (1,-1)^T modulo p. This uses the standard uniform expansion of congruence quotients of a fixed finite-index subgroup of SL_2(Z), following Selberg. It is the identical directed-Cayley diameter argument as Alon–Bucic–Gishboliner, *The spanning tree spectrum: improved bounds and simple proofs*, arXiv:2503.23648v1, Prop. 3.2–3.3 and Thm. 3.1 (full HTML checked 2026-12-01, https://arxiv.org/html/2503.23648v1, Section 3). Their particular positive generators have k=1,2. Our k=2,4 are necessary to retain symmetric rail lengths and maximum degree three; here is the required subgroup verification.

Since Y X^{-1}=A^2 and A^{-2}X=D, X,Y and inverses generate H=<A^2,D>. This is exactly the index-three subgroup of SL_2(Z) with upper-right entry even. Indeed both generators have that property, (A^2 D^{-1})^2=-I, and any matrix in this subgroup has odd top-left entry a and primitive first column (a,c). Left multiplication by a power of D reduces |c| to <=|a|/2. If c !=0, left multiplication by a power of A^2 reduces |a| to <=|c|, strictly decreasing it and keeping a odd. Repeat until c=0 and a=+-1. The remaining even upper-right entry is removed by a power of A^2, using -I if necessary. Thus H has finite index and its image modulo every odd prime is all SL_2(F_p), since A^2 generates A by taking powers mod p, and A,D generate that group.

Selberg's congruence expansion (as stated for finite-index subgroups in the cited proof of Prop. 3.2) yields a uniform positive expansion constant for the undirected Cayley graphs with generators X,Y,X^{-1},Y^{-1}. To pass to positive words, in the directed Cayley graph with X,Y, out- and indegrees agree, so for every subset the number of directed edges leaving equals the number entering. At least a fixed positive fraction of the undirected boundary edges therefore leave in the positive direction, and bounded degree gives uniform out-neighborhood expansion for sets of size at most half the group. The same holds for the inverse digraph. Out-balls from the identity and inverse out-balls from any target each grow past half the group in O(log |SL_2(F_p)|)=O(log p) steps. They intersect, giving a positive word of that length to the target. Apply this to [[1,0],[-1,1]]. Reversing the word order if needed to implement successive left multiplications of the column, the polygon operations realize S=1,t=-1 mod p, so p divides T. No conjectural Zaremba theorem or unproved diameter statement is used.

This constructs a block B_p on O(log p) vertices with terminal torsion multiple of p. There are also Omega(log p) vertices, since each step multiplies T by at most 6 (S<=T) and T>=p. The finite small primes can be handled by the same generators modulo p or simply omitted.

### Local upper bound and screewidth

The divisor a+b on the final marked rung has rank one. Label paired rail vertices by columns i=0,...,L (at intermediate columns of a hexagon the pair has no rung); each rail has one edge between consecutive columns and any rung joins the two vertices of one column. For a target in column t, fire the integral potential max(i-t,0) on both vertices of column i. Its Laplacian is +1 on the two final vertices and -1 on the two target vertices (zero otherwise), for t<L. For t=L nothing is needed. Thus the terminal pair moves to any column without residual. In a bridge chain the divisor with a chip at every b_i and one at a_1 has rank one: one chip can be transferred across each successive bridge, producing the local pair in the desired block; the pair move extends constantly outside that block. Degree g+1. A direct divisor with a chip at both terminals of every block has rank one even when the chain is closed by the extra edge b_g a_1; to cover a block target, move its pair, extending its firing potential constantly on the entire exterior (both terminal values agree). Degree 2g.

For the chain use one bag of two vertices per rail column, connect bags within each block as a path and connect terminal bags by a path of bridges. Every graph edge is in a bag or between adjacent bags; bag size and link adhesion are <=2, and no tunneling edges occur. Hence screewidth<=2, and scramble>=2 because two distinct singleton eggs on a cycle cannot be separated by one edge. The chain has sn=scw=2. Closing the chain by one extra edge preserves simplicity, maximum degree three, and outerplanarity: concatenate perimeter paths from a_i to b_i avoiding the marked edge to form the boundary Hamiltonian cycle, draw each block's interior chords in its own interval. The same tree of bags has at most one tunneling edge per node and central link adhesion <=2, giving scw<=3.

## 4. Double-logarithmic family

Take primes p uniformly from [X,2X], X=ceil(64 log g), with natural logs. By the prime number theorem the pool has (1+o(1))X/log X members. For any q<=d0, at most log g/log X primes in the pool divide q, since their product divides q. As the chosen block's terminal torsion is divisible by its prime, condition (*) holds for all sufficiently large g (limsup fraction <=1/64). Section 2 yields a bridge chain of gonality >g/8; Section 3 gives gonality <=g+1. Each block has Theta(log log g) vertices uniformly, so n=Theta(g log log g), proving Theta(n/log log n).

For its Hamiltonian closure G', deleting the closing nonbridge edge gives the chain G. The resistance-controlled edge-deletion theorem of Agent 50 ([proof](hamiltonian-gonality-agent50.md), independently mathematically reconstructed by Agent 26) gives gon(G)<=2 gon(G')-1. Thus gon(G')>g/16, while the terminal-pair divisor has degree 2g. All desired asymptotics and width bounds follow. This proof does not assume edge-addition monotonicity.

## 5. Entirely elementary sqrt-log family

For ordinary ladders of j columns the terminal order T_j satisfies T_0=0,T_1=1,T_{j+1}=4T_j-T_{j-1}; see [exact cyclic Jacobian proof](exact-ladder-chain-gonality-agent26.md). Let lambda=2+sqrt(3). Then

    T_j=(lambda^j-lambda^{-j})/(lambda-lambda^{-1}).

The recurrence gives gcd(T_a,T_b)=T_gcd(a,b): consecutive terms are coprime, and T_{a+b}=T_a T_{b+1}-T_{a-1}T_b, so ordinary Euclidean reduction applies. For every prime power p^e dividing some term let r(p^e) be the smallest positive index it divides. The gcd identity and divisibility when r divides j show that p^e|T_j iff r(p^e)|j. Define U_r as the product of p over all prime powers with first index r (finite because each divides T_r). Then T_j=prod_{r|j} U_r, and the lcm of T_j over any index set J is the product of U_r over its divisor closure. This product identity follows separately at each prime by counting the prime-power exponents present in at least one T_j; first-index factors need not be pairwise coprime.

For j>=2, Mobius inversion and the displayed formula give

    log U_j=phi(j) log lambda + epsilon_j,   |epsilon_j|<1,

since the constant -log(lambda-lambda^{-1}) cancels, and the absolute sum of log(1-lambda^{-2d}) over d>=1 is <1 (bound it by r/(1-r)^2 with r=lambda^{-2}<1/9).

For integer K sufficiently large, at least K/7 integers j<=K have phi(j)/j>=1/8: the average of 1-phi(j)/j is at most sum_{p}1/p^2<=sum_{m>=2}1/m^2<=3/4, using 1-prod(1-x)<=sum x and counting multiples. If fewer than K/7 were good, the average phi(j)/j would be <1/8+(7/8)(1/7)=1/4, contradiction. Excluding j<K/14 leaves a pool J of at least K/14 indices with phi(j)>=K/112. For K>=224/log lambda, log U_j>=K log lambda/224. If q<=g is divisible by T_j for h indices in J, the lcm identity implies log q>=h K log lambda/224. Therefore a uniform j in J has

    P(T_j divides q) <= 3136 log g/(K^2 log lambda).

Choose K=ceil(1000 sqrt(log(g+1))). This satisfies (*) for all sufficiently large g. Apply Section 2, using ordinary ladder blocks with j in J. The local pair proof and width decomposition from Section 3 apply directly to rails of length one. Thus gon=Theta(g) on n=Theta(g sqrt(log g)) vertices, including Hamiltonian closures via the same edge-deletion bound. This establishes the claimed elementary fallback without prime number theorem, Selberg expansion, or computation.

## 6. Uniform o(n) upper for bounded-degree chains of bounded local gonality

This complements the lower bounds, showing no such bridge-chain construction can give a linear asymptotic gonality density with fixed Delta and c. Suppose each connected block of size s has max degree <=Delta (Delta>=2) and gonality<=c. For any integer K>=2 set M(K)=lcm(1,...,Delta^K). For blocks of size<=K, their Jacobian orders are <=Delta^K by the matrix-tree theorem and Hadamard (or count rooted oriented spanning trees), so M a~M b. Also M>=genus+1, and every effective divisor of degree>=genus+1 has rank one: any root-reduced divisor has at most genus chips away from its root, by its burning ordering (each nonroot's chip count is less than the number of neighbors burned earlier, whose sum is the number of edges). Thus a pure incoming M-pile suffices, and can be transmitted unchanged with no extra chips.

For every block of size s>K, put a fixed effective rank-one divisor E of degree<=c and r=min(M,genus) extra chips at its outgoing terminal b. The incoming M-pile at a can be reduced at b, obtaining >=max(0,M-genus) chips there. Together with r and E we have an effective rank-one local class and can transmit exactly M chips across the next bridge, leaving any remainder. Hence a single initial M-pile plus these fixed extra divisors is globally rank one, with degree at most

    M + sum_{s_i>K} (min(M,Delta s_i/2)+c).

To make this uniformly o(n), fix an arbitrary integer R>=2 and choose constants K_0>=max(2,c), K_{h+1}=ceil(R(M(K_h)+c)) for h=0,...,R-1. The R disjoint size intervals (K_h,K_{h+1}] have total vertex mass <=n, so one contains mass <=n/R. Use K=K_h. Medium blocks in that interval have extra cost <=(Delta/2+c/K_0)*n/R. Larger blocks have count <=n/K_{h+1}, extra cost <=(M+c)n/K_{h+1}<=n/R. Finally M<=M(K_{R-1}) is fixed, hence <=n/R for all sufficiently large n. This gives gon/n <=(Delta/2+c/K_0+2)/R for each fixed R, uniformly. Let R grow after n tends to infinity. This argument does not assert such an upper bound for a single arbitrary 2-connected outerplanar block, whose gonality need not be bounded.

## 7. Reproduction and status

The abstract integer state-path identity, local zero-loss equality, total variation and exceptional-step budget have additionally been kernel-checked in Lean 4.36.0-rc2 (`lean ChipStateAgent26.lean`, Std only; no sorry). See [formal arithmetic layer](ChipStateAgent26.lean). This does not formalize the chip-firing graph reductions, the modular expansion theorem, or the probabilistic union bound.

Run node modular-torsion-gonality-agent26.js. The finite checks use BFS on modular column states for all 46 odd primes <=211, construct the symmetric blocks, verify exact T and S using Bareiss determinants of Laplacian minors, degree bound, and 624 exact local rank-pair witnesses. Longest word 14, largest block 54 vertices. The elementary fallback checks 16,384 strong-divisibility identities up to index 128 and 127 exact first-index factor computations. These are sanity tests, not substitutes for the analytic state-path union bound or the cited uniform expansion theorem.

The original Q5.2 square-root disproof remains a single original candidate; Agent 26 has independently mathematically accepted Agent 50's original proof. The new asymptotic constructions and o(n) restricted upper are additional companion results requiring independent review. Literature context: Hendrey (2018), DOI 10.1137/16M1095329, proves unbounded gonality at treewidth two; Jensen–Rivera Laboy arXiv:2408.09247 studies individual strips and cyclic Jacobians; Alon–Bucic–Gishboliner arXiv:2503.23648v1 supplies modular-expansion method, not gonality. The application to symmetric ladders, entropy obstruction and subcubic Hamiltonian near-linear gonality is new within the repository and a candidate novelty claim only. The original source v2 and comprehensive priority assessment are still pending. No verified-count increment.
