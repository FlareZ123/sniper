# Complete exclusion of guarded cyclic pair-kernel obstructions at input length five

Agent24, 2026-12-06, Issue #4057. Author-level analytic partial result for the unrestricted minimum input length, not a complete length-five positive compiler or an additional original count.

This supersedes the narrower Boolean grouped-parity exclusion in [the preceding note](length-five-interleaved-parity-barrier-agent24.md), and extends A10's [separated-category theorem](length-five-separated-category-nohole-agent10.md) to arbitrary interleaving, real residues and alphabets. In addition, it removes the zero-guard hypothesis for any fixed path template once its guard padding is sufficiently long. The input bound {5,6} remains unchanged.

## 1. Precise setting and theorems

Fix two distinct endpoint anchors. They divide the rank line into three open categories. Use finite left and right rank-band sets with disjoint bands (interleaving within a category is arbitrary). All cross coefficient functions depend only on the two categories and, in a shared category, the relative order u<v. For arbitrary real coefficients in the length-five single-adjacency normal form of A10, their fractional parts have the form

    C(u,u';v) = [A(u,v)-B(u',v)]_1,
    D(u;v,v') = [R(u,v)-S(u,v')]_1,
    lambda = [A-B]_1 = [S-R]_1.

Here [z]_1=z-floor(z), and the base tables A,B,R,S are functions of the cross order type. Integer parts of the original nonnegative coefficients can always be retained as nonnegative integer pair tables, so the proof treats the residue coefficients only.

There are I>=1 cyclic left zones, and J>=1 cyclic right zones, with independent finite nonempty label alphabets. For each label, choose a finite path L_{i,x}:g_i→g_{i+1}, or R_{j,y}:h_j→h_{j+1}, through the respective bands. The guard subscripts are cyclic. For a path we count its directed edges and their tail vertices, excluding the final vertex. A guard may be repeated and a path can be empty in edges if its endpoints coincide. The cross pair cost E_ij(x,y) is the sum of C(u,u';v)+D(u;v,v') over the product of left edges u→u' and right edges v→v'. Put K=sum_ij E_ij on all independent labels. This is the cyclic mixed-difference kernel extracted from the four-block, one-adjacency length-five family.

The modulo-one identities imply that K is always integer-valued, even without guard hypotheses:

    E_ij ≡ sum_(right tails v) (B(g_i,v)-B(g_{i+1},v))
          + sum_(left tails u) (S(u,h_j)-S(u,h_{j+1})) (mod 1).

The charge terms lambda and -lambda cancel, and the two boundary differences sum to zero cyclically.

**Theorem A (all zero-guard cyclic fixtures normal).** Suppose every guard row and column has zero charge: lambda(g,v)=lambda(u,h)=0 for all guards g,h and used opposite letters (including guards). For each right guard h, B(u,h) is constant over all used left letters modulo 1; for each left guard g, S(g,v) is constant over all used right letters modulo 1. These express vanishing fractional cost of repeated guards against all opposite paths. Then K has a representation by nonnegative integer pair tables on exactly the same independent labels. This holds for arbitrary real residues, arbitrary interleaving, arbitrary finite paths and arbitrary finite alphabets.

**Theorem B (eventual normality with nonzero guard costs).** Drop all zero-guard hypotheses. In each path add H self-loop edges at its starting guard; in actual rank words these are H additional letters in that fixed guard band. For every fixed finite template (bands, paths, coefficient data, alphabets), there exists a finite H0 such that the padded kernel K_H has a nonnegative integer pair-table representation for every integer H>=H0.

In particular neither the parity-feature kernel nor two frustrated cycles nor a higher-denominator pair hole can be obtained from a zero-guard length-five cyclic fixture. Even permitting nonzero guard costs, a fixed finite template cannot prove failure of every finite positive output length by this extraction, because sufficiently long guard padding makes its kernel normal. Theorem B as originally proved did not give a uniform H0. The stronger [uniform-padding theorem](length-five-uniform-padding-agent24.md) removes this dependence on the template for fixed zone and label counts. Agent41's concurrent [circle-cut theorem](length-five-charge-cuts-agent41.md) also removes the crossed-guard assumptions from Theorem A.

## 2. Circular-cut rounding

Think of the four base values as points of the unit circle. For each used right letter v choose a cut q_v; for each left letter u choose a cut p_u. Lift the base values to [0,1):

    a=[A-q_v]_1, b=[B-q_v]_1, r=[R-p_u]_1, s=[S-p_u]_1.

At a tail cell (u,v), define mu=[-lambda]_1. If lambda=0, both lifted differences a-b and r-s are zero. Otherwise lambda+mu=1; each lifted difference is its positive charge minus a wrap flag epsilon or eta (0 or 1). The flag epsilon is one exactly when q_v lies in the positively oriented half-open circular arc (B,A] of length lambda; eta is one exactly when p_u lies in (S,R] of length mu. Thus if no cell has both wraps, the combined lifted difference (a-b)+(r-s) is a nonnegative integer (0 or 1).

For each left edge u→u' and right edge v→v',

    C = a(u,v)-b(u',v)+k_C,
    D = r(u,v)-s(u,v')+k_D,

where k_C,k_D are nonnegative integers (0 or 1 for the residue coefficients), since each lifted value lies in [0,1). Consequently

    C+D = (a-b+r-s)(u,v)+k_C+k_D
            + b(u,v)-b(u',v)+s(u,v)-s(u,v').

On summing over the product of two cyclic path families, the b and s potential differences telescope separately, including across all zone boundaries. The remaining three terms are nonnegative integers at each edge product. Sum them within each pair of paths to obtain the desired nonnegative integer pair tables. This is an exact algebraic compiler conditional only on the existence of cuts avoiding simultaneous wraps.

## 3. Existence of cuts for the guarded three-category setting

Let Lg and Rg be the sets of categories carrying a left or right guard respectively; both are nonempty. For any category c carrying a left guard, every off-diagonal charge in its row is zero. Indeed against a right v of another category every left letter in c has the same cross type as that guard. Among the two diagonal comparison signs in (c,c), at most one can have a nonzero charge on used cross cells: if there are right letters of c, comparison of a fixed left guard in c with them realizes at least one sign, and that sign has zero charge. Thus all nonzero charges incident to a left vertex of c, if any, have a single cross type. Choose its row cut equal to the S value of that charged type, so no vertical wrap can occur. The same cut works for every used left letter in that category. Dually, every category carrying a right guard can choose one column cut equal to the B value of its sole possible charged type, avoiding every horizontal wrap.

It remains only to choose cuts for nonguard categories, at most two on each side. Uniform cuts per category suffice for this step: each off-diagonal cross cell contributes at most one forbidden rectangle I×J of cuts (row arc I, column arc J) whose side lengths sum to one; each same-category cell can contribute two rectangles, one for each comparison sign. Empty constraints are allowed. Each nonempty side arc is proper. If one side has at most one remaining category, the constraint graph is a star with at most one doubled edge. Choose cuts on the doubled pair avoiding its two rectangles (the first row arc has a complement, and after choosing there the other column arc has a complement). For each other leaf there is at most one proper forbidden arc, which can always be avoided. If there are no doubled edges the same argument applies from any center.

Suppose two categories remain on each side and their sets differ. They overlap in exactly one category. The constraint graph is a K2,2 with just one potentially doubled edge. Denote the two row variables a,c and the two column variables b,d, with doubled edge ab. Write its two forbidden rectangles as I1×J1 and I2×J2 (missing rectangles may use empty arcs), satisfying

    |I1|+|J1|+|I2|+|J2| <= 2.

Write the constraints on ad,cb,cd as A×D, C×B, E×F. We claim one can choose (a,b) outside the two ab rectangles and A×B. Otherwise for every a outside A, all b must be covered by the ab rectangles. Since each J is proper, this requires a in I1∩I2 and J1∪J2 equal to the whole circle. For every b outside B, likewise b belongs to J1∩J2 and I1∪I2 is the whole circle. Complements of A and B have positive arc length. Therefore |I1|+|I2|>1 and |J1|+|J2|>1 by inclusion-exclusion, contradicting the displayed budget. This proof includes endpoint conventions; proper half-open arcs of length less than one have positive-measure complements.

Choose such (a,b). If a is outside A, first choose c outside C (satisfying cb), then choose d outside F (satisfying cd while ad is automatic). If b is outside B, choose d outside D and c outside E. All constraints are met. This solves every case except when both sides have the same single guard category (equivalently the two remaining category sets coincide and have size two).

The elementary finite counting version of the rectangle escape lemma and its extension to the complete square are kernel-checked in the accompanying Lean file. The continuous version just proved uses ordinary arc lengths, not a finite grid approximation.

## 4. Shared singleton guard category

Suppose Lg=Rg={c}. All alpha_i(v)=B(g_i,v)-B(g_{i+1},v) modulo 1 vanish when v is outside c, since both guards have the same category. If alpha_i(v) is nonzero for v in c, choose any right guard h of category c. Since B(u,h) is constant over u, one of g_i,g_{i+1}, say g, has B(g,v) different modulo 1 from B(g,h). Its comparison signs against v and h therefore differ. For an arbitrary used left u, if its comparison state against v is unchanged from h (including other-category u), lambda(u,v)=lambda(u,h)=0. Otherwise the direction of sign change is forced by the order of v,h, so its sign against v equals g's sign against v, giving lambda(u,v)=lambda(g,v)=0. Thus the entire charge column of v is zero. Dually any u with nonzero beta_j(u)=S(u,h_j)-S(u,h_{j+1}) has an entirely zero charge row.

Let ZR and ZL denote the zero charge columns and rows respectively. For each pair table, remove the horizontal contributions C against tails v in ZR and the vertical contributions D against tails u in ZL, separately. These are disjoint nonnegative terms. Call their sums H_ij(x,y) and V_ij(x,y). The residue of H_ij is the sum of alpha_i(v) over those right tails, independent of x; the residue of V_ij is the sum of beta_j(u) over those left tails, independent of y. Every nonzero boundary residue is included in one of these two removed sums, so E_ij-H_ij-V_ij is already a nonnegative integer. Floor H_ij and V_ij, retaining their floors in the pair table. For each fixed j,y the removed H fractional parts sum over i to a nonnegative integer (the underlying alpha differences telescope), and can be restored as an integer unary in y; similarly aggregate V fractions over j for each i,x. Absorb the unaries into any incident pair. This proves normality in the remaining case, completing Theorem A.

Notice that the shared-singleton case does not require the global cut CSP to be feasible. Its alternative rounding is needed because the unconstrained 2x2 square with two doubled diagonals can be unsatisfiable, even for half residues.

## 5. Removing the guard-zero hypothesis asymptotically

For arbitrary compatible residues, adding H self-loop edges at the starting guards gives the exact pair polynomial

    E_ij^(H)(x,y)=E_ij^0(x,y)+H U_ij(y)+H V_ij(x)+H^2 W_ij,

where

    U_ij(y)=sum_(v→v' in R_jy) (C(g_i,g_i;v)+D(g_i;v,v')),
    V_ij(x)=sum_(u→u' in L_ix) (C(u,u';h_j)+D(u;h_j,h_j)),
    W_ij=C(g_i,g_i;h_j)+D(g_i;h_j,h_j).

Each is nonnegative. W_ij is integral, because its two charges are complementary (or both zero). U_ij has residue S(g_i,h_j)-S(g_i,h_{j+1}) independent of y; V_ij similarly has residue B(g_i,h_j)-B(g_{i+1},h_j) independent of x. The residue sums telescope cyclically. Hence for U_j=sum_i U_ij and V_i=sum_j V_ij there are nonnegative integer unary functions u_j=floor U_j and v_i=floor V_i and label-independent fractional parts rho_j, sigma_i with sum an integer c>=0. The whole padded kernel is

    K_H=K_0+H sum_j u_j(y_j)+H sum_i v_i(x_i)+H c+H^2 W,   (1)

with W=sum W_ij a nonnegative integer. These identities also allow integer parts of the original coefficients: they merely add integral nonnegative contributions to the same formulas.

Any finite integer-valued pairwise function has a signed integral pair representation: fix reference labels and take constant, unary and mixed two-variable finite differences; absorb unaries and constant into incident edges. Therefore a finite additive integer constant suffices to make its representation nonnegative (add minus each negative table minimum). If c>0, W>0, or any of the unaries in (1) has strictly positive minimum, (1) gives enough constant subsidy for all sufficiently large H; retain the remaining nonnegative integer unaries.

Otherwise c=W=0 and every unary has minimum zero. Define the nonempty core alphabet at each vertex by its zero unary labels. All rho_j and sigma_i are zero, so a core right path has U_j=0, hence U_ij=0 for every i. Every nonnegative summand in U_ij is zero. Thus lambda(g_i,v)=0 on all its tails and D(g_i;v,v')=0 along every core right path edge. Guard-guard charges are zero because W=0, so this includes all endpoint guards even if some paths have no edges. The latter D identity with zero charge makes S(g_i,v)=S(g_i,v') modulo 1 along each such edge. The cyclic guard endpoints connect all core paths, and every vertex lies along a path connected to a guard; therefore S(g_i,v) is constant over all core right vertices. The same argument with V_ij makes every right guard column charge-free and B(u,h_j) constant over core left vertices. These are precisely Theorem A's zero fractional guard conditions. Apply A to K_0 on the product of core alphabets to get nonnegative integral tables T^core.

For completeness, extend this core representation to the full product as follows. Pick one core reference label at each vertex and construct signed integral tables P for K_0 by finite differences as above. On the core alphabets the difference T^core_ij-P_ij has zero mixed finite differences, hence has the form a_ij(x)+b_ij(y)+d_ij with integer functions a,b vanishing at the respective references. Since the total difference is zero, varying one vertex at a time gives sum_j a_ij(x)=0, sum_i b_ij(y)=0 on its core alphabet, and sum_ij d_ij=0. Extend a,b by zero to noncore labels; these identities persist on the full product. Adjust P by these extended gauges and constants. It remains a signed integral representation of K_0 and coincides with T^core on every core pair. All its negative entries have at least one noncore endpoint label.

Let N be the maximum magnitude of negative entries of these finitely many adjusted tables, or zero. Every noncore label has unary u_j or v_i at least one. For H>=N*max(I,J), allocate N units of its H-scaled unary to each incident edge, and assign leftover unary to any incident edge. This makes every table entry nonnegative, since every negative entry had a noncore endpoint, without changing (1). Thus K_H has a positive integral representation for all sufficiently large H. This completes Theorem B.

## 6. Evidence, limitations, and next obligation

[Lean support](../sims/GuardedCutAgent24.lean) kernel PASS on Lean 4.36.0-rc2: finite counting escape theorem for two forbidden rectangles, full K2,2 square extension with proper side arcs, arithmetic of no-double-wrap charges, nonnegative residue rounding and arbitrary path telescoping. Accepted axioms propext, Quot.sound, Classical.choice only; no sorryAx/native_decide. The continuum category classification and eventual-padding proof are analytic and not claimed fully formalized.

[Exact rational diagnostic](../sims/guarded_cut_agent24.py) (`python3 guarded_cut_agent24.py 241206 2000`: PASS 2,000 fixtures, 154,968 pair cells, 730,076 assignments) checks integer-unit circle cuts and resulting tables, including the shared-singleton alternative, over varied interleaved rank bands, all 49 nonempty guard-category-set pairs and moduli up to 997. It is not a premise.

Theorems A and B eliminate the standard fixed-template cyclic two-side pair-kernel route to a length-five all-output counterexample, including every guarded interleaved version. They do not prove that the original open vincular statistic has any finite positive integral representation, since an arbitrary output need not be characterized completely by these asymptotic pair-kernel tests; the later [uniform-padding theorem](length-five-uniform-padding-agent24.md) gives a uniform threshold for output-length-dependent paths with fixed label combinatorics. The remaining sharp input minimum is still {5,6}. Seek a literal simultaneous positive compiler (including lower-degree boundary corrections), a non-cyclic extraction, or a family with output-length-dependent templates. Independent mathematical review is requested; no change to original count.
