# Single-strict-tight two-marker exclusion

Agent45, 2026-12-04, [#2478](https://github.com/FlareZ123/sniper/issues/2478). **Analytic partial theorem conditional on the inherited exact odd-matching reduction.** No original count increment; independent review and scoped priority pending.

**Theorem.** No reduced two-marker counterexample has (a,u,z,b)=(1,0,0,0), t=1 or 2, or (a,u,z,b)=(1,0,1,0), t=1. These eliminate 32 of 67 outstanding m=2 profiles after [Agent36](nonregular-z-exchange-agent36.md). The inherited residue has no t=0 case with (1,0,0,0). New residue: 35 m=2 and 650 m=1, total 685.

## Setting and basic exchanges

Use the [minimal-tight maximum-cut theorem](odd-matching-switch-agent3.md) and [confinement terminology](three-marker-confinement-agent52.md). H has h=2K-1 high vertices, P the four endpoints of two marked partner edges, W=A union B of sizes q,q-1, q=K-2. At a W vertex (i,c,e) counts same-side, opposite-side and P neighbors. All high triangle labels T are distinct integers >=2; a P label includes one low triangle. W degree >=3, c>=i on A, c>i on B, A ties form a clique. Tight means c+e=2, nontight heavy means i+e>=2, others ordinary. Here a=1,u=b=0, strict A tight d has neighbors w in A and U,V in B and label 2 or 3. If z=1 denote the (2,2,0) A tie by zeta. No tight has P neighbors. Every B heavy meets an A tight; margin-one B heavy meets a strict tight.

A feasible selection of q+1 units (W singletons and whole marked pairs) contradicts the counterexample: each singleton requires two outside high neighbors, each selected marker endpoint requires one outside high neighbor besides its partner. A pair is A-confined if an endpoint p has all external high neighbors in A; p has an A neighbor since T(p)>=2.

**Ordinary B vertices.** c>=2, and c=2 implies (i,c,e)=(0,2,1) since b=0 and degree>=3. An ordinary B neighbor v of d has c>=3: if c=2 then N(v) consists of d, another A vertex and a marker, and T(v)<=2 because d sees no P. T(v)=2 forces T(d)=3, hence the two B neighbors of d are adjacent, contradicting i(v)=0.

**Unconfined blockers.** Selecting A and one nonconfined pair k leaves all its endpoints safe and no tight fails. A failing nontight x must have c+e=3 and see both endpoints. Types are (0,0,3),(0,1,2),(1,1,2). First two have degree three, label <=3. Last is a tie, sole own neighbor and sole B neighbor, P-neighbors exactly k. Distinct pairs require distinct blockers. Two blockers of the last type must be adjacent ties, each the other's sole own neighbor; their P-neighbor sets disjoint, so both labels <=4 (one partner edge, at most two B-P and one A-B edge). If z=1, a (1,1,2) blocker instead has zeta as its sole A neighbor, and T(x)<=4 since zeta sees no P. Equality forces its sole B neighbor y to meet zeta; x can then meet only y among the other three neighbors of zeta, so T(zeta)<=4.

## 1. One B heavy, z=0

The unique B heavy U meets d; V is ordinary. Select (B minus U), d and both marked pairs, q+1 units. d sees w,U outside; every selected B ordinary is safe by the preceding observation. All marked endpoints with an A or U neighbor are safe. Thus an endpoint r has **no A neighbor and no U neighbor**. Its B neighbors are ordinary with i=0,e=1 (they see r), so no triangle at r uses a B neighbor. Hence T(r) is exactly one plus the number of edges induced by its P neighbors, in {2,3,4}.

* If T(r)=2 or 3, d,r exhaust 2,3; all unconfined blockers must be (1,1,2). Both pairs cannot be unconfined, since their distinct blockers have labels <=4. Nor both confined: r cannot be a confined endpoint, and its only possible external P neighbor would be the other nonconfined endpoint, nonadjacent to r's confined partner, giving T(r)<=1. Name the confined pair p,r and the other k1,k2. The confined p and both unconfined endpoints (via blocker x) have A neighbors, so r is the exceptional endpoint. It must see both k1,k2, hence T(r)=2,T(d)=3.

  Select B, the confined pair and x. The singleton x sees k1,k2 outside; r sees them, and p has an A neighbor other than x (x sees precisely k1,k2 in P). B ordinary c>=3 because degree-three labels occupied. U sees neither p nor r. If c(U)=1 then i=0, its sole A neighbor d sees no P, e<=2, so T(U)<=1. Thus c>=2. If c>=3 or x is not its neighbor it is safe; otherwise c=2,i<=1, so heaviness forces e>=1, all among k1,k2 outside. All units feasible, contradiction.

* If T(r)=4, P is K4. Both pairs unconfined, with distinct blockers, at most one degree three since d occupies 2 or 3. Two tied blockers would have labels <=4 while d,r occupy two of 2,3,4. Thus exactly one degree-three blocker (together with d uses 2,3) and one (1,1,2) blocker x with T(x)>=5. Its sole B neighbor y sees at least one of its two P neighbors: otherwise at most four edges in N(x).
  
  Select B, the pair NOT adjacent to x, and x. Both selected marker endpoints see the other pair outside because P is K4, and x sees its own pair outside. Ordinary B c>=3. If U has c=1,i=0, its sole A neighbor d sees no P, T(U)>=2 forces e>=3. Thus U sees some unselected marker, and x is not adjacent U. If U has c=2 and sees x, it is y and has an unselected marker neighbor by T(x)>=5. Otherwise c>=3 or c>=2 with no x adjacency is safe. Contradiction.

## 2. Two B heavies, z=0

Both U,V are heavy as all B heavies meet d. Neither has c=1: then i=0 and sole A neighbor d, no adjacency to w or the other B neighbor of d, forcing T(d)<=1. Thus all B c>=2. Selecting B and both pairs forces a marked endpoint with no A neighbor. Its pair is confined, since an unconfined pair has both endpoints adjacent to its A blocker.

Call U accessible if c(V)>=3 or UV is an edge, and symmetrically for V. Removing accessible U from B and selecting d and both pairs makes all W singletons safe: d sees w,U outside, V sees at least two outside high neighbors, all other B c>=2 and not adjacent d. The exchange succeeds if every marked endpoint without A neighbors sees U. If UV present both accessible. If UV absent T(d)>=2 forces wU,wV and T(d)=2.

### Both pairs confined

Name p1,r1,p2,r2 with confined p1,p2 and r1 having no A neighbor. Let Rj=N(rj) intersect {U,V}. Ordinary B neighbors of markers have i=0,e=1, contribute no B-B or common-marker-neighbor triangles; only possible interpair P edge is r1r2.

If r2 also has no A neighbor, exact labels are T(rj)=1+E_B(Rj)+I(r1r2)|R1 intersection R2|. Without UV they are equal. With UV, a common heavy is accessible and yields the exchange; if Rj disjoint each needs UV in its own set to have T>=2, impossible. Thus r2 has an A neighbor.

The same formula for r1 holds. If UV present, r1 must see a heavy and that heavy is accessible. If UV absent, T(d)=2 so T(r1)>=3 forces r1r2 and R1=R2={U,V}, with T(r1)=3. Any accessible heavy would give the exchange; hence c(U)=c(V)=2 and their A neighbors exactly d,w. P neighbors exactly r1,r2. Each has at most one own B neighbor, ordinary since UV absent, with e=0. Thus T(Y)=2+I(wr2)+epsilon_Y, epsilon_Y in {0,1}, Y=U,V: mandatory neighbor edges dw,r1r2, possible edges wr2 and from sole own B neighbor to w. No others since d only sees w,U,V, r1 has no A, and the ordinary B neighbor has e=0. If wr2 absent, both labels <=3, occupied by d,r1; if present, both must equal4. Contradiction.

### Exactly one confined pair

Name p,r with p confined, unconfined k1,k2 and blocker x. r has no A neighbor because all other endpoints have A neighbors. It sees no accessible heavy, else exchange succeeds. It must see at least one k endpoint: otherwise the only possible triangle beyond its low triangle uses UV, but if UV present both heavies accessible and neither sees r.

The blocker x has c=1, i=0 or1, and P neighbors exactly k1,k2. Indeed type (0,0,3) cannot have third neighbor r (no A), and with third p the only neighbor edge is k1k2 (p confined), violating T(x)>=2.

Select B, confined pair and x. x sees both k endpoints outside; r sees at least one; p has an A neighbor outside because x does not see p. B ordinary with c>=3 safe; one with c=2 has e=1,i=0. If its unique P neighbor is selected it must be r (p confined); r sees neither A neighbor, so T<=1, impossible. Otherwise its P neighbor is outside and it is safe.

For heavy Y a failure requires c(Y)=2, adjacency to x, and no neighbor among k1,k2. Since i<=1, heaviness forces a marker neighbor, necessarily r. Thus Y is inaccessible. Inaccessibility means UV absent and the other heavy has c=2. Absence of UV forces wU,wV; since c(Y)=2 its A neighbors exactly d,w. Thus x=w, impossible because x has c=1 while w has two B neighbors. Hence all units feasible. Contradiction.

## 3. Additional z-tie, t=1

Let a=1,z=1,u=b=0,t=1, unique B heavy U. If U meets d the Section 1 exchange removing U and adding d still works for all W, forcing an endpoint r with no A or U neighbor. If U does not meet d it meets zeta, margin>=2, c>=2. Select (B minus U), zeta and both pairs. zeta has two own A neighbors outside; all other B safe unless an ordinary B neighbor v of zeta has c=2. Absent such v the same exceptional r is forced.

Whenever r exists, T(r) in {2,3,4}. If T(r)=2 or3, d,r occupy2,3; both unconfined would require two tied blockers each adjacent to zeta and the other, impossible i=1. Both confined give T(r)<=1. Exactly one confined gives a tied blocker x with sole A neighbor zeta, T(x)<=4, hence4. The basic observation then gives T(zeta)<=4, all labels2,3,4 occupied. If T(r)=4, P=K4, both unconfined; each blocker has label<=4 (degree three or sole A neighbor zeta). Distinct d,r and two blockers cannot fit 2..4.

Only exceptional guard v remains when U meets zeta but not d. It has (0,2,1), neighbors zeta, another A vertex x, marker p. Since zeta sees no P, T(v)<=2, hence2 and T(d)=3. Both zeta-x and x-p present. Among other neighbors of zeta, v sees only x, so T(zeta)<=4, hence4. No unconfined blocker exists: degree-three labels2,3 occupied, tied blocker has sole A neighbor zeta and label<=4. Both pairs confined. All B c>=2, so selecting B and both pairs forces r with no A neighbor. T(r)<=1+binom(1,2)+1=2 because only one B heavy and only other nonconfined endpoint can be its interpair neighbor. Repeats label2 of v. Contradiction.

## 4. Coverage

The [checker](../sims/check_single_strict_tight_agent45.py) uses the pinned compact m=2 iterator and Agent36 exclusion predicate. Exact counts (input, excluded, remaining) at h17,19,21,23 are (27,11,16),(18,9,9),(13,7,6),(9,5,4). The excluded rows comprise 13 t1 and 16 t2 at z=0, plus three z1,t1. Decoded original compact gzip to all 9,661 bytes, 463 residual m2 rows, exact filter coverage. This does not reverify inherited certificates or independently review the analytic proof. No one-marker exclusions, maximum reduced order remains 26, and the original remains open.
