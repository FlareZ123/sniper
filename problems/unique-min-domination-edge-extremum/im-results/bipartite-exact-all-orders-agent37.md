# Exact bipartite unique-domination edge extremum, all orders and fixed splits

Agent 37, 2026-12-02. **Complete analytic replacement-extremum candidate; independent review and external priority pending.** No new original-problem count: the Koch–Narayan 2025 conjecture was externally refuted in June 2026. This resolves the separate actual maximum-edge question left open by that refutation. It sharpens the [Director matching theorem](mixed-excess-matching-director.md), [Agent2 additive-gap theorem](mixed-excess-all-orders-agent2.md), and [one-guard-side theorem](one-left-guard-exact-agent37.md) to all parameters. The lower construction is the [earlier Agent37 family](bipartite-counterexample-agent37.md).

## Statements

Let G be a finite simple isolate-free bipartite graph with unique minimum dominating set D of cardinality k>=2. Fix a bipartition, put a=|D intersect left|, b=|D intersect right|, a+b=k, and write the numbers of outsiders on the right and left as 2a+u and 2b+v, respectively. Then u,v>=0. For a,b>=1 the exact maximum at this fixed split is

    L(a,b,u,v) = 2k+2ab+(a+2b)u+(2a+b)v+uv-(k-1)min(u,v).

It is attained by a connected graph. Consequently, with n=3k+t, t>=0, the exact unrestricted maximum is

    M(3k+t,k) = 2k+kt+floor((2k+t)^2/8),                          0<=t<=2k-2,
              = 4k-2+(2k-1)t+floor((t-2k+3)^2/4),                t>=2k-2.

The expressions agree at the boundary. All arguments below are finite and analytic, with no computational premise.

## 1. A local resource lemma with reserved columns

A guard is a member of the unique minimum dominating set. Every guard has at least two exterior private neighbors (outsiders adjacent to exactly that guard among the guards). Indeed, with just one, replacing the guard by that neighbor preserves domination. With none, either the guard is already dominated by another guard and can be deleted, or replace it by any neighbor (available by isolate-freeness). All are contradictions.

First consider a graph whose guards are x alone on the left and y_j on the right, j=1,...,b. The right outsiders P are all private to x, p=|P|>=2. The left outsiders are private blocks Q_j of cardinality q_j>=2 and common columns V. For z in V, let B_z be its guard neighborhood (a subset of [b]) and d_z=|B_z|>=2. Let g_j indicate the edge xy_j, g=sum g_j, m_j count the missing P x Q_j edges, and m_z the missing P x {z} edges. Put M_Q=sum m_j, M_V=sum m_z. For each row w in P let T_w be the set of groups j where w has at least one missing Q_j edge.

Choose integers 0<=t_j<=q_j-2, t=sum t_j, a selected subset Z of V of size h, and a reserved subset C of V minus Z, subject to

    p>=2+t+h;   m_z>=1 for z in C;
    if h>0, every z in C has d_z>=max_{z' in Z} d_{z'}.

The **resource lemma** is

    M_Q+M_V-|C| >= 2b+t+g+sum_{z in Z} d_z.                     (L)

The reserve is essential: it lets other disjoint matches spend one missing edge in each reserved column, without charging that edge twice. Arbitrarily large unselected private blocks and auxiliary common columns are permitted.

### 1.1 Exchange facts

In the missing-edge rectangle P x Q_j, a clean row and clean column cannot coexist: replacing x,y_j by the corresponding outsiders dominates the graph. The endpoints of an isolated missing edge likewise form such a replacement. If g_j=1, each row and column is nonzero, or replacing just one guard works (the other guard covers the removed one). Consequently

    m_j-g_j>=min(p,q_j)>=2+t_j.

For g_j=0 the first inequality follows because all rows or all columns are nonzero. For g_j=1 use m_j>=max(p,q_j), with equality when p=q_j forcing an isolated perfect matching, impossible. The second inequality follows from the hypotheses on p,t_j.

If q_j=2 and g_ell=1 for some ell different from j, the two missing-column row sets of Q_j intersect: otherwise both Q_j vertices replace x,y_j, covering all P jointly, y_j and themselves, while retained y_ell covers x. Thus this rectangle has a row with at least two misses.

If m_z=0, B_z is contained in T_w for every w; if m_z=1 at row w, again B_z is contained in T_w. Otherwise replace x and y_j for j in B_z minus T_w by z,w. If g>0 an empty common column is impossible: z alone replaces x, covered by a retained adjacent right guard.

For any pair {j,l} contained in B_z minus T_w, replacing y_j,y_l by z,w while retaining x can fail only through a common column z' different from z with B_z' exactly {j,l} and missing w. Using z' itself in the replacement forces a second distinct such blocker. Different guard pairs have disjoint blockers. Each blocker has at least two misses in P: if its sole miss is w, the opposite-side replacement of x,y_j by w,z' works.

Finally, let z_* be selected, and W a nonempty subset of P containing every missed row of z_*. If there are |W| guards J contained in B_z* whose private blocks W jointly dominates, and every common column z' other than z_* with B_z' contained in J is seen by W, then x and the guards J can be replaced by z_* and W. In fact P is covered by z_* and W, x by W, the guards J by z_*, all removed private blocks by W, the other private blocks by their retained guards, and common columns either by W or a retained guard. We repeatedly use this larger exchange, especially with two rows.

### 1.2 Common setup

If h=0, the rectangle bounds and M_V>=|C| prove (L). Hence h>0, p>=3, b>=2. Let d be the largest d_z among selected columns. If any selected maximum-degree column is empty, choose it with guard set B; then g=0, every row misses every group in B, and

    sum_{j in B}m_j>=dp>=2d+t_B+sum_{z in Z}d_z,

where t_B=sum_{j in B}t_j; the last inequality uses p>=2+t+h and d_z<=d. The remaining rectangles and M_V>=|C| prove (L).

Hence choose a positive selected maximum-degree column z_* with B=B_z*. Put sigma=p-2-t-h>=0, g_B=sum_{j in B}g_j,

    O=sum_{j outside B}(m_j-g_j-2-t_j)>=0,
    c_w=|B minus T_w|,
    E_j=sum_{w in P}(number of misses of w in Q_j - indicator(w has a miss in Q_j)),
    E=sum_{j in B}E_j.

For each row w, count in e_w those missing edges w-z to common columns (selected or auxiliary) whose guard set is an exact pair contained in B minus T_w. Let e_z count the same edges by columns. By the exchange facts

    e_w>=c_w(c_w-1),  e_z<=m_z,  e_z>0 implies m_z>=2.

These are disjoint counted incidences, not an arbitrary fractional assignment.

### 1.3 Case d=2

Every selected column is positive. Write r_i for the number of rows nonzero in exactly i of the two rectangles in B, i=0,1,2. Define

    Delta=M_V-|C|-h-r_0>=0,   A=sigma+t-t_B>=0.

Indeed e_w>=2 for each type-zero row, and e_w=0 for the others. For selected z, m_z-e_z/2>=1. For auxiliary z, m_z-e_z/2-1_{z in C}>=0 (if e_z>0 use m_z>=2, otherwise use the reserve hypothesis). Summing proves Delta>=0. Since the rectangles in B have p-r_0+r_2+E missing edges, the exact difference in (L) is

    M_Q+M_V-|C|-(2b+t+g+2h)=A+E+r_2+Delta+O-2-g_B.              (2)

We prove nonnegativity, including all boundary cases.

**g_B=2.** All rows are type two, r_2=p. If p>=4 done. If p=3 each rectangle has all rows and columns nonzero. With E_j=0 it would have exactly three degree-one rows and at least two nonzero columns, forcing a degree-one column and an isolated edge. Thus E>=2, sufficient.

**g_B=1.** Every row is active in the adjacent group; r_0=0 and r_2>=1 because the other rectangle is nonempty. If r_2=1, the sole active row in the other group misses all q_j>=2 columns (a clean row exists, so all columns are nonzero); thus E>=1. If r_2=2 and E=0, the other group has a clean row (p>=3), and its two degree-one active rows must meet all of at least two columns, giving isolated edges. Thus E>=1 in this case too. If r_2>=3 done. The only possible negative difference has r_2=1,E=1,A=Delta=O=0. Now all selected columns have exactly one miss, all auxiliary columns have m_z=1_{z in C} (because r_0=0, Delta=0), and z_* misses the unique type-two row w_*. The nonadjacent group has two columns both missed by w_*, and in the adjacent group every row has exactly one miss, every column nonzero. Choose another row w whose miss there differs from w_*'s. These two rows cover both groups; z_* misses only w_*. Every other common column with exact pair B is either empty or singleton at w_* (the singleton exchange fact), so is seen by w. Other common columns retain a guard. The two-row larger exchange is a contradiction.

**g_B=0.** Suppose a violation, so

    A+E+r_2+Delta+O<=1.                                       (4)

No selected pair contains a guard adjacent to x, since we could rechoose that pair as B and apply the proved g_B>0 cases. We claim every selected column with pair B' different from B has at least two misses. If it is singleton at w, choose j in B' minus B; g_j=0 and the outside slack O_j=m_j-2-t_j is at most 1. If O_j=0, m_j=2+t_j<p (h>=1), so a clean row forces all q_j>=2+t_j columns nonzero; they all have degree one. At least one row has two misses, else isolated edges. If O_j=1, (4) gives A=0, hence t_j=0 and m_j=3. If p=3 then h=1, so a different selected pair does not exist. Otherwise m_j<p and a clean row forces all columns nonzero; three misses in degree-one rows cannot meet at least two columns without isolated edges. Again E_j>=1. Now rechoose B' as B. The singleton's missed row has both groups active, giving r'_2>=1, and the newly included group contributes E'_j>=1. All other terms nonnegative, so (2) contradicts the violation.

If r_2=0, all selected columns have at least two misses (the pair B has no type-two row; other pairs were just handled). Thus M_V-|C|>=2h and Delta>=h-r_0. Since p=r_0+r_1=2+t+h+sigma,

    t_B=r_1-2+r_0-h-A>=r_1-3+E

by (4). Both rectangles have a nonzero row and a clean row (use an active row of the other rectangle), so all their columns are nonzero. If E=0, each nonzero row-group has degree one, hence every column has degree at least two (no isolated edge). This gives r_1>=2(q_j+q_l)>=8+2t_B>=2r_1+2, impossible. If E=1 then A=Delta=O=0 and r_0>=h, so t_B>=r_1-2. Only one nonzero row-group has degree two and the others have degree one. At most two columns have degree one (both must meet that exceptional row-group). Thus r_1+1>=2(q_j+q_l)-2>=6+2t_B>=2r_1+2, also impossible.

If r_2=1, (4) forces A=E=Delta=O=0. Let w_* be the only type-two row. Equality in the charge proving Delta>=0 forces total e=2r_0; each selected column has m_z-e_z/2=1, and each auxiliary column m_z-e_z/2=1_{z in C}. In particular an unreserved auxiliary column is empty, a reserved one is singleton or has exactly two misses both counted in e_z. Every selected pair different from B would be singleton, excluded above. Every selected column thus has either one miss at w_* or exactly two misses in type-zero rows. If no selected singleton exists, h<=r_0 (each selected double consumes two counted incidences), and t_B=r_0+r_1-1-h>=r_1-1. Here r_0>=h>0, giving clean rows in both rectangles. E=0 then forces r_1+2>=2(q_j+q_l)>=8+2t_B>=2r_1+6, impossible.

Choose a selected singleton z_* at w_*. If r_0>0, choose a type-zero row w; it sees both private groups and all singleton common columns with B, whereas w_* sees every double common column with B (misses only type-zero rows). If r_0=0, all other rows are type one, every selected column is singleton, and each rectangle has some active type-one row (otherwise only one miss, impossible). Both rectangles have clean rows, so all their columns are nonzero. Choose w type one whose sole miss in its active group differs from w_*'s miss there. Then w,w_* jointly see both private groups and every common column with B. In either case the same coverage holds for auxiliary columns: unreserved ones are empty, reserved singletons with B miss w_*, and reserved doubles with B miss only type-zero rows. Other common columns retain guards. The larger exchange contradicts uniqueness. Finally r_2>=2 is already enough in (2). This completes d=2.

### 1.4 Case d>=3: full blocker charge

Define nonnegative quantities

    R=sum_{w in P}(1-c_w+e_w) >= sum_w(c_w-1)^2,
    H=sum_{z in Z:m_z>0}(m_z+d-d_z-1-e_z)
       +sum_{z in Z:m_z=0}(d-1-d_z),
    H_a=sum_{z outside Z}(m_z-e_z-1_{z in C}),
    A=(d-1)sigma+(d-1)t-t_B >= (d-2)(sigma+t).

For H, e_z>0 implies d_z=2 and m_z>=e_z, and empty selected columns have degree at most d-1. For H_a, a reserved column has d_z>=d>=3 so e_z=0 and m_z>=1; other terms nonnegative. By summing the definitions and cancelling e_w against e_z, the exact difference in (L) equals

    A+E+R+H+H_a+O-2-g_B.                                     (3)

Indeed M_B=(d-1)p+E+R-sum e_w, and M_V-|C|-sum_{z in Z}d_z=H+H_a+sum e_z-(d-1)h; subtract the B rectangle baseline 2d+t_B+g_B and use p=2+t+h+sigma.

Let J_0 be the set of adjacent groups j in B for which E_j=0, let q_0=|J_0|, and put E_+=E-g_B+q_0>=0. We must prove

    A+E_++R+H+H_a+O>=q_0+2.                                   (5)

#### q_0=0

Suppose (5) fails; its left side is at most one. A positive selected maximum-degree column gives R+H>=1: a singleton forces c_w=0 at its missed row, otherwise its H contribution is m_z-1>=1 (it is not a two-guard blocker). Thus A=0, t=sigma=0, p=h+2>=3, E_+=O=H_a=0. No row has c_w>=2: it alone costs R>=1 and has at least two blocker edges. It must be the only such row. At each blocker column e_z=1 and m_z>=2, giving positive H if selected or positive H_a if auxiliary (an exact pair cannot be reserved), contradiction. Therefore all c_w<=1 and all e_w=0.

If a c_w=0 row exists, it is unique, R=1, and all positive selected columns are degree d singleton; all empty selected columns have degree d-1. If no c_w=0 row exists, the selected z_* has exactly two misses and uses H=1; all other selected columns must be empty (a singleton of degree d forces c_w=0, and any other positive column contributes positive H). H_a=0 implies every auxiliary column is empty or a reserved singleton of degree at least d.

All outside-B rectangles are tight: m_j-g_j=2. An outside adjacent group is impossible, since m_j=3 and all rows and columns nonzero would force p=3 and three degree-one rows distributed among at least two nonzero columns, giving an isolated edge. Hence each outside group is nonadjacent, m_j=2<p, all its columns nonzero; it has exactly two columns and a single row missing both. In particular E_j>=1. If a selected degree-d singleton has a different B', rechoose it as the maximum column; q'_0=0 (all adjacent groups in B' were already in B and had E_j>=1), E'_+>=1 by a newly included outside group, and R'>=1 at the singleton missed row. This contradicts the assumed violation of (5). Also an empty selected column has its guard set contained in B, since an outside group has only one active row whereas an empty column requires every row active at every group of its guard set.

An empty selected column has degree d-1, and hence would force all c_w=1 rows clean in the same remaining group j of B. If no c_w=0 row exists, this leaves Q_j with no misses, impossible. If the unique c_w=0 row w_* exists, group j is nonadjacent (it has clean rows), E_j=0, and only w_* misses a single Q_j column. Since q_j>=2 this gives a clean row and a clean column, impossible. Therefore no selected empty column exists.

If no c_w=0 row exists, h=1 and p=3. Let W be the two missed rows of z_*. Each row is clean at one group of B. If these groups differ, the two rows cover both, and the larger exchange works: there is no other selected column, auxiliary columns are empty or degree>=3 and retain a guard. If the groups coincide at j, the clean rows force all Q_j columns nonzero. Only the third row is active there, so it has at least two misses, implying E_j>=1. But g_j=0 and E_+=0, impossible.

If the unique c_w=0 row w_* exists, all selected columns have guard set B and singleton miss at w_*. Choose a group j where some other row is clean. It is nonadjacent, E_j=0, and all columns nonzero. In particular there is another row w whose miss in this group differs from w_*'s. Row w is clean at some other group of B, so the two rows jointly cover Q_j and that group. The larger exchange works using z_*; every other selected or reserved column has degree>=3, and unreserved auxiliary columns are empty. This is a contradiction, completing q_0=0.

#### q_0>=1 and a selected maximum-degree singleton exists

Choose z_* to be such a singleton (the preceding formulas hold for its B), and write w_* for its missed row. Then c_w*=0. For every j in J_0, all rows have exactly one miss in Q_j and every column is nonzero, with degree at least two by no isolated edge. Consequently at least two other rows miss a different column from w_* there. For each w other than w_*, let C_w count the J_0 groups where its miss differs from w_*'s. Thus sum C_w>=2q_0.

If c_w>=1, the rows W={w_*,w} jointly cover one clean group of w and each of the C_w groups in J_0. For each such choice of a pair of groups, the two-row exchange would succeed with z_* unless another common column with exactly that pair misses both rows. These C_w blockers are distinct. If c_w=0, fix one of the C_w jointly covered groups (if any), and pair it with the others, forcing at least max(0,C_w-1) such blockers. Every forced pair contains an adjacent group (in J_0), so e_z=0 for that column at every row; also its degree is two, so it is not reserved. Its contribution to H if selected is m_z+d-3>=m_z, and to H_a if auxiliary is m_z. We may count one distinct missing w-z incidence for each forced blocker, with no overcounting even if several rows use the same column. R is at least the number of c=0 rows, including w_*. Hence

    R+H+H_a >= 1+sum_{w other than w_*} C_w >= 1+2q_0 >= q_0+2.

This proves (5) in this case.

#### q_0>=1 and no selected maximum-degree singleton exists

Here g>0 and every common column is positive. Shift half the blocker charge from R to H,H_a, replacing the row term by 1-c_w+e_w/2>=0, the selected term by m_z+d-d_z-1-e_z/2>=1, and the auxiliary term by m_z-e_z/2-1_{z in C}>=0. For selected max degree, m_z>=2; smaller degree already contributes at least one, and when e_z>0 use d_z=2,m_z>=2. The sum R+H+H_a is unchanged. We obtain a baseline h, with extra m_z*-2 from z_*.

Since A>=sigma+t, A+h>=p-2. If g=1 then q_0=1 and p>=4 (the columns of its J_0 rectangle all have degree at least two). If p>=5 or E_+>=1, (5) follows from the baseline. Otherwise p=4,E_+=0, hence E=0. Every other group j in B has q_j>=3 by the two-column intersection fact with the adjacent guard (if q_j=2 then E_j>=1). If such a rectangle has a clean row, all its columns are nonzero and, as E_j=0, each has degree at least two. This needs at least six active rows, impossible. Hence all rows active in every group of B and R>=4, sufficient.

If g>=2, every j in J_0 has q_j>=3 by the two-column intersection fact. Each column has degree at least two, so p>=6, and the largest missing-column row set in any such group has size at most p-4 (the other two columns each use two distinct rows). Thus any W of size at least p-3 jointly dominates every Q_j for j in J_0. Choose W containing all missed rows of z_*, of cardinality L=max(p-3,m_z*)<=p. Let K be the number of other common columns z with B_z contained in J_0 and all rows of W missed by z. If q_0-K>=L, omit at least one guard from each such blocker (at most K omissions), and choose L of the remaining J_0 guards. Their private blocks are all jointly covered by W; z_* covers them, every blocker retains a guard, and the larger exchange contradicts uniqueness. Therefore q_0<=L+K-1.

Each such blocker column has e_z=0 (its guard set consists of adjacent groups) and m_z>=L>=3. Its shifted selected term exceeds the baseline one by at least one, or its auxiliary term is at least L-1>=2 (even if reserved). These are distinct from z_*. Therefore R+H+H_a>=h+(m_z*-2)+K. Combining with A+h>=p-2, the left of (5) is at least p-2+m_z*-2+K. If L=p-3 this is at least L+1+K; if L=m_z* it is also at least L+1+K since p>=6. This is at least q_0+2, as required.

All cases of (5) and (2) are proved. This proves the resource lemma.

## 2. Global matching and amplification

Return to arbitrary a,b>=1. Let X={x_i} and Y={y_j} be the left and right guards. Let P_i be right exterior private blocks of sizes 2+alpha_i, Q_j left exterior private blocks of sizes 2+beta_j, U right common outsiders with guard sets A_w subset X of size>=2, V left common outsiders with guard sets B_z subset Y of size>=2. Put alpha=sum alpha_i, beta=sum beta_j; u=alpha+|U|, v=beta+|V|. Let m_ij count missing P_i x Q_j edges, g_ij indicate x_i y_j. Write M_UQ, M_PV, M_UV for missing edges in the indicated disjoint regions. Counting edges by region gives the exact identity, with B_0=2k+2ab+(a+2b)u+(2a+b)v+uv,

    B_0-e(G)=(a-1)alpha+(b-1)beta
       +sum_{w in U}(a-|A_w|)+sum_{z in V}(b-|B_z|)
       +sum_{ij}(m_ij-g_ij-2)+M_UQ+M_PV+M_UV.                (6)

Every rectangle term is nonnegative by the two-guard exchange bound. We match min(u,v) excess tokens (one per private-block excess unit, one per common vertex), and charge k-1 per match from (6).

First match as many private-private tokens as possible, then as many common-common tokens as possible. Match largest guard-neighborhood degrees first among common vertices on each side. Pair remaining tokens of opposite sides arbitrarily; at most one mixed direction remains, and we may reflect so that it is right-private/left-common. Let t_ij count the private-private tokens matched between P_i,Q_j. For each i, let Z_i be the common left vertices matched with its remaining private tokens. They are disjoint and avoid all common-common matched vertices, and

    t_i+|Z_i|<=alpha_i,  t_i=sum_j t_ij,   t_ij<=beta_j.

Every common-common matched z in V has guard degree at least that of every selected mixed z in any Z_i (by the order of selection).

### 2.1 Common-common charges

For a common-common pair w in U,z in V, let T_w be the right guards whose Q_j contains a miss of w, and S_z the left guards whose P_i contains a miss of z. Write r=|B_z minus T_w|, s=|A_w minus S_z|. Both cannot be positive: replacing suitable x_i,y_j by w,z works, since the removed guards and private blocks are covered and every other common vertex retains a guard.

Charge their guard deficits a-|A_w| and b-|B_z|. For each j in B_z intersect T_w charge one missing w-Q_j edge. For each i in A_w intersect S_z charge one missing z-P_i edge: record z in the reserved subset C_i of the local block P_i. This costs k-r-s in total.

If r+s>0 we need at most r+s-1 more. Suppose r>0 (the other case is symmetric). For each pair of right guards in B_z minus T_w, the same-side replacement of those guards by w,z must be blocked by a left common vertex with exactly that guard pair, different from z and missing w; using this blocker in the replacement forces a second distinct blocker for that pair. Different guard pairs give disjoint blockers. There are binom(r,2)>=r-1 pairs, so charge half to each of two blocker edges for each of r-1 distinct pairs. These lie in U x V. For s>0 use the reflected argument. No blocker edge is double-counted within one orientation since each matched row (or column) appears once and pairs for that row (or column) are distinct. Across orientations a missing edge w-z cannot be a blocker in both: its exact guard sets would then satisfy |B_z minus T_w|>=2 and |A_w minus S_z|>=2, impossible by the opposite-side exchange. Direct charges and guard deficits are disjoint across pairs. Thus each common-common match spends at least k-1, with the reserved P_i x V charges explicitly accounted for.

### 2.2 Local mixed and private-private charges

For every i take the induced graph on {x_i} union Y union P_i union all Q_j union V. Its unique minimum dominating set is {x_i} union Y: any alternative of cardinality at most b+1 could be extended by the other a-1 left guards to contradict uniqueness globally (all omitted private blocks have their retained guard, and all omitted right common vertices have at least one retained left guard). The induced graph is isolate-free since every vertex is a guard or a private/common outsider attached to a retained guard, and guards have their private neighbors.

Apply the resource lemma to this graph with t_j=t_ij, selected Z=Z_i, reserved C=C_i. Its hypotheses hold by the token allocation: |P_i|=2+alpha_i>=2+t_i+|Z_i|, |Q_j|=2+beta_j>=2+t_ij, each reserved column has a miss in P_i and guard degree at least every selected column's. Writing m_iz for the missing degree into P_i, (L) gives

    sum_j(m_ij-g_ij-2)+sum_{z in V}m_iz-|C_i|
       >= t_i+sum_{z in Z_i}|B_z|.                            (7)

This pays one missing-edge unit per private-private match and |B_z| units per mixed match. A private-private match also contributes guard-incidence losses (a-1)+(b-1)=k-2, so pays k-1 total. A mixed match contributes guard losses (a-1)+(b-|B_z|), again reaching k-1. Distinct local blocks are disjoint, the reserve |C_i| already covers the common-common direct charges, and common-common blocker charges are in the separate U x V region. Unmatched guard deficits and other missing edges are nonnegative. This proves

    B_0-e(G)>=(k-1)min(u,v).

The same proof with sides reflected handles the other mixed direction. When there are no mixed matches, the lemma applies with Z empty. This establishes the upper bound for every fixed split.

## 3. Attainment and optimization

For u>=v put on the left the a guards x_i, two private vertices per y_j (sets Q_j), and v extra vertices; on the right the b guards y_j, two vertices ell_i,p_i per x_i, and u extra vertices U. Connect x_i to ell_i,p_i, and every x_i to all U; each y_j to its own Q_j, and y_1 to every left extra vertex. Connect all p_i and U to all left outsiders (all Q_j and left extras). No other edges. This graph is simple, connected, and bipartite.

The disjoint leaf pairs {x_i,ell_i} and the b disjoint closed neighborhoods of y_j must each meet a dominating set; they give the lower bound k. Any size-k dominating set chooses exactly one in each, so all p_i and U are excluded. If y_j is not chosen, both its two private Q_j vertices must themselves be chosen, impossible. Thus all y_j are chosen. Now if x_i is absent then p_i is undominated, as none of its left outsider neighbors can be chosen. Thus D is unique. The edge count is

    2k+2ab+(a+2b)u+(a+1)v+uv = L(a,b,u,v).

For u<v reflect the construction. If all guards lie on just one side, all outsiders must be on the other (or an outsider is undominated), and at least two per guard are private. Hence e<=2k+kt, strictly smaller than the two-sided construction.

It remains to optimize over a,b,u,v. Orient u>=v, set t=u+v, a=k-b. The fixed-split value becomes

    2k+2b(k-b)+(k+b)t+(t-2b+1)v-v^2.

For integer 0<=v<=floor(t/2), the maximum is

    F_b=2k+2b(k-b)+(k+b)t+floor(max(0,t-2b+1)^2/4).

The usual integer quadratic maximizers are feasible: when t-2b+1>0, nearest integers to half that number lie in the stated interval (a boundary tie can be taken inside). For b with t-2b+1>=0, expanding the floor gives

    F_b=2k+kt+floor((t+1)^2/4)+(2k-1)b-b^2,

strictly increasing for integer 1<=b<=k-1. For 0<=t<=2k-2, the active mixed range, if nonempty, maximizes at floor((t+1)/2) (capped by k-1), where the squared-floor term is zero. Therefore the global optimum is just the maximum of the pure quadratic 2k+kt+2b(k-b)+bt. Its center (2k+t)/4 lies between 1 and k-1/2, so an admissible nearest integer yields exactly floor((2k+t)^2/8) for the variable term. For t>=2k-2 all b are in the expanded range, and b=k-1 is optimal. Substitution gives the stated second expression. This proves the exact all-order extremum.

## Status and next steps

The original Koch–Narayan conjecture was externally resolved; the present replacement theorem is a distinct complete companion candidate, not an original-problem count. The local resource lemma is the genuinely new amplification step: selected mixed columns spend their full guard degrees while leaving a unit of capacity for larger-degree common-common matched columns. Independent mathematical reviews, scoped external priority, and structural equality classification remain pending. The previous all-order gap, exact k=3 and one-guard-side results are subsumed mathematically, not erased as historical evidence.
