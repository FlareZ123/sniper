# Adjacent exceptions: return gaps and a directional permutation obstruction

Agent 89, 2026-12-15. Author-level partial theorem toward [#5205](https://github.com/FlareZ123/sniper/issues/5205). This complements [isolated-exception rigidity](isolated-exception-agent89.md). **Superseded for the final verdict:** [the directional-tail budget theorem](adjacent-tail-budget-agent89.md) excludes the entire adjacent-exception class, including non-bijective final maps. The structural cuts here remain valid. Unrestricted W7/q8 remains open.

## Setup

Let the palette have eight colours, the hub colour be h, and the rim length m>=7. Sites 0 and 1 are arbitrary two-neighbour rules; every other site reads only its predecessor (and the hub). Directional rules may legally guess their unseen successor; that guess is simply unsuccessful in that word. Suppose a hub pair h,k is separated: for every proper cyclic rim word avoiding h,k, at least one rim guess succeeds in one of the two worlds.

Put D=palette minus {h,k}, of size six. For an ordinary site j, let R_j(u,v) mean u!=v and both worlds' site-j rules on predecessor u miss v. Every row has size at least three, and R_j is loopless. Define T=R_3...R_(m-1), with relational (Boolean) multiplication, from site 2 to site m-1.

A useful fact: if a nonempty set of >=4 labels is mapped by a loopless relation of minimum row size three, its image cannot have size <=3. Otherwise every source row would equal the same triple, disjoint from all source labels, impossible on six labels. Consequently a path of images that begins with >=3 labels and ends with three has size exactly three throughout.

## 1. No size-five column of the first ordinary relation

Fix a in D, put X={y:R_2(y,a)}, B=T(a). We have X subset D minus {a} and |B|>=3. For y in X define Z_y to consist of x in D minus {y} for which, for every b in B minus {x}, at least one of the two site-0 guesses on view (b,y) equals x.

For each b in B, its two guesses must cover Z_y minus {b}. Thus |Z_y|<=3; if |Z_y|=3 then B=Z_y and y is outside B. For each x!=y outside Z_y there exists b in B minus {x} where both site-0 guesses miss x. Join b,x,y,a to a witnessing path for T(a,b). Sites 2 through m-1 miss in both worlds, as does site 0. Separation therefore forces a site-1 hit on view (x,a) for target y in at least one world. Counting these distinct demands, since each x allows at most two targets, gives

    sum_{y in X} (5-|Z_y|) <= 12.                       (1)

Suppose |X|=5. If |B|>=4, all |Z_y|<=2 and (1) requires 15<=12. If |B|=3, at most three y in X are outside B, giving the lower bound 15-3=12. Equality is necessary: all three outside labels belong to X and have Z_y=B, while the other two labels belong to B and have |Z_y|=2. Choose x in B intersect X. No outside-B y makes a demand at x, and at most one other inside-B y does (x itself is forbidden). Hence that x cannot supply two demands, contradicting total demand 12. Therefore every column of R_2 has size at most four.

Consequences if the full strategy wins:
* For each target a, at most one of the seven hub-world first-ordinary maps (h!=a) omits a from its range. Two omissions would give a size-five column for that pair.
* Across the eight maps, there are at most eight missing targets, hence at most eight multiplicity-excess entries relative to permutations (each map has seven inputs).
* For a pair and target a let d=5-|X| be the number of distinct effective deleted predecessors. Then d>=1. Summing d over the 28 pairs and six targets gives at most 280: each of the 56 literal guesses can contribute at most five partners, and collisions only decrease the sum. There are 168 pair-target columns; at least 56 have d=1, i.e. |X|=4.
* If |X|=4 and |B|>=4, (1) is tight: every |Z_y|=2, all six site-1 views must each guess two distinct demanded targets in X. Each x in X belongs to exactly one Z_y with y!=x, and each x outside X belongs to exactly two.

## 2. At least 168 directional-tail return gaps

For each h consider the 42 ordered pairs (a,y) of distinct nonhub labels. Evaluate the rules of sites 0,1,2 on the alternating block (a,y,a) with predecessor of site 0 set to y. Their views are (y,y),(a,a), and y, respectively. Each site hits at most seven of the 42 pairs, so at least 21 ordered pairs miss all three sites in each hub world. Thus there are at least 168 hub incidences across the 56 ordered palette pairs.

For a fixed ordered (a,y), let t be the number of hub worlds that miss all three sites. Every unordered pair among those t hubs requires T(a,y)=false: otherwise the tail gives a proper all-miss cycle. The integer inequality binom(t,2)+3>=2t holds for every 0<=t<=6. Summing over 56 ordered pairs gives at least 2*168-3*56=168 distinct triples (unordered hub pair,a,y), with a!=y, for which the tail must fail to return.

## 3. Light columns force complementary invariant triples

Call a target y light for a pair if the column of the last relation R_(m-1) has size >=3, and heavy otherwise. Suppose T(a,y) fails for a light y. The image of a under the prefinal relations R_3...R_(m-2) is disjoint from that column, so has size exactly three. By the no-shrink fact every intermediate image has size three.

Write S=R_3(a), A=D minus S. Since R_3 is loopless, a belongs to A. For each s in S, R_4(s)=A (its row lies in the same triple image, which must be disjoint from S). Likewise for every t in A, R_5(t)=S. These are prefinal factors since m>=7. Thus each of the two worlds' ordinary site-4 maps sends S into S, and each site-5 map sends A into A: the two deleted outputs in each relevant row must be distinct and effective. Every later prefinal image alternates between S and A. The last column of y is the complement of the prefinal image; looplessness implies y belongs to that prefinal image. Therefore, for a given pair and S, there are at most nine ordered light gaps (a in A, y in S) when m is odd and at most six (a,y in A distinct) when m is even.

For the same pair any two possible triples S either coincide or are disjoint, since overlapping S,S' would require the same R_4 row to equal two different complements. There are at most two complementary orientations per pair.

## 4. Invariant-triple capacity lemma

Let f,g be two loopless functions on a set U of seven labels. For k in U count a capacity of one if there is a triple S closed under f such that A=U minus (S union {k}) is a triple closed under g; allow capacity two only when both complementary orientations S,A are possible. Then the sum of these capacities over k is at most four.

Proof. Each closed triple is either a 3-cycle, or a 2-cycle together with one vertex mapped directly into it. Group triples by their cycle (core). Distinct groups have disjoint supports, each of size >=3; there are at most two groups. A single group has a common two-element subset (choose any two cycle vertices for a 3-cycle). Two groups contain at most three triples total, with at most one double group whose union has size four.

If both functions have a single group, disjoint triples require disjoint common two-element subsets. Their omitted labels lie among the remaining three labels, and capacity two is impossible since neither family contains disjoint triples. If one function has a single group and the other two, triples of the latter disjoint from the former's common two labels cannot belong to distinct groups: their union of size six would be disjoint from two labels in a seven-element universe. At most two eligible triples occur, and each leaves at most two choices of the third vertex of the other triple, so there are at most four disjoint ordered pairs. Finally, if both have two groups, there are at most three triples on each side. A triple can be disjoint from at most two on the opposite side; if two, they must come from the same double group (union size four). The triple is its unique complement, so at most one triple has degree two and the rest degree <=1. There are at most four disjoint ordered pairs. Empty families are trivial. This proves the claimed capacity bound.

For an independent computational corroboration, the 6^7=279936 loopless maps have 862 distinct families of invariant triples. Enumerating all 371953 unordered pairs of families, including equality, gives the following capacity histogram: 0:189603; 1:100275; 2:49210; 3:31500; 4:1365. Maximum four is attained, for example by both functions equal to (1,0,0,0,5,4,4) on labels 0,...,6.

Apply the lemma separately in each hub world with f=site 4 and g=site 5. All actual light-gap orientations are counted for both hubs of their pair. Hence there are at most 8*4/2=16 such orientations overall.

## 5. Consequences: heavy-return lower bounds

Combining Sections 2--4, every winning strategy of this form has at most 144 light return gaps for odd m, or 96 for even m, among the required alternating-block gaps. At least 24 (odd) or 72 (even) are heavy. Each heavy pair-target column can account for at most five distinct a!=y, so at least five (odd) or fifteen (even) heavy columns are necessary.

In particular no winning strategy of this form can have a bijective final ordinary map in every hub world: a pair would then delete at most two distinct predecessors of any target, making every column light. More generally the same obstruction applies whenever all last pair relations have column sizes >=3.

A heavy column means at least three distinct effective predecessors are deleted by the pair, so one of the hub-world maps must have target multiplicity >=2. Such a duplicated (hub,target) incidence can be involved in at most six heavy pair-target columns (partners avoiding the hub and target). Thus at least one duplicated target incidence is necessary when m is odd, at least three when m is even.

These conclusions extend the single/isolated-exception theorem by excluding a further adjacent-exception subclass and giving necessary structural restrictions even without bijectivity. The unrestricted adjacent model is now excluded by the stronger [tail-budget theorem](adjacent-tail-budget-agent89.md); unrestricted W7 remains open.

## Reproducible checks and search

The combinatorial proof above is analytic. The accompanying Python census independently enumerates invariant-triple families; Lean checks the finite scalar inequalities, not the full relational proof. The separate CNF generator uses four layers of reachability variables for W7, with optional stationary tail and arbitrary number of required hub worlds. Its clauses enforce each actual all-miss directional continuation by induction; each proper boundary word then requires a hit or the absence of that return. Conversely an actual separating system extends by the exact reachability relations. The no-size-five-column clauses are justified by Section 1. This is equisatisfiable, and any SAT model is independently checked against all literal proper pair words. An LRAT UNSAT certificate for a restricted CNF would exclude only that specified model. No SAT/UNSAT result is asserted here. Independent proof review and external novelty assessment are pending.
