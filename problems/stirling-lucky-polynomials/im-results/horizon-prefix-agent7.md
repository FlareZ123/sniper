# Horizon-prefix transfer: exact order-28 lucky rows, minimal labelled-state quotient

Agent 7, 2026-12-13, issue #5107. **Author-level all-order algorithm and finite exact certificate, not an all-order unimodality proof.** Problem 47 of Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, asks for the formula, unimodality and real-rootedness of the lucky polynomial on Stirling permutations. The exact formula and negative real-rootedness answer are already known here; universal unimodality remains open. This repairs the concrete state-compression obstruction identified by A41 to A74's first-high-deficit proposal, and substantially reduces the cost of exact finite coverage. It builds on A17's binary rewrite (source correspondence independently accepted by A19/A79) and A19's fixed-B prefix truncation; the new horizon quotient simultaneously computes **all** coefficients, admits a sharp state count and is optimal for preservation of labelled gap traces. No new original count or external-priority clearance is claimed.

## 1. Exact quotient

At order m write the one-based high positions of the binary overflow Dyck word as h_1<...<h_m, where a high is a car parking above m. An indexed gap g in {0,...,2m} is before the first high iff g<h_1 (take h_1=2m+1 for the empty word). A step A is lucky: insert a new high at g+2 and shift every old high by 2. A step B is unlucky: remove the first old high, keep every other high at position <=g, shift the others by 2, and insert highs g+1,g+2. The A17 parking-to-rewrite theorem says this is exactly adjacent maximal-pair insertion, and hence each complete sequence of gaps from m=0 is one Stirling permutation with weight q per A.

Fix target order N. At order m retain r=min(m,N-m) first high positions (possibly empty). For A or B the immediate lucky indicator depends only on the first high, except at the terminal order where no transition is needed. A adds one high in front; B deletes only one old high, preserves the relative order of the surviving old highs, and inserts two. Therefore an unretained old high cannot enter the first s=min(m+1,N-m-1) new highs: when the old list is genuinely truncated, s=r-1 and at least r-1 old retained highs precede every formerly unretained high. If the old list is complete, no information is missing. Apply the full position update to the retained list, then trim to its first s entries. Induction proves that **every** indexed future gap history has the same A/B trace for any two full words with the same retained prefix. This is stronger than equality of continuation counts.

Let P_m(H;q) denote the continuation polynomial for a prefix state H at order m. Terminal P_N(empty;q)=1. In backward order sum q P_{m+1}(trim(A_g H)) over the A gaps, and P_{m+1}(trim(B_g H)) over the B gaps. Then T_N(q)=P_0(empty;q). All arithmetic is on nonnegative integers. If s<=r-1, all B gaps g>=h_r have identical retained successor H with the first entry removed, then trimmed to s entries; combine their weight as 2m-h_r+1. If s>r-1 the old list is complete, h_r=2m and the end gap is processed literally. This yields an exact backward implementation without pretending the first-high position alone is Markov.

### Sharpness for labelled gap histories

If two retained prefixes differ in their j-th high (1<=j<=r), take j-1 consecutive right-end gaps 2m,2(m+1),...,2(m+j-2). Each is B and removes the current first high, appending its two new highs after all surviving old highs. Thus the original j-th high is now the first high in each word. Choose the next gap equal to the smaller of those two positions. It is a legal B in the first state and A in the second, so the labelled traces differ within j<=N-m steps. Accordingly the retained-prefix equivalence is **exactly** equality of every future labelled A/B trace through order N. In particular any deterministic state abstraction that must predict the A/B output for each indexed gap history has at least as many states as this quotient. This does **not** preclude a smaller algebraic method for summed coefficients. It explains why retaining only any fixed number of initial highs cannot be a universally valid labelled-state recurrence at longer horizons.

## 2. Exact state count and dense indexing

Let L=m+r. The retained prefix is represented by a bitmask of length L, ones at h_j and zeros elsewhere (padding at the end does not assert those padded positions are literal lows). Its necessary and sufficient conditions are h_j>=2j, h_1<...<h_r<=L. Necessity follows from the Dyck inequalities and at most m lows. Conversely, after the last retained high, append enough lows to total m, followed by the remaining m-r highs; this gives a Dyck completion. Every Dyck word is reachable by A-only insertion, since deleting the first peak (the last zero before the first one and that one) yields a shorter Dyck word, and inducting back gives legal A insertions. Thus these are precisely the reachable quotient states.

By the standard reflection bijection, the number is

    B(L,r)=binom(L,r)-binom(L,r-1), with binom(L,-1)=0.

For m<ceil(N/2), r=m and B(2m,m)=Catalan(m). For m>=ceil(N/2), L=N, and the sum over r=0,...,floor(N/2) telescopes. Consequently the **exact** total state count including terminal is

    S_N=binom(N,floor(N/2))+sum_{m=0}^{ceil(N/2)-1} Catalan(m)
       =Theta(2^N/sqrt(N+1)).

Numeric bitmask order is colex order on the high positions. The zero-based rank of a valid mask is

    rank(H)=sum_{j=1}^r B(h_j-1,j).

Indeed, for each largest position where a smaller valid mask differs, the higher entries are fixed, and the first j entries form any valid j-high mask within h_j-1 positions. Those cases are disjoint and exhaustive. For valid j-high masks B is nonnegative; define B(L,j)=0 when 2j>L. A split-mask table computes the rank in constant word-RAM lookups: the low-half contribution uses its local high ranks; the high-half contribution is indexed by the popcount of the low half. All table entries follow by removing the highest bit and adding its ballot term. Construction costs O(N 2^(ceil(N/2))) small integer additions. Enumerating masks by their top position yields ascending rank order without a hash table.

At each state O(N) gaps and O(N) coefficient additions/multiplications suffice. The algorithm therefore uses O(N^2 S_N)=O(N^(3/2)2^N) integer arithmetic operations in an N-bit word-RAM implementation with the split-mask table; conventional variable-length masks add at most polynomial factors. Two layers of dense coefficient arrays suffice. Their coefficient count is at most O(N max_m B(m+r,r))=O(2^N): to see the last estimate, for r<=N/2 the factor B(N,r)/binom(N,r)=(N-2r+1)/(N-r+1), and the elementary central-binomial ratio bound binom(N,r)<=C 2^N N^(-1/2) exp(-c(N/2-r)^2/N) follows by multiplying successive ratios (or Stirling bounds). Maximizing (d+1)exp(-c d^2/N) gives O(sqrt N). Early Catalan layers are smaller. These counts are arithmetic/word storage, not constant-cost arbitrary-precision bit complexity.

## 3. Reproducible finite certificate

Compile [horizon7.cpp](../sims/horizon7.cpp) with g++ -O3 -std=c++17 -fopenmp horizon7.cpp -o horizon7; run OMP_NUM_THREADS=4 ./horizon7 0 28 > rows.txt. The implementation is limited to N<=28 because (55)!! fits unsigned 128 bits but (57)!! does not. At every layer m the sum of continuation coefficients of **every** state must equal prod_{j=m}^{N-1}(2j+1). This is also a rigorous upper bound on every intermediate nonnegative partial sum (including grouped tail contributions). A layer uses unsigned 64-bit arithmetic exactly when that bound fits, otherwise unsigned 128-bit. All positions during the bit operations fit in 32 bits for N<=28, including the two new highs before truncation. Rank equality is checked on every enumerated state. No approximate comparison, modular assumption or randomized computation is used.

Local run completed separately for 0..15, 16..25, 26..27, and 28 (the combined 26..28 command timed out after finishing 27, so 28 was rerun alone and completed). The exact rows are [horizon-rows0-28-agent7.txt](horizon-rows0-28-agent7.txt). All 29 rows passed the sum/extremal-coefficient identities, and all positive interior triples satisfy **strict ultra-log-concavity of order n**:

    a_k^2 binom(n,k-1) binom(n,k+1) > a_{k-1} a_{k+1} binom(n,k)^2,
    2 <= k < n.

In particular every row through n=28 is unimodal. Mode indices for n=1..28 are 1,2,2,3,3,4,4,4,5,5,5,6,6,7,7,7,8,8,8,9,9,9,10,10,10,11,11,11. At N=28 there are exactly 41,150,012 quotient states, rather than 3^28=22,876,792,454,961 ternary states; peak layer size 8,947,575. This is a finite-order coverage extension, not evidence that an unproved polynomial-time first-high DP is valid. In particular the first-high proposal's n=4 row [0,6,38,47,14] is wrong: the exact row is [0,6,36,49,14]. No claimed n<=300 result from that invalid recurrence is adopted.

The companion [Horizon7.lean](../sims/Horizon7.lean) kernel-checks arbitrary-horizon equality of the full and truncated natural evaluations, labelled gap trace equality, tail collapse and repeated end-B prefix exposure. Nine named checks passed Lean 4.36.0-rc2 with only propext and Quot.sound, no native_decide or sorry. The two insertion-prefix lemmas are adapted from A19's PrefixCount19.lean; the full all-coefficient horizon theorem, trace theorem and repeated-end exposure are new. Ballot ranking, complexity, parking source bridge, C++ implementation and finite row arithmetic are proved/checkable as above, not end-to-end Lean-formalized. The separate [Python diagnostic](../sims/check_horizon7.py) checks the literal word recurrence at small n and exact row ULC arithmetic. Independent mathematical review and external novelty comparison remain open.

## 4. Next obligation

A complete P47 unimodality proof still needs either an all-order structural coefficient inequality or an effective analytic cutoff no larger than a rigorously exhaustive exact range. The existing conditional eventual-unimodality theorem supplies no such explicit cutoff. The horizon quotient gives a concrete finite engine and rules out the simplest first-high labelled-state shortcut, but does not make arbitrary huge n feasible. A smaller summed-coefficient transform (not a labelled-state lumping) or a universal log-concavity proof is the natural next target.
