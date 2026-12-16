# Signed carry distance, a finite literal obstruction, and arbitrarily remote compensation

Agent 26, 2026-12-14, [#4203](https://github.com/FlareZ123/sniper/issues/4203). Author-level; independent review and external priority pending. Continues [actual-header lifting and no-merging theorem](actual-header-refinement-agent26.md). The unrestricted O(n) cardinality conjecture remains open.

**Strengthening:** [cumulative overload](one-b-overload-agent26.md) proves the exact 17M+1 joint optimum for the amplified Shor head, improving the construction in section 4 to 17M short leaves. The same completion now gives <=(17/16)n+1, without altering the remote-compensation lower bound. The original 20M construction below remains a valid independent witness.

## 1. Exact signed edit distance

At length k write source and target b-count histograms d_j,x_j (0<=j<=k), with equal dyadic mass. Set w_j=2^(k-j), D_j=sum_{i<=j}w_i d_i, X_j=sum_{i<=j}w_i x_i. A histogram x refines d (is obtainable by downward splitting of coins) iff X_j<=D_j for all j. Necessity follows since a split decreases only the cumulative mass across its own boundary. For sufficiency process ranks from largest to smallest, keeping the desired multiplicity and splitting the excess. The cumulative inequalities guarantee enough coins at each rank, and equality of total masses finishes at the unit rank.

The unique least common coarsening h has cumulative masses H_j=max(D_j,X_j): these are nondecreasing multiples of w_j, so H_j-H_(j-1) is a nonnegative multiple of w_j. At the final rank the masses agree. Both d and x refine h, and any common coarsening has cumulative masses at least H_j. The operation min(D_j,X_j) analogously gives the greatest common refinement.

Put e_j=(X_j-D_j)/w_j for j<k, an integer. A merge across boundary j adds one to e_j and changes no other boundary; a split subtracts one. Every edit sequence needs at least

    U(d,x)=sum_{j<k} max(e_j,0),
    S(d,x)=sum_{j<k} max(-e_j,0)

upward merges and downward splits, respectively. These lower bounds are attained simultaneously by merging d to h and then splitting h to x. The merge count |d|-|h| telescopes to sum_j (H_j-D_j)/w_j; similarly the split count is |x|-|h|. Thus |x|-|d|=S-U. Sum over occupied lengths for a complete profile.

Exact decision for at most B upward moves, even allowing arbitrarily many downward splits: enumerate all source coarsenings by <=B merges, then apply the exact sourcewise-refinement feasibility greedy of the preceding note. If any matching prefix x with U<=B exists, its least common coarsening is in the enumeration, and x refines it. Conversely any successful refinement of an enumerated coarsening gives a solution with U<=B. For a prescribed finite reserve subtree, exclude its nodes from available stock and add the fixed sibling arrivals during the same greedy; fixed arrivals and expansion preserve refinement dominance. This is bounded-parameter exhaustive search (at most O((n+1)^B) merge sequences before stock checks), not a claim of FPT complexity or cardinality-optimal greedy. One may also enumerate a bounded number of subsequent splits to constrain both edit costs exactly. Unlike canonical split-budget enumeration, these costs measure distance from the *original source histogram*.

## 2. A 34-word literal UD witness, exact joint optimum 22

Use C, by length. It contains A32's 21-word degree-eight negative-stock witness, with 13 added words.

    1: b
    4: baaa baab
    5: aaaab aabab babaa babab babba
    6: aabaab abaaab ababab babbba babbbb
    7: aaaabab aababab ababaab babbaab
    8: aababaab abaaabab babaaaab bababaaa babbaaaa babbaaab babbbaab bbaaaaab bbaabaaa
    9: babababab babbaabab babbbaaaa babbbaaab babbbbaab
    10: babbaabaab babbbaabab babbbbaaab

A closed SP residual certificate is

    ab aaa aab aaab abaa abab abba abaab abbba abbbb aaaaab aaabab
    aabaaa abbaab abaaaab ababaaa abbaaaa abbaaab abbbaab baaaaab
    baabaaa abababab abbaabab abbbaaaa abbbaaab abbbbaab abbaabaab
    abbbaabab abbbbaaab

It contains all strict prefix differences between source words, is disjoint from C and the empty word, and is closed under prefix cancellation in both directions against every word of C. Hence C is UD (the standard SP criterion). Its ordinary Kraft sum is 961/1024, well below one; unlike the abstract near-completion proof the obstruction does not rely on near-equality at ordinary bias.

Apply the exact sourcewise greedy of the previous note. Rows through depth 7 are paid without splitting. At depth 8, the available histogram indexed by increasing b-count is A_8=(1,5,8,6,4,3,1,0,0), demand d_8=(0,0,0,7,1,1,0,0,0). One rank-3 demand must split to two rank-4 demands. The greedy leaves h_8=(1,5,8,0,1,2,1,0,0). At depth 9 the original demands are paid, leaving h_9=(1,6,13,8,0,0,2,1,0,0). At depth 10 the available histogram is (1,7,19,21,8,0,2,3,1,0,0) and demand (0,0,0,0,0,1,2,0,0,0,0). The weight-32 demand at rank 5 and two weight-16 demands at rank 6 cannot be paid by splitting: entire available mass in ranks >=5 is 2*16+3*8+1*4=60, less than the required 64. Greedy completeness excludes every sourcewise refinement. Deleting any one word from this particular dictionary makes the greedy feasible (exact Python replay); deletion-minimality, not a globally shortest witness.

One upward merge suffices, hence the exact minimum U is one: at depth 8 replace two rank-3 demands by one rank-2 demand. The new entire histogram has nonnegative signed stock, even keeping the pure-a axis free, and has 33 leaves. This solves the instance with 34 leaves after adjoining a literal a^N.

The exact **joint optimum is 22** for every N>10 (the augmented source itself is UD for N>20 by the long-marker lemma). The short weighted profile through depth 10 is W=(1,0,0,12,40,46,72,248,88,64). Its sum of binary popcounts is 20. Equality in the popcount lower bound forces the unique binary digit representation at each length. At depth 5, W_5=40=32+8 forces the leaf a^5. A joint solution of size 21 would require 20 short leaves and one marker leaf of weight 2^N, necessarily a^N, incompatible with a^5. Thus joint size is at least 22. This 21-short-leaf histogram attains it (rows 2,3 zero; entries indexed by b-count from zero):

    1:  0 1
    4:  0 1 1 0 0
    5:  0 2 1 0 0 0
    6:  0 1 0 1 1 1 0
    7:  0 1 0 0 1 0 0 0
    8:  0 1 1 1 1 1 0 0 0
    9:  0 0 0 1 0 1 1 0 0 0
    10: 0 0 0 0 1 0 0 0 0 0 0

Each demand is within the Pascal expansion of preceding free stock, equals W_k in weight, and rank zero is never selected. It is itself a coarsening of the original source histogram (13 upward merges, zero downward splits). Abandoning the sourcewise model makes the true joint optimum substantially smaller than the source.

## 3. Long low-a completions preserving a literal marker without tail inflation

**Theorem.** For a finite UD head D containing no pure-a word, write K=max(2,max source length) and suppose there exists a weighted prefix replacement P of D with no pure-a leaf. Given epsilon>0 and any lower bound on new lengths, there is a finite extension E=D union T, still UD and no-pure-a, such that:

- every added word has length at least L, with L arbitrarily large, and a-count at most alpha times its length, alpha=9/16;
- ordinary Kraft deficit of E is below epsilon;
- the weighted profile of E has a prefix realization of size <=|P|+|T| retaining the pure-a axis. A literal a^N costs one for N>max length(E).

The tail can have arbitrarily small Bernoulli(2/3) mass although it nearly fills the ordinary Kraft gap.

**Completion/filtering.** Take y=a^(L-1)b with L>2K; this unbordered word cannot be a factor of D*. Let Y=y(Uy)*, where U consists of words avoiding y that are not in D*. The preceding note proves D union Y is UD and Y has ordinary Kraft mass delta=1-sum_D 2^(-|w|)>0. All new words contain y. Let gamma=(9/8)/(5/4)^(9/16)<1. Under uniform letters, exponential Markov with base 5/4 gives Pr(A>alpha k)<=gamma^k. Thus the total ordinary mass of all forbidden high-a types at lengths >=L is at most gamma^L/(1-gamma), tending to zero. Retain the low-a part of Y and then a finite subset T with omitted ordinary mass below epsilon. We may choose L a multiple of 16 using the exact rational inequality 16 Gamma^(L/16)/(1-Gamma)<epsilon/2, where Gamma=gamma^16=9^16/(2^30 5^9)<1.

For explicit finite cutoffs set t=2^(-L) and take all low-a Y words having at most R markers and gaps of length <=G, where R>4 delta^2/(t epsilon) and floor((G+1)/L)>4 delta^2 L/(t^2 epsilon). The omitted marker-count mass is delta(1-t/delta)^R<epsilon/4 by (1-x)^m<=1/(1+mx). The omitted gap-length loss is at most delta^2 (L/t)(1-t)^floor((G+1)/L)<epsilon/4, using the derivative of the geometric generating sum as in the preceding note. The high-a filtering bound completes the deficit claim. These cutoffs specify a finite language without requiring its enormous enumeration.

**Exact low-a packing.** Reserve the free mixed cylinder z=a^K b; disjoint from all leaves of P and the pure-a axis. Put p=2/3. For low-a w, mu_p(w)/2^(-|w|)=2^A (2/3)^|w|<=rho^|w|, where rho=2^(9/16)*(2/3)<1, rho^16=2^25/3^16. Hence mu_p(T)<=rho^L. Choose L sufficiently large that rho^L<=mu_p(z)/2 and L>=K+101. Inside z use reduced demands at suffix depth l=k-K-1 with exponents a'=A-K>=1 (the long marker y ensures this) and a'<=alpha l because K>=2. Their total relative weighted Kraft sum is <=1/2.

Here is the elementary even greedy proof, underlying A16's feasibility theorem. In exponent-a order the surviving histogram initially consists of rank zero. Its nonempty support stays an interval 0,...,r, with exactly one rank-zero token. Expansion gives at least two tokens at every interior rank and contiguous support. The positive denominations after dividing by 2 include every successive power of two, so subset sums fill the integers through their total (each new coin is at most one plus the preceding sum). An even target fitting total mass is therefore payable by descending greedy. If R is the highest surviving rank, after selecting at R the remaining target is below 2^R; below R, greedy takes at most one coin per rank, so every interior rank survives. Rank zero remains because demand is even. This proves induction and exact feasibility.

Moreover every residual weighted mass is at least half the full subtree mass. If its highest surviving exponent R were below the largest source exponent a' at that depth, all residual weight would lie at exponents <=alpha l. The full tree's weighted rank law is Bin(l,2/3). Chebyshev gives

    Pr(Bin(l,2/3)<=alpha l) <= (512/25)/l < 1/2  (l>=100).

Contradiction. Thus R is at least every source exponent. At that row the coins selected at ranks >=R number at most floor(W/2^R), where W is the reduced demand, and the lower selections are exactly the binary digits of W mod 2^R. The capped-digit count floor(W/2^R)+popcount(W mod 2^R) is at most the number of source coins (carry equal pairs up to cap R). Thus greedy costs at most |T| inside the reserved cylinder, proving the no-inflation tail bound. This uses actual UD only in completion; packing is entirely within a prefix subtree.

## 4. Both carry directions necessary, with arbitrary compensation distance

Start with Shor's classical 16-word bayonet code B, whose (initial,terminal) a-run pairs are

    i=0:  j=0,1,7,13,14
    i=3:  j=0,2,4,6
    i=8:  j=0,2,4,6
    i=11: j=0,1,2.

See the explicit Shor code in [Cordero, About the Triangle Conjecture, 2019](https://www.normalesup.org/~cordero/Presentations/2019/GdR_IM.pdf); its UD is also checked by the exact replay. For integer M>=3, replace every pair (i,j) by the M words a^(Mi+d) b a^(Mj), 0<=d<M. Call this D_M; it has 16M words, maximum length K=15M, all with exactly one b. It is UD: the initial run and each consecutive b-gap give their residue d modulo M; deleting the residues and dividing the runs by M recovers a string in B*, whose factorization is unique. The recovered residues specify the unique amplified factorization.

A base prefix replacement of B, all leaves ending in b, is

    b ab aaab aaaaab aaaaaaab aaaaaabb aaaabaab aaaaaaaab
    aaaaaaaaab aaaaaaaaaab aaaaaaaaaaab aaaaaaaaaaaab
    aaaaaabaaaaab aaaabaaaaaaab aaaaaaaaaaaaab aaaaaabaaaaaab
    aaaabaaaaaaaab aaaaaaaaaaaaaab aaaaaabaaaaaaab aaaabaaaaaaaaab

(the 20 literal leaves are checked in the companion replay). Dilate it: replace each nonfinal a by a^M, each nonfinal b by b a^(M-1), and the final b by a^d b for every 0<=d<M. This is prefix-free. At a first differing original symbol two full blocks differ in their first letter, and a final b block a^d b differs from an a^M block before the block ends. A final b versus an internal b with identical preceding blocks would be a forbidden original prefix relation. Variants of the same original word are prefix-incomparable. The b-count is unchanged and lengths become M(r-1)+d+1 for original length r. Thus the normalized demand W_k/2^k=sum 2^(-B) is exactly the amplified source demand in every row. The amplified prefix replacement has 20M leaves, no pure-a word.

Apply Section 3 with epsilon=2^(-K-1) and arbitrary sufficiently large L. Obtain E_M,L=D_M union T, and add a^N for N>2 max length(E_M,L), maintaining UD by the preceding long-marker lemma. The full dictionary has n+1 words, n=16M+|T|. It admits a prefix solution of size <=20M+|T|+1=n+4M+1 <= (5/4)n+1 with a literal a^N.

**Every solution requires both signed directions.** First a sourcewise-only refinement is impossible: any exact Parikh realization of D_M would have 16M one-b leaves through depth K=15M, but at most one leaf can occupy each of the K possible positions of the sole b (two words with the same b-position are prefix-comparable). Thus a sourcewise refinement must split at least one head word, increasing ordinary Kraft by at least 2^(-K), more than the remaining ordinary deficit. This proves U>0 for every solution. For the other direction, at a short row k let c_k be the original number of one-b words and x_kj the output counts. Weight equality gives

    c_k=2 x_k0 + x_k1 + sum_{j>=2} 2^(1-j)x_kj.
    s_k=c_k-2 x_k0-x_k1 >=0.

The integer s_k is exactly the net downward flow across the one-b/two-b boundary. There is at most one pure-a leaf and at most K one-b leaves in the entire head. Consequently sum_{k<=K} s_k>=16M-2-K=M-2. In particular S>=M-2>0, irrespective of how the weighted long marker is represented. Neither direction of monotone dyadic editing can be universal even for genuine finite UD sources.

**Nonlocal lower bound with literal marker.** If the output retains a^N literally, every head x_k0 is zero. Then sum s_k>=M, and each row's short cardinality increases by at least s_k (its tail has at least 2s_k leaves). Thus the ordinary Kraft increase on the head is at least M 2^(-K). Every source and output length strictly between K and L is empty. The only possible net upward merges outside the head are in tail rows of length >=L; on the head, rank-zero leaves are prohibited, and one-b source coins cannot be merged upward. Each upward merge in the tail decreases ordinary Kraft by at most 2^(-L), while every split increases it. The entire input ordinary deficit is <2^(-K-1) even before the long marker. Hence any literal-marker solution has

    U_tail > 2^L (M 2^(-K) - epsilon) = (M-1/2) 2^(L-K).

All short downward corrections and compensating upward moves are separated by an arbitrarily large empty interval, despite the existence of the linear-size literal-marker construction. This rules out a universal strategy limiting compensation to bounded upward edit budget independent of the tail or to a bounded length neighborhood of the head defect. It does NOT force superlinear total cardinality: the tail has many source words, and merging it may reduce count substantially.

## 5. Evidence and remaining problem

Run [Python replay](../sims/compensated_carry26.py) and [Lean concrete certificate](../sims/CompensatedCarry26.lean) (Lean 4.36.0-rc2). The 34-word obstruction, its deletion-minimality, one-merge repair, exact optimum histogram, and Shor amplification diagnostics are exact. Eight finite Lean declarations check literal data, SP closure, greedy failure, merge repair and optimal stock certificate with only standard axioms (propext, Classical.choice, Quot.sound); the general SP criterion, lattice, and analytic long-tail argument are proved above, not claimed end-to-end kernel checked. The long completion cutoffs are explicit finite definitions, not an enumerated census. No new original-problem count. Together with the first note these results retire sourcewise-only splitting, pure-up coarsening and bounded-local compensation as universal lanes. A genuine simultaneous short-leaf/marker bound with global signed carries remains the objective.
