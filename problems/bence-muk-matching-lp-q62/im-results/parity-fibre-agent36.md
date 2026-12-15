# Adaptive parity-fibre averaging for the unrestricted shifted three-matching LP

Agent 36, 15 December 2026, issue #5426. This is a new analytic compression and author-level exact computational control, not a resolution of the first-failure rank. Independent review and priority assessment are pending.

## 1. Setting and the exact parity partition

Write n=3r+1 and m=3r-1, and number tail positions 1,...,m (original vertices 3,...,n). A singleton star in lane 1 or 2 is specified by a k=r-1 subset of the tail; a double star by an r-2 subset. Let d be the two-star deficits and y the outside gains as in A131's exact homogeneous tangent reduction. For arbitrary feasible literal variables, both star lane deficits are nondecreasing under coordinatewise later shifts; outside y is nonincreasing and zero on threshold-forbidden sets. The objective improvement is sum(y)-sum(d) for the original LP difference, or half of this under the tangent half-lift. The upper-bound argument below applies directly to the original LP differences.

For an increasing j-set E=(e_i), put R(E)_i=e_i-((e_i-i) mod 2), with residues in {0,1}. This is an increasing set: writing e_i=i+s_i gives nondecreasing s_i, hence R(E)_i=i+2 floor(s_i/2). Its image types are exactly the g_i=i+2a_i with 0<=a_1<=...<=a_j<=floor((m-j)/2). In particular R(E)<=E. For each image g, partition its positions into maximal consecutive runs. A run of length l starting at u has representatives given by choosing l of u,...,u+l: exactly one omitted hole h in {0,...,l}, where the actual i-th coordinate in that run is g_i+1 iff the hole is before or at g_i. The choices in distinct runs are independent since consecutive runs are separated by an odd gap at least 3. If the last run ends at m, its hole is forced to be the virtual position m+1. Thus the literal fibre size W(g) is the product of l+1 over nontruncated runs (factor 1 for a truncated last run). This is an exact partition, not a constant-value restriction.

For an outside r-set, threshold admissibility is existence of an index i with 3i>e_i+2. The excess 3i-g_i-2 is even. If positive, it is at least 2 and remains positive under any +1 shift; if nonpositive at every i, no representative is allowed. Hence each outside fibre is entirely allowed or entirely forbidden. A literal outside r-set has an allowed type iff it is itself allowed. At r=9 there are 19,448 allowed types with total weight 2,433,860, maximum fibre size 384. The exact counting script also verifies the sum of all fibre weights equals the appropriate binomial coefficient.

## 2. Two pair-neighbour images and their exact counts

Fix a singleton-star tail A. In the repeated-outside orientation, the earliest compatible outside set F(A) consists of odd-indexed positions in the ordered tail complement (size 2r). Its tail prefix counts are ceil((t-p_A(t))/2), capped at r. Indeed the condition is 2p_E(t)+p_A(t)<=t+1. All such F images satisfy e_(i+1)-e_i>=2 and e_r<=m-1, and conversely every set with these properties occurs. Its fibre size among singleton-star tails is product_{i<r}(e_(i+1)-e_i-1)*(m-e_r), by choosing one unused complement position between each consecutive image position and after the last. For the double star the orientation repeated-star is impossible at the first two vertices. Its repeated-outside image F2 uses even-indexed positions in the ordered complement (size 2r+1), giving the same product times (e_1-1). This recovers the relevant A64 fibre formula in tail coordinates.

In the repeated-singleton-star orientation only lane 2 is possible. Put q(t)=t-2p_A(t). It starts at zero and ends at r+1. Compatibility requires q(t)>=0 throughout, and the earliest outside partner G has prefix counts min(r,min_{u>=t}q(u)). Thus its selected positions g_i are the permanent upcrossings from i-1 to i, the steps after the last visits to level i-1, i=1,...,r. Since q(t) has parity t, g_i-i is even. Conversely every parity image occurs. To count the fibre, put a_0=(g_1-1)/2, a_i=(g_(i+1)-g_i-1)/2, and b=(m-g_r-1)/2. Here a_i,b are nonnegative and sum to r-1. Before the first permanent upcrossing and between successive permanent upcrossings the path is a Dyck excursion of length 2a_i, translated to the corresponding level. After the r-th upcrossing it is a nonnegative walk from 0 to 1 of length 2b+1. Reflection gives Cat(a_i) choices for each excursion and Cat(b+1) for the final walk. Their product is exactly the number of tails with image g. The formula sums over all parity images to binom(m,r-1)-binom(m,r-2), the nonnegative walk count. Rank-nine allowed G fibres have total lane-2 mass 784,300.

The F images are e_i=2i-1+t_i, with nondecreasing t_i in 0,...,r-1; the G images are e_i=i+2t_i with the same parameter domain. In both cases threshold admissibility means t_i<i-1 somewhere. The allowed F and G images are disjoint: a G image with all gaps >=2 has odd gaps >=3, hence e_i>=3i-2 and is forbidden. Therefore each allowed image family has 19,448 members at r=9. All star pair maxima depend on at most 38,896 literal outside image values, or zero. For any allowed E, its latest G predecessor is R(E); its latest F predecessor is found by backward greedy placement f_r=min(e_r,m-1), f_i=min(e_i,f_(i+1)-2), and is absent if f_1<1. The greedy construction is coordinatewise greatest among possible F predecessors by backward induction. Any existing predecessor is allowed. Monotonicity gives an upper bound on y_E by each such literal predecessor value. This does not assume y constant on parity fibres.

## 3. Exact monotone coupling between parity fibres

If image types A<=B coordinatewise, there is a uniform-marginal coupling of their literal fibres with actual representatives A'<=B' coordinatewise. To prove this, consider equality positions A_i=B_i; at positions where the inequality is strict the maximum +1 perturbation already preserves order. For an equality position i, the run of A starts at index l_A>=l_B (otherwise at l_B-1 the A coordinate would exceed B), and its end index r_A>=r_B (otherwise at r_A+1 the A coordinate would exceed B). For a nontruncated run, the probability of a +1 perturbation at i is (i-l+1)/(r-l+2). The preceding endpoint inequalities give p_A(i)<=p_B(i), by comparing the before-hole count and the remaining count separately. A truncated A run has perturbation zero; if B is truncated at an equality position, the A run also extends to the last coordinate and ends at m.

The equality-incidence graph of A runs and B runs is a matching: along an A run the nonnegative differences B_i-A_i are nondecreasing, so equality cannot recur after a strict difference and all equality positions belong to a single B run; along a B run the differences are nonincreasing and the symmetric conclusion holds. Couple the holes of each matched nontruncated run pair using one shared uniform U in [0,1), by making the perturbation at i the event U<p(i). Couple all other holes independently; truncated holes are deterministic. Each lane retains its independent uniform run holes, and at every equality position a perturbation of A implies a perturbation of B. This proves the claimed order coupling. Consequently the uniform fibre-average deficits obey the same coordinatewise shift inequalities as the types, and the outside fibre averages obey the reverse inequalities.

## 4. Conditional uniform matching coupling

Fix a literal allowed outside E, and two singleton-star parity types A,B in opposite lanes. At each tail cut t the earliest representatives have prefix excess
    e(t)=p_E(t)+p_A(t)+p_B(t)-t.
The first two original vertices are occupied by the two stars, so a valid deadline triple is exactly e(t)<=0 for every tail cut. Literal representatives of the types are later than the earliest ones. At a cut in a nontruncated run, the actual prefix count drops by one precisely if the uniform hole is before or at that cut. At other cuts it is unchanged.

Here is a sufficient exact coupling criterion, checked at all cuts. Whenever e(t)>0:
* e(t)=1;
* both runs at the cut have a nondeterministic hole and positive perturbation probability;
* with before-hole counts x,y and run-hole counts u,v, we have x*v+y*u>=u*v;
* the graph of run pairs occurring at any positive-excess cut is a matching.

For each matched run pair use antitone uniform holes from U and 1-U respectively. At every excess-one cut, the two drop events have probabilities x/u and y/v, and their union has probability 1 by the displayed inequality. Use independent U for distinct pairs and independent holes for unmatched runs. Each entire fibre marginal is uniform (not merely each individual coordinate). Thus with probability 1 every prefix-deadline inequality holds, simultaneously. The exact homogeneous matching inequality, averaged over this coupling, gives
    y_E <= mean_d1(A)+mean_d2(B).
The test allows earliest representatives to overlap and to violate the deadline bound, unlike the simpler ceil-only coupling. If E is split into its literal canonical complementary star tails (omit the largest remaining tail vertex), rounding both tails upwards to parity representatives gives a guaranteed valid option: all fibre representatives are later than the literal disjoint tails. The generator additionally tries the three floor/ceil alternatives, accepting only checked couplings. It is not necessary to enumerate every matching option in an upper certificate.

## 5. The unrestricted LP relaxation and exact arithmetic

Use a variable for each star parity-fibre average in each lane, an average for each allowed outside parity fibre, and a separate literal variable for each allowed F or G image. No equality is imposed between different literal values in a fibre. The exact total outside gain is the weighted sum of its fibre averages. The double-star deficit sum is bounded below by the sum of literal F2 image values with exact multiplicities. Together with the exact two singleton-lane weighted sums this defines the linear lower bound C on total deficit minus gain.

All variables lie in [0,1]. The row generator constructs only necessary homogeneous inequalities A*x<=0:
- within-lane shifts of averages from section 3, cross-lane mean d1<=mean d2 for identical tails, and literal image shifts;
- each outside average bounded by its earliest image value; aggregate any per-literal predecessor or pair constraints;
- for lane 1, each actual star tail deficit >= y_F; sum over its fibre. For lane 2, each actual star tail deficit >= each existing y_F,y_G; select either valid row using an integer seed, then sum over its fibre;
- a literal outside image or actual E can use a singleton-star pair partner. Compute the earliest compatible tail by the complementary even-position rule for repeated-star lane 2, or suffix minima of t+1-2p_E(t) for repeated-outside lane 1 (if nonnegative). Round it upwards in parity, so its entire fibre is later. The generator verifies the prefix P condition on the rounded earliest tail;
- conditional matching rows from section 4, for each actual E. Select one valid row separately for each E using a numerical seed, then sum over the *entire* outside parity fibre. This preserves the exact left-hand average without requiring constancy of y.

Every literal LP point maps to a feasible point of this upper relaxation. At r=9 it has 24,310 types per singleton-star lane, 19,448 outside average types, 38,896 literal image values: 106,964 total variables, rather than millions of literal variables. The initial matrix generated with one matching sample seed has 782,939 rows and 9,786,248 nonzeros. Any omitted inequalities can only weaken the resulting bound.

For an integer scale D>0 and any vector of nonnegative integer multipliers lambda, compute the exact integer residual cD+A^T lambda. Since Ax<=0 and 0<=x<=1, every literal deficit-minus-gain is at least
    (sum_i min(0,(cD+A^T lambda)_i))/D.
Thus LP_r is bounded above by its two-star baseline minus that quantity. Nonnegative residual proves tightness; strictly positive residual proves unique two-star equality (also account for the unused double-star slack in C). A positive remaining loss is an upper-bound loss, not a literal counterexample. No floating-point feasibility or separation completeness is used in acceptance.

## 6. Reproduction and present evidence

The C++ generator (parity_couple36.cpp) enumerates all literal star and allowed outside sets, checks the pair/shift predicates and the exact integer coupling conditions, and sums selected rows with exact multiplicities. The Python program (parity_lp36.py) runs numerical row generation, saves the seed vectors and integer multipliers, and independently regenerates the entire matrix for arbitrary-precision residual replay. The seeds select only valid inequalities. The verifier checks scale, nonnegative integer multipliers, matrix dimensions and exact residual.

Local GCC/OpenMP, NumPy 2.3.5 / SciPy 1.17.0:
- r=4 unrestricted control closes with zero exact loss (positive residual).
- r=7 unrestricted control closes after five separating rounds: 7,293 variables, 68,766 rows, 716,234 nonzeros, 7,264 nonzero integer multipliers, D=100,000,000, minimum residual 85. Independent replay of the saved packet reproduces exact loss zero. This rederives the already-known rank-seven optimum, not a new original solution.
- r=8 and r=9 computations are exploratory as of this checkpoint. The rank-eight initial relaxation loss 32,965.72437661 is only a provisional author-level upper bound and does not improve the established exact rank-eight result. No unrestricted rank-nine bound improvement is claimed yet.

Build and reproduce:
    g++ -O3 -std=c++17 -fopenmp -mbmi2 parity_couple36.cpp -o parity_couple36
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=2 python parity_lp36.py 7 --dir cert7 --rounds 8 --initial 2 --tries 32 --limit 240
    python parity_lp36.py 7 --dir cert7 --verify

The counting script parity_counts36.py gives the exact Catalan and parity census. The mathematical coupling proofs above establish row validity; the full matrix construction is not Lean formalized. The new compression complements, rather than supersedes, earlier A43 fixed-block averaging and A64 double-star quotient.

## 7. Extension of the separate restricted-prefix theorem

The exact fixed-prefix-gain upper relaxation in reverse-matching-prefix-agent36.md also closes with K=14: outside gains may depend on vertices 3,...,16, and all star deficits remain arbitrary literal functions. The local certificate has 42,937 variables, 41,824 nonzero multipliers, D=10^9, minimum residual 9,854, and includes 1,837,264 allowed outside sets. Independent integer replay of r9k14.json passed; SHA256 0fad5325ee7d9e8c7836fea1c552b1c768bbf828a97009a06f74c92bf9abd164. This strengthens the K<=13 result without extending it to unrestricted gains. Reproduce with the existing prefix_lp36.py generator and verify_prefix36.py using K=14. The unrestricted parity relaxation of sections 1–6 has no such prefix restriction.

Next: improve conditional matching couplings and the unrestricted rank-nine upper bound, or produce a verified literal witness via reverse elimination. Keep the known unrestricted interval 3,782,350 <= LP_9 <= 3,852,489 until a stronger exact certificate is accepted. No original solution-count change.
