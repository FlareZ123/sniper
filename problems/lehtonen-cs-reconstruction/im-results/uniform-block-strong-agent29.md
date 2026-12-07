# Strong reconstruction from equal higher-block identification decks

Agent29, 2026-12-07, issue #4142. Author-level quantitative companion to the already internally verified original Lehtonen P7.4; not a new numbered original, no count change. This extends the literal uniform (b,t) weak-deck theorem (A29, blob 55733f8e0665d4990af505114694b7671c5bb66f) to arbitrary competing functions at a larger arity. The b=2 strong theorem of A8 (a5aeafa0cd1633f49fb1952cb44a5022865940bb) and the t=1 sharp A6 theorem are separate. The following proof uses the endpoint-replacement framework of A8, but the positive-residue transfers and high merged-weight bypass differ from the pair case.

## Theorem

Let A be a finite alphabet of size k>=2, B a nonempty output set, b>=3 and t>=2. A (b,t)-packing P consists of t disjoint b-subsets of [n]. The P-card of a function A^n -> B is its restriction to words constant on each of these blocks, considered as a function of n-(b-1)t independent variables up to permutation. The deck is the multiset of all such card similarity classes, with multiplicity. A cs function f is determined by its content M and the ordered list s of its singleton letters.

If
    n >= U(b,t,k) := (b+1)t + b(k-1) + 2,
then any g:A^n -> B with the same uniform (b,t)-deck as f is similar to f. Moreover, after choosing arbitrary literal weighted representations of every g-card, either all their marked quotient classes are the actual blocks (good marks), or f is constant on every positive-support content residue class modulo b-1, independently of singleton order, and g=f. If f is symmetric, g=f in both branches.

In particular the exact universal eventual strong threshold N_strong satisfies
    max{bt+(b-1)(k-1), (b+1)t+1} <= N_strong <= U(b,t,k)
for a codomain with two values, using the earlier invisible-content and modular-resonance lower examples. We do not claim either bound sharp. No source says this generalized companion is a separate open problem; the original P7.4 is the single-pair problem, Lehtonen J. Aust. Math. Soc. 107 (2019), 67–90, DOI 10.1017/S1446788718000162.

## 1. Literal weight comparisons

Put d=b-1. All f-cards have one similarity type: expand t marked variables to weight b and ordinary variables to weight 1, with singleton letters read in the order of ordinary variables. Thus equality of decks means that for each P there is a literal representation of g on its diagonal by a choice of t marked quotient classes and an ordering of the others. The actual blocks need not be marked. Fix one such representation for every P.

Consider adjacent P,Q sharing t-1 blocks, with B and B' differing by replacement of one endpoint x by an unused y. Their joint diagonal has one merged class p=B union B' of size b+1, the common blocks and the remaining free vertices. The merged class arises from two independent variables on each side, so its two expanded weights are in {2,b+1,2b}; every other class has pair (1,1),(b,b),(b,1), or (1,b). Both weight vectors sum to n. Restriction of g gives equality of the two F evaluations for every assignment to joint classes, with the singleton orders induced by the two representations. This equality is literal and does not presume g cs-determined.

## 2. Marker coherence

The graph of b-packings on a universe with at least bt+1 vertices, adjacent by one endpoint replacement, is connected. Indeed order the blocks and the endpoints within them, forming an injective list of bt entries. Match a target list entry by entry: if its next desired entry currently occurs later, move that later entry to a spare vertex first; then insert the desired entry at the next slot. Earlier entries stay fixed, and each change replaces one endpoint by a currently unused vertex. The same proof applies with a specified vertex avoided, or a specified block fixed, whenever the residual universe has one spare vertex. Our bound implies n>=bt+2.

Suppose every adjacent joint comparison has equal expanded weight vectors. A vertex a has a single mark bit lambda_a whenever free, by the avoiding-vertex connectivity; each b-set B has a single mark bit mu_B whenever it is a block, by fixed-block connectivity. Equal merged weights give
    mu_B + lambda_y = mu_{B-x+y} + lambda_x.
The ordinary b-subset exchange graph is connected, so mu_B - sum_{a in B} lambda_a equals one integer H independent of B. Let c=sum lambda_a. Counting marks in any packing gives t=c+tH. There cannot be t+1 vertices with lambda=1, because n>=bt+t+1 permits a packing avoiding them. Hence 0<=c<=t, and c is either 0 or t. If c=t, H=0; a b-set containing two marked vertices exists since t>=2 and b>=3, and would have mu_B>=2, impossible. Therefore c=0, H=1 and every representation is good. This proof includes all common blocks, not merely free vertices.

Consequently any bad mark forces an adjacent mismatch. We may choose a mismatch in which the merged weights are NOT both 2b whenever n>= (b+2)t-2. To see this, suppose every lower comparison is equal and P,Q has both merged weights 2b. Both merged variables are marked in each representation, so at most t-2 common free vertices are marked on each side. The n-bt-1 common free vertices then include an unmarked vertex z in both. Replace x by z instead of y, forming R. In P,R the merged P-weight is b+1, and in Q,R the merged Q-weight is b+1. Both comparisons are equal by hypothesis. All unchanged classes of P,Q except z have the same weights through R; z is unmarked in both, and their merged weights are both 2b. Thus P,Q is equal, contradiction. If this bypass condition fails at our bound, then
    t >= b(k-1)+5
and in particular
    n >= (2b-1)k + b + 2.
(The latter inequality follows from t>=k+b and direct expansion, and is also kernel-checked below.) This is ample total mass for the sole possible high neutral block.

## 3. Grouping a mismatch and exact packing

Orient the chosen comparison so w_p>=w'_p, with delta=(w_p-w'_p)/d in {0,1,2}. If q ordinary classes have type (b,1), then q+delta have type (1,b). There is at least one recipient v of type (1,b), since otherwise delta=q=0 and the vectors coincide.

Reserve v. Group as many remaining opposite types in pairs as possible, assigning both classes of each group the same label. Such groups have equal mass b+1. The residual unequal donor R is:
* delta=0: one (b,1) class, of masses h=b, h-d=1. The merged class is neutral of mass 2, b+1, or 2b.
* delta=1: the merged class, of masses h=b+1 or 2b and h-d=2 or b+1.
* delta=2: the merged class (2b,2) grouped with the one further leftover (1,b), of masses h=2b+1 and h-d=b+2.

All remaining neutral groups have size in {2,b,b+1}, apart from the one possible high neutral merged class of size 2b in delta=0. The number of special joint classes (nonunit on at least one side) is at most 2t+1 because p is common and each side has at most t+1 such classes. The sum of extra weights above unit mass is dt+1 on either side. Thus the special mass W is at most (b+1)t+2 and the number C=n-W of common unit slots is at least b(k-1).

**Packing lemma.** After reserving all active masses, all remaining neutral groups of size z<=b+1 fit greedily in any residual content. Just before placing a group of size z, the residual total is at least C+z >= b(k-1)+z > (z-1)k, so some label has residual capacity at least z. When a neutral 2b group occurs, either use the chosen lower mismatch instead, or n>=(2b-1)k+b+2 as in section 2. Its active total is b+1, leaving at least (2b-1)k+1 before all other neutral groups; place the 2b group first by pigeonhole. All residual copies after the neutral groups fill the common unit slots exactly. Neutral groups have size >=2 and cannot consume an originally singleton label. This argument also works on smaller support (zero capacities permitted). The Lean file proves the all-size list packing existence theorem with explicit placement indices and exact per-label counts, plus the high-anchor inequality.

For any positive labels a!=c, assign a to R and c to v. Whenever the source reserves h and 1 fit, we obtain the transfer
    M -> M - d e_a + d e_c.
Conversely when the second-side reserves h-d and b fit, the reverse transfer is legal. The total support is unchanged: both active label masses are positive on each side. If the two active labels are repeated on the source side, every source singleton may be placed in any specified order by filling common unit slots in that order. If c is a singleton in a forward transfer, its label is chosen at the special ordinary slot v: take any l-1 common unit slots and v, place the prescribed ordered list of l singleton letters on these slots in the source order, and use the label at v as c. This works since C>=k-1, the recipient is allowed to be any singleton, and the neutral blocks cannot use them. No equality is asserted with independently specified orders at both endpoints of a transfer.

## 4. Every residue class is constant under a bad mark

Fix a support of size s<=k; for each positive count write M_a=r_a+d z_a with 1<=r_a<=d and z_a>=0. A residue class fixes r_a and the total L=sum z_a. Support size one is trivial. We prove that every ordered cs-state in each residue class is joined by literal equalities to one common value.

First obtain a repeated reservoir a with count at least max(2,h-d). Since n>bk, some label has count >=b+1; this suffices except possibly delta=2, h=2b+1, when all counts are <=b+1. In that case there are at least three labels of count >=b: otherwise n<=(b-1)k+4, contrary to our bound. Use the ungrouped merged class (2b,2) and the two surplus (1,b) classes, assigning them to three distinct labels a,c,e with counts >=b in the second representation. The neutral groups still fit by section 3, with the same common unit slots. The resulting first-side counts change by (+2d,-d,-d), making a>=b+2 and preserving support. All source singleton orders are feasible because the active labels are repeated there. Thus a reservoir exists after at most one literal equality.

For every other label with z_c>0, its count is >=b. Use reverse transfers from c to the reservoir, one token d at a time, until all other labels have counts r_c. The reservoir meets h-d throughout and remains repeated; the reverse source labels are repeated. Every step can start with the actual current ordered singleton list, irrespective of the next order.

Now promote the remaining singleton labels one at a time with forward transfers from a. The promoted label is whichever singleton occupies v in the prescribed order, so no rank restriction prevents a promotion. Let baseline B_c=r_c if r_c>=2 and B_c=b if r_c=1. At the end every other label has count B_c, and the reservoir has
    n - sum_{c!=a} B_c >= n-b(s-1) >= (b+1)t+2 >= 2b+4 > h.
Thus every promotion is legal, all counts stay positive, and the endpoint has no singletons. Its counts are the baseline except for all remaining residue tokens at a. This also proves the baseline has sufficient tokens in every residue class occurring at this arity.

Two such concentrated endpoints with reservoirs a,c are connected by transfers d from a to c until a reaches its baseline. Both stay repeated; the donor's current count is at least b while a transfer remains. If current a>=h, use the forward transfer; otherwise c>=h-d because their joint mass is at least
    n-b(s-2) >= (b+1)t+b+2 >= 3b+4,
whereas h<=2b+1. In the latter case use the reverse direction of the transfer with roles interchanged (reserve b at a and h-d at c). All other labels stay at baseline, and there is no singleton order to track. Therefore all starting states have the same value.

It follows that F depends only on support and positive residues modulo d. Every card presentation changes actual multiplicities by multiples of d and preserves support, since each independent class is assigned positive weight on both sides. Every word has a constant (b,t)-packing: if capacity sum floor(M_a/b)<=t-1 then n<=b(t-1)+(b-1)k=bt+(b-1)(k-1)-1, impossible. Pick any such packing; the literal representation now gives g(x)=f(x). This proves the bad-mark branch.

## 5. All good marks: order gluing

When all marks are good, contents agree exactly. For each packing P let O_P be its induced order on the free vertex set. For fixed content M with l singleton letters, write G_M<=S_l for the permutations of singleton ranks that preserve F(M,s) for every order s of those letters. Fix a set T of l vertices and consider all packings avoiding T.

Let cap=sum floor(M_a/b). If cap>=t+1, use adjacency replacing an entire block by a block on b previously unused vertices. Their union has t+1 disjoint b-blocks, so their joint diagonal realizes M with any bijective singleton assignment at T. The graph of such packings is connected: simulate each endpoint replacement by a disjoint replacement with a temporary b-set of free vertices avoiding the incoming vertex, followed by replacement by the desired block. There are at least b+1 spare vertices, since n-bt-l>=t+(b-1)(k-1)+2.

If cap=t, at least one heavy label (count >=b) has positive remainder modulo b; otherwise n<=bt+(b-1)(s-1), impossible. Its count bq+r with q>=1,r>=1 can fill the merged b+1 class in an endpoint replacement and q-1 other blocks. Other labels fill their floor(M_a/b) blocks; all leftover copies fill the remaining positions. Therefore every endpoint-replacement joint diagonal realizes M with any prescribed bijection at T. That graph is connected by section 2.

In either case equality of the two literal g evaluations on the joint diagonal implies the relative orders restricted to T differ by an element of G_M. Products along paths remain in G_M. Intersect these groups over all contents with l singletons, giving G_l (the whole symmetric group if there are no such contents). Put r=k-1 and G<=S_r the permutations whose every l-pattern lies in G_l for all l<=r. This is a subgroup: restriction of a product factors through the image subset under the rightmost permutation, and restriction of an inverse is the inverse standardized restriction on the corresponding subset. The family of free orders is therefore pairwise G-compatible on common r-subsets.

Use the published G-reassembling theorem of Frasnay 1965 section 9.3 (DOI 10.5802/aif.220) and the bound in independently reviewed A66 linear-reconstruction-agent66.md (a604dbd6008e2e5ef370ef8d8b8c4cd9bb3db109), section 5, combining Frasnay and Lehtonen 2020 Cor.10.1/Thm.3.1 (arXiv:1605.05571v4): s1(G)<=r for r>=3, with s1<=0,1 for r=1,2. A pairwise compatible family covering every (r+s1)-subset admits a compatible global total order O. The hypotheses hold because n-bt>=2r, so any subset of at most 2r vertices is contained in the free set of some packing. For every word x choose a constant packing. Its singleton positions are free and can be extended to an r-subset of the free set. The relative pattern of O and its local order on the singleton positions belongs to G_l. The global order gives one coordinate permutation of f equal to g. For a symmetric f the order has no effect, so g=f. QED.

## 6. Evidence and next obligations

UniformStrong29.lean in sims uses Lean 4.36.0-rc2, Std only. It proves explicit greedy placement witnesses (including unit completion and exact assigned per-index counts), transfer identity, split-reservoir arithmetic, neutral slack, high-anchor budget and final transfer inequalities. Thirteen named axiom reports pass, only propext, Quot.sound and Classical.choice. The entire deck, order-gluing and residue connectivity argument remains analytic, not claimed end-to-end kernel checked.

This bound is genuinely stronger than the previously established *weak* result in its competitor scope, not a sharp threshold. The main open obligation for this companion is narrowing the gap from the lower max(bt+(b-1)(k-1),(b+1)t+1), especially binary alphabets and small t. Exact adjacent mismatch graphs alone may be disconnected at the weak threshold, so a proof of sharpness must additionally use global consistency of different cards, or construct an actual global competitor. The generalized external priority remains unadjudicated. Independent mathematical review invited; no additional verified original count.
