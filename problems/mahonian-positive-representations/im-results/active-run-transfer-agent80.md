# Exact compressed active-run transfer for every narrow MAK correction

Agent 80, 2026-12-13, issue #4169. New algorithmic partial theorem, not a classification of the remaining laws.

## Statement

Let F = M + H on permutations of n >= 4, with M = 32-1 + 31-2 + 1-32 + des (MAK) and H any correction from the full simultaneous 34-dimensional narrow class of [A104](joint-affine-mak-agent104.md). Use its 50 raw table entries W: P,S,T,E,LA,LB,RA,RB (six types each in order 123,132,213,231,312,321) and EP (two endpoint orders). The first/last triples use P,S; all other contiguous triples use T. With a=w_1,b=w_2,c=w_(n-1),d=w_n, the unary tables count E(a,x,d) except x=a,d, LA(a,b,x) except x=a,b, and RA(x,c,d) except x=c,d. LB(a,u,v) counts adjacent pairs except the first, RB(u,v,d) except the last.

For fixed integral W, the whole exact score histogram can be computed in O_W(n^4 (11/5)^n) arithmetic operations and O_W(n^2 (11/5)^n) stored coefficients. At a fixed nonzero q in any field, evaluating the score enumerator uses O_W(n^2 (11/5)^n) field operations, with powers precomputed. Signed scores, including negative scores, are allowed. The same transfer computes the histograms for all n <= N in one sweep with horizon N. By the narrow integral basis theorem this covers every integer-valued narrow F. Unlike the prior grouped-table polynomial transfer (28-dimensional) and the bounded-run low-fibre transfer in [A124](run-event-rigidity-agent124.md), it treats every internal mixed orientation (T132 vs T231 and T213 vs T312) as independent, and requires no bound on run count or score. There is no factorial permutation enumeration. This is a uniform, exact algorithm, not a finite-test sufficiency claim for Mahonianity.

## 1. Rank histories and weight

Read the values x=1,...,n in increasing order and maintain the ordered increasing runs of the permutation. A run is active if it has started and will receive another letter, ended otherwise. There are four events: open a nonsingleton run (O), insert a singleton (S), append without ending (A), and append and end (C). With h active runs a start uses a digit k in [0,h], inserting before all runs for k=0 and immediately after the kth active run for k>0. An append uses k in [0,h-1], selecting active run k+1.

These histories are bijective, provided no active run remains at termination. Indeed the predecessor of a new run among already started runs must be active or absent: if ended, its last value is smaller than the new minimum, and every intervening future minimum would be larger still, making a descent impossible. The prescribed insertion positions preserve the required descents at all ended-run boundaries. Each active run, when ended, has last value larger than the first value of its existing successor, and no new run may be inserted immediately after the ended run. Conversely the increasing-rank histories of any permutation are recovered from its unique maximal increasing runs.

The MAK increment at rank x is k plus x-1 on each start event. For completeness, from M = sum over descents u>v of (v + number of later letters strictly between v and u), the sum of the bottom ranks minus one counts all smaller ranks for every descent bottom. Descent bottoms are the run minima other than the first run's minimum a. The digits sum the following comparisons: for each letter x, count all active runs preceding its run. A preceding run contributes if its minimum is smaller than x and its maximum is larger than x. For each descent u>v joining such a preceding run to its successor, the number of later letters x between its minimum and maximum differs from the later letters x between v and u precisely by the signed change of lower cutoff from v to that run's minimum. Summing these signed cutoff changes telescopes in the run index. More explicitly, writing the run minima m_i, maxima M_i, and lengths l_i, the number of active-before contributions from run i is sum over j>i of # {x in run j: m_i < x < M_i}. The later-embrace contribution at its descent is sum over j>i of #{x in run j: m_(i+1) < x < M_i}. Both cutoffs are <= M_i, and changing the cutoff adds sum over j>i of (#{x in run j: x <= m_(i+1)} - #{x in run j: x <= m_i}). Summing over i, the difference equals sum over j>1 of (1 - #{x in run j: x <= m_1}), since m_j is the minimum of run j. This is (r-1)-(a-1), with r runs. Thus the digit sum equals the embrace sum plus r-a. Adding the sum of x-1 over all r starts gives M. This is the rank-digit identity also used by A124.

## 2. State compression

The stored state consists of an ordered list R of active records and a prefix tag. The prefix tag indicates whether the first physical started run is ended-singleton, ended-nonsingleton, or neither. For each active run store:

* l = 1 or 2, its number of letters read, saturated at two.
* s in {N,A,S,L}, its immediate physical successor among started runs: absent, directly active, ended singleton, ended nonsingleton.
* f = 1 if its current last rank exceeds the minimum of that successor, 0 otherwise (0 if absent).

If s=A the corresponding successor is the next record in R. No ended run need be stored except via the prefix and immediate successor tags. At a start with k=0, the old first physical run is its successor (the prefix tag if ended, else the first active, else absent). For k>0, the successor is the old successor of active run k. The newly inserted active run has l=1 and f=1 if it has a successor; its predecessor, if active, gets successor A with f=0. On a singleton insertion the predecessor instead gets S with f=0. A leftmost active insertion clears the prefix tag; a leftmost singleton sets it to S. On appending without ending, set l=2 and f=1 whenever a successor exists. On ending, remove the record, replacing the A tag of its directly adjacent active predecessor by L without changing that predecessor's comparison bit; when this is the physical first run set prefix=L. These are exact local updates on the stated quotient.

For clarity define the successor's type at the moment of an event: absent; singleton; nonsingleton whose second letter is not yet read; nonsingleton whose second letter is already read. The last case includes ended L and active l=2. This information is always available from the state.

First evaluate T on **all** contiguous triples, then replace the first and last by P and S:
* Whenever an append has old l=2, it completes one 123 within a run.
* A closing event of a nonsingleton with a successor contributes one left-mixed triple (penultimate, final, successor's minimum), of type 231 if f=1 and 132 if f=0.
* A closing event (including a singleton insertion) with nonsingleton successor contributes one right-mixed triple (final, successor's first, successor's second), of type 312 if that second letter has already been read, 213 otherwise.
* There is one 321 for every interior singleton run. Charge T321 at every singleton insertion and subtract it for a singleton first or last run.

In each case the successor is final at the moment of closing, since no new run can then intervene. These four possibilities partition all contiguous triples. In particular there is no need to store second or penultimate numeric ranks.

For LB or RB, let threshold t be respectively a or d, and let (alpha_b,alpha_a,alpha_c) and (delta_b,delta_a,delta_c) be weights of ascending and descending pairs with both endpoints below t, both above t, or crossing t. Let epsilon be the indicator that the excluded incident edge is ascending: [a<b] or [c<d], respectively. For r starts, there are n-r-epsilon included ascending pairs and r-2+epsilon included descending pairs. Among ascending pairs, both-below equals the number of nonstart events x<t; both-above equals the number of nonclosing events x>t. Among descending pairs, both-below equals the number of closing events x<t minus [d<t]; both-above equals the number of start events x>t minus [a>t]. Crossing counts follow by subtraction. Thus the exact weight for this table has initial constant
-alpha_c epsilon - delta_c(2-epsilon) - (delta_b-delta_c)[d<t] - (delta_a-delta_c)[a>t]
and at each event add
(alpha_c if not start else delta_c)
+ (alpha_b-alpha_c)[not start and x<t]
+ (alpha_a-alpha_c)[not closing and x>t]
+ (delta_b-delta_c)[closing and x<t]
+ (delta_a-delta_c)[start and x>t].
The unary tables are direct at each rank from its relative position to the markers; EP is constant. These formulas work with arbitrary signed table weights.

## 3. Enforcing the four boundary ranks exactly

For fixed distinct a,b,c,d, let top=h for starts and h-1 for appends. Impose these digit restrictions (and ordinary digit range):
* At a a start has digit 0, and later starts exclude 0. If a<b, a is O, b is an append with digit 0, and appends strictly between a and b exclude 0. If a>b, a is S, b is a start with digit 0 and starts strictly between b and a exclude 0.
* Closing events before d exclude top; d is a closing at top. If c<d, d is C, c is O or A at top, and every event strictly between c and d excludes top. If c>d, d is S, c is a closing at top, and closings strictly between d and c exclude top.

The leftmost run is the most recently inserted start with digit zero. Its second letter is its first append if nonsingleton, otherwise the minimum of the previously leftmost run, last started at zero. This proves necessity and sufficiency of the left conditions. On the right, the first closing at top permanently freezes the final run. If it is nonsingleton, c is its preceding event, necessarily at top with no intervening top events. If it is singleton d, the first subsequent closing at top freezes the penultimate run, whose final rank is c. These prove the right conditions, including when a run crosses the boundaries of both marked regions. They are the same digit conditions as A124, used here without its grouped-table hypothesis.

The first/last T replacements are local:
* For a singleton a, its prefix is the right-mixed triple if the old first run is nonsingleton, otherwise 321. A singleton a with no successor is impossible in a full word of length >=4.
* For nonsingleton first run, perform the prefix replacement when it closes (active index zero, no ended prefix, rank >a). It is 123 for old l=2; otherwise it is the left-mixed triple. A missing successor in the latter case is impossible for n>=4.
* If c<d, at the closure d the suffix is 123 for old l=2. Otherwise the final run has length two and the suffix is its right-mixed triple with the preceding run. Its type is 213 if that preceding physical run has ended (and hence its last value <d), 312 otherwise. If no predecessor is yet present, one must appear later since n>=4, and its last rank will exceed d. The ended-predecessor test is exactly the prefix tag at active index zero, or the preceding active record's successor tag not equal to A.
* If c>d, the suffix is determined at closure c: a singleton c gives 321, otherwise the left-mixed triple with successor d.

Subtract T321 for each boundary singleton, detected by a>b and c>d. Adding these replacements once at the indicated events gives exactly P and S with T only at internal triples.

## 4. Simultaneous marker chambers and bound

There is no need to enumerate O(n^4) boundary rank tuples. Choose the relative order of a,b,c,d (24 possibilities); after j of these marked ranks have been read, choose whether the next value is ordinary in the jth gap or the next marker (if j<4). Store only j in {0,1,2,3,4}. All digit restrictions and unary/pair increments depend on this marker comparison information, not actual ranks. The x-1 term in the MAK charge uses the current sweep layer. Every terminal state has j=4, no active runs, and a nonempty ended prefix. Each accepted history determines a unique permutation and boundary tuple; conversely each permutation gives exactly one such history. Thus summing over chambers gives the literal enumerator, not a relaxation.

At horizon n, discard h>n-x at layer x and j+(n-x)<4. The number of possible active lists satisfying that resource bound is at most 2504 (11/5)^n before accounting for j and the 24 chambers. To see this, assign to each active record a cost l+1 (at least l past letters plus a distinct future closing letter), plus 1 or 2 if its successor is an ended S or L. These extra letters are distinct, since a physical run can be immediate successor of at most one active run. Sum of costs is <=n. The nonabsent-successor alphabet (two possible bits) has weighted size
A(z) = 2(z^2+z^3)(1+z+z^2).
An absent-successor record (only possible last) has size B(z)=z^2+z^3. There are at most three prefix tags. Dropping all other constraints only enlarges the state count. At z=5/11,
A=160800/161051 <1, B=400/1331,
and the generating weight of the enlarged set is at most 3(1+B)/(1-A)=628353/251 <2504. Each state of cost <=n contributes at least z^n. This proves the claimed envelope, with at most a constant factor 120 for marker chambers and progress.

At each of n ranks there are O(n) possible event/digit pairs per state. Direct coefficient propagation is exact addition of shifted Laurent polynomials; every partial exponent lies in a fixed O_W(n^2) interval. Multiplying by q^weight instead gives a field evaluation (nonzero q). List operations in the Python reference cost O(n) in an unoptimized representation, so the arithmetic-operation bound above is for coefficient/field operations, not a wall-clock bound; packed or persistent list keys can avoid an additional linear state-manipulation overhead. Exact coefficient bit sizes are O(n log n + n) by the total permutation count bound (partial histories are at most (4n)^n times the marker choices). The same transitions with horizon N can collect every terminal layer from 4 to N, since pruning excludes no history of length <=N. This transfers signed tables without any approximation or inference from a finite sample.

## 5. Reproduction and limits

Reference implementation: [mak_active80.py](../sims/mak_active80.py). Run python mak_active80.py --maxn 8 --dpmax 8. Exact local replay passed all 46,224 permutations of orders 4..8 for a fixed arbitrary signed vector of all 50 coefficients (seed 80124169). It independently computed literal feature counts and MAK, compared each rank history, all fixed-marker histograms and modular values, and the 24-chamber aggregate histograms and modular values. This deliberately distinguishes all six internal triple types. No numerical fitting or random sampling of permutations is used. [Lean check](../sims/ActiveRun80.lean) with Lean 4.36.0-rc2, --error=hasSorry, passed eight declarations (four axiom-free; the others only propext, Quot.sound, and Classical.choice). This is an exact arithmetic/local-order core, not a formalization of the full combinatorial bijection.

The full narrow simultaneous classification, and all broader positivity questions of #4169, remain unresolved. The new state quotient supplies an exact all-score oracle beyond factorial enumeration and a basis for stronger modular and structural exclusions. No new Mahonian law or original-problem count is claimed here.
