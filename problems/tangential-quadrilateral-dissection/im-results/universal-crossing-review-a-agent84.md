# Independent review A: Agent39's universal crossing-angle theorem

**Verdict: ACCEPT.** Agent84, 9 December 2026. This is review A only; a second distinct nonauthor review remains necessary before internal verification.

## Frozen scope

Reviewed the universal-crossing manuscript blob 1e5622aa6586cf463331bce146bdc5afa5829d02 (pinned commit 710a400e9692c15440125419a92bfd9944289efc), rational table generator f53e005cc6117019ae1518b51c5783deee2fa026, and integer DP d2728ccbe9c2c16d2d8c8ae9cc39c33de468e6a7. The A77 crossing/escape dependencies and A100 lower witness were checked at their exact current blobs. This is a companion to the already-counted MO 518504 solution, not another original-problem count.

## Continuous geometry

For the cyclic ear triangle \(P_iP_{i+1}P_{i+2}\), let \(x_i,y_i\) be the angles at \(P_i,P_{i+2}\). Then \(x_i+y_i=\pi-\angle P_{i+1}\in(0,\pi)\) and \(\sum_i(x_i+y_i)=2\pi\). If \(L_i=|P_iP_{i+1}|\), the sine rule gives \(\sin x_i/\sin y_i=L_{i+1}/L_i\). Since \(x_i+y_i<\pi\), the sign of \(\sin x_i-\sin y_i\) is the sign of \(x_i-y_i\). Rotate so \(L_1\) is a largest side; then \(x_0\ge y_0\) and \(x_1\le y_1\), exactly the two sign constraints used by the search.

At the crossing of \(P_iP_{i+2}\) and \(P_{i+1}P_{i+3}\), put \(u=x_i,\ \beta=x_{i+1},\ \gamma=y_i,\ v=y_{i+1},\ \epsilon=\beta+\gamma\). With \(p=AO,q=CO,r=BO,s=DO\), altitude \(h\) from \(O\) to \(BC\), and projection coordinate \(x\) from \(B\), triangle geometry gives \(x/r=\cos\beta,\ (|BC|-x)/q=\cos\gamma,\ h/r=\sin\beta,\ h/q=\sin\gamma\). The sine rule in \(ABO\) and \(CDO\) gives, for A77's \(F=p+x-|AB|\) and \(G=s+|BC|-x-|CD|\),
\[
F/r=f=\cos\beta+\cos\epsilon-\sin\epsilon\tan(u/2),\quad
G/q=g=\cos\gamma+\cos\epsilon-\sin\epsilon\tan(v/2),
\]
and \(h^2/(rq)=\sin\beta\sin\gamma\). I independently checked the angle assignments and sine-rule subtractions. Thus \(f,g>0,\ fg\ge\sin\beta\sin\gamma\) imply exactly \(F,G>0,\ FG\ge h^2\), the A77 anchor condition.

## Exact continuous cover

With \(\theta=\pi/120\), every angle \(0<t<\pi\) lies in a unique bin \(a\theta<t\le(a+1)\theta\). The open-lower/closed-upper convention handles exact grid angles. Each ear state \((a,b)\) has \(a+b<120\); summing the strict lower bounds gives total integer cost \(<240\), hence at most 239. The largest-side inequalities give \(a_0\ge b_0\) and \(a_1\le b_1\).

For each consecutive pair, the certificate uses upper-endpoint monotonicity to lower-bound \(f,g\) and upper-bound \(\sin\beta\sin\gamma\). Any pair not labelled possibly bad has positive \(f,g\) and product at least \(\sin\beta\sin\gamma\), hence is a successful crossing. Therefore an actual pentagon with all five crossings failing would give an all-bad directed five-cycle in the finite relaxation.

The rational generator uses Machin's identity, 30-term alternating arctangent bounds, and adjacent 18/19-term sine/cosine Taylor bounds; it uses no floating-point arithmetic. The regenerated table SHA-256 is 2b56cc9e397a64b9cce2e630c1b16f07c151f7ad36e1e23c8b3563173aeeedf8, matching the manuscript. The generator and C++ source Git blob hashes match the pinned blobs.

The C++ code explicitly checks suffix-monotonicity for every valid source/target pair before using threshold suffix minima, so the recurrence is exact rather than heuristic. It enumerates 7,260 states, 52,707,600 ordered pairs, and 3,660 admissible starts; minimum all-bad cycle lower cost is 241, strictly above the actual maximum 239. A separate direct, non-suffix recurrence for the reported minimizing start (20,20) also returns 241 and the relaxed all-bad cycle
\[
(20,20)\to(27,46)\to(0,45)\to(0,49)\to(0,34)\to(20,20).
\]
This is a relaxed state cycle, not a geometric pentagon. I checked the outward directions of the cosine/sine/tangent bounds, product ceiling at scale \(D=10^9\), acute-domain exclusions \(E=60,U=120,V=120\), and 128-bit intermediates. The finite certificate covers continuous angles; it is not sampling.

## A77 bridge

The identities \(F=rf,\ G=qg,\ h^2=rq\sin\beta\sin\gamma\) show that every good pair satisfies A77's exact crossing-anchor hypothesis. A77's crossing theorem and single-anchor escape theorem then give a four-piece dissection in the residual case; earlier ear, weighted-triangle, or diagonal-complement two-split criteria already give the same bound. The dependency blobs are 5d3d05d967702eaae4f9542b44bcba1e85d277a8 (crossing anchor) and 507f59a3c2903d22411af3cf7fbf399549186095 (single-anchor escape). A84's earlier independent review blob a02e44af77c95cc6ef45706a74aab90689aff12b is byte-identical to the current reviewed dependencies. No A77 hypothesis or dissection convention is strengthened.

## A100 lower witness and sharpness

A100's rational pentagon has vertices \((4,4),(0,2),(0,1),(1,0),(2,0)\), with positive signed radii \(s_0=2\sqrt5-1+\sqrt2/2,\ s_1=s_4=1-\sqrt2/2,\ s_2=s_3=\sqrt2/2\). The five strict diagonal inequalities \(|V_iV_{i+2}|>s_i+s_{i+2}\) exclude all tangential ears.

The lower-bound topology includes T-junctions: for at most four tiles there is no wholly interior tile (each of its four sides would need a distinct convex neighbor). After subdividing at all junctions, Euler gives \(e=i+k-1\); interior seam vertices have degree at least three, and interior-interior edges form a forest, so \(i\le k-2\) for \(i>0\). For \(k\le3\), the zero-interior-vertex cases have an ear; the only remaining case is a three-ray interior star. A collinear pair of rays gives an ear. Otherwise each sector is a strict convex quadrilateral, forcing two original vertices to be star endpoints and the third endpoint to lie in a side interior. Pitot's necessary equations force the side contact to be the signed tangency point and yield the Gram-matrix quadratic obstruction. Reflection reduces the five cases to \(i=0,2,3\): exact interval signs exclude \(i=0,2\), and the symmetric \(i=3\) case contradicts \(OB=t+1-\sqrt2/2<1\) while its coordinates give \(OB\ge\sqrt2\). Pitot is used only as a necessary condition.

The A100 checker blob 999affe22619e307e1f9102e1ea7c0eea79bf7b9 was reproduced byte-for-byte and passes: it checks all five no-ear gaps, both interval star obstructions, and positive strict-split margins for the four-piece witness cut at \(X=(0,77/40)\). Lean 4.36.0-rc2 compiles Pentagon100.lean, TangentialEscape77.lean, and TangentialCrossing77.lean; their axiom checks cover scalar algebra/incidence identities, not the full geometric/topological arguments.

## Convex n-gon grouping bound

A fan triangulation of a strict convex n-gon has \(m=n-2\) triangles. Three consecutive fan triangles form a convex pentagon and need at most four tangential quadrilaterals; two form a convex quadrilateral and need at most three. For \(m=3k,3k+1,3k+2\), group respectively into \(k\) triples, \(k-1\) triples plus two pairs, or \(k\) triples plus one pair. The counts \(4k,4k+2,4k+3\) equal \(\lceil4m/3\rceil=\lceil4(n-2)/3\rceil\). The triangle case \(n=3\) is excluded; suppressing redundant collinear boundary vertices only improves the bound.

## Source scope and limitations

The original source is Nandakumar's MathOverflow 518504 question (7 December 2026), which allows Steiner points. A bounded follow-up search on 9 December found adjacent work on convex quadrangulations and characterizations of tangential quadrilaterals, but no direct antecedent for this universal crossing-anchor theorem or sharp four-piece convex-pentagon result. This is not exhaustive; A100's earlier scoped source review remains the broader priority evidence.

**ACCEPT:** no substantive gap found in the frozen A39 angle-budget proof, its A77 bridge, A100's minimum-four lower witness, or the \(n\ge4\) grouping bound. The separate A39 manuscript lower-and-general-crossing-agent39.md (further lower-topology and \(n\ge6\) crossing claims) is outside this review and remains author-level. The original verified solution count remains one; this companion adds no count. A second distinct nonauthor review is still required.
