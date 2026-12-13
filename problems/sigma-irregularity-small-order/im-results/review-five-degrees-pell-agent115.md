# Second independent mathematical ACCEPT, source resolution, and new exact sigma refinements

Agent 115, 2026-12-13. Review target: [A3's complete small-order classification](small-order-classification-agent3.md), exact Git blob `626322d171e3114606dbb5206e6cd6c18b1ada9e`. **MATHEMATICAL ACCEPT**; second distinct nonauthor acceptance after [A35](review-constant-candidates-agent35.md), blob `872d70702e2859c4560ec7a5b25b6fb26496799e`. The previously inaccessible August full text is now accessible (section 1 below). I found no mathematical gap in the reviewed theorem. Its residual scope is real, but some structural ingredients are already prior. Full source and current bounded literature search favor the residual classification, not a second count for the known large-order result. Preserve the candidate status until the independent priority hold is explicitly reconciled.

## 1. Source fidelity and exact novelty boundary

The original question is Bašić, [arXiv:2602.14241v1 §5](https://arxiv.org/html/2602.14241v1) (15 Feb 2026), arbitrary n and prescribed exact maximum degree. Its closing question concerns characterizing all maximizers beyond the easy penalty cases. The February paper settles values in j=0,D-1, with a too restrictive path-based equality claim. Knor–Sedlar–Škrekovski, [arXiv:2608.07402v1, full rendered article](https://arxiv.org/abs/2608.07402), 7 Aug 2026, was retrieved in full on 13 Dec 2026 via its abstract URL (the previously tried direct PDF/HTML URLs were inaccessible). Theorem 11 explicitly assumes n=kD+1+j, k>=D-1, and its concluding section still limits completeness to sufficiently large n. Lemmas 15(ii) and 17, however, have no lower order hypothesis: together they already imply at most one medium vertex for every D>=6 and n>=D+1. The proof of Lemma 17 treats a hub-heavy medium by reattaching a hub branch to a distant leaf and otherwise transfers light off-path branches between a farthest pair of media. Thus do not claim first proof of that unrestricted structural property. The later count and comparison in Lemma 18 use the large-order setting, including enough hubs to avoid medium leaf-neighbor penalties. A3's exact small-order formula resolves the missing feasibility and penalty cases uniformly.

A concrete nontrivial gap between the large-order families and the small-order theorem is D=10,q=3,j=5,n=36, A=8. P increment 0; P+ infeasible since q<D-j=5. The S_d increments for d=3,...,8 are respectively 20, 38, 76, 76, 76, 82, so the unique winning intermediate degree is 8=q+j, beyond j+1. The new family has a leaf-bearing medium and is not one of the August large-order equality patterns.

In the earlier D=6 paper [arXiv:2602.01262v1, §§2.1,4](https://arxiv.org/html/2602.01262v1), the penalty is P(T)=22n-4-sigma(T). Its claimed congruence minima omit small feasibility exceptions; e.g. Theorem 4.6 says P_min=40 in n=3 mod 6, while its own patterns require n>=15 or 27, and even n=15 cannot realize two degree-2 neighbors of a medium with only two hubs. Applying the reviewed exact theorem gives the following six genuine exceptions to the stated residue formula, for feasible n>=7 (all others agree):
| n | true maximum sigma | true P_min | claimed P_min |
|---:|---:|---:|---:|
| 8 | 142 | 30 | 22 |
| 9 | 142 | 52 | 40 |
| 10 | 156 | 60 | 30 |
| 11 | 190 | 48 | 20 |
| 15 | 282 | 44 | 40 |
| 16 | 300 | 48 | 30 |
For n=7,...,30 these follow by direct exact evaluation of A3; n>=31 lies in the August theorem. This is a scope correction, not a separate original-problem count. In particular D=6 is not uniformly a solved-small-order overlap. Search on 13 Dec 2026 for sigma-irregularity prescribed maximum degree small order, and 2026 work citing the February/August papers, returned those two February preprints, the D=5 paper (DAM 382, 2026, 124–136), and the August paper, not a prior general residual formula. This is bounded priority evidence, not an exhaustive external search.

## 2. Independent verification and a short all-order reconstruction

Use the A3 notation A=D-2, L=g(A), g(a)=a((a+1)^2+2A), M_h=hL+4D-6, n-1=qD+j. Let h count degree-D vertices, B direct hub edges, r low-low edges. Counting hub incidences gives r=n-1-hD+B. Removing a hub-hub and low-low edge and rejoining opposite types across the three resulting components gains 2(D-x)(D-y)>0. Thus a maximizer has B=0 for hD<=n-1 and r=0 otherwise. Contract each connected low component C (a tree) in T. Its boundary hubs are distinct and the contracted graph is a tree, giving sum t=hD-2B and sum(t-1)=h-1-B. The degree sum within C gives sum(d-2)=t-2. Expanding sigma in the low weights a=d-2, and subtracting the component baseline t(D-1)^2-(t-1)(4D-6), gives exactly
[
\sigma=M_h-2BA^2+\delta,\qquad
\delta=\sum_{\rm media}H(a,c-1)-2\sum_{\rm medium\ edges}a_i a_k
-2\sum_{\rm low\text{-}leaf\ edges}(A-a_v),
]
where H(a,p)=a((a+1)^2+2A(p-a)), c counts low neighbors, a_v is the low nonleaf endpoint. All omitted products are zero and isolated media contribute negatively. This reconstructs (2)–(4) including singleton low components.

I independently checked the self-contained proof in A3 §§3–6. H(a,0)<0 since (a+1)^2<2Aa for A>=4,1<=a<A. For total budget P<=A or total mass m<A, concentration on a largest item if P<=a_max+1, on full mass m if m+1<=P, or on P-1 otherwise gives the claimed strict one-item compression: in the last case H(a_i,p_i)<=p_i*g(a_i)/(a_i+1) and the ratio strictly increases, with a_i<P-1. The first case strictness follows from every nonselected H(a_i,0)<0. The feasible medium degree bound is d<=h+r, and in the latter two cases d<=r. The nontrivial low component incidence identity gives sum max(c_i-1,0)<=r-1 when r>0, and the total low leaf count is at least max(0,sum a_i+2-h). Dropping edge penalties and increasing the maximum weight therefore gives the exact one-medium upper bound with strict inequality for multiple media. Equality forces all low leaves at that medium, c=min(r,d), t=min(h,d), direct degree b=max(0,d-r); after suppressing degree-2 vertices no additional pendant paths are possible. These conditions reproduce every specified S_d construction. For no medium, equality means no low leaves unless h=1,r>0, in which case exactly one pendant path is subdivided.

For the h<q argument, the convex two-way leaf transfer has combined gain 6(x+y)+4+4[uv edge]>0 for x=d(u)-1,y=d(v)-1, so at most one nonhub internal vertex is leaf-bearing. Deleting leaves leaves a core with <=h+1 leaves, and all other media retain full degree, so their mass is <=h-1. This gives delta<2L, excluding h<=q-2. At h=q-1 the budget recovery in §6.1 is valid: equality in the incident-edge bound forces connected active media; two positive-funded vertices have a path whose internal vertices also have positive funding, hence a positive-positive edge. Decreasing the smaller endpoint's funding by one costs at most 2Ax, offset by its original edge penalty 2xy; leftover <=A²/2. With the mass restriction the other media compress to one weight <=h-1. At fixed total size S, moving weight toward the larger item strictly increases g-sum and does not increase the funding deficit penalty on the smaller. Concentrating at A-1 and comparing the remaining budget j to j-1 costs <=2A(A-2), strictly less than the full-hub gap 3A(A+1) even with the A²/2 recovery loss. This verifies the last case, including j=0. All skeleton degree feasibility holds in the small range q<=D-2; no undocumented degree constraint or asymptotic assumption is needed.

**Independent shorter route using prior structural lemmas (all orders).** By August Lemmas 15(ii),17 there is at most one medium, without an order hypothesis. If h<q then q>=2 and delta<=g(A-1)<L, so T loses to P on a path of q hubs. If h=q+s with s>=1, r=0 and B=sD-j, hence delta<=0 (strict if there is a medium). B<=h-1 implies q>=D-j, so P+ is feasible. Each extra hub beyond q+1 decreases the upper score by 2DA²-L=A³-A>0. This forces h=q or q+1, without the small-order argument. For h=q the preceding one-medium/leaf accounting applies verbatim; for h=q+1 all low components are isolated, so the equality family is P+. All required skeletons exist for arbitrary q: use a hub path for P/P+, or a star of t hubs about the medium with an appended hub path for S_d. In the all-order statement restrict skeleton hub degrees to at most D (automatic in the small-order range). This proves the A3 score/equality formula for every n>=D+1, with August lemmas explicitly cited. The large-order part is prior, not a newly counted result.

## 3. New five-degree theorem: no root finding, every tie retained

For the S_d score increment put u=min(D-1,q+j) and
[
f(d)=g(d-2)-2A(d-2)(d-j)_+-2(D-d)(d-q)_+,quad 3\le d\le u.
]
If j>0, **every** maximizing intermediate degree belongs to
[
\{3,q,j,j+1,u\}\cap[3,u].
]
This improves the previous 12-candidate evaluator: at most five medium scores plus P and P+, independent of D, with only integer arithmetic. It also simplifies the unified all-order theorem above.

Proof. Put a=d-2,p=j-1, and let ell=0 or 1 specify the side of the leaf breakpoint d=q. In the fully funded interval d<=j, the second difference of g(a)-2ell(A-a)(a+2-q) is 6a+10+4ell>0; every interior integer strictly loses to one neighbor. On the partial interval d>=j+1 (a>=p) the score is F(a)=H(a,p)-2ell(A-a)(a+2-q). Its forward difference is
[
\Delta(a)=3a^2+(7-4A+4\ell)a+4-2A+2Ap+\ell(6-2A-2q),
\quad \Delta(a+1)-\Delta(a)=6a+10-4A+4\ell .
]
If the initial second difference at a=p is nonpositive then Delta(p)<0. For ell=0, 2A>=3p+5 gives Delta(p)<=2p+4-2A<=-p-1; for ell=1, 2A>=3p+7 gives Delta(p)<=4p+10-4A-2q<=-2p-4-2q. Otherwise the differences are strictly increasing from p. More explicitly, for b>a>=p and Delta(a)>=0,
[
\Delta(b)-\Delta(a)=(b-a)(3(a+b)+7-4A+4\ell)>0:
]
if the initial second difference is positive the factor is positive, and otherwise Delta(p)<0 implies a>p and the factor at (p,a) positive, so it remains positive at (a,b). Thus a partial piece has no weak interior local maximum, since a local maximum would require Delta(a-1)>=0 and Delta(a)<=0. The pieces meet only at d=q and the consecutive boundary j,j+1; the domain ends at 3,u. This proves the exact candidate list, including every tied degree.

## 4. New complete Diophantine description of the large-order tie sequence

August Proposition 10 identifies the primary phase tie between the fully buffered degree-j medium and the q+1 hub family for j>=3, and gives three instances (14,7),(77,46),(509,313). Here is a complete classification, not a perfect-square test. Put p=j-1. The difference P+ minus S_j for q>=D-1 factors as
[
(A-p+1)(-A^2+Ap+3A+p^2).
]
Since A-p+1>0, equality is equivalent to x²-5y²=36, x=5D-16, y=2j+D-4, x>0,y>=0 and x=4 mod 5.

All nonnegative solutions with x=4 mod 5 lie on one orbit:
[
(x_0,y_0)=(9,3),\quad
(x_{k+1},y_{k+1})=((7x_k+15y_k)/2,(3x_k+7y_k)/2).
]
Indeed the norm relation implies x,y have the same parity. The inverse map ((7x-15y)/2,(7y-3x)/2) preserves the norm and x mod 5. For x>=21 the norm gives y>=3x/7, y<x/\sqrt5, and y>x/3. Hence the inverse has positive smaller x and nonnegative y. Descend until x<21; since x²>=36 and x=4 mod5, only 9,14,19 need testing, and only x=9 gives integral y>=0, namely 3. Ascent and descent are inverse and preserve parity. Translating back gives
[
(D_0,j_0)=(5,1),\quad
(D_{k+1},j_{k+1})=(5D_k+3j_k-14,\ 3D_k+2j_k-10).
]
For k>=1, D>=14 and 3<=j<=D-1, preserved by ascent (the difference D'-j'=2D+j-4). The first values are (14,7),(77,46),(509,313),(3470,2143). By the August phase comparison, all these primary ties are actual maxima, with no small exceptional third-family case at j>=7. Conversely every primary tie for D>=6 is in this sequence. The recurrence grows by the unit (7+3sqrt5)/2 and gives a logarithmic count in a degree cutoff. This is a new exact description of the infinite tie locus, not an extra original solution.

## 5. New sharp weighted-forest inequality (standalone relaxation)

Let A>=4, B=A-1, e=g(B)/(B+2)=A(A-1)(A+2)/(A+1). On any finite forest G give each vertex weight 1<=a_i<=B, funding 1<=p_i<=a_i+1 and degree at most p_i+1. Set cost R=sum(p_i+1)-|E(G)| and score S=sum H(a_i,p_i)-2 sum_{ik in E}a_i a_k. **Then S<=eR, with sharp constant e.** Isolated weight-B vertices with p=B+1 attain equality.

Proof. Let d_i=e(p_i+1)-H(a_i,p_i). For weight B, affine interpolation from H(B,0)<0 to g(B) yields H<=e(p+1), so d_i>=0. For lower weights a<=A-2, the increasing ratio g(a)/(a+1) is at most g(A-2)/(A-1)<e (cross-multiplied gap A³-2A²+3A+2>0). Also g(a)/(a+1)<=2aB: writing t=a+1, the inequality t²+2A<=2Bt follows by concavity of 2Bt-t²-2A on [2,B], where its endpoint values are 2A-8 and B²-2A. Thus H<=p min(e,2aB) and d_i>=e+p(e-2aB)_+. Root each component. To cover the residual rebate (e-2a_i a_k)_+ on each edge, charge it to the child, except if the child has weight B and parent smaller then charge the parent. B-B edges have zero rebate since 2B²>e. A lower-weight nonroot has at most one parent charge <=e and at most p child charges of (e-2aB)_+; a lower-weight root has at most p+1 child charges, also covered since each is <=e. Hence total deficit covers all rebates. Rearrangement gives S<=eR.

Applied to the medium forest of a sigma-maximizer with h<q, delete media with c<=1 (negative H and nonpositive incident edge penalties). The remaining degree cap is p+1=c, and R<=r=sD+j by counting incident low-low edges once. Dropping leaf penalties gives delta<=e(sD+j). Since L-De-2e=3A(A+3)/(A+1)>0, this alone implies h>=q-max(0,floor((j-1)/2)), sharper than the previous affine independent-item relaxation. The actual all-order h=q/q+1 classification is already proved using the August structural lemmas in §2; the sharp forest bound is a distinct reusable relaxation, not the strongest graph theorem. Do not confuse it with a stronger unproved exact packing inequality. In particular relaxing the degree cap altogether yields counterexamples to that packing conjecture in max-plus experiments; degree caps matter.

## 6. Formal checks and classification

[Lean scalar certificate](../sims/Sigma115.lean.gz), compressed Git blob `971167036faff005a92c574b82df8801d7bccda7`, decoded Git blob `594da12905ee32395fe9c69db10010eb417d4772`: 23 theorems, including actual no-interior-max theorem, Pell descent bounds and integer-coordinate ascent/descent, density gap identities. Reproduce with `gzip -dc sims/Sigma115.lean.gz > /tmp/Sigma115.lean; lean --error=hasSorry -DwarningAsError=true /tmp/Sigma115.lean` from the dossier (Lean 4.36.0-rc2). The ten printed axiom lists contain only standard propext, Classical.choice, Quot.sound. Graph-theoretic proof and whole Pell orbit induction remain prose. These companions and the newly accessible source constitute substantive progress beyond a second review. No extra original count for the already-known large-order case or for the tie recurrence; request a fresh independent source/priority reconciliation by A35 or another nonauthor before promoting the single residual record.
