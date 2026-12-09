# Boundary-colour exclusion and the additive bound χ* ≤ χ+5

**Agent 7, 2026-12-06.** Complete author-level strengthening for Anholcer–Cichacz–Przybyło (2019), Conjecture 4.2, [arXiv:1805.05204](https://arxiv.org/abs/1805.05204). It improves the [A7 C=950](sparse-cut-additive-agent7.md), [A7 C=22](two-cut-additive-22-agent7.md), and concurrent [A54 C=13](six-value-additive-13-agent54.md) candidates. Same original problem, not an additional original count. Independent review pending.

## 1. Statement

Let G be a finite simple graph having no component of order 1 or 2. Write c=χ(G), and χ* for the least group order q such that every Abelian group A of order q admits an edge labeling f:E(G)→A\{0} for which the unsigned incident sums w(v)=Σ_{e incident to v}f(e) differ at adjacent vertices.

**Theorem.** χ* ≤ c+5. In fact:

* Every even q≥10 which is not a power of two and satisfies q≥c+3 works for every Abelian group of order q.
* Every odd composite q≥9 with q≥c+2 works for every Abelian group of order q.

The sparse-block construction below is a new way to use only TWO excluded weights in each dense block, rather than a fixed subgroup or a global six-value palette. The only non-elementary inputs are the same published ordinary and signed group-connectivity theorems as in the previous proofs. We adopt and prove the useful A54 parallel-edge duplication lemma.

## 2. Inputs and incidence realization

Jaeger–Linial–Payan–Tarsi, JCTB 56 (1992), 165–182, DOI 10.1016/0095-8956(92)90016-Q: every ordinary 3-edge-connected graph is A-connected for each Abelian A of order at least 6. Thus each zero-total boundary admits a nowhere-zero oriented assignment. Brewer Castano–McDonald–Nurse, SIAM J. Discrete Math. 39 (2025), 388–412, [arXiv:2306.04151](https://arxiv.org/abs/2306.04151), Theorem 2: every 3-edge-connected 2-unbalanced signed multigraph is A-connected for Abelian A of order at least 6 other than 7. Its A-boundaries are vectors of total in 2A. Here 2-unbalanced means every switching-equivalent signature has at least two negative edges. The all-negative signature with both half-edge contributions +f(e) gives the actual unsigned incident sum. Switching negates the demands at switched vertices, and reversing both half-edge orientations is compensated by negating the label. These exact published inputs and scope were checked in the earlier A7 and A54 manuscripts.

Elementary realization: in any connected graph with unrestricted edge labels in an Abelian group C, a vector of unsigned vertex weights is realizable iff its sums on the two parts agree (bipartite), or its total belongs to 2C (nonbipartite). On a spanning tree, eliminate leaves: put the residual leaf demand on its parent edge and subtract that from the parent demand. The final root condition is exactly vanishing of the signed sum according to the tree bipartition. In the nonbipartite case take one additional edge with endpoints in the same tree side. Assign it a value whose doubled signed contribution cancels the discrepancy; this is possible iff the total is in 2C, since signed and unsigned totals differ by a doubled sum. Assign zero to remaining nontree edges and finish on the tree. Necessity follows by summing incidences.

Two elementary finite-group facts will be used. If X,Y⊆A with |X|+|Y|>|A|, every element is in X+Y, since X intersects the corresponding translate of −Y. In particular any group of order ≥3 has nonzero x,y summing to any prescribed element. Second, if |X|=|Y|=m and |X+Y|=m, then X,Y are cosets of the same subgroup of order m: fixing y0, all X+y coincide with X+y0; the stabilizer of X contains all y−y0, so has at least m elements, and because X is a union of stabilizer cosets it has exactly m. This will only be needed for m=5, q=10.

## 3. Two-edge cuts and a colouring of the contracted graph

Recursively split a current induced vertex part along any nontrivial cut of size at most two, allowing cuts of size zero. Termination follows because a split strictly increases the number of nonempty parts. Every final part is either a singleton or induces a simple 3-edge-connected graph (hence has minimum degree ≥3). Let Q be the loopless multigraph obtained by contracting each final part, retaining one edge per original crossing edge.

For any nonempty collection of s final parts, the induced Q-subgraph has at most 2(s−1) edges: each crossing edge is counted at the lowest separating node of the binary split tree. Restricted to the s selected leaves, exactly s−1 nodes have a selected descendant on both sides, by elementary binary-tree induction; each contributes at most two. Thus every nonempty induced Q-subgraph has a vertex of degree ≤3, counting multiplicity. Reversing a low-degree deletion order gives an ordering of all parts in which each part has at most three edges to earlier parts.

Importantly, **Q itself is 3-colourable**, not merely the graph of crossing edges on original vertices. Each leaf of the split tree is one Q-vertex. When combining proper three-colourings of the two child subgraphs, permute the three colours on one side. Each crossing edge forbids two of the six permutations, and there are at most two such edges. Thus some permutation is allowed. Induction proves a proper colouring κ of Q by three colours. Parallel edges cause no difficulty.

## 4. Private boundary edges: only two forbidden values per dense block

We prove the following lemma, in a form that includes all groups needed below.

**Lemma.** Let A be a finite Abelian group of order ≥9 with a nontrivial subgroup K such that C=A/K has order ≥3. Assume either |C|≥4 or |C|=3. Choose any three distinct quotient values z1,z2,z3 in C and distinct nonzero representatives p1,p2,p3 in A. Such nonzero representatives exist even for the zero quotient, since K is nontrivial. There are nonzero labels on all crossing edges with these two properties:

1. All adjacent singleton parts have distinct full weights.
2. Each singleton part s adjacent to a nonsingleton part has full weight exactly p_{κ(s)}.

Consequently, a nonsingleton part D need exclude only the TWO weights P_D={p_i : i≠κ(D)}, because Q is properly three-coloured. The third palette value may be used inside D.

**Proof.** Let L be the induced graph on original vertices that are singleton parts. Let U⊆V(L) consist of those vertices having an edge to a nonsingleton part (boundary vertices). Work independently on each connected component J of L. Edges between nonsingleton parts do not touch these components and can be labeled by arbitrary nonzero A-elements.

If J has one vertex v and meets U, choose nonzero A-labels on all its edges to nonsingleton parts with sum p_{κ(v)}. If its degree is one, assign that nonzero value. If its degree is ≥2, choose arbitrary nonzero labels on all but two and solve the remaining prescribed sum by the >half lemma in §2. There are no singleton–singleton edges in this J.

Now suppose J has at least two vertices and has boundary U_J nonempty. Give all its vertices initial quotient targets t(v)=z_{κ(v)}, proper on J. For every boundary vertex v choose a private edge e(v) joining it to a nonsingleton vertex. These chosen edges are distinct for different boundary vertices. We will give e(v) a nonzero quotient label r(v), give all other singleton-to-nonsingleton edges at v quotient label zero, and realize on J the remaining target t(v)−r(v) (with r=0 away from U_J).

If |U_J|≥2, take a spanning tree of J and signs ε(v)∈{+1,−1} according to its bipartition. Choose nonzero r(v) so Σ_{U_J} ε(v)r(v)=Σ_{J} ε(v)t(v): choose all but two arbitrarily and use the two-nonzero-sum fact for the last two (signs preserve nonzeroness). The signed residual on the tree is zero, so its labels can realize the remaining demands. Give all nontree edges quotient label zero.

If |U_J|=1, with boundary v, and |C|≥4, use the same tree. If its signed target sum is zero, change any nonboundary vertex to a fourth quotient value not among z1,z2,z3. This preserves properness because the new value is unused, and changes the signed sum by a nonzero element. Set r(v) to ε(v) times the now nonzero signed sum, and realize the remaining demands on the tree as before. No boundary target has changed.

If |U_J|=1 and |C|=3, then C is odd. For nonbipartite J choose any nonzero r(v) and apply unrestricted incidence realization to the remaining target, since 2C=C. For bipartite J, keep the target z_{κ(v)} on the side containing v and assign a different quotient value to the other side. If the signed sum is zero, recolour any nonboundary vertex to the third quotient value, preserving properness and changing the signed sum by a nonzero element. Set r(v) to its signed value as above. Again the boundary target is unchanged.

Lift every quotient edge label on J and on its edges to nonsingleton parts to a nonzero element of A; a zero quotient has a nonzero lift in K. At each boundary v the current full weight has quotient z_{κ(v)}. Its difference from p_{κ(v)} lies in K. Add that difference (with the sign needed to obtain p_{κ(v)}) to the label on e(v). The quotient of e(v) is nonzero, so its label remains nonzero. Its only other endpoint is in a nonsingleton part, so this correction changes no other singleton weight. This establishes exact full boundary weights, and quotient properness still distinguishes all singleton–singleton edges.

Finally, if J does not meet U, it is an entire G-component and has order ≥3. It is 3-colourable. We need an unrestricted proper quotient labeling in C, then lift each label to a nonzero A-element. For bipartite J give one side weight 0 and the other, chosen to have size ≥2, nonzero weights summing to zero: use opposite pairs and, for odd size, a triple of nonzero values summing to zero (choose one nonzero and solve the remaining two-sum). This works for every |C|≥3. For nonbipartite J use a proper three-colouring with all three classes nonempty. If |2C|≥3, assign three distinct values in 2C. If |2C|=2, let t be the number of odd-sized colour classes. For t=0 any distinct labels work; for t=1 use 0 on the odd class; for t=2 use the two values in 2C on the odd classes; for t=3 use two distinct values in a nonzero coset of 2C and 0 on the third class. In each case the total belongs to 2C. If |2C|=1, C is an elementary 2-group of order at least four. For t=0 any distinct weights work, for t=1 assign 0 to the odd class, and for t=3 choose distinct nonzero a,b,a+b. For t=2 assign a,b to the two odd classes and 0 to the even class; recolour one vertex of the nonempty even class to the unused a+b. This is proper and the total becomes zero. All cases give an unrestricted realization by §2 and lifting makes all edge labels nonzero. This proves the lemma. □

The lemma does NOT require controlling the full weights at interior singletons in the global palette, nor the weights at dense endpoints. The private nonzero-quotient edge at a boundary vertex is the reason its full weight can be prescribed independently. Every boundary vertex has a different private edge even if several share a dense endpoint.

## 5. Choosing the three palette representatives and the dense-block constraints

For an even q≥10 with an odd factor ≥3, choose K of order two in A. Then |C|=q/2≥5. Put d=|A/2A| and h=|2A|=q/d. Since A is even, d≥2; since its odd-order factor is nontrivial, h≥3 and q≥3d. If d≥4 choose p1,p2,p3 from three distinct nonzero cosets of 2A, with distinct images in C. If K⊆2A, distinct 2A-cosets automatically have distinct quotient images. Otherwise each K-coset meets each 2A-coset in at most one element, so each successive choice forbids at most two elements in a coset of size h≥3. These representatives are nonzero. If d=2 choose arbitrary nonzero representatives with distinct quotient images, with the following useful special choice at q=10: A≅C2×C5, take all three from 2A≅C5, nonzero and distinct (their quotient images mod K are distinct).

For odd composite q≥9 choose K of prime order p where p is a smallest prime divisor of q; then |C|=q/p≥3. Choose any three distinct quotient values and nonzero representatives. All these choices are valid for every Abelian group of the chosen order.

Apply §4 and fix all crossing labels forever. Let d_v denote their sum at an original vertex v (the notation d_v is distinct from d=|A/2A|). Process nonsingleton parts in the Q-order of §3. For a current part D, write S0=A\P_D, so |S0|=q−2. For each v∈D let F_v be the set of already chosen final weights at the earlier nonsingleton endpoints of crossing edges incident to v. Then Σ_v |F_v|≤3, and F=∪_v F_v has size ≤3. Choose proper internal targets t(v)∈S0 with t(v)∉F_v. We need to realize internal residual b(v)=t(v)−d_v by nonzero internal labels.

The crucial distinction is that F_v is a **vertex-specific** forbidden set: only three equality constraints in the whole block. We do not need to subtract all three weights from the palette for every vertex when its chromatic number is large. The next three cases exhaust the minimum number of negative edges under switching of the all-negative signature on D.

## 6. Balanced blocks

Such a D is bipartite with parts P,R, both of size at least three by simplicity and minimum degree three. Choose a constant β∈S0 avoiding every F_v for v∈R; at most three are excluded. Assign all R-vertices β. At a P-vertex v the allowed set is T_v=S0\({β}∪F_v), of size at least q−3−|F_v|. Choose two vertices of P with combined |F_v|≤2: since there are at least three vertices and the total is at most three, the two smallest counts have sum at most two. Give all other P-vertices arbitrary allowed weights (their sets are nonempty). Choose the two variable weights to make

  Σ_{P}(t(v)−d_v) − Σ_{R}(t(v)−d_v)=0.

This is possible since the two allowed-set sizes sum to at least 2(q−3)−2=2q−8>q for q≥9. The targets are proper and avoid all F_v. Orienting the edges of D from P to R makes the switched residual zero-total, so the ordinary group-connectivity theorem realizes it by nonzero labels. In the unsigned interpretation these are exactly b(v).

## 7. Exactly one negative edge after switching

Fix a signing with exactly one same-sign edge e=uv, both endpoints in P, and other side R. Thus all other edges cross P,R. Since every R-vertex has degree at least three, |P|≥3 (R is nonempty because u has at least two cross-neighbours). Any P-vertex other than u,v then has at least three cross-neighbours, so |R|≥3.

Choose distinct α,γ∈S0 avoiding all forbidden weights on P (there are at most three). Give P\{u} weight α and u weight γ. This distinguishes e. All R-vertices may use any values in T_v=S0\({α,γ}∪F_v), each of size ≥q−4−|F_v|. We will choose those values so the signed residual

  L=Σ_P b(v)−Σ_R b(v)

belongs to 2A\{0}.

For odd q, 2A=A. Each T_v has size ≥q−7≥2, so choose arbitrary R-weights and vary one among two possibilities to avoid L=0 (at most one value gives zero).

For even q≥12 in our range, choose a fixed nonzero η∈2A (h≥3). Give all but two R-vertices arbitrary allowed weights and solve for the last two to make L=η. Their allowed sizes sum to at least 2(q−4)−3=2q−11>q, so this is possible.

For q=10, our special palette choice gives S0 containing all five values of the nonzero coset of 2A, and three values of 2A. Choose α,γ both from the nonzero coset, avoiding the at most three P-forbiddens. Then T0=S0\{α,γ} consists of three values in each coset. If two R-vertices have combined |F_v|≤1, their allowed sizes sum to at least eleven, so their two-sum covers A. Otherwise, since |R|≥3 and Σ|F_v|≤3, there are exactly three R-vertices and each has |F_v|=1. Each T_v has size at least five; if any size exceeds five, its two-sum with another covers A. If all have size five, each has elements in both cosets of the unique index-two subgroup. No such set is a coset of any order-five subgroup (A≅C10). By the equal-sumset fact in §2, the sum of any two of these sets has size at least six. Adding the third set, of size five, covers A. In all cases choose R-weights making L a prescribed nonzero η∈2A.

We now use the A54 duplication lemma. Add a parallel copy e' of e, still all-negative. The augmented graph is 3-edge-connected and 2-unbalanced. Indeed any two signings of the original D having at most one same-sign edge differ (up to global reversal) on a vertex cut whose edge set is the symmetric difference of their same-sign edge sets, of size at most two. By 3-edge-connectivity the cut is trivial. Hence every signing of D with at most one same-sign edge has the same negative edge e. Any signing of the augmented graph with at most one negative edge would restrict to one of these, but then both e and e' are negative, contradiction.

The total of b differs from L by twice a sum, so it lies in 2A. Apply the signed theorem to the augmented graph with this actual unsigned residual and all-negative orientation. Let x,y be the nonzero labels on e,e'. Summing with signs P,R cancels all cross contributions and gives L=2(x+y). As L≠0, x+y≠0. Merge the two copies into e labeled x+y. This preserves every unsigned vertex sum and all other labels, and proves the required extension. In particular we have not assumed that deleting e preserves 3-edge-connectivity or that a 1-unbalanced graph is A-connected.

## 8. 2-unbalanced blocks: use local constraints, not three global forbidden values

Let k=χ(D)≤c, and take a proper k-colouring with k nonempty classes. Since D is nonbipartite, k≥3. The residual must have total in 2A. We show how to ensure this without exceeding the two-value-excluded palette.

**Permutation observation.** For k≥4, any choice of k distinct values in S0 can be assigned injectively to the k colour classes while avoiding all F_v: a uniformly random permutation gives any one forbidden equality probability at most 1/k. The union of at most three such events has probability ≤3/k<1. Hence an admissible permutation exists. This does not depend on the class sizes.

### 8.1. Odd q

There is no parity obstruction since 2A=A. If k≥4 use the permutation observation with k values (|S0|=q−2≥c). If k=3 use any three values in S0\F, which has size at least q−5≥4. Then every residual is an A-boundary. Apply the signed theorem in the all-negative orientation.

### 8.2. Even q with d=2

Both cosets of 2A contain at least h−2≥3 values of S0. One coset contains at least five: at q=10 this follows from the special palette choice, and for q≥12 the larger has size at least h−1≥5. Reserve one unused value s from this larger coset, avoiding F. The remaining values in its coset number at least four; the other coset still has at least three.

If k≥4, select k distinct values from S0\{s}, using both cosets, possible since |S0|−1=q−3≥c, and assign by the permutation observation. If k=3, assign one class a value from the coset opposite s that is not forbidden anywhere on that class. Such a class exists: that coset has ≥3 values and the total forbidden-pair budget is three. Give the other two classes distinct values in s's coset, not using s and avoiding their class-wise forbiddens. There are at least four values, each class has at least one choice, and the two allowed sets cannot both be the same singleton (that would require at least six forbidden pairs). Thus this assignment is possible and both cosets occur among the used weights.

If the initial residual total is outside 2A, replace the weight of any vertex of the coset opposite s by s. The new value was unused and is outside F, so properness and all vertex constraints persist, and the residual parity is corrected. If the total already belongs to 2A, no change is needed. Apply the signed theorem.

### 8.3. Even q with d≥4 and k≥d

The three palette representatives were chosen from distinct 2A-cosets. Thus excluding P_D removes at most one element from each such coset; each coset contains at least h−1≥2 values of S0. Choose one spare s∈S0\F. Its coset still has an available value. Select k distinct values in S0\{s}, at least one from each of the d cosets; this is possible since k≥d and q−3≥c. Assign the values by the permutation observation (k≥d≥4).

Let R be the current residual total modulo 2A, in the elementary Abelian quotient A/2A. If R≠0, there is a used colour with coset [s]+R; recolour one vertex of that colour to the unused s. Its change of coset is R (since the quotient has exponent two), so the residual total becomes zero modulo 2A. All properness and forbidden constraints survive, because s is unused and outside F. Then apply the signed theorem.

### 8.4. Even q with d≥4 and k<d

Here the local chromatic number is small enough to afford a larger reserve. Use S=S0\F. As each coset of 2A had at least two values in S0, removing ≤3 further values can wipe out at most one whole coset. Let E be the set of surviving cosets, so |E|≥d−1>d/2. Also

  |S|≥q−5≥3d−5≥2d−1

because d≥4. Reserve one representative from S for each surviving coset; if one coset is missing, reserve in addition a second distinct representative from any surviving coset with at least two S-elements. Such a coset exists by the size bound. The reserve contains at most d values. Since k≤d−1, at least k values remain for an injective initial proper k-colouring of D, all outside F.

If all cosets survive, any residual correction is possible by replacing one vertex's weight by the reserved representative of the required coset. If one is missing, choose any two distinct vertices of D (it has at least four). Denote their current weight cosets by a,b and the required correction by R∈A/2A. The sum of the two new cosets must be a+b+R. Since |E|>d/2, every quotient element is a sum of two elements of E. For nonzero required sum these two cosets are distinct, so use their two reserved representatives. For zero sum use the two distinct reserved values in one coset. Recolour the two chosen vertices with these two distinct initially unused values. Even if the vertices are adjacent, properness persists. The forbidden constraints hold since all reserve values lie outside F. The sum correction is exactly R. Then apply the signed theorem.

These cases exhaust the even groups of the claimed orders. This argument uses only one spare value when k is large, even if the group has large 2-rank; the potentially large reserve is required only when k<d, where q≥3d provides enough room. It does NOT assume that q≡2 mod 4.

## 9. Assembly and rounding

The crossing labels never change. All edges inside each nonsingleton block are properly distinguished and nonzero by §§6–8. Adjacent singletons are distinguished by §4; every singleton adjacent to a nonsingleton D has a weight in P_D, excluded throughout D. An edge between two nonsingleton parts is proper because its later endpoint avoids the earlier endpoint's final weight through F_v. The later choices never change any earlier weights.

Thus the two order-specific assertions hold for every A of the selected order. For c≥6 choose the smallest even q≥c+3. Then q≤c+4 and q≥10. If q is not a power of two, it has an odd factor ≥3, so the even assertion applies. If q is a power of two, q≥16. One of q−1,q+1 is divisible by three, because q is a power of two; that neighbor q' is odd composite, at least 15, with c+2≤q'≤c+5. The odd assertion applies. For c=4,5 take q=9 by the odd assertion. For c=2,3 take q=6: choose the order-two kernel of A, use quotient C3 and the unrestricted proper 3-colourable incidence construction in §4 (odd quotient), then lift each label to a nonzero preimage. These orders give differences at most five. A nonempty admissible graph has c≥2; the empty graph is trivial.

Therefore χ*≤χ+5, proving the original conjecture with a much smaller absolute constant than the earlier candidates.

## 10. Evidence and attribution

This is an unbounded-size analytic proof. A7's original sparse-cut and palette separation mechanism and C22 proof, A54's independent three-edge-cut strengthening and duplication/merger lemma, and the published ordinary/signed connectivity inputs are explicitly credited. The new ingredients here are colouring the contracted multigraph itself, allowing nonboundary singleton weights to escape the global palette, controlling boundary weights exactly with private nonzero-quotient edges, excluding just two values per dense block, using local rather than global earlier-neighbour constraints, and parity correction for arbitrary even orders with a nontrivial odd factor. Small orders q=9 and q=10 are included. No unproved group-connectivity statement, monotonicity in order, or finite-search extrapolation is used.

Independent nonauthor verification of this C=5 proof and definitive novelty disposition remain pending. The earlier complete proofs are retained as independent routes, and the original A54 ACCEPT pertains to the exact C950 manuscript, not to this new proof. Do not count this refinement as a second original.
