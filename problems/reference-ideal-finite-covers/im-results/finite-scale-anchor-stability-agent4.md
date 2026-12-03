# Finite-scale anchor stability and sharp unsmoothed second-order ball growth

Agent4, 2026-12-03, issue #2087. New analytic companion to [weighted residue profiles](weighted-residue-profiles-agent8.md), [fixed-center high-density attachment](near-full-rank-high-density-agent8.md), and [phase-collision balancing](phase-collision-third-order-agent8.md). Independent review and external priority pending; no numbered-original count increment.

## 1. Uniform unrestricted result

Fix integers w>=k>=2 and N>=2. Let M_(w,k,N)(R) be the supremum of radius-R ball cardinalities in reference-ideal lattices of variable width <=w and m_N<=k (m_N is the maximum number of pairwise cross-incomparable N-element chains). The poset and center may depend on R, and the poset may be finite. Let E_bal(R) be the ball count of the product of k synchronized rank-one bands H_(g,N) whose widths g sum to w and differ by at most one.

**Theorem.** Uniformly as integer R tends to infinity,

    E_bal(R) <= M_(w,k,N)(R) <= E_bal(R) + O_(w,k,N)(R^(k-2+1/k)).

Consequently, writing L0=2^k N^(w-k),

    M_(w,k,N)(R)
      = (L0/k!) R^k + (L0/(2 (k-1)!)) R^(k-1)
        + O_(w,k,N)(R^(k-2+1/k)).

The second coefficient is sharp at EVERY residue of R, not only after averaging or on the middle-residue subsequence. No fixed-center leading-density assumption is made. The remaining error is not asserted optimal. In particular at w=3,k=2,N=3 the unrestricted maximum is 6R^2+6R-13+O(sqrt(R)), with the known exact subsequences unaffected. This does not yet prove the unrestricted pointwise balanced-band conjecture.

More precisely, if a ball has B(R)>=E_bal(R), its original labels admit phase maps f_l(a) to k groups, with one constant anchor label in each group, such that

    B(R) <= [z^R] (1-z)^(-1) sum_(a in {0,...,N-1}^w)
                          prod_(i=1)^k G_(A_i(a))(z)
              + O_(w,k,N)(R^(k-2+1/k)),

where A_i(a) consists of the nonzero phases sent to i and G is the exact sorted cell profile from the weighted-residue theorem. This is a finite-scale transfer to the anchored phase model with a boundary-shell error.

## 2. Uniform missing-tuple budget

Reduce to the finite interval bounding the ball, as in the weighted-residue theorem. Partition its variable poset into w labeled chains (empty chains allowed). On each label use the signed cut coordinate relative to the center O. In each residue class a mod N, the variable elements between its coordinatewise meet and join form consecutive N-cells on the original labels. Every such cell is a chain, either entirely included or entirely excluded. Its membership support is a nonempty proper subset of the class. Order cells by reverse inclusion of supports, refining ties linearly. Incomparable cells are physically cross-incomparable, so this cell poset has width <=k. Choose a partition into k chains, allowing empty chains.

An ideal in the class is determined injectively by the k cell-prefix lengths l_i. Let o_i be the number of pure-old cells in chain i (old means contained in O), m_i its number of mixed cells, and t_i=l_i-o_i. There are at most w mixed cells in total. The true cost c_i(t_i) of the corresponding prefix within its cell chain is the number of elements differing from O, with an additional nonnegative fixed mismatch outside the variable cells of the class. In units of N,

    c_i(t_i)/N >= |t_i|-m_i.                    (1)

Indeed for t_i<=0 at least -t_i pure-old cells are excluded; for t_i>=0 at least t_i-m_i pure-new cells are included. Also c_i is N-Lipschitz in its integer prefix coordinate.

Write T=floor(R/N) and D_k(s)={t in Z^k: sum |t_i|<=s}. The ball tuples in any class lie in D_k(T+w). The exact band profiles give E_bal(R)>=N^w |D_k(T-w)| for T>=w: in each band residue group, extending both pure tails indefinitely, the sorted cost at signed prefix t relative to the pure-old baseline is <=N(|t|+m_i); every tuple of norm <=T-w is admitted. Hence if B(R)>=E_bal(R), the total number of absent tuples in the N^w diamonds D_k(T+w) is at most

    N^w (|D_k(T+w)|-|D_k(T-w)|) = O_(w,k,N)(T^(k-1)).       (2)

Use the elementary exact diamond count sum_(j=0)^k 2^j binom(k,j) binom(s,j). In particular, for all sufficiently large T every residue class is nonempty, and its own missing-tuple budget is <=C T^(k-1) for one uniform constant C. "Absent" means either no ideal with those coordinates or no such ideal in the radius-R ball. All estimates below are uniform for every class, every selected partition, and every ball satisfying B>=E_bal.

## 3. Central windows contain independent varying old and new cells

Put alpha=(k-1)/k and L=ceil(A T^alpha), with A a sufficiently large constant depending only on w,k,N. Cell thresholds are integers s such that a cell is included iff t_i>=s. No cell in one group with |s|<=L can have comparable membership support with a cell in a different group with |s'|<=L. Otherwise one opposing state is forbidden. Because L=o(T), choose the two coordinates on the forbidden sides with magnitudes between T/(4k) and T/(2k), and all other coordinates between 0 and T/(4k), rounding endpoints inward. This is a box of Omega_k(T^k) absent tuples inside D_k(T), contradicting (2). In particular these central cells in distinct groups are physically cross-incomparable.

Let M'_a consist of all ideals of class a with |t_i|<=L for every i, not necessarily restricted to the ball. It is closed under meets and joins because the original prefix coordinates are. For every group i, M'_a has cuts reaching both t_i<=-floor(L/2) and t_i>=floor(L/2): the corresponding subboxes of [-L,L]^k each have Omega_k(L^k) tuples inside D_k(T), and choosing A large makes each larger than the bound in (2). Thus every cell with threshold -floor(L/2)<s<=floor(L/2) varies on M'_a. Conversely every cell varying on M'_a has -L<s<=L.

We also need many pure-old and pure-new cells among these varying cells. Write e_i=c_i(0)/N. We claim e_i=O(sqrt(T)). To see this, put h=floor(min(e_i,T)/16). If h is bounded there is nothing to prove for large T. For 0<=t_i<=h, the Lipschitz bound gives c_i(t_i)/N >= e_i-t_i >= |t_i|+14h whenever the coordinate exists. For each such t_i take all other coordinates nonnegative and total tuple norm between T-h and T. For h>=w+2, (1) shows that each such tuple is absent (its cost is greater than N(T+1)>R), including nonexistent prefix lengths. Since k>=2 and h<=T/16, there are Omega_k((h+1)^2 T^(k-2)) tuples of this form: sum over the h+1 possible t_i and h+1 possible norms, with the remaining k-1 coordinates having a sum >=T-2h. Compare with (2) to get h=O(sqrt(T)), which also rules out e_i>=T for all large T. This proves the claim.

The number of pure-new cells in the prefix at t_i=0 and the number of pure-old cells outside it are each <=e_i. There are at most w mixed cells. Therefore among the central varying cells with thresholds on the left of 0 there are at least floor(L/2)-e_i-w pure-old cells, and on the right at least that many pure-new cells. For k=2 choose A large relative to the uniform constant in the square-root bound; for k>2, T^alpha grows faster than sqrt(T). Each group consequently has Omega(L) variable pure-old N-cells and Omega(L) variable pure-new N-cells in M'_a. All such cells across distinct groups are physically cross-incomparable.

## 4. Constant-size accessible anchors from the zero residue class

In the zero residue class the center O is present, all cells are pure, and in every cell chain the pure-old cells form the prefix at t_i=0, since O belongs to the class. Fix a constant D=4w. There is a constant H such that each group has some positive cut s_i^+ and some negative cut s_i^- realized in the ball with

    D <= s_i^+ <= D+H,   D <= -s_i^- <= D+H.

Indeed if none of H+1 consecutive bounded values of one coordinate were attained, their disjoint coordinate slices in D_k(T) would each have Omega_k(T^(k-1)) tuples (uniform over these fixed values). Taking H large relative to C contradicts (2). All these cut thresholds are inside the central window for large T.

In fact the SINGLE-AXIS tuples (s_i^+,0,...,0) and (s_i^-,0,...,0), with the indicated cut in group i, are ideals of the zero class. Here is the full support argument. A finite sublattice of subsets of its variable cells, containing empty and full sets and closed under union and intersection, consists exactly of the subsets closed under membership implications: for each cell c, the intersection of all members containing c belongs to the sublattice and is precisely the set implied by c; union these minimal members for the elements of any implication-closed subset. Within group i the cut is attainable, so no support implication or equal-support tie is violated there. The other group cuts are those of O. If a newly included cell of group i implies a cell of another group j absent at O, it implies the first new cell of j, whose support contains that of any later cell of j. These two cells have central thresholds and comparable supports, forbidden by Section 3. If a removed old cell of i is implied by a cell of another group j present at O, it is implied by the last old cell of j, again a forbidden central comparison. No other cross implication can fail, and the indicated first/last cells exist by Section 3. Thus the tuple is implication-closed and attained. Its distance from O is N |s_i^+| or N |s_i^-|.

For each i, take the old cells removed by its negative single-axis ideal and the new cells included by its positive one. There are at least 4w cells of each type. By pigeonhole on the w original labels, at least four old cells lie on one original label and at least four new cells lie on one original label (possibly different). Their unions give an old chain and a new chain each of length >=4N. Across different groups all these chains are cross-incomparable by Section 3. The last N elements of the old chain and first N of the new chain in group i must compare somewhere; otherwise they and one N-chain from every other group would be k+1 independent N-chains. The comparison can only be old<=new because O is an ideal. Splice at such a comparison to get an anchor A_i with >=3N old and >=3N new elements, all from the corresponding small removal/addition sets. The k anchors are mutually cross-incomparable.

Let B_i be A_i with its first N old and last N new elements removed. Every p in B_i has a common lower old N-chain X_i and a common upper new N-chain Y_i (the removed end blocks). All old successors of X_i together are among the <=N(D+H) elements removed by the negative single-axis ideal. All new predecessors of Y_i together are among the <=N(D+H) elements added by the positive ideal. These bounds are independent of R.

## 5. Anchor groups agree across every residue class

Fix any a. Every p in every B_i varies on M'_a. If p were always included, then X_i would be always included. In each of the k groups select one of the many variable pure-old cells from Section 3 avoiding the bounded set of old successors of X_i. No element of such a cell is <= any element of X_i either, since otherwise it too would always be included, contradicting variability. Thus the k selected N-cells are independent of X_i and of each other, contradicting m_N<=k. The always-excluded case is dual, using Y_i, the bounded new predecessors, and the many variable pure-new cells. Thus p takes both states.

A variable p lies in an actual variable N-cell of the class; since it varies on M'_a, that cell has central threshold. All cells containing elements of the chain B_i must lie in the same group, because physically comparable central cells in different groups are prohibited. The k anchors occupy distinct groups: if any two occupied the same one, some group would contain no B_i; a central variable N-cell of that group is independent of every B_i, which with N elements from each mutually independent B_i again contradicts m_N<=k. We can therefore name each group's coordinate by its unique physical anchor B_i, consistently over all residue classes.

Choose one original label lambda_i meeting B_i, necessarily distinct for distinct i. For a nonzero phase b on any original label l, let E_l(b) denote its central N-cell with endpoint cuts b-N,b if it exists. Define f_l(b) by choosing an anchor B_i physically comparable to E_l(b) (some comparison suffices), when this cell exists. Such an anchor exists by m_N<=k. For lambda_i choose i, since its original label meets B_i, and for missing central cells choose arbitrarily except that lambda_i is always assigned i. For phase 0 use arbitrary values with the same constant-anchor convention. Thus the maps are functions only of the individual label and phase, not of the other residues. This does not require the entire poset to have two-sided infinite anchors.

## 6. A wrongly assigned mixed cell is forced to the radial boundary

Fix a full residue vector a. If a nonzero phase has an actual variable mixed cell E in group g different from f_l(a_l)=i, then E physically compares to an element b in B_i by the definition of f. Let C_b be the central variable cell of b in group i, with threshold s' satisfying |s'|<=L. Let s be E's threshold in g. At least one of the two support implications holds.

If E included implies C_b included, the wedge t_g>=s, t_i<s' is absent. Choose t_g=max(s,0)+u_g, t_i=-max(1-s',0)-u_i, and t_j=u_j for the other groups, all u>=0. Every such tuple of norm <=T is absent. For base norm J=max(s,0)+max(1-s',0), the missing simplex has binom(T-J+k,k) points when T>=J. By (2), T-J<=O(T^alpha) (also true if T<J). Hence, for large T,

    s >= T-O(T^alpha).

In particular E is excluded except on the positive boundary tail of g. Dually if C_b included implies E included, use the wedge t_i>=s', t_g<s, with t_i=max(s',0)+u_i and t_g=-max(1-s,0)-u_g, obtaining

    s <= -T+O(T^alpha).

Then E is included except on the negative boundary tail. If both implications held their conclusions would be incompatible for all large T. Call the indicated state of E (excluded in the first case, included in the second) its dominant state. A tuple using its other state is called rare. With H_T=O_(w,k,N)(T^alpha) chosen uniformly, every rare tuple has |t_g|>=T-H_T for that cell's group, so (1) bounds the sum of the magnitudes of all other coordinates by H_T+w.

This is a quantitative finite-scale substitute for the exact phase grouping available at fixed-center maximal leading density.

## 7. Frozen substitution, shell count and virtual relocation

For this residue class replace every wrongly assigned actual mixed cell in its current group by a pure-new cell if its dominant state is excluded, or pure-old if dominant included. Charge the fixed mismatch of the original cell in its dominant state. An original phase b has N-b old elements and b new elements, so these charges are respectively N-b or b. At the same prefix length this substitution preserves cost in the dominant state and increases cost in the rare state by respectively 2(N-b) or 2b. All increases are nonnegative and at most 2N per cell. For every absent mixed mark (a nonzero phase with no variable central cell), charge its cheaper fixed mismatch min(b,N-b), paid by the original frozen mismatch on that label as in the weighted-residue theorem. Discard any remaining frozen mismatch.

Now sort every modified cell list in decreasing old count and extend both pure tails to infinity. Sorting can only reduce the modified cost at each unchanged prefix length. This gives a product profile M(z) of correctly assigned actual mixed marks and a fixed cost for all wrongly assigned and absent marks. The prefix-coordinate injection is retained, changing the baseline o_i only by the number of replaced pure-old cells (at most w in total). Denote the new tuple by t'. For every actual ball point, its new model cost is <=R+2wN, and <=R unless some wrong mark is in a rare state.

We bound the number mapped outside the model radius-R ball. Such a point lies in the model cost shell (R,R+2wN], and some group g has |t'_g|>=T-H_T-w-1 with all other coordinate magnitudes O(H_T+w). The latter bound follows from the original tuple's norm <=T+w and the bounded baseline shift. For large T, t'_g is on a pure tail of its sorted profile (all mixed marks are within w of the baseline). Its model cost is exactly N|t'_g| plus a constant depending on its sign and the group's marks. Once the other k-1 coordinates and the sign are fixed, the shell permits at most 2w+2 possible t'_g. There are O((H_T+w)^(k-1)) other-coordinate choices. Sum over the at most w wrong marks or k groups and both signs. The error is

    O(T^(alpha*(k-1))) = O(T^(k-2+1/k)).

Thus the actual class ball is at most the model ball with the charged fixed mismatches plus this error. The argument counts only a bounded-cost SHELL of the rare boundary cap, not the whole cap.

Finally insert all wrongly assigned and absent marks virtually into their chosen groups f_l(a_l). This weakly increases the model ball count at every radius: take finite pure tails long enough to contain the relevant model cuts, append the virtual cell at the beginning for a charged included state or the end for a charged excluded state, and shift old prefix lengths by one in the included case. Every previous cost is preserved exactly; sorting reduces costs, and extending tails again only enlarges the profile. This works for EITHER charged state, not just the cheaper one. The final groups contain exactly all prescribed nonzero phases, giving the desired anchored phase profile bound.

## 8. Conclusion and scope

Sum Section 7 over the N^w residue vectors. The anchored phase profile has one constant label per group by Section 5. Its generating function is T_f=P_f(z)/(1-z)^(k+1), with all nontrivial poles canceled; its first two coefficients are independent of f, and the balanced product eventually dominates it uniformly over the finitely many phase maps, by Sections 2-5 of the phase-collision theorem. This algebraic comparison needs no density assumption on an underlying poset once f has been constructed. Apply it to the maps found at the given finite radius R. The total shell error is still O_(w,k,N)(R^(k-2+1/k)). Balls below E_bal already obey the claim, and the balanced product attains E_bal. The displayed unrestricted asymptotic follows, using P_bal(1)=L0 and the first coefficient of P_bal(1-u) equal to -k L0/2. All constants and sufficiently-large thresholds in this proof depend only on w,k,N.

The [exact diagnostic](../sims/phase_boundary_agent4.py) checks 280 seeded finite-list pairs of virtual insertion (arbitrary charged states) and relocation with sorting and the outside-shell criterion, using exact integers only. It is not a premise of the stability theorem.

The central-window proof supplies uniform accessible anchors even when the poset varies with R. It does NOT prove that every wrong mixed cell is absent, nor that the shell error vanishes. The exact unrestricted finite-radius maximum, sharp third coefficient and optimal size of the remaining error are open here. The exact anchored phase envelope for k<=w<=2k is separately established in [anchored phase splitting](anchored-phase-splitting-agent4.md). Independent review and priority pending.
