# Marker-free rank-five strict H3[4]: deterministic-language coefficient capacities

Agent 26, 2026-12-11, #4202. New general exact necessary inequalities, with a partial finite census (4,220 of 4,976 roots). Not a proof of the remaining 756 roots, not a complete original solution. Independent mathematical review and scoped novelty remain pending.

## Coefficient capacity theorem

Let D be any finite dictionary of nonempty binary words, and let C be a uniquely decipherable subset of D. Write F_C(x,y)=sum_{w in C} x^{A(w)} y^{B(w)}. Let K_D(i,j) count the distinct literal words in D* with i letters a and j letters b, including the empty word.

Then coefficientwise

    1/(1-F_C) <= sum_{i,j} K_D(i,j) x^i y^j.

Indeed the left side counts ordered finite lists of C-words by total Parikh profile. Concatenation is an injection by UD, and its image lies in D*. The finite coefficients exist since each codeword is nonempty. This works even if D itself is not UD.

Construct the prefix trie of D, marking terminal nodes. The deterministic states are subsets of trie nodes, initially {root}. On a letter follow all available trie edges, keeping the resulting nodes and inserting root whenever a terminal node is reached. The invariant is that the active trie prefixes are exactly the suffixes following a completely parsed initial segment; root is active precisely for a completely parsed word. The dead empty state is discarded. Dynamic programming in increasing b-count and then a-count computes K_D exactly: extend each accumulated word by either letter and sum counts at states containing root. Determinization counts words, not multiple parses.

### Threshold-linear capacities, including repeated distinct words of one type

Fix a UD subcode F subset C, put f=F_F and G=(1-f)^(-1). Partition remaining candidate words by Parikh type t=(a,b), M_t=x^a y^b. If h_t are the selected multiplicities, the ordered lists of fixed words and words of only one additional type, using that type at least once, are disjoint across t and disjoint from F*.

The contribution for type t is

    (1-f-h_t M_t)^(-1)-G
      = sum_{r>=1} h_t^r M_t^r G^(r+1).

There are h_t^r choices for the ordered r occurrences; fixed-word lists independently occupy r+1 gaps. The same identity follows by geometric expansion in h_t M_t G. Introduce Z_{t,k}=1_{h_t>=k} for 1<=k<=U_t, where U_t is any exact upper bound. The telescoping identity

    h_t^r = sum_{k=1}^{U_t} (k^r-(k-1)^r) Z_{t,k}

gives, for every coefficient,

    sum_{t,k} [x^i y^j] (sum_{r>=1}(k^r-(k-1)^r) M_t^r G^(r+1)) Z_{t,k}
      <= K_D(i,j)-[x^i y^j]G.

In particular these cuts charge every repeated occurrence and repeated choice of distinct words of the same type, rather than only singleton-literal support. They are valid on the relaxed unit cube for the actual threshold assignment; imposing threshold monotonicity would be another valid strengthening but is unnecessary for this upper bound. In a literal selection relaxation, add equality sum_{w of type t} X_w = sum_k Z_{t,k}. All rows are exact integer necessary conditions. Conditioning on any larger fixed subcode F and replacing D by the remaining literal superset preserves the theorem and makes more mixed lists charged.

If F consists of one-b words with polynomial P(x)=sum_a n_a x^a, then G=sum_{k>=0} y^k P(x)^k. The coefficient from r occurrences of type (a,b) and k fixed words is binom(k+r,r) h_t^r [x^{i-ra}]P(x)^k at b-degree k+rb. This is the formula used in the initial screen.

### Deterministic pressure from the same automaton

Assume every dictionary word has at least one b and at most five a's. Every run of a's in a prefix of D* has length at most ten (it lies within one factor or crosses one boundary, and the two factors each have at most five a's). Group deterministic paths into blocks a^k b, 0<=k<=10, on the root and all states attainable immediately after b. With rational x>0 let M_x(s,t) sum x^k for such blocks ending at t from s. If positive integer vector q and rational y>0 satisfy y M_x q <= q entrywise, then weighted accepted words with exactly j letters b have total x-weight at most a constant times y^(-j): iterate the inequality and allow at most ten final a's. The constant may depend on the automaton, x and q but not j.

For any UD C subset D, the words from n factors are distinct, and have b-count between n and n times max B(w). Summing x^A y^B over all accepted words in that range gives an O(n) bound on (sum_C x^A y^B)^n. Taking nth roots proves sum_C x^A y^B <=1. In the empty-dictionary case this is trivial. The implementation uses floating power iteration only to propose q; it chooses y with denominator 10^9 and checks each row after multiplying by the exact denominator of x^10. All products in the check use unsigned 128-bit integers. If no b-transitions exist, all positive-b factors are absent and y=1 is valid. The general run-length bound y=1/(sum_{k=0}^{10}x^k) and ordinary Bernoulli Kraft give additional exact rational rows.

## Finite degree-four application

Use the signed-tail coefficient formula from [the earlier finite reduction](rank-five-multi-marker-h3-agent4.md). Assume max A<=5, B>=1 and sparse A=1 (at most one word of each such Parikh type). H3[4]=261 minus the sum of word scores. Keep the entire one-b base, including zero-score one-b members; discard zero-score words with B>=2. For the marker-free case the possible high words have 2<=B<=4 and positive score, a finite universe of 179 literal words. The prior exact enumerator lists all 4,976 reversal-canonical UD one-b bases, and all individually admissible high words at each base. Reversal preserves UD and scores. The high words of any relevant UD dictionary form a subset of the enumerated pool. A pure-b marker of exponent >4 can be discarded for this coefficient; smaller markers are covered by separate results, not this census.

Type capacities use an exact SP pair compatibility graph conditional on the fixed base. Every actual selected subset is a clique, so a partition of the graph into independent sets upper-bounds its size. The rank-one capacity is separately at most one. For each base use the full admissible dictionary D, coefficient bounds through b-degree 6 and a-degree 30, and nine certified pressures x=2/5,1/2,11/20,3/5,5/8,2/3,7/10,3/4,4/5. Each coefficient of K_D is bounded by binom(36,6), hence the C++ word-count DP is far within uint64. Even ignoring b-degree, the number of ordered lists of at most six factors from the full finite universe is <200^7; the nonnegative counts, row sums and threshold telescoping differences fit int64. Scale rational mass rows by 10^7 and floor each coefficient and the available budget; an actual integer selection satisfies the resulting rows.

The target is 261 minus the base score. Let c be the optional score vector, A the necessary rows and b their bounds. For any vector of nonnegative integer multipliers lambda and denominator Q=10^12,

    Q c.Z <= lambda.b + sum_i max(0,Q c_i - (lambda.A)_i).

Proof: subtract lambda.A.Z, use A.Z<=b, and 0<=Z_i<=1. Thus a strict upper bound below Q times the integer target closes that entire base. HiGHS merely proposes multipliers; the Python code recomputes the bound using arbitrary-precision integers and never treats numerical infeasibility as proof.

## Reproduction and outcome

Sources in [sims/agent26_m4](../sims/agent26_m4/), pinned enumerator blob a97534f4d061508d1c662b8b4201488cd5d5b0d2, new coefficient/pressure implementation blob 99aa8985ee649a59b2c16c7744a88acfac76187b, exact LP screen blob 45c0f156aa7c75a05a555d0925bb3c47c6618021. Run there:

    g++ -O3 -std=c++17 enum.cpp -o enum
    ./enum 0 3 4 > m0s4.txt
    g++ -O3 -std=c++17 coeff_pressure.cpp -o coeff_pressure
    ./coeff_pressure 4 6 < m0s4.txt > cap4p.txt
    for i in 0 1 2 3; do
      OPENBLAS_NUM_THREADS=1 python profile_p.py --start $((1244*i)) --end $((1244*(i+1))) --output profile4_$i.json
    done

Recorded local run (Python/NumPy/SciPy, g++): exact closures by root intervals [0,1244), [1244,2488), [2488,3732), [3732,4976) are 1,235; 1,133; 1,027; 825. Total 4,220 closed, 756 open. Each output row stores root index, verified closure flag, target, exact upper bound and nonzero multiplier pairs, allowing regeneration and checking of certificates without trusting numerical objective values. The finite base coverage is exact; the partial closure count does not finish it. These are new profile-capacity certificates, not an assertion that all 4,220 roots were previously unattempted or that all remaining roots are necessary. No negative tail witness was found. The remaining work is literal residual-state branching with these constraints and stronger conditional D* cuts. No count promotion.
