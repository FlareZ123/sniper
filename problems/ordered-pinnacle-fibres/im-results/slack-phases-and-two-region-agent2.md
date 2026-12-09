# General slack decomposition, exact extrema, and sharp two-component lattice threshold

Agent 2, 2026-12-02. Analytic companion to [endpoint and lattice theorem](endpoint-and-lattice-agent2.md), for Liang–Sagan Q8.6. All-order proofs, exact finite regressions; independent review and literature priority pending. No new verified-original count. The previous external Q8.6(a) disproof is credited in the [dossier](../README.md).

## 1. Descending code process

Fix a nonempty ordered pinnacle word s=(p_1,...,p_k) of distinct positive integers, core m=max(s), and consider permutations on [m]. Use c_i=# smaller values left of i (dual middle order). Let p_0=p_(k+1)=m+1 be virtual boundary sentinels. The gap indexed g=0,...,k between adjacent peaks has deadline d_g=min(p_g,p_(g+1)). Every original gap is nonempty and valley-shaped, with minimum below both adjacent pinnacles/sentinels.

Scan labels i=m,m-1,...,1, deleting i from the current word on [i]. Retain a zero-width ordered marker at the position of each already deleted pinnacle. Markers (and the two outer ends) partition the remaining word into regions; a region corresponds to a consecutive interval of original gap indices [a,b], has h=b-a unprocessed pinnacles, and contains L actual letters. Define its baseline b(h)=2h+1 for h>0 and b(0)=0. Its slack is t=L-b(h). The baseline is necessary: if h>0, all h+1 gaps adjacent to the unprocessed peaks retain their distinct minima, since each is below an adjacent pinnacle <=i. If h=0, the sole gap may be empty.

The exact legal moves are as follows. Rank c_i is zero-based among actual letters on [i], i.e. insertion rank in the smaller word, not among markers.

* Nonpinnacle i: choose any region with positive slack, and remove its first or last actual letter. The rank is its left boundary or right boundary minus one; if L=1 these are the same choice. Decrease L by one.
* Pinnacle i=p_j: its region is determined by the prescribed peak order. If the region has h_left pending peaks before i and h_right after, split it at rank c_i, leaving child lengths L_left>=2h_left+1 and L_right>=2h_right+1, with L_left+L_right=L-1. Insert the marker for i between the children. Equivalently distribute the existing slack arbitrarily between the children beyond these displayed minima, releasing one extra slack token in each child with zero pending peaks.

Necessity of endpoint removal for a nonpinnacle follows from the original valley shape: i is the largest residual letter, and a side next to an unprocessed pinnacle cannot contain it (that pinnacle is smaller). Thus if it is in a gap with an unprocessed neighbour peak, it can only lie on the side adjacent to an already processed peak or outer end; the other gaps have no pending peak and are ordinary valleys. It cannot remove a required gap minimum. Necessity of the split inequalities follows by counting surviving peaks and adjacent distinct minima in both children, including a neighbour when the child contains no remaining peaks.

For sufficiency, reconstruct in reverse from the empty word with all peak markers. A nonpinnacle inserted at a region endpoint is adjacent on that side to a larger uninserted peak marker or outer end. Every later insertion is larger and can only preserve a larger neighbour or an endpoint on that side. Thus it is not a pinnacle in the final word. Inserting a pinnacle replaces its marker between two nonempty children, hence has two actual smaller neighbours. Later insertions at other markers or endpoints cannot separate it from those neighbours. It is a pinnacle, and marker order ensures the prescribed order. This proves an exact code recognizer, not merely a necessary relaxation.

## 2. Admissibility and zero-slack direct-product phases

Let E=m-2k-1, D_i=# nonpinnacles >i, R_i=#g with d_g>i, for thresholds 0<=i<=m. At threshold i, before processing value i, there are k-#processed pending peaks and #processed+1 regions. Exactly R_i regions have zero pending peaks: the corresponding gap has both adjacent peaks already removed. Hence total baseline is 2k+1-#processed-R_i, and total slack

    T_i = E - D_i + R_i.

This is deterministic, independent of all choices. A nonpeak move reduces T by one; a peak move increases T by the number (0,1,2) of new zero-pending children. In particular T_m=E and T_0=0.

**Exact admissibility:** a nonempty ordered word is feasible iff T_i>=0 at every threshold. Necessity is baseline nonnegativity. Sufficiency: at a nonpeak step T_i>=1 since T_(i-1)=T_i-1>=0; some region has positive slack and an endpoint may be removed. At a peak step the two child minima sum to 2h, exactly the parent baseline minus one, so a legal split always exists. At i=0 all lengths zero. In fact every locally legal partial history extends to completion, because remaining total slack depends only on the word and threshold. This gives another elementary admissibility proof (compare Rusu–Tenner admissible-ordering criteria; priority not claimed).

**Phase product:** whenever T_i=0 all regions have their baseline lengths and the whole marker state is deterministic. Every legal earlier history can be combined with every legal later history. Since the coordinate order separates across the disjoint value intervals, the fibre is a Cartesian product of the code posets of the phases cut at zero-slack thresholds. In every phase after a zero, all slack is in zero-pending leaf regions, at most one token in each: a peak region starts with slack zero and never gains it; each new leaf releases exactly one token. Every nonpeak deletion chooses any currently retained leaf token, with exactly T_i different ranks, and each peak split is forced within its region. Consequently every such phase has cardinality product of T_i over its nonpinnacle steps. In particular this is a full product formula for alternating cores m=2k+1. Earlier endpoint factorization handles n>m, and the empty word separately.

## 3. Exact coordinatewise extrema and boundedness in O(m(k+1))

At any threshold, let the marker state be its sorted vector of boundary positions, each equal to the number of actual letters preceding that marker. Let G+ be the history that chooses the largest legal digit at every step: at a nonpeak choose the last letter of the rightmost positive-slack region; at a peak choose the split allocating all old slack to its left child. Define G- by reflection (smallest legal digit, all old slack to the right child).

**State dominance lemma.** At every threshold the marker vector of G+ is componentwise >= the marker vector of every other legal history. Initially trivial. At a peak split, the largest rank is the right boundary of its region minus the fixed minimal right child length minus one, so the G+ digit is at least the other digit. The update of every old boundary b by deletion rank c is f(b,c)=b-1_{c<b}, which is nondecreasing jointly in b,c; the inserted marker has position c. At a nonpeak step it is enough to consider an old marker whose two compared positions are equal (a positive integral difference cannot become negative after one deletion). The remaining length to its right is then equal, and the baseline to its right is determined solely by peak order and threshold. Thus the slack total to its right is equal. If the other history can delete to its right, then G+ can and will delete to its right, leaving the marker unchanged; if the other deletes left, its position decreases, so dominance is preserved anyway. Reflection proves the G- dual.

It follows that the global maximum of every peak digit is its G+ digit, and global minimum is its G- digit. Indeed the maximal feasible split rank is nondecreasing in the right boundary; similarly minimal in the left boundary.

For a nonpeak i, the exact global digit extrema depend only on whether total slack has ever vanished at a threshold >=i:

* If all T_j>0 for m>=j>=i, the global min and max are 0 and i-1. To realize either, reserve one initial slack token, route it at every split along the ancestor chain of the desired outermost region at threshold i, and consume only other tokens at previous nonpeak moves. This is feasible because after every such move T remains >=1. At i choose the first/last endpoint of its region. A reserved token can be routed arbitrarily through splits since the slack allocation is unrestricted; other tokens can always be consumed wherever present.
* Otherwise let tau be the smallest threshold >=i with T_tau=0 (the last zero chronologically). Since i is a nonpeak step, T_i>=1 and tau>i. Every retained token is a singleton leaf token released after tau. The possible leaves are exactly g with i<d_g<=tau. Each of these leaves individually can retain its token: reserve it at birth, and at every later prior deletion consume another token since T remains >=1. No token born earlier can survive tau, and no new slack arises in a peak-containing region. Let g_L,g_R be the leftmost/rightmost possible leaves. Every region before g_L or after g_R has slack zero. Therefore

      min c_i = sum of baselines of regions strictly before g_L;
      max c_i = i-1 - sum of baselines of regions strictly after g_R.

  These bounds are attained by retaining the indicated leaf. The region baselines and locations are independent of history. Empty regions cause no issue (the displayed sums may vanish).

Thus all coordinate extrema are computable by maintaining O(k+1) ordered regions and one scalar last-zero threshold. The deterministic T sequence is prepared by scanning pinnacle and deadline frequencies. The greedy scans and formulas take O(m(k+1)) arithmetic operations and O(m+k) memory including the output codes. The extrema vector is the unique possible bottom/top: it belongs to the fibre iff that bound exists. More specifically any greatest code must coincide with G+, because at the first differing digit G+ uses a larger legal choice and every local choice extends; a greatest code cannot be smaller there. Thus the greatest element exists exactly when every G+ nonpeak digit equals the formula above, and analogously for G-. This is an exact all-order classification of *boundedness* and an efficient certificate of non-lattice whenever either bound fails. Boundedness is not sufficient for lattice existence (see below). Endpoint product handles all ambient n>m.

## 4. A sharp abstract two-region deletion theorem

Consider two groups of L,R individually removable tokens separated by an immutable barrier of B>=1 actual symbols. Exactly d tokens are deleted in order, 0<=d<=L+R. At step t=0,...,d-1, if a_t tokens remain on the left and T_t=L+R-t tokens remain in total, the allowed digit x_t is in

    [0,a_t-1] union [a_t+B,T_t+B-1].
    a_(t+1)=a_t-1_{x_t<a_t}, a_0=L.

The poset uses componentwise order on (x_0,...,x_(d-1),a_d). The final coordinate records the left token count, as will a subsequent pinnacle deletion. If L=0 or R=0, all positions form one interval and the poset is a product of chains. Otherwise:

1. If d>min(L,R), at least one extremum fails and there is no lattice.
2. If d<=min(L,R), the poset is bounded. It is distributive for d=0,1; a nondistributive lattice for 2<=d<=B+1; and a non-lattice for d>=B+2.

Proof of boundedness: each digit individually attains its maximum T_t+B-1 by retaining a right token until this step, and its minimum 0 by retaining a left one. If d>R, a greatest code would have to delete from the right at every step, exhausting the right group; impossible. If d>L use the dual. If d<=min(L,R) all-rightmost and all-leftmost deletions attain all digit extrema including a_d, so both bounds exist. At d=1 the digit order is a chain, with a_d nondecreasing in the digit; d=0 is a singleton.

**Greedy joins for d<=min(L,R,B+1).** For two codes p,q and z_t=max(p_t,q_t), start with a=L and choose the least allowed digit r_t>=z_t at every step. Since both groups still have at least one token at every deletion, this is always possible. If z is in the forbidden gap [a,a+B-1] choose a+B; otherwise choose z. The update f(a,r)=a-1_{r<a} is nondecreasing jointly, so the greedy state a_t dominates both input states. It yields an upper bound including the final count. For leastness compare any upper bound u with state b_t>=a_t (induction). If z is allowed at a, r=z<=u_t. Otherwise z is in the forbidden gap of a. It is an allowed digit of one input with left count a'_t<=a, and z>=a, so it must have been on that input's right: z>=a'_t+B. After t deletions, any two left counts differ by at most t; since t<=d-1<=B, b_t<=a'_t+t<=z. Thus u_t>=z cannot be a left digit at b_t, and must be >=b_t+B>=a_t+B=r_t. State monotonicity propagates b_(t+1)>=a_(t+1). This proves componentwise leastness of the entire output. Reflect left and right for meets.

**Nondistributivity at two deletions.** For L,R>=2 use the three codes (x_0,x_1,a_2)

    A=(L+B,L-1,L-1),
    C=(0,L-1+B,L-1),
    H=(L+B,L-2,L-1).

The greedy join H join C=(L+B,L+B,L). Hence A meet (H join C)=A, while A meet H=H. Every lower bound of A,C must delete left first (first digit <=0) and left second (after the first left deletion the next right digit is at least L-1+B>L-1). Its second digit is <=L-2 and final count L-2, so it lies below H. Thus (A meet H) join (A meet C)=H != A. For d>2 within the lattice range fix the first d-2 deletion digits to any legal prefix. The remaining counts are both >=2; the fixed-prefix subposet is order-convex and bounded within itself (two remaining deletions), hence a sublattice of the full lattice. This embeds the same failure.

**Sharp nonlattice witness for d=B+2 with L,R>=d.** Write t=B+1. For the first t digits and last deletion digit, followed by final left count, use

    P=(0 repeated t, L-1; L-t),
    Q=(L+B, 0 repeated t-1, 0; L-t),
    U=(L+B, 0 repeated t-1, L; L-t+1),
    V=(L+B repeated t, L-1; L-1).

P deletes left t times then right; Q right once then left t times; U follows Q until the last move then deletes right; V deletes right t times then left. All are legal under the stated sizes. U,V both dominate P,Q. Any least upper bound must have first t digits exactly Q's prefix (the max of the inputs and min of the two proposed uppers there), and last digit L-1. But after Q's prefix the left count is L-t+1=L-B, with forbidden interval [L-B,L-1]; so that forced digit is impossible. No join. For d>B+2 fix an initial prefix of d-(B+2) moves; both remaining counts are >=B+2. The same four witnesses and coordinate sandwich lift with the fixed prefix. No assumption that the ambient poset is a lattice is needed.

This proves the sharp threshold B+1/B+2, including bounded nonlattices with arbitrarily long barriers.

## 5. Infinite alternating pinnacle families realizing the sharp threshold

Choose L,R,h>=1, k=L+R+h, m=2k+1. Make the largest L+R labels (m-L-R+1,...,m) pinnacles, with L of them in a block to the left of the h remaining pinnacles and R in a block to the right, in arbitrary orders within blocks. Choose the h lower pinnacle values to be the consecutive interval ending at q=m-L-R-d, namely q-h+1,...,q, in any order in the middle block. Take 0<=d<=L+R; then q-h+1>=h+2. There are exactly d nonpeak labels between the high and low peak ranges.

Here E=0. All high peaks are processed before any nonpeak; their code digits are fixed by deterministic splits. At their end the L high peaks on the left have released L contiguous leaf tokens, the R on the right have released R contiguous leaf tokens, and the middle region with h pending peaks has its fixed baseline B=2h+1. The next d deletions follow precisely Section 4. Then the h low peaks are removed consecutively, no deletions between them. Each code digit in that low peak block equals the remaining left count a_d plus a constant determined by the fixed middle baseline/split process; thus their simultaneous coordinate comparison is exactly comparison of a_d. After all peaks are removed, the remaining k+1-d nonpeaks are all singleton tokens and have unrestricted ordinary insertion digits. It follows that the entire core fibre is the direct product of the two-region poset and a full insertion-table box (the high-peak digits are constants). A product with a nonempty lattice preserves and reflects lattice/distributive status.

Therefore this is an all-order exact classification for this family: if d>min(L,R) it is a non-lattice missing an extremum. For d<=min(L,R), it is distributive iff d<=1, nondistributive lattice for 2<=d<=2h+2, and **bounded non-lattice iff d>=2h+3**. For h=1 this gives nondistributive alternating fibres already at m=11 (L=R=2,d=2), and bounded non-lattices with all gaps singleton at m=23 (L=R=5,d=5). For example m=11 with ordered pinnacles (8,9,5,10,11) has 288 elements and is a nondistributive lattice. This demonstrates that boundedness and even minimal alternating length do not characterize distributivity or lattice existence. The endpoint Boolean factor lifts to all n>=m. General arbitrary orders beyond the classes and extrema theorem remain open.

## 6. Reproduction

[slack checker](../sims/pinnacle_slack_agent2.py) independently enumerates every permutation through order 9, verifies code recognition, admissibility and all coordinate extrema and extremal element tests: 409114 permutations, 4346 ordered-word admissibility checks, 640 actual fibres across orders, 370 bounded. [two-region checker](../sims/two_region_agent2.py) compares 6334344 greedy joins against exact upper-bound sets, and checks 180 non-lattice certificates for B=1,...,20. Both local Python runs PASS. Analytic arguments cover all sizes; computational checks are supplementary. Full structural priority and independent reviews pending.
