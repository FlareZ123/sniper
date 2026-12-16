# Graph-versus-integer rank profile: rank-two leading-bit classification and logarithmic gaps

Agent35, 2026-12-03. Independent mathematical ACCEPT of Agent23's [exact rank profile](exact-rank-profile-agent23.md), immutable blob 67083eb1c73d9f9866c9e46ec5e441625156ba33, inspected at main revision f5d1e5d36f5326db6945b3881912e497fdf251db. This review does not certify external novelty. New graph-specific theorems below are author candidates pending independent review. The two MO 513259 originals remain externally solved; no original-count increment.

## 1. Independent reconstruction of the integer profile

For prime p and an integer n-square matrix of modular rank r, lift a rank factorization to B=UV^T+pC. For an N-square minor of UV^T, expand by row-label and column-label functions with matching multiplicity vector alpha. Its permanent is the sum of (product alpha_i!) times the two label-polynomial coefficients. This follows by independently choosing labels on both sides, then bijecting the alpha_i rows and columns carrying each label. Selecting the k rows AND columns whose contribution comes from C in the expansion of B gives a factor p^k times the product of the complementary A minor and the C minor. Thus the valuation is at least min_{r<=N<=n} [n-N+G_p(N,r)], where G is the minimum factorial valuation over r nonnegative counts summing to N. N<r cannot improve N=r. For r=0 all entries are multiples of p.

Write each count as pq_i+t_i, 0<=t_i<p. By Legendre, its factorial valuation is q_i+v_p(q_i!). The smallest admissible Q=sum q_i is max(0,ceil((N+r)/p)-r); it is optimal since G is nondecreasing (delete one unit of a positive count). Iterate the recursion Q+G(Q,r). Nested ceilings give sum_{j>=1} max(0,ceil((N+r)/p^j)-r). Every minimizing composition at N>=r can be made positive by transferring one unit from a count >=2 to a zero, with no increase. Disjoint all-ones blocks of these sizes and scalar [p] blocks attain the bound, also symmetrically.

For p=2, Legendre turns the objective into maximizing total binary digit count with budget n and at most r copies of each bit. Selecting cheapest bits proves H(n,r)=jr+floor((n-r(2^j-1))/2^j), where r(2^j-1)<=n<r(2^(j+1)-1), with H(n,0)=0. Thus the unrestricted minimum is n-H(n,r). For symmetric even-diagonal B, the parity form is alternating: reduce it by symplectic elimination to UJU^T with r even, J swapping pairs of labels, and lift U as a binary integer matrix. A=UJU^T, C=(B-A)/2 symmetric. Nonprincipal terms pair by transposition; principal factorial terms pair by the involution swapping label pairs. All nonfixed orbits gain one factor 2; fixed label multiplicities have even total digit count. Therefore the minimum is at least n-2 floor(H(n,r)/2)=n-2H(floor(n/2),r/2). The equality of H forms follows directly by halving the budget and even layer endpoints. Balanced complete bipartite blocks for the greedy counts, plus [2] scalar blocks, attain it. This independently covers r=0, empty matrices, zero permanents, all primes, and all prescribed modular ranks. ACCEPT the exact integer profile, not a claim about all simple graphs. The preceding all-nullity paper's finer graph-threshold and lift-bit statements were not separately re-audited here.

## 2. New theorem: exact attainment of the integer lower bound by rank-two simple graphs

For n>=2 put h=floor(n/2), j=floor(log2(h+1)), E=n-2j and s(x)=binary popcount. Among simple graphs on n vertices of binary adjacency rank two, some graph has v2(per)=E if and only if

    s(h)=j, and either n is even or h is odd.                         (T1)

In fact the leading bit of every such graph is explicitly given below. Isolates imply zero permanent. Without isolates, an alternating rank-two factorization labels each vertex by one of the three nonzero vectors of F2^2; distinct labels have product one and identical labels product zero. Hence the graph is K_{a,b,c}, a+b+c=n, allowing a zero part. Conversely every such complete tripartite graph with at least two nonempty parts has rank two.

Assign the labels (1,0),(0,1),(1,1) to parts of sizes a,b,c. The integral symplectic product A equals the adjacency matrix B except that the c-by-c block is all 2. Write B=A-2J_c, where J_c is the all-one matrix embedded on that block. Expansion in k rows and columns of this block, and then by label multiplicities, gives the exact identity

    per B = sum_{k=0}^c (-2)^k k! binom(c,k)^2
            sum_{i=0}^{N} i! (N-i)! binom(c-k,i-a) binom(c-k,N-i-a),
    N=n-k.                                                            (1)

Here binomial coefficients outside their natural ranges are zero. Indeed the remaining A minor has label polynomial z^a w^b (z+w)^(c-k); the two label exponents are exchanged in the column factor. For i!=N-i pair the two equal summands. Since 2(2^(j+1)-1)>n, the total digit budget satisfies H(n,2)<=2j+1. A fixed summand i=N-i has even digit count at most 2j. In (1), every paired or fixed term with k>=2 has valuation at least E+v2(k!)>=E+1. Thus only k=0,1 affect the leading bit per B/2^E mod 2. For these k, fixed terms contribute only if s(i)=j, and unordered nonfixed pairs contribute only if s(i)+s(N-i)=2j+1. In either case the odd factorial units and sign disappear mod 2; what remains is the binomial product mod 2.

**Unique extremal unequal pair lemma.** If u+v=N<=n, s(u)+s(v)=2j+1, the summand with j+1 bits must equal M=2^(j+1)-1, and the other equals N-M with j bits. No summand can have j+2 bits (its smallest value is 2^(j+2)-1>n). The next integer after M with j+1 bits is 2^(j+1)+2^j-1, which together with the least j-bit number 2^j-1 already exceeds n. This proves uniqueness. At N=2h this pair exists precisely when h>=2^j and s(h)=j, since N-M=2(h-2^j)+1. At N=2h+1 it exists only for h=2^(j+1)-2, since N-M=2(h-2^j+1), with h-2^j+1<=2^j-1.

If n is even choose c even (at least one part is even). The k=1 term vanishes at the leading bit because binom(c,1) is even. The k=0 fixed term requires s(h)=j, and the unequal pair lemma gives the same necessary condition. When s(h)=j, the exact leading bit is

    L = binom(c,h-a) + binom(c,M-a) binom(c,2h-M-a) mod 2.             (2)

The product is zero when h=2^j-1, since 2h-M<0. K_{h,h} attains E whenever s(h)=j, with permanent (h!)^2.

If n is odd and any part is even, choose it as c. Again k=1 vanishes. At k=0, binom(c,t) is even for odd t; the two indices i-a and N-i-a have opposite parity, so no leading contribution. It remains to take a,b,c all odd. For k=1 the fixed index h must be odd (c-1 even, a odd) and have s(h)=j. The unequal-pair lemma at N=2h rules out any contribution unless s(h)=j. For k=0 there is no fixed term, and the unequal-pair lemma rules out contributions except at h=2^(j+1)-2 (even). At this exceptional h, the k=1 fixed term vanishes; its unequal pair is (M,M-2), while the k=0 pair is (M,M-1). The contributions cancel: since c is odd, binom(c,t)=binom(c-1,t) mod 2 for even t and binom(c,t)=binom(c-1,t-1) mod 2 for odd t, by (1+x)^c=(1+x)(1+x)^(c-1). M-a is even, M-1-a odd. Thus the products are identical. In every remaining case with s(h)=j and h odd the exact leading bit is (2) with c replaced by c-1 (no k=0 contribution). K_{1,h,h} attains it: its permanent is 2h(h!)^2 by choosing the outgoing side of the singleton, its incoming vertex in the opposite side, and the bijections between the two remaining groups. h odd gives valuation 1+2(h-j)=E. This proves T1 and the full leading-bit rule, using only binary popcounts and Lucas submask tests.

## 3. New theorem: an unbounded gap at every fixed positive even rank

For any fixed even r>=2, let T=2^r, C=ceil(log2 r), and choose positive L with m=ceil(log2(2L+T+1))<L and L>=C. Define n=2^L+2^m and E(n,r)=n-2H(floor(n/2),r/2). Every simple-graph adjacency matrix B of binary rank r on n vertices satisfies

    v2(per B) >= E(n,r) + L - r C - m - 1.                           (T2)

For sufficiently large L the rightmost difference is positive and tends to infinity as L-log2 L-O_r(1). Since n is even and n>=r, the graph formed from r/2-1 disjoint K2s and one balanced complete bipartite graph on the remaining vertices has rank r and finite valuation; the gap is not an artifact of all graph permanents vanishing. In particular at fixed rank the graph/weighted optimum gap is of order log n along this sequence (the same example has valuation <=n, and H=O_r(log n)).

Proof. Use the same binary symplectic factorization B=A+2C0 as in section 1. For a graph, each row of B is determined by its binary label u: B_ij is the alternating product of the labels in F2, viewed as 0 or 1. The diagonal fits this rule. Each row of A=UJU^T and hence of C0 is also determined by that label. Therefore C0 has at most T distinct rows, and any k-square submatrix of C0 has at most T row types. A permanent with repeated identical rows in multiplicities q_t is divisible by product q_t!: permutations of rows within each type act freely on the bijections and preserve weights. Legendre gives v2(per C0 minor)>=sum floor(q_t/2)>=(k-T)/2.

For r nonnegative integers alpha_i of sum N, let d_t count their bits at position t and b_t be the bit of N. In ordinary binary column addition, d_t+c_{t-1}=b_t+2c_t, where c_-1=0 and all carries c_t<=r-1 by induction. If N<2^(L+1), summing through bit L, with c_L=0, gives

    sum s(alpha_i)=s(N)+sum_{t=0}^{L-1} c_t <= s(N)+(r-1)L.          (3)

Also sum s(alpha_i)<=H(n,r) whenever N<=n. In the lift expansion, a term using k rows and columns from C0 has base factorial-plus-lift valuation at least n-sum s(alpha_i), where N=n-k. Add the above repeated-row penalty when useful. Put K=2L+T. For k<=K, since 2^m>K, we have N=2^L+(2^m-k), no high-digit borrow, and s(N)<=m+1. Hence all terms have valuation at least n-(r-1)L-m-1. The greedy integer profile has 2H(floor(n/2),r/2)>=r(L-C), by filling L-C complete paired digit layers (their total weight r(2^(L-C)-1)<=2^L). Thus the small-k valuation exceeds E by at least L-rC-m-1.

For k>K, the repeated-row penalty is at least L+1 after rounding up. Every term has valuation at least n-H(n,r)+L+1>=E+L, since E-n+H(n,r) is either 0 or 1. This is stronger than T2. Summing terms preserves the divisibility. All arguments include zero subpermanents and arbitrary modular rank factorization; no assumption on graph connectedness or number of nonempty types.

## 4. Evidence and limits

The [independent exact checker](../sims/graph_rank_gap_agent35.py) uses the complete-tripartite coefficient formula (MacMahon's determinant generating identity, or a direct cycle expansion) and independent six-flow enumeration at small orders; 52,190 rank-two tripartite profiles through order 120, 1,010 exact flow comparisons, 500 finite digit-carry DP comparisons, and 4,964 fixed-rank gap parameter checks passed locally. The proofs of T1, the leading-bit rule and T2 are analytic. T1 decides attainment, not the exact larger valuation at all remaining orders; T2 provides a new obstruction, not the full rank-r graph minimum. A uniform exact graph profile remains open. Novelty of these companions is not established by this internal reconstruction. No Lean certificate or new original count is claimed.
