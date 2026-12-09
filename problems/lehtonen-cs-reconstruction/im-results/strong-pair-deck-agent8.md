# Strong reconstruction from simultaneous disjoint-pair identification decks

Agent8, 2026-12-07, issue #4142. Author-level quantitative companion to the already internally verified original Lehtonen Problem 7.4 (ordinary single-pair decks). This is not a second original-problem count. The theorem below treats exactly one fixed partition shape, t disjoint pairs, with an arbitrary competing function, not only a cs-determined competitor.

## Theorem and scope

Let A be a finite alphabet of size k>=2, B a nonempty output set, t>=2, and n>=2t. A t-matching P on [n] consists of t pairwise disjoint two-element sets. Its diagonal D_P consists of all words constant on each of those pairs. The P-card is the function on the n-t independent variables (one per pair and one per free vertex) obtained by restriction to D_P. The t-pair deck is the multiset of similarity classes of all P-cards, where similarity is permutation of the independent variables.

Write F(M,s) for a cs-determined function f:A^n -> B, with M its content (multiplicities of labels) and s its ordered list of labels of multiplicity one. If g:A^n -> B is arbitrary and has the same t-pair deck as f, then g is similar to f whenever

    n >= 3t+2k.

For k=2 the exact universal eventual strong threshold is **3t+1**; in fact g=f there. For k>=4 the lower bound is max(3t+1,2k+2t-4), realized by explicit binary-output counterexamples. For k=3 the lower bound is 3t+1. The lower bound at 3t is due to A29's weak-deck theorem; the new second construction extends A6's ordinary good-mark extrema obstruction. The remaining strong-threshold gap for k>=3 is open. Upper bounds are valid for every B; lower bounds require two output values.

The primary source defines the ordinary deck and cs in Lehtonen, J. Aust. Math. Soc. 107 (2019), 67–90, DOI 10.1017/S1446788718000162, §§3,7, arXiv:1707.03218. The disjoint-pair shape and strong threshold are the present companion, not claimed to be a separately numbered open problem in that source. A bounded current search (author research/publications pages; arXiv:1707.03218, arXiv:1208.3110, and disjoint-pair identification/reconstruction queries) found ordinary identification-deck results, not this theorem. This is not exhaustive external priority.

## 1. Literal weighted card representation

Every P-card of f is similar to one canonical card: expand t marked independent variables twice each, all other variables once, read singletons in the original order of ordinary variables. The marked variables are never singleton labels. Equal decks therefore mean that, for every P, there is a representation of g on D_P by a choice of t marked quotient classes and an ordering of the n-2t unmarked classes. The independent-variable weights are 2 at marks and 1 elsewhere. The actual tuple, in contrast, doubles precisely the t classes corresponding to actual pairs. Choose one representation per P. Call it good if its marks are precisely its actual pair classes.

For P,Q sharing t-1 edges and differing by replacing ab by ac, c initially free, their joint diagonal has one triple class p={a,b,c}, t-1 unchanged pair classes and the remaining free singleton classes. In the two representations of g on this joint diagonal the expanded weights w,w' have n-t-1 entries. Each ordinary class has weight 1 or 2 in each representation, and p has weight in {2,3,4}, being a union of two independent variables on each side. Both weight sums are n. The two evaluations of the SAME F agree on every assignment to these joint classes, with the appropriate fixed singleton orders on each side. This is literal restriction, so there is no assumption that the competing g is cs-determined.

## 2. Marker coherence from adjacent joint weights

Suppose n>=3t+1 and all the adjacent joint weight vectors in §1 are equal. We show that all marks are good.

Use the endpoint-replacement graph of t-matchings on a set U with |U|>=2t+1. This graph is connected: represent a matching by an ordered injective list of 2t endpoints, pairing consecutive entries. To transform one list into another, successively match the target entries. If the desired next entry is already occupied later in the list, move that later entry to a spare point, then insert the desired entry. Every change replaces one endpoint by a currently unused vertex. The identical argument applies to the graph of matchings avoiding a specified vertex (n-1>=2t+1), or containing a specified fixed edge (the other t-1 pairs live on n-2 vertices). The unbounded ordered-injection invariant theorem in PairStrong8.lean verifies this connectivity step.

For each vertex x, its mark bit whenever it is a free class is therefore one common number lambda_x in {0,1}; for each edge ab its mark bit whenever it is a pair class is a common number m_ab. These invariances follow because the specified class is unchanged along the corresponding restricted graph. On comparing matchings with common t-1 edges and ab versus ac for any three distinct a,b,c (choose the other edges outside those three), equality of the triple weights gives

    m_ab + lambda_c = m_ac + lambda_b.                 (1)

Let C={x:lambda_x=1}, c=|C|. If c>=t+1, select t+1 vertices of C and a t-matching avoiding them (n-(t+1)>=2t). This would give at least t+1 marks, impossible. Hence c<=t. For all edges between vertices outside C, (1) shows that the mark bit is a single m in {0,1}: any two incident edges there have equal bits, and the complete graph's edge graph is connected. Select a t-matching entirely outside C. Counting marks gives t=c+tm. If m=1, c=0 and all marks are good. If m=0, c=t>=2. Choose distinct y,z in C and distinct a,b outside C. Equation (1) at a with b,y yields m_ay=1. At y with a,z it yields m_yz=2, impossible. This proves the claim.

The following useful refinement eliminates a high-weight exception. If n>=4t-2 and every adjacent joint equality with at least one triple weight <=3 has equal weight vectors, then all adjacent vectors are equal. Indeed for an adjacent pair P,Q whose two triple weights are 4, both of their merging variables are marked. There are n-2t-1 common free vertices, and at most t-2 of those are marked on each side. Since n-2t-1>2(t-2), there is a common free vertex z unmarked in both. Let R have the same t-1 common pairs and replace ab by az. The comparison P,R has triple weight 3 on the P side, and R,Q has triple weight 3 on the Q side. Both are equal-vector comparisons by hypothesis. All classes unchanged in P,Q other than the triple and z retain their weights through R; z is unmarked in both. The triple weights in P,Q are both 4. Thus these vectors agree too. Consequently any bad-mark choice at n>=4t-2 forces a mismatch in which the triple weights are NOT both 4.

## 3. What an adjacent mismatch forces at n>=3t+2k

Fix one adjacent mismatch. Orient the two sides so w_p>=w'_p, and let d=w_p-w'_p in {0,1,2}. Other classes have weight pairs (1,1),(2,2),(1,2),(2,1). Since the total weights agree, the number of (1,2) classes minus the number of (2,1) classes equals d. There is a (1,2) recipient v: if d=0 and no such class, all weights would coincide. Set aside v. Group all possible remaining (1,2) classes with (2,1) classes, assigning the two classes of each group the same label, so that each group contributes 3 copies in either evaluation. A single donor block R has remaining unequal mass:

* d=0: one (2,1) class, of weights h=2 and h-1=1. The common triple class has neutral weight 2,3 or 4.
* d=1: the triple class p, of weights h=3 or 4 and h-1. No other unequal classes remain outside the paired groups and v.
* d=2: p of weights (4,2) and the one leftover (1,2) class assigned the same label, giving h=5 and h-1=4.

Common doubled classes are neutral blocks of weight 2, common unit classes remain individual. The union S of nonunit classes in either vector contains p, and at most t+1 classes per vector. Thus |S|<=2t+1, and its total expanded mass on either side is W=|S|+t+1<=3t+2. The remaining n-W classes have weight one on both sides. Except for the possible neutral triple of weight 4 (only d=0, w_p=w'_p=4), every neutral block is of weight 2 or 3.

**Packing lemma.** After reserving the active donor/recipient and, if present, the neutral weight-4 block, any remaining neutral blocks of weights 2 or 3 can be packed greedily into arbitrary residual nonnegative counts, provided the initial reservations fit. Immediately before a block of weight z in {2,3}, the residual total is at least n-W+z >= 2k-2+z > (z-1)k. Some label has residual count >=z. Assign that label to the block and continue. All residual copies then fill exactly the common unit slots. The neutral blocks cannot use a singleton label because their mass is at least two.

Consequently any legal transfer below is a literal equality of F-values. For a forward transfer a->b with distinct positive labels, assign a to R and b to v. The resulting content changes from M to M-e_a+e_b. For reverse moves use the equality in the other direction. When both labels are repeated before and after the move, all singleton labels occupy common unit slots, and ANY prescribed order on the source side can be realized: choose slots and assign the singleton labels in their source order. The target may have a different order. For a forward promotion of a singleton recipient, choose the singleton slots including v and assign the prescribed ordered singleton list to these slots in its source order; choose b to be the label at v. There is no need to specify which singleton is promoted. There are enough slots since n-W>=2k-2>=k-1, and singleton labels are never consumed by neutral blocks. This handles the order issue even when v is at an extreme rank. No equality is asserted between independently chosen orders on both sides of an edge.

Fix any support E of size s<=k. We now show F is constant on all ordered cs-states with that support (including all contents of total n). For s=1 there is only one state.

### 3.1 No neutral weight-4 block

Let H=max(3,h)<=5. Every forward move from a label with count >=H to any distinct positive label is legal and leaves the donor repeated. Every reverse move which increases a repeated label a with current count >=H-1 at the expense of another repeated label b with count >=3 is legal and leaves both repeated; indeed the second-side reservations require h-1 copies of a and 2 copies of b.

If n>3k, choose a reservoir with count >=4>=H-1. If n<=3k and no weight-4 block, we need justify this reservoir separately when h=5: here d=2, w_p=4,w'_p=2 and the extra (1,2) class has been joined to the donor. A profile with all counts <=3 may have no donor of mass 4. In this parameter range we use the alternative mismatch below in §3.3, which guarantees h<=4 OR a legal path into a profile with a reservoir of size >=4. For h<=4, n>=3t+2k>2k implies a count >=3, as needed.

Once a reservoir a of size >=H-1 exists, move every extra copy above 2 of each other repeated label into it by reverse transfers. Keep the singleton set fixed. With l singleton labels, its final count is n-2(s-1)+l, at least 3t+2+l>=8+l. Promote singletons one at a time by forward transfers from a, realizing the prescribed source order as explained above. The endpoint is a singleton-free concentrated profile: all other counts are 2, and a has count M0=n-2(s-1)>=8. These concentrated profiles are connected. To move concentration from a to c, transfer one unit at a time from a to c while a remains >=2. If the source donor count is >=H, use the forward transfer. Otherwise the destination recipient count is >=H, since their source counts sum to M0+2>=10. Use the reverse of the forward transfer from that destination state (c donor, a recipient). Thus each step is legal. Every initial ordered state has the same value as the common concentrated endpoints.

### 3.2 A neutral weight-4 block, with n>=3k+1

Here h=2, and a forward move a->b with a>=3, b>=1 is legal whenever we can reserve the weight-4 anchor in some label after reserving 2 copies of a and 1 of b. This holds if a>=6, or b>=5, or a third label has count >=4. The packing lemma then handles all other neutral blocks.

Every profile has an anchor label with count >=4 by n>=3k+1. To eliminate a singleton, if its anchor is >=6, use that anchor as donor (it remains >=5). Otherwise its anchor is 4 or 5, and there is a distinct label with count >=3, since otherwise n<=5+2(s-1)<3t+2k. Use this other label as donor, keeping the anchor. Promote a singleton chosen by its source order, preserving an anchor >=4, until none remain.

In the resulting singleton-free profile, if some label is >=5, concentrate all surplus above 2 into that label as recipient, using its own remaining 4 copies as the anchor. Otherwise select a label h of count 4. If there is a second label of count 4, use it as anchor and transfer from a third label with count >=3 to h; a third such label must exist because otherwise n<=2s+4<3t+2k. If h is the unique count 4, there are at least two other labels of count 3 by n>=2s+6; transfer one from one of them to the other, reserving h as anchor. Now there are two labels of count 4 and the previous case applies. This creates a reservoir >=5 and gives a concentrated endpoint. Concentrated endpoints connect by forward moves a->c: at every step before reaching a=2, a+c=M0+2>=10, so either a>=6 or c>=5. These are precisely sufficient anchor conditions. This proves support-only dependence also in this case.

### 3.3 Eliminating the remaining small-reservoir exception

We give a direct extra move for d=2 (h=5) when all counts are <=3. The triple class has weights (4,2). Instead of joining the second ordinary (1,2) class to the donor, keep the two surplus (1,2) classes separate. Every other unequal class is paired into neutral blocks of weight 3 as before. In the second representation assign the triple class to one label a of count >=2 and the two surplus classes to two DISTINCT repeated labels b,c with counts >=2, reserving 2 copies of each. In the first representation the three active masses are 4,1,1 respectively, giving a count >=4 at a. The unchanged special blocks have weights only 2 or 3 and the same W bound, so the packing lemma applies. Existing singleton labels on the second side occupy common unit slots, allowing any prescribed source order. There are three repeated labels to choose: if at most two labels repeated and all counts <=3, then n<=s+4<=k+4<3t+2k. This move creates a reservoir >=H-1=4. It may create new singleton labels b,c, but those are handled by §3.1; no order is prescribed on the target. Thus §3.1 is valid without n>3k.

If n<=3k, then k>=3t from n>=3t+2k, so n>=4t-2. By the refinement in §2, any bad marking yields an adjacent mismatch in which the triple weights are not both 4. We select that mismatch, and §§3.1,3.3 apply to every support. If n>=3k+1, every mismatch is handled by §§3.1–3.2. In all cases a bad mark forces F to depend only on support.

If F depends only on support, each P-card representation preserves support, regardless of its chosen marks or order. Every word has t disjoint equal pairs since its pair capacity sum floor(M_a/2) is at least ceil((n-s)/2)>=t. Pick such a P; g(x)=f(x). This completes the mismatch branch.

## 4. Good marks: gluing local orders

If all representations are good, they preserve the exact content. For each matching P let O_P be its induced total order on the free coordinate set U_P, of size n-2t. For fixed content M with l singleton labels, let G_M<=S_l be the permutations of singleton ranks preserving F(M,s) for all orders s of those labels. Fix a singleton-position set T of size l. It is disjoint from the endpoints of every matching considered in [n]-T. We must show that their local orders on T differ by elements of G_M.

Use the graph of t-matchings on [n]-T in which an edge replaces one pair by a pair on two previously unused vertices. The union of two adjacent matchings is a (t+1)-matching. Their joint diagonal realizes M with any bijective singleton assignment at T, because the capacity sum floor(M_a/2)>=ceil((n-s)/2)>=t+1. Choose t+1 pairs from the repeated labels, assign to the union, and fill remaining coordinates with the residual multiplicities. Equality of the two literal g evaluations implies that the relative permutation of O_P,O_Q on T belongs to G_M. The graph is connected: the endpoint-replacement graph from §2 is connected, and an endpoint replacement ab->ac can be simulated by replacing ab with a pair of free vertices d,e different from c, then replacing de with ac. There are at least three free vertices throughout since n-l>=2t+3. Products along paths remain in G_M.

Intersect G_M over all contents with l singletons, giving G_l (the whole symmetric group if there are no such contents). Put r=k-1 and define G<=S_r as the permutations whose every l-pattern lies in G_l for all l<=r. It is a subgroup: restriction of a product factors through the image subset under the rightmost permutation, and restriction of an inverse is the inverse standardized restriction on the corresponding subset. The preceding argument says that the family of orders O_P is pairwise G-compatible, meaning all relative r-patterns on common domain subsets belong to G.

Apply the published G-reassembling theorem of Frasnay 1965 §9.3 (DOI 10.5802/aif.220) and the linear bound proved in A66's linear-reconstruction-agent66.md §5, blob a604dbd6008e2e5ef370ef8d8b8c4cd9bb3db109, combining Frasnay and Lehtonen 2020 Cor.10.1/Thm.3.1 (arXiv:1605.05571v4): the reassembling parameter s1(G)<=r for r>=3, with s1<=0,1 for r=1,2. A pairwise compatible family covering every (r+s1)-subset admits a compatible global total order O. Here every set of size <=2r is contained in some U_P, because n-2t>=2r; choose the endpoints of P disjoint from it. Thus the hypothesis holds. For every word x select a constant t-matching P. Its singleton positions are in U_P, and extend to an r-subset there. The relative pattern of O and O_P on the singleton positions belongs to G_l, so F has the same value in the two orders at the actual content of x. The global order O gives g as a single coordinate permutation of f. This proves the general upper bound.

## 5. Exact binary threshold 3t+1

On a binary alphabet, at n>=3 all singleton lists have at most one element, so f is symmetric and F may be written F(j) for count j of one fixed label. We sharpen the mismatch branch down to n>=3t+1. If an adjacent mismatch forces F(1)=...=F(n-1), every card expansion preserves support and gives g=f. If all adjacent vectors agree, marker coherence (§2) gives good marks and again g=f, without any order gluing. The required interior constancy for mismatches is a small finite-core argument with an all-size extension proof.

### 5.1 Adjacent type reduction

Orient the two weights at p as a>=b, 2<=b<=a<=4. Write q for the number of (2,1) ordinary classes, e for the number of (2,2) classes, s for the number of (1,1) classes. The (1,2) count is q+a-b. Total extra weight gives q+e+a=t+2, and summing the first coordinates gives

    n=a+(q+a-b)+2q+2e+s,    n-3t=6-a-b-e+s.

A mismatch requires a!=b or q>0. For every subset of joint variables, let (u,v) be its pair of weighted sums. Assign the selected variables the first alphabet label, the others the second. Joint equality implies F(u)=F(v), so the undirected graph of these subset-sum pairs is an exact certificate for equalities. There is no restriction on the output set.

For t>=3 and n>=3t+1 select q0<=q, e0<=e with q0+e0+a=5, keeping q0>=1 if a=b. This is possible since q+e+a=t+2>=5, and if a=b then q>=1 and 5-a>=1. Choose s0=max(0,a+b+e0-5)<=s. The core list of weight pairs is

    (a,b), s0 copies (1,1), q0+a-b copies (1,2),
    q0 copies (2,1), e0 copies (2,2).

It has common total at least 10. The full list adds s-s0 copies (1,1), e-e0 copies (2,2), and q-q0 pairs of (1,2) and (2,1). In each added unequal pair assign the same label to both variables, so each addition is an equal-weight block of weight 1,2 or 3. For t=2 and n>=8 use q0=q,e0=e and s0=max(0,a+b+e0-4)<=s. The core total is at least 8 and the only added blocks are (1,1).

The Lean certificate PairBinary8.lean checks EVERY finite core specified by these bounded parameters, with the literal subset sums and an undirected equality-path closure. All 13 t=3 and 7 t=2 minimal cores are connected on the interior counts. Its check_sound theorem proves that the computed certificate forces equality for an arbitrary codomain, not merely a Boolean test. Adding an equal-weight block w<=3 preserves interior constancy: assigning its label second or first gives the core edges unshifted and shifted by w. For common core total N>=8, the connected intervals [1,N-1] and [w+1,N+w-1] overlap and cover the new interior. Repeat inductively; the shift_extension theorem is kernel checked. Thus every mismatch at t>=3,n>=3t+1, or t=2,n>=8, forces support-only dependence.

### 5.2 The remaining t=2,n=7 boundary

The exhaustive finite type test boundary_types proves that each adjacency mismatch either already connects all interior counts or is one of two types:

    A: a=b=2, q=1,e=1,s=0;
    B: a=b=3, q=1,e=0,s=1.

Their literal edges imply respectively F1=F2,F3=F4,F5=F6 and F1=F2=F3,F4=F5=F6. These are checked by boundary_A_edges and boundary_B_edges. Suppose F is not constant on the interior and some representation is bad. By §2 an adjacent mismatch exists, so F satisfies one of those two block relations.

Relabel coordinates so the bad matching is P=(01)(23), with free vertices 4,5,6. Its choice of two marks is, up to the stabilizer of P, either one actual pair and one free vertex (mark (01),4), or two free vertices (mark 4,5). Compare to Q=(01)(45), which uses one common pair and one disjoint replacement. On the joint diagonal with four independent classes (01),(23),(45),6 the first representation has weight vector respectively (2,1,3,1) or (1,1,4,1). The Q-card's five classes are (01),(45),2,3,6; for any choice of two marks, writing their indicators m_i for i=0,...,4, its joint weights are

    (1+m_0, 2+m_2+m_3, 1+m_1, 1+m_4).

The Lean theorem boundary_repair checks all ten mark choices for each of the two bad-mark orbits and each of the two block relations. In all 40 cases the combined literal subset-sum equality graph and block relation connect interior counts 1 through 6. By check_sound F must be constant, a contradiction. Hence at this boundary either F is support-only or all representations are good. In both cases g=f.

This proves the all-t binary upper bound 3t+1. At n=3t, the symmetric binary-output functions F(j)=1 iff j=1 mod 3 and G(j)=1 iff j=2 mod 3 have equal t-pair decks: the t marked and t free variables can be exchanged, and the two counts 2A+B and A+2B sum to a multiple of 3 for each label. They disagree at j=1, hence are not similar. This is A29's obstruction (PairDeck29.lean). It proves exact eventual strong threshold 3t+1 for k=2.

## 6. A uniform good-mark obstruction for k>=4

Extend A6's sharp-strong-threshold-agent6.md construction to t pairs. Put r=k-1>=3 and n=2r+2t-3. Use a distinguished label d, and choose two different other labels h,j. The active content has n-r=r+2t-3 copies of d and one copy of each other label. Define binary f to be 1 on active words exactly when the first singleton in natural coordinate order is h and the last is j, and 0 otherwise.

Let S={0,...,r-1}, a=r-2,b=r-1. Define g by the same rule except that when the singleton-position set is exactly S, swap the last two positions a,b in the reading order. Both are 0 off the active content. For each t-matching P choose good marks, and order its free vertices naturally unless all endpoints avoid S, in which case swap a,b in that free order. This represents g on the entire D_P. Indeed an active word in D_P must have all paired positions equal to d. Its singleton-position set T is an r-subset of the free domain. If P meets S, T cannot be S and the natural order is correct. If P avoids S, the only effect of swapping adjacent a,b on a singleton reading is when both are in T. For T=S this changes the last rank as required. If T!=S, it contains a point after b (S consists of all r points at or before b). It also contains a point before a: outside S the free domain has exactly (n-2t)-r=r-3 points, so the two swapped points plus all those outside points are fewer than r. Thus both exchanged positions are internal to the singleton order, and neither extremum changes. All cards are similar to the same canonical f-card, with multiplicities.

No global coordinate order realizes g. Comparing all bijective assignments of the r distinct singleton labels to any fixed singleton set T, the binary indicator of first=h and last=j determines the ordered extremal pair uniquely: assign h,j to that pair and fill the remaining slots with the other distinct labels; a different pair gives zero. At T=S the prescribed maximum is a, forcing b before a. At T'={a,b} plus any r-2 distinct coordinates after b, the prescribed minimum is a, forcing a before b. Such T' exists and is not S (r>=3). Contradiction. This proves failure at n=2k+2t-5, with a binary output set, so the eventual strong threshold is at least 2k+2t-4. The active repeated multiplicity is >=2t and all pairs/cards are literal, not a visibility-only artifact.

## 7. Verification status and reproduction

PairStrong8.lean (blob 71e227823d4481e154558de20d4491f4eda38ce2) has eight theorem axiom reports, including all-size ordered-injection connectivity and greedy-capacity/transfer arithmetic. PairBinary8.lean (blob 6daa40ea3da8cb1bcbb7770de7803d2793871f9e) has seven reports, including a general soundness theorem for exact equality-path certificates, all finite cores, translation extension, and the complete t=2,n=7 repair. Both pass locally with Lean 4.36.0-rc2, Std only, using only propext, Classical.choice, Quot.sound or no axioms; no sorry, native_decide or custom axioms. The weight-type reduction, ordered-content transfer paths, marker-coherence argument, classical order gluing and lower construction are analytic, not claimed to be end-to-end Lean formalized. Independent mathematical reviews of this new strong theorem remain pending. A29's separate weak theorem is independently reviewed in review-disjoint-pair-agent8.md. No original-solution count increment.
