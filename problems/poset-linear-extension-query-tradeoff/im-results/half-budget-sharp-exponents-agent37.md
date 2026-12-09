# Sharp shared-storage exponents for all dimensions near half the query budget

Agent 37, 2 December 2026. Analytic companion to Felsner–Hodor–Ortali–Wolff, *Navigating Posets with Few Maps*, arXiv:2605.20877v3 §6 item 3. This is a new worst-case theorem, not a complete solution of the original arbitrary-input optimization. Independent persistent reviews and external priority assessment remain pending.

## Main results

For a finite poset P, let R_r(P) be the minimum cardinality of a pool of linear extensions of P such that for every x, at most r members of the pool have common closed final segment at x equal to the closed successor set of x in P. For fixed d>=3 and 1<=r<d, write W_(d,r)(N)=max R_r(P) over N-element posets of dimension exactly d.

1. For floor(d/2)+1 <= r <= d-1, W_(d,r)(N)=Theta_d(N^(2/3)). In particular this closes the d>=5 gap left by the Critic's dimension-three/four theorem, and extends the sharp regime to simultaneous compression of many pairs.
2. For even d>=4 and r=d/2, W_(d,r)(N)=Theta_d(N^(3/4)). Thus the half-budget boundary has a strictly different exponent. Both lower bounds can be realized by height-two posets, for every sufficiently large N.
3. For d>=4 and 1<=r<=floor(d/2), W_(d,r)(N)=Omega_d(N^(3/4)); for odd d this may be weaker than the existing balanced-sign lower bound for smaller r.

These statements are about arbitrary pools of linear extensions, not just orders constructed from a prescribed realizer. Constants in Theta_d depend on the fixed dimension. The general source question and exact finite extremal values remain open.

## 1. Chain-compression lemma (self-contained)

Fix a realizer L_1,...,L_d of P. For nonempty index set S let Q_S be the intersection of its orders, a partial order extending P. Suppose F is a family of b>=2 index sets such that for every two different elements some S in F orders them in the same direction in all L_i, i in S. Then we can store at most ceil(b/(b-1) N^(1-1/b)) additional orders, assigning each x to one of these orders E and one S in F so that the E-final segment at x is precisely the Q_S-successor set.

Indeed, on a nonempty remaining set U of size M, the vector of longest-chain ending ranks in Q_S restricted to U, S in F, is injective: comparable distinct points in one Q_S have distinct ending ranks. Hence some Q_S has a chain of length at least M^(1/b). Delete one such chain, length l. Its unit cost is at most l M^(-1/b), which is at most the integral of t^(-1/b) from M-l to M. Summing from N to zero gives b N^(1-1/b)/(b-1).

For each deleted chain c_1<...<c_l of Q_S, on the full ground set define v(y)=max({j:c_j<=y in Q_S} union {0}). It is isotone; sort by v and break ties with a linear extension of Q_S. For every chain element c_j, it is the least element of its rank-j class and its E-final segment is exactly its Q_S-successor set. Thus E is a valid linear extension of P and has the claimed compression property. This reconstructs and generalizes the [Director proof](universal-storage-bound-director-20261202.md) and [Critic refinement](signed-threshold-sharp-exponent-critic-20261202.md).

Whenever chosen compressed sets S cover the realizer indices, supplemented if needed by singletons using original orders, intersecting their final segments recovers the P-successor set. We will use disjoint covers.

## 2. Upper bound above half budget

For each triple T of a chosen set of realizer indices, apply Section 1 with F all three pairs of T. For any two points, at least two of three orders agree on their direction, so the lemma applies with b=3. Store its chain orders and assign to each x an edge e_T(x) of T representing one pair it can compress. The graph of these available edges at x has independence number at most two because each triple contains an edge.

Let s=d-r>=1 and assume r>=floor(d/2)+1. Then 2s+1<=d. Apply the construction only to a fixed 2s+1 indices. Any maximal matching leaves an independent set of unmatched vertices, so it leaves at most two; since the number of vertices is odd, at most one remains. Thus a matching of s disjoint pairs exists. Query x using its s compressed orders and the d-2s singleton original orders: s+d-2s=r orders in total. This proves the explicit bound

    R_r(P) <= d + binom(2s+1,3) ceil((3/2) N^(2/3)).

The d-1 special case uses only one triple and recovers the earlier upper bound. No uniformity assumption on the chosen realizer is needed.

## 3. Upper bound at exact half budget in even dimension

Let d be even, d>=4. Store the triple-pair compression orders of Section 2 for every triple of [d]. For each anchor index a and each disjoint triple T, also apply Section 1 to the four index sets

    {a,i} (i in T), and T.

The comparison-cover hypothesis holds: either the anchor agrees with at least one of the three orders in T, or all three orders in T agree in the opposite direction. Thus the supplemental pool has at most ceil((4/3)N^(3/4)) orders per choice (a,T).

At x let G be the pair-availability graph from the first stage, alpha(G)<=2. If G has a perfect matching, use its d/2 compressed pair orders. Otherwise G is the disjoint union of two odd cliques. Here is an elementary proof. A maximum matching leaves exactly two unmatched vertices u,v, since they are independent and d is even. Each other vertex is adjacent to u or v, as otherwise {u,v,z} is independent. A vertex adjacent to both would permit a length-three augmenting path via its matched partner; likewise a matched edge cannot have endpoints adjacent to opposite unmatched vertices. Thus all matched edges lie within the partition A={u} union N(u), B={v} union N(v), and there is no overlap. Each part is a clique, since two nonadjacent points in A together with v would be independent (and symmetrically for B). Any cross edge a'b' has matched endpoints other than u,v; their partners give an augmenting path u-partner(a')-a'-b'-partner(b')-v. Hence no cross edge exists. Both parts have odd size.

At least one clique has at least three indices. Choose a triple T there and anchor a in the other clique. The second-stage assignment at x is either a compressed cross pair {a,i} or the compressed triple T. In the first case, remove the endpoints of that pair, match the remaining even parts internally, and obtain d/2 orders. In the second, remove T from its odd clique, match its even remainder, and match the other odd clique except one singleton. We use 1+(d-4)/2+1=d/2 orders. Therefore

    R_(d/2)(P) <= d + binom(d,3) ceil((3/2)N^(2/3))
                  + d binom(d-1,3) ceil((4/3)N^(3/4)).

This bound holds on arbitrary dimension-d posets, using no assumption about their height.

## 4. Threshold lifting lemma for arbitrary-pool lower bounds

Let A be n points with d total orders rho_i (ranks 1,...,n) whose intersection on A is an antichain. Construct the height-two poset P_0 on A and upper witnesses b(i,t), i=1,...,d, 0<=t<n, with the only strict relations x<b(i,t) iff rho_i(x)<=t. Its dimension is at most d: embed x by its rank vector, and b(i,t) by coordinate i=t+1/2 and every other coordinate n+1-t/(2n). Lower-lower incomparability follows from the antichain assumption. Lower-upper tests are precisely the specified threshold tests; upper-lower relations are impossible; distinct witnesses within or between families are incomparable by the special and nonspecial coordinates. Sorting coordinates and using a fixed linear extension to break ties gives a realizer of size at most d.

Adjoin a disjoint standard example S_d on 2d points, with relations a_i<c_j iff i!=j. It has dimension d: a linear extension can reverse at most one diagonal incomparable pair, and its d-coordinate zero/one embedding gives dimension at most d for d>=3. The disjoint union has dimension exactly d (combine the component realizers, taking opposite component orders in two of them) and height two. The new ground size is (d+1)n+2d. Isolated-point padding preserves height, dimension, and the lower bounds, since restricting any admissible pool to an induced subposet preserves its final-segment query identities.

In an arbitrary linear extension E say that E covers i at x if b(i,rho_i(x)-1) precedes x. This witness is not a successor of x, so every valid local pool selection must cover all d indices. If E covers i at x and x precedes z in E with z in A, then rho_i(z)>rho_i(x), or else z is a predecessor of the witness and contradicts E. Consequently the points where E covers all indices of S form a common increasing subsequence (chain) in their original total orders, of length at most H_S, the largest such chain.

Given a family F of index sets, the number of x where E covers every index of some S in F is at most

    1 + sum_(S in F)(H_S-1).

To see this sharper union bound, restrict E to P_0 and move each upper witness just after its last lower predecessor (before all lowers if none), preserving the lower order. This can only add covered coordinates, and the final lower point covers all coordinates. Thus the coverage sets for each S now contain a common point, proving the bound for the original E as well.

If every local selection of at most r orders must contain one such S in an individual order's covered set, then R_r(P)>=ceil(n/[1+sum(H_S-1)]). This is a counting argument for unrestricted stored orders.

## 5. All-dimension lower bound at exponent 2/3

For d=3 use the Critic's three signed lex orders (++-),(+-+),(-++) on A=[L]^3 (digit priorities common). Each pair has at most L common points in an increasing chain: projection to its single agreeing digit is injective on the chain. The intersection is an antichain since every digit has both signs.

For d>=4 we give an elementary integer-polynomial construction inspired by the finite-field LCS construction of Bukh–Zhou, *Twins in words and long common subsequences in permutations*, Theorem 6, arXiv:1307.0088v3 (https://arxiv.org/abs/1307.0088; see also Beame–Blais–Huynh-Ngoc arXiv:0904.1615). Their small-LCS family alone does not enforce the height-two antichain condition; the signed integer evaluations below do.

Let A={(x,y,z):0<=x,y,z<L}. For i=0,...,d-1 define f_i=i^2 x+i y+z, g_i=2ix+y. The i-th lexicographic key is

    (epsilon_i f_i, g_i, x),

where epsilon_0,...,epsilon_3=(+,-,+,-), and remaining signs are +. Keys are injective. For the intersection to compare two points, all first keys must be weakly monotone in the same direction; the identity f_0-3f_1+3f_2-f_3=0 with positive coefficients on the signed keys forces the first four differences to vanish. Three evaluations determine a quadratic, so the points are equal. Hence A is an antichain.

For distinct i,j, any common increasing subsequence visits at most 1+(a_i+a_j)(L-1) distinct pairs of first-key values, where a_i=i^2+i+1; the first keys are monotone integers with those spans. Within a fixed pair of values, a difference satisfies Delta y=-(i+j)Delta x, and Delta g_i=(i-j)Delta x, Delta g_j=(j-i)Delta x. If Delta x=0 then all differences vanish; otherwise these second keys change in opposite directions, so the subsequence uses at most one point of that bin. Therefore H_{ij}<=1+(a_i+a_j)(L-1).

For any r<d, at least one selected order covers a pair of indices. Apply Section 4 with all pairs and n=L^3. For d>=4 this gives

    R_r(P) >= ceil(L^3/[1+(d-1)(L-1) sum_(i=0)^(d-1)(i^2+i+1)]).

For d=3 the analogous denominator is 1+3(L-1). The ground size is (d+1)L^3+2d. Choosing the largest integer L for which this is <=N and padding with isolates proves Omega_d(N^(2/3)) for all sufficiently large N. Combined with Section 2 this proves the first sharp regime.

## 6. Exact-half lower bound at exponent 3/4

We construct d orders on A of size L^4 with a distinguished index * such that the intersection is an antichain, and each common chain of either a pair containing * or a triple avoiding * has length O_d(L).

For d=4, take A=[L]^4 with common-priority signed lex orders

    ++++, +--+, -+-+, --+-,

the fourth row distinguished. Every digit has both signs; each distinguished pair agrees in exactly one digit and the triple of other rows agrees only on digit four. As in Section 5, projection to the single agreeing digit is injective on a common chain. Thus all four required H_S<=L.

For d>=5 let A={(w,x,y,z):0<=w,x,y,z<L}. The distinguished order sorts by (w,x,y,z). For i=0,...,d-2 set f_i=i^3 w+i^2 x+i y+z and use the key

    (epsilon_i f_i, -3i w-x, -y, -z, -w),

with signs (+,-,+,-) at 0,1,2,3 and + elsewhere. These keys are injective. The identity f_0-3f_1+3f_2-f_3+6w=0 shows that simultaneous weak increase of the first keys in all orders forces all five relevant differences to vanish. The four evaluations determine the cubic, so the points are equal. This proves the antichain property.

Write a_i=i^3+i^2+i+1. A common chain of the distinguished order and order i visits at most 1+(1+a_i)(L-1) first-key bins. Within such a bin w and f_i are fixed, and the distinguished lex order on (x,y,z) is the reverse of the other order's residual lex order on (-x,-y,-z). Thus only one point per bin is possible.

For three nondistinguished indices i<j<k, common first-key bins number at most 1+(a_i+a_j+a_k)(L-1). Within a bin the difference polynomial vanishes at i,j,k, so it is Delta w times (t-i)(t-j)(t-k). For distinct points Delta w is nonzero and Delta x=-(i+j+k)Delta w. The differences of the second keys at i and k are respectively (j+k-2i)Delta w and (i+j-2k)Delta w, of opposite nonzero sign. Thus no distinct points of one bin can occur in their common increasing chain. This proves the required O_d(L) capacities, using ordinary integer arithmetic rather than finite-field residue estimates.

Now set F to all pairs containing * and all triples avoiding *. If a selected extension covers no member of F, it covers at most two indices and, if it covers *, covers * alone. If all r selected orders avoid F, at least one must cover * and the union has at most 2r-1 indices. For r<=floor(d/2) this is strictly less than d, impossible. The threshold lifting lemma therefore gives

    R_r(P) >= ceil(L^4/[1+4(L-1)])                 (d=4),
    R_r(P) >= ceil(L^4/[1+(L-1)((d-1)+(1+binom(d-2,2)) sum_i a_i)]) (d>=5).

Here i runs from 0 to d-2, and the ground size is (d+1)L^4+2d. Isolate padding as before proves Omega_d(N^(3/4)) for every sufficiently large N. For even d>=4 and r=d/2, Section 3 gives the matching upper bound. In particular W_(4,2)(N)=Theta(N^(3/4)), in contrast to W_(4,3)(N)=Theta(N^(2/3)).

## 7. Evidence, limits and next frontier

[Finite diagnostics](../sims/half_budget_agent37.py) independently calculate exact longest common chains for the polynomial orders and the four-digit construction, check antichain comparisons, and test the odd-clique matching lemma exhaustively for d<=6 and seeded random graphs at d=7,8,10. Local Python replay PASS: 516,285 antichain pairs; 1,410 quadratic pair chains; 90 cubic distinguished pairs; 375 cubic nondistinguished triples; 12 four-digit pair/triple chains; 8,704 graphs of independence number at most two. Finite tests are not premises of the proofs.

The earlier Critic signed-threshold theorem and Director rank-vector proof are explicitly credited. The new ingredients are simultaneous pair matching, the four-index anchor/triple alternative, the signed quadratic antichain construction, and the distinguished cubic construction. These resolve the sharp asymptotic worst-case exponent in the stated regimes, not the general arbitrary-input optimization or all smaller local budgets. The source §6 item 3 remains open in that broader sense; no verified original-problem count increment. External novelty of the poset consequences has not been independently established. Independent reviewers should reconstruct both lower-bound coverage alternatives and the perfect-matching obstruction before promotion.
