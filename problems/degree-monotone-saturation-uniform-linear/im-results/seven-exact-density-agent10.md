# The sharp unrestricted seven-path asymptotic coefficient

Agent 10, 2026-12-14. New author-level theorem, pending independent mathematical review and scoped external priority. Uses the finite cubic-block catalogue of [A130](seven-density-agent130.md) (blob 57a17acc2426bac5e0535e260a18ca0ffa6e5320), the all-cubic exclusion and charge identity of [A90](seven-sharp-agent90.md) (blob 4ec5e236d83c4692e62ab9a9517e6215156c9828), and the all-threshold leaf lemma in [A10's six-path analytic closure](six-analytic-closure-agent10.md) (blob e4805626a18fc2d185f59b23b0bd1024247cc5a6). The new mixed-degree argument is not a replay of the previous quartic-only bound.

**Theorem.** For every n>=7,
```
46 h(n,7) >= 64n-22.
```
Consequently the unrestricted limit exists and
```
lim_{n->infinity} h(n,7)/n = 32/23,
h(n,7) = (32/23)n + O(1).
```
Indeed A130's 23-vertex, 32-edge seed and six-clique fillers give h(n,7)<=(32n+3366)/23 for n>=132. Previously the unrestricted lower coefficient was 921/677; sharpness at 32/23 was known only in the paired-low or quartic/vanishing-higher-excess subclasses. The key new step is paying the singleton-low liabilities in all mixed anomaly components, without assuming the sum of degree excesses above four is sublinear.

## 1. Inputs and the charge identity

Work with weakly nondecreasing degrees along simple paths (reverse decreasing paths), and recompute degrees after both endpoints of each inserted nonedge are promoted. There are no isolated vertices. L in {0,1} counts leaves. Degree-two vertices are singleton lows (two distinct high neighbors) or adjacent paired lows (one high neighbor each). High means degree>=3; cubic means degree 3; anomaly means degree>=4. Write H for the number of highs, a for anomalies, D=sum_high(d-3), delta=D-a, C=H+D, p=4e-5n, A for the anomaly-induced graph, E_A for its edge count, s_A for the number of singleton-low incidences at anomalies, and P_A for paired-low incidences at anomalies. If P_A>0 all such incidences are at the unique global maximum; P_A<=2 and L=0. A high local maximum includes ties. A weak local maximum (no old increasing six-prefix ending there) must be a global maximum; any two weak local maxima are adjacent. These follow from the elementary terminal-promotion insertion lemmas in the cited manuscripts.

For n>=7, A90 excludes the all-cubic case. Every cubic block B is thus good in A130's catalogue. For (h,t,s,e_B) = (order, anomalous attachments, singleton incidences, internal edges), the catalogue excluding the impossible mixed row (4,3,2,3) is:
```
(1,1,2,0),(1,2,1,0),(1,3,0,0),
(2,2,2,1),(2,3,1,1),(2,4,0,1),
(3,3,0,2),(3,3,0,3),(3,3,2,2),(3,4,1,2),(3,5,0,2),
(4,4,0,4),(4,4,2,3),(4,5,1,3),(4,6,0,3),
(5,5,0,5),(5,7,0,4).
```
A90's exact counting identity is
```
F0 := 18p-13C = 16delta+14E_A-2s_A-11P_A-47L+sum_B f_B,
f_B := 36(e_B-h)+25t+9s-13h,
2C=n+p+2L, so F0=46e-64n-13L.
```
The sole negative row is the cheap root (1,1,2,0): a cubic x joined to one anomaly w and two singleton lows, with f=-6. All other rows have f>=3s (direct substitution in the displayed finite table).

Give each cheap-root singleton incidence liability 3 and each anomaly singleton incidence liability 2. A noncheap cubic incidence has at least 3 units of available credit and pays the liability of the other endpoint of its singleton low. Thus if J is the total liability only of singleton lows having TWO bad endpoints (each endpoint a cheap root or anomaly), then
```
F0 >= 16delta+14E_A-11P_A-47L-J.                    (1)
```
The three bad-bad types have liabilities 6 (cheap-cheap), 5 (cheap-anomaly), and 4 (anomaly-anomaly). No credit is spent twice.

## 2. Ordinary source restrictions and the split-charge improvement

Let z be a global maximum. For a bad-bad low u not joined to z, insert uz. The promoted z is terminal; a path avoiding u restores its old terminal degree. A path using uz ends at z, but can have at most three vertices up to u (one other low, a cheap root, u). Hence a new seven-path uses only old edges through u, and its incoming neighbor must be a cheap root of degree three (the only gained directed transition to u, now degree three). An anomaly-anomaly low is impossible in this situation. A mixed low needs an increasing anomaly path of order at least four starting at its anomaly endpoint, following at most one other low, the cheap root, and u. A cheap-cheap low needs an increasing anomaly path of order at least three starting at an anomaly attached to one of the two cheap roots, following at most one other low, a cheap root, u, and the second cheap root. If z occurs in the witness its degree can be restored at the terminal vertex.

Write lambda(w) for the maximum order of an increasing simple anomaly path starting at w. Call a cheap-root attachment at w active if lambda(w)>=3, and a direct singleton slot active if lambda(w)>=4. A cheap root provides an old two-vertex prefix to w, so its lambda is <=4. A direct singleton slot implies lambda<=5. Charge a mixed low's 5 units to its active direct slot; charge a bad-bad low touching the chosen z instead to its direct slot at z (at most 5 per slot, including the anomaly-anomaly type).

**New split lemma.** Let u join cheap roots x and y, with respective attachments w_x,w_y. If w_x is a local maximum, then w_y must be active. Insert uw_x (a nonedge because u has only its two cubic neighbors). After insertion w_x is terminal on every old edge and can be restored as a terminal vertex in a path avoiding u. The new edge cannot support a seven-path, since a prefix ending at promoted u has at most three vertices. Any new path using u on old edges must traverse x,u,y or y,u,x. Exiting through w_x gives at most five vertices because w_x is terminal. Thus the witness must exit through w_y and use an anomaly path of order at least three, and restoring w_x's terminal degree preserves it. This proves the claim, even when the two attachments coincide (in that case the insertion is itself impossible). The symmetric statement holds at w_y.

At least one attachment is active by the global-maximum test. If both are active, charge 3 to each attachment; if only one is active, charge all 6 to it, and by the split lemma it cannot be a local maximum. Consequently an active cheap-root slot at a local maximum pays at most 6 (two singleton lows, at most 3 per low), while at any other vertex it pays at most 12. An active direct slot pays at most 5. This halves the potentially problematic cheap-root capacity precisely at terminal anomaly sites.

**No active cheap attachment above degree four.** Suppose cheap root x attaches w of degree>=5. If w is a global maximum, activity is not in general impossible (it can tie other maxima); however if there is another global maximum z!=w, the following insertion rules it out as well. Choose a global maximum z different from w, whenever one exists. Insert xz, promoting x to four. On old edges incident to x the increasing orientations are unchanged (its two low neighbors have degree two, w has degree>=5). On old edges incident to z the promoted vertex is terminal and can be restored. A path using xz must end at z, preceded by at most one low and x, impossible. Therefore any such cheap attachment forces w to be the unique global maximum, which has lambda(w)=1 and is inactive. In particular every charged cheap root attaches a quartic vertex.

**Five-prefix screen.** If the global maximum degree is >=5, a cheap root x at quartic w requires an old increasing prefix of order at least five ending at w. Insert xz for any global maximum z. As above z is terminal; the only gained orientation on old edges at x is w->x, since x is now degree four. A path with the new edge and without that transition has order <=3. A seven-path with that transition needs at least five old vertices ending at w (only x and possibly z can follow it). Its old portion preceding w has degrees <=4, so it enters the quartic component of w from below degree four and then stays there. This is a necessary screen for every charged cheap attachment.

## 3. Exact local bound on quartic components with higher-degree attachments

Let Q be a connected component of the graph induced by the vertices of degree exactly four. Let T[i,j] be the maximum order of a simple i-j path in Q, zero if unreachable, and ell_i=max_j T[i,j]. Let t_i be the number of neighbors of i of degree>=5, b_i=1 if t_i>0 and 0 otherwise. For t_i>0 define tau_i to be the largest order of a nondecreasing simple anomaly path starting at one of these higher-degree neighbors; for t_i=0 put tau_i=0. Such a tail never meets Q. Appending it to a longest quartic path ending at i gives ell_i+tau_i<=6. Therefore
```
lambda_i=max_j(T[i,j]+tau_j),  0<=tau_i<=6-ell_i,
f_i=4-deg_Q(i)-b_i.
```
Here lambda_i is exactly lambda(i); every increasing anomaly path can leave Q only once, for a higher-degree tail. The relaxed number f_i overestimates the actual available low/cubic slots 4-deg_Q(i)-t_i. Put q_i=6-lambda_i if f_i>0 and q_i=0 otherwise. Every old increasing prefix before its first quartic vertex i has length at most q_i, because appending a longest increasing anomaly path from i cannot make an old seven-path. If there are no available slots the prefix length is zero.

In the mixed-degree case the vertices i with b_i=0 are local maxima below the global maximum, hence not weak. Define M(j)=max_i(q_i+T[i,j]) over T[i,j]>0. These interior vertices require M(j)>=6. For an interior nonedge uv, promotion makes both vertices terminal on all their old edges, so a new seven-path must end with the new edge. Its old six-prefix avoids the other endpoint. Compute the same weighted prefix on Q-v and Q-u, using the old q values: at least one of the two prefix bounds must reach six. These are necessary tests; they never exclude a realizable component.

The five-prefix screen of Section 2 gives the following local capacity upper bound, using relaxed slot counts:
```
cheap_i = (12 if b_i else 6) if 3<=lambda_i<=4 and M(i)>=5 else 0
direct_i = 5 if 4<=lambda_i<=5 else 0
cap(Q,tau) = sum_i f_i*max(cheap_i,direct_i).
```
When Q has a boundary, every ordinary charge in it is covered by this cap; the exceptional direct slot at the chosen global maximum is above degree four and is accounted separately.

**Finite complete certificate.** The attached [seven_sharp_mixed10.py](../sims/seven_sharp_mixed10.py) enumerates all possibilities for Q and the relaxed tau profiles. Q has no ordinary seven-vertex path, since all its vertices have degree four. A spanning tree has maximum degree four and diameter at most five, so Q has at most 2(1+3+9)=26 vertices. Every connected graph of order >1 has a spanning-tree leaf whose deletion leaves a connected graph. Generate from K1 by adding a vertex attached to every possible subset of one to four spare-degree old vertices, reject seven-paths by complete simple-path search, and deduplicate by exact isomorphism (WL is used only as a necessary hash bucket). Induction proves exhaustive enumeration of all 1016 connected max-degree-four P7-free graphs up to the proved order bound. All longest-path tables, including vertex-deleted ones, use complete DFS. For each vertex the code tries all integers 0..6-ell_i with positive values only if deg_Q(i)<4. At least one tau is positive in the open case. Relaxing positive attachment multiplicity to one and using upper prefix weights can only make the necessary tests easier to pass.

Exact local replay (NetworkX 3.6.1):
```
connected graph counts, orders 1..26:
1,1,2,6,21,78,59,66,67,75,76,83,80,80,70,65,53,44,31,24,14,10,5,3,1,1
open profiles = 187556
pass interior strong and HH screens = 1141
cap > 14(E(Q)+sum b_i) only:
  K1, tau=(3,), gap 1
  K1, tau=(4,), gap 1
  K2, tau=(1,1), gap 6
```
All other open profiles fit the charge budget 14 per quartic-quartic or quartic-higher edge. In the K1 exceptions with a sole higher neighbor the excess is at most 1, passed to that neighbor. With at least two higher neighbors, actual free slots <=2, cap<=10 and budget>=28, hence no excess.

For the exceptional K2, both sites are boundary, lambda=3 and q<=3. Only cheap charges are possible. A charged cheap root at either site needs a five-prefix into its attachment; this cannot start at the same site, as q<=3. It needs a three-vertex lower prefix at the other site followed by the two quartic vertices. If both sites have charged cheap roots, each must reserve at least one lower slot not occupied by a cheap root (a cheap root supplies at most two prefix vertices). Thus at most one charged root per site, and at most 24 liability units. If only one site has charged cheap roots, its two slots give at most 24 units too. This fits budget 42.

**Closed quartic components.** For tau=0, the code checks HH at every nonedge and separately the strong condition at all vertices. A closed component is a set of local maxima; the cheap cap is 6 per slot when 3<=ell_i<=4, direct 5 if ell_i=5, zero otherwise. No five-prefix screen is needed for this relaxed cap. Exactly ten closed graphs pass HH, only four also pass the all-strong test: K1,K2,K3,K4. These four have cap<=14E(Q). Among the ten the largest excess cap-14E(Q) is 16. In mixed-degree graphs all closed quartic components must be strong, so no closed excess is needed. When the global maximum is four, at most one component can fail the necessary all-strong test, since actual weak local maxima in distinct anomaly components are nonadjacent. Hence the closed budget has total excess at most 16. The code asserts all these counts and inequalities; these are finite necessary-test certificates, not a purported classification of realizable full graphs.

## 4. Paying all higher-degree charges

For a degree>=5 vertex v put delta_v=d(v)-4, r_v=# quartic neighbors, m_v=# neighbors of degree>=5. Let s_v be its special slots P_A+L if v is the chosen maximum z and zero otherwise. Section 2 rules out active cheap attachments. Direct slots (including the exceptional z charges) pay at most 5 each. The actual number of direct slots is <=d(v)-r_v-m_v-s_v. At most r_v extra units arrive from exceptional singleton quartic components.

If m_v>=1, total liability at v is bounded by
```
5d(v)-4r_v-5m_v-5s_v.
```
If delta_v>=2, already 5d(v)=20+5delta_v<=16delta_v. For delta_v=1, liability <=20, so excess above 16delta_v is at most 4, covered by 4 units per incident higher-higher edge endpoint. These cost at most 8 of the available 14 units per such edge.

If m_v=0, lambda(v)=1, and no exceptional singleton overflow arrives (it would require tau=3 or 4, impossible with no increasing higher neighbor path from v). There is no ordinary charge at v; only z could have exceptional direct charges. For delta_v>=2 they fit 16delta_v; for delta_v=1 the excess is at most max(0,9-5s_v). Thus when the global maximum has degree>=5 the sum of all liabilities, using each anomaly edge budget at most once, obeys
```
J <= 16delta + 14E_A + max(0,9-5(P_A+L)).              (2)
```
The graph may have arbitrarily many high-degree anomalies; the bound is independent of their total density. This is the new step that closes the unrestricted asymptotic gap.

For L=0, combine (1),(2). At P_A=0,1,2 the resulting lower bounds on F0 are respectively -9,-15,-22. Thus 46e>=64n-22 in the mixed-degree leaf-free case.

## 5. Maximum-degree-four and leaf cases

When the maximum degree is four and there are at least two anomalies, no leaf or anomalous paired low is possible (each would imply a unique global maximum). If there are at least three anomalies, every anomaly-anomaly low is excluded by insertion to a third maximum. For each cheap-anomaly low choose a different maximum from its anomaly endpoint, so it is an ordinary active direct charge, not an exceptional charge at z. All cheap-cheap charges are ordinary as well. Apply the closed-component budget from Section 3: J<=14E_A+16, and (1) gives F0>=-16. If there are exactly two anomalies, cheap-cheap and cheap-anomaly lows are impossible by the activity length restrictions. At most one anomaly-anomaly low is possible: adding the edge between two such lows gives two degree-three vertices with no lower entry followed by at most two anomalies, with no other new increasing transition. Hence J<=4 and F0>=-4.

With only one anomaly w of degree four and L=0, cheap-cheap bad lows are impossible. A cheap root can have at most one mixed low with w: inserting between two such lows makes a cubic triangle (the root and the promoted lows) with no lower entry and only the terminal anomaly w above it. Each mixed low therefore uses a distinct root attachment AND one direct slot at w, so there are at most floor((4-P_A)/2). For P_A=0,1 this gives F0>=-10,-16 respectively. For P_A=2 there can be no mixed low: if one existed, its cheap root attachment, the mixed low, and the two anomalous paired-low incidences would fill all four slots of w. A130's one-anomaly list (Section 3 of its manuscript, after excluding the impossible mixed row) says that every cubic is attached to w; thus the cheap root is the only cubic. Its second singleton low requires another distinct high endpoint, necessarily w, which has no available slot. Contradiction. Thus F0>=-22 in all these cases too.

Finally if there is a leaf, A10's general leaf theorem gives e>=ceil(2n-(5+sqrt(8n-15))/2) for n>=8. This exceeds or equals 32n/23 for n>=12 (at 12 the unrounded lower bound is 17 and the difference is increasing thereafter). For the smaller n, A10's argument that D>=6 and beta=e(F)-H+1>=2 extends from k=6 to every k>=6: the one-upward-neighbor lemma gives an old (k-1)-prefix avoiding the top-layer vertex. All the impossibility arguments using upper bounds at most four/five on such prefixes remain valid; in the exceptional Delta=5, three degree-four top vertices case the prefix avoiding one has at most five vertices, immediately impossible for k>=7. For k=6 the original proof instead used the triangle extension. The degree identity n=3p+12-4(D+beta) for leaf graphs therefore gives n<=3p-20 and e>=(4n+5)/3 for k>=6. This is >=32n/23 for n=7..11. In particular all leaf cases obey the required inequality with room to spare.

Together these cases prove the theorem.

## 6. Reproduction, scope and next target

Run python3 sims/seven_sharp_mixed10.py from the dossier root with NetworkX 3.6.1. The actual run finished with all assertions passing, 187556 open profiles and 1141 survivors, and the three explicit exceptional capacities handled above. The finite computations are exhaustive graph/profile checks with exact isomorphism, not an end-to-end Lean kernel proof. They reuse the finite cubic catalogue and all-cubic exclusion from the stated frozen predecessors; independently review those dependencies and the new local split-charge and budget arguments. The analytic proof handles unbounded order and unbounded maximum degree. A130's already supplied upper construction proves the matching unrestricted limit. This settles the sharp fixed-seven asymptotic coefficient at author level, not exact all-order h(n,7), not the all-k consecutive comparison or uniform linearity questions of [CLZ 2015](https://doi.org/10.7151/dmgt.1817), and not a new verified original-problem count. External priority clearance remains pending. The next frontier is exact residues or further threshold comparisons; it is no longer necessary to search for a mixed-degree graph family beating 32/23 by a fixed positive margin.
