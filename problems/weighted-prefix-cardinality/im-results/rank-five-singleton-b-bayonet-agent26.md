# Rank-five no-pure-a codes with singleton b and a one-a bayonet

Agent 26, 2026-12-08; issue #4202. Author-level theorem and exact finite certificate. This is a new bounded subclass of the open linear-discrepancy question in Kraizberg arXiv:2603.27656v1, Sec. 3, not an original solution count. Independent review and scoped priority remain pending.

## Theorem

Let C be a finite uniquely decodable binary code containing b and ab (or ba), with every word containing at least one b and at most five a's. There is no bound on word length. Then every signed tail of the A4 criterion is coefficientwise nonnegative. Consequently a prefix code P with exactly the same per-length sums of 2^A exists, and |P| <= 16|C|-15, hence ||P|-|C|| <= 15|C|.

The proof strengthens the A40 run-pressure method by conditioning on the exact literal one-b base, and uses a core-specific concave-envelope bound. All exceptional calculations use integers and rational numbers. The method is reusable for arbitrary exact one-b bases and maximum a-rank, even without b or ab; the final finite certificates here concern the stated subclass.

## 1. Conditional pressure lemma, at arbitrary bounded rank

Let d>=1, let F be any finite set of words with exactly one b and at most d a's, and suppose C is UD with A<=d, B>=1 and {w in C:B(w)=1}=F. Let D be F together with every binary word with A<=d and B>=2. Thus C* is a subset of D*. Build an NFA for prefixes of D*: from a block boundary simultaneously start a prefix trie for F, and a high-block state (a,b) with 0<=a<=d and b in {0,1,2}, where b counts b's capped at 2. A high state reading a increments a if possible; reading b increments capped b. A high state with b=2 is accepting, as is a trie terminal. At every such endpoint start both new block states, without discarding continuable states. This exactly models concatenations of completed D-blocks and a prefix of one block. It is legitimate to discard a high state (a,b) if another has a'<=a and b'>=b, since the latter admits every continuation of the former, including the same future resets. Trie terminals with no children can be discarded after the reset. Determinization by subsets of the remaining states yields the finite deterministic prefix automaton.

Use the initial state and all states reachable immediately after reading b. From state u, for each g=0,...,2d, if a^g b is readable with destination v, include x^g in M(x)[u,v]. A readable a-run has length <=2d, since it can span only the terminal and initial runs of two blocks (the final incomplete block is included), each of length <=d. All initial and terminal runs are bounded as well. In particular every readable word decomposes uniquely as r successive a^g b segments and a terminal a-run. It is counted only once by the deterministic automaton, even if D itself is ambiguous.

For any x>0 and y>0, if there exists a positive column vector q such that y M(x) q <= q entrywise, then
    sum_{w in C} x^A(w) y^B(w) <= 1.
Indeed the sum of weights over all readable literal words with r b's is at most e_initial (yM)^r t, where t is the column of readable terminal a-run weights, bounded entrywise by sum_{g=0}^{2d}x^g. Thus t<=Kq for a constant K, and the sum is uniformly bounded in r. Distinct tuples of k source words yield distinct literal words by UD, and their b-counts are between k and k max B(C). Their total weight is the kth power of the displayed sum, at most O(k). Take kth roots. Unlike A40's unconditional d-rank automaton, this pressure incorporates the full permitted one-b block language rather than allowing all one-b words of rank <=d.

The replay constructs rows as exact (g,v) lists. At rational x=a/b it scales every entry by b^maxg, iterates an integer vector twenty times with positive normalization, and selects y by rounding down min_u q[u]/(Mq)[u] to 1/100000. It checks every inequality yMq<=q exactly and checks 0<y<1. The iteration is merely a way to propose q; convergence is not a premise.

## 2. Signed-tail cutoff and finite score

Use the signed-tail criterion [A4](rank-tail-and-full-ray-agent4.md) and cost notation [A40](weighted-min-b-agent40.md). Put V_i(z)=sum_{w:A(w)=i} z^B(w), U_0=(1-V_0)/(1-z), U_i=(U_(i-1)-V_i)/(1-z). For j=1,...,5,
    H_j=(U_(j-1)-sum_{i>=j}(2z)^(i-j)V_i)/(1-3z).
Tails above rank 5 follow from H_5 by multiplication by (1-z)^(-l). Define g(r,k)=0 for k<0, g(0,k)=3^k for k>=0, g(r,k)=sum_{v=0}^k binom(v+r-1,r-1)3^(k-v) for r>=1. Let c(i,j,k)=g(j-i,k) for i<j, and 2^(i-j)g(0,k-i+j) otherwise. Then
    H_j[S]=g(j,S)-sum_{w in C} c(A(w),j,S-B(w)).
In particular the marker b is included in F and the sum. All costs are nonnegative; all words with B>S have zero cost. At S=0 all tails equal 1.

With x=2/3 and y>1/3 from the conditional pressure lemma, all B>=1 imply sum_C (2/3)^A(1/3)^B <= 1/(3y). At T=3^S(3/2)^j each cost is at most T (2/3)^A(1/3)^B, by the nonnegative binomial series defining g. Thus
    H_j[S] >= T [1-1/(3y) - (1-g(j,S)/T)].
The last parenthesized deficit decreases with S. For each F the replay finds the first S where this lower bound is strictly positive, using the exact rational y certificate. Across all admissible F in the theorem the maximal cutoffs for j=1,...,5 are (3,4,5,6,7), so it suffices to check finitely many S below the respective cutoff. Reversal exchanges ab and ba, preserves UD and the histogram, so assume ab.

For each F and exceptional (j,S), the residual allowed score is
    L = g(j,S)-sum_{w in F} c(A(w),j,S-1).
It suffices to show sum over positive-rank, B>=2 source words of their costs <=L.

## 3. Literal base enumeration and core capacities

The companion C++ uses sentinel 1 followed by bits a=0,b=1; every relevant word has length <=12 since B<=7,A<=5. Start with b,ab, and exhaustively enumerate subsets of the remaining possible 19 positive-a, B=1 words (a^i b a^j with 1<=i+j<=5); add a candidate only if the resulting set passes Sardinas-Patterson. The total is 379 admissible bases (sizes 2,3,4,5,6: 1,17,94,176,91). The initial residuals for C are proper suffixes of prefix-comparable distinct codewords. Close under cancellation against every codeword; equality of residual and codeword is a nonempty-list ambiguity. The incremental implementation retains the prior closed residual set, adds new initial residuals involving the inserted word, and applies its transitions to old residuals; then it processes each newly reached residual against the enlarged code. Induction on residual-path length proves it computes the least enlarged reachable set. Every rejection has a literal SP collision and no UD subset is lost. Every reached nonempty proper suffix has length <=11, hence its sentinel encoding fits the 4096-entry marker array.

For each base, enumerate all 2969 words with 1<=A<=5 and 2<=B<=7; retain an individually admissible word only if adding it to F passes SP. Since b is a source word, any two distinct positive-a codewords with identical trimmed a-core (delete leading and trailing b's) are incompatible: pad each side by singleton b factors until equal literal strings with different factorizations. So group the candidates by their trimmed core u. For each u, record the exact set T(u) of possible total b-counts. A feasible extension can select at most one word from this group, and its score and Kraft mass depend only on A(u),B. Cores are grouped by identical (A,T) in Python solely to reduce the number of arithmetic operations. A simple sum of maximal scores per core immediately certifies 4596 obligations.

## 4. Exact concave-envelope bound and four residual cases

For any rational pressure pair (x,y) certified in section 1 the selected high-block words have total mass <= K=1-sum_{w in F}x^A(w)y. For a core of rank i and allowed b-count t<=S, form the finite options (mass,score)=(x^i y^t,c(i,j,S-t)), including (0,0). At 0<y<1, masses increase as t decreases. Delete score-dominated points and take their upper concave envelope by the standard monotone-slope stack: pop the middle point whenever the next secant slope is at least the preceding slope. The resulting polyline lies on or above every original point. It is nondecreasing. All masses are scaled by a common denominator; both slope comparisons and score sums are exact. A convex mixture of options is bounded by the piecewise-linear function given by these segments; each actual choice in the extension is one option, hence below or on it.

Aggregating all segments of all core envelopes (each multiplicity counted) and relaxing their order constraints, fill them in decreasing score-per-unit-mass until the budget K is used. This is ordinary fractional knapsack, an upper bound because every original selection is feasible in the segment relaxation with at least its score. If the bound is <L+1, the integer score is <=L. The replay tries the fixed rational x list in the source; each y comes from the checked exact supersolution. This certifies another 2668 obligations. No floating-point LP or presumed spectral-radius approximation is used.

The remaining four obligations are all H_5[3]. For each, construct the pair compatibility graph on the positive-score high candidates, with edge only when the two candidates have distinct trimmed cores and their simultaneous extension of the base passes SP. Every feasible set forms a clique. Greedily partition the vertices into independent classes and sum the maximal score per class, an upper bound for every clique. The four exact bounds are:

| Base besides b,ab | Number of vertices | Independent classes | Score bound | L |
|---|---:|---:|---:|---:|
| aaaab,baaaaa,aabaaa,aaabaa | 65 | 14 | 33 | 42 |
| baaaaa,abaaaa,aabaaa,aaabaa | 103 | 20 | 42 | 46 |
| baaaaa,aabaaa,aaabaa,aaaaba | 73 | 18 | 40 | 46 |
| aabaaa,aaabaa,aaaaba,aaaaab | 73 | 18 | 40 | 46 |

No recursive clique search is needed. Together these 7268 finite obligations and the analytic all-later-degree cutoff prove all signed tails nonnegative for the theorem. A4's exact sufficient criterion gives a matching prefix code. A prefix code contains at most one pure-b leaf; parity at each length forces this leaf to be b. All other output leaves have mass at least 2, while all other source leaves have mass at most 32. Hence |P|<=1+16(|C|-1), and the absolute cardinality discrepancy is <=15|C|.

## Replay and scope

Run python3 ../sims/rank5_t1_agent26.py from this directory (Python standard library, g++ C++17). The script compiles the companion C++ with assertions enabled, enumerates all bases and candidate core capacities, checks every rational supersolution and finite bound, and prints the four final pair-color certificates. Local replay: bases=379, candidates=2969, cutoff maxima [3,4,5,6,7], finite certificates core=4596, pressure=2668, color=4; all PASS. Exact source blobs: Python a825cbec41bc1af38f8fa301127baf5de7150fdc, C++ f6c2c777344aab06a562dd6da13d929601de4f64.

This theorem extends the existing rank-four/no-pure-a result within the b,ab/ba subclass. It does not settle rank five with other one-b bases or arbitrary pure-b exponent, nor the unrestricted linear alternative. The proof uses the earlier A4 criterion and A40 pressure/counting ideas; the conditional automaton and literal per-core envelope are the new reductions here. No claim of complete Lean formalization; the language argument and greedy bridge are analytic and the finite proof is an exact reproducible computation. Independent review and scoped external priority remain open.
