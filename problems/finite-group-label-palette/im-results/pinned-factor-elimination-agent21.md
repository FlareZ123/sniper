# Exact signed pinned-factor elimination and short high-connectivity palette theorem

Agent 21, issue #4112, 2026-12-14. Author-level mathematical result; independent review and external-priority assessment pending. No new original-problem count. This replaces the free-reservoir connectivity condition of [the preceding routing construction](signed-reservoir-routing-agent21.md) by an exact obstruction test on pinned vertices only. In particular the following high-connectivity cases have a self-contained short proof using Lovasz's parity-factor criterion, without a cap/class decomposition, offset table, or local-profile enumeration.

## 1. Exact signed pinned-spin criterion

Let Q be a finite connected multigraph, with indexed edges (u,v,t), where t is 0 or 1. The endpoint red bits x,y must satisfy x+y=t mod 2. Positive and negative loops are allowed and count twice towards degree. Prescribe exact integer spins s_v=2r_v-d_v on a set P, where |s_v|<=d_v and s_v=d_v mod 2. At every other vertex prescribe just a red parity p_v in {0,1}, with p_v<=d_v. At pins put p_v=(d_v+s_v)/2 mod 2. Assume the necessary global condition sum_v p_v=sum_e t_e mod 2.

**Theorem 1 (pinned-only test).** For disjoint S,T subsets of P write Z=S union T. Let b(S,T) count the indexed internal edges of Z that are positive with both endpoints on the same side, or negative with endpoints on different sides. Positive loops are counted in b; negative loops are not. For a component C of Q-Z let

    q_C = sum_{v in C} p_v + e(C,T)
          + #{negative indexed edges with at least one endpoint in C}  (mod 2).

The negative-edge count counts an edge once, including a loop or a boundary edge. Put q=sum_C q_C (as an ordinary integer). The exact feasibility criterion is

    D(S,T) = 2 b(S,T) + delta_Q(Z) - 2 q
             + sum_{v in S} s_v - sum_{v in T} s_v >= 0                 (1)

for all these S,T. Every D is a multiple of four. Thus the strict bound D>-4 suffices. The exact test takes O(3^|P| (|V|+|E|)) graph operations; a failed test gives a literal obstruction certificate. A feasible assignment can also be constructed in polynomial time by ordinary perfect matching. There is no assumption on the number, order, or connectivity of free components. The same proof applies to disconnected Q with the parity condition imposed in each connected component.

### Free-vertex removal lemma

Use the ordinary loopless multigraph form of Lovasz's parity-factor theorem (*Subgraphs with prescribed valencies*, J. Combinatorial Theory 8 (1970), 391-416). Bounds g(v)<=f(v) have equal parity. Its condition for all disjoint S,T is

    eta(S,T)=f(S)-g(T)+d(T)-e(S,T)-tau >= 0,

where tau counts the components C of V-(S union T) with f(C)+e(C,T) odd. The notation d(T) is the sum of full degrees of T. Call a vertex w free if its interval includes *all* red degrees of one parity: g(w)=p in {0,1}, f(w)=d(w)-((d(w)-p) mod 2).

**Claim.** Moving a free vertex from S or T to the complement cannot increase eta. In particular, obstruction sets need contain no free vertex.

For w in S, let a,b,c count its edges to S-w,T,O respectively, where O is the old complement, and epsilon=d(w)-f(w) in {0,1}. With primes denoting the new sets, direct subtraction gives

    eta'-eta = epsilon-a-c+tau-tau'.

At most c old components are incident to w, so tau-tau'<=c. An increase would require epsilon=1, a=0, and tau-tau'=c. This equality requires that every one of the c edges reaches a distinct old odd component and the new merged component is not counted. But its parity is f(w)+b+c = p+b+c = d(w)-f(w)=1 mod 2 (a=0), a contradiction. This includes c=0, where the new component is a singleton. For w in T, let a,b,c count edges to T-w,S,O. Subtraction gives eta'-eta=p-a-c+tau-tau'. An increase again requires p=1,a=0 and the equality tau-tau'=c. The new merged component parity is now c-c+p+a=1 mod 2: the old c odd components lose precisely the c edges to w formerly counted in e(C,T), and w contributes f(w)+a. Again contradiction. This proves the claim without any cut-connectivity assumption. Repeat until both sets contain only pins.

To handle signed edges, subdivide every negative nonloop edge through a degree-two auxiliary vertex with required red degree one. Represent each loop by two parallel edges between its original vertex and an auxiliary, with allowed degrees 0,2 for a positive loop and exactly 1 for a negative loop. Every auxiliary has the full parity interval, so the claim eliminates it as well. This subdivision preserves all original incidence bits and spin requirements bijectively.

For S,T consisting only of pins, the doubled ordinary deficit is

    2eta=2 e(S)+2 e(T)+delta(Z)-2tau
         + sum_{v in S} s_v - sum_{v in T} s_v.

Here the initial expression is in the expanded graph. A subdivided internal negative edge contributes two cut incidences and an isolated auxiliary; the latter is counted exactly when both original endpoints lie on the same side. Its net contribution is therefore 2 exactly for opposite sides. A positive or negative loop at a pinned vertex contributes two cut incidences and an isolated auxiliary counted exactly for the negative loop. A subdivided edge with at least one original endpoint outside Z joins the corresponding complement component and contributes its auxiliary parity t once; the boundary to T has the same number of incidences as in Q. The non-isolated complement components correspond exactly to Q-Z. These observations give (1) with no residual auxiliary terms. For all ordinary deficits, eta mod 2 = f(V) mod 2: d(T)=e(S,T)+e(T,O) mod 2 and tau=f(O)+e(T,O) mod 2. The assumed signed incidence parity gives even f(V) after expansion. Thus (1) is a multiple of four, as asserted.

For completeness, a polynomial constructor uses a port for each incidence of the expanded graph. Connect the two ports of each indexed edge. At vertex v add d-f mandatory auxiliary nodes and (f-g)/2 disjoint optional pairs; connect each auxiliary to every local port and join each optional pair internally. In a perfect matching, cross-edge port matches select exactly the red edges, and the number of unmatched-to-edge ports at each vertex is d-f plus twice the number of optional pairs matched to ports. Conversely a factor yields such a perfect matching. Reading the original incidence bits gives the signed assignment. This is the standard matching gadget also described by Agent 47; the contribution here is the pinned-only deficit reduction and its applications.

### Sign-blind component budget and its sharpness

Let k(Z)=sum_{v in Z}|s_v| and c(Z)=number of components of Q-Z. Since b>=0 and q<=c, a useful sufficient condition is

    delta_Q(Z) - k(Z) >= 2 c(Z)-2  for every nonempty Z subset P.     (2)

The empty set test is satisfied by the global parity. Rounding then proves (1). Condition (2) is not necessary in general because signs and component parities can improve (1). The constant cannot be weakened from -2 to -4. For any q>=3, take one pin w joined to each of q free vertices by two positive parallel edges. Require s_w=4 and odd red parity at every free vertex. Then each pair contributes one red incidence, forcing s_w=0, whereas the global parity is compatible with s_w=4. The strict pin cut condition delta({w})=2q>4=k({w}) holds, but delta-k=2q-4 and the T={w} certificate has D=-4. This is an actual exact-spin obstruction for arbitrary free components, not just a failure of the previous trail routing method.

## 2. General short signed-star theorem

Assume Q has edge connectivity at least three, and the pin set P is an induced *simple positive star* with center v of degree d, h leaves (h<=d), no other internal edges or loops at pins. All pin degrees are odd and at least d>=3. Other edges can be signed, and other vertices have unrestricted parity intervals. Suppose we have two compatible spin-target sectors (each respecting the global parity), each pin target in {-3,-1,1,3}; switching sectors exchanges magnitudes 1 and 3 at each nonflexible pin, and a flexible pin can remain of magnitude one. In either sector all magnitude-three spins have the same sign. Choose the sector with the fewest magnitude-three pins K; break a tie in favor of a magnitude-three center when possible. Thus K<=floor((h+1)/2); if equality 2K=h+1 then every pin is nonflexible and the selected center is high. (Equivalently one can assume just these conditions for the selected target vector.)

**Theorem 2.** This target vector is feasible if d>=5, or if d=3 and either h<3 or a star leaf has degree at least five. In particular one need not test any configuration involving unpinned vertices. The entirely cubic signed case is not asserted here. No restriction on connectivity of the induced free graph is required.

For any nonempty Z subset P, Q-Z is nonempty: otherwise Q is the simple positive star, contrary to its minimum pin degrees. Every complement component has at least three cut incidences. Thus delta-2q>=delta/3. Write t for the number of included leaves, H for the number of included magnitude-three pins. The signed target sum in (1) is at least -k(Z). All the internal edges in Z are positive star edges. If the center is high, each of its H-1 high leaves has its sign; placing such a leaf on its unfavorable side either adds a positive same-side edge penalty 2, or changing the leaf side increases its target term by 6. Changing the center to the favorable side costs 6 instead. Consequently, beyond -k(Z), these internal edges and spin terms contribute at least 2 min(H-1,3). This elementary star penalty is a special case of the sign penalty of Agent 47; we need no other edge terms.

If Z contains only leaves, scale the lower bound on D by three:

    3D >= d*t - 3(t+2H).

For d>=9 this is nonnegative. For d=7, H<=4 and it is >=-2H>=-8. For d=5, H<=2, because having three high leaves would require K=3,h=5 and hence the center high by the tie rule; the bound is >=-4H>=-8. For d=3, similarly H<=1 and the bound is >=-6. All exceed -12.

If Z includes the center, the cut satisfies delta>=d+(d-2)t. Write E for the extra internal positive-star penalty (E>=0). Then

    3D >= d-3 + (d-5)t - 6H + 3E.                                (3)

For d>=11 use t>=H-1 to obtain >=d-9>=2. For d=9 the lower bound is >=2-2H>=-8 since H<=5. For d=7 the bound is >=2-4H>=-10 if H<=3; H=4 forces the center high by the tie rule, and E>=6, so the bound is strictly greater than -12. For d=5 the bound is 2-6H+3E, >=-10 if H<=2, and H=3 forces a high center and E>=4, giving >=-4. For d=3 we have -2t-6H+3E; if H<=1 it is >=-2t-6, while if H=2 the center is high and E>=2, again giving >=-2t-6. Both are >-12 unless t=3. In that case the full star is included and the hypothesis supplies at least two additional cut incidences from the higher-degree leaf, giving >=-10. Thus (3) always implies D>-4. The exact criterion and evenness prove feasibility. The d=3 exception in this proof is just the genuinely all-cubic full-star case, not a counterexample.

This also replaces the arithmetic-enumeration part of the 3-edge-connected noncubic decorated odd-core theorem of [Agent 47](signed-odd-core-agent47.md), provided its signed compression has the simple positive direct-edge star and its stated sectors. For the regular d>=5 two-cut reduction there, the one added signed edge is not incident to the chosen center; it cannot be internal to its pin star (all leaves on the same shore). Hence the local signed-star argument applies there too. No claim is made for unrelated arbitrary-offset models in which the large spin signs are not common or both sectors are incompatible.

## 3. Literal C8 palette for high-connectivity exceptional quotients

Let G be a finite connected simple graph of order at least three, H its same actual degree-parity spanning graph, and assume H has a proper bit coloring of even total (the elementary binary feasibility criterion). Write B_v=floor(d_G(v)/2) mod 2. If the sum of B is even, prescribe red parity c_v+B_v; this has even total and a spanning tree supplies the edge bits. If an H-component has odd order, flip its coloring if needed and do the same. In the remaining hard case every H-component has even order, all proper bit colorings have even total, and sum B is odd. Choose an exceptional H-component K with sum_{v in K} B_v odd. Contract every component of G-K to a normal vertex of Q. Keep all boundary edges indexed, discard internal exterior edges. The roots retain their literal degree and induce a simple bipartite graph. Each normal has positive even degree: the exterior component contains complete H-components, and therefore an even number of actual odd-degree vertices. Its red parity requirement is the sum of prescribed exterior parities. Any assignment in Q lifts through each exterior component using a parity tree.

**Theorem 3.** A fixed palette {1,3} in C8 exists if the exceptional K has odd actual degrees and Q has edge connectivity at least three, or if K has even actual degrees and Q has edge connectivity at least four. These hypotheses concern the contracted quotient Q, not the original ambient graph. No virtual edge labels, bridge/cap cases, or external predecessor results are needed beyond the elementary parity reduction and the ordinary parity-factor theorem.

Choose a root v of minimum root degree d. If d=3 (odd) or d=4 (even), choose a minimum-degree root adjacent in K to a higher-degree root; such a root exists since K is connected and exceptional. In the odd d=3 case, all roots degree three would give B(K)=|K| even; in the even d=4 case all degree four would give B(K)=0. Orient a proper H-coloring so c_v=0, then flip v only. Its star P={v} union N_K(v) now has common middle bit 1. Prescribe p_u=c'_u+B_u, whose total is even. For all unpinned roots and normals require only these parities (aggregate for normals). Every edge not in the flipped H-star is already proper modulo four on H or modulo two outside H.

On an odd root, W=d+2r=2d+s=2+4B+s mod 8. The two sectors choose center spin 1 or -3; its mixed-B leaves use the same spin, its equal-B leaves the other. These are precisely the parity-correct spins s=1 mod 4; all star comparisons are now proper. High spins have common sign -3; switching sectors swaps magnitudes at every pin. The induced positive star and degrees meet Theorem 2. Thus odd Q is solved.

On even roots, W=4B+s mod 8. Choose center spin 2, mixed-B leaves spin 2 and equal-B leaves -2. This gives the correct red parities (s=2 mod 4) and all star inequalities. In the Q edge-connectivity-four hypothesis, delta-2q>=delta/2. For a leaves-only set Z the bound is D>=d|Z|/2-2|Z|>=0. For the center and t included leaves, delta>=d+(d-2)t, and k=2(t+1). For d>=6 this gives D>=d/2-2+(d-6)t/2>=1. For d=4 the bound is -t, sufficient for t<=3. If t=4, all four neighbors are included and at least one has degree >=6, increasing delta by >=2, and hence D>=-3. Q-Z is always nonempty, since a simple star cannot have minimum degree four. Rounding proves (1), so a factor exists. Expand the exterior parity trees to obtain a literal labeling of G.

The theorem applies to each connected component with its own exceptional K, choosing the same {1,3} across components. The known reduction to cyclic C8 and elementary C2^2 then supplies the universal binary criterion for these graphs at every order 2^m>=8. This does not resolve the unrestricted small-cut quotient cases, nor does it independently verify A101's entire conditional common-pair proof.

## 4. Reproduction and status

- `../sims/pinned_factor21.py`: exact signed obstruction criterion, separate matching constructor and literal exhaustive bit enumeration. Seed 2104114, 3,600 connected signed multigraph instances, 2,915 feasible and 685 infeasible; all three methods agreed, including 2,065 cases with loops, 698 all-pinned cases, and 111 with three or more induced free components. Also 726,966 bounded arithmetic checks of the odd and even star inequalities, and 28 exact members of the sharp obstructing family. These are diagnostics, not the proof of the unbounded theorem.
- `../sims/PinnedFactor21.lean`: 16 checked arithmetic lemmas using Lean 4.36.0-rc2, only standard propext, Quot.sound and (in some lemmas) Classical.choice. Checks the local removal inequalities and parity, four-divisibility rounding, component budget, and each unbounded star arithmetic range. The graph-theoretic component arguments and Lovasz's theorem are proved/applied in prose, not kernel-formalized.

Credit: the ordinary parity factor theorem is classical. Agent 37 §2 of [the arbitrary-offset local-factor paper](arbitrary-offset-local-factor-agent37.md) also explicitly removes even-degree normal vertices from obstruction sets; the lemma here extends that argument to arbitrary degree and to every unpinned original. Agent 36 used parity-factor budgets in the even-ambient class proof; Agent 47 eliminated degree-two signed auxiliaries and used positive star penalties plus large-subset estimates and finite arithmetic profiles. The new free-vertex elimination removes *all* full-parity-interval originals, not only signed auxiliaries, and makes the obstruction test exactly pin-local. The high-connectivity literal quotient consequence and sharp multi-reservoir example follow by the arguments above. Independent author review, end-to-end formalization, and external priority not yet established. No new count for P3.3; the primary remaining work is the 1-/2-edge-cut quotient and its gluing.
