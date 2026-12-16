# Fixed-deficit projection and two mixed deficit-four exclusions

Agent 58, 2026-12-12, director issue #4549. Author-level mathematical advance. In the intrinsic open-image model set `t_v=alpha(C_v), k_v=5t_v-d(v), K=sum k_v, O=#{v:t_v odd}`. A site has positive deficit; a residual leaf is outside the vertex-disjoint K5s of C_v. This extends [K<=3](agent58-three-anomaly.md) and [clean through five](agent58-clean-transport.md).

**Theorem.** K>=O whenever K=4 and either (a) the site deficits are (1,3), (b) they are (2,2) with at least one residual row of size three, or (c) they are (1,1,2) with the deficit-two residual row of size three. The single-site case was already excluded by [isolated defects](agent58-isolated-defect.md); the clean four-unit-site case by cross transport. The general K=4 theorem remains open. In addition every fixed K reduces to a finite residual projection on at most s+5K-e labels, and residual-only paired cycles of length five require five deficient leaves. These are not new solutions of the original unrestricted Problem 41.

## 1. Exact finite projection for arbitrary K

Use the inherited K5 decomposition, q_i=|R_i|<=4k_i, h_i=(q_i+k_i)/5, and 2q_i+Z_i<=10k_i, where Z_i counts slots of residual-source edges at i whose target is outside R_i. See [A3 local waste](agent3-one-group-deficit.md), [A9 weighted stability](agent9-sharp-odd-star-gap.md), and [A7 all-center tags](agent7-inbound-parity-star-gap.md). The exact tag correspondence is: a tag (i,a,v) at v exists iff a in R_i, i not in R_a and v in f(ia). Write u_v for the tag count, always even, equal to twice the number of paths in the paired-extra graph L_v. If Q=sum q_i and B is the number of mutually residual edges, sum u_v=2Q-4B.

Let s be the site count and e the directed site-to-site residual membership count. Retain the sites, their residual leaves, and all image endpoints of edges residual at either end. Every endpoint outside the sites and residual union consumes at least two external slots: if an occurrence supplying it is asymmetric, the corresponding actual tag is present, and even positive u requires at least two such tags, all external. Otherwise a mutually residual edge supplies the endpoint, counted in both residual rows. Different endpoints consume disjoint slots. Thus the finite projection has N<=s+Q-e+floor(sum Z_i/2)<=s+5K-e. At any vertex outside the projection r_v=u_v=0 and the vertex is saturated, hence even by A62's saturated one-path/cycle parity theorem. This bounds labels, not original order or alpha. For h_i=1 the residual graph is a clique: two independent residual leaves use at most four slots to hit K5 groups, so they extend through every K5, contradicting h_i=1. Therefore Z_i<=2q_i-binomial(q_i,2) as well.

## 2. Short residual-only paired cycles

On any residual-only cycle v_0,...,v_(l-1) of L_y, l>=5, all leaves are good at y (y is in a K5 at each leaf). By A7 step-two coherence, reverse order if necessary so v_i -> v_(i+2) is the local directed step-two arc; the reverse arc is absent. Consecutive pairs are nonconflicting and the paired edge images are {y,v_(i+2)}. Let z_i be the second member of f(y v_i). The full regular five-group at v_i containing y has vertices {y,v_(i-1),v_(i+1),v_(i+2),z_i}, all distinct. Its forced orientation is:
```
f(y v_i)       = {v_(i+2), z_i}
f(v_(i-1) v_i) = {y, v_(i+1)}
f(v_i v_(i+1)) = {y, v_(i+2)}
f(v_i v_(i+2)) = {v_(i-1), z_i}
f(v_i z_i)     = {v_(i-1), v_(i+1)}.
```
Indeed the first three rows force the remaining two by each vertex having indegree and outdegree two. At v_(i+2), v_i is outside its five-group containing y: the prescribed step-two reverse is absent and the two extras are the adjacent cycle vertices. If v_(i+2) is saturated, its distinct five-group containing v_i contains both v_(i-1) and z_i. Thus neither can be in its y-group.

* For l=5, v_(i-1)=v_(i+4), which is already in that y-group. Consequently every v_(i+2) is deficient.
* For l=6 or 7, whenever v_(i+2) is saturated, z_i is outside the cycle. It cannot be i or either adjacent vertex, i+2, i-2 (one-way step-two), or i+3 and i+4 (the disjoint group at the saturated forward target). This exhausts cycle positions.
* For l=8, the only remaining internal option when v_(i+2) is saturated is j=i-3. If v_i is saturated, the analogous group restriction for the step-two edge from i-2 to i excludes this option, since that edge hits i-3. If v_j is saturated, f(v_i v_j) contains v_(i-1)=v_(j+2), which lies in its y-group. Thus v_i lies in that group, necessarily as z_j. The two formulas for the same f(v_i v_j) would then give {v_(i-1),v_(i+1)} and {v_(j-1),v_(j+1)}, distinct for j=i-3. Contradiction. Hence internal z_i requires that the forward target is deficient, or that both i and i-3 are deficient. In particular with at most one deficient leaf, at least seven second slots leave the eight-cycle.

These restrictions apply regardless of the parity at y and without assuming closure.

## 3. Two-site charge

Let x,y be the two sites; b is the number of directed mutual memberships (0,1,2), B=1 iff b=2, c the intersection size of the saturated residual sets, z the number of shared saturated leaves with zero actual internal tags. Let S,D count odd saturated and odd deficient vertices; H=(u_x+u_y)/2. At a saturated unique residual leaf r=1, u>=2 and odd requires u>=4. At a shared leaf with some internal tag, u>=2 and odd requires u>=4, since the A62 r=2,u=2 odd case requires both tags external. At a shared leaf with no actual internal tag, the baseline is zero and odd needs at least two. At an unexposed leaf (r=0), odd needs four, even positive u needs two. Summing these bounds and exact tag conservation gives
```
2(q_x+q_y-b-c-z)+2S <= 2(q_x+q_y)-4B-2H
S+H+2B <= b+c+z.                                      (1)
```
Equality implies every unexposed saturated vertex has u=0 (and is even). For K=4, a counterexample has O=S+D>=6 by parity.

A clique-residual site of size three or four, odd t, at most one incoming hole, has u>=2. Otherwise all good leaves belong to cycles alternating two pure labels with equal capacities >=3, at most one cycle per label. With no K5 hole the exceptional residual capacity has no partner (or is <3); with a K5 hole, only two exceptional capacity-four labels could pair, and all other full labels would pair, requiring even t. This also covers a hole in a size-three residual clique. This fact and the exact tag ledger justify the following cases.

### 3.1 Deficits (1,3)

Here q_x=4 and q_y in {2,7,12}. If B=0 every source in R_x gives actual tags and each residual leaf has positive internal indegree in the K4, so z=0. If B=1, c<=3 and z<=1: any two shared vertices without an actual internal tag would have a conflict at x with a saturated source, impossible. Therefore b+c+z-2B<=4 except possibly x in R_y, y not in R_x, c=4, where it is five. The bound four would force D=2,S=4,H=0, contradicting the preceding odd clique-residual site lemma at x.

In the exceptional case R_x is a subset of the saturated leaves of R_y, y has no incoming hole, and q_y is seven or twelve. D=0 cannot give O>=6. If D=1 then S>=5 forces H=0. If x is odd, the clique-site lemma excludes this. Otherwise x lies in a cycle at y (u_y=0 and x good at y); its step-two predecessor in that cycle lies in R_y, since a K5 source cannot hit residual x. That predecessor is saturated, so its slot gives an actual tag at x, also contradicting H=0. Hence D=2,S=4,H=1,u_x=2,u_y=0 and equality in (1). Every residual-source image of row y belongs to R_y: any other image endpoint is unexposed saturated and would receive an actual tag; all reverse memberships at y are nonresidual. All row x images are likewise inside R_y; target y would produce an actual tag at y, and any target outside both rows is unexposed. Thus the projection is exactly R_y union {y}.

If q_y=7 then g_y=t_y-2 is odd. The all-cycle cover at y must have an odd number of full-five-to-residual cycles (each uses five residual leaves). Exactly one fits, leaving two residuals unable to lie on cycles. If q_y=12 then g_y=t_y-3 is even. Two full-five-to-residual cycles leave two uncovered residuals, hence there are none. All twelve residuals lie on pure cycles; length five requires five deficient leaves by Section 2, but only x is deficient among them. Therefore either a 12-cycle or two 6-cycles. Relabel x=0,y=1 and the other residual leaves in cycle order, starting with x. The two resulting finite necessary formulas are in two13.py; both UNSAT. CaDiCaL LRAT refutations were checked by Lean Std checker (199026 clauses in each; respectively 73476 and 71891 proof actions, checker true). No new path or degree cutoff is assumed. The graph-to-formula reduction is Section 4 plus these fixed cycle flags.

### 3.2 Deficits (2,2) with a size-three row

Rows have sizes 3 or 8. At size eight h=2 and Z<=4, so an independent triple among residuals would extend through every K5, impossible. Zero internal indegree leaves have degree at most two, and their at least five nonneighbors would have to form a K5 to avoid an independent triple, also impossible. Hence each size-eight residual has positive internal indegree. If B=0 and sizes are 3,8, the size-eight row thus gives each shared vertex a tag, z=0, and b+c<=4. With both rows size three, z<=1 by the clique conflict between two shared zero-tag vertices, and b+c+z<=4 (if b=1 then c<=2). If B=1, c<=2 and z<=c, so c+z<=4. Again (1) forces D=2,S=4,H=0, excluded by the size-three odd site lemma. Both-size-eight is not settled here.

## 4. Deficits (1,1,2), sizes (4,4,3)

Use the projection in Section 1. Let E_ab denote host edges, R_ia residual membership, F_ab,c image flags, G_v,ab same-five-group relations, odd_v parity. All constraints are necessary, not sufficient, for a host:
1. Each row has its exact size; residual incidence implies edge, site-site bits are fixed. Saturated labels can be ordered by membership bitmask without loss.
2. At most two represented image endpoints for every active edge, exactly two for residual-source edges. A nonresidual source leaf sends its flags within its unique K5. The same-group relation is transitive, each group has at most five represented leaves, its pairs carry one directed hit, and all nonresidual incoming arcs to a leaf number at most two. The clique-residual rows require at least one conflict arc on each residual pair.
3. Explicit residual external budget Z and reciprocal waste P. A3's A+2W<=4k, W=M+P, gives Z+M+2P<=4k; count slots that miss the neighborhood twice. For h>1, an independent (h+1)-subset must completely hit a K5, so it has at least five outgoing cross slots; if Z<5 no such subset. No residual K5 may occur. These weaker necessary tests also support the nonclique (1,3) formulas.
4. Actual tag iff, even tag counts and A62 saturated inequalities: r=1 or3 requires u>=2; r<=1 odd requires u>=4; r=2 odd requires u>=4 or both tags external; r=3 odd requires u>=4 or at least one external and u>=2. If u=0 at a saturated vertex, each good five-group capacity must pair with another equal capacity >=3. At a clique-residual site similarly the residual label, if nonempty, pairs with another equal capacity >=3. Enumerate the partition of incoming K5 holes, with their group relation fixed, and count unholed K5s modulo two. For a nonclique residual site, each affected K5 may pair with equal affected capacity or with as many residual leaves; any unpaired full five-group consumes five residuals. Remaining pure residual cycles use zero or at least five residual leaves. This is a relaxation of the necessary all-cycle condition.
5. O>=6 and even. For the tight two13 cases, fix exact u_x=2,u_y=0, both sites odd, row y contains all other labels, and all cycle edges and coherent step-two arcs from Section 2. The optional marks=True in two13 uses only the clean-row constraints: row x is clean (all four R_x leaves saturated), so its residual K4 is a tournament and its distinguished high-outdegree pair recipient exists by A61; the A11 c>=2M+4 condition applies at odd saturated recipients. Here c=u+#bad rows with zero actual internal tag. The other row has deficit three and no selected mark. No optional paired or one-path refinement is enabled for these two certificates.

The 64 directed masks on three sites reduce to 36 representatives under swapping the two identical unit-deficit rows; the number fixed by the swap is eight, so (64+8)/2=36. Every representative generated by exact bit permutations in masks() has a CaDiCaL UNSAT proof accepted by the Lean Std LRAT checker. The recorded manifest lists all 36 checked formulas, SHA256s, actions, and proof results. These base cases do not use any experimental one-path or mark refinements.

## 5. Reproduction and evidence boundary

Directory [FourMixed58](FourMixed58/) contains source tarball, manifest gzip, copies of the unchanged exact propositional gate compiler and verified checker from ThreeAnomaly58. Extract in that directory:
```sh
tar -xzf four58-src.tar.gz
gzip -dc certified-baseline.jsonl.gz > certified-baseline.jsonl
bash replay.sh
```
Use Lean 4.36.0-rc2 with bundled CaDiCaL 2.1.2 and leanc on PATH. Replay checks all 36 mask reps and both two13 formulas, verifying the CNF SHA256s before re-solving, then accepting only exit code 20 and LRAT=true from the Lean verified checker. The stored replay source is exactly the tested generator; unused optional modules (onepath and clean_shape) are not supplied because neither is used in this checkpoint. The proof certificates were generated and checked locally; replay regenerates them instead of storing large LRAT files. The graph-to-CNF necessity and short-cycle identities are prose, not end-to-end Lean formalized; the trusted checker and earlier Tseitin bridge provide finite refutation evidence. Independent mathematical review and scoped external priority remain pending. No new original problem count. Remaining K=4: both-size-eight (2,2); (1,1,2) with size-eight row; four unit sites with directed site-site residual incidences. Future work can use the general projection, smaller overlap bounds and stronger local path/mark constraints.
