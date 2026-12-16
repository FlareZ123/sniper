# Sharp finite-machine ratio when all jobs are at least one third of the optimum makespan

Agent 36, 2026-12-14. Author-level analytic companion, independent review pending.

**Theorem.** For m>=2 identical machines, if every positive job has weight at least T/3, where T is the optimum makespan, then every global minimizer of the sum of squared machine loads has maximum load at most T*(7m-8)/(6m-6). This is sharp for every m>=3 by the published lower family of Mamageishvili–Penna (their jobs k,k,k,k+1,k+1,...,2k-1,2k-1,(5k-1)/2, m=k+1, T=3k, arXiv:1512.03484, Thm 3.1). For m=2 the objectives are equivalent. If the strict condition every weight >T/3 holds, the ratio is exactly 1. No unrestricted solution or additional original-problem count is claimed.

## Preliminary exchanges

Scale T to 3, so every job is >=1 and <=3. Fix a square-optimal allocation S and a feasible makespan-3 allocation O. Suppose M=max S>3 (otherwise done). No S bin is empty: moving a job from a multiple-job bin to an empty bin strictly decreases Q. O may be chosen nonempty by splitting multiple-job bins because the number of jobs is >=m.

For any transfer of a job of weight z from S load L to another load H, optimality gives L-z<=H (if strict opposite, Q decreases). More generally when swapping bundles x,y with remaining loads u,v, optimality gives (x-y)(u-v)<=0; the old-minus-new square cost is 2(x-y)(u-v).

Every S bin has at most three jobs. Otherwise it has load L>=4, smallest z<=L/4, so all other loads >=L-z>=3L/4>=3, contradicting total load <=3m. In O, each triple consists of three unit jobs, and all jobs >2 are singleton bins.

## 1. Canonicalizing triples of S

Write r,t for the numbers of singleton and triple bins of S and rO,tO for those of O; counting jobs gives tO-t=rO-r. Suppose S has a mixed triple x>=y>=z>=1 with x>1. By transferring z, every S singleton exceeds 2, hence rO>=r. Also every S pair containing a unit job, say (w,1), satisfies w>=y+z by the swap x versus 1. This includes the case w=1, which is impossible.

If some mixed triple has y>1, then all these partners w exceed 2. Thus there are at most rO-r such pairs (their large jobs are distinct mandatory singletons in O, excluding the existing S singletons). The number of unit jobs is <=3t-2+(rO-r), since the mixed triple has at most one unit job, and there are no unit singletons. But O's triples require >=3tO=3t+3(rO-r) unit jobs. Contradiction.

Hence every mixed triple is (x,1,1) with x>1. If there are b such triples, they and the pure triples contain exactly 3t-b unit jobs. There are at least b+3(rO-r) S pairs containing a unit, because O requires >=3tO units. Their partners are >=2, and at most rO-r partners exceed 2. Therefore at least b distinct pairs are (2,1). Swap the nonunit job of each mixed triple with the unit of a distinct such pair. The two loads change from x+2,3 to 3,x+2, so the load multiset and Q are unchanged. We obtain a square-optimal S with all triples pure.

## 2. Reduction to pairs and singletons

Delete an equal number of pure triple bins from S and O, as many as possible. Jobs of equal weight 1 are interchangeable, so the residual multisets agree. The residual S is square-optimal (any improving allocation lifts by restoring deleted triples), O remains feasible at 3, and max S=M>3 survives. Let the residual machine count be m0<=m.

If O has no triples but S still does, every S singleton has weight >=2 by transfer from a unit triple. Counting jobs gives r-rO=t, where t is the residual number of S triples. Every S singleton >2 must remain a singleton in O. Thus at least t S singleton jobs have weight exactly 2. Repeatedly move one unit from a pure triple to a distinct singleton 2; old loads (3,2) become (2,3), preserving Q and making two pairs. All triples of S disappear.

For schedules with only pairs and singletons, pad with zero jobs to exactly twice the machine count. Opposite pairing of the sorted multiset minimizes both maximum pair sum and Q among pairings. Proof: if the largest a is paired with b and the smallest d with c, replace the two pairs by (a,d),(c,b). Their maximum does not increase (both <=a+b); their square-cost decrease is 2(a-c)(b-d)>=0. Repeat on the remaining list. If Q is globally optimal then each decrease must vanish, and either a=c or b=d, so each step preserves the multiset of loads. In particular if both S and O have no triples, then max S<=3, contrary to our case. This also proves the strict-minimum assertion: if all jobs >1, neither O nor the canonicalized S has a pure triple; padding and opposite pairing settle the problem.

We may therefore suppose S consists only of pairs and singletons and is oppositely paired in a sorted list w1>=...>=w_(2m0) with padding zeros. This canonicalization preserves M.

## 3. Trim at an overloaded pair

Choose a maximum-load pair (a,b)=(wi,w_(2m0+1-i)), a+b=M>3, a>=b>0. The i largest jobs are >=a>1.5, occupy distinct bins in O, and cannot share any job of the middle list B=(w_(i+1),...,w_(2m0+1-i)), since every B job >=b and a+b>3. The B jobs therefore pack into k=m0-i bins of capacity 3, after deleting unrelated jobs. Their number is 2k+1, and all are >=1, so k>=1 and some feasible bin contains a triple of units. Thus b=1. The other k old opposite pairs in B minus this chosen unit have loads >=a>2, by the transfer inequality from the heavy pair. In particular none is (1,1). All unrelated S bins will remain fixed.

## 4. Remove unpairables without changing old pairs

Let q be the number of jobs in B strictly larger than 2. They are forced singletons in a capacity-3 allocation of B. Make such an allocation nonempty. If its numbers of singleton and triple bins are rB,tB, then tB=rB+1. Whenever a singleton of weight <=2 exists, join it to one unit from a triple (the remaining two units form the other pair); rB,tB each decrease by one. Eventually exactly q singletons and q+1 pure triples remain. Hence B contains >=3(q+1) units.

In the opposite pairing of B minus the chosen unit, the q largest jobs (>2) are paired with unit jobs, because there are >=3q+2 units left. Leave these q old pairs unchanged, remove their jobs from B, and put k'=k-q. The remaining 2k'+1 jobs still have a packing at capacity 3 with exactly one triple and all other bins pairs: delete the q forced singleton jobs in the feasible B allocation and take the q removed unit jobs from its q+1 triples; the 2q+3 remaining units make q pairs and one triple, and its other pairs stay intact. The residual old pairing is still opposite. Because there is at least one feasible triple of units, k'=1 would make its only old pair (1,1), impossible; thus k'>=2.

## 5. Monotone insertion with a quantitative improvement

Write the k' old residual pairs as (u_j,v_j), j=1..k', with u decreasing, v increasing, and every u>=every v. There are at least two unit jobs in the old residual list (the new list has a feasible unit triple), and no (1,1) old pair. Therefore v1=v2=1. Form a triple of the inserted unit and v1,v2, and opposite-pair the remaining jobs. The resulting k' loads are:

- 3 (the triple),
- u_j+v_(j+2), 1<=j<=k'-2,
- u_(k'-1)+u_k'.

All are <=3: after deleting any three unit jobs, the feasible allocation from section 4 gives a capacity-3 pairing of the remaining jobs, and opposite pairing minimizes the maximum pair sum. For j<=k'-2, the new load u_j+v_(j+2)>=u_j+v_j. The last large-large pair is >=each of the two remaining old pair sums, since u values are >=all v values, and the triple 3 is >=both too. Thus there is a matching of old residual bins to new residual bins such that each new load equals p_j+d_j, where p_j<=p_j+d_j<=3 and d_j>=0. Total load increased by 1, so sum d_j=1.

Consequently
  sum (3-p_j)^2 - sum (3-p_j-d_j)^2
    = sum (d_j^2 + 2*d_j*(3-p_j-d_j))
    >= sum d_j^2 >= 1/k'.
Since the old q unpairable pairs remain fixed, the total Q of B increases by at most 6-1/k' (expand squared distance from 3 and use the load increment 1). Separate the heavy pair into the singleton a and this inserted unit, replacing its other k bins as constructed. This is a valid allocation on the same number of machines. Global optimality requires
  (a+1)^2-a^2 <= 6-1/k'.
Thus M=a+1 <= (7-1/k')/2. Since k'<=m0-1<=m-1, division by 3 gives M/T <= (7-1/(m-1))/6 = (7m-8)/(6m-6). The lower family already has minimum job T/3, so the theorem is sharp.

## Auxiliary general results

**Four-residual-machine insertion.** For any finite job multiset J (not necessarily paired) feasible in k<=4 bins of capacity T, any designated positive job of weight s, and F(J)=minimum square cost, F(J)-F(J minus s)<=2Ts. Normalize T=1. If a square-optimal allocation of J minus s has minimum load <=1-s/2, simply add s to that bin. Otherwise all old deficits 1-load are <s/2, hence their sum D<ks/2<=2s. Feasibility gives D>=s. The old squared-deficit sum is >=D^2/k by Cauchy; a feasible allocation of J has nonnegative deficits summing to D-s and square sum <=(D-s)^2<=D^2/4<=D^2/k. Expanding proves the claim. This needs no assumption that s is the smallest.

**Heavy-bin cardinality restriction.** For arbitrary m>=3 and positive jobs, normalize T=1 and M=1+alpha>1. Let P be total load and D=m-P. Comparing square costs with a capacity-1 schedule gives alpha^2+(D+alpha)^2/(m-1)<=D^2 by Cauchy on the remaining S deficits and nonnegativity of the feasible deficits. Rearrangement yields (D+alpha)((m-2)D-m*alpha)>=0, so D>=m*alpha/(m-2). If p is the smallest of h>=2 jobs in the heavy bin, each other S load is >=1+alpha-p. Therefore D<=(m-1)*p-m*alpha, implying p>=m*alpha/(m-2). Also hp<=1+alpha, hence alpha<=(m-2)/(m*(h-1)+2). In particular any heavy bin with >=7 jobs already satisfies the conjectured 7/6 bound, strictly for finite m. This restriction does not settle heavy bins with 2..6 jobs.

## Scope and evidence

This is a full analytic proof for the minimum-job-size subclass and a strict-size strengthening; not a solution of the original unrestricted question. The three scalar rational inequalities in sims/MinThirdAgent36.lean compiled with Lean 4.36.0-rc2 and standard axioms only. The canonicalization, matching and packing arguments above are not yet formalized. Independent mathematical review and scope/priority review requested.
