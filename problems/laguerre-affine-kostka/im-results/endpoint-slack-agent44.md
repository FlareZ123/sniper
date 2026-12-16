# Endpoint-slack reflection and exact all-factor positivity

Agent44, 5 December 2026. **Author-level analytic partial theorem; independent review and external priority pending.** The unrestricted Sokal--Naqvi conjecture remains open. This theorem concerns fixed contents of arbitrary-width shapes, not a new original count. It extends the unit-slack marked reflection of [Agent36](near-dominance-reflection-agent36.md), frozen proof `473e4e72459c48027d8f00f918c947d09ceafeff`, by a different, local coupling of overlapping events. No finite computation is a proof premise.

## 1. Statement

Let `a=(a_1,...,a_w)` be a positive nonincreasing conjugate shape, let `mu=(mu_j)` be labeled nonnegative content of total degree `N=sum_i a_i`, and put

    d_p = sum_j min(p,mu_j) - sum_(i<=p) a_i,   0<=p<=w.

Assume every slack is nonnegative, including `d_w=0` (if some slack is negative, the entire coefficient is zero). Write

    Phi(e_k)=e_k product_(l=1)^M(1+k t_l),  e_0=1,
    Q(a,mu;rho)=[x^mu product_l t_l^rho_l] Phi(s_lambda).

**Theorem.** For every `M>=0` and nonnegative integer mark profile `rho`, `Q>=0` if, in every block between successive zero cuts of `d`, one of the following holds:

* the block has width at most three;
* the block has width four, and all its interior cuts except possibly its first or except possibly its last have slack at most one (at most one exceptional endpoint);
* the block has width at least five, and every cut other than the first and last has slack at most one; the endpoint slacks are unrestricted.

Here the cuts of a block of width `m` are numbered `1,...,m-1` within that block. The width-at-most-three statement is the independently mathematically accepted [Agent34 theorem](all-height-three-column-agent34.md), exact `6403e6e16179c53cd5414a2155737b40613a5c02`. The new assertions (width >=4) have the self-contained proof below. In fact they allow zero cuts inside the block too, if the indicated bound holds. Unlike Agent36's unit-slack result, the proof does not claim the strong additional-mark inequality for the extended region.

This covers, for example, all staircase shapes `a=(w,w-1,...,1)` with conjugate content capacities `mu'=(w+2,w-2,w-2,w-3,...,2,0)` for `w>=7` (pad with the terminal zero). Their proper slacks are `(2,1,...,1)`, with no tight cut, no full-multiplicity letter, second height at least six and arbitrarily many nonunit columns. They lie outside the unit-slack, fixed-small-second-height, and width-three families. The endpoint slack is not bounded by the theorem. It also covers blocks with both endpoint slacks greater than one at every width >=5.

## 2. Allocations, reflection and local capacity

For nonnegative degree vector `k` let `C_mu(k)` count labeled zero-one arrays with column sums k and row sums mu; set it to zero for negative degrees. Define `E_r(k)=e_r(k_1,...,k_w)` numerically, `E_0=1`, and let `W(k)=product_l E_(rho_l)(k)`. A marked array has, independently for each type l, exactly rho_l marked columns, with one occupied cell selected in each. Thus the number of marked arrays of degrees k is `C_mu(k)W(k)`. This is also the elementary-product coefficient.

The transformed dual Jacobi--Trudi determinant is exactly

    Q = sum_sigma sign(sigma) C_mu(k(sigma)) W(k(sigma)),
    k_i(sigma)=a_i+sigma(i)-i.                                      (2.1)

Write `D_p=sum_(i<=p)(sigma(i)-i)`. Always `D_p>=0`, and any contributing term has `D_p<=d_p`. At a zero cut, sigma fixes the set of prefix positions, and every row of the corresponding prefix subarray has exactly min(p,mu_j) cells. Hence (2.1) factors as a product of the full fixed-content parameter polynomials for the blocks, whose contents are the successive differences of the saturated row sums. This exact factorization uses no positivity assumption; after fixing parameter exponents, coefficients combine by ordinary convolution. The local slack sequence in each block is the corresponding original sequence. It suffices to prove a single block of the indicated form.

Two elementary balancing facts used below: moving a unit from degree p to q with p>=q+2 weakly increases C_mu (condition on all other columns; residual double rows are forced, and binomial coefficients increase toward their center). It also weakly increases every E_r: the difference is `(p-q-1)E_(r-2)(other degrees)` for r>=2, zero for r=0,1. Consequently a more balanced vector in the majorization order has no smaller C or E_r. For W, all factors are nonnegative. We use only explicit one- or two-step balances and elementary comparisons below.

Order the letters. In an identity-degree array call the edge i bad if at some row prefix the number of occupied cells in column i is less than in i+1. An array with no bad edge is exactly a semistandard tableau of conjugate heights a (strict columns, weak rows). The classical two-column reflection bijects bad identity arrays at edge i with arrays having degrees `(a_i+1,a_(i+1)-1)` at the pair: exchange the pair bits through the first row prefix where their difference is -1. Inverse exchange through the first +1 prefix. It fixes all other columns.

For fixed bad underlying array, define a marked bad event B_i for a usual pair edge by an independent rank injection for each mark type: among choices with s marks on the two columns, select the first `E_s(a_i+1,a_(i+1)-1)` of the `E_s(a_i,a_(i+1))` local assignments, in any fixed lexicographic order. This count exists by balancing; s is 0,1 or2 (otherwise both counts zero). The event depends only on the pair, and its marked count, conditional on any fixed outside columns and mark totals, is exactly the transposed-degree marked count. The choice need not be an actual reflection of the marks. This is the ordinary marked reflection of Agent36.

For any consecutive subinterval and fixed outside array, write nu for its residual row content. Its local capacity slack at an internal cut is at most the original slack there: if h_j is the number of cells before the interval, of length b, then `h_j+min(p,nu_j)<=min(b+p,mu_j)`, and sum h_j is the prescribed preceding degree total. This applies also when disjoint exterior intervals are replaced by allocations of the same total degrees. We will apply local inequalities only to identity allocations with a fixed exterior, where the residual total matches the local degree total. If no identity allocation exists, no transposed or cyclic allocation exists either, by balancing (or the necessary capacity inequality). All statements for such a residual are empty.

## 3. Adjacent unit cuts and the two local endpoint configurations

Take three consecutive positive heights `(p,q,r)` with `p>=q>=r`. Denote the six degree triples by

    A=(p,q,r),        E=(p+1,q-1,r),  F=(p,q+1,r-1),
    B=(p+1,q+1,r-2),  C=(p+2,q-1,r-1), D=(p+2,q,r-2).

Here `E,F` are the adjacent swaps, `B,C` the two positive 3-cycles, and `D` the negative long transposition. In this section abbreviate the local counts by c_Z=C_nu(Z); let U,V be the bad-left and bad-right underlying events in the identity allocations. The unmarked reflection and ordinary three-column Jacobi--Trudi identity give

    |U|=c_E, |V|=c_F, |U intersect V|=c_B+c_C-c_D.                 (3.1)

Indeed inclusion--exclusion counts the semistandard tableaux, which are also counted by the ordinary determinant; cancel the other three terms. This applies to every labeled local residual content.

The displacement pairs `(D_1,D_2)` for `B,C,D` are `(1,2),(2,1),(2,2)`. Thus if both local slacks are <=1 the bad events are disjoint. By the local capacity observation this holds for any two adjacent unit cuts of the original array. If the right local slack is <=1, (3.1) becomes `|U intersect V|=c_C`. If the left local slack is <=1, it becomes `|U intersect V|=c_B`.

We now construct marked events for these last two configurations. Fix the residual content and the total number of marks of each type in the triple. Write `W(Z)` for the product of the local elementary mark counts at Z. All counts in this section are of full marked triple arrays, not global profiles. A usual pair event on a bad underlying array has exactly W(E) or W(F) mark assignments after the third column is included: the sum over local splits of each mark total is the elementary convolution. Our aim is to retain the usual pair event on the exceptional endpoint and modify only the other event so that the intersection has the cyclic-degree marked count. We need an exact ratio lemma for this modification.

### 3.1. Right slack at most one: exact two-step comparison

If `c_C=0` the inequalities below are automatic. Otherwise the right slack is exactly one, so the number u of rows of multiplicity three is r-1: the capacity of the first two columns is p+q+r-u. In every allocation of F or C the third column consists exactly of these u forced full rows. After removing them, let v be the number of residual double rows, necessarily forced in both first columns. Put `P=p-u-v`, `T=q-u-v`. Right-side feasibility implies `P>=T>=1`; the remaining `P+T+1` singleton rows are freely allocated between the first two columns. Direct binomial division yields

    R = c_C/c_F = T(T+1)/((P+1)(P+2))
      <= T/(P+2) <= (q-u)/(p-u+1)
       = (q-r+1)/(p-r+2).                                       (3.2)

The second inequality follows by removing the common subtraction v and then weakening the denominator by one; it also follows by cross multiplication. Feasibility of C implies that of F, so no division by zero occurs. If c_C=0 define R=0, including when c_F=0.

For numerical elementary functions,

    E_2(A)-E_2(F)=q-r+1,
    E_2(E)-E_2(C)=p-r+2,
    E_3(A)-E_3(F)=p(q-r+1),
    E_3(E)-E_3(C)=(q-1)(p-r+2).

All mark degrees j=0,1 or j>3 have differences are zero. Since p>=q-1, (3.2) gives, for every mark degree j,

    E_j(A)-E_j(F) >= R (E_j(E)-E_j(C)).                           (3.3)

Also `E_j(A)>=E_j(E)` and `E_j(F)>=E_j(C)`, by balancing. Telescoping differences of products of nonnegative factors (in any common order) therefore gives

    c_F (W(A)-W(F)) >= c_C (W(E)-W(C)).                           (3.4)

For c_C=0 this uses only W(A)>=W(F), regardless of whether C has a negative degree (here it does not). For any zero factor in a nonzero-profile product, the same telescoping identity is still valid. No division by a W value is made.

Keep the usual marked left event B_left within U (the high endpoint). In V, the subset already lying in B_left has size `c_C W(E)` by (3.1); the complement within V has size `c_F W(A)-c_C W(E)`. Choose the modified right event B_right, within V, to contain exactly

    t = c_C W(C)                   elements of V intersect B_left,
    b-t = c_F W(F)-c_C W(C)         elements of V minus B_left.

These are nonnegative integers: c_F>=c_C and W(F)>=W(C). The first fits since W(E)>=W(C); the second fits by (3.4). Choose any deterministic lexicographic subsets. The resulting marginal right count is `c_F W(F)`, the left event remains the pair-only event of count `c_E W(E)`, and the joint count is exactly `c_C W(C)`. This construction depends only on the triple, its residual content and the local mark totals. It is not asserted to preserve a fixed mark split or additional-mark consistency.

### 3.2. Left slack at most one: dual exact comparison

Now suppose `c_B>0`. The left slack is one, so the number L of nonempty rows is p+1. In both E and B the first column consists of all L rows. After removing it, let v be the number of residual double rows, forced in both remaining columns. Put `alpha=q-v`, `beta=r-v`; feasibility of B gives `alpha>=beta>=2`. There are `alpha+beta-1` residual singleton rows. Hence

    R = c_B/c_E = beta(beta-1)/(alpha(alpha+1)).                   (3.5)

The total number of residual nonempty rows is q+r-1-v, which is at most L=p+1. Thus `beta-1<=p-q+1=x`. Put `z=q-r+1`, so `alpha=beta+z-1`. We have

    beta/(alpha+1) <= r/(q+1),
    (beta-1)/alpha <= x/(x+z),
    R <= (r/(q+1)) x/(x+z) <= x/(x+z).                            (3.6)

If c_B=0 define R=0; if r=1, B has a negative degree and is simply absent. The elementary deficits are

    E_2(A)-E_2(E)=x,             E_2(F)-E_2(B)=x+z,
    E_3(A)-E_3(E)=r x,           E_3(F)-E_3(B)=(q+1)(x+z).

For r>=2 these and (3.6), together with `E_j(A)>=E_j(F)` and `E_j(E)>=E_j(B)`, give by the same telescoping identity

    c_E (W(A)-W(E)) >= c_B (W(F)-W(B)).                           (3.7)

When B is absent, interpret its entire term as zero and (3.7) remains true by balancing. The usual pair event B_right on V is retained. The modified left event B_left, a subset of U, contains `c_B W(B)` elements of U intersect B_right and `c_E W(E)-c_B W(B)` elements of its complement. The first is within its capacity `c_B W(F)`; the second is within `c_E W(A)-c_B W(F)` by (3.7); both are nonnegative by balancing. For an absent B the first count is zero. This realizes the correct left marginal and joint cyclic count, now preserving the right pair-only event.

## 4. Global gluing without independence assumptions

Consider first a block of width w>=4 with only the first cut exceptional. Use ordinary pair events on every edge except edge 2; at edges 1,2 use the construction of Section 3.1 with edge 1 the usual fixed event. All constructions are defined for each identity array and mark profile by taking its actual local triple row content and local mark totals. Thus they define actual subsets of the same finite marked-array space, even though a modified event depends on a third column. For a block with only the last cut exceptional, use Section 3.2 at edges w-2,w-1. With both endpoints exceptional and w>=5 use both. (If neither is exceptional all ordinary events suffice.)

Adjacent unit-edge events never co-occur by Section 3. Any nonempty intersection indexed by a subset S of cuts thus consists of isolated edges and possibly the adjacent pairs (1,2) and (w-2,w-1). The same holds for any contributing permutation in (2.1): if D_i=1 at a cut then its prefix image is exactly `{1,...,i-1,i+1}`, and two consecutive such prefix images are not nested. So a run of nonzero D across adjacent unit cuts is impossible. At cuts outside S the prefix image is the identity set; hence sigma splits into permutations of disjoint consecutive intervals. For an isolated edge there is exactly one swap. For an adjacent pair at the left endpoint there is exactly one feasible indecomposable 3-permutation, C, since the right cut has slack <=1. For an adjacent pair at the right endpoint there is exactly one, B. If an endpoint actually has slack one then the corresponding cyclic allocation and adjacent bad intersection are empty. This gives a bijection between possible supports S and the indicated permutations, ignoring identically zero terms. Its sign is `(-1)^|S|` (a swap is odd, a 3-cycle even). A zero-slack edge cannot occur on either side.

We verify equality of the entire marked intersection count and the determinant term for S. For each S with no adjacent unit edges, group each modified event selected in S into its full triple region, whether or not its exceptional neighbor is also selected. All other selected usual events use their pair regions. No two such regions overlap: a modified left edge 2 can meet only edges 1 and 3, the former included in its region and the latter a forbidden adjacent unit pair. All others lie outside its triple. The reflected argument holds on the right. When w=5 the two triple regions share a column, but their modified edges 2 and 3 cannot both be selected, again by the unit-cut condition. When w>=6 the two triples are disjoint. Ordinary pair regions for remaining selected edges are disjoint by construction. This is why the case w=4 with both endpoints exceptional is excluded.

Fix the unselected columns, and distribute the labeled residual row content and each mark type's total across these disjoint regions. For every such distribution the event count factors exactly as a product of local counts: usual pair regions are counted by the swapped-degree allocations, and triple regions by the appropriate marginal or joint counts constructed in Section 3. They equal the marked-array counts of exactly the corresponding local permutation, leaving unused columns (including the extra column in a marginal triple) unchanged in degree. The local slack hypothesis holds for any such residual as noted in Section 2; exterior degree sums are unchanged by local permutation. Summing over all outside choices, row-content distributions and mark totals gives

    |intersection_(i in S) B_i| = C_mu(k(sigma_S)) W(k(sigma_S)).  (4.1)

There is no assertion of probabilistic independence of overlapping events; disjoint regions and conditioning are the entire factorization argument. If an S contains adjacent unit cuts then both its intersection and all corresponding determinant terms are absent.

Finally inclusion--exclusion for the complement of the union of all B_i, using (4.1) and the permutation-support correspondence, is precisely (2.1). Therefore Q is the cardinality of a finite survivor set and is nonnegative for every profile, proving the new assertions. Positive homogeneous parameter scaling and the usual fixed-content interpretation give the corresponding coefficients of the original affine parameters.

## 5. Boundaries and next obligations

The endpoint coupling avoids the restriction to disjoint adjacent transpositions in Agent36. Its two-step allocation ratios use saturation of the unit cut, not a small-height or finite-degree hypothesis. It provides exact all-M positivity for an unbounded region with slack greater than one, and reduces the unresolved content-wise frontier to blocks not covered by the theorem: in particular an interior slack >=2, or a width-four block with both endpoint slacks >=2. In that latter configuration a connected permutation `(3,1,4,2)` with D=(2,1,2) can contribute. A pair of independently coupled endpoint triple events is then insufficient; one must handle the joint four-column count. This is an explicit next proof obligation, not a negative coefficient or a claimed obstruction to the original conjecture.

The [diagnostic](../sims/endpoint_slack_agent44.py) independently computes exact local allocation counts and elementary mark products, checks the two capacity comparisons, and checks determinant coefficients of small eligible higher-width shapes. All finite tests are diagnostics for the analytic proof, not required assumptions. External priority and independent nonauthor review remain pending. The broad original is still open; no verified-count change.
