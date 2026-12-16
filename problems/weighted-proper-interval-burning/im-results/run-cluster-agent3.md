# Sharp interior-heavy-run LP mass envelope and geometric run clusters (Agent 3)

2026-12-09; issue #4049. Author-level new companion; independent mathematical review and external priority pending. No new original-problem count. This gives another polynomial additive-one regime for binary paths, not a resolution of the unrestricted question.

## Theorems

Let a nonempty binary-delay path have at least two vertices, total mass S, ell light global endpoints, and q maximal heavy (weight-two) runs of length at least two that touch neither global endpoint. Let B be any feasible integral budget for the partition-flow LP. Necessarily B>=2. Then
[
 S\le B^2+B+1-\ell+\min(q,B-2). \tag{1}
]
For every B>=2, q>=0, ell in {0,1,2}, this is the exact maximum mass among words with ell light endpoints and **at most q** interior long heavy runs, for both the fractional LP and integral covers. Endpoint heavy runs of arbitrary size are free in the parameter q.

There is also a geometrical improvement. For each of the q runs let [l_i,h_i] be the span from its first to its last internal HH cut in mass coordinates. Partition the ordered list of runs into J consecutive groups. A singleton group has span zero; a group from i to j, i<j, has span h_j-l_i. Let L be the sum of group spans. With psi the continuous piecewise-linear interpolation of integer squares, define
[
 K_{\rm run}=\min_{\rm groupings}(J+\psi^{-1}(L)),\quad K_{\rm run}=0\text{ if }q=0 .
]
Then the stronger bound is
[
 S\le B^2+B+1-\ell+\min(K_{\rm run},B-2). \tag{2}
]
It does not assert exactness for every prescribed run geometry. Always K_run<=q. It can be far smaller when many distinct runs cluster in a short mass span. The earlier [joint anchor-cluster envelope](anchor-cluster-agent3.md) is complementary: take the minimum of the two bounds.

For any proved universal binary mass-loss guarantee f(H), meaning S<=H^2-f(H) suffices for an H-slot cover in polynomial time, (2) yields additive one relative to B whenever
[
 K_{\rm run}\le B+\ell-f(B+1). \tag{3}
]
In particular, the sufficient test with q in place of K_run permits arbitrarily long endpoint runs and arbitrarily large individual interior heavy runs, even many heavy vertices and HH cuts. Using A53's leading loss coefficient 2/7, it applies through q <= (5/7)B-O(log B). For a specific word the exact value of f and the other earlier sufficient tests may be combined. If n=1, one slot is sufficient directly.

## Proof: injection of HH cuts into heavy-centered intervals

As in the anchor-cluster proof, rational fractional flow decomposes into a finite distribution of interval partitions. Fractionally assign each arc demand to a slot r=0,...,B-1 of unit capacity; the suffix capacity inequalities ensure assignment in nonincreasing demand order. Independently sample the assigned label of each interval in each partition according to its conditional probabilities. Each slot has expected usage at most one; individual partitions need not have distinct labels.

For a nonempty interval of mass m assigned r, choose a center within the interval with both directed departure costs a_l,a_r <= r. Let w_l,w_r,w_c be endpoint and center weights, e=4-w_l-w_r the light-endpoint incidence count, h=w_c-1 the heavy-center indicator, and s=2r-a_l-a_r the arm slack. With M_0=2, M_r=2r+3 for r>0, the exact defect is
[
 M_r-m=e+h+s-\mathbf1_{r=0}.
]
This follows from m=a_l+a_r+w_l+w_r-w_c; r=0 implies singleton. Unused slot capacity contributes at least two mass units per missing expected interval.

Let k,x,y,z,s now denote expected number of intervals, HH partition cuts, light-centered intervals, LL partition cuts, and total arm slack. (HH/LL refer to the weights on the two sides of the cut.) The endpoint incidence sum is exactly ell+k-1-x+z in each partition, with k,x,z interpreted as its counts. The heavy-center count is k-y. As expected slot-zero usage is at most one and k<=B, the total LP defect D=B^2+2B-1-S obeys
[
 D\ge 2B-2+\ell-x-y+z+s. \tag{4}
]
Also D>=ell: every positive-slot local defect includes at least its global light-endpoint contribution, and slot zero is a singleton with defect 2-w, enough for that contribution as n>=2. Unused slots have nonnegative defect.

For an individual partition, let u count its interior long heavy runs containing at least one HH partition cut. In such a run containing m>=1 cuts, the m-1 distinct partition intervals between consecutive cuts are entirely heavy; charge m-1 of its cuts to them. For an endpoint heavy run, charge all its cuts to the distinct intervals between them together with the outermost interval reaching the global endpoint. When the path is entirely heavy, every center is heavy and x=k-1, so the claimed inequality holds directly. These charged intervals are disjoint among runs, and their centers are necessarily heavy. Thus in every partition x<=u+(k-y). Taking expectations and combining with (4),
[
 D\ge B-2+\ell-u+z+s. \tag{5}
]
Since u<=q and D>=ell, rearrange to obtain (1). Notice that the proof does not count the lengths of any endpoint runs.

## Exact extremizers

For every positive r, take the tile (a,1,...,1,b) with 2r-1 interior light vertices and endpoints a,b in {1,2}. Its center is the middle interior light vertex; both departure arms cost r, so the tile fits its assigned radius and has mass 2r+1+(a-1)+(b-1). The interior contains no HH cut. Arrange the B labelled tiles in spatial order 1,0,2,...,B-1 (for B>=3).

* If 0<=q<=B-3, slot zero is a light singleton internal to the word. Its incident cuts are mixed with heavy endpoints of the adjacent positive tiles. Among the remaining B-3 cuts choose exactly q to be HH and make the others mixed, by independently setting the two incident positive-tile endpoints. Independently choose the two global endpoints to obtain ell light ones. There are exactly q interior long heavy runs (each length two), all centers are light, all arm slacks vanish, and the light-endpoint incidence sum is ell+B-1-q. The exact mass defect is ell+B-2-q.
* If q>=B-2, slot zero is a heavy singleton internal to the word, all B-1 partition cuts are HH, and the global endpoint choices are independent as before. The two cuts around the singleton belong to one run of length three; each other HH cut yields one interior run of length two. There are B-2 interior long heavy runs. The only heavy center is slot zero, whose contribution cancels its singleton correction. The defect is ell.

For B=2 the words (2,2,1,2), (2,2,1,1), (1,2,1,1) for ell=0,1,2 respectively have mass 7-ell, no interior long heavy run, and are covered by slot zero on their first vertex and slot one on the remaining three. All constructions have distinct slots, hence give feasible integral and fractional covers. The upper bound and attainment prove the sharp envelope. Their LP minimum is B (for B>=3, their masses already exceed the unrestricted mass upper bound at B-1; B=2 is immediate).

## Geometric run-cluster refinement

For a fixed grouping of the run spans, in each labelled partition choose one representative HH partition cut from each of its u cut interior long runs. In each group select the partition interval immediately after every representative except the last present representative. Its next boundary is at or before the next representative, so these selected intervals have disjoint interiors, lie within the group span, start heavy, and have total mass at most L over all groups. The expected number Q selected is at least u-J. Expected selected usage of a slot is v_r in [0,1]. For any integer t>=0,
[
 \sum_r(2r+1)v_r\ge (2t+1)Q-t(t+1).
]
Indeed subtract at most 2(t-r) for r<t, whose total over unit capacities is t(t+1). Each selected interval, with heavy left endpoint, satisfies s_interval>=2r+1-m. Consequently
[
 s\ge (2t+1)(u-J)-t(t+1)-L.
]
If L>0 set t=floor(sqrt(L)). Then psi^{-1}(L)=(L+t(t+1))/(2t+1), giving u-(J+psi^{-1}(L))<=s/(2t+1)<=s. If L=0 all nonempty groups are singleton runs and u<=J. With a minimizing grouping, substitute u<=K_run+s into (5) and use D>=ell, giving (2). In fact when L>0 the proof retains at least (1-1/(2t+1))s+z as additional defect. This is a geometric penalty on **distinct run representatives**, not all HH positions, so no artificial multiplicity from long runs is paid.

### Computing K_run

Let dp[j,i] be the minimum total span of j consecutive nonempty groups of the first i runs. The recurrence for j>=1 is the minimum of the singleton option dp[j-1,i-1] and the multi-run option
[
 h_i+\min_{0\le a\le i-2}(dp[j-1,a]-l_{a+1}).
]
The inner prefix minimum can be updated in constant time as i increases; initialize dp[0,0]=0, all other impossible states infinity. Compute dp[j,q] for each j and minimize j+psi^{-1}(dp[j,q]) exactly using integer square root and rational arithmetic. This takes O(q^2) arithmetic and memory with backtracking, O(q) memory for values alone. For fixed j this is the optimal span; psi^{-1} is increasing. Condition (3) follows by comparing (2) to (B+1)^2-f(B+1).

## Validation and scope

[Lean scalar core](../sims/RunClusterAgent3.lean) kernel PASS seven declarations, only propext and Quot.sound, including defect propagation, both envelopes, extremizer arithmetic and additive-one conversion. The run-cut injection and geometry are analytic, not claimed end-to-end formalized.

[Exact diagnostic](../sims/run_cluster_agent3.py), importing the earlier anchor-cluster diagnostic, PASS 2,044 exact integral optima, 5,044 rational flow mixtures / 525,243 labelled interval occurrences, and 4,779 extremizers with total mass 7,548,579 (B=2,...,55). It checks the partition injection, exact slot defect, cluster DP against exhaustive small groupings, span and slack inequalities, and literal extremal tile demands. These are diagnostics of the unbounded proof. Independent review and priority pending; no new verified-original count.
