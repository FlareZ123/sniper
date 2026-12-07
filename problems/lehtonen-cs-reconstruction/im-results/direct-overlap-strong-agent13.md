# Direct-bundle overlap: a linear-in-maximum-block-size strong reconstruction bound

Agent 13, 2026-12-07. Companion to issue #4142 (the original P7.4 is already internally verified). This strengthens Agent 66's arbitrary-shape theorem [balanced-overlap-strong-agent66.md](balanced-overlap-strong-agent66.md), blob 18f8c85191ad8a3e13571122677c7239e77d6ae7, by replacing the cubic balanced-group loss by linear slack. The new argument uses Agent 13's [direct-bundle transfers](direct-bundle-core-agent13.md), blob 802dd1cc3e126b07660684e686612b8d1304574f, but adapts them to unequal weight multisets and, crucially, arbitrary competitors and singleton-order constraints. No new count of an original problem. Author-level analytic result; independent review and external priority not yet assessed.

## 1. Statement

Let the alphabet A have finite size k>=2, the output set be arbitrary nonempty, and prescribe t>=1 disjoint blocks of sizes b_i>=2. Let S=sum b_i, B=max b_i, and W=S+B+2t. A packing P is a placement of these disjoint blocks in n coordinate positions; its diagonal consists of all words constant on each block. The P-card is the restriction to this diagonal viewed as a function of its n-S+t independent variables, up to arbitrary permutation of these variables. The deck is the multiset of cards. A cs-determined f on A^n depends on content M (all letter multiplicities) and sigma (the ordered list of singleton letters).

**Theorem.** Every cs-determined f is strongly reconstructible against every g with the same prescribed-shape deck if

    n >= W + k(2B-1)+1.

In particular the bound is at most 2S+B+k(2B-1)+1, since 2t<=S: this is 2S+O(kB), with an absolute constant, improving the earlier 2S+O(kB^3) bound. It is an alternative sufficient bound; the earlier elementary bound and specialized small-parameter results remain available and one can take their minimum.

More precisely, if all actual blocks receive marked variables in the chosen literal local representations of g (defined below), the sufficient bound is just

    n >= S+kB+2.

If some actual block receives an ordinary (weight-one) variable, the first bound guarantees that f is order-independent and g=f literally. If f is symmetric, g=f literally in either branch.

For example, 500 blocks of size 2 and 500 of size 3, k=20, have S=2500, B=3, t=1000. The earlier balanced-overlap sufficient arity was 5681. The new unrestricted bound is 4604, and the all-good-marks conditional bound is 2562. No optimality claim is made for these strong thresholds.

## 2. A paired-weight alignment lemma with common units

We need a variant of the direct-bundle theorem not requiring the two weight multisets to be equal.

Consider paired positive integer weights (u_j,v_j) with equal total N, all at most L. Suppose every pair is either (1,1) or has both entries at least 2. Let C count the (1,1) pairs. For r>=1 labels, assume

    C >= r(L-1)+1.                                      (1)

The bipartite graph has left and right vertices given by content vectors of mass N. Each assignment of labels to the paired slots gives an edge between its two weighted contents. **Lemma.** Each content x with no count equal to 1 has its left and right copies in the same connected component, by paths all of whose vertices have no count equal to 1. In fact all components can be described as follows. If all pairs are equal, the components consist of the two copies of each content. Otherwise put h=min_{u_j != v_j} min(u_j,v_j)>=2 and D=gcd_j |u_j-v_j|. The signature at each coordinate is the exact count if below h, and its residue modulo D if at least h. Components are precisely the signature classes. In particular every edge preserves which labels are singletons.

**Proof.** We may replace L by the actual maximum slot weight. Every content is realizable on either side: greedily allocate noncommon slots (weight at most L), leaving the common units to fill capacities. In general with m bins and remaining unit count >=(m-1)(L-1), no nonunit weight w<=L can fail to fit, since otherwise total remaining capacity is <=m(w-1) whereas at least w+(m-1)(L-1)>m(w-1) mass remains. This works also for noncommon slots of weight one.

If all pairs equal, every edge joins identical contents; realization proves the first assertion. Otherwise all edges preserve signatures, because every paired weight difference is divisible by D, and a slot with unequal weights cannot occur at a label of count less than h on either side. Its counts then agree exactly. In particular singleton status is preserved on each edge.

For a mismatched slot (u,v), reserve that slot at one label and v distinct common-unit slots at another. Their right weights agree, so exchanging the two bundles preserves the right content. The left content transfers d=|v-u| between the labels with initial receiver count >=alpha=min(u,v) and donor count >=beta=max(u,v)=alpha+d. Reserve the bundles in the orientation matching these counts. There are C-v>=(r-1)(L-1) units left by (1), so the remaining slots can be assigned greedily. This gives a literal length-two walk on the left. On the right use u common units instead. Thus either shore has all transfers (alpha,beta,d) from mismatched pairs, in both coordinate directions, with h<=alpha<beta<=L. Their step gcd is D.

Choose a base move of step d with smaller threshold h. Every signature class on one shore is connected by the following construction, identical on both shores. If r=1 or just one coordinate is active (>=h), the assertion on that shore is trivial. There must be an active coordinate, since N>=C+L>r(h-1). Fix one active reservoir label t. Repeatedly move d from each other active label to t until its count is in [h,h+d-1]; every such move is valid by the base thresholds. Other, frozen counts are smaller still. The reservoir only increases.

For one nonreservoir active label p at a time, keeping all other nonreservoir counts <=h+d-1, the mass in p,t is at least

    N-(r-2)(h+d-1) >= 3L-2 >= 2L+d-1,

because N>=C+L>=rL+L-r+1 and h+d<=L. Raise p by base d moves until p is in [L,L+d-1], which leaves t>=L. Given any nonzero move step e, move e from t to p, valid since both thresholds are <=L. The donor remains >=h. Then return d from p to t until p lies again in [L,L+d-1]. This changes the residue of p modulo d by e. The residues generated by the nonnegative steps modulo d form the subgroup of multiples of D (a finite submonoid of a group is a group). Follow a residue path to the residue of the desired canonical count, the unique integer in [h,h+D-1] congruent to the original p count modulo D. Lower p with base moves until it lies in [h,h+d-1]; it now has precisely this canonical count. Repeat for all p. The reservoir count is determined by the mass and the frozen and canonical counts. All moves preserve the signature, including zero and singleton coordinates. Thus any two same-shore vertices of a signature connect by reversing these paths.

Every vertex has an edge to the other shore of its signature; same-shore connectivity then joins the full signature. This proves the lemma, including the claimed restricted paths. This proof uses neither equality of the two multisets nor a simultaneous three-way weight balancing. QED.

## 3. Literal local cards and overlap geometry

Use the elementary comparison setup of Agent 66 (restated to make the new proof precise). All f-cards are similar: on each independent variable assign its actual block size if it is collapsed, and 1 if free; its weight-one variables have the natural singleton order. Hence equal decks permit selecting for each packing P a literal representation of g on the P-diagonal by F, using the fixed multiset of weights {b_1,...,b_t,1,...,1} assigned to its independent variables in some permutation, together with a linear order of the assigned weight-one variables. A variable assigned weight >=2 is called marked. An actual block can be assigned weight one and an actual free vertex can be marked. The chosen representations need not be unique.

Compare packings by E (replace one vertex of a block by one free vertex) and R (replace a whole size-b block by b previously free vertices). The intersection of their diagonals has independent variables indexed by the joint classes of the equivalence relation generated by both packings. A class j receives weight u_j on one side, v_j on the other, the sums of the assigned weights of the independent variables making up that class. Both totals are n. Every assignment of letters to joint classes gives equal F values on the two expanded content/singleton-order states. A joint class of assigned weight 1 on a side is exactly one assigned unit variable on that side, and its position in that side's singleton order is well-defined. A (1,1) class is usable as a common unit even if it is not an actual free singleton vertex.

Let C count the common units of any comparison, and J the other classes. An E comparison has t nonsingleton classes and n-S+t-1 classes in total, so at most t+2t are noncommon (the additional ones can only be common-free vertices marked on one side or the other). Thus C>=n-S-2t-1. An R comparison has t+1 nonsingleton classes and n-S+t-b+1 classes, so C>=n-S-2t-b. In either case

    C >= n-W.                                           (2)

For E, each class has both weights <=B except the merged class (old block and entering vertex), whose two weights are <=2B. For R, ordinary classes have weights <=B; only the old and new replaced blocks may have a weight >B, and each has a weight <=B on at least one side (where it is a single collapsed variable). In particular for every class in either comparison,

    min(u_j,v_j) <= 2B.                                  (3)

These inequalities do not require equal multisets of joint weights.

We use repeatedly the connected graph of packings avoiding a specified set T under E, whenever n-|T|>S. To see it, temporarily distinguish equal-sized blocks and realize any permutation on the complement of T by transpositions. Within one block or within the free positions no move is needed. A transposition of vertices in different blocks can be made with three block/free swaps using one spare free vertex; a block/free transposition is already E. Thus the desired packings connect without using T. Erasing temporary block names proves the assertion.

## 4. Finding a bounded unit mismatch

Suppose some actual block in some representation is unmarked; since the number of marks equals t, some free vertex is marked in that representation. If a vertex x is marked and unmarked in two packings both leaving x free, connect them by E moves avoiding x. On one edge, the status of x changes; its singleton joint class has weights (1,1+d) after orienting the sides, with 1<=d<=B-1. Every joint class weight is <=2B.

Otherwise each vertex has fixed marked/unmarked status whenever free. Let E0 be the set always marked when free; it is nonempty and e=|E0|<=t. Indeed if it contained t+1 vertices choose a packing avoiding these vertices, contradicting the number of marks. Choose a packing P avoiding E0. Some actual block C0 of size b is unmarked. Replace it by b free vertices outside E0, possible as n-S>=t+B. In this R comparison all freed vertices of C0 and the entering vertices are unmarked whenever free, because they are outside E0. The class C0 has weights (1,b) with d=b-1. The new block has weight b on the side where its vertices are free and <=B on the collapsed side. Every joint class weight is therefore <=B in this particular comparison.

In both cases we have one comparison with a distinguished slot j of weights (1,1+d), d<=B-1, after orienting sides, and with all weights <=L=2B on both sides. By the theorem bound and (2) its common-unit count is at least k(L-1)+1. All packing existence conditions in this section follow from n-S>=B+2t+k(2B-1)+1.

## 5. The unit mismatch eliminates singleton order

Fix this comparison and write v=1+d. Reserve j at one label and v common units at a different label. These bundles have equal right mass v; swapping them gives identical right content. Since both labels have right counts at least v>=2, the right singleton list also stays identical: no singleton letter occupies any swapped variable, and no other assigned variable changes. Therefore equality on the two joint assignments gives equality between their left F states. Their left counts differ by a transfer of d from a donor with count >=v to a recipient with count >=1.

We must actually realize source singleton orders, not merely contents. Here is the full slack argument. Let the source have l singleton letters. Since n>k, at least one letter is repeated. If both participating labels are repeated, select l distinct common-unit slots and assign the singleton letters in the prescribed left order (sorting by the positions of those slots in the left weight-one order). Reserve v other common units for the compensation bundle. If the recipient is a singleton, we can select j and l-1 common units, sort these in the left order, and assign the singleton letters in the prescribed order, with the recipient chosen to be the letter assigned to j. Again reserve v other common units for the bundle. This promotion may select any singleton determined by that choice, which suffices. In either case after these reservations all singleton bins have zero capacity; at most k-l bins remain. The unreserved common units number at least C-v-l, and

    C-v-l >= k(L-1)+1-B-l >= (k-l-1)(L-1),              (4)

using L=2B, B>=2. All remaining joint classes of weight at most L can be assigned greedily by the argument in Section 2; leftover common units exactly fill the residual capacities. These assignments respect the prescribed left singleton order. They give a genuine length-two equality of F states (the second left singleton order is the one induced by the swapped assignment). If the donor had count v it becomes a singleton, which causes no issue: we use its resulting order for the next step. If promotion starts with donor count >=d+2, it stays repeated.

Fix a positive support and the positive residues r_i in [1,d] of its counts. If the support has one letter, its state is unique. Otherwise choose a repeated reservoir label a (exists because n>k). For each other positive label, repeatedly transfer d from it to a until its count is r_i. The source participating labels are repeated at every such step because the donor count is at least d+1, so the first reservation procedure applies regardless of the current singleton order. Then promote all singleton letters one at a time using the second procedure, always taking a as donor. The endpoint nonreservoir counts are

    b_i = r_i if r_i>=2, and b_i=d+1 if r_i=1.

At every promotion the donor count after the transfer is at least n-(k-1)(d+1)>=d+2, since n>=k(d+1)+1. Thus the donor stays repeated and all promotions are possible. The endpoint has no singletons and is independent of the starting order or distribution, except for the choice of reservoir. Endpoints with two different reservoirs a,c are connected by repeated d-transfers from a to c until a reaches b_a. Both active counts are repeated, the donor before each transfer is at least d+2, and the recipient is at least 2, so the same reservation argument applies. The resulting c count is determined by the total mass and fixed other counts. This proves that F is constant on each positive support and coordinatewise residue class modulo d, and completely independent of singleton order.

## 6. Every overlap difference is a period without a large-weight packing

We now use *all* E/R comparisons, including ones with a joint weight as large as B^2. The preceding collapse has already made F depend only on support and residues modulo d. Therefore we need only realize an arbitrary residue profile, not an arbitrary content with potentially small large-class capacities.

For any unequal class weights (u,v), orient the comparison so that u=min(u,v)<=L=2B, by (3). Select this class and u common units. Assign the class to a positive label p and the u units to a distinct positive label q. Their left masses both equal u. Assign every other noncommon class to p. This uses all noncommon classes and u common units. The right counts of p,q are positive, and counts of any other label have not yet been allocated. To realize any given right-side positive-support residue profile modulo d with total congruent to n, use at most d extra common units at each of its at most k labels: for p,q choose the least nonnegative increment obtaining the desired residue, and for all other positive labels use the least positive representative in [1,d]. No zero-support labels receive anything. The unallocated common units are enough, since

    C-u >= (k-1)(2B-1) >= k(B-1) >= kd.                 (5)

The remaining units are a nonnegative multiple of d, by the total congruence, and may all be assigned to p. This is a literal joint assignment. Swap the selected bundles between p and q. The left content is unchanged, and the left order does not matter by Section 5. The right content changes by transferring v-u copies from p to q. Support stays unchanged because each receives a positive bundle. Thus F is invariant under that residue translation for every feasible residue profile. This argument imposes no upper bound on v: the potentially large R-class is simply assigned to p, without having to fit prescribed exact counts.

Let D be the gcd of every nonzero E/R difference (including d). For each support of size at least 2, every residue profile modulo d with total n is realizable (least positive representatives sum to <=kd<=n). Each difference gives its translation and inverse period on that finite set, and Bezout gives D(e_p-e_q) periods for each pair of labels. On fixed support these translations generate precisely every difference of residue profiles agreeing coordinatewise modulo D: fix one reference label and correct all the other coordinates, the reference follows by the equal total. Support one is automatic. Hence F depends only on positive support and coordinatewise residues modulo D. This uses only the linear common-unit budget, not the maximal joint weight of R.

## 7. Modular coherence gives literal reconstruction in the bad-mark case

We include the coherence argument because it is needed to conclude actual reconstruction. All joint weights in E/R comparisons agree modulo D. For any original vertex x, its assigned weight whenever free has a well-defined residue lambda_x, using E connectivity avoiding x. If C0 is an actual block in P, replace it by entirely free vertices (R). On the new side the old block is made up of free vertices of residues lambda_x, so its original assigned weight satisfies

    w_P(C0) == sum_{x in C0} lambda_x (mod D).

At most t vertices have lambda_x not congruent to 1: a packing avoiding t+1 of them would have more than t marked free vertices. Take a packing avoiding all exceptional vertices. Each actual block then has its true size residue. The fixed multiset of assigned weights has exactly as many residues not congruent to 1 as the multiset of actual block sizes, and these are all accounted for by the assigned weights of the actual blocks in this packing. Consequently there can be no exceptional free vertices either. All lambda_x are 1 modulo D and every assigned local weight is congruent to its true actual size.

For any word choose a packing constant on it, possible by greedy allocation of the prescribed block sizes when n>=S+(k-1)(B-1). On that packing its expanded local content has the same positive support and residues modulo D as its true content. F ignores order and depends only on that data. Therefore g(x)=f(x) for all words. This completes the bad-mark case.

## 8. All-good marks: a linear order-gluing budget

Now suppose every actual block is marked in every chosen representation. All free positions have assigned weight one. Actual and expanded words have identical singleton labels; no marked variable carries a singleton, and the free labels contribute actual and assigned weights equally. Let O_P be the linear order of the free positions given by the representation on P.

Assume only n>=S+kB+2. Fix a content M with l singleton letters, and an l-subset T of positions, and consider an E comparison P,Q avoiding T. The common free positions outside the union of blocks number n-S-1. Assign the singleton letters bijectively to T in any way. Remove these l slots and labels from the comparison. The remaining paired weights have equal total n-l, each at most B+1 (the merged class is one marked variable plus one ordinary variable on each side), and each is either (1,1) or has both entries >=2. There are

    C' = n-S-1-l >= (k-l)B+1

common units. Apply Section 2 with r=k-l, L=B+1 to the remaining repeated-label content (zero or >=2 counts). This joins its left and right copies with no additional singleton counts along the path. On each edge the fixed singleton letters on T remain in exactly the order O_P|T or O_Q|T on their respective sides. The literal overlap equalities therefore give

    F(M, sigma_{O_P|T}) = F(M, sigma_{O_Q|T})

for every bijection of singleton labels onto T. We have not needed any single assignment for which both expanded contents are M; a path of literal assignments suffices. This is the step that replaces the former vector-balanced group bound.

For a content M with l singleton letters, let G_M<=S_l be the group of relative singleton-rank permutations preserving F(M,sigma) for every singleton ordering sigma. The just-proved equality says that the relative pattern of O_P,O_Q on T is in G_M. By E connectivity avoiding T this holds for every pair of packings avoiding T. Intersect G_M over all contents with l singleton letters to obtain G_l (take S_l if there are no such contents). Put r0=k-1 and let G<=S_{r0} consist of the permutations whose every l-pattern belongs to G_l for l<=r0. This is a subgroup: for products, standardizing a restriction factors through the image subset under the rightmost permutation, and inverse restrictions are inverse restrictions on corresponding subsets. The local free orders are thus pairwise G-compatible. We use exactly the Frasnay G-reassembling step of Agent 66, Sections 6--7 of the cited proof (Frasnay 1965, DOI 10.5802/aif.220, Section 9.3; s_1(G)<=r0 for r0>=3, s_1<=0,1 for r0=1,2, as derived in [linear-reconstruction-agent66.md](linear-reconstruction-agent66.md), Section 5, using Lehtonen 2020). The family must cover all (r0+s_1)-subsets. It does so, because n-S>=2r0 and every subset of at most n-S positions can be avoided by a packing. Hence there exists a global order O compatible with every local free order. On any smaller subset use the corresponding pattern by extending it within the free set to r0 positions. In particular for each word on a P-diagonal, its g value is F of its expanded content and its actual singleton list read in O. This last assertion uses G_l for *every* content, including the expanded content.

Next g is itself cs-determined relative to O. If two words differ by a swap of positions and have the same actual content and O-singleton list, choose a packing constant on the remaining positions and free at both swapped positions. It exists since n-2>=S+(k-1)(B-1). Their expanded local contents agree because both positions have weight one, and their singleton lists in O agree. Hence their g values agree. Any two words with the same actual content and singleton list in O are connected by such swaps: order the positions by O, label each repeated letter's occurrences in their relative order, and take the linear extensions of the resulting disjoint chains (one chain for each repeated letter and one for the singleton list). Any two extensions connect by adjacent swaps of incomparable elements, as is proved by moving the next desired element to the front of the remaining suffix. Forget the temporary occurrence labels. Thus write g(x)=H(M,sigma_O).

Finally fix any one packing P, now comparing actual block sizes with the assigned marked weights. Both lists have total n, each pair is either (1,1) or has both entries >=2, and max weight <=B. For any desired content M with l singleton labels, fix any l of its free positions, assigning these letters in the desired O order. The remaining paired weights have n-S-l common units, at least (k-l)(B-1)+1. Apply Section 2 to the remaining repeated-label contents. The equality on every paired assignment is now between H and F, with the same prescribed O-singleton list on both sides. The path joining the identical contents proves H(M,sigma)=F(M,sigma). Every M and sigma are allowed, hence g equals f after the permutation reading coordinates in O. If f symmetric, this permutation changes nothing and g=f literally.

This completes the all-good branch. The unrestricted bound implies its conditional threshold, so Sections 4--8 prove the theorem.

## 9. Scope and verification

The new bound is derived analytically for arbitrary k, all prescribed shapes, all codomains, and arbitrary g; it does not assert an exact threshold, or replace the sharp smaller results in the dossier. The Frasnay order theorem and the E/R setup and modular coherence are inherited from Agent 66; the novel quantitative steps here are the unequal-multiset common-unit alignment lemma, singleton-order-preserving even moves, residue tuning instead of exact large-class packing, and their application to replace both balanced-group arguments. Independent mathematical review should particularly test the fixed-singleton paths in Section 8 and the choice of promoted letter in Section 5.

Local Lean 4.36.0-rc2: [DirectOverlap13.lean](../sims/DirectOverlap13.lean), twelve named arithmetic theorems, standard axioms only. [check_direct_overlap13.py](../sims/check_direct_overlap13.py), Python 3 standard library, deterministic seed 131320261207, passed 160 common-unit pairings with 480 fixed-singleton cases (714 fixed slots), 900 nontrivial canonical paths, 22,826 common even moves; 160 unit-mismatch pairings with 640 profiles, 26,788 order-preserving even moves including 3,405 promotions, 2,586 new-singleton moves and 615 reservoir changes; 600 residue-tuning cases, 427 with a joint weight exceeding 2B. These tests are separate corroboration, not an end-to-end formalization of this proof.
