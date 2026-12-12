# Exact symmetric weak reconstruction for maximum weight three, all alphabets

Agent 39, 2026-12-11. Author-level companion theorem; independent mathematical review and scoped external priority pending. It is not a new count of the already verified original Lehtonen P7.4.

## 1. Statement

Let an alphabet have k>=2 letters, and let a weight multiset consist of m ones, a twos, b threes. Put N=m+2a+3b. A pairing of the multiset with itself is a list of slots (u_j,v_j) with the specified source and target margins. A literal edge joins source content x to target content y whenever a labelling of the slots by the k letters gives those two weighted sums. A pairing aligns if each x_L is connected to x_R in the bipartite graph on **all** contents of total N. Equivalently, every pair of functions F,G satisfying every literal equality F(x)=G(y) agrees on every content. The shape reconstructs among symmetric functions iff every pairing aligns.

**Theorem.** All-unit shapes align (including the empty shape). A shape with a+b>0 reconstructs if and only if

- m>=k-1, and, if b>0, m+2a>=2(k-1);
- m differs from both a and b;
- it is not the ternary exception k=3,(m,a,b)=(2,1,1).

Thus actual visibility and the two modular obstructions give the exact answer for every k>=4. The single additional ternary obstruction from [short-weights-agent39.md](short-weights-agent39.md) remains necessary. The theorem concerns arbitrary functions of **labelled content**; no invariance under alphabet permutations is assumed.

The preceding manuscript proves k=2,3 at every stock, including the negative examples, and the prior uniform-visibility theorem proves every k at m>=2(k-1). Here we prove all remaining k>=4. When a=0 or b=0, actual visibility is already the uniform visibility for the actual maximum weight, so those cases are covered by the prior theorem. We henceforth assume m,a,b>0.

## 2. Two structural reductions

**Slot-component lemma.** Let H be the common card on labelled slots, written as F of its source content and G of its target content. It is invariant under every permutation of the source equal-weight classes and every permutation of the target equal-weight classes. In the bipartite graph on weight types L1,L2,L3,R1,R2,R3, with an edge for each occupied pairing type, these transpositions generate all permutations of the slots of each connected component. Indeed, the graph on slots joining pairs that share a source or target type is connected exactly within those components. Transpositions along a connected graph generate its full symmetric group. Therefore we may rearrange target weights arbitrarily within each such component without changing H.

In particular, if every component has the same *numeric* set of source and target types, its source and target weight multisets agree (by the common margins). Rearrange the pairing to diagonal. Actual visibility then implies F=G.

Assume m differs from a and b. Every row and column type occurs. If the weight-type graph is connected, it aligns by the preceding observation. If there are three components, each matches one row to one column, preserving multiplicities. Only the identity or the swap of 2 and 3 is possible. If there are two components, consider their row and column sizes:
- A singleton row matched to a singleton column either has the same numeric type, giving balanced components, or is a 2-to-3 or 3-to-2 match with a=b. In the complementary component rearrange target weights to match the units and swap the remaining 2 or 3.
- A singleton row i matched to two columns must be accompanied by the other two rows matched to a singleton column j. The row margin of i equals the sum of the two column margins. If i != j, the latter sum contains its own margin plus a positive margin, impossible. Hence i=j and the pairing is a star of two reciprocal swaps, with center margin the sum of the other margins.

It suffices, then, to prove alignment of just four archetypes, with reciprocal slots of each indicated type and no other slots except the stated common units:
1. C: m common unit slots, t=a=b reciprocal swaps between 2 and 3 (t of each orientation);
2. S1: m=a+b, a reciprocal swaps 1<->2 and b reciprocal swaps 1<->3;
3. S2: a=m+b, m reciprocal swaps 1<->2 and b reciprocal swaps 2<->3;
4. S3: b=m+a, m reciprocal swaps 1<->3 and a reciprocal swaps 2<->3.

All four have symmetric directed content relations: an edge x->y can be reversed by exchanging the two orientations of each swap in the labelling. Thus if a content aligns, so does every content adjacent to it. Also all literal edges preserve support, since every weight is positive.

**Subpair replacement lemma.** Suppose a balanced subpairing aligns for k letters. Fix the labelling of all omitted slots, giving fixed contributions X,Y on the two shores. The restricted functions z->F(X+z) and z->G(Y+z) satisfy every subpair equality, hence coincide. We may therefore replace the subpair's target weights by its source weights in the full equality, leaving omitted weights unchanged. If the subpair contains every weight type of the full shape, this creates every diagonal type. Each weight-type component of the new pairing has identical numeric sets on both sides, since L_i and R_i are joined. The slot-component lemma and full-shape visibility prove alignment. This does **not** require any extra unit stock or balanced-padding inequality.

For C and S3, we may reduce to the following minimal stocks before doing any further work. Write t for the number of 2-slots in the archetype (t=a in S3). Choose
    t0 = max(1, ceil((2(k-1)-m)/2)),
    m0 = max(k-1, 2(k-1)-2t0).
Actual visibility gives 1<=t0<=t, m0<=m. Also t0<=floor(k/2) and
    T0=m0+2t0 in {2k-2,2k-1}.
The corresponding subpairing is of the same archetype, contains all three weights, and is visible. Its alignment implies full alignment by subpair replacement. For those two proofs only, we may thus assume t<=floor(k/2), m=max(k-1,2(k-1)-2t), and T=m+2t in {2k-2,2k-1}.

## 3. Packing and transfers

For a capacity vector x of length k and total m+2a+3b define C(x)=sum_i floor(x_i/3), and T=m+2a. To pack the threes first it is necessary and sufficient that C(x)>=b. Once b threes are placed, capacities w remain with sum m+2a. Twos and ones fit iff the number of odd w_i is at most m: indeed the available two-capacity is (sum w_i - number odd w_i)/2. In particular every placement of the threes works when m>=k-1, by parity (if m=k-1, the odd count cannot be k). Thus when m>=k-1 only the three-capacity inequality is needed. Actual visibility m>=k-1,T>=2(k-1) implies C(x)>=b for every content: if C(x)<=b-1 then N=3C(x)+sum residues<=3(b-1)+2k, contradicting N>=3b+2k-2.

If two disjoint bundles of slots have the same target mass, and their source masses are u and u+d, reserve them at a recipient p with x_p>=u and a donor q with x_q>=u+d. Whenever the remaining capacities can be filled by the remaining source slots, exchanging the two bundles preserves target content and transfers d units from q to p on the source shore. This is a literal two-edge walk, not a relaxation of assignments.

## 4. Star S1 (center weight 1)

Here m=a+b>=k-1, a,b>0. Source slots (2,1) and (3,1) exist. Exchanging them gives a transfer of one between active counts (at least 2), with recipient p>=2, donor q>=3. It reserves no units, one two and one three. In the residual capacities the three-capacity is
    C'=C(x)-1-[x_p mod 3 != 2].
Hence the move is possible by Section 3 if C(x)>=b+1 or the recipient has residue 2.

Suppose C(x)=b and the desired recipient has residue !=2. Then sum residues = T>=2k-2, so at least k-2 labels have residue 2. The donor cannot have residue 0: the desired transfer would lower C to b-1, contrary to visibility of the resulting content. Since k>=4, choose a third label r of residue 2, different from p and q. First transfer q->r; it is allowed and increases C to b+1. Then transfer r->p, now allowed. The net transfer is the requested one, with all active counts remaining >=2. Thus all source contents with fixed zero and one coordinates are connected by concentration of the active counts (ordinary unit transfers).

We next promote each count 1 to an active count, without changing support. Let there be s>=1 ones, r>=1 active labels. There must be an active label since N=3m+b>k. Concentrate all active counts but a reservoir to 2, leaving
    R=N-2(r-1)-s.
Compare one (1,2) slot at a singleton to two opposite-unit slots at the reservoir, taking t3=min(2,b) threes and t2=2-t3 twos (available because m>=3 and a>0). The common target mass is 2. Their source masses are 1 and beta=2t2+3t3. Reserve these bundles. All remaining threes fit at the reservoir if
    R-beta-3(b-t3)=T-2(r-1)-s-2t2 >=0.
In fact the right side is at least s+[T-2(k-1)]-2t2. If b>=2 it is >=1. If b=1, m=a+1>=k-1 and T-2(k-1)>=k-3, so it is >=1 except possibly k=4,s=1,m=3,a=2,b=1 and full support. After packing the threes at the reservoir, the remaining odd capacities are at most s-1 plus the reservoir parity. There are m-1 units remaining. Since s<=m, the only potentially bad case is s=m, when the total residual parity forces the reservoir even. Thus the remaining slots fit. The singleton becomes beta>=2 and the reservoir stays >=2 because R-beta>=1.

The exceptional profile, up to permuting labels, is (1,2,2,5) at (m,a,b)=(3,2,1). With slot order [(1,2),(1,2),(2,1),(2,1),(1,3),(3,1)] the zero-based labellings (3,3,1,2,0,3) and (1,2,0,3,0,3) give respectively
    (1,2,2,5) -> (3,1,1,5) -> (4,2,2,2).
By symmetry this is a two-edge walk on the source shore. It promotes all singletons.

After repeating promotions, every source content of a fixed support connects to a profile whose positive counts are all active. Those profiles are mutually connected by the unit-transfer result. Each target content is visible and has a neighbour of the same support. Consequently every x_L connects to x_R. This proves S1 for every k>=4.

## 5. Star S2 (center weight 2)

Here a=m+b, m>=k-1, b>0, so T=3m+2b>=3(k-1)+2 and N=3m+5b>2k. Compare one (3,2) at a recipient to two (2,1) at a donor, source masses 3,4 and common target mass 2. It gives a unit transfer among active counts >=3 whenever the residual capacity suffices. No units are reserved and b-1 threes remain. Subtracting the reserved masses lowers C by at most 3. For k>=5,
    C>=b+ceil((T-2k)/3)>=b+2.
For k=4 the same bound holds unless b=1,m=3, in which case there are no remaining threes. All moves are possible by Section 3. Thus active counts can be concentrated at 3 and a reservoir, with all zero, one and two counts fixed.

There is at least one active label since N>2k. Suppose s counts are 1, h counts are 2, r active. Concentrate active nonreservoir counts to 3. Then
    R=N-s-2h-3(r-1),
    R-3b >= T-3(k-1)+2s+h >= 2+2s+h.
Compare (1,2) at a small label and (3,2) at the reservoir. This transfers two units from the reservoir to the small label, promoting it to 3 or 4. Reserve these slots and put all b-1 remaining threes at the reservoir. Its remaining capacity is R-3b. We have m-1 units left.

Promote ones first. A reserved singleton leaves a zero residual coordinate, so at most k-1 residual capacities are odd. If m=k-1, their required parity is k-2, hence at most k-2 are odd; otherwise m-1>=k-1. Thus the remaining twos and ones fit. The reservoir after transfer remains >=3.

When there are no ones, promote twos. The same parity argument works if m>=k, or any other residual coordinate is even (for example another count 2, or a zero). The only possible issue is m=k-1, exactly one count 2, full support. There are then k-1 active labels. Before the promotion, use the proved active unit-transfer move to increase one nonreservoir active count from 3 to 4, decreasing the reservoir by one. This is allowed since R>=3b+3>=6. This even residual capacity guarantees the parity condition, and R-1-3b>=2 still packs all remaining threes. The reservoir after promotion remains >=3. All small counts can thus be eliminated. Source profiles of the same support connect via their active profiles, and visibility on the other shore gives alignment exactly as for S1.

## 6. Star S3 (center weight 3)

Here b=m+a, N=4m+5a. Use the minimal subpair reduction of Section 2; T=m+2a in {2k-2,2k-1}. We prove by induction on k>=4, using the ternary fixed-pair theorem as base. It applies at every visible stock of this archetype with a>=1: the low-stock rows have all unit cycles 1<->3 and at least one 2<->3 swap, hence align; larger stock is the uniform theorem (or its shape-independent fixed-pair criterion, the modular gcd here is 1).

If a content has a zero coordinate, simply restrict to k-1 labels (the shape remains visible). A coordinate exactly 4 can reserve a balanced 1<->3 pair at that label and remove it. The residual archetype has m-1>=k-2 and T-1>=2(k-2), still a>=1; it aligns by induction. A coordinate exactly 5 can similarly reserve a 2<->3 pair when a>=2, leaving a-1>=1, T-2>=2(k-2). Therefore contents with such a coordinate align.

We show every full-support profile connects by edges to one of these. For a selected coordinate x_i=3q+r<=3b+2 (0<=r<=2), assign q source threes to it, and if r>0 one source slot of weight r. This is possible for all other coordinates: the remaining unit stock is >=k-2 and the remaining T is >=T-r>=2(k-2), hence the residual shape is visible on the k-1 other labels. Choose j of the q threes to be (3,2), the others (3,1); any
    max(0,q-m)<=j<=min(a,q)
is available. The target coordinate becomes
    y_i=q+j+3*[r>0].
If x_i>3b+2, then the total U of the other coordinates is <T-2. They can all be filled by low (one or two) slots alone: choose A=max(0,ceil((U-m)/2)) twos, at most a; their combined two-capacity is >=(U-(k-1))/2, enough for A since m>=k-1. Fill remaining capacities by ones, put all other slots at i. Each other positive label uses at least one low slot, which becomes weight 3 on the target. Therefore
    T<=y_i<=N-3(k-1)<=3b+2.
Moreover at least one low slot remains at i (U<T-2), so y_i>=T+3.

For a>=2, some coordinate is >=4 since N>3k. If it is not already 4 or 5, use the above transition:
- q=2,r=0: choose j=2, giving 4;
- q=3,r=0: choose j=1, giving 4;
- q>=4,r=0: any available j gives 4<=y_i<x_i;
- q=2,r>0: choose j=0, giving 5;
- q>=3,r>0: any available j gives 4<=y_i<x_i.
For q=1,r>0 the coordinate is already 4 or 5. The large-coordinate transition first gets it into the stated interval, and subsequent strict decreases reach 4 or 5. Symmetric edges propagate alignment back.

For a=1 the minimal m is 2k-4 (k>=4), N=8k-11. A coordinate 5 moves to 4 using q=1,r=2,j=0. We can strictly decrease any chosen coordinate >=4 other than 6 until it reaches 4, avoiding 6, as follows. The cases q=2,r>0 and q=3,r=0 are as above. For q=3,r>0 choose j=1 giving 7; q>=4,r>0 gives >=7 and decreases. For q=4 or 5,r=0 choose j=0 whenever q<=m, giving 4 or 5. For q=6,r=0 choose j=1 giving 7, and q>=7,r=0 gives >=7 and decreases. These choices are all available when k>=5 (m>=6). The large-coordinate transition gives >=T+3>=9. A full-support content must have some coordinate >=4 other than 6: for k>=6, N>6k; for k=5, N=29 cannot be the sum of five entries in {1,2,3,6}, since the deficit from 30 would have to be 1.

Only k=4,a=1,m=4,b=5,N=21 requires an extra check. If no coordinate is >=4 other than 6, the profile is (3,6,6,6) up to permutation. The only other exceptional transition is x_i=15 (q=5,r=0), which necessarily gives y_i=6 with the other positive counts all multiples of 3 summing to 15. Either one is 9 (which moves to 4), or the resulting profile is again (3,6,6,6). For that profile, assign the four (1,3) slots in counts (0,0,1,3), the four (3,1) slots in counts (0,2,1,1), the (2,3) slot to the third label and (3,2) to the first. The resulting literal edge is
    (3,6,6,6) -> (2,2,7,10).
Now 7 moves to 5 then 4. This exhausts the exceptions and proves S3 by induction and subpair replacement.

## 7. Common-unit swap C

Here a=b=t. Use minimal stocks from Section 2, so 1<=t<=floor(k/2), m>=k-1 and T=m+2t in {2k-2,2k-1}. We prove by induction on k>=4. The ternary fixed-pair base for t>=2 is already proved in the preceding manuscript at m=2,3 and by uniform visibility thereafter. For t=1, no induction is needed: visibility for k>=4 gives m>=2k-4>=k. The undirected content graph has a loop whenever a count is >=5 (put both marked slots there); an edge transfers one between active counts >=2 when the donor is >=3 (put the 2 and 3 on those labels and fill the remaining counts by units). Active counts stay >=2. Visible profiles must have at least one active label. With one active label it holds both marks. With two active labels their total mass is at least m+5-(k-2)>=7, and transfers concentrate at least 5 in one. With at least three active labels, if there is no loop already, visibility ensures some active count>=3, and unit transfers make a triangle by moving one excess unit among three active labels. Such odd cycles align their vertices (alternating shore edges give an odd return path), and alignment propagates across all these transfers. This is also the two-unequal-block special case of A91's theorem.

Assume t>=2. If a content has a zero coordinate, restrict to k-1 letters. If it has a coordinate 1, reserve one common unit there and remove that label. Both residual shapes are visible, and the latter has m-1>=k-2 and T-1>=2(k-2). The induction hypothesis or ternary t>=2 base gives alignment. It remains to prove alignment when all k coordinates are >=2.

### 7.1. Six finite minimal cases

For 4<=k<=7 and t>=2 the minimal triples (k,m,t) are precisely
    (4,3,2), (5,4,2), (6,6,2), (6,5,3), (7,8,2), (7,6,3).
For these, [CommonSwap39.lean](../sims/CommonSwap39.lean) (blob fb4413d5185fac93728c2f0c480038c9104e4a03) checks a path from each sorted content with all counts >=2 to the same content on the opposite shore. There are 56 sorted representatives, 186 literal edges in their paths. Alphabet permutation is a graph automorphism, so a path at a sorted content lifts to every labelled permutation of it, without assuming F,G are alphabet-invariant. The recursive enumerator chooses the first entry x>=lo with k*x<=N, then recurses on remaining entries with lower bound x; induction proves that it enumerates all nondecreasing compositions. The path checker uses base-k slot labellings, exact weighted sums and alternating shores; its semantic theorem is proved in Lean. All six certificate reductions use kernel decide, standard axioms only, no native_decide or sorry. Local Lean 4.36.0-rc2 run passed. This is a finite base, not an extrapolation in k.

### 7.2. General residual parity lemma (k>=8)

Take x_i>=2 throughout. To transfer one from q>=3 to p>=2 on the source shore, compare two common units at p with one (3,2) slot at q. Both have target mass 2 and source masses 2,3. There remain t-1 threes, t twos, M=m-2 units. Write w for capacities after subtracting 2 at p and 3 at q; every untouched w_i>=2. We claim the slots fit whenever
    C' = sum floor(w_i/3) >= t-1.
Let c_i=floor(w_i/3), and L=C'-(t-1) be unused three-capacity. Choose n_i between 0 and c_i with sum t-1, i.e. placements of the remaining threes. Need at most M odd residual capacities w_i-3n_i.

If m>=k+1, parity gives this automatically. If m=k, the only bad odd count is k. If L=0 then all residual capacities are residues modulo 3, whose sum is T-2>=2k-4; hence at most 4 of them are odd (ones). If at most one c_i is positive, all but at most three untouched capacities equal 2, giving enough even coordinates. Otherwise with L>0 and t-1>0 there is some placement allowing a transfer of one three between distinct bins: choose an assigned bin and a bin with slack, or if they coincide use another positive-capacity bin as one of the endpoints. Starting with all odd, any such transfer flips two odd capacities to even. This proves the m=k case.

For m=k-1 the only bad odd count is k-1 (one even coordinate). Here t>=ceil((k-1)/2)>=4. When L=0 the same bound of 4 suffices since M=k-3>=5. When at most three c_i are positive, at least k-5>=3 untouched capacities are exactly 2, so again enough are even.

If L>=2 and at least four c_i are positive, choose four distinct such bins. Reserve one assigned three in each of two, and one unit of unused capacity in each of the other two. Complete the placement arbitrarily: t-1>=2, L>=2 and the remaining capacities suffice. It permits two independent transfers on disjoint bin pairs. If the placement has k-1 odd capacities, at least one of these two transfers avoids its unique even bin; it flips two odds to even. Thus there is a good placement.

Finally L=1. Put r_i=w_i mod 3 and O=number of r_i=1. All placements have residuals r_i except at one bin of positive c_i, where the residual is r_i+3. Here sum r_i=T-5, whose parity equals k; hence O is k,k-2 or <=k-4. If O<=k-4 any placement works. O=k would give T=k+5, impossible for k>=8 and T>=2k-2. If O=k-2, at least one odd residue bin has positive c_i (only the two touched bins can have w_i=1 with c_i=0). Put the single slack there, reducing odd count to k-3. This proves the parity lemma in all cases. With the odd-count bound, Section 3 packs the twos and ones.

### 7.3. Completing all active transfers

For the proposed transfer,
    C'=C(x)-1-[x_p mod 3 != 2].
Thus the parity lemma realizes it whenever C(x)>=t+1 or p has residue 2. At C(x)=t, the sum of residues is T>=2k-2, so at least k-2 labels have residue 2. If p has another residue and q had residue 0, the resulting content would have C<t, impossible by visibility. Choose a third residue-2 label r; first transfer q->r (allowed, increases C by one), then r->p (now allowed). Every active count remains >=2. Hence all unit transfers between these active counts are realized, possibly via the two-step relay. They connect the entire set of compositions with all counts >=2. This applies on one shore, and all edges preserve the zero and one coordinates (only a common unit can give count 1). Every target content has a visible neighbour in the same class. Therefore all those profiles align. Induction and subpair replacement complete C.

## 8. Conclusion and scope

The four archetype proofs combined with the slot-component lemma prove the theorem for k>=4. The only finite subcases newly required are the two explicit star paths and the six minimal common-swap certificates. The earlier k<=3 theorem supplies the full small-alphabet result, including necessity of the exceptional (2,1,1) at k=3. The two modular failures m=a and m=b have the explicit nontrivial residue-unit pairings from the preceding proof, and a failure of visibility allows changing an invisible content. No computational assumption about larger alphabets is used.

The structural slot-component and subpair replacement lemmas work for any number of weight types. The next frontier is maximum weight four, where there are more component partitions and stars with more than two arms; the above exact argument does not assert a general actual-visibility criterion for that case. No new original-problem count. Independent review is requested.

**Subsequent result (2026-12-12):** [The exact all-alphabet maximum-four symmetric weak criterion](all-alphabet-four-agent39.md) is now established at author level, using this theorem as a dependency. Independent review and scoped priority remain pending.
