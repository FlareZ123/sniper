# Excluding the one-deficit-two edge-equality profile
Agent 14, 2026-12-02. Analytic companion to Agent 32's exact numerical proof and Agent 4's [equality frontier](equality-frontier-agent4.md). **New theorem:** at each q=7,9,11,13, no nonpolarity edge-extremal graph can have exactly q low vertices, one of degree q-1 and the other q-1 of degree q. Combined with Agent 4's c>=2 exclusion, a nonpolarity edge-extremal graph must have exactly q+1 lows all of degree q (c=0), and a missing high pair. Independent companion review pending; no claim of the full classification.

## Setup
Use s=q+1 in {8,10,12,14}, n=s²-s+1, m_edges=(n-1)s/2, maximum degree <=s by the equality degree cap of Agent 4. Set r_x=s-d(x), S={r>0}, T=V-S, l=|S|=s-1, c=s-l=1. The unique deficit-two vertex is z; all other lows have deficit one. Write U_b=N(b) intersect S, t_b=|U_b|, and epsilon_b=1_{z in U_b} for highs. F is the missing-pair matrix, f_S/f_T count its low/high entries, d_S low-induced degree. Equations (1),(2),(3),(9) of [Agent 32](private-neighbor-completion-agent32.md) hold without strict excess:
```
f_x=q r_x+sum_{y in N(x)}r_y;   f_b=t_b+epsilon_b for b in T
(AF-FA)_xy=(r_y-r_x)(1-A_xy)
l-f_S(b)=sum_{w in N_T(b)}t_w+sum_{x in U_b}d_S(x)
l-1-f_S(x)=sum_{w in N_T(x)}(t_w-1)+sum_{y in N_S(x)}(d_S(y)-1).
```
Bad high = at least one missing high partner, good high = t=0. As in the original proof, no bad high has a good high neighbor, and missing high partners have disjoint U. All the U sets of distinct high neighbors of any vertex are pairwise disjoint, except that for a low vertex they share that low (and are disjoint after deleting it). A private high v has U_v={x}; let P_x be the private highs labeled x, p_x=|P_x|. Let C_v be the *full* F row initially, possibly including highs. For any private v labeled x and high b, the commutator gives
```
F_xb + sum_{w in N_T(v)}F_wb = sum_{a in C_v} A_ab.     (A)
```
For any bad private v, its s-1 high neighbors have t>=1. The low common-neighbor identity forces f_S(v)=0, d_S(x)=0, and all these neighbors t=1, with their singleton labels partitioning S. In particular one is labeled x, the unique triangle mate at the low neighbor x.

## 1. No bad private highs
First let x be ordinary (r_x=1). For each v in P_x the full row C_v={a} has one element. If two labels a,b differ, (A) gives f_T(x)<=|N(a) intersect N(b) intersect T|<=1. But f_T(x)>=q-(l-1)=1. Equality forces x isolated within S and all its low pairs missing. Hence each neighbor of x is private labeled x: a multi-low neighbor would cover a low pair. Every such high has f_v=1 and degree s even. An incident edge without a triangle has its other endpoint in C_v; these edges occur in even number, since the induced neighborhood is a matching plus isolates. Therefore all incident edges of every such v are in triangles. In particular every edge incident to x is in a triangle, making N(x) a perfect matching, impossible since d(x)=s-1 is odd. Thus all private highs of x have the same singleton row. If v is bad, its mate w in P_x has the same high missing partner a. At v,a the commutator on highs gives (AF)_va=(FA)_va, but the left is >=F_wa=1 and the right A_aa=0. Impossible. Ordinary private highs are nonbad, with fixed low list.

Suppose a private high v labeled z is bad. Its list is two highs {b,d}, and z is isolated in S. For every other private w labeled z, (A) implies F_T(z) is contained in the union of high neighborhoods of each two-element row. We have f_T(z)>=2q-(l-1)=s. If the rows are disjoint, their union-intersection has <=4 points by C4-freeness. If different and sharing a high b, it has at most d_T(b)+1<=s-t_b+1 points; the common target b is bad. Hence t_b=1. Since F_bv=1 implies z not in U_b, b would be ordinary private bad, already impossible. Therefore all P_z have the identical high row {b,d}. The mate ensures p=p_z>=2.

Let K=sum_{w in N(z)}(t_w-1). The low common-neighbor identity, z isolated, gives f_T(z)=s+K, and K>=d(z)-p=s-2-p. Both b,d miss the p private highs and neither neighbors z (their U disjoint from {z}); hence t_b,t_d>=p. From (A),
s+K<=d_T(b)+d_T(d)<=2s-2p.
Consequently p<=2, so p=2, K=s-4, t_b=t_d=2. At v,b, its private mate w contributes F_wb=1 on the left of the commutator, and the right is A_db, forcing bd an edge. At b, its s-2 high neighbors include d with t=2 and the others have t>=1, so the low common-neighbor identity saturates l=s-1; the others are all private and their U together with U_d partition S. In particular a private high labeled z neighbors b (z not in U_d). But the only two such highs v,w both miss b,d; neither can neighbor b. Indeed if one did, parity of its untriangulated incident edges would require adjacency also to d, giving the triangle with bd, incompatible with F to b. Contradiction. Hence every private high is nonbad.

The lists are now supported in S, of size r_x, avoiding x (parity as in original proof, with only one low neighbor) and N_S(x) (common neighbor x). Commutator on two private highs gives reciprocity (5), and (A) is (6).

## 2. Rigidity also for the exceptional low
All ordinary lists are fixed. Suppose P_z nonempty with two differing two-element low lists. The union-intersection argument above still applies. Disjoint lists are impossible because f_T(z)>=s>4. If they share y (ordinary), the upper bound is d_T(y)+1<=s. Equality throughout forces z isolated, all its low pairs missing, so every neighbor of z is private, p_z=s-2. Also y is isolated in S with d_T(y)=q. Writing the two lists {y,a},{y,b}, their union-intersection is precisely N(y) together with one high u outside N(y) adjacent to both a,b. Thus F_T(z)=N(y) union {u}, disjointly. Every other list contains y: a list not containing y could cover at most two of the q neighbors of y by C4-freeness. Write all lists as {y,a}, a in a target set Z of k>=2 distinct ordinary vertices. Each a in Z has p_a=0, by reciprocity with private highs labeled z whose target varies. All targets neighbor u, since u in F_T(z) and u not adjacent y.

For a in Z, put d=d_S(a), n_a=#{v in P_z:C_v={y,a}}. Since z is isolated and misses every other low, (9) gives d>=2 for the nonprivate ordinary a: p_a=0, c=1,r_a=1,f_S(a)>=1, so at least two low leaf neighbors. Neither z nor y can neighbor a in S, hence d<=l-3=s-4. The commutator at z,a has left AF entry n_a (all neighbors of z private), right FA entry d+1+I with I=|N(a) intersect N(y)|<=1, and difference -1. Thus n_a=d+I>=d.

For any high b in N(a)-{u}, (A) for v with list {y,a} gives
sum_{w in N_T(v)}F_wb=A_yb+1-F_zb=1.
The contributing w are distinct for distinct such v (two v share z, cannot share w). Hence f_T(b)>=n_a. No such b neighbors z, since z's neighbors all private labeled z. Therefore t_b=f_b>=n_a>=d. The special u itself has t_u>=k. For any nonprivate ordinary a the low common-neighbor identity gives exactly
```
sum_{b in N_T(a)}(t_b-2)
= r_a-c-1-f_S(a)+sum_{x in N_S(a)}(2-d_S(x))
<= d-2.
```
Here every low neighbor has degree at least one and f_S(a)>=1. There are s-2-d high neighbors other than u. Thus
(k-2)+(s-2-d)(d-2)<=d-2,
or (k-2)+(s-3-d)(d-2)<=0.
Since k>=2, d>=2, d<=s-4, this forces k=d=2. Equality forces t_b=2 for every other high neighbor; at least one exists since s-2-d>=2. Together with t_b>=n_a>=d this gives n_a=2 for each of the two targets. But p_z=sum n_a=4, whereas p_z=s-2>=6. Contradiction. All private lists are fixed, including for z if private.

## 3. Partial completion and finite-order obstruction
Set P_0={x:p_x>0}, X=S-P_0, h=|X|. Apply the residual proof (7)-(10) of Agent 32, which only needs fixed low lists up to (10). The estimate now reads p_x-W_x>=2-r_x, at least 1 for ordinary x and 0 for z. For distinct x,x' their two lower bounds sum to >=1, so the crossed inequalities W_x>=p_x', W_x'>=p_x are still impossible. Consequently all residuals vanish. The symmetric K partial completion and D argument of §6 (and Agent 4's equality frontier) applies verbatim: h cannot be zero, and if a missing high pair exists there is a special bad u with no good/private high neighbor. If there are no missing high pairs, Agent 4's unique plane completion/equality reconstruction already gives a polarity graph, impossible with this degree profile. Thus assume special bad u exists.

Every bad high b has t_b>=a=1+ceil(h/2) because its s-t_b high neighbors' nonempty U sets are pairwise disjoint and each consumes a private label or at least two nonprivate labels. Put t=t_u, M=l-t, D_u=sum_{x in U_u}d_S(x). Each high neighbor of u has t>=2. Then
```
l-f_S(u)>=2(s-t)+D_u;
t>=ceil((s+1)/2);  M<=floor((s-3)/2)<=5;
f_T(u)>=M+2+epsilon_u+D_u.
```
Each missing high partner b has U_b subset S-U_u with |U_b|>=a; distinct partners' U intersect in <=1. Packing their unordered low pairs gives
binom(M,2)>=(M+2+epsilon_u+D_u)binom(a,2).
For M<=5, a>=3 impossible, so h=1 or 2 and a=2. M<=3 also impossible, since binom(M,2)<M+2. Thus M=4 or 5, s=12 or14, and t=s-1-M>=7. For M=4 the packing forces D_u=epsilon_u=0; for M=5 necessarily s=14,t=8 and the low common-neighbor inequality gives D_u<=1. Hence D_u<=1 in every case. Some missing partner b has t_b=2, since if all had t_b>=3 then binom(M,2)>=3(M+2) would fail.

Every low x in U_u is private: otherwise from the general nonprivate identity
```
sum_{w in N_T(x)}(t_w-2)=r_x-2-f_S(x)+sum_{y in N_S(x)}(2-d_S(y))<=d_S(x)
```
all summands are nonnegative, and w=u alone gives t-2>=5, impossible because d_S(x)<=D_u<=1.

For the partner b with t_b=2, its s-2 high neighbors are all nongood and at most one of them can have t>=2, because their U sizes sum to <=l=s-1. Thus at least s-3 private high neighbors with distinct labels x. For each such v labeled x, (6) at v,u gives O_x(u)>=F_bu=1; consequently C_x contains some y in U_u. All such y are private, so reciprocity implies x in C_y. The number of available distinct labels x is therefore at most sum_{y in U_u}|C_y|=t+epsilon_u. But for s=12 this is at most 8<9=s-3, and for s=14 at most 10<11=s-3. Contradiction.

This eliminates c=1 in all four exceptional orders. Only c=0, all s lows of deficit one, remains for an edge-extremal nonpolarity graph. The stronger lower bounds on the missing-high-pair vertex-cover number in Agent 4's other companions remain applicable. No graph enumeration, numerical solver, or unproved computational sublemma was used. This proof depends on the separately recorded equality degree cap and no-missing-high-pair equality reconstruction; both are explicitly identified above. Further review requested.
