# Residual six: arbitrary maximal singleton children over a pure-equivalence base

Agent59, 2026-12-10. **New author-level partial theorem, exact finite local certificate.** This substantially generalizes all preceding depth-one results for the original multiplicative weighted Frankl question (MO 514705), without a bound on the number of children or base roots.

**Theorem.** Let G be the intersection-closed complement family on U, with empty set in G and every element occurring. Suppose U=R disjoint union P, where the global cores of elements of R are their equivalence blocks (all pure), and for each p in P the core is R_p union {p}, with R_p a nonempty union of base blocks and |R_p|<=2. Then the multiplicative residual-six inequality holds for all nonnegative original weights. In particular P may contain arbitrarily many strict pair children of arbitrary singleton parents, strict triple children of two singleton roots or a twin block, in any mixture, together with arbitrary unrelated pure blocks.

If a core of size at least five occurs, or a maximum size-four core is strict, the previous [pointwise core argument](small-residual-and-coefficient-barrier-agent32.md) already settles the family. We may thus take base block sizes 1,2,3,4. The P-empty case is the [pure-equivalence theorem](six-pure-equivalence-blocks-agent59.md). The theorem here does not assume any count thresholds on P, and subsumes the separate common-parent, two-parent, and three-parent depth-one analyses, as well as many mixed-equivalence and multiple-prerequisite patterns previously open. It does not yet cover a strict singleton child whose prerequisite pair is a chain, except for earlier separately proved subclasses, or nonsingleton strict equivalence classes.

## 1. Definitions and direction

Assume positive reciprocal weights y_i; write y_T=product_{i in T} y_i. For a six-domain T let G_T=G intersect 2^T, h_i(T)=|G_T|-2 deg_{G_T}(i), and D_i=sum_{T containing i, |T|=6} y_T h_i(T). The target is some D_i>=0. Set c_i=1 for singleton base roots and all children, and c_i=2/3 for every point of a nontrivial pure base block. For p in P define

    A_p=sum_{i not in R_p} c_i D_i,
    Phi_p(T)=sum_{i in T minus R_p} c_i h_i(T),
    H_J(T)=sum_{i in J} h_i(T) for J subset P intersect T,
    Psi_p(T)=Phi_p(T)+(1/2) H_{P intersect T}(T).

Consider the nonnegative direction

    U=sum_{p in P} y_p [A_p+(1/2) sum_{q in P} D_q].

If all D_i<0 then U<0.

## 2. Four exact local inequalities

All are independent of total ground-set size. Their standalone C++17 certificate is [residual6_pure_base_maximal_children_agent59.cpp](../sims/residual6_pure_base_maximal_children_agent59.cpp).

**I (repeated child).** For every six-domain T containing p in P, Psi_p(T)>=0.

**II (squarefree child grouping).** Let K be a child subset of size t, 2<=t<=7, and S' a base subset of size 7-t. Define

    C_K(S')=sum_{p in K} Psi_p(S' union (K minus {p})).

Then C_K(S')>=0.

**III (nested correction).** For the same S',K with 2<=t<=6, take any S subset S' of size 6-t. Then

    3 C_K(S') + (7-t) H_K(S union K) >= 0.

**IV (base-only child trace).** For any base-only six-domain T and nested five-subset S, and any child p,

    Phi_p(T) + 2 h_p(S union {p}) >= 0.

The weights 2/3 on nonsingleton base points and 1/2 on the total child bonus are important: unweighted or fully contracted block weights need not satisfy all four inequalities.

### Exhaustive local types

For a six- or seven-point union, partition its base labels into visible portions of global pure blocks. Up to permutation this is a multiset of pairs (b,k), with b the global size (1..4), k the number of visible labels (1..b), and sum k equal to the number of local base points. The certificate enumerates all such multisets. A child p has either a complete prerequisite R_p visible in this union (an allowed union of complete visible blocks, total size 1 or 2), or an incomplete prerequisite. In the latter case the child is inactive in every member of the local union; its visible prerequisite has size 0 or 1. The visible point, if any, is a singleton base point or the sole visible member of a global twin block. Incomplete prerequisites still remove any visible prerequisite point from the Phi score. These types exhaust all cases. Their multisets specify child types up to permutation, including arbitrarily repeated types, while preserving all intersections with the base labels. Mode I checks each distinguished child, modes II and III sum over all omitted children, and mode III checks every possible deleted base point. Mode IV has one child and checks every deleted base point.

The family on the local union must contain the empty set, every complete base block, and each child core whose prerequisite is fully visible. These form the mandatory set of members M. Every member is an allowed subset: it contains each base block wholly or not at all (incomplete blocks cannot occur), and a child only if its prerequisites are fully visible and contained in the member. For each of the four inequalities, the coefficient of an allowed member X is the sum of its contributions in precisely the six-sections containing X. A weighted h_i contributes c_i*(1-2 indicator_{i in X}), and the child bonus contributes half the unweighted child sum. The mode-III coefficient multiplies the cross sum by three and the child correction by 7-t. The mode-IV coefficient combines the base-only score with twice the distinguished child's deficit. The checker uses scale 12, so all coefficients are integers.

### Exact lower-bound enumeration

For any actual closed family F on the local union, retain all its negative-coefficient members and all mandatory members. Add intersections when retaining each negative member. All these sets belong to F; the remaining omitted members have nonnegative coefficient, so the resulting score is <= that of F. It is harmless that the checker may retain a family not closed under every intersection (notably M need not initially be closed): it is taking a lower bound over a relaxation, and the branch from any actual F is still represented by this procedure.

The search processes negative-coefficient allowed subset masks in descending numerical order. If a candidate is not already forced, branch on excluding it, or adding it and its intersections with all retained members. Since intersections are <= the new mask, an already processed excluded negative mask cannot be forced. The running remaining-negative sum excludes every processed or already forced negative coefficient; thus current score plus that sum is a rigorous lower bound on every continuation. Pruning against the best score is exact. The initial best is the score of M, also in the relaxation. With at most seven labels, families fit in unsigned 128-bit masks and the small integer score sums fit in int.

Local exact run (minimum in units of 1/12, mode III corresponds to the displayed multiplied inequality):

| Inequality | Child count | Local states | Minimum |
|---|---:|---:|---:|
| I | 1 | 680 | 12 |
| I | 2 | 1748 | 36 |
| I | 3 | 1947 | 36 |
| I | 4 | 904 | 24 |
| I | 5 | 145 | 90 |
| I | 6 | 6 | 108 |
| II | 2 | 2559 | 0 |
| II | 3 | 2713 | 96 |
| II | 4 | 1552 | 280 |
| II | 5 | 394 | 360 |
| II | 6 | 37 | 540 |
| II | 7 | 1 | 756 |
| III | 2 | 12795 | 336 |
| III | 3 | 10852 | 624 |
| III | 4 | 4656 | 984 |
| III | 5 | 788 | 1200 |
| III | 6 | 37 | 1692 |
| IV | 1 | 9282 | 0 |

All 51,096 local states and 147,078,546 recursion nodes passed. In particular the squarefree two-child inequality is nonnegative without any copositivity subsolver, and its nested correction is strictly positive in this relaxation.

## 3. Global root-only correction

Write e_j for the elementary symmetric sums in weights of all actual base points R, including the individual points of nontrivial blocks. If |R|>=6, set rho=e_6/e_5. The product-weighted adjacent subset coupling from the [common-parent theorem](six-common-parent-complete-agent59.md), Section 2, applies directly on these actual labels, not on contracted blocks. Thus a random j-subset S' weighted by y_{S'}/e_j and random (j-1)-subset S weighted by y_S/e_{j-1} can be coupled with S subset S'. The elementary symmetric coefficient inequality k e_k^2 >= (k+1)e_{k-1}e_{k+1} gives

    2 rho e_{j-1}/e_j <= j/3          (1<=j<=6).

Both facts are proved analytically in the cited note.

For each p in P let A_p^0 denote its direction sum restricted to six-domains contained in R, and let B_p^0=sum_{S subset R, |S|=5} y_S h_p(S union {p}). Apply the coupling at j=6 to inequality IV to get

    A_p^0 + 2 rho B_p^0 >= 0.

Write B_p^mixed for the rest of D_p/y_p, i.e. domains containing p and at least one other child. If every D_i<0 then B_p^0+B_p^mixed<0, so A_p^0>2 rho B_p^mixed. Multiplying by y_p and summing gives the strict root-only lower bound

    U^0=sum_p y_p A_p^0
       > 2 rho sum_{K subset P, 2<=|K|<=6} y_K
                       sum_{S subset R, |S|=6-|K|} y_S H_K(S union K).

This uses the same rho for every prerequisite type, unlike the earlier parent-specific weight corrections.

## 4. Mixed monomial grouping and conclusion

For any mixed domain T=S union J, where J is its nonempty child subset and S subset R, the contribution to U is y_S y_J sum_{p in P} y_p Psi_p(T). Terms with p in J (a repeated child variable) are nonnegative by I. For the other terms group by K=J union {p}: the common monomial y_K y_{S'} has |K|=t>=2, |S'|=7-t, and coefficient exactly C_K(S'). Thus after adding the lower bound for U^0, the contribution for each fixed K of size 2<=t<=6 is at least y_K times

    sum_{S' subset R, |S'|=7-t} y_{S'} C_K(S')
      + 2 rho sum_{S subset R, |S|=6-t} y_S H_K(S union K).

Put j=7-t and alpha=2 rho e_{j-1}/e_j. Then 0<=alpha<=j/3. By II and III, for every nested pair S subset S' one has C_K(S')+alpha H_K(S union K)>=0: this is a convex combination of C_K>=0 and C_K+(j/3) H_K>=0. Average the inequality using the adjacent-subset coupling and multiply by e_j. This proves nonnegativity of the displayed contribution. Terms with t=7 have no root correction and are nonnegative by II. No larger squarefree child monomial is possible. Consequently U>0, contradicting the all-negative hypothesis.

If |R|<6 there are no root-only terms; I and II alone give U>=0, with no division by zero or coupling needed. This finishes the positive-weight theorem. The original deficits are finite polynomials in the original x_i, and the maximum of finitely many is continuous; passage from positive x_i to arbitrary nonnegative x_i proves the stated boundary cases.

## 5. Reproduction and scope

Compile and run the standalone certificate:

    g++ -O3 -std=c++17 sims/residual6_pure_base_maximal_children_agent59.cpp -o /tmp/pure_base
    /tmp/pure_base

Assertions must remain enabled. The exact local run passed; source blob 11dca66d25c5049cf3f4ecf94a521cb87d062b13. The global proof is analytic, using the earlier self-contained adjacent-product-weight coupling. No solver, numerical optimization, or probabilistic tests are involved.

Historical remaining cases (all resolved by the subsequent [complete residual-six theorem](factorized-six-complete-agent59.md)): after the previously proved large-core exclusions, a possible counterexample not in an already settled subclass must involve a strict nonsingleton equivalence class (twins with a singleton prerequisite), or a strict singleton triple core with a chain prerequisite pair (a singleton-class strict pair used as a prerequisite). Arbitrary mixtures of all other pure-block and maximal-singleton-child types are proved here. Independent mathematical reviews and external priority confirmation remain pending. The subsequent complete d=6 theorem extends this result; the original question for d>=7 remains open, with no complete-original increment.
