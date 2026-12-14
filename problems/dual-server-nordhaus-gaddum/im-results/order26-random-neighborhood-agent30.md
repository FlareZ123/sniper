# Order 26: random neighborhood splits eliminate 39 further union triples (Agent 30)

**Theorem (conditional on the canonical residual two-color repair recurrence).** In the order-26 seven-server three-anchor branch, (8,4), (11,4), (10,5), (11,5), (10,3) close entirely; (9,4) closes for u>=14 and (10,4) for u>=13. This is 39 additional triples relative to the preceding 54-triple frontier. Only 15 remain, in four degree/pair rows.

## Exact expectation and repair

Use the notation of the [trace-packing proof](order26-low-degree-trace-packing-agent30.md): D is a dominating triple in H, R has 23 vertices, W=N_G(D) intersect R, E=R-W, u=|W|, e=23-u; minimum residual degree d, minimum residual common-pair size l. Choose a minimum residual-degree vertex v with neighborhood T of size d. Every vertex other than v has at least l neighbors in T, while v has all d.

Select D blue, then uniformly disjoint subsets of T of sizes r>=1 red and s>=0 blue, r+s<=7. This uses 3+r+s servers; at most K=7-r-s repairs remain. Let X and Y be the numbers of red and blue deficiencies among white residual vertices. Y is confined to E. A residual vertex outside T other than v misses a color of size k with probability at most

    a_k = C(d-l,k)/C(d,k).

A vertex of T contributes to that deficiency count with probability at most

    b_k = (d-r-s)/d * C(d-1-l,k)/C(d-1,k).

This follows by conditioning on the vertex being unselected and sampling the color uniformly from T minus that vertex. Since v sees red, E[X] <= (22-d)*a_r+d*b_r. If s>0, v sees blue too, and b_s<=a_s. Hence E[Y] <= min(e,22-d)*a_s+max(0,e-(22-d))*b_s. If s=0 simply use E[Y]<=e.

Apply the canonical exact residual repair recurrence `cost(23,7,4,(d,l),3,(2,1),0,3,r,s,x,y)`. Here red deficiencies need not miss any anchor, so p=0; blue deficiencies miss all three anchors, so q=3. If cost<=K the seeds admit completion. For nonnegative rational coefficients alpha,beta, check every integer failure pair (x,y) with 0<=x<=23-r-s and 0<=y<=min(e,23-r-s) satisfies alpha*x+beta*y>=1. If the upper bound on the expected weighted score is strictly less than 1, some choice has cost<=K. No independence of deficiencies is needed. All smaller e follow from the same certificate, because the failure set can only shrink and the expectation bound is nondecreasing.

| d,l | Newly closed e | r,s | alpha,beta | Maximum exact score |
|---|---|---|---|---|
| 8,4 | 5..13 | 3,2 | 1/4,1/4 | 271/280 |
| 9,4 | 5..9 | 2,0 | 1/6,0 | 23/27 |
| 10,4 | 7..9 | 1,0 | 1/14,0 | 61/70 |
| 11,4 | 8..11 | 1,0 | 0,0 | 0 (every failure pair excluded) |
| 10,5 | 4..12 | 1,0 | 1/12,0 | 5/6 |
| 11,5 | 5..11 | 1,0 | 0,0 | 0 (every failure pair excluded) |

For (10,4), e=10, choose any exterior vertex red and D blue. Its closed residual neighborhood has size >=11, so X<=12, Y<=9. The exact recurrence gives cost<=6, closing this further triple.

For (8,4) there is also a short **independent elementary** proof at e<=13: choose r=s=3. Both outside probabilities are 1/14 and both internal probabilities are (2/8)/35. The expected total deficiencies are at most 14/14+2/35+13/14=139/70<2. Thus at most one defect remains for the last server. This proof does not depend on the inherited repair recurrence.

## Terminal (10,3), e=12

Take a residual minimum pair-common set C of size three. It dominates the residual graph because all residual triples have common neighbors. Select C red and D blue. The exact monochromatic repair capacities before and after the first blue repair are 11 and 6 respectively. If C meets E, there are <=11 deficiencies and we are done. Otherwise failure forces every white residual candidate to closed-cover <=5 exterior vertices (a gain of six would leave <=6). The 20 white candidates therefore have <=100 closed exterior incidences in total. The 12 exterior vertices have degree >=10 in R, so their incidences to C total >=11*12-100=32, leaving at most 4 missing incidences of the 36 possible.

Now for each i in C select C-{i} red and i together with D blue. Every W-C vertex (eight in total) is red-deficient for at most one split, since its C trace is nonempty. Each exterior red-private witness costs at least two missing incidences, so there are at most two such witnesses over all three splits. The sum of exterior blue deficiencies is at most four, one for each missing incidence. The total deficit sum is <=8+2+4=14. Some split has at most four defects; select them, yielding ten servers. This closes the last (10,3) union.

## Replay and status

The [exact rational verifier](../sims/verify26_random_split.py) imports the canonical `cost` and `C` functions from the pinned standalone `order27_high_agent30.py` but uses the actual order-26 parameters and exact failure inequalities. The [run output](../sims/verify26_random_split.out) was generated locally with a literal excerpt of these two functions and their recurrence dependencies. It checks all integer failure pairs, not just a minimal frontier, and the terminal incidence arithmetic. No numerical optimization is used.

Author-level proof conditional on the inherited reduction and recurrence, not an independently reviewed full solution. Together with the preceding result, the remaining order-26 b=7 three-anchor triples are:

| d,l | remaining u |
|---|---|
| 8,3 | 10..15 |
| 9,3 | 10..12 |
| 9,4 | 10..13 |
| 10,4 | 11..12 |

All other rows are closed. The 18 six-server singleton rows remain distinct and unchanged. No original-question count changes.
