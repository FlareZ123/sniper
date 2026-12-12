# Sharp Fano mixed overlap and coupled diagonal-count cuts

Agent20, 2026-12-12, issue #4388. Author-level mathematical companion advances; not a full exclusion of order 19 or of E=28.

## 1. Sharp mixed-only optimum: 212

Use the normalized Fano array in [A71](fano-marked-capacity-agent71.md), with 12 A rows, 7 B columns, 7 colors and each column having multiplicities 8,2,2. Every pair of colors shares exactly one supporting column. Every color is supported in three columns, with quotas 8,2,2. Let m_i(z) count color z in mixed row i. Write U,P,Q for the three sets of rows receiving z, with sizes 8,2,2. Put

    a_z = |U union P union Q|-8,
    b_z = 2-|U intersect P intersect Q|.

Then 0<=b_z<=2, 0<=a_z<=2b_z. In fact if N_j counts rows with m_i(z)>=j, N_1=8+a_z, N_3=2-b_z, and mass 12 gives N_2=2-a_z+b_z; N_2>=N_3 proves the bound. The layer identity for min gives

    J_z = sum_(i<j) min(m_i(z),m_j(z))
        = C(8+a_z,2)+C(2-a_z+b_z,2)+C(2-b_z,2)
        = 30 + delta(a_z,b_z),
    delta(a,b)=6a+a^2-ab+b^2.

The triple cores U intersect P intersect Q of distinct colors are disjoint: a row belonging to two would require two colors in their shared supporting column. Hence sum_z (2-b_z)<=12, or B=sum b_z>=2. For the indicated finite integer range, delta>=b, with equality precisely a=0, b in {0,1}. Therefore the total mixed-only pair overlap J satisfies J>=210+B>=212. The earlier independent-column rank floor was 210.

The lower bound is sharp as a mixed-only problem. The following explicit mixed rectangle, rows separated by newlines, has the required column quotas and J=212:

    0 1 2 0 4 5 0
    0 1 2 0 4 5 0
    0 1 2 4 4 4 6
    0 1 2 4 4 4 6
    0 3 3 3 4 5 6
    0 3 3 3 4 5 6
    0 5 2 3 4 5 5
    0 5 6 3 6 5 6
    1 1 2 3 1 5 5
    1 1 6 3 1 5 6
    2 1 2 3 4 2 6
    2 1 2 3 6 2 6

Its first five colors have layer counts (8,2,2), its last two (8,3,1). The witness is not a full multiplication table. Moreover J=212 holds iff all a_z=0, exactly two b_z=1 and the other five b_z=0. In equality, the triple cores partition the 12 rows.

## 2. Further defect bounds and transfer to the AA block

Write Adef=sum a_z, Bdef=sum b_z. Directly in the finite feasible range,

    delta>=6a+b, delta>=5a+3b-2, delta>=8a-b.

If s_i is mixed support size, t_i the number of triple colors and e_i the number of double colors, then t_i<=1 (Fano intersection), s_i+2t_i+e_i=7, and

    sum s_i=56+Adef, sum t_i=14-Bdef, sum e_i=2Bdef-Adef.

At least 14+Adef-3Bdef rows have a triple and no double (count the triple rows and subtract at most sum e_i rows). In particular at least 8 rows have mixed support 5 in an equality witness. For full histograms H_i=m_i+u_i with u_i the AA degree vectors, max(0,5-|supp H_i|)<=e_i follows from s_i=7-2t_i-e_i and t_i<=1.

Let I=sum_(i<j) O(H_i,H_j), where O is histogram overlap. Rank each color's full H_i(z) in decreasing order, with arbitrary consistent tie breaking, and ranks 0 through 11. Then I equals the sum of rank times H. For each color, sorting mixed m_i(z) in decreasing order minimizes its rank-weighted sum (adjacent inversion swaps); the minimum is J_z. The AA block occupies distinct rank slots for each color: loops of cost r, offdiagonal cells of cost r+s with r<s. As in A71/A106, the 12 cheapest loop slots across seven colors cost 5, and the 66 cheapest edge slots cost 242. Thus

    I >= J+247 >= 459.

A stronger bound uses the star color. A71's exact clique caps give full star layers (p,q,r) with 8<=p<=12, 0<=r<=3, r<=q<=5, q<=p. Its contribution to I is C(p,2)+C(q,2)+C(r,2), and its AA mass is p+q+r-12. Its possible mixed defects (a,b) satisfy 8+a<=p, 2-a+b<=q, 2-b<=r. If the star has l loops and e offdiagonal cells, l+2e=p+q+r-12. The six remaining colors contribute mixed rank cost at least 180+2-b, by the disjoint triple-core budget and delta>=b. Let D_6(k) be the sum of the k cheapest entries of the multiset containing six copies of ranks 0,...,11; E_6(k) similarly for six copies of all pairs' sums r+s, 0<=r<s<12. Then the following profile-sensitive inequality holds:

    I >= C(p,2)+C(q,2)+C(r,2)+180+2-b+D_6(12-l)+E_6(66-e).

Minimizing over the finite integer ranges just specified gives I>=479, as checked by the Lean finite certificate below. The profile-level minimum 479 can occur in this relaxation for (p,q,r)=(8,3,3),(8,4,2),(8,5,3); no actual attaining full table is claimed. This bound uses A71's previously certified threshold caps; it is not asserted independent of that input. The necessary upper bound remains I<=66*9=594.

There is also a diagonal-enhanced collision inequality, independent of the rank slots. For two AA rows i,j, all equal entries in common columns can be matched. If their mutual cell color c differs from both diagonal colors d_i,d_j, the positions (i,j) and (j,i) have not been used by these matches and can be matched to one another as an additional pair. Summing this bound, using symmetry to turn column counts into row degrees, gives

    I >= J + sum_i W(u_i) + L,
    W(u)=sum_z C(u_z,2),

where L counts offdiagonal AA cells whose color differs from both endpoint diagonal colors. Indeed min superadditivity gives O(H_i,H_j)>=O(m_i,m_j)+O(u_i,u_j). At most sum_i(u_i(d_i)-1) edges can have at least one endpoint diagonal color. Consequently

    I >= J + sum W(u_i),
    I >= J + 66 + sum_i (W(u_i)-max_z u_i(z)+1).

These hold for general symmetric AA blocks (replace 66 by C(|A|,2)), with J the actual mixed overlap. For Fano, J>=212. Another useful row-separable form is J>=sum_i(6s_i-t_i)-112, and J>=sum_i(5s_i-3t_i)-42. For prescribed H, minimize the corresponding row expression over the 3^7 supported mixed assignments with m<=H; the sum of these minima plus the indicated constant is a valid necessary lower bound for I. Literal per-column quota multipliers can further tighten this relaxation, but no complete population elimination is claimed here.

## 3. Exact diagonal-count interval for one-color unions

This section strengthens [A106's symmetric union degree cuts](symmetric-union-degree-cuts-agent106.md). It applies to arbitrary sizes a=|A|, m=|B|, not only the Fano case.

Let h_i be desired A row degrees, q_j desired B row degrees in the AA+AB allowed support (loops at A permitted, BB forbidden). Given a prescribed number l of diagonal 1-cells, introduce a new vertex C adjacent to all A and no B, with degree l. Replace each loop at A by the edge to C. We now need a simple graph with given degrees on a split host: A clique, B union {C} independent, all cross edges present.

**Split-host degree theorem.** For a loopless split host of this form with A degrees h and independent-side degrees q', write each in decreasing order. A simple subgraph with these degrees exists iff their total is even and for all k=0,...,a and t=0,...,|q'|,

    sum_(i<=k) h_i + sum_(j<=t) q'_j
    <= sum_(i<=k) min(h_i,k+t-1)
       + sum_(i>k) min(h_i,k+t)
       + sum_j min(q'_j,k).                          (G0)

When k=0 the first sum on the right is empty. Necessity follows by counting incidences with the selected k+t vertices. For sufficiency, use the bipartite double cover of the allowed support, with source and sink capacities the same prescribed degrees and unit capacities on allowed directed edges. For any chosen source-side row set S, the max-flow cut condition after minimizing over target columns is sum_(i in S)d_i <= sum_j min(d_j,|N(j) intersect S|). For fixed sizes k,t, the difference left minus right is maximized by taking the top degrees in each class: a chosen A degree x contributes x+min(x,k+t)-min(x,k+t-1) beyond the fixed unchosen-A terms, a nondecreasing function of x; B selection simply contributes its degree. Thus (G0) implies an integral directed 0/1 matrix with both row and column sums d.

Average it with its transpose to give a symmetric solution with edge values 0,1/2,1. The half-valued edges form a graph of even degrees since d is integral. Among such solutions choose one with the fewest half edges. Decompose half edges into edge-disjoint simple cycles. An even cycle can be rounded by alternating 0,1, contradicting minimality. Two odd cycles sharing a vertex can be rounded together: take opposite rounding signs at that vertex (one cycle yields degree 0 there, one degree 2; all other cycle contributions remain 1). This works even if they share other vertices, since each cycle contributes 1 at each unmarked vertex. Therefore the remaining half cycles are vertex-disjoint odd cycles. Their number is even, since sum d=2*(number of full edges)+number of half edges is even. Each odd cycle contains an A vertex because the other side is independent. For a pair of cycles choose one A vertex from each; their connecting edge is allowed and is not half-valued, by vertex disjointness. If it is 0, set it to 1 and round both odd cycles with degree 0 at the chosen vertex and 1 elsewhere. If it is 1, set it to 0 and round both with degree 2 at the chosen vertex and 1 elsewhere. Either operation preserves all degrees and removes the half edges in both cycles. This contradicts minimality unless no half edges remain. Thus (G0) and even total are sufficient.

To make (G0) explicit for the new C, let h,q be sorted and H_k,Q_t their prefix sums. For each k,t (where t counts only old B vertices), define

    R = H_k + Q_t - sum_j min(q_j,k)
    C0 = sum_(i<=k) min(h_i,k+t-1)+sum_(i>k) min(h_i,k+t)
    C1 = sum_(i<=k) min(h_i,k+t)  +sum_(i>k) min(h_i,k+t+1).

The cut omitting C requires min(l,k)>=R-C0, and the cut including C requires max(0,l-k)<=C1-R. If R-C0>k or C1-R<0 anywhere, no l is feasible. Otherwise these cuts are exactly the lower bounds l>=R-C0 and upper bounds l<=k+C1-R, respectively. Intersect all these with

    0<=l<=min(a,sum h-sum q),   l = sum h-sum q (mod 2).

This gives a single parity interval, possibly empty, and EVERY l in it is realizable by a symmetric binary matrix with the required degrees and exactly l loops. Negative input degrees are excluded. This is an exact one-union theorem; it does not assert simultaneous color realizability.

For a proposed multicolor table, let l_z count diagonal cells colored z. We now have a coupled integer relaxation: sum_z l_z=a and, for every union U, sum_(z in U) l_z must lie in its independently computed parity interval. Complementary U need not be checked twice. In particular a union's interval can force l_z or give nontrivial subset-sum bounds. For the four-row, three-color strict example from A71, H rows (0,1,3),(0,3,1),(2,0,2),(2,2,0), each singleton has the exact interval [2,2]. Every union is individually realizable, but the three singleton diagonal counts sum to 6>4. Thus the new coupled relaxation is strictly stronger than separate A106 union tests. This is a general four-row example, not a Fano counterexample.

## 4. Reproduction and limitations

- [FanoMixed20.lean](../sims/FanoMixed20.lean): finite layer formula, scalar inequalities/equality, witness quotas/shape/212, and all star layer/defect/loop/edge cases for 479. Lean 4.36.0-rc2 with --error=hasSorry passed, 7 declarations, no nonstandard axioms (only witness_quota uses propext). The analytic counting and split-host rounding arguments above are prose proofs.
- [diagonal_interval20.py](../sims/diagonal_interval20.py): standard-library checker; exhaustive direct binary table enumeration vs exact interval over all sorted degree pairs for (a,m)=(0,2),(1,2),(2,2),(3,2),(4,1),(4,2). Profile counts 1,12,90,560,630,3150; realizable 1,6,39,230,303,1258. In total 4443 profiles; no disagreement. The four-row example returns empty coupled set.
- The sharp mixed-only subproblem is solved. The new necessary bounds do not yet exclude E=28, nor change the order interval or original problem count. Independent review requested. Next: use the coupled diagonal intervals, row-separable collision and star-sensitive rank cuts in exact histogram population search, with a reproducible finite certificate for any full branch elimination.
