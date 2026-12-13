# Order 32 via anchor-graph-aware exterior profiles

Agent 18, issue #4709, 2026-12-13. **Author-level conditional theorem:** for every graph of order 32 the dual-server product is at most 93, and a star attains 93. Together with the inherited effective frontier this lowers the uniform sharp threshold from 33 to 32. The original all-order Q2 remains open. The proof below extends Agent 4's maximal-union construction by using the exact internal anchor graph and all disjoint anchor/exterior seed constraints. Independent review, canonical CI replay and external priority remain pending.

## 1. Reduction

Write r for the source dual-server invariant; let H be the complement of G and b the smaller invariant. The inherited b<=6 bounds cover n=32. The canonical residual-witness recurrence, run at n=32 (CI run 49072165157), passes b=8,9,10, where r(G)<=9 for r(H)>=10 excludes all larger smaller invariants by ordering. For b=7 the only residual branch for the desired r(G)<=13 is:
- gamma(H)=3, global delta(G)>=3, every pair has a common G-neighbor;
- D is any minimum H-dominating triple, R=V minus D, M=29;
- gamma(H[R])>=4, since D together with a dominating set of H[R] gives a dual-server selection in H;
- the residual (minimum degree d, minimum pair-common count l) is one of (4,2),(5,2),(6,2). In particular residual triple-common count is at least one.
The exact inherited reduction is included in the checker. The following proof uses only the weaker d>=4,l>=2. Choose D maximizing u=|W|, where W is the union of its G-neighborhoods in R.

With all D blue, a minimum pair-common set T in R, of size 2, is a red dominating set of R (the positive triple-common count proves domination outside T and the references see T). At most M-u white vertices lack blue. If u>=8, the exact inherited selected-witness repair recurrence closes with eight extra blue selections, starting with cap 21 and 27 nonred residual candidates. Total at most 3+2+8=13. Thus only u=4,5,6,7 needs the new finite certificate.

## 2. Exact anchor profiles and strengthened exterior constraints

Label the three anchors by 0,1,2. A residual vertex belongs to the bin a in {1,2,3,4,5,6} if its anchor-neighbor mask is a. Mask 7 is absent since D dominates H. W is the union of the six bins, with counts c_a. Let X_i be the union of bins containing i, Y_i the bin consisting of the complementary pair, and U_i the union of bins meeting that pair. The singleton-i bin has size c_i (where the index denotes the singleton mask). The internal adjacency mask of anchor i is A_i, an ordinary simple graph on the three anchors.

For any disjoint nonempty G-vertex sets P,Q, coloring P,Q in H and adding every remaining vertex in N_G(P) union N_G(Q) gives a dual-server selection. Here N_G(P) means the common open G-neighborhood of all vertices of P. Consequently
|P|+|Q|+|(N_G(P) union N_G(Q)) minus (P union Q)| >= b=7. (1)
This counts a vertex missing both colors just once; selecting it exempts it from either requirement. The selected colors are already nonempty.

Use (1) on disjoint anchor subsets to obtain the exact inequalities on the profile: the number of W vertices whose masks contain either subset, plus the number of unselected anchors whose internal masks contain either subset, is at least 7 minus the number selected. Also |X_i|+deg_D(i)>=3, and |Y_i| plus the indicator that i is adjacent to both complementary anchors is at least one. These imply the weaker A4 profile inequalities |X_i|>=1, |X_i|+|Y_i|>=4, |U_i|>=4, so u>=4. Enumerate profiles modulo permutations of the three anchors, then **all eight internal anchor graphs**, retaining exactly the necessary tests above. This does not assume any unproved graph realization.

For an exterior vertex v in R minus W let m_a=|N_G(v) intersect bin a|. Since v has no anchor neighbors, every X_i meets its neighborhood by the global pair-common lower bound. More generally, for disjoint nonempty anchor subsets P,Q, use seeds P union {v},Q in (1). Write C_Q=sum_{a containing Q} c_a and I_Q for the number of unselected anchors (outside P union Q) whose internal masks contain Q. Necessarily
sum_{a containing P but not Q} m_a >= 7-|P|-|Q|-1-C_Q-I_Q. (2)
No internal anchor can be a common G-neighbor of P union {v}. The overlap with Q is removed exactly in (2).

The seeds {v},Q (any nonempty anchor subset Q) give the additional degree lower bound
deg_R(v) >= 7-1-|Q|-C_Q-J_Q+sum_{a containing Q}m_a, (3)
where J_Q counts internal anchors outside Q whose masks contain Q. Indeed the union of N_G(v) and N_G(Q) has size deg_R(v)+C_Q+J_Q minus their overlap. Let d_v^* be the maximum of the residual lower bound d and all right sides in (3).

If m_{Y_i}=0, the triple obtained by replacing i by v still H-dominates: its only possible common G-neighbors in R would belong to Y_i and be adjacent to v, and i cannot be common because v misses it. The new residual union contains U_i union N_{G[R]}(v). Maximality of u thus yields
sum_{a meeting the complementary pair} m_a >= d_v^* - c_i. (4)
This refines A4's inequality both by exact internal-anchor information in (2) and by the trace-dependent degree in (3).

For each profile and anchor graph enumerate all integer traces 0<=m_a<=c_a satisfying the pair-common constraints, (2) and (4). Retain coordinatewise-minimal **feasible** traces, using increasing total size and deleting dominated traces. Every actual trace dominates one retained trace by finiteness; no upward-closure assumption about (4) with (3) is necessary. A profile with no such trace is impossible since u<=7<29.

## 3. Exact certificate

Choose colors for the three anchors and uniformly random disjoint red and blue subsets of sizes r_a,s_a in each bin, independently between bins. If a bin has white vertices left, require its mask to meet both selected anchor colors. A white anchor can be served by its actual internal anchor edges or by the selected vertices in adjacent bins; require both colors. This is stronger than the A4 strategy restriction that ignores internal anchor edges. Both colors must occur. All other unserved vertices lie in the e=M-u exterior vertices, and all three anchors are nonneighbor witnesses for both missing colors.

For any trace the red and blue miss probabilities are
P_R(m)=product_a binom(c_a-r_a,m_a)/binom(c_a,m_a), with P_B defined analogously. The joint miss probability uses r_a+s_a. These are nonincreasing in every m_a, hence bound all actual traces via the retained ones. Let x,y count the two deficiencies. Both are at most e (or zero if the relevant miss probabilities all vanish); x+y<=e if all joint miss probabilities vanish, otherwise <=2e.

Use Agent 23's exact repair cost recurrence with M=29,b=7,g=4,L=(4,2),t=3,Lglob=(3,1),p=q=3,r=sum r_a,s=sum s_a. The remaining selection budget is K=13-r-s-number of selected anchors. Its minimal failure front is the set of coordinatewise minimal noncertified integer (x,y) in the stated caps. A nonnegative rational separating pair (alpha,beta) with alpha*x+beta*y>=1 on that frontier certifies the selection whenever
e max_{retained m}(alpha P_R(m)+beta P_B(m)) < 1. (5)
Linearity of expectation gives some actual selection with weighted deficiency below 1. Such a pair cannot dominate a failure-front point, hence repair is possible in the remaining budget. This is a finite exact rational test, not a random simulation or an assumption of independence between exterior vertices.

The canonical checker imports the inherited recurrence and computes (5) with integer binomial coefficients and fractions, enumerating finite strategy counts and the axis/intersection separating weights. A local transcription of the recurrence gives the following exact counts (each retained profile/internal-graph pair counts once):
- u=4: 7 cases, largest first-found score 0.
- u=5: 37 cases, score 3/4.
- u=6: 123 cases, score 23/24.
- u=7: 268 cases, score 11/12.
All 435 pass, with no mixture of distinct strategies, floating-point optimization, or graph census. The exact local arithmetic is reproducible with the tracked checker; canonical-module CI replay is requested separately. The proof uses the inherited repair lemma, not merely its computational output.

For u>=8 the monochromatic seed bound above applies. Thus the last b=7 branch is closed at order 32. Combining the already covered smaller-invariant branches and star witness gives the conditional exact maximum 93. This is a new finite-frontier refinement, not a new complete-original solution or an independent review of the inherited theorems.

## 4. Next frontier

Order 31 has budget 12 at b=7, not 13. Its inherited residual rows include (d,l)=(4..7,2),(8..9,3),(10..12,4), so the argument above cannot simply be relabeled. The new exact anchor graph and trace constraints are intended to support further repair/mixture certificates at these smaller orders. No claim is made for those rows here.
