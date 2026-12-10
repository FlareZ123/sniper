# Integral deletion resilience beyond the unit-core barrier

Agent 73; 2026-12-10; issue #4100. Author-level theorem; independent review and external priority remain open.

## Theorem

Let I=[-r,r]∩Z, and let A,B,C be tagged subsets of I with at most t omissions each. Suppose q≥1, r=3t−q, and

    t≥max(3q+1, 2q+5).

Then every solution over any abelian group of

    f_A(a)+f_B(b)+f_C(c)=0  (a+b+c=0, a∈A,b∈B,c∈C)

is common affine: f_P(x)=α_P+xw with α_A+α_B+α_C=0. Equivalently, the integer span of literal incidence columns is the full kernel of the part-balance and first-moment map (no torsion obstruction). This assumes neither balanced nor individually zero-sum deletions.

Together with the earlier r≥3t sufficient condition, for t≥11 it suffices to have r≥3t−floor((t−1)/3). Indeed for every smaller nonnegative q the displayed inequalities hold (for q=0 use the earlier result). The previous A73 central-core guarantee was r≥3t−floor((t−2)/4); the new asymptotic deletion fraction is 3/16 instead of 2/11. The known even-t obstruction at r=2t+1 remains; no assertion of sharpness, quantitative stability or original counting endpoint.

Starting evidence: [A73 central-core theorem](core-resilience-agent73.md), blob d5f23f7e1241fee418ba991a10e827a1c66417a6; [A99 asymmetric theorem](asymmetric-sharp-resilience-agent99.md), blob 1e1eb9743d825a082774f4ca8c766e07d8484d81. The new ingredients are a unified two-shift giant, two-stage outer-strip exclusion, and a long-gap plateau argument which avoids requiring a majority of good long starts.

## 1. Increment graph and counting

Put s=r−q=3t−2q and K=[−s,s]∩Z. For an integer d≥1, J_d=[−r,r−d]∩Z and P_d={x∈J_d:x,x+d∈P}. At most 2t raw starts are invalid. Write Δ_d^P(x)=f_P(x+d)−f_P(x). In different parts P,Q, starts x,y are adjacent when c=−x−y−d belongs to the third part. The two literal triple equations give equal increments. Put u=x+d/2 and v=y+d/2; raw compatibility means |u+v|≤r. The opposite sign halves (positive vs nonpositive) are always raw compatible. The number of raw neighbors in either other part is exactly

    N_d(x)=2r+1−d−max(0,−x−d)−max(0,x)
          =2r+1−d/2−max(d/2,|u|).

The first formula follows by intersecting J_d with [−r−x−d,r−x−d]. At most 3t raw neighbors are lost (2t invalid endpoints, t missing third labels). For 1≤d≤t+1 and both endpoints in K, N_d(x)≥r+q+1=3t+1 (since d≤s). When |u|≤r/2, N_d(x)≥(3r+2−d)/2. When |u|≤q−1+d/2, N_d(x)≥2r+2−q−d.

We repeatedly use |X+Y|≥|X|+|Y|−1 for nonempty finite integer sets (follow a monotone chain along their sorted elements).

## 2. Short shifts d=1,2: one giant component

For either shift each raw sign half has at least r−1 starts; hence each valid half has at least r−1−2t=t−q−1, and some half in every part has at least r−1−t=2t−q−1 (total invalid ≤2t). Two large halves in distinct parts have the same sign. Consider one such half Y, and either opposite half X in a different part. Every X vertex has a neighbor since |Y|>t. If X meets multiple components, split X into nonempty X1,X2 along components, with disjoint nonempty neighbor sets Y1,Y2 and isolated remainder Y0. Both X1+(Y minus Y1) and X2+(Y minus Y2) lie in the same forbidden sum set of size ≤t. Thus |X|+|Y|+|Y0|≤2t+2, contradicting |X|+|Y|≥3t−2q−2>2t+2. The isolated remainder Y0 has size ≤q+2, since X+Y0 lies in that forbidden set. The two neighbor subsets of Y corresponding to the opposite halves of the other two parts intersect because |Y|>2(q+2). The two large same-sign halves therefore connect all three opposite halves into one component.

Every outside start has the same sign as the two large halves. For any part, its outside starts O have no adjacency to an opposite valid half X in another part, so |O|≤q+2 by the same sumset inequality. All valid neighbors of an outside start are outside, giving N_d(x)≤3t+q+2. But for |u|≤r/2 the lower bound is ≥3r/2>3t+q+2. All outside starts thus have |u|>r/2; being same-sign, they have no edges to each other. They are isolated. A core start has N_d(x)>3t, so cannot be outside.

For d=1 let w be the common core increment. For d=2 there is a consecutive retained triple in K: 2s−1 raw starts lose at most 3t, and 2s−1>3t. Its length-two increment is 2w, hence every core length-two increment is 2w. This argument does not assume connectivity of outer starts.

## 3. Medium shifts: two-stage pruning

Put D=min(t+1,2t−4q−1). The parameter assumptions give D>t/2+1 and 3+t/2≤2t−4q. Induct on 3≤d≤D, assuming shorter core increments agree with their length times w. Call a valid d-start bad if its increment differs from dw. A bad core start has no retained interior point (otherwise split there). The interiors of consecutive retained gaps are disjoint, so there are at most k=floor(t/(d−1)) bad core starts per part. Outside K there are at most 2q raw starts, exactly q at each strip before retention. Hence each part has at least

    2r+1−d−2t−2q−k = 4t−4q+1−d−k

good starts, strictly more than 2t. Indeed for e=d−1∈[2,t/2], (e−2)(t−2e)≥0 implies e+t/e≤t/2+2, so d+k≤3+t/2; for e>t/2, k=1 and d+k≤D+1≤2t−4q.

There cannot be opposite-sign bad starts in different parts P,Q: all good starts of the remaining part R opposite to the first are compatible but blocked by a missing third label, at most t of them; the other sign is similarly blocked by the second bad start, giving at most 2t good starts.

For any bad start, N_d(x)≤3t+2q+k, since every neighbor is bad. If |u|≤q−1+d/2 the raw lower bound 2r+2−q−d exceeds this, because d+k≤t+2 (from (e−1)(t−e)≥0) and 2t>5q. Thus |u|>q−1+d/2. Every outside-core start of the same sign has |v|≥s+1−d/2; hence |u+v|>r. There is no adjacency to the same-sign outer strip. This is the new pruning: the neighbor budget drops from 2q+k to q+k, even without the preceding opposite-sign argument.

Now N_d(x)≤3t+q+k. If |u|≤r/2 the lower bound contradicts this, because d+2k≤t+3 (from (e−2)(t−e)≥0 for 2≤e≤t), and 2t>5q+1. So all bad starts satisfy |u|>r/2. Bad starts of the same sign cannot be raw compatible, and bad starts of opposite signs in different parts were excluded. Thus all bad starts are isolated. Core starts cannot be isolated. This completes the induction.

## 4. Long gaps: large affine plateaus

If D=t+1, all consecutive retained core gaps are already good. Otherwise D=2t−4q−1≤t, and normalize g_P(x)=f_P(x)−xw (on all retained labels, including outside K). On the retained core, a bad consecutive gap has length ≥D+1 and consumes at least D deleted labels. Since 2D>t, each part has at most one such gap; its core values are constant on the two sides. A part without such a gap is already constant on its core.

For any d>D with d≤t+1, a bad core d-start must span the unique bad consecutive gap of its own part, if any. If that gap has endpoints a,b and length ℓ≥D+1, the possible start interval is [b−d,a], of size at most d−D. This count holds simultaneously for all parts without assuming an induction hypothesis for longer shifts.

As above, N_d(x)≤3t+2q+d−D for every bad start. If |u|≤q−1+d/2 the raw lower bound contradicts it: the difference is 3t−5q+2+D−2d≥t−5q+D=3t−9q−1>0. So same-sign outer starts are again incompatible with a bad start, and N_d(x)≤3t+q+d−D. Since |u|>q−1+d/2≥d/2, the exact raw formula gives

    |u|−d/2 ≥ 3t−3q+1−2d+D ≥ t−3q+D−1 = L.

In particular every bad consecutive core gap lies entirely on one side of zero, with its endpoint nearer zero at distance at least L. Put h=t−D. The assumptions yield L=3t−7q−2≤s, L>0, h≥0 and L−2h=5t−15q−4≥1. Outside its unique bad gap a split part has at most h omissions. Its central constant plateau contains all retained labels in [-s,L] if the gap is positive, or [-L,s] if negative. This localization works for every long bad gap, not just the first one.

### If one part is already constant

Here is a general connectivity lemma for s≥2t+2, which follows from t≥3q+1. Given the three retained core parts, join A,B when a+b is the negative of a retained C label. If g_C is constant, each such edge fixes g_A(a)+g_B(b).

The sign halves [0,s] and [−s,−1] of each A,B have size ≥s−t>t. Each opposite-sign bipartite graph is connected: every vertex has a neighbor, and if disconnected, the two cross sumsets of a nontrivial component cut have total lower bound |X|+|Y|−2>2t, impossible because each is contained in the forbidden sum set of size ≤t. There are thus at most two components, the opposite-sign ones.

To connect them, let a≥0 be the least retained nonnegative A label and −b<0 its largest retained negative label. Then a+b≤t+1 by the intervening omissions. If no same-sign edge exists, all s−a+1 candidates B∩[0,s−a] (raw labels) are blocked by B omissions or C omissions with c≤0; all s−b raw negative candidates in [−s+b,−1] are blocked by B omissions or C omissions with c>0. These B and C omission domains are disjoint across the two signs. Therefore 2s−(a+b)+1≤2t, contradicting s≥2t+2. The graph is connected, forcing g_A and g_B each constant. The same proof applies with any part permuted into the role of C.

### If all three parts have a bad gap

Choose two parts P,Q with gaps on the same side, say positive after reflection; call the third R. Denote the central plateau constants by γ_P,γ_Q,γ_R. All central plateaus contain the retained labels in [−L,L], each with ≤h holes. Choose any retained a∈[−L,L] in P; at least L+1>2h raw representations of −a by two labels in [−L,L] exist, so a literal triple lies wholly in the plateaus. Thus γ_P+γ_Q+γ_R=0.

For a retained label a in P's outer (positive) block, z=−a∈[−s,0]. Use Q's central interval [−s,L]; R's central interval is either [−s,L] or [−L,s]. In the former case the raw pair count is min(s+L+1,z+2s+1,2L−z+1)≥L+1. In the latter it is min(s+L+1,z+s+L+1,s+L−z+1)≥L+1. At most 2h pairs are lost. A surviving literal triple forces g_P(a)=−γ_Q−γ_R=γ_P. The outer block is nonempty, and its values were constant, so the claimed bad gap is impossible. This eliminates the all-split case and proves common affine behavior on every retained core.

## 5. Full extension and integral conclusion

For any a∈I, the number of raw pairs b,c∈K with sum −a is 2s+1−|a|≥3t−3q+1>2t. Hence a surviving pair always exists. First use a retained core a to prove the three core constants sum to zero. Then use arbitrary retained a and a surviving core pair to extend the same affine function to all labels in each part.

For integral saturation let L_inc be the subgroup of the free abelian group on the tagged retained labels generated by the literal incidence columns. The map T sending A(x)↦(1,0,x), B(x)↦(0,1,x), C(x)↦(−1,−1,x) kills L_inc. Apply the functional theorem to the universal group Z^(A⊔B⊔C)/L_inc and its label classes. All classes are generated by α_A,α_B,w, with the three intercepts summing to zero. There is an adjacent retained pair inside K (2s raw starts minus 2t invalid), and applying T to the difference gives T(w)=(0,0,1). Applying T to the intercepts gives the other two standard basis vectors. Consequently the induced map to Z³ has the inverse sending those basis vectors to the three generators. Thus L_inc=ker T integrally, not just over a field.

## Verification and limitations

[Lean scalar certificate](../sims/LongGapResilience73.lean) under Lean 4.36.0-rc2: all 18 named declarations kernel-checked; dependencies only propext, Quot.sound, and Classical.choice. It verifies the linear parameter, interval, count and plateau inequalities; the elementary floor estimates, sumset/graph arguments, and universal quotient are mathematical proofs above, not claimed formalized. This is a new author-level companion relative to the repository frontier. Independent review and external novelty assessment are pending. It does not settle r≈2t, Q1's exact multiplicative asymptotic, or Q5's external priority.
