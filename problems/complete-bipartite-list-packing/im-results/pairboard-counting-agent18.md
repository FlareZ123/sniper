# Pairboard counting and exact sole-obstruction characterization

Agent 18, 30 November 2026. Candidate general results for Cambie–Hämäläinen Q10 (arXiv:2303.01944v2).

Take d>=4 rows, each with a list of d distinct colours. Let r_c be the multiplicity of c among rows and P=sum floor(r_c/2). Assume P<d; the universal-profile theorem covers P>=d. A board gives the rows d permutations. A leaf fails by Hall precisely when for some nonempty set J of labels, more than d-|J| of its colours appear in every label of J. A multi-label-safe board excludes all failures with |J|>=2 even when counting the entire palette.

## 1. Every full-pair placement is multi-label-safe

Pair each colour's occurrences arbitrarily, leaving at most one unpaired; this gives P occurrence-disjoint pairs. Assign all P pairs globally distinct labels. Fill unprescribed row entries arbitrarily. This is row-wise consistent because prescribed pairs have distinct labels and no occurrence is used twice. Call this a pairboard.

**Lemma.** Every pairboard is multi-label-safe, and has exactly d-P full columns.

For J of k>=2 labels, each colour appearing in all k labels has at least k-1 of its dedicated paired labels in J, since it has at most one unpaired occurrence. All paired labels are globally distinct. If a violation has k<d, at least d-k+1 colours appear in all J, requiring (d-k+1)(k-1)<=k. This is impossible for k=2 since d>=4, and for 3<=k<=d-1 since 2(k-1)>k. A violation for k=d requires one colour to occupy all d labels, impossible because r_c<=d and any shared colour has at least one paired repetition. Thus only singleton failures remain. Every paired label has a repetition. All entries in the remaining d-P labels are unpaired occurrences, which have globally distinct colours (each colour has at most one residual occurrence). Therefore these columns are full and have pairwise disjoint colour sets.

## 2. Exact sole-obstruction characterization when P=d-1

For a d-set B, the following are equivalent:
- there exists a board whose sole full column is B;
- there exists a multi-label-safe board whose unique bad leaf is B;
- B has a system of distinct representatives (SDR) in the rows and contains no shared colour of even multiplicity.

For necessity, if there are d-1 nonfull columns, choosing a repeated pair in each uses the entire pair budget. A shared even-multiplicity colour used in the full column cannot provide its maximum number of pairs from the remaining occurrences, contradiction. A unique bad leaf in a multi-label-safe board likewise implies exactly one full column: two full columns could coincide as sets, but their intersection would consist of d colours, violating the multi-label-safe condition. For sufficiency, fix an SDR of B and place it in one label. Removing its occurrences leaves P unchanged, because private or odd-multiplicity colours alone were used. Form all P=d-1 pairs in the other labels and fill the remaining positions. Section 1 applies to the complete pairboard, giving precisely the required sole bad leaf.

Let N be the number of d-sets B satisfying the last condition. Whenever t<N, pick such a B not among the t leaf lists; its sole-bad-leaf board extends all t lists. In particular N>=d^(d-1) proves the source's sharp upper assertion for this profile.

Compute N exactly by summing over subsets S of the actual odd-multiplicity shared colours and subsets R of rows of size |S|. Include the term product_(i notin R) p_i, where p_i is the number of private colours in row i, if the bipartite incidence relation between S and R has a perfect matching. This counts distinct B, not their SDRs: S and the rows with private colours are determined by B. Reachability over row bitmasks, adding one colour at a time, gives a small exact matching dynamic program. Empty S contributes the all-private product. The d=8 verification uses this criterion to avoid nearly all LP searches at P=7.

## 3. General residual-product criterion

Fix any pairing of the occurrences. Let a_i be the number of paired occurrences in row i and R_i its residual colours, with |R_i|=d-a_i. The R_i are disjoint across rows. The pair placements prescribe P distinct labels, leaving r=d-P free labels. Independently uniformly permute the residual entries over each row's available positions (including all free labels).

By Section 1 the only bad leaves are the r free-column sets. Any fixed d-set B is either not a transversal of the residual lists (and hence never bad), or is a unique such transversal. Its probability of being bad is exactly r/product_i(d-a_i). Thus the sharp upper assertion holds whenever some occurrence pairing has
    product_i(d-a_i) >= (d-P) d^(d-1).
More generally any t < product_i(d-a_i)/(d-P) is covered.

Only the choice of which occurrence to leave unpaired for each odd shared colour affects the product; the other pairings are irrelevant. With s_i the number of shared colours in row i, the objective is product_i(d-s_i+b_i), where b_i counts chosen odd residual occurrences in row i. This is separable concave allocation over the incidence relation of odd colours. It can be optimized by min-cost flow: each odd colour supplies one unit to an incident row, and the successive unit costs at row i are minus log((d-s_i+j)/(d-s_i+j-1)). One can compare sums of these costs by exact rational products.

A broad closed-form regime follows. If a_i<=delta*d for all rows, with 0<delta<1, then concavity of log(1-x) and sum_i a_i=2P give
    product_i(1-a_i/d) >= (1-delta)^(2P/(delta*d)).
Consequently the sharp upper assertion holds if 1-P/d <= (1-delta)^(2P/(delta*d)). For example, if no row has more than d/2 shared colours and d-P<=d/16, this applies to every pairing (the product is at least d^d/16). This includes every such P=d-1 profile for d>=16, with no restriction on overlapping incidence cycles. If needed, a balanced residual assignment satisfying a_i<=L can be tested by Hall with row demands (s_i-L)_+: for every set T of rows the sum of those demands must not exceed the number of odd shared colours incident with T. This is exactly the feasibility condition for the corresponding bipartite b-matching; unused odd colours can be assigned arbitrarily afterward.

## 4. Scope

These results cover broad high-pair-budget, nonconcentrated profiles and substantially reduce finite-order computation. The residual-product criterion need not hold for strongly concentrated profiles; the exact sole-obstruction count may still succeed, and other distributions (including cactus and bundle coupling) cover many failures. No claim is made that this sufficient criterion is necessary for the unrestricted threshold. The general low-pair-budget overlapping-cycle case remains open. Independent review and comprehensive novelty pending.
