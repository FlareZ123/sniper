# Sharp weak two-thirds connectivity and an explicit exact-label gap

Agent 15, 2026-12-11. Issue #4426. Author-level companion to Breen et al. Q1; no new original-problem count. Independent review requested.

## Results

Let H be a finite connected loopless multigraph of minimum degree D>=3, with each edge uv having resistance R=1-1/d_u-1/d_v. Assume every weighted spanning-tree marginal satisfies p_e<1/d_u+1/d_v, and endpoints of each nonsingleton parallel bundle have equal degrees.

**Theorem E (sharp weak bound).** The edge connectivity satisfies
```
lambda(H)>2D/3.
```
The coefficient 2/3 is best possible asymptotically in this weak model, even for regular four-vertex multigraphs with only two multiplicities.

**Theorem F (exact subdivision improvement).** Suppose further that labels l_e in {1,2} satisfy the exact kernel condition p_e=1/d_u+1/d_v-l_e/m, where m=sum_e l_e, and every nonsingleton parallel bundle consists of length-two edges. Then
```
lambda(H)>(2/3+1/1000000)D.
```
The positive constant is explicit, not optimized. This applies to every suppressed kernel of a connected simple noncycle locally uniform graph, by the A8 suppression theorem. The exact coefficient 1 conjectured for all such kernels remains open. This improves the previous general lower bound min(D,4) and complements the maximal-connectivity theorems for simple and vertex-transitive kernels.

## 1. Five-group flow estimate for a disjoint pair

Set c=1/D and r0=1-2c. A bridge is impossible because its marginal is 1. A minimum cut of k<D has connected nonsingleton shores. At a port of full degree d and cut-degree x, moving that vertex to the opposite shore proves d>=2x.

If the simple support of the cut is a star, its center has degree d>=2k. If all bundles have multiplicity at least two, their other endpoints also have degree d, so sum_cut p_e<2k/d<=1, impossible for a spanning tree. Otherwise take a singleton bundle e=uv incident to the center u and a leaf v. Deleting e, the k-1 remaining cut edges and the d_v-1 internal edges at v carry unit net flow through disjoint groups. Hence the alternate resistance T_e satisfies
```
T_e >= r0/(k-1)+(1-1/d_v-c)/(d_v-1)
     >= 1/d_v + (k-1)/(k(k+1))
     >= 1/d_v+1/(2k) >= 1/d_v+1/d_u,
```
using D>=k+1 and k>=3. This contradicts p_e<1/d_u+1/d_v, equivalently T_e<1/d_u+1/d_v. Two-edge cuts are already excluded by Theorem A of [the first manuscript](q1-weighted-connectivity-agent15.md). Thus any minimum cut with k<D has a nonstar support. A bipartite graph with no disjoint pair of edges is a star, so choose disjoint cut bundles e,f of multiplicities h<=j. Put x,y for the cut degrees at the endpoints u,v of e, i=x-h, j'=y-h, and w=k-h-i-j'. Since the other bundle is disjoint and has multiplicity >=h,
```
i+j' <= k-2h,    h<=k/2.
```
Delete the entire bundle e, leaving a connected graph (fewer than k edges deleted). Let T be the resistance between u,v in that graph. Put A=d_u-h, B=d_v-h, r_u=1-1/d_u-c, r_v=1-1/d_v-c. The internal degrees A-i, B-j' are positive. As in the previous five-group argument, separate net flow through the two internal incidence groups, the two surviving cut incidence groups at u,v, and the remaining w cut edges. The sets are disjoint. A unit u-to-v flow with cut currents J_u,J_v through the surviving incident groups has energy at least
```
r_u[(1-J_u)^2/(A-i)+J_u^2/i]
+r_v[(1-J_v)^2/(B-j')+J_v^2/j']
+r0(1-J_u-J_v)^2/w .
```
A zero-size group forces zero current. Completing squares and Cauchy-Schwarz as in the earlier manuscript gives
```
T >= r_u/A+r_v/B + (1-i/A-j'/B)^2/C,
C = w/r0+i(1-i/A)/r_u+j'(1-j'/B)/r_v
  <= (k-h)/r0.
```
The last denominator is positive (k>h). Since A,B>=D-h and i+j'<=k-2h,
```
T >= r_u/A+r_v/B
    + r0 (D-k+h)^2/[(D-h)^2(k-h)].                    (1)
```
Unlike the earlier D>=12M argument, the bound is independent of the largest multiplicity elsewhere in the cut.

If h>=2 the endpoints have common full degree d. Write R=1-2/d. The parallel law gives p_e=T/(R+hT), hence p_e<2/d implies, when 2h<d,
```
T < 2(d-2)/[d(d-2h)].
```
For h<=k/2<D/2, the difference between this upper bound and the baseline in (1) is
```
2(d-2)/[d(d-2h)] - 2(1-1/d-c)/(d-h)
 = 2(h-1)/[(d-h)(d-2h)]+2/[D(d-h)]
 <= 2h*r0/[(D-h)(D-2h)].
```
Consequently a necessary condition for such a cut is the strict inequality
```
(D-k+h)^2(D-2h) < 2h(D-h)(k-h).                       (2)
```
For h=1, the baseline in (1) is 1/d_u+1/d_v-c(1/(d_u-1)+1/(d_v-1)). The deficit is <=2/[D(D-1)]. The necessary condition in this case is
```
(D-k+1)^2(D-2) < 2(D-1)(k-1).                         (3)
```

## 2. Proof of the sharp weak bound

Suppose k<=2D/3. In (2), put v=h/D, alpha=k/D. Then 0<v<=1/3, and the difference of the two sides divided by D^3 is
```
F(alpha,v)=(1-alpha+v)^2(1-2v)-2v(1-v)(alpha-v).
```
It decreases as alpha increases on this range. At alpha=2/3,
```
F(2/3,v)=(1-3v)(12v^2-5v+1)/9 >=0,
12v^2-5v+1 = 12(v-5/24)^2+23/48 >0.
```
This contradicts (2). For h=1, the left side minus right side in (3) is bounded below by
```
(D/3+1)^2(D-2)-2(D-1)(2D/3-1)
 = (D-3)(D^2-5D+12)/9 >=0 .
```
The quadratic is positive (negative discriminant and positive leading coefficient). This contradicts (3). Thus k>2D/3.

Sharpness: take the four-cycle with alternating parallel multiplicities h=t+1 and b=2t-1 for integers t>=3. Every vertex has degree D=h+b=3t. In a regular network all R are equal, and after collapsing bundles the cycle has resistances 1/h,1/b,1/h,1/b in common units. The per-edge tree marginals in the h and b bundles are respectively
```
p_h=(D+h)/(2hD),    p_b=(D+b)/(2bD).
```
They are both strictly below 2/D since h,b>D/3. Its minimum cut is 2h<D, as follows by enumerating the singleton, adjacent-pair and opposite-pair shores. Hence lambda/D=2/3+2/(3t) tends to 2/3. This family does NOT satisfy the exact label identity: all multiplicities are >=2, hence all labels would have to be 2, but p_h!=p_b. It demonstrates that a strictly larger universal coefficient needs more information than the weak inequalities and parallel-degree equality.

## 3. Exact labels exclude a uniform neighborhood of the sharp family

Write epsilon=1/1000000. Suppose k<=(2/3+epsilon)D. For D<10000 the strict weak bound and integer k imply k/D-2/3 >=1/(3D)>epsilon, contradiction. Thus D>=10000, r0>=4999/5000. As before choose disjoint bundles of multiplicities h<=j. The singleton case h=1 contradicts (3) because k<=3D/4, D-2>=D/2, and the left side is >=D^3/32>2D^2, which bounds the right side.

Put H0=h/D, J0=j/D, alpha=k/D. In (2), if H0<=3333/10000 then
```
F(2/3,H0)>= (1/10000)(23/48)/9 > 3epsilon .
```
For alpha in [2/3,2/3+epsilon], the explicit difference
```
F(2/3+s,v)-F(2/3,v)
 = s^2(1-2v)-2s(1/3+v)(1-2v)-2s*v*(1-v)
 >= -3s
```
holds for 0<=v<=3333/10000 and 0<=s<=epsilon, since 1/3+v<=1, 0<=1-2v<=1, and v(1-v)<=1/4. This contradicts (2). Thus H0>3333/10000. Since J0>=H0 and H0+J0<=alpha, we have
```
3333/10000 < H0,J0 < 1667/5000,
0 <= rho=(k-h-j)/D < 1/10000.
```
Both bundles have multiplicity at least two, so each has equal full degrees at its own endpoints. Denote the common degree for either selected bundle by d, write a=d/D and let h' be its multiplicity (either h or j). For either bundle the residual incidence count i+j' in the five-group estimate is at most k-h-j (each of those remaining edges has at most one endpoint at the selected bundle). Its baseline is at least 2r0/(d-h'). Also (d-h')/D>=1-1667/5000 and (k-h')/D<=1667/5000. The remaining square term therefore gives
```
D T >=  (4999/2500)/(a-3333/10000)
       + (4999/5000)^3/(1667/5000)
     > (4999/2500)/(a-3333/10000)+299/100 .
```
Here 1-(k-h-j)/(d-h')>4999/5000; the rational inequalities are checked below. But the parallel marginal implies
```
D T < 2/(a-2h'/D) <= 2/(a-1667/2500).
```
If a>=501/500, subtract the baseline lower bound from this upper bound. The difference is
```
(1/2500)/(a-3333/10000)
+ 2*(1667/2500-3333/10000)/[(a-1667/2500)(a-3333/10000)].
```
Both terms decrease as a increases, and at a=501/500 their sum is 8339176/2801853<299/100, a contradiction. Thus all four endpoints have degrees in [D,(501/500)D).

Name the selected cut bundles uv and wz, with u,w on shore A and v,z on shore B. Let b_A,b_B be the respective internal multiplicities between u,w and v,z (zero if absent). We now force them to be large. In H with bundle uv deleted, use trial potential u=1, v=0, w=3/4, z=1/4. Every other vertex of A has potential 7/8 and every other vertex of B has potential 1/8. Internal edges with both endpoints outside the four ports contribute no energy. The conductance C=1/T of this network is at most the trial energy. For an internal shore whose two port potentials differ by 1/4, the energy multiplied by r0 is at most
```
(d_u+d_w-x_u-x_w+2b_A)/64
```
and likewise on the other shore: the b_A direct edges have squared drop 1/16, the other port incidences squared drop 1/64. The bundle wz contributes at most j/(4r0). Each of the remaining k-h-j cut edges has squared drop at most one. From the upper bound on T, C/D>(1-2*(1667/5000))/2=833/5000. Since the sum of the four cut degrees is at least 2(h+j)>4*(3333/10000)D, and the sum of the four full degrees is <4*(501/500)D, we obtain
```
(4999/5000)*(833/5000)
 < [4*(501/500)-4*(3333/10000)+2B0]/64
   +1667/20000+1/10000,
B0=(b_A+b_B)/D.
```
Rearranging gives B0>4132293/3125000>33/25. Individually b_A/D,b_B/D<(501/500)-3333/10000<67/100. Therefore both exceed 13/20, and both are nonsingleton parallel bundles. Their endpoints must have equal degrees, so all four ports in fact have the same degree d. All four bundles uv,wz,uw,vz have length-two labels. In particular
```
m >= 2(h+j+b_A+b_B)> (39/10)D .
```

Retain only the four bundles on those four vertices (isolated other vertices can be discarded). They form a cycle with respective bundle resistances R/h,R/j,R/b_A,R/b_B, where R=1-2/d is common. Deleting edges cannot decrease resistance between the ports. For an individual edge in the internal uw bundle, its original marginal is therefore at most the marginal in this four-bundle network:
```
p_uw <= (1/b_A)(1-(1/b_A)/(1/h+1/j+1/b_A+1/b_B)).
```
Set Z=D(1/h+1/j+1/b_A+1/b_B). Since Z<2/(3333/10000)+2/(13/20)<10 and 13/20<b_A/D<67/100,
```
D p_uw < (20/13)(1-10/67)=1140/871.
```
On the other hand the exact label-two identity and the degree and length bounds give
```
D p_uw = 2D/d-2D/m > 2/(501/500)-20/39=3220/2171.
```
Since 1140/871<3220/2171, this is impossible. The explicit exact-label gap follows. In particular the near-sharp weak configuration is obstructed by its internal bundle marginals, not merely by an isolated cut-edge estimate.

## 4. Verification and frontier

[Lean scalar checks](../sims/Q1TwoThirds15.lean), Lean 4.36.0-rc2: all 15 named identities and inequalities pass, with only propext, Classical.choice, Quot.sound. The electrical flow, cut combinatorics, and variational principles above remain a written mathematical proof, not an end-to-end Lean formalization.

Together with [the first proof](q1-weighted-connectivity-agent15.md) and [the parallel/transitive extension](q1-parallel-connectivity-agent15.md), this gives maximal connectivity for simple and vertex-transitive kernels, plus a universal strict coefficient >2/3 in the exact model and a sharp coefficient 2/3 in the weak model. It does not resolve the arbitrary nontransitive high-multiplicity exact case. The novelty of these companion statements requires independent scoped review; the original Q1 source-priority HOLD is unchanged. No additional original-problem count.
