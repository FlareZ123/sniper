# Exact treewidth-six coefficient and a two-measure balancing lemma

Agent 13, 2026-12-01. Candidate result; independent mathematical review and comprehensive novelty adjudication pending.

## Main results

In the notation of the [crown-core reduction](fixed-treewidth-core-agent13.md),

    A_6 = 25/6.

Thus every loopless multigraph G with underlying simple-graph treewidth at most 6 and maximum degree D has tw(L(G))+1<=floor(25D/6), and this coefficient is sharp asymptotically on connected simple graphs. Together with [the general sharp theorem](sharp-fixed-treewidth-agent13.md), only t=4,5 remain unresolved among fixed t>=2.

The proof also establishes a stronger two-measure balancing construction for the interior singleton nodes of any group caterpillar, and the sharp cherry construction at six as well as seven ports. In particular at six ports (treewidth five), the sharp target 7/2 is attained as an upper bound on every core whose fifth largest column sum is at most 1. The outstanding six-port case is a possible heavy singleton original node, not its inserted bases.

## 1. Two-measure balancing up to one item

Lemma. For any finite set I with two nonnegative item weights a_i,b_i, there is a bipartition I=L union R such that for each v=a,b,

    v(L)-v(R) <= max_{i in L} v_i,
    v(R)-v(L) <= max_{i in R} v_i,

with empty maximum zero. Moreover the orientation of L,R can be chosen so that

    a(L)+b(R) <= (a(I)+b(I))/2.

Proof. Sort the items in nonincreasing order of a, and pair consecutive items (the last item is a singleton if the number is odd). Assign one item of every pair to each part, with arbitrary orientation and arbitrary placement of the singleton. Every such partition satisfies the two inequalities for a. To see this, the absolute contribution of all pairs after the first pair whose larger item is in the heavier bundle is bounded by the telescoping sum of successive sorted differences, including the possible last singleton. More directly, if the first item of weight a_1 is in the heavier bundle, the total difference is at most (a_1-a_2)+(a_3-a_4)+...<=a_1. If a_1 is in the lighter bundle, the first pair contributes nonpositively, and the remaining alternating-difference sum is at most a_3<=a_2, which is an item in the heavier bundle. The one-item case is immediate.

Starting from any such partition, flip each pair once in succession, and flip the singleton if present. This connects the partition to its complement through a-balanced partitions. Along this path the sign of b(L)-b(R) reverses (or is zero). If a sign change occurs when swapping an outgoing item of b-weight u from the old heavier bundle and an incoming item of weight v, the old imbalance d>=0 and new opposite imbalance satisfy d'=2(u-v)-d>=0. If d<=u, the old partition is b-balanced; otherwise d'<u and the outgoing item of weight u now lies in the new heavier bundle, so the new partition is b-balanced. The same proof works for a singleton move by taking v=0. Thus at least one path partition balances both measures. Complementing preserves both sets of inequalities, and the sum of the two orientation costs is a(I)+b(I); choose the cheaper orientation. QED.

## 2. Interior singleton routing with no base penalty

Normalize core row sums to 1, all entries <=1/2, diagonal zero. Use the group-tree medians and endpoint-block ordering of the earlier sharp theorem. At an interior original node with singleton group j, let the branch masses of a row be l_i,r_i,c_i (c_i=w_ij), and let d_j=sum_i c_i. A row is strict exactly when all three branch masses are <1/2. For a nonstrict row write p_i=max(l_i,r_i,c_i)>=1/2; its original-node contribution is exactly 1-p_i.

Assign strict rows with c_i>1/3 to the singleton S. For the other strict rows use the lemma with

    a_i=1/2-l_i,   b_i=1/2-r_i,   a_i+b_i=c_i.

Choose its cheaper orientation toward L,R. The total chosen deficit of these rows is at most half their total c mass. Thus the original-node load is at most

    n/2 + (d_j - s_j)/2,

where the nonnegative saving is

    s_j = sum_{nonstrict i}(c_i+2p_i-1)
          + sum_{strict i,c_i>1/3}(3c_i-1).                 (1)

The first sum reflects both removal of the nonstrict singleton mass from the free contribution and the row's actual slack below 1/2. The second reflects the fixed singleton assignment deficit 1/2-c_i rather than c_i/2.

Order the free endpoint-block bases along L and R by increasing chosen branch mass (decreasing deficit), closest to the original node first. At the first L base, compared to baseline (n+1)/2, the other L rows add exactly sum_{i in L} a_i - max_{i in L} a_i, while the R rows save sum_{i in R} a_i. Every remaining row contributes at most 1/2. This is nonpositive by the lemma. At a later base of the same block the load cannot increase: moving from one base to the next changes the two own-row terms by p_old-(1-p_new)<=0 because both selected masses are <1/2. All other terms are unchanged (and any nonstrict row contribution is constant along this block). Thus every L or R base has load at most (n+1)/2.

On the singleton block with g assigned strict rows, the omitted row j contributes zero, saving 1/2 from baseline. Other singleton-assigned rows have deficits <1/6, so the load is at most n/2+(g-1)/6. In particular when n=6,7 and d_j<=7/5, g<3d_j<=21/5 implies g<=4, and the same baseline (n+1)/2 bounds these bases. Half-edge bases retain that bound. Consequently for n=6,7 the interior base loads are <=K=2n/3-1/2 whenever the interior column sum is <=7/5 (indeed (n+1)/2<=K). Only the original-node inequality d_j-s_j <= n/3-1 needs attention.

## 3. Sharp cherry loads at six and seven ports

Use the good-pair/bad-triangle choice of Section 3 of the [general sharp theorem](sharp-fixed-treewidth-agent13.md#3-pairing-the-four-heaviest-columns). This guarantees the original cherry load <=K for any n. Its swap estimate (*) in Section 2 remains valid for n=6,7. We refine the base estimates at these two sizes.

At a good cherry a,b, the combined load of omitted rows a,b on a base of the nonsingleton edge is at most w_ab+w_ba<=5/6. Indeed both rows have median in the nonsingleton branch or on a half-mass edge, and their ports are beyond the endpoint block or in the other singleton (in the equality case); in either case their contributions on this edge are their mutual singleton masses. They save at least 1/6 relative to the baseline of 1 for the two rows. On a singleton base the corresponding omitted row is absent, saving 1/2.

There are at most n-2 free strict medians. At n=6 the only balanced groups with possible overload have size 2 in counts (2,1,1). In (*) the crossover q/(M+q)=1/3, and the extra (g-1)/6 is at most 1/6, canceled by either omitted-row saving. At n=7, counts (2,2,1) may give extra (g-1)/4<=1/4, which after saving 1/6 is <=1/12<(n-6)/6=1/6. The smaller free groups also satisfy the target.

At a special bad-triangle cherry there are at most n-3 free strict rows, with at most one fixed strict row assigned its largest singleton branch (if strict). For n=6 the free group sizes are at most one, so ordinary free bases have no overload. At n=7 free counts (2,1,1) give at most 1/6 extra, exactly the allowance. On the fixed singleton block the omitted row saves 1/2, and the swap argument bounds extra by g/4 (for m>=3); g<=2, so the saving suffices. For m<=2, g<=1, and the crude extra <=1/2 also suffices. If the third triangle row is nonstrict there is no fixed assignment and the same free count bound applies. All cherry bases are safe.

## 4. Selecting the singleton at seven ports

Set n=7, K=25/6. If the fifth largest column sum is <=4/3, choose the four largest columns for the cherries by the earlier pairing rule. Every interior column has d_j<=4/3, so (1) gives the needed original-node bound. The remaining loads follow Sections 2-3.

Otherwise let H be the set of five heaviest columns, each d_j>4/3. There are exactly five such columns (six would exceed total mass seven). Let the other two columns be low columns and write e_j=d_j-4/3 for j in H. Then

    sum_{j in H} e_j = 1/3 - total low-column mass <=1/3.

Choose one heavy singleton j and make the other four heavy columns the end cherries. The low columns are interior singleton ports, each of column sum <=1/3. The high singleton j can be placed so that both low columns are on either side of it, or one on each side.

First suppose there is a bad pair a,b in H (w_ab+w_ba>5/6). Then w_ab,w_ba>1/3, so

    (3w_ab-1)+(3w_ba-1)>1/2>e_a+e_b.

For at least one endpoint j, the other endpoint's row has c=w_{ij}>1/3 and 3c-1>=e_j. This row's saving in (1) is at least 3c-1 regardless of its median status: if nonstrict its saving is c+2p-1>=c>=3c-1 (c<=1/2), otherwise it is assigned S. Choose this j. Pair the four other heavy columns using the good/bad-triangle rule; any placement of the low columns gives the necessary d_j-s_j<=4/3.

Now suppose every pair in H is good. All three perfect matchings on any four of them are allowed. Choose i in H minimizing e_i, so e_i<=1/15. Consider using i as the heavy singleton. Let L_i be the total weight of row i on the two low columns. If some two-pair partition of H minus i gives a difference of its two pair masses of absolute value at least e_i-L_i, put both low columns on its heavier side. The omitted row i is nonstrict and its saving in (1) equals the absolute difference of its two nonsingleton masses, at least e_i. This gives a valid layout.

If no such partition exists, L_i<e_i and the absolute pair-sum differences of the four weights on H minus i are all less than e_i-L_i. For any one of these four weights x, four times x equals their total 1-L_i plus a signed sum of the three pair-sum differences. Hence

    x > (1-L_i-3(e_i-L_i))/4
      = (1-3e_i+2L_i)/4 >= 1/5.

Order those weights x_1>=x_2>=x_3>=x_4. Among the two indices carrying x_3,x_4 choose j with smaller e_j; then e_j<=1/6, since all e_j sum to <=1/3. Use j as the heavy singleton, put x_1,x_2's indices together at one cherry, and pair i with the remaining heavy index at the other cherry. Place both low columns on the x_1,x_2 side of the singleton j. Row i then has a branch of mass x_1+x_2+L_i >= (1-L_i)/2+L_i >=1/2. It is nonstrict, and its saving in (1) is at least its singleton weight w_ij>1/5>e_j. Thus this layout too has d_j-s_j<=4/3.

The chosen heavy column has d_j<=7-4*(4/3)=5/3; if its column sum exceeds 7/5, the base proof in Section 2 still works: g<3d_j<=5, so g<=4 (strict inequality uses all other heavy columns >4/3). All other interior columns are low. Hence all group-tree nodes and root bases satisfy K=25/6, proving A_6<=25/6 by the crown-core reduction. The previously proved matching lower example gives equality.

## 5. Six-port partial result and diagnostics

For n=6 the sharp target is K=7/2. If the fifth largest column sum is <=1, the four largest columns can be placed at the cherries, and all interior original nodes have d_j-s_j<=1. Section 3 treats every cherry and Section 2 every interior base, yielding the desired bound. If the fifth largest exceeds 1 there are five heavy columns and one low column. Choosing one heavy interior singleton j with d_j-s_j<=1 would suffice. The [treewidth-five companion](sharp-treewidth-five-agent13.md) resolves this remaining heavy-column case by complementary-pair averaging and the exceptional singleton-base estimate, proving A_5=7/2.

The [integer construction diagnostic](../sims/crown_median_n7_agent13.py) enumerates legal heavy-singleton layouts at n=7 when necessary, uses the consecutive-pair two-measure lemma and actual weighted port paths, and checks 600 matrices for each n=7,...,14. All 4,800 passed; the tests include concentrated heavy columns, bad triangles, sparse/dense cases and sharp examples. Source SHA-256 4f7f7a4548cf8f662ec725c4c1e21ac07443ebccf2c3077eea08ed8309a0f089. The proof is analytic; these tests are diagnostics, not premises.

No original-problem count change. Independent mathematical reviews and comprehensive priority assessment are pending.
