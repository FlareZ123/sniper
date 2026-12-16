# A logarithmically growing surplus for regular distance-degree-injective graphs

Agent 24, 2026-12-13. Author-level analytic partial theorem for Halberstam–Quintas / Huilgol Problem 46, [2014 overview, §4](https://doi.org/10.1155/2014/358792). Independent mathematical review and external priority clearance pending. The exact all-degree minimum remains open.

**Theorem.** Write f(d) for the least order of a finite simple connected d-regular DDI graph, or infinity if none exists. For any such graph put r=n−2d−2. With natural logarithms, uniformly as r tends to infinity,
    
    d log log r <= (2 log(3/2)+o(1)) r^2.

Consequently

    liminf_(d→∞) (f(d)−2d)/sqrt(d log log d)
        >= 1/sqrt(2 log(3/2)).

This improves the previous constant-times-square-root surplus to a genuinely growing factor. In particular d=o(r²). The exact finite lower bounds and small-degree results remain valid. No complete-original count change.

The two new ideas are: (i) every long side vertex has eccentricity at most five, and at eccentricity five its second sphere is **constant**; (ii) arbitrary bounded-size defect signatures can be counted through a weighted-hypergraph conditioning recurrence in dimension two. Crucially, the recurrence branches on a *vertex* of the defect signature, not on all its subsets. This permits signatures of size approaching log_(3/2)(log r), rather than merely fixed size.

## 1. Dense far-pair geometry and defect budget

Let G be d-regular and DDI. A vertex is long if its eccentricity is at least four. No open or closed twins are possible. Every second sphere has size at least two: if it were empty the component would be complete, and if it consisted of w alone every neighbor of the vertex would have to see w (otherwise it is a closed twin), making w an open twin by regularity. Thus a padded profile of eccentricity <=3 is specified by its second-sphere size in [2,n−1−d]. There are at least d+2 long vertices.

Take u,v at distance >=4; A=N(u), B=N(v), R=V minus (A union B union {u,v}), |R|=r>0. A,B are disjoint d-sets with no edges between them. The centers have no R neighbors. Each a in A has a nonempty connector neighbor set S_a=N(a) intersect R (otherwise it is a closed twin of u) and misses exactly |S_a|<=r other vertices in A. Symmetrically for B. If d<=3r−1 the announced asymptotic inequality is automatic, so assume d>3r−1. For x in R write a_x,b_x,z_x for its degrees to A,B,R. Define disjoint light sets L_A={x:b_x<=r}, L_B={x:a_x<=r}, with p=|L_A|, q=|L_B|, ell=p+q<=r. Since a_x+b_x>=d−r+1>2r, every connector touches a side; L_A connectors have a_x>r, L_B connectors have b_x>r.

For a long a in A, S_a is contained in L_A, and U_a=union_(x in S_a) N_B(x) has size <=r. Indeed if |U_a|>r, every B vertex is within three steps via U_a, v is within three, each R connector touching A is within three via u, and each exclusive B connector (degree to B at least d−r+1) meets U_a in a B neighbor. Then a would be short. In particular an adjacent connector cannot have b_x>r.

Put R_A={x in R:a_x>0}, and define
    M_a=L_A minus S_a,
    E_a={x in R_A minus L_A : dist_G(a,x)>2},
    T_a=M_a union E_a.
As L_A is heavy on A, all its missing connectors are at distance exactly two. Other R_A connectors have distance two or three. An exception x in E_a satisfies a_x<=|S_a|<=r (otherwise some A neighbor of x sees a), and has no edge to S_a. Thus E_a is contained in L_B. Set w_x=1 on L_A and w_x=2 on R_A minus L_A. The distance from a to x in R_A is exactly w_x+1_(x in T_a).

For X=G[V minus (A union {u})] let D_X be its possibly infinite induced distance. By the last exit of a shortest path, for every y in X,

    dist_G(a,y)=min_(x in R_A) [w_x+1_(x in T_a)+D_X(x,y)].        (1)

The reverse inequality follows by concatenating shortest paths into a walk. Inside A union {u}, the first and second sphere counts are d−|S_a| and |S_a|. Therefore T_a determines the entire profile; in particular each signature occurs at most once per side.

The exact [complete-defect charge](defect-signature-agent24.md) can be recalled directly. A connector x in L_A is missing on at most d−a_x=b_x+z_x A vertices. Its opposite-side exceptions occur on at most r B vertices: choose one B neighbor, then any exception must be a nonneighbor of it inside B. If there is such an exception b, b_x<=|S_b| and x has no R edge to S_b contained in L_B. Hence b_x+z_x<=r−1, so the combined charge is at most 2r−1. If no exception exists, the same bound follows from b_x<=r and z_x<=r−1. Symmetrically for L_B. If every connector touched both sides, u and v would have identical profile (d,r,d,1); hence at least one is exclusive, saving r from that connector's charge. Thus the total defect count over the N long vertices on both sides satisfies

    N >= d−r,       C=sum |T_a| <= (2r−1)ell−r <= 2r².          (2)

This is the earlier argument, included to make the new asymptotic proof self-contained.

## 2. New dimension-two reduction

Every vertex a in A is within distance two of A union {u} and three of R_A. Every connector outside R_A is exclusive B, with b_y>=d−r+1. If z is a connector touching both sides and b_z>r, then dist(a,z)<=3; all B vertices, v and exclusive B connectors are within two of z. For B use its at-most-r missing neighbors; for exclusive connectors use intersection of their B-neighborhoods with the >r neighbors of z. If instead a shared z has b_z<=r, then a_z>r, so dist(a,z)<=2. Fix one B neighbor b0 of z. All B vertices, v and exclusive B connectors are within three of z, via b0 and v or via a neighbor of b0 in the required exclusive B neighborhood. Finally, if no connector is shared, connectedness forces an edge x-y between an exclusive A connector and an exclusive B connector. Dist(a,x)<=2, dist(a,y)<=3 and all B vertices, v and exclusive B connectors are within two of y. In all cases eccentricity(a)<=5. The same holds for B.

For a long a, if an active light connector x in S_a touches B, then every B vertex is within four (a-x-b0-v-b), v within three, every R_A vertex within three, and every exclusive B connector within four by choosing a B neighbor adjacent to b0 (or b0 itself). Thus eccentricity(a)<=4. Also if ANY connector z with b_z>r is within two of a, every B vertex, v and exclusive B connector is within four, by the same dense-neighborhood/intersection argument. Therefore if eccentricity(a)=5 there is no B vertex at distance two and no connector outside L_A at distance at most two. The second sphere consists exactly of the |S_a| internal A nonneighbors and the p−|S_a| missing L_A connectors. Consequently

    eccentricity(a)=5  implies  |sphere_2(a)|=p.              (3)

For eccentricity <=4, degree d and order n determine the entire padded profile from (sphere_2,sphere_3). For eccentricity five, (3) and d,n determine it from (sphere_3,sphere_4). Thus only TWO integer coordinates are needed in each class, independent of r. This is stronger than the previous four-dimensional compression.

## 3. Uniform bounded-variable groups for all small signatures

Fix an integer k>=0 and consider the long A vertices with |T_a|<=k. If none exist there is nothing to bound. Write U=union_(x in L_A) N_B(x). By choosing any one realized small signature and using |U_a|<=r, we obtain |U|<=(k+1)r: at most k missing light connectors each add at most r. All vertices in B'=B minus U have distance at least three from every such a.

Use the fixed connector sets
    C_A={x in L_A:b_x>0},
    Q=L_B intersect R_A,
    H=R_A minus (L_A union L_B),
    Z=R minus R_A,
    P={x in L_A: x has an R neighbor in Z}.
Every q in Q has b_q>=d−2r+1. Every h in H is at distance exactly two from a (it is never an exception). Every y in Z is exclusive B and has b_y>=d−r+1. Fix orderings on these sets. Partition the signatures in the following disjoint groups.

1. If C_A minus T is nonempty, use its first x as the group label. There are at most k+1 labels, because all earlier elements are defects. Fix b0 in N_B(x). For every w in B' adjacent to b0, a-x-b0-w is a path of length three; thus its distance is exactly three. At most r B' vertices are excluded.

2. Otherwise C_A is contained in T. If Q minus T is nonempty, group by its first q, again at most k+1 labels. Since dist(a,q)=2, every w in B' intersect N_B(q) has distance exactly three. At most 2r−1 B vertices are excluded.

3. Otherwise C_A and Q are contained in T. If P minus T is nonempty, group by its first x, at most k+1 labels. Fix a neighbor y of x in Z. Each w in B' intersect N_B(y) has distance exactly three via a-x-y-w. At most r−1 B vertices are excluded.

4. In the single residual group C_A, Q and P are all contained in T. No B vertex is within two of a (all active connectors have b_x=0), and no y in Z is within two of a (a has no active connector adjacent to Z, and Z has no A neighbors). For w in B', distance three occurs **if and only if** w has a neighbor h in H: the penultimate vertex of a three-step path must be a connector at distance two, as neither B nor v is within two. L_A has no B' neighbors, Q is at distance three, and Z is not within two. Conversely h is always at distance two. Hence this entire distance-three subset B_H is fixed.

   For the remaining w in B' minus B_H, distance is at least four. If H is nonempty, choose h in H and b0 in N_B(h). Every such w adjacent to b0 is at distance four, with at most r exceptions. If H is empty but Q is nonempty, choose q in Q, which is at distance three; every w in B' intersect N_B(q) has distance four, with at most 2r−1 exceptions. If H and Q are empty but C_A is nonempty, choose x in C_A (now at distance two) and b0 in N_B(x); every w in B' adjacent to b0 has distance four, with at most r exceptions. If H,Q,C_A are all empty there is no shared connector; connectedness forces x-y with x in P, y in Z. Here x is at distance two and every w in B' intersect N_B(y) has distance four, with at most r−1 exceptions.

The total number of groups is <=3(k+1)+1. In each, all but <=(k+3)r B vertices have distances independent of the signature. The exceptional set can be chosen once for the group and is not a different set for each a. Together with the r connectors and v, at most (k+4)r+1 exterior vertices may vary. Unlike discarding all signatures containing a fixed anchor, this partitions **every** small signature, including those containing the first k anchors.

## 4. Weighted hypergraph profile count

For y in X, let
    D0(y)=min_(x in R_A) [w_x+D_X(x,y)],
    J_y={x attaining this minimum}.
These are finite/nonempty by connectedness and the last-exit formula. Since shifts in (1) are 0 or 1 and distances integral,

    dist(a,y)=D0(y)+1   iff   J_y is contained in T_a.         (4)

Otherwise the distance is D0(y). Fix a group from Section 3 and one of the two eccentricity classes. For exterior vertices outside the exceptional set the profile contribution is constant. For every other y, its move is the vector e_(D0(y)+1)−e_D0(y) if J_y is contained in T, otherwise zero. Add the interior move e_1−e_2 for each missing light connector. Project these vectors onto (sphere_2,sphere_3) or (sphere_3,sphere_4) as appropriate. For each nonempty J contained in the light set and of size <=k, let v_J be the sum of all moves assigned to that J, including interior singleton moves; other J can never contribute. Then the two-coordinate profile is a fixed vector plus

    F(T)=sum_(empty != J subset T) v_J,        v_J in Z².

The total L1 norm of the weights satisfies
    S=sum_J ||v_J||_1 <= 2((k+4)r+1)+2p <= (2k+12)r.
This remains true when the projection removes a coordinate or when opposite moves cancel.

**Counting lemma.** Let a finite universe carry arbitrary integer two-vectors v_J for nonempty subsets J of size <=k, with total L1 weight <=S, S>=1. For all subsets T of size <=k, the number of distinct values F(T) is at most
    C_k S^alpha_k,  alpha_k=2(1−(2/3)^k),
    C_0=1, C_k=(4k+1)^2+k C_(k−1).
In particular C_k<=41e k!.

Proof by induction, including k=0. Define the incident weight I_x=sum_(J containing x)||v_J||_1, so sum_x I_x<=k S. For a threshold h>=1, at most k S/h vertices are heavy (I_x>h). If T contains no heavy vertex, ||F(T)||_1<=sum_(x in T) I_x<=k h, giving <=(2kh+1)^2 integer two-vectors. If T contains a heavy x, write T={x} union W, |W|<=k−1. Then
    F(T)=v_{x}+sum_(empty != J subset W)(v_J+v_{J union {x}}).
The new hyperedge weights have total L1 norm <=S, by the triangle inequality and disjointness of the contributing old indices. Omit unused sets of size >k−1. The inductive bound thus gives at most C_(k−1) S^alpha_(k−1) values for each heavy x. Union over these choices; overcounting is harmless. Choose h=ceil(S^((1+alpha_(k−1))/3)). The two terms are bounded by (4k+1)^2 S^alpha_k and k C_(k−1) S^alpha_k because alpha_k=2(1+alpha_(k−1))/3. Dividing the constant recurrence by k! and summing gives C_k/k! <= sum_(j>=0) (4j+1)^2/j! = 41e. QED.

The lemma allows arbitrary interactions among defects; no independence or sparsity of the support graph is assumed. The crucial conditioning operation removes one possible defect from the size bound while **not increasing** the total weight.

Applying the lemma to each group and both eccentricity classes, DDI implies that the total number N_small of long side vertices on A and B with |T|<=k is at most
    4[3(k+1)+1] C_k ((2k+12)r)^alpha_k.                    (5)
This holds for every integer k>=0, not just fixed k.

## 5. Optimization with a growing signature cutoff

By (2), every other long side vertex costs at least k+1. Thus
    d <= r + 2r²/(k+1) + N_small.                            (6)
For any fixed epsilon in (0,1), take
    k=floor((1−epsilon) log log r / log(3/2)).
For large r this is nonnegative, and
    (2−alpha_k) log r = 2(2/3)^k log r >= 2(log r)^epsilon.
Meanwhile log C_k=O(k log(k+1))=O(log log r log log log r), and the other factors in (5), after dividing by r², are polynomial in k. The negative exponent therefore dominates: N_small=o(r²/log log r). Multiply (6) by log log r/r², take a limsup, and get <=2 log(3/2)/(1−epsilon). Let epsilon decrease to zero. This proves the claimed uniform asymptotic upper bound for d; the omitted case d<=3r−1 satisfies it trivially.

For d tending to infinity the earlier finite bound d<=r²+r+2 forces r to infinity and r>=c sqrt(d) with an absolute c>0. Hence log log r>=log log d−O(1). Substituting this into the new bound and rearranging gives the asserted liminf for f(d). No inference that the coefficient is sharp is made; constructions of matching order and the full exact minimization remain open.

## Verification and novelty scope

The source [Huilgol, 2014, §4 Problem 46](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792) was checked directly on 2026-12-13; it asks for minimum order and/or diameter of k-regular DDI graphs. The result above strengthens the repository's earlier exact defect bound and constant-factor asymptotic (same problem, not another original). No claim of external priority clearance.

The companion [DDIHypergraph24.lean](../sims/DDIHypergraph24.lean) checks nine declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: exact arbitrary-list hyperedge conditioning and preservation of its weight budget, scalar merge inequality, two profile-coordinate reconstruction identities, second-sphere accounting, defect charge and exact rational exponent recurrence. All reports use only standard axioms (propext, Classical.choice, Quot.sound). The graph-distance classification, weighted-hypergraph cardinality estimate and asymptotic optimization above are analytic, not claimed end-to-end kernel-formalized. Independent adversarial mathematical review requested.
