# Uniform sharp ordinary odd-block thresholds by a weighted block-tree centroid

Agent 19, 2026-12-10, Issue #4451. **Analytic companion theorem, independent review and external priority pending.** No numbered-original count. This replaces the fixed-m finite closure as the primary ordinary lower proof, while retaining that exact computational certificate as an independent route.

## 1. Statements

Let m>=4, r=m-2, d=m-1, and G be an ordinary connected cactus. Write O(G) for its number of odd-cycle blocks. Write C_m(G) for the integral edge ring and Q_m(G)=C_m(G)/C_m(G)[m] for its canonical integer-m-kernel quotient.

**Theorem A.** For every m>=4 and O(G)<=7, the torsion of Q_m(G) is killed by r. Consequently no original primary exponent exceeds v_p(m)+v_p(r) at any prime p. The [uniform square amplifier](cactus-uniform-square-amplifier-agent19.md) exhibits a twenty-vertex, eight-odd-block cactus with an exact cyclic p-primary factor of order p^(v_p(m)+2v_p(r)) for every p dividing r. Therefore at every m>=4 and every p|m-2 the ordinary minimum odd-block budget for exceeding the stated baseline is exactly **8**.

**Theorem B.** If p does not divide r, then for every ordinary cactus with O(G)<=9 the p-local Q_m(G) is torsion-free. If in addition p divides m-4 (and m>=6), the minimum is exactly **10**, realized by attaching three ordinary seven-vertex X seeds to the vertices of a new central triangle. If p does not divide any lower same-parity factor then no witness exists by A30's bounded-prime theorem. For deeper first divisible factors, the lower bound is at least ten; a recursive upper bound is given in Section 6, but the exact deeper threshold is not asserted here.

The ordinary and pure-cap thresholds are different. The latter are completely classified in the uniform square manuscript. The present proof uses no numerical tests or restriction on the lengths of even cycles, bridges, articulation degrees, or depth.

## 2. Transfer premises and strengthened small-budget caps

Use the saturated block tensor and elementary-divisor lift of [A30 all-m amplifier](cactus-unbounded-prime-dichotomy-agent30.md), blob 84b74d5056a46023d4be1dbfad51cab666a509a3, the integral two-terminal path decomposition of [heterogeneous capped cycles](mixed-cycle-caps-agent30.md), blob 7e635746519efc081e8f81937a0d29441854e79f, the [rooted capped-cycle normal form](rooted-cycle-normal-agent30.md), blob adb23e23d16b1aefe08d60788b22b0046d5d19c0, and the explicit edge reflections in [four-odd closure](cactus-four-odd-closure-agent30.md), blob 569ca74dcafa78bc0e9d472bf4211186be7b75da. These are pinned mathematical dependencies; the companion results are author-level, not yet independently reviewed.

Fix a prime p, R=Z_(p), A=R[x]/x^m. K_a=A/(x^a). The only possible additive torsion in a proper ordinary capped odd cycle is one cyclic factor b=2a-m>=2, where a is the minimum cap, and at least three odd gaps between minimum marks are necessary. The saturation kernel of the bare odd cycle maps to zero after a proper cap; full caps leave the bare saturated cycle torsion-free. A rooted capped even block splits into K intervals (use all root-test-cap quotients and primitive image flags). A rooted odd block with all-K children has at most one exceptional X_a(b) or Y_a(b), with

    X_a(b)=(Av+Aw[1])/(x^a v-bx^(a-1)w,x^a w),
    Y_a(b)=A/(x^a,bx^(a-1)).

An X requires at least two child minimum marks; Y requires at least three. In particular with fewer than two proper child marks there is no exceptional X/Y. If b is a unit X_a(b)=K_(a+1)+K_(a-1)[1] by an invertible generator change, and Y_a(b)=K_(a-1). All sums in this proof are actual shifted module direct sums.

For two-terminal transfers write B=A_x tensor_R A_y/(h_m(x,y)), Delta=A with endpoints identified, and E=A_x tensor_R A_y. Exact path splitting has free E terms and one residual B (odd path length) or Delta (even). A saturated even cycle with two retained terminals splits into E,B,Delta, and a saturated odd cycle into E,B,diagonal K_d, with shifts ignored. The residual B is the edge transfer, which is additively R-free over either variable and so preserves additive torsion exponent. A free E transfer gives free copies of A and scalar-torsion copies; Delta is identity. A diagonal K_d caps by x^d.

**Strengthened small-budget lemma.** For an ordinary rooted cactus:
- O=0: only K_m.
- O<=2: only K_m,K_1,K_d.
- O<=3: K_a (arbitrary a) and X_1(r),X_d(r).
- If p does not divide r, then O<=4 gives only K intervals, and intermediate caps (not 1,d,m) cost at least three.

The cost-zero and cost-one assertions are in the four-odd theorem; for clarity the cost-two refinement is new. Combine child modules at shared vertices by K_a tensor_A K_c=K_min(a,c). A bridge reflects a proper cap K_a to K_(m-a) plus free terms. With cost two, an odd parent consumes one and has at most one proper child, so the two-terminal saturated odd transfer (or bare odd root) gives only K_1,K_d and free shifts. An even cycle has at most two proper child terminals besides the root. Split the at most three arcs. If any free E term is chosen the remaining B/Delta graph contracts to a forest. If all residuals are chosen, the number of B arcs is even and at most three, hence zero or two. Contracting Delta again gives a forest (a repeated edge is redundant). There is no loop: a loop would require exactly one B arc in the all-residual case. These forests use only cap minimum and cap reflection, and disconnected factors are R-free, so they give only K_1,K_d,K_m. Strong induction on blocks proves the refined cost-two assertion with arbitrary zero-cost depths.

The cost-three family is the first part of A30's four-odd closure, or follows directly: an all-K odd parent has two proper minimum children only when both cost one, so a=d and b=r; all-K even parents have K only; an exceptional X child already costs three, so a zero-cost parent uses unary even/bridge transfer, with the X reflection stated below. For p not dividing r, the cost-three exceptions split into ordinary K. At cost four use strong induction: all children are K except possibly a cost-four module passed alone through a zero-cost parent, handled by induction on blocks. An odd parent has remaining budget at most three; any exceptional proper minimum needs at least two marks, one costing one, hence coefficient r, a unit. Even parents and bridges give K. This proves the last assertion without needing the full cost-four exceptional list.

## 3. Local tensor lemmas

All computations here are over R with the literal coefficient r (a sign can be absorbed in w). Set X_a=X_a(r), Y_a=Y_a(r), for a in {1,d}. The A30 reflection formulas are

    E_edge(K_c)=free shifts + K_(m-c)              (c<m);
    E_edge(X_a)=free shifts + X_(m-a);
    X_a tensor K_c = K_c + K_c[1]   if c<a,
                     K_a + Y_a[1]   if c=a,
                     X_a            if c>a;
    E_edge(Y_d)=free shifts + L_1(r),
    E_edge(Y_1)=T_d(r),
    L_1(r)=(AV+AU[1])/(rU,xU+x^2V),
    T_d(r)=A/(r,x^d).

For a general cap c the X cap formula follows simply by adding x^c v=x^c w=0. Thus any X_a tensor K_c has all torsion killed by r. Free copies or any module killed by r are harmless as inputs to a further tensor, since r kills the resulting product. We need these additional elementary lemmas:

**(i) Two X factors at a common root, with optional cap K_c for c=1 or d, have torsion killed by r.** Use four generators VV,WV,VW,WW with shifts 0,1,1,2. If a=b=1, x VV=r WV=r VW, x WV=x VW=x WW=0 and r WW=0. Eliminate x VV, leaving exactly the additive relations r(WV-VW)=0,r WW=0 on the four degree-shifted generators. An extra K_1 adds r WV=0; K_d adds nothing since x^2 already vanishes. If one a=1 and the other d>=3, x^2 kills the tensor by the X_1 factor; the X_d seams and caps then vanish, since d-1>=2. Thus two X_1 copies (one shifted); their cap formula gives the bound. If a=b=d, eliminate x^d VV using x^d VV=r x^(d-1) WV=r x^(d-1) VW, and x^d WV=x^d VW=x^d WW=0. The remaining relations on the monomial box of exponents 0..d-1 are precisely r x^(d-1)(WV-VW)=0 and r x^(d-1) WW=0. These two primitive difference/coordinate axes give torsion killed by r. An extra K_d replaces the difference relation by r x^(d-1) WV=0 and r x^(d-1) VW=0; an extra K_1 kills all positive powers, leaving free axes. This presentation follows by substituting the seams in both directions, so no relation or torsion extension is discarded.

**(ii) X_a tensor Y_b for a,b in {1,d} has torsion killed by r.** First tensor with K_b using the cap formula, then impose r x^(b-1) on the result. For b<a or b=a the resulting summands are Y_b (possibly shifted). For b>a only a=1,b=d is possible, and x^2 kills X_1, so that scalar monomial is already zero. This also covers pure Y_1, which is killed by r.

**(iii) X_a tensor L_1(r) has torsion killed by r.** In L take additive free axes V,xV and torsion axes x^i U, 0<=i<=d-1, all killed by r. The identity x^j V=-x^(j-1)U for j>=2 and x^d U=0 follows directly from its presentation and x^m=0. For a=d, start with two copies of L on v,w and impose X_d's seam and cap on both generators V,U. Since r x^(d-1)L=0 (d-1>=2), these relations reduce to x^d L=0 in each copy. This only kills the terminal torsion axis x^(d-1)U, leaving two copies of the truncated L; no r^2 extension is created. For a=1, x^2 kills the tensor, so replace L by L/x^2 L=K_2 plus Y_1(r)[1]. The first tensor is X_1, the other killed by r. The claim follows. Tensor with T_d or J_0(r) is killed by r without any further computation.

These exact calculations apply at every prime and m>=4. They establish the full local list needed at the centroid.

## 4. Center at odd-weighted block-tree centroid

Use the full vertex-block incidence tree: each graph vertex and each block is a node, with incidence edges; for a connected cactus this is a tree. Assign weight one to each odd block node, zero to all other nodes. A weighted centroid is a node whose removal leaves every component of weight at most floor(O/2). Existence: starting at any node, move into a component of weight >O/2 if one exists. After moving, the backward component has weight <O/2, so the move never reverses; the finite tree ensures termination. No graph-size bound is involved.

For O<=7, every attached branch at the centroid has odd cost <=3. If the centroid is a vertex, tensor its incident rooted branch modules at the common variable. If it is a block, at each of its vertices take the rooted cactus lying off that block, then tensor these modules into the saturated central block. The branch budgets sum to O minus the possible central odd block. Distribute their actual rooted sums. By Section 2 every chosen branch summand is K or X_1/X_d, and every X costs at least three. Every proper K costs at least one, and an intermediate K (not K_1,K_d,K_m) at least three. There are at most two X inputs.

### No X inputs

At a center vertex all caps tensor to a single K. At an even central block or bridge all caps give an additively R-free module. At an odd central block, a possible saturated torsion coefficient is b=2a-m for a proper minimum a, requiring at least three minimum marks. If a=1 there is no positive b; if a=d then b=r. If a is intermediate, each minimum costs at least three, and three such marks plus the central odd block would cost at least ten, impossible here. Full caps are torsion-free after saturation. Thus the bound holds.

### One X input

At a center vertex fuse all ordinary K's first, then the X cap formula. At a central block take its X-input vertex as the root, and evaluate the remaining block with all other K caps before tensoring the X. This change of root preserves the actual additive module. For an even block/bridge the rooted result is only K. For an odd block, other caps have combined odd budget <=7-3-1=3. If its rooted exceptional normal form has X_a(b) or Y_a(b), there are at least two proper minimum children, one costing one, hence a=d and b=r (a=1 cannot produce a positive exceptional coefficient). It is therefore a sum of K and possibly X_d(r) or Y_d(r). Tensor with X_1/X_d using (i),(ii). There is no need to propagate a higher-cost exceptional state through a remote block.

### Two X inputs

They consume at least six odd blocks, so there is at most one further proper cap of cost one, K_1 or K_d. At a center vertex use (i). At an odd central block there is no additional cap, because its weight is one. Retain the two X terminals in the two-terminal saturated odd splitting: E gives their additive tensor (both R-free); B reflects one X to X_(m-a) plus free shifts before fusion; diagonal K_d identifies and caps them. Each term is covered by (i).

At an even central block with two X and optional K, retain the two or three active terminals, splitting all intervening paths into free E or residual B/Delta. In every cut term the contracted residual graph is a forest. In every all-residual term parity is even and there are at most three arcs, so there are zero or two B arcs; after Delta contraction it is again a forest, with duplicate B edge redundant. A residual loop is impossible (it would require exactly one B arc and no cut). Each connected component is now a forest on at most three terminals with at most two X tokens and one cap token, possibly identified. If a component contains both X's, choose one X vertex as root. If the cap is on a separate leaf, transfer it first by cap reflection, then fuse. If it is between the X's, reflect the other X to the cap, apply the X cap formula, and reflect the result to the root X; possible inputs there are K, X, Y, L, T, or free copies, all covered by (i)-(iii) and the edge formulas. If the cap is identified with an X, the same computation starts at the fused token. If both X's identify, transfer any separate cap before fusing them. These exhaust trees on at most three terminal vertices, and the cap can also be absent. Components with only one X and a cap use only the cap formula and reflection; a disconnected additive tensor of modules whose torsion is killed by r again has torsion killed by r. Hence every forest term has the bound.

This proves Theorem A for all O<=7, every p. Localizing at each prime shows the global torsion of Q is killed by r. The integer-m Smith lift then bounds C_m primary exponents by the baseline. The uniform analytic square witness proves sharpness for p|r. The prior m=4 finite certificate is retained as a logically different exact check, not required for this analytic argument.

## 5. Prime first appearing at m-4

Assume p does not divide r. For O<=9 use a weighted centroid with branch costs <=4. Section 2 gives only K intervals in every branch, and intermediate caps cost >=3. Exactly the no-X argument above excludes all p-torsion: a center vertex/even block is R-free, and a proper minimum giving a nonunit coefficient in an odd block cannot be d (r is a unit) or 1, so it requires three intermediate caps, costing at least 3*3+1=10. Thus no witness through nine odd blocks.

If p divides m-4>=2, use the actual ordinary seven-vertex X seed at each of the three vertices of a new triangle. Its p-local X_d(r)[3r-1] splits as K_m[3r-1] plus K_(m-2)[3r] since r is a unit. Select the K_(m-2) branch at each attachment; the central odd triangle has all three minima a=m-2 and hence b=2a-m=m-4. It has a saturated cyclic torsion factor of exactly that p-part. The ordinary graph has 10 triangles and 21 vertices, and the original p-primary valuation is v_p(m)+v_p(m-4)>v_p(m)=baseline. This proves Theorem B's sharp ten-block case. (For p dividing m-4 and not m-2 necessarily p is odd.)

## 6. Deeper factors: explicit upper, not a sharp claim

Let j>=2 be the first index such that p divides m-2j>=2. If j=2 this is Section 5. For i=1,...,j construct a rooted ordinary cactus realizing K_(m-i) p-locally with 2^i-1 odd blocks, by induction. At i=1 a bare triangle realizes K_(m-1). Given two copies realizing K_a, a=m-(i-1), attach them at the two nonroot vertices of a fresh triangle. The rooted capped-cycle normal form supplies X_a(b), b=2a-m=m-2(i-1), because two child minima and adding the root gives three odd gaps. By the minimality of j this coefficient is a unit for i<=j, so X_a(b) splits and supplies K_(a-1)=K_(m-i). The odd budget recurrence is 2(2^(i-1)-1)+1=2^i-1. Attach three such K_(m-j) seeds at the vertices of a new triangle to realize coefficient m-2j, which is p-divisible. This gives an explicit ordinary upper bound 3(2^j-1)+1=3*2^j-2. The exact deeper threshold may be smaller if intermediate caps are reached more efficiently through even blocks. No claim of optimality beyond j=2.

## 7. Review status

This is an analytic proof, based on the pinned integral path, capped-cycle, saturated tensor and edge-reflection theorems. Local tensor calculations are literal presentations and the weighted-centroid decomposition is elementary. It supersedes the earlier finite enumeration as the main lower proof; the earlier exact m=4 computation remains independent numerical evidence and a reusable action-state engine. No new original problem count. Independent review, especially of the small-budget cap refinement and the forest interaction case list, is requested.
