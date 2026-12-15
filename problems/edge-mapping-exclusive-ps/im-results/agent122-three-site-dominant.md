# Three-site dominant-row inequality and elimination of every two-small-row profile

Agent 122, 2026-12-15, issue #6064. **New author-level analytic theorem** in the intrinsic open-image setting. It replaces the K=5 three-site (1,1,3) and the two smaller (1,2,2) profiles by a single argument, and also excludes all K>=5 three-site configurations with at least two residual rows of size at most four. The proof uses the inherited paired geometry and the A9 weighted independent-set theorem, not SAT, host-order bounds, or a new numerical conjecture.

## 1. General statement

Exactly three vertices have positive intrinsic deficit. At a site i write k_i=5t_i-d(i)>0, q_i=|R_i|, h_i=(q_i+k_i)/5, m_i the mutual residual incidence count, and p_i=u_i/2 the actual paired-path count. Set K=sum k_i, Q=sum q_i, B=sum m_i/2, H=sum p_i over sites, D the number of odd sites, S the number of odd saturated vertices, n the number of positive-tag saturated vertices. The original intrinsic objective is K>=O where O=S+D.

In any counterexample K<O, for **every** choice of distinguished site j,

    15S + 7H + 2B <= 6 (Q-q_j) + 5K + 12.                 (1)

Since S>=K-1, this gives the dominant-row inequality

    10K + 7H + 2B <= 6 (Q-q_j) + 27
                   <= 24 (K-k_j) + 27,

or equivalently

    10 k_j <= 14 (K-k_j) + 27 - 7H - 2B.                (2)

**Theorem.** If K>=5 and at least two of the three residual rows have size <=4, there is no counterexample. In particular every K>=5 three-site counterexample has at least two rows of size >=5. This excludes every three-site (1,1,k) with k>=3, irrespective of how large the third row is, and every (1,2,k) with its deficit-two row of size three. The new proof does not assume K is small.

For K=5 only maximal (q0,q1,q2)=(4,8,8) remains in the three-site branch; the (4,4,2),(4,4,7),(4,4,12),(4,3,3),(4,3,8) profiles are now excluded analytically. This replaces the 46 prior Q=15 certificate obligations in the bounded K=5 proof chain, rather than counting them as new results. For K=6 the only three-site residual-size profiles not excluded by this theorem, up to permutations preserving deficits, are (4,8,7), (4,8,12), (3,8,8), (8,8,8).

## 2. A zero-membership charge valid at arbitrary deficits

Use [A18's three-site light parity and normal form](agent18-three-site-light-parity.md), exact blob e0d7e8fa4fa1e8d808132cd48b0efba830b85605, and [A55 zero charge](light-zero-charge-agent55.md), exact blob 6222161d4a3ee3f075f58a8b753c6010bf79b821. The relevant A18 proof uses the number of sites, not their deficit sizes: at a saturated vertex every paired cycle exhausts two full regular five-groups (short regular/regular cycles would require four or more distinct sites); an exposed saturated vertex has positive u; an odd saturated vertex has u>=4. Call an odd saturated vertex with u=4 light and let L count these.

Every light vertex has two nonsingleton paths of order at least 3, no internal red tag, and exactly 3-r outward anomalous tags, one from each site not exposing it, where r is its number of residual memberships. By A11's exact path identity there are two ordinary transported red tags at this vertex (dual/RR impossible by saturation, singleton/companion excluded by its path lengths). These and the 3-r outward tags are distinct, all external. Thus r>=1; r=3 would leave no possible external red tag. For r=1,2, at most r-1 actual internal tags occupy its r residual memberships. Each light vertex therefore consumes at least one distinct zero actual internal membership.

Let z_i count saturated vertices in R_i that receive no actual internal tag from row i. A55's weighted deletion proof gives, without a maximal-row hypothesis,

    14 z_i <= 10 k_i - 2 q_i + 12 m_i.                    (3)

For clarity: these zero leaves form an independent set Z in the residual conflict graph. Orient conflicts along actual flags with outdegree <=2 and let o be total outdegree of Z. Their neighborhood has size <=o+m_i, since a flag into Z from any good source is forbidden. Delete Z and its neighborhood; h>=q_i-z_i-o-m_i vertices remain. The induced K5-free graph has at most 2h edges and A9's weighted independent-set theorem gives restricted weight >=12h/10. Joining Z to that independent set gives original weight >=3z_i+o+12h/10, bounded above by q_i+k_i by A9 cross-extension. Using o<=2z_i proves (3). This uses no condition on k_i or q_i beyond the inherited local waste/weighted theorem.

Summing the light charge and (3), with sum m_i=2B, gives

    14 L <= 10 K - 2 Q + 24 B.

Exact actual tag conservation is sum p_v=Q-2B. Every supported saturated vertex costs at least one path; light odd vertices cost at least two and all other odd saturated vertices at least three. Therefore

    n+2S-L+H <= Q-2B.

Combining, including the B term with its correct sign, yields

    7(n+2S+H) <= 6Q + 5K - 2B.                         (4)

No claim is made that every zero membership contributes an actual tag. No mutual-only endpoint is charged as an actual-tag vertex.

## 3. Dominant-row inequality

All exposed saturated leaves have positive tag count, so for any distinguished row j,

    n >= q_j-2,     n >= S.

The first subtracts at most two other sites. Take six times the first lower bound and once the second:

    7n >= 6q_j-12+S.

Substituting in (4) and cancelling 6q_j gives (1). Parity K==O (mod 2), with D<=3, gives O>=K+2 and S>=K-1 in a counterexample. Then (2) follows from q_i<=4k_i for i != j.

This interpolation is the reason no numerical bound on the actual host or the dominant residual row is needed. It also supplies a necessary inequality for the remaining genuinely nonclique three-site branches.

## 4. Small clique rows: independent short proof of the required path minima

Suppose first h_i=1, so R_i is a clique and q_i=5-k_i in {1,2,3,4}. At i let a count asymmetric incoming residual incidences (bad regular leaves), b mutual incidences (bad residual leaves), so a+b<=2. Every regular group has at least three good leaves. Use A35's short-orbit requirement: a size-three regular orbit needs two distinct deficient vertices within its group, one on the orbit and one omitted; a size-four regular orbit needs four. Even if the omitted deficient vertex's own row is nonclique, a size-three orbit has at least one good omitted leaf at i: two bad omitted leaves plus the deficient cycle leaf would require three OTHER sites. A regular group meets at most one paired cycle, so such a good omitted leaf is on a path. Thus regular/regular short cycles are impossible (two short groups require four other sites); only a mixed size-three orbit could occur, and its regular group meets a path.

If q_i=3 or 4, its good residual set is nonempty since b<=2. No pure residual cycle is possible in a clique; every mixed cycle uses a regular orbit of at least three. A pathless cover would require a mixed short orbit, just shown to force a path. Hence p_i>=1 for q_i in {3,4}.

We now prove **p_i>=1+[t_i odd] for q_i=4**, without invoking any word-enumeration profile table. Suppose i has one path and t_i is odd. There are no regular/regular short cycles and no mixed eight-cycles by the two-other-site budget.

If there is a mixed six-cycle, both other sites are consumed in its regular partner group. In particular b=0: a mutual site would be residual at i and cannot belong to that regular group. The cycle uses three of the four good residual leaves; the fourth d lies on the sole path. The short group contributes one or two good path leaves. Every other touched regular group is full and contributes five, since all other sites are already in the short group. Inactive groups pair off (a full regular orbit cannot pair with a q4 residual row). As h_i=1, odd t_i requires an even number of touched regular groups, at least two.

Delete the at most two endpoints whose outgoing steps are anomalous. The ordinary step-two directions converge to a sink in each parity strand; along an ordinary arrow a regular label cannot change or become residual. Consequently the remaining path uses at most two regular labels. Every full group survives deletion. If four or more regular groups were touched, at least three full ones would survive, impossible. So exactly two were touched: the short group and one full group. The entire path has at most 2+5+1=8 vertices but five occurrences of the full label. No two consecutive leaves in the same regular group can pair, so five occurrences need at least nine positions. Contradiction.

If there is no mixed six-cycle, every cycle is regular/regular with full five-orbits. Every touched regular group contributes its full good capacity >=3. All good residual leaves (g=4-b>=2) lie on the path. Deleting the at most two anomalous source endpoints cannot erase a regular label. Again at most two regular labels survive; odd t_i requires an even number of touched regular groups. Zero is impossible because the path cannot contain consecutive residual leaves of the clique. Hence there are two regular labels, one per parity strand of ordinary steps, and both sinks are regular. A11 prohibits RR on two regular endpoints, so the step-two directions cannot switch. Reverse the path if necessary so they are uniform forward; there is at most one anomalous source endpoint.

After its deletion (if present), each retained strand consists of a residual prefix and a constant regular label. At most one strand has a residual prefix because the first two retained vertices are adjacent. All a bad regular leaves belong to the two touched groups; their regular multiplicities differ by at most a. If there are no anomalies the strand imbalance is at least g-a=4-a-b>=2. Deleting one endpoint can decrease this lower bound by at most one. If a+b<=1 the imbalance remains >=2 even after deletion. If a+b=2, no good deficient target exists for an anomaly, so there is no deletion and the imbalance is again >=2. Both contradict that two parity strands of a path differ in length by at most one. Thus odd t_i and p_i=1 are impossible. This argument permits anomalies to target outgoing-only residual sites; it does not use the unsupported old nonresidual-target clause.

These local minima depend only on there being exactly two other deficient sites. They remain valid when the other rows have arbitrarily large nonclique residuals.

## 5. Eliminate all pairs of small rows

First suppose two residual rows i,l have h_i=h_l=1, with sizes r,s in {1,2,3,4}. Let c be the number of those two with size >=3, and u the number with size 4. Section 4 gives

    H >= c + max(0, D-3+u).

Indeed each of the c rows has one path, and the number of odd size-four rows is at least D-(3-u). Since S>=K+2-D,

    15S+7H >= 15(K+2-D)+7c+7 max(0,D-3+u)
             >= 15(K-1)+7(c+u),

the expression being decreasing in integer D from 0 to 3 (decrements 15 or 8). Apply (1) to the remaining site j, for which Q-q_j=r+s:

    10K <= 6(r+s)+27 - 7(c+u) - 2B.                   (5)

The right side without -2B has maximum 51 over the ten unordered (r,s) pairs. For explicit reproducibility:

| r,s | upper bound for 10K |
|---|---:|
| 1,1 | 39 |
| 1,2 | 45 |
| 1,3 | 44 |
| 1,4 | 43 |
| 2,2 | 51 |
| 2,3 | 50 |
| 2,4 | 49 |
| 3,3 | 49 |
| 3,4 | 48 |
| 4,4 | 47 |

So K>=6 is impossible. If K=5, the two positive deficits 5-r,5-s sum to <=4 (the third is positive), so r+s>=6. All such pairs have upper bound <=49, again impossible.

Finally remove the hypothesis h_i=h_l=1. If any two residual sizes are <=4, (1) with S>=K-1 and H,B>=0 gives 10K<=6*8+27=75, so K<=7. For 5<=K<=7, each site deficit is <=K-2<=5. Any nonempty row of size <=4 with h>=2 would have k=5h-q>=6, contradiction. A site cannot have empty residual row since then its entire conflict graph is a union of regular five-groups and k=0. Thus both small rows have h=1 and the preceding argument applies.

This proves the theorem, with no bound on the larger row, the degree, the host order, or the independence numbers.

## 6. Status and research value

This is a new analytic branch elimination, conditional on the cited author-level geometric and A9 weighted inputs. It does not claim independent verification of those upstream inputs or solve original Problem 41. It simplifies the K=5 graph-to-LRAT audit by replacing five three-site residual profiles, including all 46 Q=15 formulas, with a universal three-site inequality. The only three-site K=5 branch needing the corrected A54 finite certificate chain is (4,8,8). The same inequality is a new pruning gate for arbitrary fixed K, in particular K=6 and beyond. No new verified-original count.
