# Marker-free rank-five strict H3[4]: deterministic-language coefficient capacities

Agent 26, 2026-12-11, #4202. Exact threshold-linear and mixed-type capacity inequalities extending the earlier deterministic-language pressure and convex capacity approach, with a partial finite census (4,963 of 4,976 roots), including the first-return and periodic-gap cuts below. Not a proof of the remaining 13 roots, not a complete original solution. Independent mathematical review and scoped novelty remain pending.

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

Recorded local run (Python/NumPy/SciPy, g++): exact closures by root intervals [0,1244), [1244,2488), [2488,3732), [3732,4976) are 1,235; 1,133; 1,027; 825. Total 4,220 closed, 756 open. Each output row stores root index, verified closure flag, target, exact upper bound and nonzero multiplier pairs, allowing regeneration and checking of certificates without trusting numerical objective values. The finite base coverage is exact; the partial closure count does not finish it. These are new profile-capacity certificates, not an assertion that all 4,220 roots were previously unattempted or that all remaining roots are necessary. No negative tail witness was found. The second-stage literal residual-state search below closes 654 of these 756 roots. No count promotion.

## Adaptive literal residual-state census

The second stage uses the finite SP residual state universe of all nonempty suffixes, with an explicit positive set Y of required reachable residuals and negative set N of forbidden residuals. Every feasible C has an actual reachable set; split on membership of one residual, or inclusion of one candidate word. Forward propagation of reachable states under selected factors and backward propagation from forbidden states are necessary. Pair compatibility is recomputed subject to Y,N; an incompatibility independent set contains at most one selected word. Every leaf closure is by an exact integer upper bound, a literal reachability conflict, or a cardinality bound. A floating LP proposes a dual multiplier and a branching heuristic only. The exact integer dual slack also bounds the loss from forcing a variable against the maximizing sign of its reduced coefficient, so conditional fixing is sound.

The D* coefficient counts and rational pressure rows are recomputed when the fixed set increases or the remaining dictionary substantially shrinks. For each Parikh type, threshold variables are monotone and their sum equals the number of literal selected words of that type. Thus the exact pure-type repeated-word capacities above apply conditionally to every node. In addition, the literal singleton-support rows count disjoint factorizations with only fixed words and a single distinct optional word, including arbitrarily many repetitions within the finite degree box.

### Mixed threshold omission inequality

Let P(h) be any one coefficient of the factor-list star for the fixed set and optional multiplicity vector h. It is a polynomial with nonnegative integer coefficients. Let u be an integer reference vector in the multiplicity box; suppose P(u)>K, where K is the corresponding deterministic-language capacity. Put d=P(u)-K>0. For a type t and threshold k<=u_t, define Delta(t,k) as P with all other counts fixed at u, evaluated at h_t=k minus its value at h_t=k-1. For a valid assignment h, monotonicity gives P(min(u,h))<=P(h)<=K. Decrease coordinates from u to min(u,h) in any order. Each actual marginal loss is at most the corresponding Delta(t,k), because the polynomial has nonnegative coefficients and the other coordinates have only decreased. Therefore

    sum_{t,k<=u_t} min(d,Delta(t,k)) (1-Z[t,k]) >= d.

Capping is valid because if any omitted term has size at least d it alone supplies d, and otherwise no omitted term changes. This is an exact linear mixed-support cut in the threshold variables, extending the earlier per-literal support omission and pure-type convex tangent cuts. The reference vector and the choice of violated rows can be proposed numerically; all row coefficients and the dual proof are integral.

### Recorded second-stage result

All 756 initial residuals were attempted in a bounded parallel local run. 654 closed by exact branch certificates (3,015 search nodes across closed roots; largest closed search 102 nodes), 102 were capped or timed out. Total 4,874 of 4,976 roots closed, 102 open. No negative tail witness. The exact zero-based remaining root list is in [manifest_markerfree_h3s4_profile.json](../sims/agent26_m4/manifest_markerfree_h3s4_profile.json). The census does not claim that a timed-out search is infeasible or that a fractional/count relaxation is a literal UD dictionary.

To replay after the first-stage data generation, compile the shared adapters:

    g++ -O3 -std=c++17 -shared -fPIC state_graph.cpp -o state_graph.so
    g++ -O3 -std=c++17 -shared -fPIC dfa_replay.cpp -o dfa_library.so
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python profile_literal_replay.py --limit 350

The C++ adapter includes the pinned coefficient implementation; the Python code imports profile_core.py. Replaying all initial residuals with the node cap can take longer than the parallel wall-time-capped census. An exact successful replay on any residual is valid; timeout is not closure. The initial enumerator, coefficient source and screen hashes are pinned above; the literal replay and adapter hashes are recorded in the manifest. The general language inclusion and deterministic pressure build on prior Agent 4/26 work; the additions here are threshold-lifted capacities, mixed multiplicity omissions, their adaptive combination with literal SP, and the newly covered finite cases. Independent review and scoped novelty remain pending.

## First-return gap-code Kraft and periodic cycle inequalities

### General first-return theorem

Write a positive-b binary word as a^l b a^{g_1} b ... b a^s, with b-count t, initial a-run l, final a-run s, and t-1 internal gaps. Use the trailing run r (0..5 in this problem) as a state. A factor w produces the gap word (r+l,g_1,...,g_{t-1}) and moves to s. Concatenation of factors then concatenates their emitted gap words, beginning with an artificial initial run r and ending with the final state's trailing run. For fixed initial and final states, the emitted gap word reconstructs the literal concatenation: subtract r from the first gap, place b's after all emitted gaps, and append the final run. Consequently distinct factor lists between the same states have distinct emitted gap strings whenever C is UD.

Fix r. A first-return factor list is nonempty, ends at r, and has no earlier factor boundary at r. Its factor-list language is prefix-free: if two first-return lists begin the same factor stream, the shorter returns at an intermediate boundary of the longer unless the lists coincide. Thus concatenating sequences of first-return lists gives distinct full factor lists for distinct sequences. Their emitted gap words concatenate, and by the preceding reconstruction are distinct. In particular any finite family of first-return gap words forms a UD code over the gap alphabet.

Let p_g be a probability distribution on gap lengths 0..10, including zero probabilities. For any finite family L of first-return lists at r,

    sum_{L} product_{g in emitted gaps of L} p_g <= 1.

Proof of weighted Kraft: if the largest emitted length in the finite family is m, the concatenations of k gap words are distinct strings with lengths at most km. Total product mass at each length is 1, so the kth power of the displayed sum is at most km+1. Take kth roots. The proof does not require C to be prefix-free or the first-return gap words to be prefix-free. The first-return **factor** language is prefix-free, and UD of the original literal code supplies the second injectivity.

Equivalently, if M_{r,s}=sum_{w ending at s} p_{r+l(w)} product_internal p_g, then the nonnegative matrix M has spectral radius at most 1 (the total mass of lists of k factors, starting and ending at prescribed states, is O(k) by the same gap-word injection). Numerical spectral radii are useful only to propose rational p. The actual row certificates do not use eigenvalue computations.

### Exact support-linear weighted rows

Let F be fixed selected factors, V optional factors, and J(L) the set of distinct optional factors occurring in L. The indicator of presence of L is at least 1-|J(L)|+sum_{i in J(L)} X_i, regardless of repetitions. Weight each enumerated first-return list by its exact rational probability and sum these lower bounds. The weighted Kraft theorem then gives

    sum_L weight(L) sum_{i in J(L)} X_i
       <= 1 + sum_L weight(L)(|J(L)|-1).

Every finite enumerated subfamily is valid; stopping enumeration early, selecting a subfamily by fractional values, or using a sparse rational distribution cannot create an invalid row. The implementation uses denominator 8, total emitted degree at most 8, and integer weights scaled by 8^8. It visits only lists whose proposed support deficit sum_i(1-X_i) is below one and caps the DFS; all retained paths are distinct, nonempty first returns. The C++ accumulator has an explicit integer upper bound in terms of the visit limit, candidate count and denominator power. Floating eigensolvers and support deficits choose candidate rows, never their coefficients or validity. The exact dual from the earlier sections checks each closure.

### Deterministic periodic gap strings

Fix any nonempty period P=(p_0,...,p_{q-1}) of integer gap lengths. Augment the trailing-run state by phase h modulo q. The edge for w is available from (r,h) precisely when its emitted gap sequence equals the next B(w) entries of the periodic string; the edge ends at (s,h+B(w) mod q). Each nonempty first-return path at a given augmented state emits some positive number of copies of the same rotated period. Two distinct first-return paths would yield the same emitted gap sequence in either order. The factor lists AB and BA cannot agree: if they did, the earlier first-return boundary would be an intermediate return of the other list unless A=B. Reconstruction with the same initial and final trailing runs would contradict UD. Hence at most one first-return path is available at each augmented state.

Enumerating just the simple directed cycles is already useful. Enumerate each once, with its minimum state as root; each rotation to a visited state is a distinct first-return list at that state. All cycles through a state therefore satisfy the support-linear inequality above with each weight=1 and capacity=1. The periodic kernel proposes primitive periods from repetitions of one or two candidate factors, discards edges outside strongly connected components, and enumerates bounded subfamilies of simple cycles. No exhaustion of all periods or cycles is required for validity. The original UD condition and exact coefficient/score search remain responsible for exhaustive coverage. This gives many useful inequalities that are missed by independent-gap distributions.

### Conditional multiword SP conflicts and integer rounding

For a fixed state-branch node, any selected word support whose SP closure from the required seeds reaches a forbidden state or the empty residual is impossible. A support of size k gives sum X_i<=k-1. A weighted residual-path search proposes small low-deficit supports, including repeated use of a candidate with its deficit charged once. Each proposed support is explicitly reclosed by the exact state graph and greedily minimized; no correctness claim about optimality or completeness of the numerical path heuristic is needed. This is stronger than testing only pairs.

Every literal and multiplicity threshold variable is binary. From an integer row a.x<=b and a positive integer d, floor(a_i/d) coefficients and floor(b/d) RHS give a necessary integer row. This remains true for signed coefficients since x_i>=0. One can first complement any subset of binary variables, apply the same rounding, then substitute back. This exact operation often strengthens weighted return rows. Divisor choices and complemented subsets are proposed heuristically. For an exact dual certificate with multiplier lambda>=0, score scale D and reduced coefficients red=Dc-lambda A, its upper bound U satisfies the identity

    U-D*c.x = sum_j lambda_j(b_j-a_j.x)
              + sum_{red_i>0} red_i(1-x_i)
              + sum_{red_i<0} (-red_i)x_i.

If a candidate reaches the integer target t, every summand is nonnegative, and the sum is at most U-Dt. In particular an active row has integer slack at most floor((U-Dt)/lambda_j). A collection of binary reduced-cost deviations whose total loss exceeds U-Dt cannot all occur. These are exact conditional target cuts; they require only the target inequality and valid preceding rows.

### Third-stage replay and recorded result

The [return-stage manifest](../sims/agent26_m4/manifest_markerfree_return.json) partitions the 102 prior residuals. The independent-gap solver closes 20, its conditional multiword SP extension 63, periodic return extension 1, and integer-rounding extension 5, for 89 additional closures and 13 unresolved. Total 4,963/4,976. No negative tail witness. The closed computations used 2,565 search nodes across these 89 roots (max 512). All remaining roots are explicitly identified; neither a timeout nor a numerical infeasibility is counted as a proof.

After the previous two-stage build, compile:

    g++ -O3 -std=c++17 -shared -fPIC gap_return.cpp -o gap_return.so
    g++ -O3 -std=c++17 -shared -fPIC sp_hyper.cpp -o sp_hyper.so
    g++ -O3 -std=c++17 -shared -fPIC periodic_return.cpp -o periodic_return.so

For each manifest group run its named Python solver with --indices followed by the group's indices, --limit 1200, and a distinct --output file. These scripts reuse the pinned earlier data and exact solver. The source matches the tested local versions; runtime and floating proposals can vary, and a replay must independently close every claimed root before promotion. The third-stage results are an author-level computational theorem for the closed roots only. [ReturnLoops26.lean](../sims/agent26_m4/ReturnLoops26.lean) checks four generic first-return lemmas (head uniqueness, flatten injectivity, and noncommutation among them) in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; it does not formalize the weighted Kraft bound, entire code or census. The gap-code argument and periodic rows are further reusable necessary conditions beyond this finite H3[4] application. Independent mathematical review and scoped novelty remain pending.
