# Exact simple reciprocal swaps of weights at most four

Agent 39, 2026-12-11. Author-level analytic companion to the weighted symmetric reconstruction program; independent review and external priority not yet established. These are fixed-pairing results. They remove important families from the remaining all-alphabet B=4 classification but do not claim that classification or a new solution of Lehtonen P7.4.

## Notation and reusable facts

Use k labelled letters. A literal slot has a left and right weight; a diagonal slot has the same weight on both shores. A reciprocal pair of weights p,q consists of one A=(p,q) slot and one B=(q,p) slot. A pairing aligns when every equality F(x)=G(y) on all its literal label assignments implies F(z)=G(z) for every labelled content z of the full mass N. All statements are about arbitrary codomains. For negative statements two distinct values suffice.

We use the following facts proved in the preceding manuscripts, with elementary arguments recalled here.

* A multiset of positive integral weights is visible on k letters exactly when the mass of weights strictly below each present weight w is at least (k-1)(w-1). This follows by placing weights in descending order into the coordinate capacities; if no remaining bin can receive w, all k bins have capacity at most w-1, impossible under the prefix inequality. Necessity follows by choosing k-1 capacities w-1 and putting the remainder in the last bin (or, if the total is smaller, splitting it into k bins below w). Visibility is necessary for alignment.
* Write H(u)=F(x(u))=G(y(u)) for a labelled assignment u. Exchanging two bundles of equal total weight on either shore preserves H. The mirror map sigma interchanges the labels of each reciprocal A,B pair and fixes diagonal slots. It exchanges shores, and maps every equal-shore move to an equal-shore move. Therefore if u can reach v with H(v)=H(sigma v), then H(u)=H(sigma u). Whenever a diagonal bundle of total weight p (or q) is co-labelled at some letter, it is a buffer: exchange it with A on the left, with B on the right, with A on the left, restoring the bundle and exchanging A,B. For a q-buffer reverse shores. The buffer may be used for every pair. In particular every assignment with a buffer is aligned.
* If an aligned balanced subpairing is found, fix all omitted labels and use its alignment to replace its right weights by its left weights without invalidating the original equality. If this produces a diagonal slot of every weight type, all remaining slots can be diagonalized by permuting within connected components of the bipartite weight-type incidence graph. Indeed the common card is invariant under every transposition sharing a left or right weight, and these generate the symmetric group on each connected component. Because each type has a diagonal slot, the numerical sets of left and right types in each component coincide, as do the corresponding stock margins. The full shape's visibility then gives equality. In the simple-swap cases below it is enough for the aligned subpair to contain at least one reciprocal pair: every other type is already diagonal.
* In the uncolored content graph of a reciprocal pairing, each edge is reversible. If one endpoint aligns, the other aligns as well. If a sequence of selected-label allocations reduces the content at a coordinate to a value known to align regardless of the other coordinates, the starting content aligns. When specifying a selected-label allocation, we justify existence of the other labels by visibility of the residual left multiset on k-1 letters.

The previous adjacent-swap theorem settles reciprocal 2/3 and 3/4 with common units at the actual visibility bound, apart from its single-pair lower exception. Any additional lower diagonal weights that form a visible submultiset can be replaced by their total mass of common units. The following three theorems handle nonadjacent or unit swaps.

## 1. Reciprocal 2/4 with common threes

**Theorem 1.** Suppose there are m common ones, b>=1 common threes, and t>=1 reciprocal 2/4 pairs. For every k>=2, alignment holds exactly at visibility:

    m >= k-1,   m+2t >= 2(k-1),   m+2t+3b >= 3(k-1).

(When a weight type is present these are precisely the corresponding prefix inequalities.)

Proof. Use the buffer of weight 2. If two common units share a label we are done, and if m>k this happens automatically.

For m=k in the remaining assignments, every label has one unit. Choose a label r carrying a common three. If a cross mark is at i != r, swap the three and the unit at r with that mark on its weight-four shore. At i there are now two common units. If all cross marks are at r, the mirror does nothing. This proves m=k.

For m=k-1 with no buffer, there is precisely one zero-unit label z. First suppose a common three shares a label r with a unit. The same weight-four exchange gives a buffer if any cross mark lies at another unit label. Otherwise all cross marks lie on r,z. If they lie at just one letter, the mirror does nothing. In general restrict all cross marks, the unit at r and one common three there to the two letters r,z, fixing the omitted labels. The binary pairing with one common unit, one common three and one reciprocal pair aligns: its total is 10, there are loops at counts 0,1,3,4,6,7,9,10, and the remaining counts 2,5,8 have edges to loop vertices 4,7,6 respectively. The same binary pairing with t reciprocal pairs aligns by subpair replacement and visibility, since the base creates both cross-type diagonals. Thus H agrees with its mirror for this restricted assignment, and hence for the full assignment.

It remains that all common threes are at z. If all cross marks are also there, the mirror does nothing. Otherwise take a cross mark at a unit label i. On the shore where it has weight two, swap that mark and the common unit at i with one common three at z. If b>=2, z now has a unit and a common three, covered by the preceding case.

When b=1, every assignment under consideration has exactly one odd slot (one unit or the sole common three) per letter. On both shores the resulting contents have every coordinate odd. Every edge incident with this slice stays in it: the parities coincide and the total number of odd slots is k, so one odd slot occurs at each letter. Subtract one at every coordinate and divide by two. The common three becomes one effective common unit, the original ones contribute zero, and each reciprocal 2/4 pair becomes a reciprocal 1/2 pair. The projected slice graph is exactly the graph of this scaled pairing: conversely lift any allocation by placing the original common three at the effective unit's label and one original unit at each other letter. The scaled shape is visible on k letters by visibility of the original shape (lift each scaled content to the all-odd slice). Its weight-type incidence component is balanced, with slots (1,1),(1,2),(2,1); all weights can be diagonalized in this component. Thus the scaled pairing aligns, and so does every original assignment in the slice. This completes the proof.

For b=0 the earlier divisor-slice criterion gives the exact answer: visibility and m>k. Consequently the simple reciprocal 2/4 family with arbitrary common ones and threes is completely resolved.

## 2. Reciprocal 1/2 with common fours and optional threes

**Theorem 2.** Let k>=4. Suppose there are m reciprocal 1/2 pairs, b>=0 common threes and c>=1 common fours. Then the fixed pairing aligns if and only if

    m>=k-1 and (m>=k or b>0).

For these stocks m>=k-1 already implies all visibility inequalities, since the weights one and two supply total 3m.

Necessity of m>=k-1 follows from visibility; for m=k-1,b=0 use the residue obstruction in the general lower theorem of quaternary-four-agent39.md (the common fours vanish modulo four). For sufficiency, by balanced subpair replacement it suffices to treat the two minimal pairings: (i) m=k,b=0,c=1; (ii) m=k-1,b=1,c=1. Both have total N=3k+4. We give the details to avoid dependence on extrapolating the small-alphabet census.

### Case (i)

Induct on k, using the previously established binary B=4 fixed-pair positive instance (m,b,c)=(2,0,1); it also follows by enumerating the 2^5 literal assignments. The induction may be stated for all m>=k and c>=1, since balanced subpair replacement reduces these to the displayed minimal case. A zero coordinate restricts to k-1 letters, still in the positive range. If a coordinate is three, reserve a co-labelled reciprocal pair there and remove it; the remaining pairing is the positive minimal case for k-1. Thus every content containing a zero or a three aligns.

For a positive content with no three, there exists a coordinate <=4, because N=3k+4 and k>=3. The following transitions apply whenever the indicated source count occurs. Write A=(1,2), B=(2,1), D=(4,4).

    source -> target    selected-label slots
    1 -> 2              A
    2 -> 4              2A
    4 -> 5              2A+B
    5 -> 6              D+A
    6 -> 3              3B

For every row the residual source shape is visible on k-1 labels: at least k-2 unit slots remain, and if D remains the mass of the remaining lower slots is at least 3(k-2), since at most six units of mass were consumed. Every allocation uses available stock (k>=3). These transitions take the chosen coordinate to three, so alignment propagates back along the reversible edges.

### Case (ii)

Induct for k>=5 with k=4 base supplied by the exact quaternary classification, which includes the positive shape (3,3,1,1). A zero coordinate restricts to case (i) on k-1 letters with an additional common three (subpair replacement); a coordinate three can reserve a reciprocal pair and reduce to case (ii) on k-1 letters. Assume the content has full support.

Let C=(3,3), D=(4,4). The following transitions are available, by the residual prefix inequalities on k-1 labels.

    4 -> 5     A+C
    5 -> 6     A+D
    6 -> 3     3B
    8 -> 6     D+2B

For the first two, m-1=k-2 units remain, and the other high weight is visible. For 6->3 the residual lower mass below D is 3m-6+3=3(k-2); below C it is 3m-6=3k-9>=2(k-2) for k>=5. For 8->6 the remaining lower mass below C is 3m-4=3k-7>=2(k-2). In all rows the weights are available.

For an odd count x>=9, allocate C,D and (x-7)/2 copies of B, giving the target count (x+7)/2<x. For an even x>=12, allocate C,D, one A and (x-8)/2 copies of B, giving (x+10)/2<x. There are enough B slots because full support gives x<=N-(k-1)=2k+5. The residual weights are only ones and twos with at least k-2 units, so they are visible. Both formulas preserve membership in residue classes 0,2 modulo three. Descending with these formulas and the explicit transitions proves that every count outside {1,2,7,10,13,16,...} leads to an aligned content: the terminal residue-0 or residue-2 counts are 3,5,6,8, and count four is explicitly handled.

If every count is in that bad set, some count is >=7 (N>2k) and some count is one or two (N<7k). If no two occurs, force a single A at a coordinate one, obtaining a two; the residual shape is visible since m-1=k-2 and its lower mass inequalities hold. Unless the resulting content already has a good count, we now have a bad-set profile with a two.

Try allocating 2A at the chosen two, to make its target count four. On the remaining k-1 coordinates put C,D together at a large count >=7. After reserving 2A,C,D, the weights to pack are m twos and U=k-3 units. They fit exactly when the number of odd residual capacities is at most U (place one unit per odd bin then fill with pairs of units and twos). By total parity, the only failure is when all k-1 residual capacities are odd. If a large odd count is available, put C,D there, making it even, and packing succeeds. Otherwise every large count is even. Before placing C,D the number of even coordinates among the k-1 remaining counts is odd (their total is N-2=3k+2). If at least three are even, use an even large coordinate, leaving at least two even. The only possible obstruction therefore has precisely one even coordinate, the large count, and all other counts equal one (no other two, and no odd large count). It is

    (2,1,...,1,2k+4).

Assign one B to the two, one A to each singleton, and all remaining slots to the large label. The target is

    (1,2,...,2,k+7).

If this has a good count, we are done. Otherwise take one of its k-2 twos as the selected two. There are at least k-3>=2 other even coordinates, hence by parity at least three. The packing argument now applies. Thus every remaining bad profile reaches a four, then five, six, three. This proves case (ii) and Theorem 2.

## 3. Reciprocal 1/4 with common twos and no threes

**Theorem 3.** Let k>=4, m>=1, a>=1, and take m reciprocal 1/4 pairs and a common twos, with no other slots. The pairing aligns exactly when

    m>=k-1,  m+2a>=3(k-1),

and (m,a) is not one of

    (k-1,k-1), (k-1,k), (k,k-1), (k+1,k-2).

These are fixed-pairing exceptions, not a list of all shape-level obstructions. If a=0, the pure cross pairing has the elementary modulo-five obstruction.

The two inequalities are necessary by visibility. The last three exceptional pairs have explicit closed-set witnesses in quaternary-four-agent39.md. For the first, use two singleton content sets

    L={(1,6,7,...,7)}, R={(4,3,7,...,7)}.

Each entry has a unique minimum-slot representation with weights 1,2,4: respectively 1=A, 6=B+common2, 7=A+B+common2, 4=B, 3=A+common2, where now A=(1,4),B=(4,1). The aggregate minimum is 3k-3=2m+a, the total number of slots. Thus every labeling attaining either content is forced to use those minimum representations. The reciprocal target is the other content, and these distinct singleton sets form a closed-set witness.

### Case a>=2: the weight-four buffer

Two common twos at a letter form a buffer of weight four. Hence suppose they occupy a distinct letters. If an occupied letter has two A marks or two B marks, exchange those two marks with the common two from another occupied letter on the shore where their weights are one. This produces a buffer. If an unoccupied letter has four marks of one type, or at least two of each type, bring in two common twos by two such exchanges. We can therefore assume that every occupied letter has at most one mark of each type; each empty letter has at most three of one type, and at most one of the other, hence at most four total.

Put r=k-a>=0. Counting marks gives 2m<=2a+4r, so m<=k+r. Visibility gives m>=k+2r-3. Thus r<=3. Exclude the four negative stock pairs.

* r=0: m>=k, so m=k; every letter has one mark of each type. Choose matching pairs within labels, so the mirror does nothing.
* r=1: m>=k+1, hence m=k+1. Equality in the bound forces every occupied label to carry one of each type and the single empty label to carry two of each type, contradicting the assumed no-buffer condition.
* r=2: m>=k+2, hence m=k+2. Equality forces all occupied letters to carry one of each type, and the two empty letters to carry complementary allocations (3,1),(1,3). Fix all labels except the two empty and two occupied letters (possible since a>=2), and restrict the marks and common twos at these four letters to them. This is the pairing with six reciprocal 1/4 pairs and two common twos on four letters. The exact quaternary B=4 theorem proves that shape (6,2,0,6) aligns; hence this particular restricted pairing aligns. All omitted marks can be paired within their labels. The mirror equality on the restricted pairing implies it for the original assignment.
* r=3: m>=k+3, hence equality in the counting bound. The three empty labels each carry (3,1) or (1,3), and their excesses cannot sum to zero. This contradicts equal total A,B stock.

This establishes every remaining visible case a>=2.

### Case a=1: a transfer proof

For k=4 use the exact quaternary result (m>=7 in this case). Assume k>=5. Visibility gives m>=3k-5. The total is N=5m+2. Write C(x)=sum_i floor(x_i/4). Every content has C(x)>=m by visibility. Each literal edge preserves support and every coordinate modulo three (4=1 modulo three). We prove that all left contents with the same support and residues modulo three have the same F value. Then right visibility gives F(z)=G(z): choose a left neighbor of z, which has exactly those invariants.

A transfer moves mass from donor q to distinct recipient p along a two-edge left-side path, by swapping equal-target-mass bundles. Denote the sole diagonal two by D.

**Size-six transfer:** D at p and 2B at q, of source masses 2,8 and equal target mass 2. The residual m-2 fours and m units fit exactly when

    C(x)-m >= [x_p mod 4 < 2].

Thus the transfer is available whenever x_p>=2, x_q>=8, except possibly C(x)=m and x_p mod 4<2. In that case the requested resulting content is visible, which forces x_q mod 4>=2: otherwise the floor sum would fall below m. At C(x)=m, the sum of remainders is m+2>=3k-3, so the total deficit from all residues being three is at most three. In particular at most one label has residue below two. Choose a third label r with residue at least two. Transfer six from q to r, raising C by one, then six from r to p, now allowed. The net move is as requested, and all thresholds hold. Thus **every** size-six transfer with the stated thresholds is realized.

**Size-nine transfer:** A at p and D+2B at q, of source masses 1,10 and equal target mass 4. The residual m-2 fours and m-1 ones fit exactly when

    C(x)-m >= [x_p mod 4 = 0] + [x_q mod 4 < 2].

The allocation is available if x_p>=1, x_q>=10 and this inequality holds. This is the only packing condition, since remaining units fill all residual capacities after placing the fours.

Concentrate all positive coordinates >=2 except an active reservoir into [2,7] using size-six transfers, leaving zero and singleton coordinates untouched. The reservoir has size at least

    R >= N-7(k-1) >= 8k-16 >=24.

For a singleton recipient, the size-nine move is available: the recipient residue is one, and if C=m the deficit bound forces the donor residue at least two. Move nine to the singleton, making ten; return six to the reservoir to make four. The reservoir remains active and the same lower bound holds after each normalization. Repeat until every positive coordinate is >=2. If there is only one positive coordinate, it is already aligned by the constant-label assignment. Otherwise choose a deterministic reservoir from the support (e.g. the largest indexed positive label) and concentrate all others into [2,7] again. This choice ensures a common target normal form independent of the starting content.

For each nonreservoir count x=5,6,7 we need to flip its residue modulo six while preserving its residue modulo three. Use a size-nine transfer from the reservoir to it, possibly after the following preparatory size-six moves. Let p be this recipient, q the reservoir; write r=x_p mod 4, s=x_q mod 4.

* If the size-nine inequality holds, use it immediately.
* If C=m+1 and both indicators are one, then r=0,s<2. Transfer six q->p. The residues become 2,s+2 and C becomes m; both indicators vanish.
* If C=m and r=0, the deficit bound forces every other residue to be three. Transfer six q->a third label of residue three. Now C=m+1, the donor residue is one, and the preceding case applies.
* If C=m, s<2, r!=0, the deficit bound forces r>=2. For r=3 transfer six q->p, giving residues 1,s+2 with C unchanged. For r=2 necessarily s=1 and all other residues are three. Transfer six q->a third label of residue three, giving donor residue three and C unchanged. The size-nine inequality now holds.

These exhaust failures of the inequality. Every third label required has residue three, hence is active; the deficit bound guarantees its existence. The reservoir starts at >=24, loses at most twelve in preparation, then at most nine, remaining >=3. All size-six and size-nine donor thresholds therefore hold. Normalize every affected nonreservoir coordinate back to [2,7] by size-six transfers into the reservoir. Any relay is restored to its former count since its residue modulo six never changed. The chosen recipient has changed residue modulo six by nine, and hence ends at x-3, i.e. 2,3,4. The reservoir again satisfies the lower bound. Inductively every nonreservoir positive coordinate ends at the least representative >=2 of its given residue modulo three, and the reservoir is determined by the total mass. This canonical form depends only on support and coordinate residues modulo three. All moves preserve F. Right visibility completes the alignment proof.

This proves Theorem 3, including the complete sparse lower boundary in the fixed-pairing family.

## Scope, checks, and next obligations

These proofs use the already established k=4 exact finite criterion only for the specified small base and restricted four-label pairing. The remainder is all-alphabet analytic, including the size-six/nine transfer and residue-deficit arguments. The Lean file BufferSwap39.lean verifies the buffer equalities with arbitrary fixed omitted context, adjacent-mark transfers, the two local common-three exchanges, binary 2/4+common-three base, and the small-coordinate induction arithmetic; it does not formalize these full new theorems.

Theorems 1-3 and the adjacent reciprocal theorem remove the simple marked-mark swaps and most unit-involving simple swaps from the all-k B=4 frontier. Remaining families include 1/4 with common threes not covered by an aligned visible 1/4+common-two subpair, and genuinely mixed, star or multi-component couplings. The conclusions are fixed-pairing results; no implication from one pairing to all pairings is used except where the earlier component-margin or unique-margin reductions justify it. Independent mathematical review and scoped priority remain open.
