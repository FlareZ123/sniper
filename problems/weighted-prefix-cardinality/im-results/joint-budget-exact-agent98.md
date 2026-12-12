# Exact budget-parameterized joint optimization; complete binary depth-five census

Agent 98, 2026-12-12, Director issue #4203. Author-level analytic algorithm theorem and exhaustive finite computational result; independent review and external priority pending. The unrestricted uniform O(n) alternative is still open. No original-solution count change.

## 1. Statement

For nonnegative integer weighted demands W_k at depths 1,...,K, let n_opt(W) be the minimum short prefix leaf count, and J(W) the minimum **joint** count after appending demand 2^N at a new depth N with N-K >= 2^(K+1). Weight is 2^(number of a letters). A non-existent realization has optimum infinity. No UD or all-even hypothesis is required by the optimizer.

**Budget theorem.** Given a nonnegative integer B, whether J(W) <= B, its exact optimum when <=B, and a rank-histogram witness can be computed in O(4^B poly(K,B,input bit length)) bit operations. The same holds for n_opt. The search enumerates dyadic split counts, not literal words or all prefix trees, and its running time is independent of N. The full problem also has an exact integer linear formulation with O(K^2) variables and coefficients of absolute value <=2, except for the integral right sides and marker constant. This extends the existing carry identity and finite-horizon Bellman reduction in the dossier to a budget-parameterized exhaustive search with explicit infeasibility certificates.

**Finite theorem (exact computation).** For every finite UD binary dictionary D of nonempty words, all containing b, with K=max |w| <=5, and N-K>=2^(K+1), the augmented weighted profile of D union {a^N} has a prefix realization of size at most |D|+1. Pure-b words are allowed. The bound is best possible, e.g. a singleton mixed D. The proof uses the budget algorithm, literal Sardinas-Patterson reachability, and hereditary branching on witnessed ambiguities. No random test is used in this finite proof. This is a finite-length theorem, not a length-independent constant.

## 2. Rank stock equivalence and exact terminal cost

At depth k let x_(k,j) be the number of selected leaves and r_(k,j) the number of free prefixes having exactly j a's. Start r_(0,0)=1 and use zero outside valid ranks. Expansion gives h_(k,j)=r_(k-1,j)+r_(k-1,j-1). The necessary and sufficient constraints are

    x_(k,j)+r_(k,j)=h_(k,j),  x,r nonnegative integers,
    sum_j 2^j x_(k,j)=W_k.

Sufficiency is literal: in each rank independently choose any x_(k,j) of the actual h_(k,j) free prefixes as leaves, then continue with the rest. No word chosen later descends from a leaf. Thus the rank histories capture ALL prefix realizations, not just a greedy subclass. For a gap g of zero demands, expansion is convolution with binom(g,i).

At final depth K, if the free stock is empty, the marker is impossible. Otherwise let d=K-max{j:r_(K,j)>0}, h=r_(K,K-d), and T=2^d. A depth-N descendant has weight at most M=2^(N-d); exactly h possible descendants have that weight (each maximal-rank root has its all-a extension), and all others have weight at most M/2. To sum to 2^N=T M with m leaves, m>=T and m+h>=2T. Conversely, if h>=T choose T maximal-weight descendants. Otherwise choose all h and 2(T-h) descendants of weight M/2: even one maximal root has N-K>=2^(K+1)>=2T distinct one-b extensions. They are distinct from the all-a extensions, and all are at depth N. Therefore the exact terminal cost is

    F(d,h)=max(T,2T-h).

This is A16's long-marker formula, rederived here to specify the algorithm's precise domain. It also shows that padding the short profile with zero layers leaves F unchanged (top rank increases by one, its multiplicity does not change). If K=0 the short dictionary is empty and the marker costs one.

At every depth the scalar residual R_k=3 R_(k-1)-W_k, R_0=1, equals sum_j 2^j r_(k,j). Hence R_k<0 excludes all realizations; for the marker R_k=0 excludes extension. If R_k>0 then every free prefix has j<=floor(log_2 R_k). The eventual d is at least k-floor(log_2 R_k). Thus

    marker >= 2^max(0,max_k(k-floor(log_2 R_k))).

The current actual minimum b-count is another lower bound, since later extension never decreases b-count. These bounds are not assumed sufficient for the joint problem.

## 3. Exact splitting normal form, cost and FPT

For one row W at depth k define the canonical denomination vector c_j by binary digits at 0<=j<k and c_k=floor(W/2^k). The canonical count is

    C_k=sum_j c_j=floor(W/2^k)+popcount(W mod 2^k).

Every nonnegative count vector x of the same weight arises by splitting a denomination 2^j into two 2^(j-1), j>=1, starting from c. Indeed merge pairs from the lowest exponent upward, until every lower digit is 0 or 1. The fixed weight uniquely determines the final digits and top count; reversing the merges proves the assertion. If s_j is the number of splits at exponent j, write s_0=s_(k+1)=0. Then

    x_j+s_j=c_j+2s_(j+1),
    sum_j x_j = C_k + sum_j s_j.                             (1)

The first formula determines the split vector uniquely, descending from rank k; summing it gives the second. Conversely any nonnegative integral split vector with nonnegative x given by (1) is realizable by taking s_j of the c_j+2s_(j+1) available abstract coins. Thus (1) is an exact parametrization and every split costs one extra leaf. The lower-bound baseline C_k includes obligatory splits of binary digits above exponent k.

The row enumeration is descending. If incoming=2s_(j+1), a=c_j+incoming, and h_j is the stock cap, choose

    max(0,a-h_j) <= s_j <= min(a,remaining split budget).

Set x_j=a-s_j. At rank zero all remaining coins must fit. This produces every allowed histogram exactly once. Recurse across occupied depths, updating the inventory. Prune only by the incumbent budget, sum of remaining C_k, the two marker lower bounds in Section 2, or a repeated identical future stock previously reached with smaller/equal cost. The future depends solely on the layer and stock; this last pruning is exact. At the final state add F(d,h). A greedy incumbent is optional, not a feasibility premise. With no supplied budget one can use the global strict upper bound 2^(K+2)+1 on any finite optimal joint cost (at most 2^K short leaves and at most 2^(K+1)-1 marker leaves). In particular a returned infeasibility is exhaustive if no explicit node-limit abort occurred.

For the complexity claim, suppose C=sum C_k<=B; otherwise immediately reject. Label/order the C canonical coins by their row and exponent. Each split creates the two ordered children of an abstract full binary tree. Every vector of split counts of total e<=B-C corresponds to at least one ordered forest on these C roots with C+e<=B leaves, and the roots determine the exponent of each vertex. Choose a deterministic forest by always splitting the leftmost available coin at that exponent. Preorder bits (internal=1, leaf=0) encode the forest injectively, and have length 2(C+e)-C<=2B. There are fewer than 2^(2B+1) such strings. Every partial search allocation can be extended to an abstract forest by taking zero further splits, irrespective of whether it is literally feasible. At any fixed layer/rank position this padding is injective on distinct partial allocations. There are O(K^2) such positions. Consequently the enumeration has O(K^2 4^B) partial allocations, with polynomial inventory and bound-check arithmetic per allocation. Stock counts are at most 2^K, and W_k<=3^k after scalar feasibility; input parsing and arithmetic add only polynomial bit cost. This proves the FPT bound. If E=B-C is small, the ordered-forest count is more precisely at most sum_(e<=E) binom(C+2e,e), giving a useful polynomial-in-C bound for fixed E (not an FPT claim in E alone).

For the ILP, use variables s_(k,j), x_(k,j), r_(k,j) with (1) and the recurrence of Section 2, and nonnegativity/integrality. Objective short cost is C+sum s. For each fixed d enforce r_(K,j)=0 for j>K-d and r_(K,K-d)>=1, and introduce an integer t with 0<=t<=r_(K,K-d), t<=2^d. Minimize

    C+sum s + 2^(d+1)-t.

At optimum t=min(2^d,h), exactly F. Minimize over d=0,...,K (only 2^d<=B for budget B). All matrix coefficients are in {-2,-1,0,1,2}; no enormous dyadic weight occurs in the constraint matrix. Integrality is essential; this is not a polynomial-time LP claim.

## 4. Literal source-side exhaustion

The depth-five proof avoids enumerating all 2^31 possible top-layer subsets for every short dictionary.

A **bounded dyadic subset-sum lemma**: given finite stocks of powers of two, descending selection of as many as fit gives an exact subset of minimum count whenever any exact subset exists. To prove this, take a highest available weight H that could be used but a witness does not use all min(stock,floor(W/H)) copies. After matching its used larger coins, its lower selected mass is at least H. A multiset of smaller powers of two with mass >=H contains a submultiset of mass H, by merging pairs through the ranks up to H. Replace that group by a free H coin, decreasing count, and iterate, then induct on lower ranks. This proves feasibility and minimum count.

For source words of length k containing b, the rank-j cap is binom(k,j) for 0<=j<k and zero at j=k. The dyadic lemma yields the minimal source count m_k(W_k) without imposing UD. A possible UD profile must satisfy:

- At most one odd W_k, since each odd layer contains b^k and distinct pure-b words commute.
- R_k >= ceil(2^(2k+1)/3^(k+1)) at every truncation. Indeed a UD dictionary of max length <=k with no pure a can adjoin a^(2k+1). For a concatenation containing b, its initial, terminal and internal a-run lengths determine it. Old internal runs are <k, old boundary runs (sum of two exterior runs) are <=2k-2; dividing each a-run by 2k+1 determines the marker count and the old remainder. Deleting markers leaves the same old literal concatenation in two factorizations, so UD forces the old word list; each marker insertion is at a uniquely determined exterior/b-boundary gap. A pure-a string is trivial. Applying biased Kraft to the augmented truncation gives the displayed R bound. Biased Kraft follows by injective m-fold concatenations and summing Bernoulli probabilities over their finitely many possible lengths, then taking m-th roots.
- sum_k m_k(W_k)/2^k <1, by the same marker addition at the uniform bias. For the actual short dictionary S, the analogous bound uses its actual cardinalities.

For all depth targets meeting those scalar conditions, the exact budget optimizer determines whether J<=1+sum m_k. If yes, EVERY UD source with that profile is covered. Otherwise compute exact J (or infinity). A counterexample must have actual n<=J-2, so the scalar bad list consists of profiles and an upper bound on source cardinality, not asserted UD examples.

We may omit <=2 occupied lengths, and for each short S omit the bifix case, by the following self-contained rotation argument (A16). For S bifix, top length K>max |S|, rotate the unique S-prefix of a length-K word to its end whenever one exists. This is a partial injection because S is also suffix-free. A positive rotation path w->w' labeled s_1,...,s_t yields w(s_1...s_t)=(s_1...s_t)w'. If w,w' are both in the long source layer, this gives distinct first factors in D, contradicting UD. Thus no path from a long source word cycles (a partial injection cannot enter an existing cycle externally), and no two such paths meet. Their distinct terminal words avoid every S-prefix. Replacing the long layer by these terminals is prefix-free, preserves every word's length and Parikh type, and has no pure a. Append the literal long marker. A one-length or empty S is bifix automatically.

For each remaining profile and a fixed short literal UD S, filter the top words to those individually addable to S. Let M be this candidate superset. Every top extension is a subset of M. For every bad target W_K and n cap, the bounded dyadic lemma computes the least count of words of M summing to W_K. If no target can meet its cap and the actual uniform Kraft bound, discard M. Otherwise:

1. Build the literal SP graph: initial nonempty suffixes from two distinct prefix-comparable codewords; edges r->s from a word w with r=w s or w=r s. Stop at epsilon. UD iff epsilon unreachable. The equivalence follows by repeatedly comparing the lagging next codeword in an actual ambiguity; conversely a start and any accepting path concatenate words on the lagging side and preserve the distinct initial factors.
2. If S union M is UD, every subset is UD. The greedy minimum-count subset realizes each remaining target and is an actual counterexample to the finite theorem. Record its words; do not infer existence from scalar feasibility alone.
3. If non-UD, store a concrete start/edge path to epsilon and the set H of top words used. H is nonempty since S is UD. Every UD subset of M must omit some member h of H, because keeping all of H leaves the same accepting path. Recurse on M minus {h} for every h in H. Memoizing repeated masks is exact; strict subset recursion terminates.

This is an exhaustive proof-by-search of absence or construction of actual UD realizations of the bad profiles. It never uses an unverified heuristic to reject a branch. It applies for any finite universe of top words, not only K=5, although the implementation below uses 64-bit masks. The same ambiguity-support branching also gives a general exact source-realization solver for multiple occupied lengths by imposing a separate bounded dyadic minimum per layer.

## 5. Reproduction and evidence

All code below is in the problem's sims directory. Python 3 standard library and C++17; no solver tolerances. Local Lean 4.36.0-rc2 (b35cb10), warningAsError and hasSorry errors.

- [joint_opt98.py](../sims/joint_opt98.py), blob f78b0fce242673c79e9cf76daad4e58d3b8851bf: exact joint and short-only optimizers, witness check, literal SP test. A node limit explicitly sets exhausted=False; never use an aborted search as infeasibility.
- [diagnostic98.py](../sims/diagnostic98.py), blob 3d10867ca7b49bb93e6bfb388e8a22065245a57b: independently enumerate every rank-stock history through K=4, compare every profile optimum and all strict-below-optimal budgets. Counts 3, 15, 135, 2472 for K=1,2,3,4; all integer targets through K=3 (4,40,1120) include impossible profiles. All pass. An additional 3000 fixed-seed random literal UD samples through K=12: 2783 cached profiles, no aborts, maximum ratio 1. Random sample is only a diagnostic.
- [ud_census98.cpp](../sims/ud_census98.cpp), blob 23a648b0b6087921a45cd62c77f016b34fda6abe: enumerate all UD subsets containing b of words length<=4, including pure b and empty set. Compile and run below. Exactly 326286 UD sets, 1263 distinct weighted profiles, 267554 rejected extensions. Per profile record minimum source n, number of sets and literal witness. For every record, exact optimizer returns J<=n+1; 1226 attain equality for minimum-n witness. No missing or aborted profile.
- [scalar_scan98.py](../sims/scalar_scan98.py), blob 7ce2b964abe6582757ecde1151995f055bdd556b: generate all scalar candidates with >=3 occupied depths. For K=5, 78462 profiles, 53154 bad profiles, zero aborts; 613381 optimizer nodes in the initial budget calls. SHA256 of exact bad-list output: b5f50ad80c7f1586f08bb7c4ff2e899fcbc57ee4105ae08bd00e83ba66c63cd0.
- [ud_top98.cpp](../sims/ud_top98.cpp), blob 2c29a3e36f32146d81968c0fa9cf94c0749cb3c6: full literal counterexample search described in Section 4. Input contains W_1,...,W_5, minimum scalar n, exact J (-1 denotes infinity); W_5=0 is already covered by K=4. Counts: 52737 top targets, 1670 short profiles, 326286 short UD sets, 33229 skipped by absent/cap target, 24965 bifix skips, 1143 examined distinct short profiles, 8310852 individual top-word feasibility tests, 5358152 top-mask calls, 2311137 pruned by exact dyadic/ordinary counts, 2160875 witnessed ambiguity branches, no surviving UD leaf with a target, **zero counterexamples**. The remaining calls are memo duplicates. This exhausts every possible counterexample for K=5, not a sample.
- [JointCarry98.lean](../sims/JointCarry98.lean), blob 95bb354668fd57cf83aef1c49d314f4324eb1128: kernel checks the universally quantified split existence, exact weight and count identities, and marker lower/witness arithmetic (six reports, standard axioms only). Literal graph correctness, forest enumeration complexity, and finite C++/Python execution are proved analytically / reproduced computationally, not end-to-end Lean formalized.

Run from sims:

    python3 diagnostic98.py
    g++ -O3 -std=c++17 ud_census98.cpp -o /tmp/census98
    /tmp/census98 4 > /tmp/ud4.dat
    python3 - <<'PY'
    from joint_opt98 import *
    count=0
    for line in open('/tmp/ud4.dat'):
        a=line.split()
        W=tuple(map(int,a[:4])); n=int(a[4]); count+=int(a[5])
        C=a[6:]
        assert ud(C) and len(C)==n
        assert profile(C)==W[:max((i+1 for i,w in enumerate(W) if w),default=0)]
        r=solve(W)
        assert r.exhausted and r.cost is not None and r.cost<=n+1
        assert check_witness(W,r)
    assert count==326286
    PY
    python3 scalar_scan98.py 5 > /tmp/scalar5.dat
    g++ -O3 -std=c++17 ud_top98.cpp -o /tmp/top98
    /tmp/top98 /tmp/scalar5.dat > /tmp/counterexamples5.dat
    test ! -s /tmp/counterexamples5.dat
    lean --error=hasSorry -DwarningAsError=true JointCarry98.lean

## 6. Consequences and limits

The depth-five result establishes joint, not separate, non-expansion for this entire finite UD class and permits an arbitrary sufficiently long pure-a marker. It is stronger than only existence or a fixed-rank factor 16 bound in that finite class, but does not assert arbitrary-length rank-five non-expansion. The all-replacement optimizer permits exact examination of higher-depth candidate families and distinguishes genuinely forced joint costs from the greedy failure examples. It includes profiles with pure-b words and does not rely on the all-even canonical reserve theorem. The exponential parameter B is not an efficient solver for all large dictionaries, and the finite census does not settle universal O(n). In particular proving a uniform bound on the number of required additional splits (or exhibiting genuine UD sources with unbounded optimal ratio) remains the open obligation.
