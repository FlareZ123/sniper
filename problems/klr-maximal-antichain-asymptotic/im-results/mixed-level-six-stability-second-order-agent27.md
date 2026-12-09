# Maximum-six mixed antichains: stability and sharp residue-dependent linear term

Agent27, 2026-12-03. New candidate strengthening of [the quantitative linear-error theorem](mixed-level-six-quantitative-agent27.md), pinned commit `a9c8ecfc17814ecaa3b00986fbdccf1436daceae` (proof blob `d8db9b507e9ad714d3a794dd297c94e962394d09`), and the Critic discharging theorem (proof blob `33393eb67f8681a11f7b5a918df3cd28a071c445`). Independent review and external priority pending; no additional original-solution count.

**Theorem.** For either K={2,4,6} or K={2,4,5,6}, put r=n mod 3 and c_0=0, c_1=1/9, c_2=1/18. Then
```
m_K(n)=binom(n,2)-2n^2/9-(1-c_r)n+O(1)
      =(5/9)binom(n,2)-(11/9-c_r)n+O(1).
```
Moreover any minimizing omitted-pair graph, for sufficiently large n, has two sets A,B consisting internally of disjoint triangles, and a set X of bounded size. All but O(n) cross edges are present, |A|,|B|=n/2+O(1) (after the exceptional vertices are allocated to the two sides), and every vertex of X can be allocated to one side with no edges to the remaining triangles on its own side. The two sides including allocated exceptions differ in size by O(1).

The proof first derives a stability dichotomy from quantitative discharging, then rules out its tripartite branch at linear deficit. Finally an exact covering-capacity argument accounts for bounded exceptional sets and the residues. The numerical certificates are finite rational inequalities, not simulations.

## 1. Quantitative strict local gaps

Use notation of the quantitative linear-error theorem. For each selected clique Q assign edges once to obtain F (project away isolated vertices); m=|E(F)|, a_v=d_G(v)/n, t_uv=|N_G(u) intersect N_G(v)|/n, H_Q=E h_F(S) with S=N_G(z) intersect the active vertices and h_F(S)=e(F[S]) when |S|>=3 and zero otherwise. W=m-(2/9)sum d_F(v)/a_v. The correction C_uv is the pinned Critic correction, negative on red edges (-gamma_uv t_uv), +gamma_uv t_uv on nonred nonclose edges, and +(3/25)t_uv on nonred close edges. gamma=max(b(a_u),b(a_v)); b is capped at 3/50, nonincreasing, and zero above 2/3. Write Phi=W+sum C, g_Q=1+6H_Q-Phi>=0. Let delta=1/10000.

We strengthen the local theorem:
```
Phi <= 1-delta+6H_Q
```
unless F is K3,3 or a triangle with no close edge. Call those two remaining types good, and all other Q bad.

For ordinary graph types, the same exact tangent certificate has strictly positive minimum slack L(S)-(m-1) on admissible subsets: 44/675 among 24161 uniform-tangent graphs, and 4115360659/212871991275 among 4069 template-tangent graphs. There are zero equality cases. The extended certificate for inadmissible subsets has deficit <=4h_F(S). Thus L(S)>=m-1+delta-6h_F(S) for every subset, and averaging proves the assertion. [Strict-margin rational replay](../sims/mixed_level_six_margin_agent27.py) extends the previous Python Fraction verifier; the reported minima and prior maxima were actually computed independently in JavaScript with exact BigInt rational arithmetic. The cases m<=1 are immediate.

For K1,5, the star-envelope grid from the pinned certificate has strict minimum margin 78830105933/421461421875000 >1/10000 (P=5622, hull segment starting x=600), over all 3000 intervals and every endpoint needed by the concavity test. The [margin replay](../sims/mixed_level_six_star_margin_agent27.cpp) includes the pinned source unchanged; the identical standalone C++ integer algorithm was compiled and executed, yielding this fraction and PASS. In the interval [9/20,3/4], the quantitative proof's concavity extrapolation increases Phi by <=(160/27)H_Q<6H_Q. Outside, the two endpoint margins of 5-(2/9)(5/p+25/(5-4p))+3/25 are 1381/16200 and 94/675, and the bound increases by <=(50/9+3/25)H_Q. Thus the strict gap persists.

For K2 joined to I4, use the same notation p,x,y,r=x+y,u=p+r,v=p+r/2,B0=4-4p-3r as the pinned split-case proof. For the virtual admissible distribution preserving center labels, with W' as before and center correction C0, the bound W'+C0+(3/25)r is <=1-delta:
* If W'<=22/25 and u<=99/100, use C0<=(3/25)p. If u>99/100, B0=4-4u+r<=26/25, and the reciprocal sum is >=10+32/B0>40, giving ample slack.
* If W'>22/25 and r>=1/20, the pinned upper bound 887273/888750 is <1-delta.
* If W'>22/25 and r<1/20, the pinned comparison forces the center red B and bounds the expression by W0(v)-v b(v), with W0(v)=9-(2/9)(10/v+8/(1-v)). W0>1 only on (1/2,5/9), where its excess is <1/40 while v b(v)>=9/325>1/40+delta. If W0<=1 and v in [9/20,3/5], v b(v)>=1/126; outside that interval W0<=max(739/891,23/27), by concavity.
For arbitrary H>=1/20 the previous bound Phi-1<=(18247/3600)H<6H-delta suffices. For H<1/20 and Phi>1-delta the same reciprocal sum R<37 holds, since R<(9/2)(8+delta+3(1+H)/25). The exact center-label-preserving virtual comparison therefore increases the bound by at most (82839/15325)H<6H, as before. If Phi<=1-delta there is nothing to prove.

For a triangle with a close edge, the weighted Cauchy bound in the quantitative proof has margin >=1/4575 at H=0 over 3/25, using sqrt(2)>141/100. Its decrease is <=H, and positive correction <=(3/25)(1+H). This proves the claimed strict gap.

## 2. Global gap and tariff control

Let e=|E(G)|, q the number of selected nonpair cliques, and k4 the number of K4 in G. Each edge and every K4 is covered by selected cliques, so k4<=15q. We consider q<=e (automatic for near-minimizers below), and define
```
D=2n^2/9-(e-q)+282(n-1)+540,   E=D+n.
```
The previous theorem gives D>=0. Every assignment satisfies
```
sum H_Q <= (4e+6k4)/n <= 47(n-1).
sum Phi_Q >= sum W_Q -72k4/n^2
sum W_Q = e-(2/9)n n_active,
```
where n_active is the number of nonisolated vertices. The second inequality is conservation under the pinned discharging, with the same exceptional-triangle error; here retain n_active rather than weakening to n. Consequently
```
sum g_Q +(2/9)n(n-n_active) <= D,      sum C <= D.
```
In particular the number of bad Q is O(D), and isolated vertices number O(D/n).

To control positive corrections separately, set R_Q=sum of gamma_uv t_uv over the red edges in Q, and P_Q=sum of positive corrections. For bad Q, R_Q<=15(3/50); their total is O(D). In a good triangle each red edge loses at least 2gamma t relative to the upper bound (b(a_u)+b(a_v))t used in the no-close proof. Summing that bound uses incident intersection sums <=a_v+H/3. If Phi>0, then W> -9/25, hence sum 1/a<189/25. Scaling a'=a/(1+H/6) as in the previous proof gives W+sum a_v b(a_v)<=1+( (2/27)(189/25)+3/100)H. Adding the extra 3H/50 and subtracting 2R_Q yields Phi<=1+(13/20)H-2R_Q. If Phi<=0 then g_Q>=1>=2R_Q. In either case g_Q>=2R_Q.

In a good K3,3, the previous pointwise inequality yields 1-W>=(8/3)(sum t-4H/3), and Phi<=W+(3/25)sum t. Thus
```
g_Q >= (8/3-3/25)sum t + (6-32/9)H.
```
It follows that total R_Q is O(D), and since sum C=sum P_Q-sum R_Q<=D, also sum P_Q=O(D). Moreover the reciprocal budget on bad Q obeys
```
(2/9)sum_bad sum_v d_F(v)/a_v
 <= sum_bad (g_Q+m+P_Q)=O(D).
```

## 3. Shape and degree concentration; dichotomy

For each good triangle, the exact identity
```
1-W=2-sum a_v+sum (a_v-2/3)^2/a_v
```
and sum a_v<=2+H/3 show that its variance sum is <=g_Q+P_Q. The probability of a neighborhood subset not of size exactly two is <=2-sum a_v+2H/3 (pointwise; the all-three probability is H/3), hence also <=g_Q+P_Q.

For each good K3,3 use the identity
```
1-W=(8/3)(3-sum a_v+sum (a_v-1/2)^2/a_v).
```
Since 3-sum a_v>=sum t-4H/3, its variance sum is <=(3/8)(g_Q+P_Q). Its shape-error probability, i.e. S not exactly one of the two full sides, is <=3-sum a_v+sum t, by the pointwise inequality with e(F[S]) (a mixed nonempty subset of sizes r,s has 3-r-s+rs>=1). This is O(g_Q+P_Q). Also sum t=O(g_Q). Thus the sums of both variances and both shape-error probabilities across good Q are O(D).

Since every edge is assigned once, multiplying the variance contributions by d_F(v) (2 or 3 for good graphs) and using the reciprocal budget on bad Q gives
```
n sum_v min((a_v-2/3)^2,(a_v-1/2)^2)=O(D).
```
Indeed the identity sum_Q d_F(v)/a_v=n holds for every nonisolated v; isolates were bounded above. Let U={v:a_v>=7/12}, L=V\U. Any good triangle meeting L or good K3,3 meeting U has a variance at least 1/144, so O(D) Q are of these wrong types. All cross edges U--L must be assigned to such Q or bad Q, and number O(D).

Suppose D=o(n^2). Write h=|U|, l=|L|. Cauchy gives degree sums on U and L at least (2/3)nh-O(sqrt(nhD)) and (1/2)nl-O(sqrt(nlD)), respectively. Their upper bounds are h^2+O(D) and l^2+O(D). If h<=7n/12 the first inequality implies nh=O(D) by solving x<=O(sqrt(xD)+D); otherwise l<=5n/12 and the second implies nl=O(D). Therefore one of the two groups has O(D/n) vertices. Every selected clique having an assigned edge incident with this group counts against at most n times its size, hence all but O(D) Q have one dominant good type.

The first branch (triangle) satisfies e=3q+O(D), the second e=9q+O(D). The definition of D gives
```
triangle: e=n^2/3+O(E), q=n^2/9+O(E);
K3,3:     e=n^2/4+O(E), q=n^2/36+O(E).
```

## 4. Structural stability in the two branches

In the triangle branch choose an assigned good triangle abc for which n times its shape-error probability plus the sum of K4 incidences of its three assigned edges is O(E/n). Such a triangle exists by averaging over Theta(n^2) good Q: the first quantity sums to O(nD), and the second to at most 6k4=O(n^2), since assigned edges are disjoint. Partition the vertices seeing exactly two of abc according to their missed vertex; remove the O(E/n) other vertices. Every edge inside a part forms a K4 together with the other two vertices of abc (the triangle's own vertices fit in their respective missed-vertex parts and cannot cause an exception). The sum of the three edge-incidence counts bounds the number of these internal edges, so remove their endpoints too. The remaining graph is exactly tripartite. Its edge count is n^2/3-O(E), whence the cross deficit is O(E) and its three part sizes are n/3+O(sqrt(E)) (expand the sum of squared deviations). All but O(E) Q are good assigned triangles wholly in this bulk, since Q with an assigned edge at a removed vertex number at most n times the removed size. Each such Q contains exactly three bulk vertices, one in each part, and at least one exceptional vertex.

In the K3,3 branch the total triangle count k3 is O(nD): each triangle contributes three codegrees, and the sum of t over all assigned good K3,3 edges is O(D), with O(D) remaining edges. Choose a good assigned K3,3 on six vertices for which
```
n Pr(shape error)+(1/n)sum_(six v) e(G[N(v)])=O(E/n).
```
Indeed the first quantity sums to O(nD), and each vertex is in at most d_G(v)/3 good assigned K3,3, so the second sum is at most (1/3)sum_v e(G[N(v)])=k3=O(nD). Use the two full-neighborhood shapes as parts A,B; remove O(E/n) other vertices. The internal edges on either part are in the neighborhood of an opposite active vertex, so their total is O(E). Therefore the cross deficit is O(E), and part sizes are n/2+O(sqrt(E)), by e=n^2/4+O(E). All but O(E) selected cliques are assigned K3,3 aligned with these parts: those meeting removed vertices or having an assigned internal edge number O(E); a connected K3,3 has unique bipartition. Every aligned Q is a full six-vertex clique with its three vertices in each part. Almost all cross edges are assigned to aligned Q.

Choose a vertex x in A with only O(E/n) vertices in B whose cross edge to x is absent or not assigned to an aligned Q. The aligned Q incident with x give pairwise disjoint triangles in B, covering B except O(E/n) vertices. Similarly obtain a packing of triangles in A. These are actual internal edges. Count baseline K4 with one packed edge in each part: at least |A||B|-O(E) exist, since the unmatched vertices number O(E/n), and each missing cross edge invalidates at most four packed edge pairs. The total number of 2+2 K4 is <=9q+O(E) (each aligned Q contains nine, each exception at most fifteen, and every K4 is covered). As q=n^2/36+O(E), only O(E) nonbaseline K4 of this shape exist.

Discard vertices with >n/16 missing cross neighbors and unmatched vertices (O(E/n) total). For each additional internal edge joining different packed triangles and having both endpoints still present, there are at least n/8 distinct nonbaseline K4 containing it and one opposite packed edge, for large n: at least 3n/8 opposite packed edges exist; at most n/4 are invalidated by the missing cross neighborhoods of the endpoints, since each packed vertex meets only two packed edges. These K4 distinguish the additional internal edge on its own side, and cannot be counted for another extra edge on the opposite side (that edge is packed). Thus there are O(E/n) extra internal edges between clean vertices. Delete their endpoints and every packed triangle touching any deleted vertex. The resulting parts are exactly disjoint triangle blocks internally. Cross deficit remains O(E), and sizes n/2+O(sqrt(E)). All but O(E) selected Q are unions of two intact blocks (if all six vertices remain and Q is aligned, each internal triple must equal a block), and all but O(E) possible block pairs are selected. This proves the structural stability dichotomy for D=o(n^2).

## 5. Exclusion of the tripartite branch for minimizers

The elementary full join of balanced triangle packings, with a bounded residue gadget as below, gives e-q>=2n^2/9-O(n). For minimizing families the linear theorem therefore gives E=O(n), q<=e, and D=o(n^2). The preceding dichotomy removes O(1) vertices in either branch.

The tripartite branch is impossible for large n. There are Theta(n^2) selected cliques with exactly three bulk vertices which are their assigned triangle and at least one exceptional vertex. Choose one exceptional vertex per such clique. Since there are O(1) exceptional vertices, one x belongs to Omega(n^2) of these distinct, edge-disjoint bulk triangles. Its neighborhoods in each of the three parts have Omega(n) vertices (the number of triangles is bounded by the number of possible pairs with one vertex in the given part, at most n times that neighborhood size). Hence there are Omega(n^3) transversal triples of neighbors, and O(n) missing cross edges destroy only O(n^2) triples. Each surviving triple forms a different K4 with x, contradicting k4<=15q=O(n^2).

Thus every minimizing graph has the two triangle-block parts A,B after deletion of X of bounded size. At this stage |A|,|B|=n/2+O(sqrt(n)), the cross deficit is O(n), and only O(n) selected Q are exceptions. In particular at most O(n) K4 meet X, since each is covered by a selected Q meeting X, necessarily exceptional.

## 6. Sharp covering capacity for exceptional vertices

In what follows A,B also denote their sizes, A=3a,B=3b, k=|X|=O(1). For each pair of intact triangle blocks A_i,B_j, let e_ij be its cross-edge count and q_ij the number of selected cliques having bulk vertices in both blocks. Every selected clique meeting both parts belongs to a unique such pair. For each counted Q, let b_Q be its bulk size and c_Q the number of exceptional--bulk edges in Q. Since |Q|<=6,
```
c_Q <= b_Q(6-b_Q) <=9.
```
We claim 8-e_ij+q_ij >= (sum c_Q)/9. If e_ij<=8 this follows immediately. If e_ij=9, the entire pair is K6, and every one of its fifteen K4 is contained in some counted Q, since each of these K4 intersects both blocks. If a counted Q is entirely bulk, its c_Q=0 supplies the necessary deficit of 9. Otherwise b_Q<=5 for all counted Q, and
```
9-c_Q >= (b_Q-3)^2 >= (4/5)binom(b_Q,4)
```
for b_Q=2,3,4,5 by direct evaluation. The fifteen K4 force sum binom(b_Q,4)>=15, so sum (9-c_Q)>=12>=9. This proves the claim. Every Q not counted in any block pair has cost 1>=c_Q/9. Every exceptional--bulk edge lies in some selected Q. Summing thus gives
```
8ab-e_cross+q >= e_Xbulk/9,
e-q <= A+B+(8/9)(AB+e_Xbulk)+e_X,
```
where e_X is the number of internal exceptional edges, bounded by O(1).

For any x in X write d_A,d_B for its bulk neighborhood sizes and i_A,i_B for internal edges in these neighborhoods. In a triangle packing i_A>=d_A-A/3 (each block with s neighbors contributes binom(s,2)>=s-1), and similarly for B. Every internal neighbor edge in A and neighbor in B forms a K4 with x unless a cross edge is missing; each missing cross edge invalidates at most two such candidates, since packed degree is two. Because O(n) K4 meet X and the cross deficit is O(n), we obtain
```
i_A d_B=O(n),   i_B d_A=O(n).
```
If d_A+d_B>7n/20, at least one surplus above A/3 or B/3 is >=n/120 for large n (their sum exceeds n/60). The opposite side degree is O(1); allocate x to this opposite side. Call such x oriented. Every exceptional vertex has total bulk degree <=max(A,B)+O(1), even if not oriented. If some exceptional vertex is unoriented (total degree <=7n/20), then since max(A,B)>= (n-k)/2,
```
AB+e_Xbulk <= AB+k max(A,B)-3n/20+O(1)
             <= n^2/4-3n/20+O(1).
```
The last inequality follows by completing the square in max(A,B), with k fixed. The capacity bound would imply e-q<=2n^2/9+(1-2/15)n+O(1). The constructions in section 8 have coefficient at least 1-1/9, a contradiction for large n. Therefore every exceptional vertex is oriented.

Move all intact bulk triangles touching a same-side exceptional neighbor into the corresponding exceptional set. Only O(1) triangles move, since there are boundedly many oriented exceptions each with O(1) same-side neighbors. The newly moved vertices have no neighbors in the remaining bulk of their own side because the old bulk was a disjoint triangle packing. We now have exceptional sets X_A,X_B of sizes k_A,k_B, bulk A=3a,B=3b, and no edges from X_A to A or X_B to B. Their total sizes still sum to n. Moving blocks preserves the side residues.

## 7. Exact residue loss

Any selected Q meeting both bulk parts is now entirely bulk: an exceptional vertex cannot be adjacent to both parts. For each bulk pair its cross-edge count minus its number of such selected cliques is <=8: if fewer than nine edges this is automatic, and if all nine edges the K4-cover property forces at least one selected clique entirely in the pair.

For a fixed B triangle block, all edges from X_A to this block are covered by selected Q containing both an X_A vertex and a vertex of the block. Each such Q can contain no bulk A vertex nor X_B vertex and belongs to a unique B block. With <=6 vertices it covers at most nine edges of this bipartite type. If there are d_j such edges, then at least ceil(d_j/9) such Q are needed, and
```
d_j-ceil(d_j/9) <= 3 k_A-ceil(k_A/3)
```
because d_j<=3k_A and the left side is nondecreasing. Similarly for X_B and every A block. These three classes of selected cliques are disjoint; cliques wholly in X and all edges inside X contribute at most O(1) to the saving. Therefore, setting r_A=ceil(k_A/3)-k_A/3 and r_B similarly,
```
e-q <= A+B+(8/9)(AB+k_A B+k_B A)-(r_A B+r_B A)/3+O(1).
```
Put A'=A+k_A, B'=B+k_B, and z=A'-n/2. Then
```
AB+k_A B+k_B A = n^2/4-z^2-k_A k_B,
r_A B+r_B A = (r_A+r_B)n/2+(r_B-r_A)z-O(1).
```
Completing the square gives
```
e-q <= 2n^2/9 + [1-(r_A+r_B)/6]n+O(1).
```
Since k_A+k_B congruent to n modulo 3, the smallest r_A+r_B is respectively 0,2/3,1/3 for n residues 0,1,2. This gives the asserted upper saving. Comparing the pre-completion-square bound to the constructions also shows the minimizing graph has this smallest residue sum for all sufficiently large n, and z=O(1).

## 8. Matching constructions and conclusion

Take the full join of two internally sparse sides of sizes A',B'=n/2+O(1), with B' a multiple of three and a disjoint packing of triangles. On A' use disjoint triangles when n mod 3 is zero; disjoint triangles plus a singleton when it is one; and disjoint triangles plus a bowtie (two triangles with exactly one common vertex, five vertices) when it is two. The maximal cliques on A' have size three except the singleton. Select every union of one maximal clique on A' and one triangle on B'. These have size six or four, permitted in both families. Also select every nonedge as a pair. This is a maximal K-antichain: no selected pairs are contained in selected cliques; selected unions are incomparable; all graph edges and all graph cliques of size 4,5,6 are contained in selected unions (or equal them). Every set containing a nonedge pair is comparable to it.

The numbers of maximal cliques on A' are A'/3+r with r=0,2/3,1/3, respectively. Internal edges total n+O(1). Thus
```
e-q=(8/9)A'B'+n-r B'/3+O(1)
    =2n^2/9+(1-r/6)n+O(1).
```
Together with section 7 this proves the sharp residue-dependent linear coefficient and bounded remainder. In particular the mixed families genuinely improve the original pure-four error scale: their minimizing graphs are forced to use the grouped-bipartite branch, and not the competing triangle extremizers.

## Scope and reproducibility

This is a candidate theorem, independent review pending. All new analytic arguments are in sections 1--8; the only computational dependency is the pinned rational and star certificate system already used by the earlier theorem, strengthened by two exact slack checks. The integer star run and BigInt tangent run were performed during this invocation; the linked Python and include-based C++ files reproduce the same algorithms. The remaining bounded additive constant is not determined here. No claim is made that the earlier discharging proof has received a second independent review, nor that external novelty has been established.
