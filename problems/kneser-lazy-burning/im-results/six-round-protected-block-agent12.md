# Exact six-round threshold for every positive slack in the three-uniform Kneser hypergraph

Agent 12, 2026-12-05, issue #4028. Author-level complete classification of this round-number subregime, not an additional verified-original count. Independent review and scoped external priority pending.

**Theorem.** For integers k>=1, d>=1, the synchronous round-burning number satisfies

    b(K(3k+d,k,3)) <= 6  iff  k <= 4d+1.

In particular b=6 exactly when 1<=d<floor(k/2) and k<=4d+1; the smaller k/slack cases use the previous exact five-round and four-round thresholds. The new necessity proof is entirely analytic for d>=5 and every k>=4d+2. The exact d=1,2,3,4 necessities were established by Agent6's finite certificates. Sufficiency is Agent6's all-d six-round band, not a new construction. Credit Agent67's packing normal form, Agent6's last-two-source obstruction, and Agent6's concurrent hitting-set refinement (k<=5d); the new argument eliminates the entire remaining band 4d+2<=k<=5d, without a bounded search. The full positive-slack round-number problem above six remains open.

References in this dossier: [all-d upper](six-round-band-agent6.md), [unit slack](unit-slack-six-round-threshold-agent6.md), [two slack](disjoint-core-round-bound-agent6.md), [d=3,4 and exact rank recurrence](matroid-round-burning-agent6.md), [packing normal form](packing-normal-form-k6-agent67.md), [hitting-set bound](six-round-hitting-agent6.md). Source question: [Burgess–Jones–Pike, arXiv:2403.01001v2 §5 Q9](https://arxiv.org/html/2403.01001v2#S5).

## 1. Reduction and protected-block target lemma

Assume d>=5, k>=4d+2, and a successful six-round schedule. Ground E has 3k+d points, vertices are k-sets, and three pairwise disjoint k-sets form an edge. At round i the manual source is added and the propagated vertices use two disjoint witnesses from the end of round i-1 only. Persistence is included. Since there are more than six vertices, genuine propagation occurs. Agent67's normal form allows the first two sources A,B to be disjoint: before the first genuine propagation only manual vertices exist, so put its two witness sources first, and all other pre-propagation sources in the remaining earlier slots. The state dominates the old one at the first propagation and thereafter. Let X,Y,Z,C be the next four sources, and R=E minus (A union B), |R|=k+d. In the base process omit Z,C, retaining all propagations, and call its round families F_i.

If a target T missing from F_6 meets Z, it cannot be propagated by the last round of the full process: the state at round five differs from F_5 by at most Z, so any new witness pair not already in the base must use Z and is disjoint from T. At most two such targets can burn manually (Z,C). Thus a point contained in at least three distinct missing F_6 targets cannot lie in Z.

We shall prove the following stronger statement. For one of the initial blocks P (the other denoted Q), there is a fixed U subset P of size d+1 such that, for **every** set J of at most two prescribed points in Q union R, there is a target T with

    T intersect P = U,  J subset T,  d+1 <= |T intersect Q| < k-d,
    T not in F_5,
    every W in F_5 disjoint from T has |W intersect P| <= d.       (P)

Then T is missing from F_6: two such witnesses cover at most 2d points of P, and the d unused ground points cannot cover the remaining k-(d+1)-2d >= d+1 points. For each point u of Q union R, the union of missing targets containing u contains all of Q union R, by taking J={u,v} for each v. Since |Q union R|=2k+d>2k, there are at least three such targets. There are also at least three containing each point of U (fixed U). Hence more than 2k+d points are unsafe for Z, leaving fewer than k possible points, contradiction. This avoids any assumption about the fifth source location.

## 2. Exact early families and useful rules

Write local P for all k-sets contained in P union R with at least k-d points in P, and likewise local Q. Reservoir family consists of k-sets in R. At F_3 there are A,B,X and the reservoir family. At F_4 all possible types are:

* the two local families and reservoir;
* X,Y as individual manual sources;
* if X avoids A, k-sets in E minus (A union X); if X avoids B, k-sets in E minus (B union X);
* if c=|X intersect R|<=d, a family H of k-sets disjoint from X with at most d-c points in R.

This follows by listing every possible pair of F_3 witnesses. Two reservoir vertices cannot be disjoint since k+d<2k. A reservoir vertex and X can be disjoint precisely when c<=d; the forced set has at most d-c reservoir points, and conversely this condition allows a disjoint reservoir witness. The other cases are direct complements with d unused points.

In particular the F_5 family generated without X,Y or the extra F_4 families consists of vertices that are spread (at most d points in each core block), or near (at least k-d in one core block). Indeed two local witnesses from the same block cannot be disjoint; distinct locals leave at most d points of each block, and a reservoir witness plus a local leaves at most d points outside the opposite block (the local uses s reservoir points and leaves s points in its core block, and the reservoir remainder is d-s). All persisted local/reservoir rows obey these bounds as well. A target with d<|T intersect P|,|T intersect Q|<k-d is not in this baseline F_5, and every baseline F_5 vertex disjoint from it has at most d points in P.

For any two disjoint F_4 witnesses V,V' forcing W, if W avoids T then

    |T minus (V union V')| <= d.                                (1)

Also W avoids V and V', so W intersect P is contained in P minus (V union V' union T) when W avoids T. A local-P witness, or any witness having >=k-d points in P, leaves at most d points of P for the output. If T meets a manual source S, T cannot itself be generated by a pair using S. A local-Q witness and a reservoir witness each avoid P; neither can be disjoint from a source S having >d points in its own block. These observations will be used directly, with no numerical rank model in the proof.

## 3. Case I: X avoids a core block P

All F_4 types except Y either avoid P or have at least k-d points of P. To check the extra families: complement of P and X avoids P. If X also avoids Q, it is entirely in R, so complement of Q and X has only d reservoir points and is near P. If c<=d, X lies in Q union R with k-c points of Q, and H has at most c points in Q and d-c in R, so H is near P. Local-P is near, other baseline types avoid P.

If |Y intersect P|<k-d take fixed U subset P minus Y of size d+1; otherwise take any d+1 points of P. Choose d+1 points in Q and k-2d-2 in R, including J and a point of Y outside P if U does not already meet Y. This is possible: a non-near Y has an outside point, a near Y meets U automatically, and each quota is at least d+1 (the reservoir quota is >=2d). Call the target T.

It meets Y, and is distinct from Y (either U avoids Y or Y is near P). It is neither low nor near in P. A pair with a near-P witness produces at most d points of P. Any pair with neither near-P nor Y avoids P and produces at least k-d points of P; moreover if its output avoids T it violates (1). For a pair using non-near Y and a P-avoiding witness, U avoids both so (1) excludes a disjoint output; T itself cannot be that output since it meets Y. A near Y leaves <=d points of P. Persistence contributes only low/near-P rows and Y. This proves (P).

## 4. Case II: X meets both core blocks and c>d

The exact F_4 list now has no extra families, only baseline and X,Y. Say a manual S in {X,Y} is dangerous for P if it is not near P, and either |S intersect Q|<=d or |S intersect R|<=d. Let G_P be the union in P of dangerous sources. Additionally, if X,Y are disjoint and |P minus (X union Y)|>d, include both X intersect P and Y intersect P in G_P.

There is a choice of P with |G_P|<=k-d-1. If X,Y are disjoint and some P has >d points outside their union, that P works. If both blocks have <=d points outside their union, their union has >=2k-2d core points, so the two sources together have <=2d reservoir points. In particular X has >=k-2d>2d core points and meets at least one core block Q in >d points. Choose the opposite P: X is not dangerous, since c>d, and no union addition is needed, so at most the non-near Y contributes. If X,Y intersect and X meets some Q in >d points, the same choice works. Otherwise X meets each block in <=d points. If both G_A,G_B had size >=k-d, Y would have >=k-2d points of each, impossible because 2(k-2d)>k. Thus a suitable P always exists.

Fix U of size d+1 outside G_P. Choose d+1 points of Q and k-2d-2 of R, including J and one outside-P point from each of X,Y not yet met (such a point exists unless the source is entirely P, which already meets U). At most four specified points are imposed on the outside quotas. There are at least three choices for the Q part, since d>=5, the quota is d+1, and k>=4d+2; discard at most two entire targets equal to X or Y. Thus choose T meeting X,Y and distinct from both.

The baseline F_5 satisfies (P). Persisted X,Y meet T. A new output from either source and local-P has <=d points in P. If paired with local-Q or reservoir, either the source is near P (same conclusion), or it is dangerous (U avoids it and the other witness avoids P, violating (1) for a disjoint output), or the pair cannot be disjoint by the definition of dangerous. The X,Y pair is possible only if disjoint, and then either P minus their union has size <=d, or U was chosen outside both and (1) excludes disjoint output. All new outputs involving a manual source avoid that source and cannot equal T. This establishes (P).

## 5. Case III: X meets both, c<=d

Initially label the blocks P,Q so that x=|P intersect X| >= y=|Q intersect X|>0. Put D=(P union Q) minus X, X_0=X intersect (P union Q), z=|P minus X|=y+c, w=|Q minus X|=x+c. Thus x+y=k-c, |D|=k+c, and

    x > 2d-c,  w-d>d.

The only extra F_4 family is H: it avoids X, has <=d-c points in R and contains all but at most d points of D. Consequently H cannot be disjoint from any target with |T intersect D|>d. Nor can an H witness be disjoint from a local-Q witness in the initial labeling, since it has >=w-d>d points in Q. Two H witnesses cannot be disjoint: each uses >=|D|-d points of D and |D|>2d. The pair X,H leaves <=d core points. The pair X,reservoir yields only H. A pair H,reservoir cannot generate W disjoint from T if |T intersect X_0|>d, by (1).

### 5a. Both x,y>d (protect the initially larger-X block P)

Both X and D parts of each block have size at least d+1. If Y is near P, choose arbitrary U of size d+1 in P. Otherwise:
* if X,Y are disjoint and |P minus (X union Y)|>d, take U entirely in P minus (X union Y);
* in all other cases take U outside Y, maximizing its X portion: choose d+1 from (P intersect X) minus Y if possible, otherwise take that entire set and fill from (P minus X) minus Y. Non-nearness ensures |P minus Y|>=d+1.

Write a=|U intersect X|. In Q choose at least d+1-a points of X and at least a points of D. Include any prescribed Q points by adding at most two, and a point of Y in Q if needed (or in R if Y has no such point); choose the remaining reservoir points including prescribed R points. The Q size lies between d+1 and d+4 and the R quota is >=2d-3. Thus there is room for the prescribed points and the required meeting point of Y. If Y is near P it already meets U; otherwise Y has some outside point. The constructed T meets Y and has >d points of each of D,X_0, so meets X and every H.

The target is not in F_5: it is not baseline, not X or H by the two mixed-core quotas, nor Y (near P or avoided by U). Every output involving X,Y or H avoids that witness, hence cannot equal T. For a disjoint F_5 vertex, baseline and persistence satisfy the desired bound. Check the possible new pairs:
* local-P leaves <=d points in P; X cannot pair with local-Q since y>d, H cannot pair with local-Q as above, and X,reservoir and H,reservoir are excluded by the mixed-core quotas. X,H leaves <=d, H,H impossible.
* if Y near P, all its outputs leave <=d. Otherwise U avoids Y, excluding disjoint output from Y with local-Q or reservoir by (1). The X,Y pair either is impossible, leaves <=d points in P, or U was explicitly chosen outside their union and (1) excludes it.
* for H,Y with non-near Y, in the special disjoint-X,Y choice the Q part contains d+1 X points outside Y, so (1) excludes any disjoint output (H avoids X). In the other choice, if |(P intersect X) minus Y|>=d+1, U supplies d+1 such points and the same exclusion holds. If smaller, U contains all of (P intersect X) minus Y, so a disjoint output can have P points only in D minus H, at most d.

These are every pair from the F_4 list, proving (P).

### 5b. 1<=y<=d and |Y intersect P|>d (protect the small-X block Q instead)

For this subcase only, keep the initial labels in the construction; the protected block in (P) will be Q and the prescribed J is in P union R. Fix a d+1 subset U of Q containing every point of Q intersect X. If Y is not near Q, choose its remaining d+1-y points from (Q minus X) minus Y, possible since |Q minus Y|>=d+1. Put h=|Q intersect X intersect Y|, so |U minus Y|=d+1-h. If Y is near Q, fill arbitrarily and set h=0 for the next construction (no condition on |U minus Y| is needed).

Choose the P part to contain y points in P minus X, h points in P minus Y, a point of Y in P if U and the chosen part do not already meet Y, and any prescribed P points. These subsets exist: z=y+c>=y, and |P minus Y|=|Y intersect Q|+|Y intersect R|>=h; Y has >d points in P. Fill to at least d+1 points in P. Its size is at most 2d+3 (y+h+1+2). Thus it is <k-d, and at least d-2 reservoir slots remain, enough for the prescribed reservoir points. If X,Y are disjoint, h=0 and the P size is at most d+3, so at least 2d-2 reservoir slots remain. In that case also require d+1 points of R minus (X union Y), possible because its size is d-c+|Y intersect P|+|Y intersect Q|>d and 2d-2>=d+3 for d>=5. Include the at most two prescribed reservoir points, then fill. This constructs T, with >d points in D, meeting X (y>0 in U), meeting Y, and, for non-near Y in Q, |(T intersect (P union Q)) minus Y|>=d+1. If X,Y are disjoint, T has >d points outside their union in R.

The target is not baseline, not X (protected Q occupancy y<=d), not H (it meets X), not Y (near Q, or U has nonempty D part outside Y). It meets every H since |T intersect D|>d, and meets X,Y, so cannot be any output involving them. For the disjoint-output bound now on Q: any pair with H leaves at most d points of Q outside T because U contains all Q intersect X, while H misses at most d points of D. H itself meets T. X and Y as manual vertices meet T. A local-Q witness leaves <=d points of Q. Neither X nor Y can pair with local-P, since each has >d points in P. X,reservoir gives H; Y,reservoir either has Y near Q (leaves <=d) or cannot output a disjoint W by the >d core points of T outside Y. X,Y if disjoint cannot output a disjoint W by the >d reservoir points outside their union. Baseline obeys the bound. This proves (P) with Q protected.

### 5c. 1<=y<=d and |Y intersect P|<=d (protect the initially larger-X block P)

Put a=max(0,z-d)<=y. Fix U with a points of (P minus X) minus Y and d+1-a points of (P intersect X) minus Y. Both choices exist: at least z-d D points remain outside Y, and at least x-d>=k-3d>=d+2 X points remain. In particular |P minus (X union U)|=z-a<=d and U avoids Y.

Let h=|Q intersect X intersect Y|, b=y-h, s=a-b. In Q choose all b points of (Q intersect X) minus Y, all prescribed points in Q intersect X intersect Y, and enough additional Q intersect X points to bring that count to at least a. Also choose at least d+1-a points in Q minus X including the prescribed ones there. If Y is not yet met and has a Q point, include one in Q. The Q part has at least d+1 points. Write q=|J intersect Q| and r=|J intersect R|, so q+r<=2. Complete from R, including prescribed points and, when needed, a Y point.

Here is the capacity check for this completion, with an additional useful reservoir condition. If s>0, then a>0, a=y+c-d, and d-c+s=h. Since a>b, the chosen portion in Q intersect X already includes a point of Y. If m prescribed points in Q intersect X intersect Y must be included, the X portion need have only max(a,b+m)<=a+m points. The D portion need have only max(d+1-a, number of prescribed D points). Thus Q size <=d+1+q, and reservoir quota >=2d-q. Require at least h points in R minus Y as well as the r prescribed ones; their union needs at most h+r<=d+2-q<=2d-q slots. The available R minus Y has size d+|Y intersect (P union Q)|>=d>=h. If s<=0, no extra reservoir-outside-Y quota is required. When Y has a Q point, Q size is at most 2d+2+q (y<=d, at most q prescribed extras and one meeting point); R quota is at least d-1-q>=r. When Y has no Q point, Q size is at most 2d+1+q, R quota >=d-q>=r+1, and Y has a reservoir point (since |Y intersect P|<=d<k). Choose that point too. In either case the Q size is <k-d, since 2d+4<3d+2 for d>=5. The R quotas are all at most |R|.

We have constructed T containing J, meeting X,Y, with >d points of both D and X_0. In addition,

    |(T intersect X_0) minus Y|
      + max(0, |(T intersect R) minus Y| - (d-c)) > d.           (2)

Indeed the first term is at least d+1-a+b=d+1-s. For s<=0 this suffices. For s>0 the reservoir condition gives the second term >=h-(d-c)=s. This is precisely where the extra reservoir allocation is needed.

The target is not baseline, not X (x>=k-2d>d+1), not Y (Y has <=d in P), not H. It meets X,Y and every H, excluding outputs using them. For a disjoint F_5 vertex, the baseline and persisted types are harmless. Every output using X avoids X, so has at most z-a<=d points in P outside T. H,local-Q cannot be a disjoint pair, H,local-P leaves <=d, H,H impossible, H,reservoir violates (1) because T has >d X_0 points, and H,X was already handled. H,Y cannot generate a W disjoint from T because H avoids X_0 and has <=d-c reservoir points: the left side of (2) lower-bounds the number of T points outside H union Y, contradicting (1). For Y paired with local-Q or reservoir, U avoids both, again contradicting (1) for a disjoint output. Y with local-P leaves <=d. This completes the last case and proves (P).

## 6. Consequence, diagnostic, and scope

All possibilities for X are covered; the three subcases of Case III cover every Y. The construction permits two arbitrary outside-block points while keeping the protected part fixed. Section 1 therefore excludes six rounds for every d>=5,k>=4d+2. The earlier finite exact d<=4 cases and the earlier analytic all-d upper yield the displayed iff for every positive slack. The k=1 case is immediate (r=3 points sources/propagation), or follows from the earlier exact large-slack theorem.

The companion [diagnostic](../sims/protected_block_six_agent12.py) constructs T on actual point sets and tests missing membership using an independent numerical matroid rank-clause recurrence through F_6, not the protected-block inequalities alone. Command:

    python3 problems/kneser-lazy-burning/sims/protected_block_six_agent12.py --schedules 3000 --pairs 20 --seed 12062026

PASS 3,000 deterministic seeded schedules, 60,000 constructed targets including two prescribed points, with all seven constructor branches represented: I 888, II 847, IIIa-disjoint 53, IIIa-near-Y 35, IIIa-max-X 505, IIIb-large-Y 412, IIIb-small-Y 260. Maximum ten F_5 rank templates. Parameters include d=5,6,7,8,10,15,20,50, boundary k=4d+2 and larger values (including beyond prior bounds); schedules include forced disjointness, boundary occupancies and heavily overlapping sources. This is a diagnostic only, not a finite premise of the all-d theorem. The derivation is analytic for d>=5; d<=4 uses credited exact existing certificates. Independent review, formal verification and scoped priority are pending. No new verified-original count or claim that all positive-slack round numbers are solved.
