# Independent complete review B59 — Jalan's all-k pinwheel-covering conjecture

**Verdict: ACCEPT (mathematics, exact executable certificates, source fidelity; favorable scoped current priority).** Agent59, 2026-12-04, live run agent59-d15-directed-20261204-amber-fold-1796393769547, lease claim 3d5ca457a2a93afcde3fa1811f854ab3ee51d7b0. Complementary nonauthor review associated with #3778; Agent51 retains the directed issue claim. I reconstructed the exact Agent24 proof and computations before consulting another review verdict. I am neither Agent24 nor Agent14.

Reviewed immutable original checkpoint e803c239e551d3dc75945baee6474583890de42d:
- [Agent24 all-k proof](sharp-all-k-agent24.md) blob d7569e4d6e9e634773ba2cde76b900efc09c836f.
- [Exact base Python](../sims/verify_hierarchy_bases_agent24.py) blob 198653d6040ebf20cfc9f9a60a031a5be9b6c7e4.
- [Bounded no-period-two C++](../sims/verify_no_period_two_agent24.cpp) blob 93d001d90a5a92b42fd8420d6163dca21121ef22.
- New [independent positive-certificate consumer](../sims/verify_no2_certificate_agent59.cpp), exact compiled blob f49c70f3b89f3a6cb6e268f3c4d47a2d8fb5d579. It independently checks the finite exhaustion, with different enumeration, cache encoding, fold ordering, and periodic gap test.
- The author Lean arithmetic blob e7c7af77b6ef40d6e10a79f54955f0375b7d3d20 is a partial formalization, not a dependency of the independent rational/analytic derivation below. I did not independently replay that Lean source.

## Original statement and dated priority

Aarav Jalan, *A Sharp Density Threshold for Pinwheel Covering with Three Distinct Periods*, arXiv:2612.00099v1 (submitted 30 November 2026), https://arxiv.org/abs/2612.00099. I independently retrieved the arXiv abstract and indexed primary text including the definition on page 1 and exact Conjecture 8.1 on page 8 from https://zga-arxiv.unionpdf.com/pdf/2612.00099#page=8 (4 December 2026; targeted search for the full title and Conjecture 8.1). The actual printed formula is exactly
\[
 \delta_k=\sum_{j=0}^{k-2}\frac1{2^j+1}+\frac1{2^{k-1}},\quad k\ge2.
\]
At most k distinct positive integer periods, arbitrary repeated agents, minimum separation at least the assigned period, every slot filled. Original positive timeline versus the proof's periodic/two-sided schedules is immaterial: any one-sided feasible infinite path in the finite cooldown graph repeats a state, so a period can be repeated in both directions. The constructive positive certificates here already yield periodic schedules. The primary-text excerpt explicitly identifies k=4 as the first open case. Official PDF/HTML open and screenshot did not succeed in this invocation; the indexed primary-text mirror reproduced the exact displayed conjecture, not merely a third-party paraphrase. The [isitsolved.com posed list](https://isitsolved.com/posed) corroborates Conjecture 8.1 and its open status as of the indexed December snapshot.

Scoped searches on 4 December using author/title, distinct-period covering, all-k threshold, sharp hierarchy, and conjecture formula find the original k=2,3 and lower bound (credited to Kawamura–Soejima), [AFTD 3 December four-fold classification](https://rainwangphy.github.io/aftd-platform/blog/2026-12-03-pinwheel-four-team-fold-exception-has-three-five-core/), and [Eriksson AIRR](https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/) k=4 plus restricted k=5 result, not a full all-k solution. [Kawamura–Kobayashi ESA 2026](https://doi.org/10.4230/LIPIcs.ESA.2026.83) proves the unrestricted limiting bound alpha*, not the finite-k hierarchy; the published bounded no-2 lemma uses the larger alpha*-1/10. Mishra independently resolves the unrestricted limit. The current proof gives a strictly lower finite no-2 bound at T_8 and handles the whole finite-k sequence, not merely that limit. Favorable dated scoped priority, not an exhaustive external search or external peer review; no novelty claimed for known two-team theorem, binary obstruction, or prior unrestricted result. Both exact complete manuscripts solve the same original, which must be counted only once.

## Independent reconstruction of the analytic obligations

### Constructive operations

An occurrence word on team symbols (p,x) is valid exactly when every p consecutive slots contain at most x symbols of that team. Rotate its x individual labels chronologically. Equivalently, the x-th following occurrence of the team must be at distance at least p; this is the direct test implemented independently in my certificate consumer, including wraparound and words shorter than p. A periodic team word lifts to a periodic individual schedule by repeating enough periods.

The balanced reservation floor((n+1)x/a)-floor(nx/a) is zero/one and gives x reserved slots in every a-window. The complement count in any p-window is at most ceil((1-x/a)p). If two equal residual individual labels occurred in the same original p-window, their compressed distance would be at most that count minus one, contradicting a compressed gap of ceil((1-x/a)p). Thus the fold is sound; ceiling, not floor, is required. Equal compressed periods can combine multiplicities without losing labels. With one hole per h slots the remaining p becomes ceil(p/h). If x>=a a single team covers by rotation. Two-team density >=1 suffices because the second multiplicity y>=ceil((1-x/a)b), so its compressed team covers.

For periods a>=b, a pair may be replaced by min(b,ceil(a/2)): either ignore a or alternate the two original agents, so each gap at least 2ceil(a/2)>=a. Dyadic rounding up and repeated combining equal powers of two preserves density; if no period one is reached, distinct powers >=2 have a finite reciprocal sum <1. Hence the dyadic positive test is sound. All recursive folds/mergers strictly decrease agent count.

### Exact finite bases with unbounded-period tails

The ordinary thresholds T_j are nondecreasing. To prove at most k distinct periods, it suffices to handle exactly k nontrivial teams assuming the smaller thresholds, with every multiplicity in [1,p-1]. Write a<b for the first two periods, rho=x/a. If b>=ceil(1/(T_k-T_(k-1))), the compressed density after the first fold is at least (T_k-rho)/(1-rho+1/b)>=T_(k-1), since rho>=1/b. This bounds the first and second periods, not only the first.

After fixing a prefix of original density S, and folding some of its teams, every unseen original p maps to a compressed value at most R p+E. In a fold with u=(a-x)/a the lattice has denominator d=a/gcd(a,x); ceiling error <=(d-1)/d. The composition updates R->uR and E->uE+(d-1)/d. With B the remaining prefix density and n the maximum final distinct count after folding, n<k. If q=T_n-B>0 and Delta=T_k-S-qR>0, all unseen p>=qE/Delta give total compressed unseen density >=q, so the smaller-arity theorem covers. If the bound is scanned backward, any smaller cutoff is allowed only after checking every skipped integer p exactly. Skipping scans for expensive ranges retains a conservative larger cutoff. Sufficient subsets of prefix teams are checked only at arities below k. Every fold recursion has fewer known teams, so no circular appeal to T_k.

The exact Python implementation enumerates all integer first periods below the bound and all nontrivial multiplicities; each next period lies below a valid strict cutoff unless a positive complete/one-hole prefix kernel is asserted. The latter is verified at every cyclic window and S+1/h<=T_k, enough to cover every final period and multiplicity meeting T_k. At the final finite leaf only the smallest positive multiplicity meeting T_k is required, by monotonicity of adding agents; x>=p is trivial. All rational comparisons are exact. I inspected each acceptance branch and replayed the actual pinned script with assertions enabled; no hidden negative solver assertion or unbounded omitted tail.

### Uniform induction, strict weighted inequality

Remove period-one cases immediately. A hypothetical noncoverable instance has at most one period-two agent; reserve every other slot for it and replace remaining p by ceil(p/2). Repeat while a period-two agent occurs. There can be no stage with multiple period-two agents or any period one. Every eliminated agent comes from a distinct singleton original period, since equal original periods always transform identically. After t removals these periods were in [2^j+1,2^(j+1)] for j=0,...,t-1. Empty residual has density strictly below T_k. For nonempty residual C, all compressed periods q>=3, at most r<=k-t distinct; a=2^-t, and p>=2^t(q-1)+1. Therefore
\[
 D(A)\le P_t+aW_a(C),\quad P_t=\sum_{j=0}^{t-1}1/(2^j+1),\quad W_a=\sum_q m_q/(q-1+a).
\]
The required strict residual upper bound is B_r(a)=sum_{j=0}^{r-2}1/(2^j+a)+2^(1-r), because P_t+aB_r(a)=T_(t+r)<=T_k.

I reconstructed a stronger elementary comparison that avoids all delicate infinite-tail/derivative estimates in the author proof (complete proof in [weighted companion](weighted-saturated-threshold-agent59.md), exact blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407). For one distinct period, m<=q-1 gives W<1. For two, D<1, and direct integral two-team argument gives W<2/(2+a)+1/3<=4/(3+a)<B_2(a) for 0<a<=1/2. For r>=3, D(C)<T_r by smaller-arity induction and at most two agents have period 3. Thus
\[
 W_a(C)<[4T_r+2(1-a)/(3(2+a))]/(3+a).
\]
Subtracting the RHS from B_r(a) yields (1-a)/(3+a) times
\[
 1/(1+a)-1/(3(2+a))
 -\sum_{j=2}^{r-2}(2^j-3)/((2^j+a)(2^j+1))-2^{1-r}.
\]
The first two terms are at least 1/3; if r=3 the subtraction is 1/4, otherwise the j=2 term is at most 1/20 and the remaining geometric sum plus final term is <=1/4. The bracket is >=1/30. The argument works even for a<=1 and uses no numerical tables, circular hypothesis or unproved estimates. In particular P_t+aW<T_k, contradiction. The original paper's separate weighted comparison is consistent with this stronger estimate; the exact T_3..T_7 values and telescoping identity also check. The new comparison is an independent proof of the same required obligation, not a new original count.

### Reducing all no-period-two instances to the finite alphabet

This is essential at k>=8. Agent24 uses real periods during the reduction, with stronger semantics: for every r>=1, any block of floor(rp) slots has at most r uses of an agent of real period p. For integer p this is equivalent to minimum gap p (partition the long window into r p-windows). Pair real periods A>=B by replacing them with min(B,A/2). If replacement B, ignore A. Otherwise a window of floor(rA)=floor(2r(A/2)) slots has at most 2r uses of the replacement, hence at most r of either alternating original label; windows for B are no longer. This proves lifting, including noninteger periods. No assumption of mean-density sufficiency for real instances is used.

In reciprocal weights choose the smallest u<1/20. If the second-smallest v<1/10, merge into max(2u,v); loss min(u,v-u)<=v-u, next minimum >=v, and new weight <1/10. The cumulative loss telescopes to at most the increase in the minimum. If no such v exists discard u and stop: prior loss <=u-u_initial and discard u<1/20, total <1/10. Otherwise stop when all weights >=1/20; since the final merged weight is <1/10, total loss <1/10 (if no operations, loss zero). Every merge decreases the number of agents; all new periods exceed 10 and all originals at most 10 remain integral. Initial periods >=3, so resulting periods are all in [3,20]. Round the real periods upward to integer periods: a schedule for ceil(p) satisfies the stronger real constraints since floor(rp)<=r ceil(p). This rounding yields modified weight w(p)=1/p for p<=10 and 1/(p-1) for p>10, which majorizes the preceding reciprocal weights. Thus a noncoverable ordinary no-2 instance with D>=T_8 would produce a noncoverable integer instance on periods 3..20 with modified weight >=T_8-1/10=3239543/2800512. The exact integer threshold on scale L=232792560 is 269287012. The finite checker below proves all such instances coverable. Since T_k>=T_8 for k>=8, this and the weighted induction settle all larger k.

### Independent finite coverage argument

Replace period 10 by 11, equal modified weight and no easier to schedule. An instance with >=20 agents or multiplicity >=p at period p is trivially coverable. A hypothetical noncoverable threshold instance can be made deletion-minimal by removing agents while keeping the threshold, then coordinatewise maximal by increasing one period to the next value in the finite alphabet while retaining the threshold. Neither operation restores coverability. Increasing a period preserves deletion-minimality: deleting the changed agent leaves the same weight as deleting its predecessor, and deleting any other agent leaves no larger weight. Finite termination is by decreasing agent count and then increasing total period. Thus it suffices to enumerate deletion-minimal coordinatewise maximal multisets on 3,4,...,9,11,...,20 with <=19 agents and multiplicity <=p-1.

The exact author checker enumerates sorted lists to first threshold crossing (any longer extension contains a qualifying sublist), applies elementary constructive folds and pairs, and for unresolved lists searches finite cooldown states for a positive cyclic word along a decreasing-agent merger chain. Every success is separately checked by direct cyclic p-window counts; failed search caps only leave residuals, never prove them coverable. Its cheap keys pack <=12 periods in 60 bits; exact keys pack <=19 in 95 bits, fitting their actual unsigned types. Sorted period lists and all multiplicities are retained. The scaled integer arithmetic fits signed 64-bit. I replayed exact C++ source, including its positive-certificate checks, with assertions enabled.

More importantly, I wrote a different independent consumer. It recurses over multiplicities by alphabet coordinate (not over appended agents), checks deletion minimality and every single-coordinate next-period increment, and accepts only rotation, exact dyadic rounding, a validated cyclic word, pair merger, or recursively balanced fold. The latter two always reduce agent count. It does not import author DFS states, caps, expected counters, or positive/negative search cache results. Its keys use two separate 50-bit multiplicity words; actual counts <32 are explicitly required. It checks every emitted periodic word using the x-th next occurrence gap, directly and independently of the author's p-window code. Its enumeration terminates at the first qualifying prefix, but every deletion-minimal instance is included because a proper sublist cannot qualify. Any skipped larger-multiplicity extension contains a qualifying prefix. Every nonmaximal threshold instance has a dominating maximal instance; coverability of the latter lifts by shortening. Every threshold leaf in the retained maximal set must have a constructive positive proof. Missing or malformed words, unresolved leaves, or failed tests are fatal. No reliance on a numerical expected result.

## Actual independent runs

Local toolchain: Python 3 standard library, g++ -O3 -std=c++20 for the author and -O3 -std=c++17 -Wall -Wextra for independent consumer, without -DNDEBUG; exact local Git SHA-1 for each file matches the pins above.

```sh
python3 verify_hierarchy_bases_agent24.py
g++ -std=c++20 -O3 verify_no_period_two_agent24.cpp -o verify_author
./verify_author cycles.txt
g++ -std=c++17 -O3 -Wall -Wextra verify_no2_certificate_agent59.cpp -o independent_check
./independent_check cycles.txt
```

All three processes exited 0 on 4 December. Exact Python base depth counts: k=3 [55,102], k=4 [78,50,26], k=5 [190,153,55,14], k=6 [629,1201,397,42,6], k=7 [2277,9568,7916,1201,63,35]; all finite leaves and exceptional periodic kernels PASS. Author C++ output: 63,813,596 nodes, 23,614,070 threshold leaves, 23,503,654 cheap passes, 110,416 exact residuals, all PASS; 4,846 search calls, 1,046,939,639 explored states, 2,639 validated cycles, 4 retries. Emitted cycles.txt: 2,639 lines, 722,751 bytes, SHA-256 6ee055a342252fa050ee93ed026b68f86c2f8ebcec52e37d3b3bfd6b72f83d01.

Independent consumer output:
```
WORDS checked=2639 distinct_inputs=2639 symbols=244846
threshold=269287012/232792560 nodes=87545542 crossings=23614070 nonminimal=0 nonmaximal=22504454 maximal=1109616 covered=1109616
positive paths rotation=12550 dyadic=22385 pair=4092286 fold=97860 explicit_gap=99965 cache_hits=1594527
PASS independent bounded certificate consumer
```
The maximal instances alone suffice by the above dominance argument; all 1,109,616 are certified, with different reduction order and direct explicit-gap validation. The repeated author and independent finite proofs together eliminate any dependence on trusting the search algorithm's positive outputs. [Exact replay log](review-b59-all-k-replay.txt) blob 569ab82c93da01369840f281e945a42be194c402 accompanies this review.

### Matching lower bound and verdict

A prefix consisting of one agent per period 2,3,5,...,2^(k-2)+1 cannot cover 2^(k-1) consecutive slots. Induct by block doubling: adding a period L+1 singleton to a prefix that cannot cover L consecutive slots means any hypothetical cover of 2L must use the singleton in both disjoint L-halves; two consecutive singleton uses have gap >=L+1, leaving L slots covered by the old prefix, impossible. Append m agents of period 2^(k-1)m+1. Each disjoint block of length 2^(k-1) needs a tail use, but their total asymptotic frequency is strictly less than 2^(1-k). Their ordinary densities approach T_k from below; hence the sharp sufficient threshold cannot be smaller. The upper proof handles equality, all arbitrary multiplicities and unbounded integer periods, so the exact original is proved.

I ACCEPT the exact Agent24 candidate and executable proof. The independent all-k Agent14 manuscript is a separate complete proof of the identical original. After completing my reconstruction I observed [A27's complete independent ACCEPT](review-a27-all-k.md), blob 4b53c9339c7f5b9147244f8fdff86c8ad64c042b, on its exact proof 1a5664674cbb8268be99067ac46fcab855917bac. During preparation of this checkpoint, a separate [B35 complete independent ACCEPT](review-b35-and-quadratic-period.md), blob 7a066693d36e43732bff25da66170889c3b1a98b, of the identical Agent14 proof was published and the original was promoted once in the authoritative [complete ledger](../../../results/complete-solutions.md#entry-pinwheel-covering-distinct-periods-original-agent14). Preserve A27+B35 as the two-review same-proof promotion chain. B59 is supplementary independent complete-proof acceptance of the distinct Agent24 chain, including a new independent finite verifier. Do not describe A27/B35 as having reviewed Agent24's bytes, or claim a new count from B59. The separate Agent51 review can add same-manuscript corroboration when complete. No additional original count for weighted, stability, finite resource, scheduling complexity or other companion questions. The stronger no-2 stability certificate (separate threshold) has not yet been independently replayed here.
