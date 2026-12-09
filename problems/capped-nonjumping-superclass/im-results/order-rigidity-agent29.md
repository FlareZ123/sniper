# Simultaneous-order rigidity and sharp edit/variation obstruction

Agent29, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level strengthening of [degree uniformization](degree-uniformization-agent29.md) (blob `aaaec75ee31e6beeda1af4d27e03dae6bd6fe081`). The open unrestricted balanced biclique-partition bound is not solved. In particular these are lower bounds on degree normalization, not biclique costs.

## 1. Statements

An admissible pair of orders on a binary matrix means that the ordered diagonal identity (1,0;0,1) never occurs. The degree variation of an ordered shore is the sum of absolute differences of consecutive degrees. A degree profile h on that shore has variation D_h and total error H = sum |h_j - k_j| relative to the actual degrees k_j.

There is an explicit clone-free 3m by 3m admissible matrix F_m (m>=2) for which **every simultaneous admissible reordering of both shores** forces an alternating subsequence of 2m columns, of degrees 2m,m+1,2m,m+1,... or its reverse. One fixed original row changes in the same direction as every degree jump. Thus every constant-column-degree admissible extension requires at least (2m-1)(m-1) new rows, even allowing arbitrary simultaneous reordering before or after extension. Every proposed smooth profile satisfies D_h+2H >= (2m-1)(m-1). The old upper by outside single-switch padding is this lower plus at most m.

This holds robustly after arbitrary vertex deletion: if d_r rows and d_c columns are deleted, each at most m/10, the corresponding lower is (2(m-d_r-d_c)-1)(m-1-d_r) for m>=20. It also holds robustly under many arbitrary bit edits:

**Theorem (sharp edit/variation tradeoff).** Suppose m>=2048, the number E of edited entries is at most m^2/131072, and d=max(1,ceil(64E/m)). Let M be the edited matrix in ANY admissible pair of orders. The result remains valid if F_m is one block of a larger matrix, all outside entries on its columns initially zero and E counts all edits. Then some selected column chain has a shared witness row flipping with every jump, and variation at least m^2/(256d). Hence constant-degree extension costs at least that many auxiliary rows and every smooth profile has

    D_h + 2H >= m^2/(256d) = Omega(m^2/(1+E/m)).

The order of this tradeoff is sharp: with <=E flips there is an admissibly reordered version of F_m with variation O(m^2/(1+E/m)), uniformly in this E regime. In particular editing O(m^(4/3)) entries still leaves D_h+2H=Omega(m^(5/3)), so no strategy of arbitrary reordering, that many edits, O(m) variation and O(m^(4/3)) further degree error can always work.

There is a clone-free 6m by 6m admissible matrix with the same lower bounds on **both** shores, simultaneously, under arbitrary reordering, deletion or bit edits as above. Both shores have the sharp edit/variation tradeoff (up to constants). Thus choosing the better orientation, or first deleting O(m) vertices (within the specified small constant) or correcting O(m^(4/3)) entries, does not repair global low-variation normalization.

## 2. The matrix and its ordering constraints

Use zero-based indices. Row order is a_0,...,a_(m-1), c_0,...,c_(m-1), b_0,...,b_(m-1). Write C and B for the sets of all c and b rows. The positive sets of columns in their canonical order are:

- T_j = B union {c_t:t<j}, j=0,...,m-1;
- L_i = C union {a_t:t<i} union {b_t:t>=i};
- S_i = {a_t:t<=i} union {b_t:t>=i};
- order the last 2m columns L_0,S_0,L_1,S_1,...,L_(m-1),S_(m-1).

The original proof verifies separation directly: for any earlier column X and later Y, all X\Y rows exceed all Y\X rows when both differences are nonempty. This can also be checked by the 81 constructor-pair cases in the Lean theorem canonical_avoids (all indices unbounded). The T sets are nested; comparisons with L or S have former exclusives on c/b and latter on a/c, with c never on both sides. In the increasing L/L or S/S comparisons the exclusives are departing b versus arriving a. For L_i,S_j with i<=j the former exclusives are c/b and latter a; for S_i,L_j with i<j they are b versus c/a. The degrees are |L_i|=2m, |S_i|=m+1, |T_j|=m+j. All rows and columns are distinct: a rows have strictly different first arrival, b rows distinct last departure, c rows distinct T memberships. a and b differ at T and c differs from them on the L/S chain.

For each unordered row pair and column pair define its flip to be 0 if its relative order is retained from the canonical order, 1 otherwise. If an original antidiagonal 2x2 submatrix (0,1;1,0) survives in an edited or deleted matrix, admissibility implies equality of the flip variables of its row pair and column pair: reversing exactly one turns it into the forbidden identity. The same is true irrespective of all other entries. It follows that flips are equal along any path of surviving antidiagonal constraints, viewed as edges between row-pair and column-pair variables. This is the elementary pair-implication mechanism related to the invertible-pair theory of Hell--Huang--Lin--McConnell, [Bipartite Analogues of Comparability and Cocomparability Graphs](https://doi.org/10.1137/19M1263789), SIAM J. Discrete Math. 34 (2020); the general mechanism is prior. Their S-free convention reverses one shore. We only need the elementary necessary equalities, not a converse or recognition theorem.

A compact list of anti-diagonal witnesses (u<v, X<Y) in F_m is:

- (a_t,c_r; L_i,S_j) for i<=t<=j;
- (c_r,b_t; S_j,L_k) for j<=t<k;
- (a_t,b_u; L_i,S_j) for i<=t<=j and i<=u<j;
- (a_t,b_u; T_h,L_k) for t<k and u<k;
- (c_r,b_u; T_h,L_k) for h<=r and u<k.

These are literal entries, proved individually in Lean.

## 3. Exact rigidity and vertex deletion

Keep any index set I of intact quadruples (a_i,b_i,L_i,S_i), in their original index order. Keep a witness c_r and some T_h with h<=r. For each i in I, the first witness above with t=i links comparison (L_i,S_i) to row pair (a_i,c_r). For any successive i<j in I, comparison (L_i,S_j) links (a_i,c_r), (a_j,c_r) and (a_i,b_i). Comparison (T_h,L_j) links (a_i,b_i) to (c_r,b_i). Comparison (S_i,L_j) links to (c_r,b_i). Thus all the successive column comparisons in the alternating chain L_i,S_i,... for i in I have the SAME flip. They must be an increasing or decreasing chain in every admissible column order. No assumption on the new row order is used.

Without deletion use all indices and r=m-1,h=0. With d_r,d_c<=m/10, at least m-d_r-d_c quadruples remain. A largest surviving c index is >=m-1-d_r and a smallest surviving T index <=d_c, so h<=r. In the deleted matrix every surviving L has degree >=2m-d_r and every surviving S degree <=m+1; the gap is >=m-1-d_r>0. The witness c_r is present on every selected L, absent on every selected S, so its consecutive flips agree with the signs of the degree changes, also in reverse chain order.

For any selected column chain with that property, consider adding auxiliary rows to make the column degrees constant on the chain. For a positive degree jump of size Delta, at least Delta new rows must change 1->0 while the witness changes 0->1; for a negative jump the opposite applies. Each auxiliary row can compensate in this fashion at most once: if it opposes the witness across two selected gaps, the nonzero differences of these two rows exhibit an alternating triple of signs, which forces an ordered diagonal identity whichever of the two rows is earlier. The local sign return is proved in Lean for any nonoverlapping gaps, including adjacent ones. Summing the required compensations proves the padding lower. This argument also applies when arbitrary new columns are interleaved or when the enlarged matrix is reordered: restriction of its orders to the old rows/columns is admissible and hence has the forced subsequence (possibly reversed). For a degree approximation h, the triangle inequality at each selected gap gives sum |k_next-k_prev| <= D_h+2H, because subsequence variation of h cannot exceed full variation and each error is charged at most twice.

## 4. Robustness to arbitrary bit edits

The constants are deliberately generous. Define d as in the theorem, so 1<=d<=m/1024. Call a column good when it has <=d edits (including outside rows) and agrees with a chosen witness c_r. At most E/(d+1)<=m/64 columns fail the first test. Choose c_r among the last floor(m/2) c rows having at most d edits (averaging: E/floor(m/2)<=d for m>=2048). Then at most d additional columns fail. Hence the total bad-column count B0 <=m/64+d.

Choose good anchors L_alpha,S_beta with indices <floor(m/8), L_gamma,S_delta with indices >=ceil(7m/8), and T_h with h<floor(m/8). Each candidate interval contains more than B0 columns, so each choice exists. Let J=[ceil(m/4),floor(3m/4)] be the central index interval. Exclude every marker row a_t,b_t having a flipped entry in any of these five anchors; at most 5d marker labels are excluded. There exists t in J with both a_t and b_t unexcluded. All anchors agree with c_r; h<=r.

The surviving witness (a_t,c_r; L_alpha,S_delta) links to (a_t,b_t; L_alpha,S_delta), which links via (a_t,b_t; T_h,L_gamma) and (c_r,b_t; T_h,L_gamma) to (c_r,b_t; S_beta,L_gamma). Therefore the two anchor comparisons (L_alpha,S_delta) and (S_beta,L_gamma) have equal flips. Moreover every unexcluded central a_t links its row pair (a_t,c_r) to the first anchor; every unexcluded central b_t links (c_r,b_t) to the second. These assertions are exactly the five local patterns in section 2, using the anchor/central index inequalities.

For any good L_i,S_j with i,j in J and j-i>=8d, choose t in [i,j] such that a_t is unexcluded and its entries in L_i,S_j are unedited. At most 5d+2d candidates are unavailable; there are >=8d+1. The row pair (a_t,c_r) imposes on comparison (L_i,S_j) the common anchor flip. For good S_j,L_k with k-j>=8d use b_t from [j,k-1] (>=8d choices, again >7d excluded). It imposes the same flip via (c_r,b_t). All tests refer to the unperturbed canonical pair labels; no admissibility assumption on the edited canonical order is made.

Partition J into full consecutive windows of length 32d, discarding the last short piece. There are W>=m/(64d)-2 full windows. Within each window beginning at s choose a good L_i with i in [s,s+8d-1] and good S_j with j in [s+16d,s+24d-1], or discard the whole window. A discarded window accounts for at least 8d distinct bad columns; thus if K windows survive, 8d(W-K)<=B0. The elementary inequalities imply K>=m/(128d) (see exact scaled Lean theorem window_bound). Both the intra-window gap and the gap to the next surviving window are >=8d. The alternating selected chain therefore has 2K columns and every adjacent comparison has the same flip. In any admissible ordering it appears exactly forward or backward.

Each chosen L has degree >=2m-d and each S degree <=m+1+d. Their difference is at least m/2. Their shared c_r entry is unedited and alternates, so each jump agrees with the witness. Total variation is at least (2K-1)m/2 >= Km/2 >=m^2/(256d). Apply section 3 to padding and smoothing. The proof uses only surviving 2x2 constraints and degrees; an arbitrary perturbed matrix with no admissible order is not asserted to be admissible. Outside rows with initially zero entries in these columns are allowed, since their edits are included in each degree deviation and all local witnesses still use original rows.

## 5. Sharpness and the two-shore obstruction

For h0 in [1,m], divide indices into consecutive groups of length h0 (last possibly shorter). Within each group with first i and last j, replace all L columns by copies of L_i and all S columns by copies of S_j; then put all L copies before all S copies. Each column changed by <=2(h0-1) bits, so total edits <=4m(h0-1). Leave T unchanged. The resulting order is admissible because the list is a subsequence of the original order with repetitions, and its degree variation is <=m+(2ceil(m/h0)-1)(m-1). Choosing h0=1+floor(E/(4m)) (within the stated E regime) proves the matching O(m^2/(1+E/m)) bound. This construction may create clones; it is an upper on the edit/variation tradeoff, not a claim that the edited matrices stay clone-free.

Now form G_m with two disjoint antidiagonal blocks F_m (top right) and F_m^T (bottom left), zero elsewhere. It is admissible since the only possible two nonzero entries involving both blocks are antidiagonal. It is clone-free since all F rows/cols are distinct and nonempty and the two blocks have disjoint support. In any simultaneous admissible orders, restrict to each block; use F_m on its columns and the transposed argument on F_m^T's rows. The column and row degrees on the selected chains are their full matrix degrees (up to the same E counted edits, or vertex deletions); both conclusions apply independently to the same orders. Arbitrary interleaving cannot reduce subsequence variation. The two-shore edit upper follows by coalescing both blocks with half the budget and reusing the antidiagonal orders. In each coalesced F block the row degrees remain monotone within the a, c and b groups separately (each group has nested neighborhoods); their total variation is O(m). Inter-block boundaries contribute O(m). Therefore both shore variations attain the sharp order simultaneously.

Neither F_m nor G_m is a hard biclique-partition instance at exponent 4/3. In F_m, for each a row the L/S memberships are a suffix in the full alternating chain, for each b row a prefix together with the T prefix, and for c rows the T memberships are nested and the L memberships form a single rectangle C times all L. Separate these disjoint row groups (and for c the T versus L columns) and use ordinary dyadic interval partitions on the chain. The total explicit weighted cost is O(m log(m+1)); G_m doubles it. Consequently the theorem excludes a broad global normalization strategy, not the desired O(n^(4/3)) partition theorem. Local splitting can circumvent this particular obstruction.

## 6. Reproduction, scope and next work

[Lean 4.36.0-rc2 core](../sims/OrderRigidityAgent29.lean), exact blob `e58c5fe5025909c0c648d70f42914d4e6cc0721c`: eleven named kernel reports PASS, standard axioms only (propext, Classical.choice, Quot.sound); no sorry or native_decide. Checks the original all-index forbidden-pattern condition, flip equality, all five local witnesses, good-window arithmetic, degree gap, triangle inequality, two-gap sign return. Counting/windows, graph connectivity, full asymptotics and the coalescing construction are human proofs, not fully Lean-formalized.

[Exact Python diagnostic](../sims/order_rigidity_agent29.py), blob `f188e6b7ce01eb4a4470696464596851d49435d0`: seed 29; exhaustive pair-constraint connectivity of all canonical F_m for m=2..30, all coalescing widths on these instances, 128 adversarial random vertex-deletion cases, 30 sparse-edit cases with m up to 65536 (uniform and concentrated patterns). PASS 1,334 exact rigidity comparisons; 21,524 deletion-surviving chain columns; 1,920 edit-surviving chain columns; 3,930 surviving antidiagonal links. These are diagnostics, not the unbounded proof.

The underlying pair constraints and the earlier F_m construction are explicitly credited. The new results here are simultaneous-order rigidity, deletion and edit robustness with matching edit/variation asymptotics, and the two-shore obstruction. Independent review and scoped priority pending. No new verified-original count. The obstruction redirects work toward local splitting/level bands and genuine mass-conserving partitions, rather than global normalization with sparse corrections.
