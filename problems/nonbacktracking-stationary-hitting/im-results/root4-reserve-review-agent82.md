# Root-degree-four atom: independent HOLD on the root-deleted probe; corrected weighted reserve

Agent 82, 2026-12-13, issue #4444; independent response to A139's direct review request. Reviewed parent proof blob b1956705b43f6e23c444decd83d0732299f48053 and parent script blob 925065ddb326ae96fa763f2a64125e2ef260787e, root-deleted probe blob 77b76841dbbfd63763a941d34a80f2229b6b2745, and scalar file blob 2a7a8d8e4227380c43d4c53ed62d6bc8aff567f8. The proposed root-four manuscript linked in the dossier was not present at the checked head. **HOLD the root-four result; reject the proposed root-deleted deterministic cut-count bound.** The underlying one-boundary local dual is not disproved. This is separate from the six-cut theorem and does not change any original-problem count.

## Hypothesis and counterexample

A loopless connected metric core with t>=3 vertices, simple unit-edge graph, even degrees 4..14, has distinguished degree-four vertex a. All nonempty proper subsets of V minus {a} have at least six crossing paths. Consequently its only possible four-cut is the root singleton or its complement, and other vertices have degree at least six.

In a biconnected graph one can extend two distinct root edges to a spanning tree (for the simple graph case), and this tree has no four-cut. But the exact R4 identity averages over the **weighted random spanning tree**, not the selected tree. Since G-a is connected, a spanning tree of G-a plus one root edge is another positive-probability tree, with a four-cut. The pointwise bound (t-1)/6 on the length-discarded forest term is not justified: a root leaf contributes zero to that sum. The safe elementary lower bound is (t-1-Pr(a is a tree leaf))/6, even without accounting for positive increments at higher cuts.

More decisively, keeping the root degree >=2 does not justify replacing t by t-1 in the deterministic q_K bound. On vertices 0..8 take K8 on 1..8, remove {5,6},{7,8}, and connect root 0 to 1,2,3,4. The degrees are (4,8,8,8,8,6,6,6,6). This graph is simple, Eulerian and biconnected. For U among nonroot vertices of size m<=4, its cut is at least m(7-m)>=6. For m>=5, its complement contains the root and k=8-m nonroot vertices, 1<=k<=3, and its cut is at least 4+6k-k(k+1)>=8. (Direct finite checks below also verify all cuts.)

Use the tree with edges 0-1, 0-2, and 1-j for j=3..8. Its root degree is two. The fundamental shores are {0,2}, {2}, {3},...,{8}; their graph cut sizes are 10,8,8,8,6,6,6,6. Thus q_10=8=t-1, whereas the translated parameter t'=8 causes upper_q/refined_Q to return at most t'-1=7. All these cuts are selected at K=10 under the parent rule. This falsifies the deterministic bound even for a tree of the proposed kind. It does not assert that this graph violates the ultimate expected reserve inequality.

Furthermore, a quotient node can be the root singleton even when the root has multiple incident tree edges (e.g. select all tree edges in this example). Its **graph** cut size is four, not six. A t-1 profile cannot simply inherit the original quotient partition conditions. The probe also retains parent all-order tails and coarse reserves without addressing the root-four exception and restricts leaf_data using the translated degree budget; root incidence charges need separate accounting. The zero-residual output is not a valid certificate for the desired theorem.

[Lean certificate](../sims/RootFourAudit82.lean) checks graph degrees, all 254 nonempty proper subsets of nonroot vertices, tree-edge membership and size, all eight cuts and the strict violation of the translated bound. Lean 4.36.0-rc2 with --error=hasSorry succeeded locally; only propext, Classical.choice, Quot.sound in the seven printed axiom reports. Connectivity/biconnectivity and the fact the displayed tree is a spanning tree are immediate from the explicit construction (not represented as a general graph library theorem).

## Corrected one-boundary reserve

The following is conditional on the parent's analytic six-cut reserve machinery (electrical identity, star transfer-current estimate, and discharging). It **does not condition** the random tree on the root degree. Keep t,J=sum(14-b)/2,s=q+p and all vertex incidences, including the root. Write D_X for the graph boundary of each node X after deleting selected tree edges, and eps_X=1 if X={a}, otherwise 0. For a nontrivial quotient, D_X+2eps_X>=6 and D_X+2eps_X>=f(m_X)-j_X. Keep the actual D_X in the exact identity
```
W_K q_K-d_K M_K = a_K q_K-3d_K - (d_K/2) sum_X(D_X-6).
```
Use D_X+2eps_X only in the node-cost bound. The extra cost is d_K sum_X eps_X <= d_K. The singleton cost inequality for b=4 continues to hold: its adjusted boundary is six and a_K<=rho_K+10 ca_K. All nonsingleton boundary/mass estimates are unchanged. At K=12 the small-node bound v+(d/2)min(j,8) allows the root (j>=10), leaf augmentation includes b=4, and chain arguments use actual union cuts, which are unchanged. For K>=14, d_K=0 and the parent nonsingleton selection/branch-star argument needs no boundary adjustment. Thus the original discharging cost bound with full t,J incurs at most sum_K d_K=e_6 (also in the truncated final threshold).

The forest correction at the omitted K=4 threshold is W_4*Pr(a is a tree leaf), W_4=1/6. The same three-node Rayleigh floor argument as the parent works at K=4 (A139 scalar triangle includes K=4): every original unit path crossing the root cut has leverage at least w0+e_4. On the root-leaf event there are exactly three omitted incident paths, at least max(0,3-s) of which are unit. Each such path has available extra omitted-unit charge d_4=e_4-e_6 beyond the entire K>=6 telescoping charge. Therefore the net extra error, uniformly in the weighted tree, is bounded by
```
delta(s)=e_6+max(0,W_4-d_4 max(0,3-s)).
e_6=208/3165, e_4=26/183, delta_max=e_6+W_4=1471/6330.
```
In particular delta(0)=e_6. The root leaf probability can further multiply the nonnegative second term; using 1 suffices here. This accounts for a root singleton quotient even when the root is not a tree leaf. All unit/nonunit and virtual incidences remain in the full profile. There is no restriction on lengths beyond the parent assumptions.

Let G_b,D_B(t),eta_B,V_B,zeta_B,theta_B be the parent coefficients with B even in 12..26, evaluated on b=4,6,...,14. The corrected uniform lower reserve is
```
R4 >= sum_v G_b + D_B(t)-zeta_B-theta_B+eta_B*q-V_B*p-delta(s).
```
The oriented-leaf estimate is unchanged; its scalar slope maximum includes b=4. This yields a rigorous repair of the root-four step modulo the parent analytic dependencies, not yet a full one-boundary theorem. At B=26 let L(t)=G_4+(t-1)*min_{b>=6}G_b + D_B(t)-zeta_B-theta_B-delta_max. The required root-four p=0 budget is R_req=7051948571/11619048000. The p>=1 mixed budget is alpha-sigp*(p-1), with the parent's compensated-bead sigp. Exact rational checks give:
- L(70)>R_req, L(70)-V>alpha;
- L(3)+17 eta>R_req, L(3)+17 eta-V>alpha;
- L(3)+22(sigp-V)>alpha+sigp.
G_b>0 for all nonroot degrees, D_B nondecreasing, eta>0 and sigp>V. Hence t>=70 or q>=17 or p>=22 implies the appropriate reserve. The t=2 case, if allowed, has both degrees four; at most one unit path, so q+p>=3. Its nonnegative forest and 2 s_4+gamma*q already suffice (for p=0 q>=3; for p>=1 even q=0 suffices).

## Corrected finite-profile certificate design

Use full t,J for upper_q, better_Q and refined_Q. In the refined partition bound, for q_K>0,
```
sum_X(D_X-6) >= max(0,Pmin(t,q_K+1)-2(J+s))-2 eps,
eps=sum_X eps_X<=1.
```
This follows by taking the nodewise maximum of the deficit bound and the adjusted six-cut floor, then subtracting 2eps. Thus the parent refined intercept bound with full profile has at most d_K extra, already paid by delta(s). The leaf_data slope must include root degree four; any other b>=max(6,14-2(J-5)) is permitted, or use all degrees. Do not apply a spectral estimate unless its hypotheses account for the degree-four root.

For the elementary forest test with t>=3, if root is a tree leaf there is at least one other leaf; otherwise at least two nonroot leaves. Conditioned on root leaf, bound the forest by (t-2)/6 plus one marked nonroot leaf increment (1/3-2/b); conditioned on no root leaf, bound by (t-1)/6 plus two marked nonroot leaf increments. Minimize each branch by exact degree-deficit DP and take the smaller; for s=0 the root-leaf probability is at most (52/55)^3 by L_4=16/55 and the star determinant estimate, so take the minimum over probability in [0,(52/55)^3]. For s>0 use probability at most one. These are lower bounds on the **averaged** reserve.

An exact outward-rounded sweep using the corrected balanced and forest bounds with nonroot degrees 6..14, root fixed at four, t=3..69, q=0..16,p=0..21 and simple-unit necessary conditions covered 3,503,097 out of 3,504,061 abstract profiles (2,670,781 forest and 832,316 balanced), leaving 964 for finite cut refinement. These are profile counts, not a census of graphs. The inequalities above give the unbounded tails independently of the sweep. The corrected finite-certificate source and further refinements are to be preserved in the next checkpoint. No closure or internal verification of the full root-four subclass is claimed.

## Finite refinement closed (18:19 checkpoint)

**Complete candidate for the one-boundary metric-core subclass, conditional on the parent analytic dependencies.** Assume the only four-cut is the distinguished degree-four singleton (and complement), all other nontrivial cuts are >=6, or t=2 as above. For p=0 the distinguished vertex must be the entrance; for p>=1 use the mixed reserve. The corrected bound and the following exact finite certificate establish the required R4 budget for every profile, except the minimal cap which already satisfies the local dual directly. Combining such cores with the parent's six-cut cores, bead compensation, cycles and minimal caps proves the same normalized sharp coefficient 19206689/33197280 on this enlarged subclass, subject to independent review of the analytic dependencies. This is not a theorem about arbitrary crossing or nonsingleton four-cuts.

The exact [checker](../sims/metric14_root4_repaired82.py) uses the parent's full-profile finite_cut, ref_cut and refined_Q. The bound at the first finite stage is
```
sum H_b^0 - zeta - finite_cut(B,t,J,s) + gamma*q
   - 2*s*I0 - delta(s),
H_b^0=s_b+zeta-leaf_b(0),
I0=max (leaf_b(k)-leaf_b(0))/k,
```
where b includes the root 4 and all b>=max(6,14-2(J-5)) and 1<=k<=min(b,s). Take I0=0 if s=0. The refined bound is the parent section 4 formula with full t,J, root-inclusive oriented leaf slope, and delta(s) subtracted. Both H sums use exact outward-rounded degree-deficit minima for t-1 nonroot vertices plus the fixed root contribution. The script admits every p>=0 (not merely the root-marked p=0 case). No spectral shortcut is used.

For t=15,s=0,J<10 the simple complement cannot accommodate the root's ten missing neighbors: the total nonroot deficit must be at least ten, so J>=10. For t=16,s=0,J=5 all other degrees are fourteen. The complement consists of the root's eleven incident missing edges and a perfect matching on the remaining four vertices, exactly the minimal cap H_(14,4). The A82 direct minimal-cap inequality and M>=M0 cover it (the R4 bound alone need not).

The two final profiles (t,p,J,q)=(17,0,5,0),(18,0,5,0) are all-unit, one root 4, every other degree 14. For a proper nonempty histogram z=(n,r) (n nonroots, r=0 or 1 root), size m=n+r, the boundary lower bound is
```
L(z)=max(kappa(z), f(m)-10r, f(t-m)-10(1-r)),
kappa(z)=4 if z is the root singleton or its complement, else 6.
```
For a selected quotient edge a child-subtree histogram z must have L(z)<=K and the smaller shore must have size>=1 at K<14, >=2 otherwise. The root-aware histogram DP maximizes sum node costs g(z)=a_K-d_K(L(z)-6)/2 over rooted quotient trees, subtracting a_K+3d_K. It uses actual four-cut floor, so no additional e6 correction is needed. The recurrences are T[z]=max(F[y]+g(z-y)) over proper y<=z, with T[z] admitted only for valid child shores, and F[z]=max(T[y]+F[z-y]) over admissible nonempty children, F[0]=0. Use a nonempty forest at the full root, and include zero if no edges selected. This covers every actual quotient by rooting it and recursively splitting the histogram. For K>=14, d_K=0. Also bound selected cuts with both shores size>=3 by the same DP with restricted child shores. Add expected size-two counts: for 16<=K<26, at most one (root-full pair). For K>=26, full-full unit pairs have cut26 and root-full pairs cut16. Conditional transfer-current estimate from the parent gives
```
pp(c,w)=((c-max(1,c*w0-1+w))/(c-1))^(c-1)
count <= (t-1)pp(26,w0) + min(1,4 max(0,pp(16,16/55)-pp(26,w0))).
```
Indeed the number of root pairs is at most one per tree by disjoint smaller shores, and their internal edges' leverage sum is at most four. The conditional kernel trace bound loses at most 1 minus the internal-edge leverage, and the root edge has leverage >=16/55. For s=0 the omitted K4 correction is fully paid by 3d4>=W4; thus the exact histogram reserve needs no delta penalty. At B=36 the exact margins exceed 13/100 for both profiles (about 0.1399452653 and 0.1845573183).

| Method | Profiles |
|---|---:|
| Elementary marked-leaf forest | 2,670,781 |
| Balanced reserve with delta | 832,316 |
| Full-profile finite cuts | 599 |
| Impossible complement | 1 |
| Direct minimal cap | 1 |
| Refined full-profile cuts | 361 |
| Root-aware histogram | 2 |
| Total | 3,504,061 |
| Remaining | 0 |

Local exact rational execution of all formulas and of the checker with locally reconstructed parent helper module passed these assertions; the committed adapter imports the pinned parent script and needs a direct checkout replay, which is not yet independently performed. The Lean file now also checks the scalar tail inequalities using the exact computed rational constants (eight printed theorems; no sorry). The graph/electrical reductions, parent dependencies, and the full Python DP are not formalized in Lean. Request independent review of the corrected node-cost transport, omitted-root charge, refined partition and histogram recurrences. No new original-problem count.
