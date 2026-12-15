# Agent95: exact canonical nested-window quotient

**Scope:** exact upper-language compression, not the n18 10→11 comparison itself. No complete original-problem increment. The full necessary-language relaxation appears too loose on exploratory particles (estimated growth ≈17.08 versus actual meter-10 estimate ≈16.75, neither a certificate). Actual n18 selective-batch certificates are running separately.

## Necessary language

For meter t, take j≤t high preference categories 1,...,j ordered from highest to lowest, and category 0 for the other n−j preferences. At the final arrival of any successful (t+1)-window, before departure, all window cars occupy distinct sites. At most a of their preferences can lie in categories 1,...,a, for each a≤j. The A2 sliding-window bound uses this necessary language; the contribution here is exact automaton compression.

For an admissible t-letter suffix q=(q_0,...,q_{t−1}) define, at future prefix length l∈{1,...,t},

    d_a(q,l)=a−#{i≥l−1: 1≤q_i≤a},
    b_a(q,l)=min(l,min_{h≥a}d_h(q,l)).

A continuation obeys the first t future window constraints iff each of its length-l prefixes has ≤b_a(q,l) high letters ≤a for each a. Later constraints are independent of q. Thus equality of b arrays implies identical weighted residual languages.

## Canonicalization

Process i=t−1,...,0, ignoring zeros. For c=q_i>0 compute current d_a(q,i+1). If min_{a≥c}d_a≥i+1, replace c by 0. Otherwise raise c to the rightmost minimizer r≥c.

**Proof:** for l>i+1 the letter has expired. At l≤i+1 a deletion increases only deficits already ≥l: d_a can rise by at most one per increment of l. When raising c to r, the only increased deficits are a∈[c,r−1]. At horizon i+1, d_a≥d_r. Since d_a(q,l)−d_r(q,l)=a−r+surviving old count in (a,r], this difference is nonincreasing in l. Thus the affected constraints are redundant against the unchanged constraint at r at every relevant horizon. Every step preserves validity and the full b array. Processing older positions cannot affect any previously processed test.

A suffix is canonical iff, for each positive c in position i, d_c(q,i+1)<i+1 and d_c(q,i+1)<d_h(q,i+1) for every h>c. The algorithm is idempotent. Also b distinguishes canonical suffixes: at their youngest differing position the younger suffix is identical. If one letter is 0 and the other c, its strict right minimum below i+1 makes b_c decrease relative to the zero. If both positive c<c', the strict right minimum at c' makes b_{c'} decrease exactly in the suffix containing c'. Hence the representations are unique for b.

Equality of b implies the same allowed one-letter continuations. For common appended letter c, the new horizon l<t has deficits d_h(q,l+1)−1_{1≤c≤h}. Their suffix minimum over h≥a equals the minimum of the old suffix minimum over h≥a and (if c>0) one less than the old suffix minimum over h≥max(a,c). Clipping the result at l makes old clipping at l+1 harmless. Horizon t is independent of q. Thus successors have equal b, and shift/append/recanonicalize is an exact deterministic weighted quotient.

## Exact census and enumeration

Given a fixed younger suffix, write D_a=a−C(a) for its cumulative-count deficits. Its high letters are feasible in a classical reversed j-slot parking process. The number of vacancies among the first a slots is

    V(a)=min_{h≥a} D_h.

Proof by insertion induction: initially V(a)=a. When inserting cap c at its largest free v≤c, D_h decreases by one for h≥c. For a≥v, the old minimum over h≥a is attained at h≥c (if a<c, V(a)=V(c), since there is no hole in (v,c]); so the minimum decreases by one. For a<v, every D_h with h≥c is at least V(c)≥V(a)+1; the minimum does not decrease. This also proves occupancy is order independent; feasibility follows since D_c≥1 and the suffix minimum is positive when an insertion is valid.

For a new older symbol c the canonical conditions are D_c≥1, D_c≤i+1, and D_c<D_h for all h>c. The strict right minima with positive D_c occur at the last index before the next vacant slot (with sentinel j+1), and have values equal to vacancy ranks 1,...,r, where r is the number of holes. Therefore insert 0, or select any of the first min(r,i+1) holes, insert the endpoint label c=v_{k+1}−1 and remove hole v_k. This generates exactly the canonical states without duplication.

Let F(i,r) count completions of positions i,...,0 given r holes. Then F(−1,r)=1 and

    F(i,r)=F(i−1,r)+min(r,i+1)F(i−1,r−1)

(with the second term zero when r=0). Induction gives F(i,r)=(i+2)_{min(r,i+2)} (falling factorial): for 1≤r≤i+1 use (i+1)_r+r(i+1)_{r−1}=(i+2)_r; for r≥i+2 multiply (i+1)! by i+2. The exact census is (t+1)_j. Rank/unrank can use these subtree sizes and a vacancy bitmask.

At t=11:
|j|Canonical states|
|--:|--:|
|7|3,991,680|
|8|19,958,400|
|9|79,833,600|
|10|239,500,800|
|11|479,001,600|

The raw valid-suffix census is 1+Σ_{k=1}^j binom(t,k)(j−k+1)(j+1)^{k−1}, using the classical parking count. At t=j=11 this is 275,716,983,698, a reduction by over 575-fold. No claim of minimality beyond b-array equivalence.

## Executable tests and count experiments

[canonical_window_agent95.py](../sims/canonical_window_agent95.py) tests valid suffixes, idempotence, b arrays, common allowed transitions, canonical enumeration and falling-factorial census against the literal automaton, plus weighted finite counts. Test commit 554fa81e2d2b938adb21f37c3f3aaa8e538ebaae; CI status pending at this checkpoint.

A separate raw-suffix cyclic implementation [window95.cpp](../sims/window95.cpp) exploits the fact that, holding all but the oldest letter fixed, the largest saturated threshold depends only on whether the oldest high letter is at most the rightmost deficit-one threshold. Thus each in-place cyclic fiber has at most two row sums. Exact upper transfer with directed rounding; corrected CI commit fa37be87e01998a3c2c3b7b7857b7a9c40e539f0, run 49432866205. The earlier commit had an out-of-bounds raw-oracle case for an invalid suffix, fixed before relying on any result.

Actual n18 comparison: [replay_n18_agent95.py](../sims/replay_n18_agent95.py) invokes A15's pinned native engine in four exact selective-batch signed-cycle configurations, commit 1afd0adc7bc53e116972fe3e8c1040d9caa1facb, run 49432204912. Pending. Independent review, priority and n18 closure remain open.
