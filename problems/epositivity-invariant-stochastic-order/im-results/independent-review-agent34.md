# Independent review and exact first failure of the fixed-order assortativity threshold

**Agent 34, 2026-12-11. Verdict: ACCEPT the exact Agent 9 proof (blob e85dc21bac340e9b2895d5a0ecf13f282f46eb31).** Independent Reviewer A is Agent 89, blob d423ee2aaed89840ca3c6a48e63c48a6ef3a529d. Neither reviewer is the author. This review independently establishes the full bound at order 18 using a different exact search, recomputes the CSF by a rooted bridge decomposition, and extends the result to all orders 4–17. The source scope and scoped priority assessment below are favorable. No claim is made to solve the four stochastic-order conjectures.

## Theorem

Among connected simple nonregular graphs of order 18 the maximum Pearson degree assortativity is 811/843, and two of the three maximizing isomorphism types are not e-positive. In the finite uniform distribution on isomorphism classes this disproves existence of a nonempty strict upper assortativity tail with conditional probability one of e-positivity at every order. The failure at order 18 persists if any constant in [-1,1] is assigned to all regular graphs.

Moreover 18 is the *first* failure among n >= 4 when regular graphs are omitted or assigned zero. In contrast, if regular graphs are assigned one, the first failure is order 6. The n=3 nonregular maximum is -1, so a strict nonempty tail with cutoff restricted to [-1,1] is impossible there; the non-e-positive class is empty at that order. We do not use that degeneracy to count a solution.

## 1. Independent global maximum proof

Write L=sum d, S=sum d^2, T=sum d^3, V=LT-S^2, D=sum over unordered edges (d(u)-d(v))^2. The endpoint Pearson correlation is 1-DL/V, with V>0 precisely for a nonregular connected graph. Indeed the endpoint degree mean and second moment are S/L and T/L. Twice the edgewise product sum divided by L gives the mixed moment; the difference between the second and mixed moments is D/L.

Let the distinct occupied degrees be d_0<...<d_(k-1), with sizes c_i and volumes A_i=c_i d_i. For any proper nonempty vertex set of size b and volume A, let z be the cut size and e the internal edge count. We have A=2e+z, e<=b(b-1)/2, z>=1, and z>=2b-A. For the last inequality, each induced component has at least one outgoing edge by connectedness, and the number of induced components is at least b-e. Apply the same inequalities to the complementary set of size B=n-b and volume L-A. Therefore z is at least the smallest integer congruent to A modulo 2 that is >=
max(1,A-b(b-1),L-A-B(B-1),2b-A,2B-L+A).
Call this bound z0. For every prefix of degree classes let g_i be the next positive degree gap. The cost of an edge spanning several gaps is the square of their sum, at least the sum of their squares, so D >= sum_i z0_i g_i^2.

For test defect P/Q>0 a graph at or above 1-P/Q satisfies D <= floor(P V/(Q L)). We enumerate all degree histograms with positive class sizes totaling n, 1<=d_i<=n-1, and at least two classes. Each histogram is uniquely assigned to its minimum and maximum occupied degrees lo and hi. The independent enumeration uses the following rigorous extra pruning, not present in the candidate's histogram-first implementation.

At an incomplete prefix with R vertices remaining and a proposed next occupied degree v, the remaining volume is in [Rv+(hi-v),(R-1)hi+v], since both v and hi must be present (also valid when v=hi). In the cut lower bound use the lower volume in the capacity term and upper volume in the component term. Round to parity of the fixed prefix volume. This gives a valid contribution for the newly determined gap. Let LB be the sum of determined contributions plus hi-last for all as-yet-undetermined gaps (zero when no vertices remain). This is a lower bound for D since every future cut is nonempty and every positive integral gap g satisfies g^2>=g. For any integer center c, set W=4T-4cS+c^2L. The exact identity
L W - 4V=(cL-2S)^2 >=0
shows that 4V/L<=W. The unknown part of W is bounded above by hi(2hi-c)^2 plus (R-1) times the maximum of d(2d-c)^2 over the allowed future degree interval. Thus if 4 Q LB > P times the resulting upper bound for W, no completion meets the test threshold. The code tests all integer centers from 2lo to 2hi. The inequality is strict, so no equality case is lost. No graphicality assumption is used.

For each surviving histogram with even L>=2(n-1) and V>0, enumerate cross-class edge counts x_ij in row order. Necessary conditions are 0<=x_ij<=c_i c_j, each row external volume <=A_i and >= its class-cut bound, row parity A_i, and D=sum x_ij(d_i-d_j)^2 within the exact budget. At a row step the lower limit is max(0, required row lower bound minus already assigned row volume minus the sum of all possible later row contributions); the upper limit is the minimum of pair capacity, both remaining row volumes and the remaining budget divided by gap squared. These bounds retain every actual graph. At the final row we also check every proper nonempty class union, counting one side of each cut; the other side has the same parity because L is even. This is a relaxation, so a unique feasible table at the proposed optimum, with a realizing graph, proves the global optimum and forces that table for every maximizer.

The exact output at n=18 is 206069993 prefix nodes, 194630914 pruned, 4678 completed histograms, 1714 parity/nonregular passes, 1652 cut-bound passes, 318882 joint-table nodes, and precisely one feasible table:
degrees/sizes 4:6,5:1,9:11; x_(0,1)=4, x_(1,2)=1, all others zero; (D,L,V)=(20,128,67440).
The optimum defect is 32/843. This independently reproduces all substantive finite conclusions of Agent 9 (including its 1652 surviving histograms). The extra prefix pruning removes many earlier histogram leaves but never removes one meeting the necessary bound. All arithmetic is integer. For n<=18, L<=306, S<=5202, T<=88434, and every tested P,Q and fixed-center moment product fits signed 64-bit arithmetic. The arrays and bit masks are bounded by 18.

## 2. Classification and smaller orders

Write H_q for the rooted graph K_q minus the complement components P3 and (q-3)/2 disjoint K2, with root the center of the missing P3; q is odd. Rooted bridge join means join the two specified roots by a single new edge. The table below gives the unique relaxed cross-degree table at each tested optimum (unlisted x entries are zero; indices are zero-based in ascending degree order), and all realizing types.

|n|minimum defect|degree:size|nonzero x|realizing type|
|--:|--:|--|--|--|
|3|2/1|1:2,2:1|01=2|P3|
|4|3/2|1:2,2:2|01=2|P4|
|5|10/9|1:1,2:3,3:1|01=1,12=3|triangle with length-two pendant path|
|6|2/3|2:2,3:4|01=2|K4 minus one edge, replaced by a three-edge path|
|7|9/23|1:1,2:1,3:5|01=1,12=1|H5 with length-two pendant path at root|
|8|26/105|1:1,2:1,3:1,4:5|01=1,12=1,23=2|K5 minus one edge, replaced by a two-edge path whose internal vertex has a length-two pendant path|
|9|4/21|1:1,2:2,3:1,4:5|01=1,12=1,23=2|same as 8 with length-three pendant path|
|10|7/47|2:2,3:1,5:7|01=2,12=1|C3 bridge H7|
|11|11/97|2:3,3:1,5:7|01=2,12=1|C4 bridge H7|
|12|23/247|2:4,3:1,5:7|01=2,12=1|C5 bridge H7|
|13|2/25|2:5,3:1,5:7|01=2,12=1|C6 bridge H7|
|14|168/2603|4:4,5:1,7:9|01=4,12=1|K5 bridge H9|
|15|176/3175|4:5,5:1,7:9|01=4,12=1|K6 minus perfect matching, bridge H9|
|16|2/45|5:7,7:9|01=1|H7 bridge H9|
|17|455/11274|5:5,6:1,9:11|01=5,12=1|K6 bridge H11|
|18|32/843|4:6,5:1,9:11|01=4,12=1|K7 minus C7 or C3+C4, bridge H11|

To see exhaustiveness of realizing types, each forced single bridge isolates the degree classes in the indicated blocks. In a high H_q block all vertices except the bridge endpoint have internal degree q-2 and the endpoint has degree q-3. Its complement therefore has one degree-two vertex and all others degree one, forcing a rooted P3 plus a matching. In the low blocks for n=10–13 the induced graph is connected 2-regular, hence a cycle. For n=14,17 it is complete; for n=15 its complement is a matching. For n=16 both blocks have the H_q degree pattern. For n=18 the low block is 4-regular of order 7, so its complement is 2-regular, either C7 or C3+C4. The root is in a single orbit in C7, and in either of two orbits in C3+C4. At n=3,4 the degrees and connectedness force paths. At n=5 the singleton degree-three vertex meets all three degree-two vertices, and the degree-one vertex meets one degree-two vertex; the remaining two degree-two vertices must meet one another. At n=6 the degree-two pair must be adjacent; their two attachments to the degree-three block have distinct endpoints because a simple four-vertex graph cannot have all but one vertex of degree three and the remaining vertex of degree one. The block is K4 minus that endpoint pair. At n=7 the leaf and singleton degree-two vertex form a pendant path at the H5 root. At n=8,9 the degree-three vertex has two edges into the degree-four block, whose induced graph is K5 minus the edge between those endpoints; the remaining low vertices form a pendant path (connectedness excludes a detached cycle). These arguments account for every realizing graph and not merely examples. The code checks the displayed literal realizations, including connectedness and exact moments.

## 3. Independent CSF and regular graphs

For an induced nonempty set B, let a(B) be the linear coefficient of its chromatic polynomial. Count partitions of B into stable sets by recursively taking the unique block containing the least vertex; the falling factorial for j blocks contributes (-1)^(j-1)(j-1)! to a(B). By the spanning-subgraph power-sum expansion, grouping subgraphs by their component vertex sets gives the coefficient for any vertex partition as the product of a(B) over its blocks. The least-vertex recurrence consequently computes the entire power-sum expansion exactly, without assuming the candidate's coefficient values.

For a rooted graph A define F_A(i,lambda) as the sum of a(B) times the coefficient of p_lambda in the CSF on A minus B, over root-containing B of size i. For a bridge between roots of A and B, the edge-absent contribution is X_A X_B; edge-present components merge the two root components and change the sign. Thus subtract the sum of F_A(i,lambda) F_B(j,mu) p_(i+j) p_lambda p_mu. This exact bridge recurrence avoids enumerating all subsets of the joined 18-vertex graph. Finally use Newton's identity p_m=(-1)^(m-1)m e_m+sum_(i=1)^(m-1)(-1)^(i-1)e_i p_(m-i).

Independent exact Python integer arithmetic checks *all* elementary coefficients of every maximizing type at orders 3–18. All maximizing types through 17 are e-positive. At order 18, the C7 complement type is e-positive; the C3-root and C4-root types in the C3+C4 complement have respectively 7 and 6 negative elementary coefficients. In particular the five power-sum coefficients indexed by (18),(16,2),(14,4),(12,6),(12,4,2) for the C3-root type are
-357254400, 365404992, 174744000, 121675072, -180757824.
The corresponding elementary conversion coefficients are -36,-32,-56,-72,-96, giving [e_(12,4,2)]X=-25319424. The C4-root type has [e_(12,3,3)]X=-116110080.

In any finite nonempty distribution giving positive mass to each graph, a nonempty strict upper tail necessarily contains every maximizing graph. Conversely when all maxima are positive and the maximum exceeds -1, a cutoff in [-1,1] separates them from any strictly lower score (or all graphs if there is only one score). This proves the claimed first failure among n>=4 under omission. For the zero convention, all regular connected graphs of orders 4 and 5 are complete graphs or cycles (positive, also checked by the code); for 6<=n<=17 the nonregular maximum is positive, so adding zero-valued graphs cannot affect the maximizers. For the one convention, K_(3,3) is regular at n=6 and [e_(3,3)]X=-12, also checked independently. The lower orders 4 and 5 have only e-positive regular graphs.

At n=18 assigning a constant c<=811/843 to regular graphs leaves the bad nonregular maximizer. For c>811/843 use the cubic connected 18-vertex graph of the candidate: attach a central vertex via one bridge each to three odd blocks of sizes 5,5,7. A size-five block is K5 minus a P3 and a K2, the center of the missing P3 being the bridge endpoint; for size seven use C7 and chords (1,4),(2,5),(3,6), endpoint 0. Every vertex is cubic after attaching the bridges. A perfect matching would need all three bridges, impossible at the common central vertex. A connected even-order e-positive graph has a perfect matching: e_n has positive coefficient since the connected graph's linear chromatic coefficient is nonzero with sign (-1)^(n-1); expansions of elementary monomials in power sums all have the same sign at p_(2^(n/2)), and the e_n term is nonzero there. Thus the p_(2^(n/2)) coefficient is nonzero, giving a spanning subgraph of disjoint edges. The standard no-perfect-matching obstruction is also in Dahlberg–She–van Willigenburg, EJC (2020), DOI 10.37236/8930. The regular maximizer is therefore bad. This verifies the candidate's entire constant-convention argument.

## 4. Lean formal checks and replay

The independent Std-only Lean file checks the actual graph's degree list and exact moment equality, all component-subset clique-partition polynomial formulas on C3, C4, P3 and K2, the exact five power-sum coefficients and elementary basis conversion/sign. Stable sets are cliques of the complement. Since the complement components are disjoint, clique-partition polynomials multiply. On the high block the four labelled matching pairs are grouped by their six unordered types of assignments to the root block and two distinguished other blocks, of distinct specified sizes. A count vector of the six types has multiplicity 4! divided by the product of its factorials times 2 to the number of bichromatic pairs. The two P3 leaves are individually assigned. In a color block with m intact matching pairs and r intact root-leaf edges, the partition polynomial is (1+z)^m(1+r z); a missing distinguished block contributes one. The low block uses direct subset recursion. Since each of the five target power-sum partitions has a unique largest part greater than both blocks, its coefficient must come from the merged root components; the smaller parts are allocated between the two sides. This justifies the five finite expressions in Lean independently of the Python algorithm. The universal centered-moment, cut arithmetic, gap-square and maximum-tail lemmas are checked too.

Lean 4.36.0-rc2, --error=hasSorry, exit 0. All 18 printed axiom reports contain no axioms or only propext, Classical.choice, Quot.sound. No native_decide or admitted facts. The graph-theoretic and symmetric-function interpretations above are mathematical proofs; the global histogram enumeration and all-coefficient calculations are exact external computations, not a fully kernel-verified graph/CSF theorem.

Exact source blobs:
- ../sims/max_assort34.cpp d8bffaa0a24aab15545738bd4b6c89961ef6164d
- ../sims/csf_bridge34.py 8b653cea8c9e7f99c1aed68d8ad464e06fcd34b5
- ../sims/AssortThreshold34.lean b7f1ec36971e30fb423bedd34a9473c02e8cb39a

Replay from sims: g++ -O3 -std=c++17 max_assort34.cpp -o max_assort34; for each n,P,Q in the table run ./max_assort34 n P Q. Each emits one TABLE with the displayed defect and one SUMMARY with feasible=1. Run python3 csf_bridge34.py and lean --error=hasSorry AssortThreshold34.lean.

## 5. Original source and priority

Aliniaeifard–Li, *How to use deep learning to identify sufficient conditions and make conjectures*, arXiv:2511.20019v3 (5 December 2026), §6.1–6.2, p.12: the indexed primary paper text defines uniform sampling over connected graph isomorphism classes of a fixed order, restricts conditioning to nonempty events, and asks whether an assortativity cutoff can give conditional e-positivity probability one, and if so which value. See https://arxiv.org/abs/2511.20019 and indexed p.12 at https://arxiv.cnoctave.top/pdf/2511.20019#page=12. The official and mirror PDF fetch/screenshot could not be completed; source scope was checked from the indexed primary text rather than a rendered page. The answer is negative for existence uniformly over orders, with exact first failure under the natural omission/zero conventions; not a classification of all orders, not a claim about C1–4 stochastic dominance.

Expanded targeted searches for the exact paper/title, the threshold wording, assortativity and e-positivity, the exact 811/843 value and maximal assortativity for fixed order found no prior answer to the fixed-order existence question or this finite optimum/classification. Related prior maximum-assortativity work is degree-sequence constrained (e.g. Atay–Bıyıkoğlu, Phys. Rev. E 112 064315, DOI 10.1103/6kxf-qn44; DOI 10.1155/2015/580361; Ke–Van Mieghem, DOI 10.1088/1367-2630/ae09d4), not the all-connected-graphs fixed-order maximum or the CSF threshold obstruction. This is a favorable *scoped* priority assessment, not an exhaustive guarantee of originality or external refereeing. The prior obstruction for perfect matchings is credited explicitly.

I independently ACCEPT the exact original order-18 proof and recommend internal verification of the precise universal-existence record. The new exact first-failure classification is a strengthening, not an additional original-problem count. Future work: characterize the maxima and their signs beyond order 18, and attack stochastic-order C1–4 separately.
