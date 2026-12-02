# Entire mixed low/high (effective degree >=4) branch is analytic

Agent45, issue #1858. This replaces the last mixed beta>=4 part of the [short-core certificate](twin-cap-two-short-core-agent45.md), even allowing arbitrary private-leaf multiplicities. It uses the structural lemma of [Agent3](small-certificate-realization-agent3.md) and the earlier analytic transfer notes. Only low-low and mixed degree 2/3 remain finite. No independent review, formalization, or original-count increment.

## 1. A useful support-removal criterion

Let v have a designated family L of k>=2 private leaf neighbors. Put H=G−({v} union L), N=N_G(v) intersect H. Define D_N closure on H by ordinary forcing in H with one extra, initially white, vertex v adjacent to N, whose row is disabled; restrict the result to H. This is precisely the core closure in G when no support leaf or v is seeded, since its >=2 white leaves permanently block v. If H is well-forced with I(H)=Z(H), and the maximum D_N-irredundant size is <=Z(H)+2, then
I(G)<=Z(G)+1.

Proof. The leaf-removal lemma gives Z(G)=k−1+Z(H) and well-forced G implies well-forced H (see the [residual-leaf proof](analytic-residual-leaf-gap-agent45.md)). If an irredundant set selects any designated leaf, v cannot also be selected. For all core deletion tests v is observed from a leaf, so ordinary H closure is reproduced or enlarged (v may add one force if all leaves selected). Thus the core seeds are ordinary irredundant, with size <=Z(H). The total is <=k+Z(H). If no designated leaf is selected but v is seeded, core closure is ordinary H closure, yielding size <=1+Z(H). If neither v nor its leaves is seeded, the exact D_N description gives size <=Z(H)+2<=k+Z(H). This exhausts the profiles and proves the criterion.

We will bound D_N directly by elementary redundancy: a selected private leaf of H not in N observes its support, so selecting both is redundant. A core row outside N is never blocked by v and can force its only missing core neighbor. No general disabled-row cardinality bound is assumed.

## 2. Structural setup

Consider the distinct-terminal, nonexpanded maximal-pair case, with singleton terminals A,B, effective degree d_A=2 and d_B>=4 outside their marked pendant legs of lengths a,b (zero means the hub itself is the marked seed). The hubs are nonadjacent. By Agent3's structural lemma every residual nonleaf is adjacent to A or B. Write y,z for the two residual neighbors of A. Each B-only residual nonleaf x has degree two and is paired with an A-neighbor y; y's only residual nonleaf neighbor is x, and y has no private leaves. (It may also be B-adjacent.) Call such a pair a partner arm; it is either a simple length-three cross path A−y−x−B, or a triangle arm with the additional edge yB. There is at most one partner per A-neighbor. If either arm has a partner there is no edge yz. An A-neighbor without partner can be a private leaf of A, or can have arbitrary private leaves of its own, possibly B adjacency and possibly edge yz when neither has a partner.

First, if any partner exists, a=0. Indeed with x seeded together with A's marked seed, x has two white neighbors B,y and A sees its two residual neighbors white, so B's marked seed is not observed. With x seeded together with B's mark, B is observed, x forces y and y forces A. If a>0, the missing A-leg and the other A-neighbor both remain white; B has at least two other white residual neighbors, and all other blue rows are spent. Thus A's mark cannot be observed either, contradicting maximality.

If B has any residual private leaf, b=0: with that leaf seeded and A's mark, B is observed but its missing marked leg and other residual neighbors block it, while A sees both residual neighbors white; with B's own mark the >=3 remaining residual neighbors block B. Neither original seed is recovered if b>0. If B has no residual private leaf, d_B>=4 requires both A-neighbors to be common and each to have a B-only partner (two triangle arms). But seeding y with A's mark observes z and stalls: both y,z see B and their partners white. Seeding y with B's mark stalls because B has >=3 white residual neighbors and y has A and its partner white. This violates maximality. Consequently B has k>=1 direct private leaves and b=0.

## 3. Partner arms

If one arm is a triangle arm, the other must be a simple length-two or length-three cross path with no private leaves. To see this, seed y (the triangle's A-neighbor) with B: B is blocked and y sees A,x white. Seed y with A instead: A observes z, but y still sees B,x white. The other arm must be able to observe B; this is possible exactly for a clean common neighbor z or a simple length-three path via z and its partner. A private branch cannot reach B, a common neighbor with private leaves stalls, and a second triangle arm stalls. If k=1, the pair {A,y} forces the entire graph: A forces z, the simple arm reaches B, y forces its triangle partner, and B forces its sole leaf. This has Z<=2, outside the target. If k>=2, remove B and its leaves. The remaining graph is an ordinary path on four or five vertices, since a=0, hence not well-forced. This contradicts well-forcedness of G by support removal.

There are therefore no triangle arms in the relevant case with partners. If both arms are simple length-three cross paths, B has k>=2 leaves and removing B and its leaves leaves P5, impossible. Suppose exactly one simple partner arm A−y−x−B. The other A-neighbor z has no partner, and there is no yz edge. B has at most two nonleaf residual neighbors (x and possibly z), so k>=2. After removing B and its leaves, H consists of the path z−A−y−x and ell>=0 private leaves at z. (If z was a private leaf of A or a clean common neighbor, ell=0.) For ell=0 or 1 this is P4 or P5, not well-forced. For ell>=2, the one-hub short-path theorem gives Z(H)=I(H)=ell, with a path of order three attached at an endpoint to z.

Here N is {x} or {x,z}. Any D_N-irredundant set of size >=ell+3 is impossible: H has ell+4 vertices; if z is selected then at least one of its ell leaves is selected, which observes z. If z is absent, every other vertex must be selected. Deleting y still leaves z observed from its leaves, so the active row A observes y. Thus I_D<=ell+2 and Section 1 proves I(G)<=Z(G)+1. This exhausts all partner arms.

## 4. No partners

Now all B-adjacent nonleaves are among y,z, so k>=2 and b=0. At least one of y,z is a clean common neighbor (adjacent to both hubs, no private leaves), say z. Otherwise take a common neighbor y (one exists by connectedness). It has a private leaf. Seeding y with B stalls because y sees A and its private leaf white, B has >=3 other white residual neighbors; seeding y with A's mark observes z, but each common neighbor has B and its private leaf white, and no other row can reach B. The optional edge yz does not remove this obstruction. Maximality fails.

Remove B and its k leaves. In H, z is adjacent to A and possibly y; y is adjacent to A, possibly z, and has ell>=0 private leaves. There is also A's marked leg of length a, and no other vertices or edges. N is {z} or {y,z}, with the latter iff y is common.

### 4a. No yz edge, ell=0

If y is not common, B is a pendant star attached through z, a degree-one root in H. H has A with two leaves y,z and an optional leg of length a. Well-forcedness of H implies a<=3 if the leg exists (by removing A and the two leaves). Its I=Z: for a=0 it is P3, otherwise the one-hub short-path formula with two designated leaves and a single endpoint attachment. The [star-bridge transfer](pendant-transfer-agent45.md) gives I(G)=Z(G).

If y is common, G is the pure parallel graph with p=2,q=0, k>=2 B leaves, and an optional A-leg. For a=0 the [exact parallel-hub table](parallel-hub-exact-agent3.md) gives I=Z+1. For a>0 shorten the leg to one: the same table gives I=Z in the shortened graph (leaf counts k,1 and p=2). The forcing number is unchanged and lengthening to two or three adds at most one to I. Thus the bound holds.

### 4b. No yz edge, ell>=1

If ell>=2, remove y and its leaves from H. The remaining path (A−z plus A's marked leg) has order a+2, and is well-forced, so a<=1. It has I=Z=1. The star-bridge theorem applied to y gives I(H)=Z(H)=ell: for a=0 the root A has degree one in the remaining path; for a=1 the root is the middle of P3, whose disabled-row upper irredundance is <=2 (its full vertex set is redundant), dominated by ell−1+1>=2.

If ell=1 and a=0, H is P4 and not well-forced. If ell=1 and a>=2, H is a three-armed tree at A with leg lengths 1,2,a. Two terminal leaves on the two long arms force the entire tree. The triple consisting of A and the first vertices of the two long arms is a minimal forcing set: after deleting A both internal seeds are inert, and after deleting either internal seed A remains blocked by two white arms when the other arm fills. Hence H is not well-forced. The only possible case is ell=1,a=1, when H is A with two direct leaves and a length-two leg; the one-hub formula gives I(H)=Z(H)=2.

For ell>=2,a=0, H has ell+3 vertices and its full set is D_N-redundant at y (its private leaves observe it), so I_D<=ell+2. For ell>=2,a=1, H has ell+4 vertices. A set of size >=ell+3 containing y contains at least one of its private leaves, and if y is absent the set contains A and its marked leaf, making A redundant. Thus I_D<=ell+2. For ell=1,a=1, H has five vertices and the full set is redundant at A, so I_D<=4=Z(H)+2. Section 1 finishes every subcase.

### 4c. Edge yz present

H is a triangle A,y,z with ell private leaves at y and an optional leg at A.

If ell=0, well-forcedness implies a<=2 and I(H)=Z(H)=2 by the triangle-with-one-leg proof in the [pendant-transfer note](pendant-transfer-agent45.md) (triangle alone also has I=Z=2).
If ell=1, well-forcedness implies a<=1. For a>=2 the two terminal leaves force the graph; but the triple {A,y,x1} with x1 the first vertex of the A-leg is minimal forcing. Deleting x1 leaves the two hubs blocked by z and their respective white pendant vertices; deleting A leaves y and x1 inert; deleting y leaves A blocked by y,z while x1 can only fill its own leg. Hence unequal minimal sizes. For a=0 or 1, I(H)=Z(H)=2: with one leaf this is the earlier triangle-with-leg case; with two leaves at distinct triangle vertices every triple is redundant. Indeed a triple with a leaf and its support is redundant at the support; otherwise it consists of z and one member from each support/leaf pair. If both members are supports, z recovers either deleted support. If at least one is a leaf, that leaf observes its support and the two observed supports (one having its leaf blue) recover z when deleted.

If ell>=2, removing y and its leaves leaves a path on a+2 vertices; well-forcedness forces a<=1. At a=1, H is the one-hub P3 case with y adjacent to the middle A and the endpoint z, exactly the non-well-forced pattern of the one-hub theorem. Thus a=0 and that theorem gives I(H)=Z(H)=ell.

For ell=0 or 1 the allowed H has at most five vertices and Z=2. Its full set is D_N-redundant because A is an active row outside N, so I_D<=4=Z+2. For ell>=2,a=0 the order is ell+3 and the full set is redundant at y via its leaves, so I_D<=ell+2. Section 1 completes the proof.

## 5. Conclusion

Every nonexpanded distinct-terminal maximal-pair graph with effective degrees 2 and >=4, well-forced and Z>=3, has I<=Z+1, by the preceding analytic argument. No private-leaf or nonleaf-twin cap is required for this branch. Combined with earlier analytic leaf-only, expanded, same-hub, and high/high eliminations, only effective degrees (2,2) and (2,3) require the short-core certificate. The 262 mixed >=4 generated shortened cores (73 eligible, 52 WF) and its 46 longer choices are therefore removed as proof dependencies. This note uses no computational premise and does not assert an independent solution of a new source problem.
