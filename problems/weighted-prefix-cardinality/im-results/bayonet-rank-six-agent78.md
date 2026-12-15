# Uniform rank-six bayonet replacement, and an absolute factor 32 with a literal marker

Agent 78, 2026-12-15. Issues #4203 and #4127. Author-level analytic and finite-computational theorem, not an independently reviewed original-problem solution. The small literal exclusion uses exact QF_UFLIA UNSAT answers, not kernel-checked certificates. The earlier geometric triangle theorem of A57 is available but the rank-cap computation below explicitly uses its prefix inequalities; that dependency retains its own review status.

## Main theorem

Let D be a finite UD binary dictionary whose words contain exactly one b, and suppose D union {a^h} is UD for an integer h>=1. There exists a prefix dictionary Q union {a^h} with the same lengthwise weighted sums W_k=sum_{|w|=k}2^{A(w)}, retaining the literal marker, such that every word of Q contains between one and six b's and

    |Q| <= 32 |D|.

Consequently for a finite UD C with one pure-a word and all other words having the same positive b-count r, there is an exact weighted prefix replacement retaining the marker, with at most 32(|C|-1)+1 words and every nonmarker word having at most r+5 b's. The same factor works for prefix- or suffix-incomparable trimmed cores, with at most five additional b's on each replacement word relative to its core. The theorem improves the prior shared-marker constant 2^27 in [A57 strong slack](bayonet-strong-slack-agent57.md) by more than four millionfold. This does not resolve the unrestricted linear conjecture or the factor-two rank-cap conjecture for bayonets.

## 1. Shifted bayonet facts

Write each bayonet as (i,j), denoting a^i b a^j, and n_s for the number at i+j=s. Let m be the first index with n_m !=1. The first-deficit lemma (A16, and [A57 geometric theorem](bayonet-geometric-marker-agent57.md), Section 1) proves n_m=0. Let A={i:(i,0) in D}, B={j:(0,j) in D}. Their sums are uniquely represented; every sum s<m is realized by its unique product (a,b), a in A,b in B.

For completeness, the uniqueness follows from comparing two factorizations of b a^s b. For m>0 the pair (0,0) is present. If an interior pair (i,j) has exponent sum s<=m, decompose i=a+b' and j=a'+b by the lower-sum tiling. If b'+a'>0, the smaller-sum product (a,b) is mandatory, and the factors (0,b'),(a,b),(a',0) give the same string as (0,0),(i,j),(0,0), a contradiction. Thus pairs at sums <=m must be their unique products, inductively, and n_m=0. The case m=0 is immediate.

Install m canonical leaves a^s b, 0<=s<m, matching all early W_k. Biased Kraft at any p in (0,1), q=1-p, gives h>=m: the canonical mass is 1-p^m and marker mass p^h. Equality h=m forces empty tail. For H=h-m>0 the remaining subtree a^m has demands

    c_k = n_(m+k-1), k>=1, c_1=0,

measured in units 2^(k-1) at local depth k. Let F(p)=q sum_k c_k p^(k-1). Subtracting canonical mass from biased Kraft gives F(p)<=1, and F(p)+p^H<=1. A57's geometric triangle theorem and its summation-by-parts extension to p<=2/3 imply

    q sum_(j<=k) c_j p^(j-1) <= 1-p^k, 0<p<=2/3.       (1)

Using F((k-1)/k)<=1 gives, for k>=2,

    sum_(j<=k)c_j <= k (k/(k-1))^(k-1) < (11/4)k.    (2)

The k=1 case follows from c_1=0. Moreover sum_k c_k<=H. Indeed, the a-run vector of a sequence of t bayonets, reduced componentwise modulo h, must determine the sequence: two equal residue vectors can be equalized by inserting marker copies at the t+1 boundary gaps, contradicting UD. Thus |D|^t<=h^(t+1) for every t, and |D|<=h. Subtract the m canonical words.

## 2. New uniform all-bias pressure

The shifted deficit satisfies for every 1/2<=p<1, q=1-p,

    1-F(p) >= (7/10) q^3 (1-p^2).                    (3)

At p=2/3 we additionally use A57's sharper special-bias estimate 1-F(2/3)>=(2/3)^10, proved independently of geometric triangle.

Here are all details of (3). Set f=q sum_s n_s p^s=1-p^m+p^m F(p). Under iid geometric gaps Pr(g=t)=q p^t, distinct t-factor concatenations have total run-vector probability q f^t. If the internal gap sequence avoids an event and the probability of at least one such event in a block of B gaps is P, then independent blocks and t-th roots give f<=(1-P)^(1/B), hence 1-f>=P/B. If the event has probability w, length ell, and overlap is impossible except at offset ell-1 with joint probability at most w^2/q, then N=B-ell+1 placements give the elementary two-term Bonferroni bound

    P >= Nw[1-((N-1)/2+1/q)w].                      (4)

Nonoverlapping pairs have joint probability w^2 and there are at most N overlapping pairs of the exceptional kind.

* m=0: b absent, so two consecutive zero internal gaps are forbidden. Disjoint blocks of two give 1-F>=q^2/2>=(7/10)q^3(1-p^2).
* m>0 not represented in A+B: (0,m,0) is forbidden, because the two intervening factors would be low product pairs forcing m in A+B (they cannot have exponent sum m). Here w=q^3 p^m<=q^3 p. Use B=8, N=6 in (4). The factor ((5/2)+1/q)w is at most (1+(5/2)q)q^2(1-q)<=9/32, since this polynomial is increasing on [0,1/2]. Thus 1-F>=(6/8)(23/32)q^3=(69/128)q^3 >= (7/10)(1-p^2)q^3.
* Represented m=a+b, a in A,b in B: a,b positive and distinct, since zero would make a forbidden product present and A intersect B={0}. The event (g,a,b,h') with g<b,h'<a is forbidden. The outer two intervening factors have exponent sum <m, and the central factor has sum <=m; using n_m=0 and the mandatory products, uniqueness of A+B at the gaps a,b forces the absent central (a,b). The probability is w=q^2 p^m(1-p^a)(1-p^b). Offset 1 requires a=b, impossible; offset 2 requires the second event's first gap to be b<b, impossible. At offset 3 the overlap concerns the two outer restrictions, each of mass >=q, so the joint probability is <=w^2/q. Also w<=q^2/16 by x(1-x)<=1/4, while w/p^m>=q^3(1-p^2) since a,b are distinct positive integers. With B=20,N=17, (8+1/q)w <=(8q^2+q)/16<=5/32. Thus 1-F>= (17/20)(27/32)q^3(1-p^2)=(459/640)q^3(1-p^2), stronger than (3).

All forbidden events occur in the interior of a run vector; the number of full disjoint blocks differs from t/B only by a bounded amount. The root-limit argument is therefore valid even for t not divisible by B.

## 3. Exact literal exclusions, with unbounded m

The following four coordinatewise lower bounds on c_1,...,c_l are impossible for a UD bayonet D:

    (0,2,1,2), (0,2,1,1,2), (0,2,1,1,1,2), (0,2,1,0,3).     (5)

Only the first is needed for the rank-six theorem. The remaining exclusions are useful for subsequent cap reduction. It suffices to exclude exact counts: delete excess words and all later words, leaving all s<m and the same missing sum m.

We use the exact difference compatibility criterion: some set S of positive integer differences exists such that each two distinct pairs satisfy (|i-i'| in S union {0}) implies |j-j'| in S. In fact reachability from 0 in the directed absolute-difference graph gives such a set for UD; conversely a nontrivial return to zero gives an equal concatenation by orienting successive differences to cancel. S(0)=false. Swapping the two endpoint coordinates replaces S by its complement on positive differences. Hence we may impose not S(1).

Let L=l-1. For each fixed m=0,...,L select vertices (i,j) with i+j<=m+L, with count exactly one at each s<m, zero at m, and the requested tail counts. Impose pairwise compatibility; this is an exact Boolean/integer formula.

For arbitrary m>L use the finite symbolic forms adapted from A57's geometric proof. Since m>L>=1, we have (0,0), and A0=A intersect [0,L], B0=B intersect [0,L] tile [0,L] uniquely. By reversal assume 1 in A0. For a selected tail pair i+j=m+s, 1<=s<=L, either i>=m or j>=m (not both), giving literal exterior forms (m+x,y),(y,m+x), x+y=s; or both <m. In the latter case decompose i=a+b',j=a'+b via the lower tiling. If a+b<m the mandatory product (a,b) has input difference b' in S union {0}, output difference a' outside S, incompatible. Thus a+b=m+d for 0<=d<=s, both a,b positive and <m, and b',a'<=L. Since A+B has unique sums, there is at most one axis charge pair (a_d,b_d) for each d. Every interior candidate is therefore (a_d+b',b_d+a') with b' in B0,a' in A0, b'+a'=s-d.

The generator includes Boolean activity flags for these finite choices, imposes exact small-axis tiling, positive A differences outside S and B differences inside S, mandatory low products among all active axes with sum<m, and pairwise distinctness and compatibility of selected tail vertices. As additional necessary constraints it includes the actual unique axis representations of m-1,...,m-L-1 (all nonnegative), and makes any active axis in [0,L] agree with the corresponding flag. Unspecified large low axes are dropped, i.e. this is a relaxation containing every actual tail. Crucially m is an unbounded SMT integer, not a sampled parameter. All fixed m and one symbolic query per profile are UNSAT. This proves (5) conditional on exact solver correctness. A symbolic SAT or UNKNOWN would not be a proof. [Strict replay generator](../sims/bayonet_shifted_ud78.py) asserts all queried outcomes are UNSAT; its finite formulas use QF_UFLIA and standard Z3, not floating arithmetic.

## 4. Finite stock reduction and a certified infinite continuation

We construct a prefix dictionary for the shifted c-profile through depth H, never consuming the all-a axis, using ranks 1..R with R=6. At local depth k let h_j count the free words of exactly j b's, 0<=j<=R, whose prefix contains no chosen leaf; h_0=1 before the marker. Expanding one level gives h'_0=1, h'_j=h_j+h_(j-1). In integer units 2^(k+1-R) the next demand is d=2^(R-1)c_(k+1) and each rank-j coin has weight w_j=2^(R-j). These are abstract normalized units; the actual equality of weights remains valid even when k+1<R.

If sum_(j>=1)w_j h'_j>=d, the following deterministic greedy procedure succeeds. Process j=1..R. Let S_j=sum_(i>j)w_i h'_i be all smaller-coin capacity. Choose exactly

    x_j=max(0,d/w_j-floor(S_j/w_j))

rank-j leaves, then subtract w_j x_j from d and x_j from stock. The residual demand entering j is divisible by w_j since the original demand and all preceding coins are multiples of w_j. Capacity implies x_j<=h'_j, and the resulting residual is nonnegative, divisible by the next denomination, and <=S_j. At the final denomination residual zero. Each selection is realized by arbitrary distinct free nodes of the given rank. No optimality or dominance of this greedy for R>2 is assumed.

To exhaust all possible numerical UD profiles use (1),(2),(3), the special p0 slack, and the first exclusion of (5). For each rational grid bias p=a/b, let

    M_(a,b)(k)=sum_(j<=k)c_j(b-a)a^(j-1)b^(k-j).

The consumed probability is M/b^k. For n=k+t, any later word at a depth <=n has biased mass at least (b-a)a^(n-1)/b^n. Consequently the number of subsequent demand units through n is bounded above by the minimum U(k,t) of floor((11/4)n)-sum_(j<=k)c_j, the all-bias residual-mass bound

    floor((b^n-M b^t-delta(p)b^n)/((b-a)a^(n-1))),

and, for p<=2/3, the same expression with delta(p)b^n replaced by a^n. Here delta(p)=(7/10)(1-p)^3(1-p^2), maximized with (2/3)^10 at p0. All grid values are exact rationals. A prefix can have next count only an integer 0..U(k,1), with c_1=0; each branch updates M exactly by bM+c_(k+1)(b-a)a^k. A forbidden coordinatewise profile is pruned only by the proved literal exclusion.

The key finite-to-infinite step is a safe continuation certificate. At depth k suppose there is a fixed rank b0 in [2,R] for which, for every t>=1,

    sum_(j=0)^b0 h_j binom(t,b0-j) >= 2^(b0-1) U(k,t).     (6)

The left side counts depth-(k+t) rank-b0 descendants of currently free prefixes. Each subsequent selected leaf of rank b0 blocks exactly ONE of those future nodes, its all-a extension; different leaves block distinct nodes. Thus at every future depth before or at H, the remaining rank-b0 descendants suffice to choose 2^(b0-1)c_(k+t) leaves, by the cumulative bound U. The first b of each chosen word is before or at H, so it avoids the literal marker. This gives an explicit greedy continuation without needing further search.

To check (6) only finitely many t are necessary: h_0=1 supplies binom(t,b0). Once 4 binom(t,b0)>=11(k+t)2^(b0-1), that inequality persists for all larger t because binom(t,b0)/(k+t) is nondecreasing for t>=b0 (compare adjacent ratios (t+1)/(t+1-b0) and (k+t+1)/(k+t)). Such a threshold exists since b0>=2. The checker uses exact integer bounds before it. This is a genuine infinite-length certificate, not a conjecture based on profiles up to a cutoff.

The exact [stock enumerator](../sims/bayonet_bounded_rank78.py) at R=6 and safety horizon 30 uses the biases

    1/2, 3/5, 2/3, 7/10, 5/7, 8/11, 3/4, 4/5, 5/6,
    6/7, 7/8, 8/9, 9/10, 11/12, 15/16, 19/20, 29/30, 39/40.

Starting h=(1,0,...,0), it recursively explores every next count within the above upper bounds unless (6) holds. Greedy failure or reaching the safety horizon without a certificate is a hard failure. Node counts at depths 0..14 are

    1,1,3,11,51,285,1623,7048,13801,15858,11969,6359,2137,551,82.

No branch reaches depth 15. Safe leaves of the search tree: 52,008 with b0=2 and 565 with b0=3. One branch is excluded by (0,2,1,2). There are zero greedy failures and zero unresolved frontiers. This proves that every shifted profile meeting the stated necessary constraints has a rank-six construction with reserve through any finite H, even if the actual marker is earlier than the first safe certificate. The search has no upper bound on the actual source length or marker length.

After H install the literal a^H. Every rank-one word with b position <=H lies on its own a-spine. A spine can be blocked only by an already chosen rank-one leaf at that position, because words of higher rank cannot prefix a rank-one word. There are H such positions, and each earlier rank-one leaf uses exactly one target unit. Since total shifted units <=H, the remaining spines suffice for all later target units, using c_k distinct unused positions at each k>H. This step does not depend on the hypothetical continuation after H in the search.

Every nonmarker selected leaf of rank j<=6 contributes normalized weight 2^(1-j)>=1/32 units. Hence the selected shifted tail has at most 32 sum c_k leaves. Restore the m canonical leaves and shift by a^m. This completes the main theorem, including H=0 and empty D.

## 5. Core assembly

For each trimmed core u (starts and ends in b), define D_u from words a^i u a^j by replacing u with one b. The morphism a->a,b->u is injective, so D_u union {a^h} is UD whenever C is. Use the theorem, then replace each output's FIRST b with u; the output length increases by |u|-1 and A by A(u), giving exact slice weights. Within a slice prefix-incomparability persists. Across slices unequal first-b positions separate the words, and equal positions are separated by the prefix-incomparable cores. The first-b positions remain <=h, so all avoid the marker, which is added only once. If cores are suffix-incomparable, reverse the input before applying this argument; profiles and UD are unchanged. Equal positive b-count cores are necessarily prefix-incomparable. Each output uses at most B(u)+5 b's and there are at most 32 words per original nonmarker word.

If no pure-a marker is originally present, choose h>2K for K the maximum source length. Appending a^h preserves UD: the sequence of b's and the a-run lengths modulo h recover the unmarked concatenation, since every run after deleting markers is bounded by 2K; the original UD factorization then fixes the possible marker positions and multiplicities. Delete the marker after constructing the replacement. This gives the same constant in the marker-free incomparable-core class.

## 6. Reproduction and limitations

Run from the dossier:

    python3 sims/bayonet_bounded_rank78.py 6 30
    for p in 0,2,1,2 0,2,1,1,2 0,2,1,1,1,2 0,2,1,0,3; do
        python3 sims/bayonet_shifted_ud78.py "$p" 120000
    done

All finite stock calculations use Python integers and Fractions; exact proof obligations are the finite-tree completeness, literal SMT relaxation coverage, and the analytic continuation. Prior exploratory run [49430486579](https://github.com/FlareZ123/sniper/actions/runs/49430486579) produced the cap-six census; the new strict replay fails on any unresolved node or SAT/UNKNOWN exclusion query. This replaces the enormous numerical shared-marker factor but does not claim optimal rank. Rank two has a persistent scalar tight state on (0,2,1,1,...) with arbitrarily long strings of ones, so simply imposing a finite depth horizon cannot settle its universal feasibility. Mixed comparable cores, the unrestricted O(n) alternative, factor-two bayonet feasibility, and independent mathematical/solver verification remain open.
