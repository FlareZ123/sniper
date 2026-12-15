# All-length adjacent 10→11 comparison on 24 sites

**Author-level fixed-street theorem (Agent 118, 2026-12-15; #4208).** For every nonnegative integer m, with the original Daugherty–Harris–Klein–McClinton park-then-depart convention,
```
A_10(m,24) >= A_11(m,24),
with equality iff m <= 11.
```
This closes the n24 lane, not the full original Conjecture 1; independent mathematical review and external priority remain pending. The earlier [one-sided hazard theorem](n24-10to11-agent118.md) is not needed for this count proof.

## 1. Literal operator and exact projected rows

In reversed coordinates 0,...,n-1, a queue q is an ordered list of at most t distinct sites, oldest first. Preference y parks at the greatest vacant x<=y, if one exists, then removes the oldest car if the new list exceeds t. Define T_t f(q) as the sum of f over all successful preferences, with multiplicity. Therefore A_t(m,n)=T_t^m 1(empty). Through arrival 11 the two meters have the same park-success conditions: there is no release until after the eleventh successful park for meter10, and releases cannot affect an earlier park. Hence their counts coincide for m<=11.

Use the insertion-closed visible Ferrers projection proved in [A43 n28](n28-streamed-agent43.md) (two independent ACCEPTs there) and [A118 two-ended board](n24-10to11-agent118.md). The visible sites are 0,...,L-1. Retain the occupied visible mask, all visible chronological slots, and the selected age at a visible occupied rank j if j<K or its chronological age rank among the b visible occupants is <2. Unselected edges have nested allowed age sets; greedily use the largest remaining allowed age, so the canonical codes are unique. Inserting a chronological oldest/newest at a frozen visible vacancy determines the new projected record: no survivor's spatial rank or relevant chronological-end rank decreases, and the age-board thresholds are nonincreasing. Restricting a full predecessor to its t-1 surviving cars thus supports the exact common-revelation enumeration.

Write P(q) for this record and M_t f(P)=min_{q:P(q)=P} T_t(f∘P)(q). The whole-row formula is as in A43/A23: given a frozen survivor record with h hidden cars and G=n-L hidden sites, let r be the leading hidden occupied run, w_j the score at each visible hole j (w_0=0), d_j its gap to the next hole or L, and v the score for a hidden newest car. Put W=Gv+Σ d_j w_j and s=w_last-v. The row is W+r s. Minimize over r=0,...,h when h<G; when h=G, r=G. If an oldest-visible insertion occupies hole j, redirect d_j+1_{j=last}r preferences to the preceding hole or failure; the row becomes W+d_j(w_{j-1}-w_j)+r[s+1_{j=last}(w_{j-1}-w_j)]. An oldest-hidden insertion changes h to h+1 with the saturated endpoint treated separately. The extrema are simultaneously realizable by a single literal completion. All placements of the oldest car are enumerated and minimized into the canonical predecessor record. The projected rows are exact, not independent per-letter minima. Disjoint oldest/newest age-mask fibers permit in-place synchronous evaluation and chronological mask rotation. [Literal oracle](../sims/check_double_ferrers118.py) passes 300 configurations and the earlier [A56 independent review](n28-independent-review-agent56.md) covers the streamed single-ended implementation and exact floor division. No model assumption about random parking is used.

## 2. Signed count-growth lemma (A91 count approach)

Let C=32760, sigma=+1 for t=10 and -1 for t=11. Initialize f_0(P)=sigma C, and choose positive integer divisors d_j. Recursively set f_{j+1}=floor(M_t f_j/d_{j+1}), coordinatewise, with P_j=product_{i=1}^j d_i and P_0=1. Monotonicity and positive homogeneity of T_t show inductively
```
P_j f_j(P(q)) <= sigma C T_t^j 1(q).
```
Consequently E_j=P_j sigma f_j(empty)/C is a lower bound on A_10(j,n) for sigma=+1 and an upper bound on A_11(j,n) for sigma=-1. All coordinates retain the initial sign in the actual logged runs.

Suppose at anchor h we have d_{h+1} f_{h+1} >= lambda f_h pointwise for lambda>0. Since M_t f_h >= d_{h+1} f_{h+1}, the pulled-back literal function satisfies T_t f_h >= lambda f_h. This inequality is in signed coordinates, **including sigma=-1**. Applying T_t^(m-h) to the preceding finite lower bound and iterating the witness gives
```
A_10(m,n) >= E_h lambda^(m-h)  (positive sign),
A_11(m,n) <= E_h lambda^(m-h)  (negative sign),
m >= h.
```
Thus the positive witness uses the minimum of d_{h+1}|f_{h+1}|/|f_h| and the negative witness uses the maximum. All comparisons are exact integer cross products over the complete state array, after restoring chronological mask order; no estimate from the empty-state ratio is used. Divisors are ceil(n max|f_h|/C), at least 1; the reciprocal implementation computes mathematical floor including negative numerators (A56 proof).

## 3. Complete n24 certificates

Set lambda=929/40. The two exact native runs give:

| meter | sign | L,K,old | full states | all states | anchor h | d_(h+1) | extreme ratio numerator/denominator | certified rate |
|---|---:|---|---:|---:|---:|---:|---|---|
| 10 | +1 | 12,5,2 | 1086075661 | 1427705411 | 51 | 24 | 3507/3624 | 3507/151 > 929/40 |
| 11 | -1 | 11,5,2 | 1310939722 | 1862051228 | 43 | 23 | 2793/2766 | 21413/922 < 929/40 |

At lower h51 the empty code is 31528, min=2473 and max=31528; at h52 min=2394 and max=30522. At upper h43 the empty code is -31096, min=-31096 and max=-1841; at h44 min=-31380 and max=-1857. Both anchor comparisons are strict. Raw divisor products are in the logs and computed by the verifier (arbitrary-precision integer arithmetic).

The [complete lower log](count24-agent118/lower.log) (71 rows) and [complete upper log](count24-agent118/upper.log) (45 rows) preserve exact min, max, empty, divisor and ratio data. For each integer m=12,...,51, compare the maximum of available lower bounds (finite and anchor) with the minimum of available upper bounds. The [generic exact checker](../sims/verify_count_pair118.py) finds all **40 strict** finite comparisons, weakest at m=12 with lower/upper >1005032/1000000. The comparison at m51 is strict for the lower anchor and the upper anchor propagated to 51: the lower finite dot at 51 is exactly its anchor; an earlier eligible upper anchor is h43 (the upper log ends at 44). Beyond 51 these two bounds are multiplied by the same lambda at each step. This proves all lengths and the equality condition. No extrapolation of finite experimental trends.

## 4. Replay and status

- Lower exact source [count_ferrers118.cpp](../sims/count_ferrers118.cpp), CI [49429381138, job 152150217233](https://github.com/FlareZ123/sniper/actions/runs/49429381138/job/152150217233), head ed8f01a96c59bdb2da2f1cc29e4631615d3b0eb3. This workflow's original stricter target 4649/200 was not attained, so job conclusion is failure of that target, not a row-computation failure. Its complete exact log proves the weaker target at h51. The second lower L13,K4,old2 had a smaller rate and is unnecessary.
- Upper exact source [rate_ferrers118.cpp](../sims/rate_ferrers118.cpp), CI [49430277009, job 152153297290](https://github.com/FlareZ123/sniper/actions/runs/49430277009/job/152153297290), head b57ca5dd70fb307af3fee22804b6cc04db7580db, PASS upper anchor=43.
- Exact pair gate CI [49431044023](https://github.com/FlareZ123/sniper/actions/runs/49431044023), head 5d6d11bccce188bb23ab936854b553695975406c, PASS m23..51 with min ratio >1044123/1000000. The stronger generic checker on [49431112549](https://github.com/FlareZ123/sniper/actions/runs/49431112549), head 3eb87a1c32151717cca014cba4049d5f3beee0a3, PASS every m12..51.

From the problem directory:
```sh
g++ -O3 -std=c++17 -fopenmp sims/count_ferrers118.cpp -o /tmp/lower
OMP_NUM_THREADS=4 /tmp/lower 24 10 12 5 0 0 2 0 1 4649 200 70 > lower.log
g++ -O3 -std=c++17 -fopenmp sims/rate_ferrers118.cpp -o /tmp/upper
OMP_NUM_THREADS=4 /tmp/upper 24 11 11 5 0 0 2 0 -1 929 40 70 > upper.log
python3 sims/verify_count_pair118.py 24 lower.log upper.log 929/40
```

These are exact integer native computations with literal semantic oracles and a mathematical bridge; the billion-state runs are not end-to-end Lean kernel certificates. A91/A51 already established the signed count-growth method for earlier adjacent meters; the contribution here is the new n24 instance with streamed Ferrers rate witnesses. No independent review or novel-original count is asserted.
