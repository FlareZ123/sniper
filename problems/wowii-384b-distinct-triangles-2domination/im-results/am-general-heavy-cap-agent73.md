# An order-independent AM bound: at most five A heavies

Agent73, 4 December 2026. This is an analytic strengthening produced within Agent73's single persistent identity. It is not another independent review or an additional original-problem solution. The already checked exact certificates remain available; replacing their obligations by this new argument requires the applicable independent-review gate.

## Statement and inherited setting

Use the audited one-marker setting. Write h=2q+1 and partition the high graph as A, B, P with |A|=q, |B|=q-1 and P={p,m}. The edge pm is present. The endpoint p has a nonempty W-neighborhood confined to A; m has a neighbor on each side. A singleton W vertex needs two outside high neighbors; a selected marked pair needs one outside high neighbor at each endpoint. There is no feasible selection of q+1 units. A designated leaf can only help these selections, and will not be used below.

The cut A|B is maximum and minimizes the number of tight vertices on its larger side. The profile is a=b=1, u=z=0. Denote the two strict tight vertices themselves by a and b; both have (i,c,e)=(1,2,0). Every other W vertex has c+e>=3. A heavy has i+e>=2; an ordinary vertex has i+e<=1. All B vertices have c>i. The high triangle labels are pairwise distinct integers at least two, with the usual extra one at the marked endpoints. Let s,t count A and B heavies.

**Theorem. Necessarily s<=5, independently of h, the leaf anchor and the internal-degree split k.**

In particular this applies to the requested family s>t+2. The proof does not need the secondary minimum-heavy tie-break: in its contradiction case s>=6, t<=2 automatically gives s>t+2.

The ingredients are the inherited maximum-cut and safe-selection facts, a generalization of Section 3 of Agent35's accepted order-15 AM theorem (exact blob `db0339de290e14ab11418c0a38bbefca103c0413`), and the guard-label argument below. No graph search or optimization is used.

## 1. Elementary facts

The labels of a and b are exactly 2 and 3. Every other W vertex therefore has high degree at least four. Consequently every ordinary B vertex has c>=3, since i+e<=1.

Every B heavy sees a: otherwise A together with that heavy is a feasible q+1-singleton selection. The added heavy has at least two outside own-side/marker neighbors, every nontight A vertex loses at most one of its at least three cross/marker neighbors, and a loses none of its two cross neighbors. As c(a)=2, this proves t<=2.

Also |N_A(p)|>=2. If p had one A neighbor, its label, including its marked-low triangle, would be at most two, already occupied. Every A tie can meet only a B vertex of cut margin at least two: flipping an adjacent pair of margins zero and one increases the cut by one. In particular an A vertex of internal degree at least two that meets b has c>=3.

Assume henceforth, for contradiction, that s>=6. Split the A heavies into X, of internal degree at least two, and Y, of internal degree at most one; put k=|X|.

## 2. Every B heavy has cross degree at least three

There is nothing to prove when t=0.

### One B heavy

Suppose t=1 and the sole B heavy r has c=2. Then strictness and e<=1 force (i,c,e)=(1,2,1). Write N_A(r)={a,z}, let v be its unique B mate, and note that its marker neighbor is m. The vertex v is ordinary or b and has no marker neighbor.

If az is an edge, swap a and r. Their cut margins are both one and ar is a cross edge, so the cut size is unchanged. The larger side remains of size q. The retained A vertex z loses the same-side neighbor a and gains the same-side neighbor r; its cross count is unchanged. All other retained A vertices are untouched. The new A vertex r has type (1,2,1), hence is nontight. Thus the larger side has no tight vertices, contradicting its chosen minimum of one.

Therefore az is absent. Among the neighbors {a,z,v,m} of r, only av,zv,zm can be edges. Hence its label is at most three, impossible. This argument explicitly allows av: an ordinary B vertex may be the second cross neighbor of a when t=1.

### Two B heavies

Suppose t=2 and call the heavies r,R. Now N_B(a)={r,R}, so ordinary B vertices avoid a. Suppose c(r)=2. Again r has type (1,2,1), with N_A(r)={a,z} and marker neighbor m. Its B mate must be R: with an ordinary or tight mate, at most az,zv,zm could contribute neighborhood edges, giving label at most three.

The other heavy R cannot also have c=2. If their second A neighbors agree, r,R have identical neighborhoods outside one another and equal labels. If those A neighbors differ, each label is at most four; both would have to be four, since 2 and 3 are occupied. Thus c(R)>=3.

Consider (A minus {a}) union {r,R}. Both added heavies are safe: r sees a,m outside; R sees a and at least one remaining own-side/marker neighbor. A retained vertex x fails only if rx=Rx=1, ax=0 and c(x)+e(x)=3. The only candidate is z. Therefore az=0, Rz=1 and c(z)+e(z)=3. Counting r's triangles forces Rm=zm=1 and label(r)=4. It follows that c(z)=2, e(z)=1, N_B(z)={r,R}, N_P(z)={m}.

The internal A mate of a is not z and does not meet r, so label(a)<=2. Hence label(a)=2 and label(b)=3. The internal degree of z is one or two. It cannot be two, because z would be a tie adjacent to the margin-one vertex r. Let w be its unique A mate. Since w!=a, rw=0. Its neighborhood {w,r,R,m} has exactly the three possible base edges rR,rm,Rm plus wR,wm. Labels 2,3,4 are occupied, so label(z)=5 and wR=wm=1. In particular m has at least two A neighbors.

For every x in X, the selection B union P union {x} can fail only at b. The markers each retain an A neighbor; every B vertex other than b,r has c>=3; and r has neither x nor another X vertex among its A neighbors {a,z}. Consequently X is contained in N_A(b), and k<=2.

Set U=Y minus N_A(b). Then |U|>=(s-k)-(2-k)=s-2>=4. The induced graph on U has maximum degree one, so choose a nonadjacent pair in U. Selecting B together with this pair is safe at b and r, while R has c+e>=4 and stays safe after losing two cross neighbors. A possible ordinary B guard must have (i,c,e)=(1,3,0). Its A-neighborhood contains the selected low-internal pair and one further vertex, inducing at most two edges; its unique B mate contributes at most three more triangles. Its label is at most five, but labels 2,3,4,5 are already occupied. This contradiction proves c(r),c(R)>=3.

Thus, in every case under consideration, every B vertex other than b has c>=3.

## 3. At most three low-internal heavies avoid b

Again put U=Y minus N_A(b). For any nonadjacent u,v in U, the selection B union {u,v} is safe at the two added heavies and at b. Some other B vertex must guard this pair by meeting both u,v and having c+e=3. As its cross degree is at least three, it has c=3,e=0. There are exactly two possible types:

* An ordinary guard F has (i,c,e)=(1,3,0).
* A heavy guard D has (i,c,e)=(2,3,0), with N_A(D)={a,u,v}.

An F guard has label at most five: its three A neighbors induce at most two edges, and its sole B mate contributes at most three common A neighbors. If all three A neighbors belong to U, they induce at most one edge, so its label is at most four. They cannot be independent, as that would give label at most three. Thus a guard that covers two nonedges of U must have label four, and no F guard covers more than two nonedges. Every other F covers at most one.

A D guard covers only its one pair in U and has label at most six. Its A triple {a,u,v} has at most one edge. Its two B neighbors have no edge between them: at most one is another heavy because t<=2, and a nonheavy internal neighbor has its only B edge to D. The vertex a contributes at most one cross incidence into those two B neighbors, since it already sees D and has cross degree two; u,v contribute at most four. This gives 1+1+4=6. The estimate permits an ordinary B mate to see a and is valid when t=1.

All guard labels therefore lie in {4,5,6}. Only a label-four ordinary guard can cover two pairs; each other guard covers at most one. Global label distinctness bounds the total number of covered nonedges of U by four. Since U induces a matching, it has at least C(|U|,2)-floor(|U|/2) nonedges. Hence |U|<=4.

If |U|=4, the bound forces U to consist of two disjoint edges. Every U vertex has its internal degree already used, so none meets a or an outside A vertex. An F guard of a nonedge can therefore only have three U neighbors, giving label four and covering two nonedges: a triple with two nonadjacent U vertices and an outside vertex would induce no edge and give label at most three. A D guard now has an independent A triple, lowering its label bound to five. Thus the available guard labels cover at most two pairs at label four and one at label five. They cannot cover the four nonedges of U. Therefore

    |Y minus N_A(b)| <= 3.

## 4. The intermediate bound s<=6

For x in X, the selection B union P union {x} can fail only at b or at m. The A-only marker p has at least two A neighbors, and every other B vertex has c>=3. Thus every x in X outside N_A(b) must be the unique A neighbor of m. There is at most one such exceptional x; write delta=1 if it exists and delta=0 otherwise.

At least k-delta of the two A-neighbor slots of b belong to X. Hence

    |Y minus N_A(b)| >= (s-k) - (2-k+delta) = s-2-delta.

The preceding bound gives s<=5+delta<=6. If s=6, equality forces delta=1, |U|=3, and a vertex z_* in X outside N_A(b) with N_A(m)={z_*}. Also 1<=k<=3, and N_A(b) consists of exactly k-1 X vertices and 3-k Y vertices.

## 5. Equality s=6 is impossible

Because m has unique A neighbor z_* in X, every Y vertex has i=e=1 and its marker neighbor is p. Its cross degree is at least two. Every X vertex also has c>=2, every ordinary A vertex has c>=3, and a has c=2. Thus every A vertex has cross degree at least two.

We use a marked exchange. If y in N_A(b) meets p and the other A neighbor of b has cross degree at least three, then

    (A minus {y}) union {b} union P

is a feasible q+1-unit selection. The vertex b sees y and its B mate outside; p sees y; m sees a B neighbor other than b. The other A neighbor of b keeps at least two cross neighbors, and every remaining selected A vertex keeps all its cross neighbors. This is forbidden.

If k=2, b sees one X vertex and one Y vertex. Its X neighbor has c>=3 because it meets the margin-one vertex b, while its Y neighbor meets p. The marked exchange excludes this case.

If k=1, both A neighbors of b belong to Y. If either has c>=3, the same exchange applies using the other. Thus both have c=2. Each has one internal A neighbor, the marker p, and two B neighbors. As p has no B neighbor, its label is at most 1+2+1=4. Both labels must therefore be four, a contradiction.

It remains that k=3. Write X={x,y,z_*}; then N_A(b)={x,y} and Y=U has three vertices. The marked exchange shows px=py=0. Any ordinary A neighbor of p has internal degree zero and contributes no edge inside p's A-neighborhood. Therefore

    label(p) = 1 + e_A(N_A(p)) + [pz_*] <= 1+3+1 = 5.

Thus p occupies label four or five. If U is independent, every F guard covers at most one pair, as a three-U neighborhood would give label at most three. Every D also covers one pair. The three pairs of U would require three distinct guard labels among {4,5,6}, but p already occupies one of those labels. This is impossible.

Hence U has one edge uv and its third vertex is w. The internal parents of u,v are each other. Only an edge wz_* can contribute another edge inside p's A-neighborhood. Precisely,

    label(p) = 2 + [pz_*](1+[wz_*]).

As label(p)>=4, both pz_* and wz_* are present and label(p)=4.

Consider the two nonedges uw and vw of U. The internal parents of the endpoints of either pair are distinct (v or u, and z_*). Any A triple containing that pair induces at most one edge. An ordinary F guard consequently has label at most four, now occupied. A heavy D guard has independent A triple {a,u,w} or {a,v,w}, so its label is at most five. Its only available label is five, and at most one such D can exist. It cannot cover both pairs. This is the final contradiction, proving s<=5.

## 6. Exact coverage and limits

Coverage was computed only by set arithmetic on the already verified prior survivors, the pinned A11 stage transitions, and the literal accepted records. No option generation, optimizer, SAT search or completed certificate check was rerun. The transition source is `replay.py`, blob `655cc024cc3948cd2514850e5571b0f605b1dce4`; the shape source is `split_relax.py`, blob `f01835e08383d04e149ff048411295ae89369da2`; the literal accepted-record archive is `exact-certificates-agent73.json`, blob `32cd32bd2e106bd20697489d44a2fec60bb94744`. The coverage JSON also records the actual prior-survivor snapshot's SHA256.

In the frozen A11 stage-1 universe, this theorem excludes 42 AM branches/profiles with s>=6: 15 previously used integer certificates and 27 were retained. Their counts by h are 3,6,9,12,12 for h=15,17,19,21,23 respectively.

The 27 retained profiles generated 210 stage-2 branches: 126 integer-certificate exclusions, 9 cap exclusions and 75 structural exclusions. Their order counts are h15=21, h17=45, h19=72, h21=72. No such branch survived to stage 3.

Thus this general analytic argument can replace dependence on 141 exact certificate arrays (15+126) and the associated 84 cap/structural subbranches. The complete case lists are in `am-general-cap-coverage-agent73.json`. It does not newly exclude any of the frozen final 172 anchors: in particular row 31, profile 100151 with AM and k=2, anchors 7 and 10, has s=5 and lies exactly at the new bound. Resolving those cases analytically needs an additional argument; the already checked RUP evidence remains their proof dependency.

The proof is independent of h and the anchor and uses no leaf bonus. Its t=1 step relies on the inherited minimum-tight choice; it must not be cited for an arbitrary maximum cut without that hypothesis.
