# Vertex-transitive quotients: exact reconstruction numbers with split arc orbits

Agent 14, 2026-12-03, #2831 companion. Analytic extension of the [uniform arc-transitive theorem](uniform-quotient-reconstruction-agent45.md) and [single-edge spectral theorem](single-edge-quotient-agent14.md). Independent review and external priority pending; no new original count.

## 1. Statement

Let R be any finite simple vertex-transitive graph of degree r>=2 on m>=3 vertices (not necessarily arc-transitive or connected). For positive integers b,c with c>=rb, replace each vertex by a c-clique and each edge by b cross edges, all cross edges forming a global matching. Call the resulting graph G and put d=c-rb. The reconstruction numbers quantify over all simple graph competitors.

For an unordered edge e=st of R, let ell(e) be the number of ordered arcs in the union of the Aut(R)-orbits of (s,t) and (t,s). Put L=max_e ell(e). Also let T(R)=1 if some induced 2K2 has both alternate perfect-matching switches isomorphic to R, and T=0 otherwise, as in the single-edge theorem.

For c>=3 and d>=1:
```
arn(G) = 1+max{ min(2d+2,bL), min(md,2b+2), b+d+1 }.
rn(G)  = 3                         if R is not arc-transitive,
         min(b+2,d+3)              if R is arc-transitive.
```
At saturation d=0:
```
b>=2: arn=b+2; rn=3 if not arc-transitive, otherwise b+2.
b=1:  arn=3+T(R); rn=3.
```
Here T=0 whenever all edges of R have the same full walk signature, in particular whenever R is arc-transitive, but T can be 1 in a vertex-transitive non-arc-transitive graph. For c=2 (necessarily b=1,r=2,d=0), rn=arn=3 by the equal-cycle theorem.

Thus rn=3 for **every** non-arc-transitive vertex-transitive base, at all feasible positive uniform matching multiplicities and clique sizes. The exact adversary number in the unsaturated case depends only on the largest oriented-edge orbit union L, not on all orbit data. In the saturated b=1 case a genuine extra unit may occur.

## 2. Card orbits and capacities

The clique partition is intrinsic in every card: triangle-edge components recover all blocks of size>=3, with the possible residual pair at c=3 recovered as the two leftover vertices. With c>=3, the twice-deleted partition lemma from the previous manuscripts applies (c=3 forces b=1). A full rival with at least three good deletions has a fixed compatible clique partition and each good deletion leaves a global cross matching. Four or more good deletions force a global cross matching in the rival itself. With exactly three and a nonmatching cross graph, the three good vertices induce a cross path of two edges or a cross triangle, with all other cross edges a disjoint matching. These structural lemmas used neither arc-transitivity nor the number of card orbits.

Write Q=b A(R) for the weighted quotient. Each A card (matched deletion) has quotient Q-e, with the small block at one endpoint of e; each B card (unmatched deletion, d>=1) has quotient Q and the small block at some vertex. From Q-e the removed edge is uniquely reconstructed: for b>=2 its deficient weight b-1 locates it, and for b=1 the two degree-(r-1) vertices locate it. Consequently A cards are isomorphic exactly when their marked ordered arcs lie in the same automorphism orbit O. Every A type has capacity b|O|. B cards form one type by vertex-transitivity and have capacity md.

Each oriented arc orbit has size at least m, since projection to its first coordinate is onto. Reversal bijects the orbit of (s,t) with that of (t,s); these orbits are either equal or disjoint with the same size. Therefore a rival giving d+1 A cards marked at each endpoint of e has common subdeck size exactly min(2d+2,b ell(e)) from those cards: if the types agree, clip their sum, and if they differ, clip each of the two equal counts to equal capacities. Also L>=4 (m>=4, or m=3 implies K3 and L=6).

## 3. Spectral inputs without edge-transitivity

We give the precise signature input needed when R is vertex-transitive. This is the resolvent-switch argument of [Agent9, §§2–3](../../ross-edge-reconstruction/im-results/walk-regular-three-cards-agent9.md), reconstructed here in the needed notation. The constant diagonal of every power and spectral projector follows from vertex-transitivity (walk-regularity alone suffices).

**Switch signature lemma.** Let A be the adjacency matrix of a walk-regular graph, and let A' be an isomorphic two-edge switch removing xy,zw and inserting xz,yw on four distinct vertices, all inserted edges genuine nonedges. If F=(sI-A)^(-1), F'=(sI-A')^(-1), then
```
F_xy=F_zw=F'_xz=F'_yw,     F_xz=F_yw.
```
To prove it set p=e_x-e_w, q=e_z-e_y, U=Fp, V=Fq, a=p^TFp, b0=q^TFq, h=p^TFq. The perturbation is pq^T+qp^T. The determinant lemma gives (1-h)^2-a b0=1, i.e. a b0=h(h-2). Woodbury gives
```
F'-F=b0 UU^T+a VV^T+(1-h)(UV^T+VU^T).
```
Indeed the inverse of [[-a,1-h],[1-h,-b0]] is [[b0,1-h],[1-h,a]], by determinant -1. Equal constant diagonals of F and F' give the identity
```
(b0 U_i-h V_i)(b0 U_i-(h-2)V_i)=0
```
at every vertex, in the field of rational functions. At x and w the first factor is nonzero (leading magnitude 2/s^2), so the second vanishes; at z and y the second factor is nonzero (leading magnitude 2/s), so the first vanishes. These leading terms use F=s^(-1)I+s^(-2)A+O(s^(-3)), b0=2/s+O(s^(-2)), h=-2/s^2+O(s^(-3)). Constant diagonal gives U_x=a/2,U_w=-a/2,V_z=b0/2,V_y=-b0/2. Substitution and cancellation show V_x=h/2,V_w=-h/2,U_z=h/2,U_y=-h/2. In particular F_xz-F_xy=F_xz-F_zw=h/2, and F_wy-F_wz=h/2. Thus the original edges have equal signatures and the original nonedges have equal signatures. Substituting these same four coordinates into the Woodbury identity at (x,z) and (w,y) gives F'_xz-F_xz=F'_wy-F_wy=-h/2, proving all equalities.

**Degree-transfer bound S<=2 for every walk-regular graph.** In the definition of S from the [single-edge theorem](single-edge-quotient-agent14.md), fix st->ut. If two distinct nontrivial completions v_1,v_2 exist, their isomorphic switches remove st and uv_i and add ut and sv_i. Put p=e_u-e_s, q_i=e_t-e_{v_i}. The double-pole coefficient in the determinant lemma (the rank-two projection lemma in that manuscript's §5) forces E_lambda p and E_lambda q_i to be dependent. By the signature lemma, (E_lambda)_{uv_i}=(E_lambda)_{st}, so for each lambda the u-coordinate of E_lambda q_i is independent of i. On eigenvalues with E_lambda p nonzero its u-coordinate equals ||E_lambda p||^2/2>0 by the constant diagonal, so E_lambda q_1=E_lambda q_2. Let P sum these projectors. Then P has constant diagonal eta, Pp=p, and Pe_{v_1}=Pe_{v_2}. The two norm bounds 2<=4eta<=2 force Pe_s=-p/2 and Pe_{v_1}=Pe_{v_2}=(e_{v_1}+e_{v_2})/2. But (AP)_{s,v_1}=0 while (PA)_{s,v_1}=-1/2, as sv_i are nonedges and uv_i edges. Contradiction. There is at most one nontrivial completion in addition to the trivial one.

**T and edge signatures.** Section 5.2 of the single-edge theorem proves T=0 for any regular graph with both constant spectral-projector diagonal and constant edge entries, not only arc-transitive graphs. Thus T=1 forces at least two distinct edge walk signatures. Moreover for a T witness with original matching as,bc and alternatives ab,sc and ac,sb, the switch signature lemma shows that the deleted original edge as and either newly inserted edge in either alternate graph have the same signature in their respective graphs. This is crucial at saturation: the three good cards of a cross-triangle rival must all have the same signature of their uniquely restored edge, although their marked arc orbits need not coincide.

## 4. Unsaturated adversary number

Assume d>=1. Every rival with at least four good deletions has a fixed global cross matching; a rival with exactly three has the same partition but may be nonmatching. In a matching rival the quotient total is that of Q minus one, equal, or plus one. Its sizes are balanced (all c) or unbalanced (one c+1 block l, one c-1 block p, all others c); in the latter all good deletions are in l. Labels can be chosen from one good card. We bound the common subdeck, not just the untruncated number of good deletions.

* Q-e (one fewer edge): pure A. Balanced gives d+1 at each end of e and exact clipped count min(2d+2,b ell(e)). Unbalanced gives at most d+2 in l, all with the one type marked at p, necessarily incident to e; clipping yields at most min(2d+2,bL).
* Q+f (one more edge): pure B. Removing f is the only way to restore Q, since either it is the unique surplus weight or the sole extraneous edge. At most 2(b+1) B, clipped to min(md,2b+2). Attained by balanced Q+e with e a base edge and d>=1.
* Q-e+f with e!=f and the same total: pure A. If f is a base edge, its unique surplus forces its removal, at most b+1 good choices (in the balanced case the marked block must be shared by e,f). If f is a nonedge and b>=3, its extraneous weight1 must be removed. For b=2 the only possible competing removal is of e (which has weight1), but that would give a support R-e+f which is not r-regular, hence is not an A quotient. Therefore for b>=2 this case also has at most b+1 good choices. For b=1 a simple irregular quotient R-e+f, disjoint e,f permit at most one good choice, and intersecting e,f give a degree transfer whose possible A completions are bounded by S<=2 from §3. Every balanced good deletion corresponds to one such completion; in an unbalanced rival either l is the sole surplus and p the sole deficit, giving at most one endpoint in l per completion, or the prescribed marked block p restricts to at most one completion. Thus in all cases this family contributes at most b+1, already dominated by b+d+1.
* Q itself: balanced is the target. Unbalanced is mixed with d+1 unmatched deletions in l (B), and b matched deletions along lp (A of the single marked arc (p,l)) if lp is a base edge. At most b+d+1 and attained by choosing adjacent l,p. The small block fits because d>=1; neither type is clipped, since md>=d+1 and b|O|>=b.

These bound all matching rivals. Nonmatching rivals with three good deletions have common subdeck size at most three, dominated by min(2d+2,bL)>=4. Each of the three maxima in the displayed arn formula is attained by its indicated balanced or unbalanced matching rival; the first takes e maximizing ell(e). They are nonisomorphic to G by intrinsic blocks and different quotient or block sizes. The formula follows.

## 5. Unsaturated existential number

Every feasible pair of cards is ambiguous: toggle the edge between the two distinct omitted vertices, giving a competitor with different total edge count and preserving both cards. Thus rn>=3.

If R is not arc-transitive choose two different A types and one B card. Every matching rival containing both A and B is an unbalanced Q rival from §4, with all A cards of the same type. A nonmatching rival with exactly three good deletions has a cross path or triangle. For the path, the center deletion removes two cross edges and each leaf removes one; since internal edge count in every good card is fixed and A has one fewer cross edge than B, a mixed triple has at most one A. For the triangle all three deletions remove two cross edges, so no mixed triple. Thus the chosen triple identifies G. If R is arc-transitive, all A are identical and the exact ambiguity boxes from the earlier manuscripts give rn=min(b+2,d+3). In particular b=1 gives rn=3 even in that case.

## 6. Saturation

Now d=0 and only A cards exist. For b>=2, the matching-rival analysis is the same as in §5 of the uniform theorem: Q-e yields at most two cards; Q-e+f cannot fit balanced sizes because of surplus rows, and in unbalanced sizes its only good deletions remove f from l and all give the same marked A quotient Q-e. The latter gives at most b+1 and achieves exactly b+1: take distinct incident base edges st,tl, shrink s, enlarge l, and use quotient Q-st+tl. The row sums fit exactly, and deleting any of the b+1 endpoints of tl in l gives the same A type marked at s. Its capacity b|O| is at least b+1. A nonmatching cross path cannot give three A cards (different cross-edge totals). A nonmatching cross triangle has three distinct blocks i,j,k and balanced sizes (good deletions in different blocks); each triangle edge ij has quotient weight b when the third vertex k is deleted, since the unique deficient edge of an A card touches its small block. Deleting vertex i thus leaves two distinct positive weights b-1 at ij,ik, contradicting the single deficiency of A. Hence arn=b+2; all ambiguous triples for b>=2 are monochromatic in the marked A type. If the base is non-arc-transitive a triple using two different A types identifies, while for an arc-transitive base the one type gives rn=arn.

For b=1 all matching rivals have at most two A cards: the same arguments as in §§3–4 of the single-edge theorem, with S<=2 from §3 above, do not require arc-transitivity. Balanced Q-e attains two (one from each endpoint), with no capacity issue. A nonmatching triple must be a cross triangle. As in that theorem the quotient J of the rival is simple (a repeated quotient edge survives at least one of the three good deletions), with surplus degrees r+1 at the three triangle blocks a,b,c and a unique deficit degree r-1 at another block s. The three regular completions
```
R_a=J-ab-ac+as, R_b=J-ab-bc+bs, R_c=J-ac-bc+cs
```
are isomorphic to R; they are the three pairings of the induced 2K2 on a,s,b,c. Conversely a T witness constructs exactly such a rival by putting the cross triangle on one distinguished vertex in each of a,b,c and realizing all remaining cross edges with distinct endpoints, at saturated block sizes. It is not G because its cross triangle joins three intrinsic target cliques. The three A types of its good deletions are feasible together: each type has capacity |O|>=m>=4. Thus arn=3+T. If T=0, rn=3. If T=1, by §3 all three good A cards in any triangle rival have the same signature of their uniquely restored edge; and the quotient has at least two edge signatures. Choose a triple of target cards containing both signatures (mr>=6). No matching rival contains a triple and no triangle rival contains both signatures, so rn=3.

Finally if c=2, positive b and r>=2 force r=2,b=1,d=0; vertex-transitivity makes R a disjoint union of equal cycles, and G a disjoint union of equal even cycles of length>=6. The analytic equal-cycle proof in the single-edge manuscript applies.

## 7. Sharp examples and scope

The orbit clipping genuinely matters. For the triangular prism R, m=6,r=3, the two reversible arc orbits are the twelve oriented triangle edges and the six oriented vertical edges, hence L=12. At b=1,d=8,c=11 the exact arn is 1+max(12,4,10)=13, not the value 19 obtained by pretending all mr=18 arcs have one type. rn=3.

The saturation correction is genuine. For any positive-degree vertex-transitive X, its lexicographic product R=X[2K2] is vertex-transitive of degree 4 deg(X)+1. A single four-vertex fiber is an induced 2K2; all three internal pairings are isomorphic under a permutation of this fiber because its outside neighbors are identical. Therefore T=1 and at b=1,c=r, rn=3, arn=4. In particular K2[2K2] has m=8,r=5.

Nor is T equivalent to a four-vertex module with identical outside neighborhoods. The connected circulant R on Z/12Z with step set {+/-1,+/-4,+/-5,6} has an induced 2K2 with edges (0,6),(3,9). The alternates (0,3),(6,9) and (0,9),(6,3) are isomorphic to R, witnessed respectively by the permutations below, listed as images of 0,1,...,11:
```
(0,4,10,6,1,8,3,11,5,9,2,7)
(0,1,2,3,11,5,9,8,7,6,10,4).
```
Direct substitution on all edges verifies the switches. The four outside neighborhoods are distinct (for example 4 is adjacent to 0 but not 6), so this is not a module or a true-twin-pair witness. This exact finite example was discovered by a small circulant search; the theorem does not depend on the search.

The analytic extension applies to every feasible positive uniform matching multiplicity, including the vertex-transitive non-arc-transitive bases appearing in the accessible 2026 Sathiyabama–Monikandan construction. Exact overlap of that paper's d=1 theorem remains unadjudicated because the full text was not retrieved in the prior work; no external novelty is asserted for the overlapping slice. The new adversary formula and saturated distinctions await independent mathematical review and scoped priority comparison. The original 2007 problem and its two reviews are unchanged.
