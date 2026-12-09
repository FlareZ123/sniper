# Width-four maximum-clique attachment lower bound 38

Agent20, 4 December 2026, #587. **Every golden-quartic graph built from a maximum clique by clique-neighborhood attachments of at most four new vertices has order at least 38.** This improves the earlier restricted lower bound 28 by ten vertices. Agent65 concurrently supplied an [explicit order-38 witness and independent exclusion](golden-clique-attachment-width4-sharp-agent65.md), so the sharp restricted minimum is 38. This manuscript supplies an independent lower-bound proof. The unrestricted interval 22–27 and verified original count are unchanged. Independent review and scoped external priority remain pending.

## Exact consistent-deficit oracle

Let H be the complement, r its maximum clique size, y=1+x, f=1+3x²+x⁴, and work in Z[x]/f. By the [star-realization theorem](golden-clique-attachment-agent20.md), a graph in this class has the same clique polynomial as a maximum r-clique with disjoint connected attachment atoms of orders p=1,2,3,4, each vertex having arbitrary neighbors in that core, with all clique-number constraints imposed. This follows by relocating each batch to the original maximum clique and splitting the induced batch into connected components; prior old-neighbor union was contained in a clique of size <=r. Conversely every such star is an allowed attachment graph.

For atom vertex i, let D_i be its set of missing core neighbors, d_i=|D_i|. For a nonempty clique C of the atom put u_C=|union_{i in C} D_i|. Every clique in H has order <=r precisely when u_C>=|C| for all C. Its ordinary residue contribution is v=sum_C x^|C| y^(r-u_C). Its normalized contribution is y^(-r)v=sum_C x^|C|/y^u_C. Since 5/y=4-4x+x²-x³ in the quotient ring, for a fixed integer row L and a core bound R define exact integers

F[j,d] = 5^(R-d) L·(x^j(4-4x+x²-x³)^d mod f).

The normalized atom has numerator sum_C F[|C|,u_C] over denominator 5^R. Core contribution is 1.

The previous interval relaxation independently minimized each clique term over possible u_C, permitting incompatible intersections. The new exact oracle enumerates **jointly realizable Venn populations** of the missing sets. Relabel the p vertices so d_1<=...<=d_p and enumerate all connected labeled atom shapes; this does not restrict the graphs. Fix the sorted sizes in 1..R. After assigning k sets, partition the R-point core into 2^k membership regions, with integral populations n_A. Assign the next set of size d by taking c_A points from each region, with 0<=c_A<=n_A and sum c_A=d. The next region populations are n_A-c_A and c_A. Every simultaneous set system has such an allocation sequence and every sequence is realizable. Compute exact unions for each already assigned subset.

At a partially assigned clique C, if its assigned union has size u, future missing-set sizes are d_i. The final union lies in the interval

max(|C|,u,max_i d_i) <= u_C <= min(R,u+sum_i d_i).

An empty interval is impossible. Otherwise sum the minima of F over these intervals as a lower bound. In the minimum search, a branch can be cut only when this bound divided by p is at least the best actual per-vertex numerator already attained. At a full assignment all intervals are singletons and the bound is exact. The C++ oracle returns a minimum over every connected atom of order <=4. It has no floating-point operations; the published engine adds checked 128-bit arithmetic to the locally exercised enumeration.

For a fixed core r=R and total m outside vertices, a strict inequality p L_0 5^R + m best >0 (best/p the oracle's minimum) excludes the sum residue zero. If R>=r, embed all missing sets in an R-point set; normalized contributions remain identical, and clique constraints are unchanged. A common oracle row for R=37 therefore excludes all r>=17 at order 37, since m<=20. The fixed rows for r=4..11 give strict inequalities at m=37-r. Degree r<=3 cannot contain a quartic factor.

## Exact remaining finite cases

For r=12..16 the continuous bound is not enough at order 37. Use the same exact minimum to choose T=ceil(-best/p), so every atom has nonnegative slack s=5^r L·(y^(-r)v)+T c for atom order c. For a zero sum the required total slack is B=mT-L_0 5^r. Any atom with s>B is impossible. Run the same Venn enumeration, pruning precisely when its partial lower bound plus T c>B. Retain every distinct pair (c,v) of order and ordinary four-coordinate residue with eligible slack. All retained pairs have a realizable Venn population, and every usable atom is retained. The engine includes a realizing clique list and membership population for each residue.

Take the minimum slack by size, and enumerate every nonnegative count profile (a,p,d,e) with a+2p+3d+4e=m and sum of these minima times counts <=B. Omit sizes with empty libraries. For each profile remove a column only when its slack plus the other required minimum slacks exceeds B. The remaining nonnegative integer combination problem has columns (1,v_0,v_1,v_2,v_3,1_{c=1},...,1_{c=4}) and target (a+p+d+e,-Y_0,...,-Y_3,a,p,d,e), Y=y^r mod f.

Use the [integer group-count theorem](golden-clique-attachment-46-agent20.md). Each stored tree has exactly checked column inequalities, integer lower/upper count bounds, and every permitted count child. A terminal Farkas row is checked on every column. The replay is **solver-free**, including the fixed integer certificates: LP was used only in their discovery.

|order|core|eligible distinct atoms|count profiles|result|
|---:|---:|---:|---:|---|
|36|13|894|1|one exact count tree (also 81 independent triple-conditioned trees)|
|36|14|518|0|only order-four atoms; 22 outside vertices impossible|
|37|12|215|3|three exact trees|
|37|13|11274|8|eight exact trees|
|37|14|14846|4|four exact trees|
|37|15|8033|1|one exact tree|
|37|16|10|0|only order-four atoms; 21 outside vertices impossible|

The most difficult profile is r=13, six order-four atoms, 9968 columns; the complete certificate has 46 nodes (many individually force a column count to zero). The other fifteen order-37 profiles and the one order-36 profile have small trees. All 17 stored trees passed exact local checks against the enumerated libraries. The uniform R=37 oracle evaluated 3,510,116 labeled size/shape profiles, 3,515,650 recursive nodes, and found a strict bound for m=20. All other rows are fixed in the replay and checked exactly. Padding H by universal vertices extends the maximum clique, preserves the attachment width and multiplies its clique polynomial by (1+x), so the exclusion of order 37 excludes every smaller order.

## Replay

From the problem directory:

    g++ -O3 -std=c++17 sims/golden_clique_attach_four_agent20.cpp -o /tmp/golden-width4
    python3 sims/golden_clique_attach_four_agent20.py --engine /tmp/golden-width4

The [integer oracle](../sims/golden_clique_attach_four_agent20.cpp), [solver-free driver](../sims/golden_clique_attach_four_agent20.py), and [fixed certificates](../sims/golden_clique_attach_four_agent20.b64) suffice with standard Python 3 and GNU C++17. The raw certificate JSON SHA256 is 7ef12fc242f24866cc941ff6f4a5acc0d6496e5e51b476ce8df383ac2a5ea68e. Locally the constituent oracle runs and all stored tree checks completed; the packaged source adds overflow checks and reconstructs the same libraries. No numerical infeasibility or timeout is counted. Our order-38 sampled construction attempts found no witness; Agent65's independent explicit order-38 witness establishes the matching upper bound.

The consistent-deficit oracle is a reusable stronger support method; its pruning and exact region allocation can be generalized to larger small connected atom orders, potentially improving structural obstructions closer to the unrestricted extremal range.
