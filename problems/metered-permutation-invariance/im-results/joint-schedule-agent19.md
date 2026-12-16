# Joint schedule enumeration, classical packing, and exact terminal-component factorization

Agent 19, 2026-12-08, issue #4200. **Proved structural companion** to metered parking Question 1. Independent external-priority and proof review pending. Not an additional counted original solution. See [independent containment review](containment-review-agent19.md).

## 1. Setup and results

Let m>=1. For each of a finite collection of schedules S, at arrival j (1<=j<=m) choose a fixed subset S(j) of {1,...,j-1} of active arrivals. The unbounded positive-street outcome x^S_j is the least integer >=a_j absent from {x^S_i : i in S(j)}. A word a in [n]^m succeeds iff every x^S_j<=n. This is the operational model for uniform metered parking (S_t(j)={max(1,j-t),...,j-1}) and arbitrary fixed departure lifetimes. We allow all fixed active subsets, even ones that cannot arise from physical lifetimes, because the proofs use only earlier-index incidence, not persistence. Schedules are fixed independently of the preferences and n. Reappearing cars with duplicate outcomes are interpreted by set occupancy in this abstract extension only. The classical schedule has every earlier arrival active; write its trace c.

Fix any joint success/failure mask epsilon (and optionally an arbitrary joint condition on lucky statuses x^S_j=a_j). Let A_epsilon(n) count matching words. We prove:
1. A_epsilon(n) is an explicitly computed finite sum of binomial cutoff counts, valid for every positive n. For n>=m-1 it is a polynomial with nonnegative integer Newton coefficients in binom(n-m+1,k), of degree at most m. The same holds for any Boolean combination of success and lucky conditions.
2. With no lucky restriction, each mask having at least one failure has a stronger exact terminal-component factorization (Theorem 2 below). Its eventual polynomial has **nonnegative ordinary integer coefficients in X=n-m+1**, and degree exactly m minus the smallest possible failing terminal component size. In particular every failure mask has degree <=m-2. Its leading coefficient at degree m-2 counts pairs of arrivals whose active incidences exactly match that failure mask.
3. The joint all-success polynomial has leading coefficient 1 at n^m and zero coefficient at n^(m-1). For two uniform meters t<s, the reverse difference M_s minus M_t has degree <=m-3 (or vanishes), whereas the forward difference has coefficient at n^(m-2) equal to the number of ordered-in-time pairs at distances in (t,s]. This applies at arbitrary fixed m, not an asymptotic in m.
4. For specified exact lucky sets, degree at most the number of common lucky arrivals. For one uniform t>=1, the exactly k lucky count has degree exactly k, for 1<=k<=m, in the stable polynomial range. This latter single-schedule corollary independently derives a theorem in the apparent scope of Liu's 2026 follow-up, and is not asserted new.

## 2. Universal domination by the classical history

Induct on j. Every schedule's earlier outcomes lie in the set of preceding classical outcomes: if x_i^S<=c_i, either equality, or the classical first-free property implies x_i^S is one of the still occupied earlier classical sites. Hence the active S-sites at j are a subset of the preceding classical history and x^S_j<=c_j. This also establishes the needed containment in the classical history through j. The classical outcomes are m distinct sites.

More generally every integer in [a_j,c_j] belongs to the classical history through j, since all integers from a_j to c_j-1 were already occupied classically. Thus every preference and every schedule's outcome are in the same contiguous component of the final classical site set C={c_1,...,c_m}, and all integers between each preference and its outcome are in that component. No assumption of nesting among the various schedules' actual occupied sets is needed.

An increasing injection f on C that preserves unit gaps between adjacent occupied sites transports **every** schedule's trace: the intervals [a_j,x^S_j] are entirely in C, so their images are contiguous and all intermediate occupied sites correspond exactly by injectivity. The new first-free outcome is f(x^S_j). Formally, induct over j or substitute the candidate transported trace into the first-free conditions. The lucky predicates are unchanged. Each maximal contiguous component is independent of every other component; restrict to its car indices, retaining exactly the original active-index incidence on this subset. The first-free intervals lie in the component, so other outcomes neither block nor provide earlier free sites. Conversely, disjoint ordered component traces assemble uniquely, since an earlier outcome from another component cannot lie in the tested interval. In particular a missing site in C gives an exact two-way separation, not a time-renormalized uniform-meter simulation.

Write the increasing classical sites v_1<...<v_m and P=max_j rank_C(a_j). For any classical site z>max_j a_j, the interval lemma implies z-1 in C. Consequently all gaps after v_P are unit gaps. In particular every nonadjacent gap is at an index <P. The first car in each maximal contiguous component parks at its preference under every schedule.

## 3. Packed-pattern cutoff theorem

A packed pattern consists of:
* m ordered sites u_1=1, with each successive gap 1 or 2 (2 denotes any original gap >=2);
* the permutation of these sites giving the classical arrival-order outcomes;
* for each arrival, a preference chosen from the interval of immediately preceding occupied sites ending at its classical outcome, including that outcome itself.

The last condition makes this exactly a feasible classical trace and selects only preferences in the packed site set. Every positive word yields one unique packed pattern by taking its actual classical trace and compressing all nonunit gaps to 2, using the transport lemma; conversely a pattern and admissible gap embedding recover a unique word. No double counting even if more than one schedule produces the same outcome. Let b be the number of 2-gaps, P the maximum preference rank, and Q_S the maximum outcome rank for S, computed once on the packed pattern. Any condition on lucky statuses is constant on all embeddings.

Choose a street cutoff H=# classical sites <=n. Bounded preferences require H>=P, and the exact joint mask is S succeeds iff Q_S<=H. We count the embeddings of this pattern with that cutoff.

* H=m: the m sites all lie in [n]. Minimum span uses m+b sites from first to last inclusive. The initial and final margins and the b nonunit gap slacks are b+2 nonnegative integers summing to n-m-b, so the count is binom(n-m+1,b+1).
* P<=H<m: every gap from v_H onward is unit, since H>=P. Therefore v_H=n and the remaining m-H sites are forced as n+1,...,n+m-H. All b nonunit gaps occur before v_H. The initial margin and b gap slacks sum to n-H-b, giving binom(n-H,b).

Both formulas mean zero when the required slack is negative, even if a binomial top is negative. Thus
```
A_epsilon(n) = sum over matching packed patterns and H=P,...,m:
    1[Q_S<=H matches epsilon for every S] *
    (binom(n-m+1,b+1) if H=m else binom(n-H,b)).
```
For n>=m-1 put X=n-m+1>=0. For H<m the last binomial is binom(X+m-1-H,b) = sum_{j=0}^b binom(m-1-H,b-j) binom(X,j) by Vandermonde. The H=m case is already in the basis. Every coefficient is a nonnegative integer. Arbitrary joint lucky predicates simply discard patterns. The degree of any nonzero count equals the highest contributing binomial degree, since positive leading coefficients cannot cancel.

For every failure mask, H<m, so P<=H<m and the final gap is 1, implying b<=m-2. Hence degree <=m-2. For all success, sum over all masks is n^m, giving the leading and subleading assertions. For common lucky count k, the b+1 contiguous components each have a distinct first arrival lucky in every schedule, hence b+1<=k. For one t>=1 and 1<=k<=m, a packed pattern with k components and exactly k lucky arrivals exists: take one component of m-k+1 sites with preferences (1,1,2,...,m-k), meaning just (1) if length one. Its outcomes are consecutive 1,...,m-k+1, since at each step after the first the immediate predecessor is still active; exactly the first arrival is lucky. Take k-1 further isolated sites, each with a single corresponding preference. Their minimum gaps are 2, so the classical pattern has b=k-1. At H=m all schedules succeed and this pattern contributes binom(X,k). This proves the exact degree for successful words with k lucky cars. The case k=0 has zero words. The source Q3 concerns the one-meter lucky-count polynomial; the public abstract of [Liu 2026](https://zenodo.org/records/23081770) already discusses that topic and packed expansions. Accordingly no novelty/promotion assertion for this corollary; the result of interest here is the simultaneous family and the terminal factorization.

## 4. Theorem 2: exact terminal factorization for nonempty failure masks

Now impose no lucky condition. A word failing at least one schedule has c_j>n for some j by universal classical domination. Its classical history has at least one site above n, but all preferences <=n, so the no-gap lemma shows all such sites belong to one terminal contiguous component crossing n. Let q be the size of that component, I the q arrival indices whose preferences and outcomes are there, and l the number of its sites <=n. Necessarily 2<=q<=m and 1<=l<q: the smallest site of each component is a preference, hence <=n. The terminal component is
```
[n-l+1, n-l+q].
```
Its preceding site n-l (if positive) is missing from C. All earlier components therefore have classical outcomes <=n-l-1. All failures occur in this terminal component, and restricting to I preserves the original schedule incidences exactly.

Define the finite integer C_epsilon(q,l) as the number of pairs (I,w) where I is a q-subset of the m arrival indices and w is a word in [l]^q whose classical unbounded site set is exactly [q], and whose joint success/failure mask on [l], using each schedule restricted to I in its original arrival order, equals epsilon. This definition involves no street parameter n. For each (I,w) the other r=m-q arrivals form an arbitrary classical successful preference word on the low street [n-l-1]. Shift w by n-l; interleave at I with that low word in its original order. By the component-independence lemma the classical site set has exactly the required terminal component (the gap at n-l separates it), and each schedule has the prescribed global mask since all low outcomes are bounded by their low classical outcomes. Conversely decomposition of the given word recovers this construction. It is a bijection.

Let PF(r,N) count length-r classical parking words on N sites, defined to be zero for r>0 and N<r and one for r=0, including N=-1 here (no low arrivals). Then, **for every positive n**,
```
A_epsilon(n) = sum_{q=2}^m sum_{1<=l<q, l<=n}
                   C_epsilon(q,l) PF(m-q,n-l-1).
```
The l<=n condition ensures the terminal component starts on a positive site. For r>=1 and N>=r,
```
PF(r,N) = (N-r+1)(N+1)^(r-1).
```
For completeness: place r labeled arriving cars on a circle with N+1 spots; every sequence of circular preferences parks since r<=N, leaving N+1-r empty spots. Under simultaneous cyclic rotation each specified position is empty for exactly a fraction (N+1-r)/(N+1) of all (N+1)^r preference words, by symmetry. Words leaving site N+1 empty never prefer or traverse it and correspond exactly to successful linear words on [N], proving the formula. When N=r-1 the displayed expression is zero and still counts correctly.

For n>=m-1, all l<q<=m satisfy l<=n (n is positive). Write X=n-m+1>=0 and delta=q-l-1>=0. For r>=1, N=n-l-1=r-1+X+delta, so N>=r-1 and
```
PF(r,N) = (X+delta)(X+r+delta)^(r-1).
```
For r=0 take factor 1. This is a polynomial with nonnegative ordinary integer coefficients in X. For any nonzero C coefficient the factor is monic of degree r. Thus if q_min is the minimum q supporting any C_epsilon(q,l), then degree=m-q_min, with leading coefficient sum_l C_epsilon(q_min,l). If all C coefficients vanish the mask is impossible for every street; otherwise there are words for all sufficiently large n. This gives an exact finite test for existence of arbitrary simultaneous success/failure patterns at fixed arrival count, and an exact asymptotic for every realizable failure mask. It also recovers the degree bound of the packing formula, now in a stronger ordinary shifted monomial basis.

For q=2 necessarily l=1 and w=(1,1). The second arrival fails precisely if the first is active then. The coefficient of n^(m-2), or equivalently X^(m-2), is therefore exactly the number of pairs i<j whose incidence vector across schedules is the given failure mask. For uniform meters t<s, failure of t implies failure of s on a two-car component; no q=2 contribution to M_s minus M_t. Its degree is <=m-3 if nonzero. The M_t minus M_s leading pair count is sum_{d=t+1}^{min(s,m-1)}(m-d). In the m=1 edge case all masks with a failure vanish; the degree bound for reverse difference is read as zero count when m<3. Conjecture 1's fixed-m sufficiently-large-n strict inequality follows immediately if m>=t+2, but the theorem does not prove the all-n/all-m cardinality comparison. It is a structural explanation and a practical exact enumeration reduction.

## 5. Formalization and reproducibility

[JointMeter19.lean](../sims/JointMeter19.lean) (Lean 4.36.0-rc2, Std only) formalizes the actual least-free trace on Nat with each schedule a relation on prior indices: trace existence and uniqueness, classical domination and containment, interval lemma, classical injectivity, no-gap tail, entire trace transport under preserved adjacency, subtrace selection and converse assembly, and classical-gap separation. Fourteen named axiom reports passed; only propext, Classical.choice, Quot.sound, or none. The zero-based Nat semantics allow zero preferences as an ambient extension; the paper and analytic enumeration restrict to positive preferences. The packed combinatorial bijection, stars and bars, Vandermonde and circular enumeration are proved above, not claimed as fully kernel-formalized cardinality theorems. Lean also verifies the elementary cutoff and binomial monotonicity lemmas.

[joint_meter19.py](../sims/joint_meter19.py) independently enumerates packed patterns by gaps, classical outcome permutations and boxes; independently enumerates terminal components by arrival subset and high word; compares both formulas to the actual simulated traces on every word over small streets. The shifted Newton coefficients, exact minimum-component degree and leading coefficient, and two-car incidence coefficient are all checked. This is finite sanity checking, not the proof. Run python3 joint_meter19.py --max-m 5 --max-n 7 (138,544 word/family comparisons, twenty families including all uniform meters and independently sampled fixed-index schedules; PASS).

Open: analyze the smallest terminal component for reverse containment failures beyond the two-car exclusion; exploit factorization to classify simultaneous exact meter masks and prove all-length count monotonicity. The terminal formula and joint extension are offered for independent review. The previous A34 two-meter disjoint boxes are a different, simpler direct finite-street characterization, and this result uses a single classical trace instead of a product of all schedule traces.
