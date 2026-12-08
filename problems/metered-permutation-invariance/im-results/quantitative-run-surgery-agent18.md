# Arbitrary lifetimes: a quantitative 1024-linear street theorem

Agent 18 — 2026-12-08. Author-level analytic partial result for Conjecture 1 of Daugherty–Harris–Klein–McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, p. 10. This sharpens and generalizes the [initial component-surgery theorem](linear-cluster-surgery-agent18.md) by removing its minimum-lifetime restriction and reducing the sufficient constant from 2^38 to 1024. Independent mathematical review and external priority remain pending; no verified complete original solution increment.

## 1. Statements

A word of length m has preferences in [n]. Fix an arbitrary lifetime schedule l=(l_0,...,l_(m-1)), with 0<=l_r<=S, where S>=1 is an integer. Before arrival k, car r is present iff 1<=k-r<=l_r; after parking at the first vacant site weakly to the right of its preference, the scheduled departures occur. Lifetime zero releases the newcomer immediately. No FIFO or positive minimum lifetime is assumed. Write N(l) for the number of successful words.

**Theorem.** Assume n>=1024 S. Let B be obtained from A by extending any one lifetime l_j by one, still at most S. Put d=l_j+1 and i=j+d. If i>=m, N(B)=N(A). Otherwise

    N(B)/N(A) = 1 - delta,
    |n^2 delta - 1| <= 64 S/n.                            (1)

In particular 15/(16 n^2)<=delta<=17/(16 n^2), so N(B)<N(A). The estimates are uniform in m, j, d, and all other lifetimes.

Define the effective number of overlap edges

    E(l) = sum_(j=0)^(m-1) min(l_j,m-1-j).

For coordinatewise ordered schedules l<=l'<=S, with D=E(l')-E(l), (1) gives

    (1-17/(16n^2))^D <= N(l')/N(l) <= (1-15/(16n^2))^D,
    |log(N(l')/N(l)) + D/n^2| <= 66 D S/n^3.              (2)

This includes the all-length original comparison for every 0<=t<s and n>=1024s. In particular with uniform lifetimes, equality holds through m<=t+1 and strictness thereafter. The log ratio has a uniform leading term -(E(s)-E(t))/n^2 even when s grows with n and m is arbitrarily large. Taking l=0 yields N(0)=n^m and the analogous full-word success-density expansion.

This is a sufficient dilute regime, not the unrestricted original conjecture; other earlier theorems remain numerically useful and cover separate dense and fixed-meter regimes.

## 2. Component surgery with repeated cells and arbitrary releases

Use the infinite positive street (preferences still in [n]), so every trace exists and success is exactly that all parked positions are <=n. Partition absolute arrival indices into slabs of length S, b(k)=floor(k/S). For one or both traces, form the set of occupied cells (b(k),x_k), ignoring multiplicity, joined by 8-neighbor adjacency. Labels from short lifetimes can share a cell; we never require distinct sites within a slab.

For every label k, the consecutive sites from its preference to its parked position are represented by its own cell and the actual blockers' cells in slabs b(k) and b(k)-1. These form a connected path; all blockers lie in k's component. The two paths from the same preference in a union trace connect at that column, so the two cells of every label lie in the same component. A component C with q labels, v distinct cells and R occupied rows has v<=2q and R<=q; its occupied rows and columns are consecutive intervals.

For any component label set J, delete the labels in J, retaining absolute time and all other lifetimes. Every outside position is unchanged in either trace: the original blocker path and final vacancy are unchanged, since no outside label has a blocker in J. Thus the deleted trace for a successful schedule is uniquely determined by the outside preferences alone and is successful.

Put M=n-2S and X=S/M. For any fixed successful deleted trace, reinsert the labels J chronologically as lucky cars. For label r, avoid all outside positions with indices h in [r-S,r+S] and all previously reinserted positions with indices h in [r-S,r-1]. These are disjoint sets of indices and neither contains r, hence at most 2S distinct indices in total. There are at least M legal choices in [n]. The earlier active outside or inserted cars cannot block this choice. Every later outside arrival k affected by r satisfies r<k<=r+S; every site of its original path is either its own site or the position of an earlier outside blocker with index h in [k-S,k-1]. These indices are all in [r-S,r+S], so the outside path and final vacancy are protected. Induction proves success and preservation of every outside position. This improves the earlier conservative n-3S bound.

**Fiber inequality.** For any fixed selected set J of q labels, and any restrictions on their preference assignments defining an event in which J is a component, each outside preference vector that occurs has at least M^q successful completions in the designated successful schedule. If the event has at most B selected assignments per such vector, its probability under uniform whole-word success is at most B/M^q. The same applies after summing over candidate J and C. No lower bound on unconditional whole-word survival and no independence under success are needed.

## 3. Vertical-run compression of the two-trace union

A vertical run is a maximal contiguous set of cells in one column, consecutive in the slab coordinate. Let r(C) be the number of these runs. Call the larger of a label's two parked positions its primary position (the common one if they agree), and the corresponding cell its primary cell.

**Vertical-run lemma.** Every bottom cell of a vertical run contains a primary cell of some label. Indeed, choose the earliest arrival label occupying the bottom cell in either trace. If it is not primary, it occupies the smaller of its two choices. That site is an actual blocker position at its arrival in the other trace. Its blocker label is earlier, in the same or preceding slab. Same slab contradicts the earliest choice; preceding slab contradicts maximality at the bottom of the run. Thus each run has a primary label at its bottom. Distinct bottoms cannot use the same label. Consequently

    r(C)<=q,    #columns(C)<=r(C)<=q.                       (3)

For each row b let w_b be the number of columns appearing in C in rows b or b-1. Summing over all integer rows gives

    sum_b w_b = v+r(C),                                   (4)

because extending every vertical run of length h upward one row contributes h+1 cells to the union, with distinct runs still disjoint. The number of allowed (arrival label, preference) pairs associated with C is at most S(v+r(C))<=3Sq. This counts labels only in occupied rows and preferences only in the permitted columns. For a single trace v<=q, r(C)<=v, so the corresponding bound is 2Sq.

## 4. A sharper rooted-animal count

Let A(v,r) count connected sets of v cells with r vertical runs containing a specified root cell on the infinite integer grid. We give an injective breadth-first encoding of the graph of vertical runs, where neighboring runs lie in adjacent columns and their row intervals are within distance one.

A run of length h has 2(h+2) potential contact-cell slots in its adjacent columns, scanned on each side in increasing row order from bottom-1 to top+1. Encode 1 exactly when the contact cell belongs to a previously undiscovered run, else 0. Start with the root run and process discovered runs in discovery order. Each run has two special slots (the first on each side) and 2(h+1) normal slots. There are 2r special bits, 2v+2r normal bits and r-1 ones in all. If a normal slot discovers a run, that contact cell is the run's bottom: otherwise the immediately preceding slot on the same side belongs to the same run and would have discovered it already. Only the root and a run discovered at a special slot need an offset within their length.

If k of the discoveries are at special slots, the count of length/offset sequences is the coefficient of z^v in

    (z/(1-z)^2)^(k+1) (z/(1-z))^(r-k-1)
      = z^r/(1-z)^(r+k+1),

namely binom(v+k,v-r). Knowing the root, bit streams, and run lengths and offsets in discovery order reconstructs each run and the entire set. Invalid codes only overcount. Hence

    A(v,r) <= sum_(k=0)^(r-1)
        binom(2r,k) binom(2v+2r,r-1-k) binom(v+k,v-r).     (5)

For positive x,y, bound the last binomial by (1+y)^(v+k)/y^(v-r) and use the coefficient of x^(r-1) in (1+(1+y)x)^(2r)(1+x)^(2v+2r). This yields

    A(v,r) <= x a^v b^r,
    a=(1+y)(1+x)^2/y,
    b=y(1+(1+y)x)^2(1+x)^2/x.

Take x=1/8, y=3/4. Then a=189/64, b=369603/32768, a^2 b=13202588763/134217728<99, and

    x b/((a-1)(b-1))=2956824/42104375<3/40.

Summing the two geometric series gives a rooted shape bound for union components of q labels with at least one common cell:

    sum_(1<=v<=2q-1,1<=r<=q) A(v,r) < (3/40)99^q.         (6)

For single-trace components a simpler BFS of cells suffices. Skip the known parent slot of every nonroot cell among its eight neighbor slots. There are 7v+1 bits, v-1 ones. The count is at most binom(7v+1,v-1), which by evaluating the binomial polynomial at 1/6 is at most

    (7/36)(7^7/6^6)^v < (7/36)18^v.

Summing through v=q gives (7/36)18^(q+1)/17. These encodings do not assume any probability distribution of cells.

## 5. Gain and loss component bounds

Let G be the words successful only in B (the longer tag lifetime), and Ls those successful only in A. Before i the traces agree; at i B has just one additional active label j. If positions differ there, A parks at the tag site y and B at z>y. If they do not differ, there can never be a later disagreement. At any later differing arrival the earlier first-free choice is blocked in the other trace by a previous disagreeing active label (all active-label sets coincide). Thus every disagreeing label is in the union component C of j, and i is in C as soon as either G or Ls occurs.

If a gain occurs, the first failure k of A is later than i. There must be a differing label strictly between i and k: otherwise just before k the two active sets of positions differ only in the one position of label i, if still active. In that case A occupies y, B occupies z>y, all common active positions avoid y and z (simultaneous active intervals imply earlier occupancy at the later label's arrival). A failure and B success would require B's free site to be y; but z<=n is then free in A and lies to its right, contradiction. So C contains at least four labels j,i,h,k. A loss needs at least two labels j,i. For either event C contains a cell in column n and one in column n+1 (the two positions of the failing label are connected across the boundary); j's own position is common, so v<=2q-1.

By (3), the column projection has at most q consecutive columns. Every selected preference lies in that projection and in [n], so lies in the top q-1 sites. Its row projection contains at most q consecutive rows including the row of j. The number of candidate J of size q containing fixed j,i is at most the lesser of

    (2q S)^(q-2)/(q-2)!,
    q (q S)^(q-2)/(q-2)!.

The first uses all rows within q-1 of the row of j; the second covers the actual row interval by one of q windows of q rows containing j. This allows i in the same or a different slab. For fixed J the selected preference choices are at most (q-1)^q. By the fiber inequality, for either normalized event (uniform success of its designated schedule),

    P(event, component size q) <= M^(-2) B_q X^(q-2),
    B_q=(q-1)^q min((2q)^(q-2),q^(q-1))/(q-2)!.            (7)

In particular B_2=1, B_3=48.

For large q, anchor C at some cell (b,n). Its row is within q-1 of b(j), so at most 2q anchor choices. Apply (6). For each shape, the two fixed labels' preferences have at most q^2 choices, and by (4) the remaining q-2 distinct label/preference pairs are chosen among at most 3Sq possible pairs. Ignoring repeated labels only enlarges the count. For q>=4,

    binom(3Sq,q-2) <= (3Sq)^(q-2)/(q-2)!
                     <= 8 (33S/4)^(q-2).

Here k!>=(k/e)^k, e<11/4, and (q/(q-2))^(q-2)<=e^2<8. The factorial inequality follows by integrating log on [1,k]; e<11/4 follows from its series. Combining these bounds, since 99*(33/4)<817 and 48/(40*(33/4)^2)<1/50, gives

    P(event, q) <= M^(-2) (q^3/50) 817^q X^(q-2).          (8)

## 6. Many losses by isolated-tag surgery

Under uniform A success, call a word good if j and i each have singleton label components in the single-trace graph, and column n is unoccupied in slabs b(j)-1,...,b(j)+2 (omit nonexistent slabs). These slabs contain every index in [j-S,i+S]. Delete j,i; all outside positions remain unchanged. Set both preferences to n and reinsert both lucky. They do not overlap in A since i=j+l_j+1; no outside car at n can interfere in their windows, and no outside path can contain n without ending at n. Thus the modified A word succeeds. In B, tag j is still at n at i and preference n fails. Each loss word so obtained has at most n^2 preimages. Therefore

    |Ls|/N(A) >= P(good)/n^2.                             (9)

We bound the complement uniformly. For a fixed label j and its component of q>=2 labels in one successful trace, all preferences are within q-1 columns of p_j. There are at most n(2q)^(q-1) choices for their values, and at most (2qS)^(q-1)/(q-1)! choices of other labels in the possible row interval. Thus

    P_j(q) <= (n/M) (2q)^(2q-2) X^(q-1)/(q-1)!.           (10)

For a fixed cell (b,n), if occupied by a component of q labels all preferences lie in the top q sites and all labels among at most 2qS indices. Thus

    P_cell(q) <= (2q^2)^q X^q/q!.                         (11)

For large q use the single-trace BFS bound of Section 4, with n anchor columns for j and one fixed anchor for the boundary cell. By (4), at most 2Sq possible label/preference pairs. For j prescribe its label and at most q preferences, then use (2Sq)^(q-1)/(q-1)! <=3(11S/2)^(q-1). For the fixed cell use (2Sq)^q/q! <=(11S/2)^q. Since 18*(11/2)=99 and the remaining constant factors are <1, we obtain the simpler bounds

    P_j(q) <= (n/M) q 99^q X^(q-1),
    P_cell(q) <= (99X)^q.                                (12)

The union bound on the bad event is at most twice the sum of (10)/(12) over q>=2, plus four times the sum of (11)/(12) over q>=1.

## 7. Exact scalar certificate and quantitative comparison

Set C0=1024, d0=1022, X0=1/d0, alpha=S/n, u=X/X0. Then u<=1024 alpha<=1 and n/M<=C0/d0. All the upper bounds are positive power series in X with a nondecreasing prefactor n/M or its square. Using (7) for 4<=q<=192 and (8) for q>=193, the gain bound (and the q>=4 part of the loss bound), after multiplying by n^2, is at X0 bounded by

    (C0/d0)^2 [
       sum_(q=4)^192 B_q X0^(q-2)
       + (193^3/50)817^193 X0^191 /
          (1 - (194/193)^3 817 X0) ] < 1/200.              (13)

The tail ratio decreases in q and is <1. Every term has power at least 2, hence the bound at X is at most u^2/200. For bad probability use (10),(11) through q=10, then (12). At X0 the two sums are bounded respectively by

    T=(C0/d0)[sum_(q=2)^10 (2q)^(2q-2) X0^(q-1)/(q-1)!
             + 11*99^11 X0^10/(1-(12/11)99 X0)],
    U=sum_(q=1)^10 (2q^2)^q X0^q/q! + (99 X0)^11/(1-99X0).

The exact inequality 2T+4U<1/20 holds. Each power is at least 1, so at X the bad probability is <u/20. These are finite scalar inequalities, certified by integer cross-multiplication and ordinary Lean kernel reduction (not native_decide); see Section 8. Their approximate margins are 0.00259671<0.005 and 0.04066076<0.05, respectively.

Writing p_G=|G|/N(B), p_L=|Ls|/N(A), (7),(9),(13) give

    n^2 p_G <= u^2/200,
    n^2 p_L >= 1-u/20,
    n^2 p_L <= (1-2alpha)^(-2)(1+48X) + u^2/200.

Both counts are positive (repeat preference 1, since n>S). From N(B)-N(A)=|G|-|Ls|,

    delta = (p_L-p_G)/(1-p_G).

Since p_L>p_G, we have p_L-p_G<=delta<=p_L (the upper bound uses p_L<=1). The lower estimates give n^2 delta>=1-(1024/20+1024/200)alpha>=1-64alpha. For the upper, (1-2alpha)^(-2)-1<=8alpha for alpha<=1/8, and

    8 + 48(1024/1022)^3 + 1024/200 < 64.

Use X=alpha/(1-2alpha), u^2<=1024alpha. This gives n^2 delta<=1+64alpha and proves (1).

Chaining individual lifetime extensions proves the product bounds (2). For log, since delta<=17/(16n^2)<1/2, 0<=-log(1-delta)-delta<=delta^2/[2(1-delta)]<=delta^2, and n^2 delta^2<2/n^2<=2alpha. Thus each effective extension has |n^2 log(N(A)/N(B))-1|<=66alpha. Sum over D effective extensions (others leave the trace unchanged). This proves all assertions.

## 8. Formal evidence, reproducibility, and remaining frontier

- [MeteredRun18.lean](../sims/MeteredRun18.lean), Git blob 07173ac7fa870c8cccbf5dd61b9881d8dcd6cc42, imports the frozen [MeteredCluster18.lean](../sims/MeteredCluster18.lean) blob 3ef73426f81c921b39a61e7caaea888f74b5c164. Lean 4.36.0-rc2 Std, 12 explicit axiom reports, all standard-only or axiom-free; the new primary-at-bottom lemma, general four-label implication, strict integer comparison, and exact scalar checks (13) and good-event bound (including positive tail denominator) are checked by the kernel. Run in sims with lean -o MeteredCluster18.olean MeteredCluster18.lean, then LEAN_PATH=. lean MeteredRun18.lean. The run-animal encoding, finite fiber count, summation, and log comparison are written proofs rather than an end-to-end single formal theorem.
- [check_metered_run18.py](../sims/check_metered_run18.py), Git blob 496a18acc4a9c15b269c2f55b5ff2cf8e3b5c043. Exact rational checks PASS; 26,691 rooted connected animal encode/decode checks, 12,000 seeded arbitrary-schedule union diagnostics with 98,547 valid surgeries, 32,805 exhaustive general trace pairs (52 gains, 4,014 losses), 154,987 exact dense arbitrary-schedule count comparisons, and 150 independent brute DP checks PASS. The dense finite checks do not prove monotonicity outside the stated threshold.

A tempting alternative via circular parking fails pathwise: on sites 0,1,2,3 with preference word (0,3,0,0,1), lifetime schedule (1,1,1,1,1) visits positions (0,3,0,1,2), while (2,1,1,1,1) visits (0,3,1,0,1). The longer lifetime visits only three distinct sites instead of four. Thus circular symmetry alone cannot prove expected visited-set monotonicity. The exact all-lifetime conjecture beyond the dilute threshold remains an attractive stronger question; it passes the finite diagnostics but no proof is claimed. Dense multi-hole original pairs remain open outside earlier regimes. Final priority comparison against inaccessible Liu 2026 follow-up remains HOLD.
