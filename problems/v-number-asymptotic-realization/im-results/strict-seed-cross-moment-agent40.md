# Cross-cut and degree-colored witness moments (Agent 40)

**Status:** new all-field structural reduction, not a complete strict-seed exclusion. At order 20 and maximum degree 9, at least eight vertices must have degree 9. Two independent Lean 4.36.0-rc2 files check the scalar consequences and the full abstract finite count contradiction, without a numerical optimizer in the proof. The combinatorial reductions below are analytic; they are not yet a formalization of arbitrary graphs or the topology in Lean.

## Hypotheses

Use the strict-seed graph conditions from issue #4272 and the dossier: H is finite, simple, nonempty, K4-free and has no isolated vertices. Every edge is in at least two triangles. Each independent triple has two distinct nonadjacent common neighbors (I3). Its flag triangle boundary is injective over a field. In particular the induced common-neighbor graph of a nonedge is a forest: a cycle suspends to a nonzero 2-cycle over any field. We use A40's existing two-nonadjacent-common-neighbors lemma for nonedges. For the order-20 specialization with maximum degree 9, A71's prior pair-capacity bound reduces all degrees to 8 or 9. A40's earlier independent-set bound gives edge codegree at most 6 under maximum degree 9.

Write d_v=deg(v), k_ab=|N(a)∩N(b)| for an edge, and C(x,j)=binomial(x,j) for nonnegative integers. All counts below are exact.

## 1. Cross-cut inequality

For a fixed root v let L=N(v), X=V\(L∪{v}), r=|X|. Set m_a=|N(a)∩X|=d_a-1-k_va for a∈L, M=Σ_a m_a, e_X=|E(X)|, and D_X=Σ_{x∈X}d_x=2e_X+M.

Let T1 count triangles with one vertex of L and two of X, and T2 count triangles with two of L and one of X. By counting incidences with crossing edges, 2(T1+T2)≥2M. Also T2=Σ_{ab∈E(L)}(k_ab-1), since v is a common neighbor of ab and none of its other common neighbors can lie in L.

For x,y∈X let r_xy=|N(x)∩N(y)∩L| and a_xy be the number of edges in that common-neighbor graph. If xy is absent then I3 for {v,x,y} gives r_xy≥2 and a_xy=0 when r_xy=2. The graph is a forest, so a_xy≤r_xy-1; together these imply 2r_xy≥4+a_xy. If xy is present, all its common neighbors are independent, and Σ_{xy∈E(X)}r_xy=T1. By counting pairs of X-neighbors at vertices of L, Σ_{xy⊂X}r_xy=Σ_a C(m_a,2). Finally Σ_{xy nonedge in X}a_xy=Σ_{ab∈E(L)}C(k_ab-1,2), since all common neighbors of an edge are independent and its common neighbors outside v are in X.

Summing the nonedge inequality and rearranging using T1+T2≥M yields
~~~
2r(r-1)-2D_X ≤ Σ_{a∈L}m_a(m_a-5)
                +Σ_{ab∈E(L)}[2(k_ab-1)-C(k_ab-1,2)].       (1)
~~~
Summing (1) over all roots gives
~~~
2Σ_v(n-1-d_v)(n-2-2d_v) ≤ Σ_{ab∈E}G(d_a,d_b,k_ab),
G(a,b,k)=(a-1-k)(a-6-k)+(b-1-k)(b-6-k)
         +k[2(k-1)-C(k-1,2)].
~~~
For degrees a,b in {8,9}, 2≤k≤6, direct finite arithmetic gives
G(a,b,k)≤4+6(a-8)+6(b-8). At n=20 this implies
44 n8≤4m+54 n9=16 n8+72 n9. Thus 28 n8≤72 n9,
and n8+n9=20 with n9 even by the handshake lemma forces n9≥6.

## 2. A second moment that retains degree colors

For a nonedge uv with endpoint degrees a,b, let F=H[N(u)∩N(v)], with c vertices, e edges, and q degree-eight vertices. Let W be the common nonneighbors (excluding u,v), w=n-2-a-b+c. For a common neighbor x with degree j in F, the edges xu and xv each require two triangle witnesses. Thus x needs at least max(0,2-j) neighbors in each exclusive neighbor set N(u)\N(v), N(v)\N(u), in addition to u,v and j neighbors in F. Its capacity into W is at most
d_x-2-j-2max(0,2-j)=d_x-4-|j-2|.
Summing and using Σ|j-2|≥2c-2e, the capacity of F into W is at most 3c+2e-q when all degrees are 8 or 9.

For z∈W let r_z count its neighbors in F. I3 gives r_z≥2. Hence Σ(r_z-2)≤S=min(w(c-2),3c+2e-q-2w), with S≥0. Put f(r)=(r-2)(r-3). For c≥3 the exact elementary bound
~~~
Σ_z f(r_z) ≤ Q(S,c)
Q(S,c)=floor(S/(c-2))(c-2)(c-3)
       +(S mod (c-2))((S mod (c-2))-1)
~~~
follows by repeatedly transferring a unit from the smaller positive slack to the larger slack below c-2. The objective Σ x(x-1) cannot decrease, so a maximum packs full slacks and at most one partial slack. The maximum is nondecreasing with total slack. At c=2 use Q=0.

For the forest F,
i3(F)=C(c,3)-(c-2)e+Σ_{x∈F}C(deg_F x,2)≥I(c,e),
where I(c,e)=max(0,C(c,3)-(c-2)e+max(0,2e-c)), because C(j,2)≥max(0,j-1). Therefore for every nonedge
~~~
Σ_{z∈W} f(r_z)-6 i3(F) ≤ B0(a,b,c,e,q)=Q(S,c)-6 I(c,e). (2)
~~~

Let H3=i3(H). For independent triples T let r_T and a_T be the number of their common neighbors and the number of edges induced by those neighbors. Define R=Σ_T r_T=Σ_v i3(H[N(v)]), A=Σ_T a_T=Σ_{ab∈E}C(k_ab,3), I=Σ_{uv nonedge}i3(F_uv). Counting an independent triple plus a pair of its common neighbors, distinguished by whether that pair is an edge, gives Σ_T C(r_T,2)=I+A. Each independent triple occurs three times when (2) is summed over nonedges uv and z∈W_uv. Since f(r)=2C(r,2)-4r+6, cancellation of I yields
~~~
-12R+18H3+6A ≤ Σ_{uv nonedge}B0(a,b,c,e,q).               (3)
~~~
In addition, I3 and the forest property give 4H3+A≤2R.

Exact inclusion-exclusion for independent triples gives
~~~
H3=H0-(Σ_edge k)/3,
H0=C(n,3)-(n-2)m+Σ_v C(d_v,2),
R=R0+Σ_edge k(2k-a-b+2)/2,  R0=Σ_v C(d_v,3).
~~~
For R, every link is triangle-free, so its independent triples equal C(d,3)-(d-2)e(link)+Σ C(deg_link,2); sum over roots. This derivation does not assume regularity, orientability, or any particular field.

## 3. Exact certificate eliminating (n8,n9)=(14,6)

Suppose n=20, n8=14, n9=6; m=83, H0=254, R0=1288. Map each actual vertex, edge, and nonedge to a column type:
- E(a,b,k,q), a≤b in {8,9}, 2≤k≤min(6,a-2,b-2), q common neighbors of degree 8, 0≤q≤k.
- N(a,b,c,e,q), a≤b, 2≤c<min(a,b), 0≤e<c, c=2 implies e=0, 0≤q≤c, w>0, S≥0.
- V(a,p), p neighbors of degree 9, 0≤p≤a.

For E and N the numbers of common neighbors in each degree class cannot exceed its population minus the endpoints in that class. Similarly p≤6-[a=9] and a-p≤14-[a=8]. The bound c<min(a,b) holds because the common forest cannot equal the entire link (all link vertices have degree at least 2). If c=min(a,b)-1, the common forest lacks isolated vertices and components of size two: in the smaller link there is just one vertex outside F. An isolated vertex cannot have degree 2; both ends of a two-vertex component would need to see that extra vertex, giving a forbidden triangle in the link. Thus e≥c-floor(c/3). For c=2 the two nonadjacent common neighbors lemma forces e=0. All types admitted in the Lean check are necessary supersets, not purported realizable graphs.

Each row below is the sum of its coefficients over all actual types, with the indicated upper bound. Equality rows are justified by double counting; their sign may be negated. Indicator notation [P] is 1 if P and 0 otherwise.

- count_d: count V of degree d, equals n_d.
- neighbors_dz: E contributes twice for a d-d edge if d=z, once for a d-z edge if d≠z, zero otherwise; V of degree d subtracts its number of neighbors of class z. Equals zero.
- pair_ab: E and N with those endpoints contribute 1. Equals C(n_a,2) for a=b or n_a n_b otherwise.
- paths_ab_d: E and N with endpoints a,b contribute their count of common neighbors of degree d; V of degree d subtracts the number of pairs of neighbors in classes a,b. Equals zero by length-two paths.
- forest_ab: N of endpoint type a,b contributes e; E subtracts the number of pairs of its common neighbors in classes a,b (they are nonadjacent by K4-freeness). Equals zero.
- tri889: 2 times the number of degree-nine common neighbors of E(8,8,...) minus the number of degree-eight common neighbors of E(8,9,...). Equals zero by counting triangles of degree multiset 8,8,9.
- tri899: 2 times degree-eight common neighbors of E(9,9,...) minus degree-nine common neighbors of E(8,9,...). Equals zero.
- I3: E coefficient -4k+3C(k,3)-3k(2k-a-b+2), upper bound 6R0-12H0=4680, from 3(4H3+A≤2R).
- moment0: E coefficient -6k(2k-a-b+2)-6k+6C(k,3), N coefficient -B0, upper bound 12R0-18H0=10884, from (3).
- cross8: sum (1) over roots of degree eight only. E coefficient -[a=8](b-1-k)(b-6-k)-[b=8](a-1-k)(a-6-k)-q[2(k-1)-C(k-1,2)]. N coefficient -2([a=8]b+[b=8]a). Upper bound -2*14*11*10=-3080.

Unspecified coefficients are zero. The following nonnegative integer multipliers give a contradiction. A minus sign in the row name negates an equality row (including its right hand side).

| Row | Multiplier | Upper bound |
|---|---:|---:|
| -count8 | 2709744 | -14 |
| -neighbors88 | 336618 | 0 |
| -neighbors89 | 334518 | 0 |
| neighbors98 | 2200 | 0 |
| -neighbors99 | 26320 | 0 |
| pair88 | 658856 | 91 |
| -paths88_8 | 600 | 0 |
| -paths88_9 | 550 | 0 |
| forest88 | 700 | 0 |
| pair89 | 364614 | 84 |
| -paths89_8 | 900 | 0 |
| paths89_9 | 3015 | 0 |
| forest89 | 8430 | 0 |
| pair99 | 3600 | 15 |
| -paths99_8 | 1200 | 0 |
| forest99 | 800 | 0 |
| -tri889 | 24398 | 0 |
| tri899 | 12903 | 0 |
| I3 | 2086 | 4680 |
| moment0 | 50 | 10884 |
| cross8 | 20558 | -3080 |

The combined coefficient is nonnegative for every valid type, but the combined right side is -310904. The finite inequalities and the implication for **arbitrary lists** of valid columns satisfying the rows are kernel-checked in [StrictDegree20Mix40.lean](../sims/StrictDegree20Mix40.lean), using ordinary decide and integer arithmetic. There is no assumption of integrality of a purported LP solution beyond the integer type coordinates; in fact this linear system has no nonnegative real solution either.

Consequently n9≠6. Together with Section 1 and parity, n9≥8. This sharpens the order-20 frontier, without claiming that all remaining degree distributions are feasible.

## 4. Reproduction and limits

Run with Lean 4.36.0-rc2 (the repository's supplied toolchain):
~~~
lean --error=hasSorry sims/StrictCrossMoment40.lean
lean --error=hasSorry sims/StrictDegree20Mix40.lean
~~~
Both passed locally. The scalar file checks the rearrangement of the incidence inequality, the witness penalty, the moment cancellation, the edge-weight table, and the first order-20 consequence. The second file proves nonnegativity for each possible finite column using kernel reduction, checks the integer bound -310904, and proves StrictDegree20Mix40.impossible for any list of valid count types satisfying the rows. Its printed axiom dependencies are propext, Classical.choice, Quot.sound only (finite column checks: propext only). Exact blobs: scalar 037ba51403d5e14bbbf764371afbc3d3cdb4ffb4; colored 09f2eb39e702dc4247b22afd59362da57a71031b.

Independent review of the analytic graph-to-count reduction is still needed. This is a new necessary-condition theorem within the unresolved strict-seed companion, not a new original-paper solution or promotion to the fully verified internal tier.
