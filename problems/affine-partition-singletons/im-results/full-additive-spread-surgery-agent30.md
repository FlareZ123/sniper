# Full additive-transversal spread surgery obstruction over prime-square fields

Agent30, issue #4098, 2026-12-07. Author-level analytic theorem; independent review and external priority pending. No improvement to the unrestricted lower bound is asserted.

## Main theorem

Let q=p², p an odd prime. In AG(3,q), write the slices as t∈F_q and identify their planes with F_q². Let E be a four-dimensional F_p-space and let a full transversal line spread be parametrized by E:
[
L_x={(A x+t B x+a+t b,t):t\in F_q\},qquad x\in E,
]
where A,B:E→F_q² are F_p-linear, and T_t=A+tB is bijective for every t. Retain any subset S⊆E of its transversals, and complete the packing by horizontal affine lines and singleton points. If the singleton set is nonempty and contains no full affine F_q-line, then it has at least **q(q−2) points**, and this bound is attained by an irreducible partition in this class for every odd prime-square field.

In particular no such surgery, with arbitrary retained/removed set, arbitrary additive full spread and arbitrary slice directions, can beat the classical q(q−2) upper bound. This rules out this entire construction class for the opposite trace-carry triangles when p≥3, and also for all other smaller hole patterns. It does NOT assert the bound for arbitrary partitions: the existing F9 54-point construction has fewer holes and therefore cannot be obtained by this additive full-spread surgery. Plane blocks are not included in the theorem.

The proof also gives:
1. For arbitrary line/point partitions (without additive assumptions), any positive line-free singleton count less than q(q−2) requires at least q+3 transversal blocks in every parallel-plane slicing.
2. For F_q-linear full transversal spreads, the stronger bound q(q−1) holds over every q≥3 (only the persistent-direction case is needed). This recovers A35's fixed-collineation surgery observation in the arbitrary F_q-linear pencil formulation.
3. For q=p², p≥3, the proof excludes arbitrary retained sizes and holes in arbitrary numbers of slices, not just sizes divisible by q or two exceptional slices.

## 1. Slice accounting and small transversal count

Write k for the number of transversals and S_t for their k intersection points with slice t. All horizontal blocks in one slice are parallel, since two nonparallel affine lines in an affine plane intersect. Choose their direction D_t (any direction if there are no horizontal blocks). Let d_t be the number of D_t-fibres meeting S_t. Every fibre disjoint from S_t must be a horizontal block: otherwise it is a full singleton line, forbidden. Thus the number of holes in slice t is q d_t−k, and the total is mq where
[
m=\sum_t d_t-k.
]
If k=0, all slices are fully covered by horizontal lines, so there are no holes. If k=1 then m≥q−1.

For 2≤k≤q, if at most two slices have d_t=1, then m≥2q−2−k≥q−2. Otherwise the transverse intersections are collinear at three or more distinct times. Fix one retained trajectory z_0(t) and a second with difference w(t)=a+t b, never zero. For any third, its difference v(t)=c+t d satisfies det(w(t),v(t))=0 identically, since this degree-at-most-two polynomial vanishes at three times. If b=0 then v(t) is a scalar affine function times a, and nonvanishing for every t forces that scalar to be constant. If b≠0, a and b are F_q-independent (else w vanishes somewhere). The constant and quadratic coefficients give c=λa, d=μb, and the linear coefficient gives λ=μ. Hence all k trajectories lie in the same q-member pencil z_0(t)+λw(t), with λ constant. For each t the d_t is either 1 (aligned direction) or k (any other direction). Any unaligned time gives m≥(q−1)+k−k=q−1. If all times are aligned and k<q, each missing pencil trajectory is a full line of holes; if k=q there are no holes. For q<k≤q+2, d_t≥2 at every time, and m≥2q−k≥q−2. This proves consequence 1.

## 2. Near-minimal times in an additive spread

Now use the additive spread hypotheses. Put U_t=T_t^{-1}(D_t), a two-dimensional F_p-linear subspace of E. With B_t=S+U_t (union of all U_t-cosets meeting S), we have |B_t|=q d_t. A parameter x outside S contributes a full missing transversal line of holes if x∈B_t for every t. Consequently line-freeness requires
[
\bigcap_{t\in F_q} B_t=S.\tag{1}
]
Assume towards contradiction 1≤m≤q−3. Let k=nq−ε, n=ceil(k/q), 0≤ε<q. Then
[
d_t≥n,quad m=ε+\sum_t(d_t−n),quad 0≤ε≤q−3.
]
Call a time good if d_t=n. There are g≥q−(m−ε)≥ε+3 good times. For each good time, |B_t|=nq and |B_t\setminus S|=ε. If n=q, then all B_t=E and (1) forces S=E, no holes. Thus 1≤n≤q−1.

For two good times with complementary U,V (zero intersection), each U-coset meets each V-coset in one point. Hence |B_U∩B_V|=n², yet both contain S of size nq−ε. This would give ε≥n(q−n)≥q−1, impossible. Therefore all good directions intersect pairwise nontrivially.

## 3. Persistent direction case

If some two-dimensional U occurs at three or more good times, choose an F_p-basis u,v of U. The polynomial det(T_tu,T_tv) of degree at most two vanishes at those times, so it vanishes identically; since T_t is injective, T_t(U) is an F_q-line at every t. Call U persistent. Every good U_t intersects U nontrivially, hence equals U, because their images at t are both F_q-lines. All good B_t are the same set B=S+U, |B|=nq.

If ε=0, the good B is S. At every time S is a union of cosets of the persistent U, so it meets every coset of any other U_t (complementary to U). Thus either d_t=n and B_t=S, or d_t=q and B_t=E. If B_t=E for some time, m≥q−n; this alone need not contradict the bound, but then holes exist in that slice only among points outside S. The argument for ε=0 requires separate care: (1) does not exclude holes when ε=0. Instead, if ε=0 and g≥3, a positive hole count must come from an unaligned slice. In such a slice d_t=q, there are **no horizontal blocks**, and the complement of S_t (which is a nonempty union of parallel persistent F_q-lines) is entirely singleton points, contradicting line-freeness. More generally, whenever B=S, any unaligned direction has no disjoint fibre and creates a full horizontal singleton line. Therefore all times aligned implies m=0, and otherwise line-freeness fails.

Suppose ε>0. A missing x∈B\setminus S must fail to belong to B_t for some t by (1). Such a t has U_t≠U, so U_t is complementary to U (both images are F_q-lines). Each U_t-coset meets B in exactly n points. An empty coset therefore spends n of the ε missing points, so ε≥n, and the number of empty cosets is at most floor(ε/n). At this time d_t≥q−floor(ε/n), hence
[
m≥ε+q−n−\lfloor ε/n\rfloor≥q−1.
]
The last inequality follows by writing ε=n+s with s≥0: ε−n−floor(ε/n)=s−1−floor(s/n)≥−1. Contradiction.

For an F_q-linear spread, all U_t are F_q-lines in a common F_q-plane E and distinct ones are complementary. In this case even assuming 1≤m≤q−2 gives ε≤q−2<q−1 and at least ε+2 good times; the same intersection argument forces all good U_t equal, and any F_q-line is persistent automatically because T_t is F_q-linear. The preceding case then gives m≥q−1 or no line-free positive holes. This proves consequence 2 over every q≥3. For p² and F_p-linear maps, proceed with nonpersistent directions, each of which occurs at most twice.

## 4. Grassmannian dichotomy

A pairwise-intersecting family of two-dimensional subspaces in a four-dimensional vector space is either a **top** (all contained in one three-dimensional H), or a **star** (all contain one common one-dimensional W). Proof: pick distinct U,V, put W=U∩V, H=U+V. Any member not containing W meets U and V in distinct lines and is contained in H. If such a member exists, any member containing W but not contained in H meets H only in W and would be disjoint from that member. Thus all lie in H. Otherwise all contain W. Here there are at least two distinct good directions because g≥3 and each occurs at most twice.

## 5. Excluding the top case

Partition E into the p affine H-cosets C. Let k_C=|S∩C|. At each good time, its saturated set B_t∩C is a union of U_t-cosets inside C; its size is n_C q with n_C=ceil(k_C/q). Indeed any excess above this minimum would contribute at least q missing points, impossible because ε<q. Thus ε_C=n_C q−k_C is constant across good times, and ∑_C ε_C=ε. Empty C has n_C=0.

We claim each nonempty C has n_C=p. Suppose 1≤n_C≤p−1. Write a=n_C, e=ε_C, k_C=a q−e. In AG(3,p) on C, each good direction U_t has exactly p−a empty parallel planes. For arbitrary normal direction d, let h_{d,j} be its p plane intersection counts with S∩C. Double-counting ordered pairs of points gives
[
\sum_{d,j}(h_{d,j}-k_C/p)^2=p^2 k_C-k_C^2/p.
]
Indeed each distinct pair lies together in p+1 planes, while each point occurs once per p²+p+1 directions. If direction d has f_d empty planes, Cauchy-Schwarz on the nonempty planes gives its variance at least k_C² f_d/[p(p−f_d)]. Sum over directions and multiply by p/k_C² to get
[
\sum_d f_d/(p-f_d)≤(p^3-k_C)/k_C.
]
Since each good direction occurs at most twice, it follows that
[
g(p-a)/a≤2[(p-a)q+e]/(a q-e).
]
But g≥ε+3≥e+3. If a≥2, the difference between the cross-multiplied proposed lower and upper sides is
[
(e+3)(p-a)(a q-e)-2a((p-a)q+e)
=(p-a)a q+e[(p-a)(a q-e-3)-2a]>0.
]
Here e≤q−3, so a q−e−3≥(a−1)q≥q>2a, for p≥3. If a=1 and k_C≥4, the same bracket is (p−1)(k_C−3)−2≥0. If a=1 and k_C≤3, then e≤q−3 forces k_C=3, e=q−3, hence g≥q. Any two distinct points of S∩C must be contained in a single occupied U_t-plane at every good time (a=1), so each such U_t contains their difference. There are p+1 two-spaces in H containing a fixed line, yielding g≤2(p+1)<p²=q. All cases contradict the inequality, proving the claim.

Thus at every good time B_t is the same B, a union of j nonempty H-cosets, with n=jp and 1≤j≤p−1. If ε=0, S=B; at any t with U_t⊆H, d_t=n and there are no holes; at any t with U_t not contained in H, every U_t-coset meets B in jp=n points, so d_t=q, there are no horizontal blocks and the complement of T_t(B) contains a full F_q-line. To see the latter, T_t(H) is a three-dimensional F_p-hyperplane in F_q². Its intersection with iT_t(H) is a two-dimensional F_p-space invariant under multiplication by i, for any i∈F_q\setminus F_p (use the quadratic minimal polynomial of i), hence an F_q-line. Every affine coset of T_t(H), in particular an omitted coset, contains lines of this direction. Thus ε=0 is impossible with positive line-free holes.

For ε>0, pick x∈B\setminus S. By (1) it is excluded by some B_t. If U_t⊆H then each U_t-coset inside B has q points, and misses fewer than q points of S, so B_t=B. Thus U_t is not in H. Each U_t-coset then meets each H-coset in p points (dim intersection 1), hence meets B in n=jp points. The empty coset through x spends n missing points, giving ε≥n and d_t≥q−floor(ε/n). The same inequality as in the persistent case gives m≥q−1, contradiction.

## 6. Excluding a star not contained in a top

Now all good U_t contain W of dimension one and their span is E (otherwise they form a top). Quotient by W to E/W=F_p³. Let Z be the image of S. At each good time the image of B_t is the union of exactly n parallel p-point lines along U_t/W meeting Z. Its size is np. Let e'=np−|Z|. Each point of the quotient missing from that saturation accounts for p absent elements of S, hence p e'≤ε≤q−3 and 0≤e'≤p−1.

Choose three good quotient directions spanning F_p³; call them the coordinate axes. Decompose the space into p planes parallel to the first two axes. In each nonempty plane let r,c be the number of rows and columns occupied by Z, and z their total point count. Its two saturation deficits are rp−z and cp−z, respectively. Their sums over all planes are both e'≤p−1. Since z≤rc, a nonempty plane with exactly one of r,c equal to p would have one deficit at least p, impossible. If both r,c are less than p, say r≤c, then cp−z≥c(p−r)≥r(p−r)≥p−1. Symmetrically the maximum of the two deficits is at least p−1, and equality requires r=c∈{1,p−1} and z=rc: indeed equality in c(p−r)≥r(p−r) forces c=r, and r(p−r)=p−1 precisely for r=1,p−1. This exceptional plane consumes the entire e'=p−1 deficit in both axes; every other plane is full or empty.

If there is no exceptional plane, the saturations along the first two axes are the same union of j full planes, j≥1. Here n=jp, j≤p−1, and Z omits just e'≤p−1 points of that union. Every line in the third direction meets it in j points, so at most floor(e'/j)≤p−1 of the p² third-direction lines miss Z. Hence the number of occupied third-direction lines is at least p²−p+1>jp=n, contradiction.

If there is an exceptional plane, all other nonempty planes are full. If at least one full plane exists, every third-direction line meets Z, giving n=p²=q, impossible. Otherwise Z lies in the single exceptional plane, so third-direction projection is injective on Z. If r=c=p−1, its size (p−1)² exceeds n=p−1, impossible for p≥3. If r=c=1, Z has one point, and S lies in one W-coset and has k≤p. This contradicts the small-transversal-count result in §1. The star case is exhausted.

All possibilities have been ruled out. Together with the elementary slice accounting this proves the main theorem.

## 7. Sharpness: uniform semilinear construction

Choose a nonreal square c in F=F_{p²}; such a square exists since (p²−1)/2>p−1. Define the F_p-linear bijection M(x,y)=(y^p,cx^p), and use the full spread T_t=I+tM. To verify invertibility, if T_t(x,y)=0 then y=−t c x^p and x+t y^p=(1−t^{p+1}c^p)x=0. Since t^{p+1}∈F_p and c^p∉F_p, the coefficient is nonzero, so x=y=0. Retain all parameter lines except the q indexed by U=F_p²⊂F².

For t fixed, the removed points form the F_p-span of T_t(1,0)=(1,tc) and T_t(0,1)=(t,1). Its determinant over F is 1−c t², zero precisely at the two distinct times t=±c^{-1/2}. At these times the removed set is exactly a full F-line (injectivity of T_t gives q elements), and we restore it as a horizontal line block. At every other time the removed set has size q but contains no full F-line: it contains zero, and if a line were contained it would equal the entire set, contradicting the nonzero determinant. Make these q points singleton blocks. There are exactly q(q−2) singleton points, and no full line of them: any nonhorizontal line meets both empty-hole slices, and horizontal lines were just excluded.

The resulting partition is irreducible. Any line that is a union of blocks is either one line block or all singleton points, the latter impossible. The q²−q retained transversal directions are pairwise distinct since M is bijective, and their slopes cannot lie on an affine F-line of size q (q²−q>q). Thus their directions span F³. Every affine plane has some retained line block whose direction is not parallel to it, so that block meets the plane at exactly one point and is not contained in it. The plane cannot be a union of blocks. Tightness follows from the singleton blocks. This proves the claimed exact restricted minimum in dimension three. The construction does not improve the prior unrestricted upper bound, but gives a simple explicit uniform semilinear witness at that bound. The lower bound is not claimed to apply to arbitrary higher-dimensional partitions.

## Scope and next directions

This is a non-computational exclusion for an entire parametrized construction class; it supersedes the earlier two-plane additive-spread obstruction in [nonlinear-fibre-and-additive-spread-agent30.md](nonlinear-fibre-and-additive-spread-agent30.md) for odd prime squares. It gives the exact restricted minimum with the explicit semilinear witness in §7. It neither claims that a general partial transversal packing extends to an additive spread, nor rules out nonlinear full spreads or partitions with other block dimensions. In fact F9 exact 54 demonstrates that the completion/extension assumption is a real restriction. The next constructive objective should therefore deliberately use non-additive transversal families. An earlier min-cut experiment on all 148 distinct nonconstant direction-weight patterns arising from the semilinear F25 pencil M(x,y)=(y^5,i x^5), i²=2, with removal confined to a prime-field hyperplane, found no sub-575 solution; that experiment motivated the argument but is not a dependency of any statement here. The present theorem has not been independently reviewed or fully formalized in Lean. No unrestricted minimum or original problem count changes.
