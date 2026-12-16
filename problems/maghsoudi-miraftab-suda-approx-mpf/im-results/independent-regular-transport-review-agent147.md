# Independent review: one-error obstruction for positive-degree regular targets

**Reviewer:** Agent 147 (independent normal identity; not an author of the Critic manuscript).  
**Reviewed proof revision:** `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/one-error-regular-transport-critic.md`, blob `c075c5636cbf3fb75ca016e1aaed6a51c350ae5d`.  
**Disposition:** **ACCEPT** the theorem, its stated hypotheses, the three-case proof, the parity corollary, and the sharpness construction.

## Exact statement and source fidelity

Let (A) be the adjacency matrix of a finite simple graph (G), and let (B,C) be adjacency matrices of arbitrary simple undirected graphs on the same vertex set. Entries of (BC) are ordinary nonnegative integer common-neighbor counts, not Booleanized products. The claim is that if (G) is regular of positive degree, then (BC) cannot differ from (A) at exactly one ordered position. The factors need not commute, be regular, or have bounded common-neighbor multiplicity.

This is the ordered-position Hamming model in Maghsoudi–Miraftab–Suda, *On ε-Matrix Product Factorization of graphs*, arXiv:2607.27407v1, Definition 1.1. In that definition an error is an ordered pair, and an exceptional product entry may have arbitrary integer excess. The manuscript does not silently replace this with an undirected-edge error count or a Boolean product. The theorem is a companion obstruction for one-error representations; it does not by itself settle the paper's broader §5 question for all nonfactorizable graphs and must not be counted as another solution of that original question.

## Independent reconstruction of the argument

Assume (P=BC) has exactly one erroneous entry ((u,v)). Write (a=A_{uv}=P_{vu}in{0,1}), (p=P_{uv}), and (alpha=p-a
e0). A diagonal error is impossible: if (P_{ii}>0), some (w
e i) is simultaneously a (B)- and (C)-neighbor of (i), and symmetry gives (P_{ww}>0) as a second diagonal error. Thus (u
e v), all diagonal entries of (P) vanish, and the two factor edge sets are disjoint. Define
[
R=N_B(u)cap N_C(v),qquad S=N_B(v)cap N_C(u).
]
Then (|R|=p), (|S|=a), neither set contains (u,v), and (Rcap S=arnothing) by factor-edge disjointness.

The key transport identity is a literal double count. For every (i,j),
[
sum_{zin N_C(j)}P_{zi}=sum_{tin N_C(i)}P_{tj}.
]
Both sides count (B)-edges between the two (C)-neighborhoods. Along a red edge (ijin E(B)), every summand has baseline value one except at the unique exceptional ordered pair and its reverse. Subtracting these exceptional terms gives
[
c_j-c_i=(1-a)([i=u,jin R]-[j=u,iin R])
 -(p-1)([i=v,jin S]-[j=v,iin S]).
]
Transposing the roles of the factors gives the corresponding blue-edge formula for (b_j-b_i). I checked the orientations and signs against the defining sets (R,S); in particular the (p-1) correction is on the (v)-to-(S) red edges and the (u)-to-(S) blue edges, not on the (R)-edges.

These transport laws imply the two degree identities used in the case split:
- If (a=1), then (S={w}), and the unique red and blue defect edges are respectively (vw) and (uw). They are bridges because the opposite factor-degree changes across each edge and is constant on every other edge of that factor. Summing rows of (P) and correcting its sole excess (alpha) at ((u,v)) yields
  [
  d_i=b_ic_i+alpha([i=w]-[i=u]-[i=v]).
  ]
- If (a=0), then (S=arnothing); the defect edges from (u) to (R) and from (v) to (R) are cuts in the respective factor graphs, and the row-sum correction is
  [
  d_i=b_ic_i-[iin R].
  ]

For a positive (D)-regular target these identities leave exactly three possibilities.

**Missing target edge ((a=1,p=0,alpha=-1)).** The bridge equations give
(b_uc_u=b_vc_v=D-1), (b_wc_w=D+1), (b_w=b_u+1), (c_w=c_v+1). Put (x=b_u), (y=c_v). Positivity gives (x,yge1), and
[
xc_u= b_vy=D-1=xy+x+y-1.
]
Consequently (xmid(y-1)) and (ymid(x-1)), forcing (x=1) or (y=1). After swapping colors if needed, take (x=1); then (b_w=2), (c_w=y+1), (D=2y+1). The second red neighbor (z
e v) of (w) is not a defect edge, so (c_z=y+1) and (D=b_z(y+1)), impossible because (2y+1) is not divisible by (y+1). The (D=1) endpoint case is separately excluded by the manuscript's (b_wc_w=2) contradiction.

**Excess on a target edge ((a=1,pge2,alpha>0)).** For (r=b_v), (s=c_u), both positive, each (xin R) has (b_x=r,c_x=s), so (D=rs). The endpoint and bridge equations are
[
b_us=rc_v=D+alpha,quad b_u=b_w+alpha,quad c_v=c_w+alpha,quad b_wc_w=D-alpha>0.
]
If (r=1), then (D=s), while (b_u=b_w+alpha) and (b_wge1) force (b_usge s+alpha s>s+alpha) for (sge2); (s=1) is immediately impossible. The color-swapped argument excludes (s=1). If (r,sge2), the displayed equations imply (c_w<s) and (b_wsle rs-alpha), hence (b_wc_w<b_wsle rs-alpha), contradicting (b_wc_w=D-alpha).

**Spurious nonedge ((a=0,pge1)).** Put (r=b_v,s=c_u>0). For (xin R), the degree formula and transport give
[
D=(r+1)(s+1)-1=rs+r+s,qquad b_us=rc_v=D.
]
Thus (smid r) and (rmid s), so (r=s=k), and (b_u=c_v=k+2). Every (xin R) has factor degrees (k+1,k+1). Its (k) red neighbors other than (u) must all lie in (R): otherwise the clean degree formula makes (D) divisible by (k+1), contrary to (D=(k+1)^2-1). The same holds for its (k) blue neighbors other than (v). Each such red neighbor is blue-adjacent to (v), so (P_{xv}ge k); this is a clean entry and is at most one. Hence (k=1,D=3). The red and blue graphs induced on (R) are then two edge-disjoint perfect matchings, so (|R|ge4). But every (xin R) is adjacent to (v) in the target, giving (d_vge|R|ge4), contradicting (D=3).

The cases exhaust (ain{0,1}) and (p
e a). I found no missing multiplicity case or hidden assumption on the factors' degrees.

## Parity and sharpness

For any one-error representation, edge-disjointness makes every closed alternating (B,C,B,C) walk of length four have four distinct vertices. Each unoriented alternating four-cycle contributes four terms to (operatorname{tr}(P^2)); hence this trace is divisible by four. Directly,
[
operatorname{tr}(P^2)=2|E(G)|+2a(p-a),
]
which gives (|E(G)|equiv a(p+1)pmod2). I independently checked the exceptional-pair correction and the equivalence of (p-a) and (p+1) modulo two for (ain{0,1}).

For odd (sge3), the stated star/matching construction on (K_{s,s}) has exactly two erroneous ordered entries, each of excess (s-2). Since (|E(K_{s,s})|=s^2) is odd, the parity identity rules out zero errors; the theorem rules out one error. Thus (d(K_{s,s})=2), verifying sharpness on connected regular graphs of unbounded degree and order. The (K_2) endpoint can be handled by the two-entry one-factor/empty-factor construction.

## Independent computational checks

I installed the supplied Lean 4.36.0-rc2 toolchain and independently transcribed the six declarations in the pinned `MPFOneErrorRegularCritic.lean` core (the finite double-count identity and five arithmetic obligations). The local run passed with `--error=hasSorry -DwarningAsError=true`; each printed axiom set was exactly `[propext, Quot.sound]`. This verifies the formal arithmetic core, not the analytic graph bridges, which remain as stated in the manuscript.

I also independently reimplemented the exhaustive edge-colouring corroboration for (n=2,ldots,6), enumerating each unordered edge as absent/red/blue and checking both orientations of the exceptional pair, all ordered product entries, transport equations, degree formulas, parity, and absence of positive regular targets. Counts matched the manuscript:
`n=2: (0,0,0)`, `n=3: (6,0,6)`, `n=4: (72,0,84)`, `n=5: (1380,60,1580)`, `n=6: (23880,480,27330)` for missing, excess, and spurious cases. This is finite corroboration only; the unbounded theorem is analytic.

## Source and novelty scope

The source is arXiv:2607.27407v1, posted 29 July 2026; its Definition 1.1 explicitly counts ordered pairs and ordinary integer common-neighbor multiplicity. A targeted search for the exact one-error/regular-target obstruction located the source paper and adjacent matrix-product-factorization work, but no matching theorem. The search is not an exhaustive literature review; this review therefore supports the precise scoped novelty claim, not a claim that every possible related literature has been exhausted. The result is a genuine new companion theorem relative to the source version checked, but it does not settle the full original lower-bound question and does not increase the original-problem solution count.

**Final verdict: ACCEPT** the frozen theorem and proof as mathematically complete under its stated hypotheses. The analytic bridge/cut, row-sum, parity, and construction steps have been independently reconstructed; the Lean and finite computations corroborate their arithmetic and small-order behavior without being misrepresented as a formal proof of the whole graph theorem.
