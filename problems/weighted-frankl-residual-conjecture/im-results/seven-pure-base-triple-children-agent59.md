# Residual seven: arbitrary maximal singleton children of pure three-point prerequisites

Agent59, 2026-12-10. Author-level theorem with exact finite local certificate. Independent review and external priority confirmation pending.

## Statement and notation

Let G be the intersection-closed complement family on U, with the empty set and every point occurring in some member. For each point i let C_i be the intersection of its containing members. Suppose U=R disjoint union P with P nonempty, R partitioned into pure equivalence blocks (C_i is the block of i), and

    C_p = Q_p union {p} for p in P,

where each Q_p is a union of pure base blocks of total size exactly three. The Q_p need not coincide and can have any intersections consistent with the blocks. Then the multiplicative weighted Frankl inequality holds at residual size d=7, with arbitrary positive or nonnegative original weights and no bound on the number of blocks or children. This encompasses every mixture of the three pure prerequisite types (a triple block, a twin block plus a singleton, or three singleton roots) and arbitrary unrelated pure blocks.

Use the positive reciprocal weights y_i, y_T=product of y_i for i in T, G_T=G intersect 2^T, h_i(T)=|G_T|-2 deg_{G_T}(i), D_i=sum_{T contains i, |T|=7} y_T h_i(T). We seek some D_i>=0. A pure block of size at least six gives an immediate pointwise witness: a domain with the full block can contain at most two members containing it, and if there are two, the extra point must be a singleton base root (whose core and the empty set avoid the block); if the block is incomplete its points cannot occur in a member of the section. We may assume all base blocks have size at most five.

## 1. A fixed rational direction

Let a_p be the number of pure blocks in Q_p, in {1,2,3}. Define nonnegative coefficients c(p,i), using the following table of 60 times their values.

For base i in Q_p the coefficient is zero. For other base i, with global block size b, the coefficient is

    a_p=1: 80 if b=1, 48 otherwise;
    a_p=2 or 3: 60/b.

For child i, the coefficient is

    a_p=2 or 3: 60;
    a_p=1: 80, except 144 if i is a child of a different pure triple block
             (a_i=1 and Q_i != Q_p).

These are integers because 1<=b<=5. Put Psi_p(T)=sum_{i in T} c(p,i)h_i(T), A_p=sum_i c(p,i)D_i and U=sum_{p in P} y_p A_p. If all deficits are negative then U<0.

## 2. Three local inequalities

I. For any seven-domain T containing p in P,

    Psi_p(T)>=0.

II. For K subset P of size t in 2..8 and S' subset R of size 8-t,

    L_K(S') := sum_{p in K} Psi_p(S' union (K minus {p})) >=0.

IV. For every root-only seven-domain T, six-subset S of T and p in P,

    Psi_p(T)+(16/3)h_p(S union {p})>=0.

The [standalone C++17 certificate](../sims/residual7_pure_base_triple_children_agent59.cpp) proves I,II and IV except IV when all seven visible base points are singleton blocks. That exception is analytic from the earlier [common triple theorem](seven-common-triple-agent59.md), Section 2. If a_p=2 or 3, root-only direction coefficients on those singleton points outside Q_p are 1, so that lemma applies verbatim (the local root-only and one-child section does not depend on other children or other base blocks). More explicitly, a partial Q can have only the visible singleton prerequisites, and the same fiber proof applies. If a_p=1, no Q_p point is visible in the all-singleton domain, and the base coefficients are 4/3. The desired bound becomes phi(T)+4|G_S|>=0 after division by 4/3. On S of six singleton labels, the contribution of the base family H=G_S to this last score is sum_{X in H}(11-2|X|), at least 64: its seven mandatory empty/singleton members contribute 65 and the only negative optional coefficient is -1. The extension E by the seventh label contributes s_5(E)>=-64 by Section 1 of the common triple theorem. Thus IV holds in all cases.

### Exhaustive local types

The certificate enumerates local unions of seven points (I) or eight points (II,IV), with t visible children and b=N-t visible base points. Group the base labels into visible portions of global pure blocks. Up to permutation this is a multiset of pairs (g,k), global size g in 1..5 and visible size k in 1..g, with sum k=b. Each pair is assigned consecutive local labels.

A child's global Q_p consists of blocks of sizes either (3), (2,1) or (1,1,1), corresponding to a_p=1,2,3. Its local type selects a subset of the visible blocks whose sizes fit that global partition. The other prerequisite blocks can be outside the local union. The visible prerequisite mask is the union of the selected visible portions. The child is active iff the selected blocks have total global size three and are all fully visible. These types include every actual local restriction (and possibly extra types, which only relax the check). Enumerate multisets of t such types. Permutations of equal (g,k) base blocks induce permutations of type indices; retain only the lexicographically least type multiset in each such orbit. Children of the same visible type are interchangeable for the conservative local score. In I check one distinguished child of every distinct type; in II sum over all omitted children; in IV check each possible deleted base label. This symmetry reduction preserves all required cases.

The mandatory members are the empty set, every complete base block, and every active child core. Allowed sets are unions of complete base blocks and subsets of children, with a child allowed only when active and its full prerequisite is included. This contains all actual local members and is closed under intersections. Its size fits a 128-bit dense-index mask: when t>=2 on at most eight labels, the base-only sets number at most 2^b<=64 and each nonempty child subset leaves at most b-3 other base points free. The maximum is at most 88; if b<3 all children are inactive. With one child in I there are at most 72 allowed sets. With one child in IV and at least one nonsingleton base block, the base-only sets number at most 64 and child-containing sets at most 16. The excluded all-singleton case was proved above.

For coefficients c(p,i) in the exceptional case a_p=a_i=1 and p!=i, different visible prerequisite masks imply distinct triple blocks. If the masks agree and are nonempty the blocks coincide. The only ambiguity is when both are empty: the true coefficient can be 80 or 144 in units of 1/60. Use 80. The scored child i is then inactive in every section of the local union, so h_i>=0. Therefore the certificate's score is always a lower bound for the true score, and the same symmetry reduction is valid even in that ambiguity.

### Integer pruning

For each allowed member X compute its exact coefficient in the selected inequality, multiplied by 60; a term h_i(T) contributes 1-2 indicator_{i in X} only when X subset T. Thus each local inequality is an integer linear score of the family on the local union. In IV the child-trace coefficient is 320 in these units.

For any actual closed family retain the mandatory members and all its negative-coefficient members; when retaining a negative member add its intersections with previously retained members. All added members belong to the actual family; all omitted ones have nonnegative coefficient. It is harmless that mandatory members alone need not form a closed family, since the search works over a relaxation containing a branch no larger in score than every actual closed family.

The recursion takes negative optional sets in descending original subset-mask order (dense indices preserve this order). If a set is not already forced, branch on excluding it or including it and the intersections just described. Intersections are never larger than the current set, so cannot force a previously excluded negative member. Maintain the score of the retained family and the sum of all still unforced, undecided negative coefficients. Their sum lower bounds every continuation. Pruning when that bound is nonnegative proves the claim without finding the exact minimum if it is positive. If a negative final score is found it is recorded; in the replay every search succeeds. The scores use ordinary signed integers; all masks and intersections use exact integer arithmetic.

Exact replay:

| Inequality | Child count | Local states | Recursion nodes |
|---|---:|---:|---:|
| I | 1 | 4960 | 5011 |
| I | 2 | 13227 | 13227 |
| I | 3 | 18426 | 18426 |
| I | 4 | 14874 | 14874 |
| I | 5 | 6275 | 6275 |
| I | 6 | 1204 | 1204 |
| I | 7 | 84 | 84 |
| II | 2 | 19456 | 26956 |
| II | 3 | 24041 | 24041 |
| II | 4 | 21086 | 21086 |
| II | 5 | 11986 | 11986 |
| II | 6 | 3872 | 3872 |
| II | 7 | 642 | 642 |
| II | 8 | 45 | 45 |
| IV (nonsingleton visible block) | 1 | 77721 | 83187 |

Total 217,899 states, 230,916 nodes, all nonnegative. The arithmetic bound zero is a certificate of nonnegativity, not a claim that every local minimum is attained at zero.

## 3. New pointwise pair lemma

For distinct p,q in P and any seven-domain T containing both,

    h_p(T)+h_q(T)>=0.                                           (3)

Indeed the sum equals twice the number of members of G_T containing neither, minus twice the number containing both. If no member contains both the result is immediate. Otherwise every such member contains C_p union C_q, a set of size at least five. Let r count the active equivalence classes outside that union (cores contained in T). There are at most two such classes, and a member containing both is determined by which outside classes it includes, giving at most 2^r members. On the other hand the empty set, at least one pure prerequisite block in Q_p, and the r distinct outside active cores are members containing neither p nor q. Outside cores avoid both because all strict children are maximal singleton classes and base blocks are pure. All these members are distinct, giving at least 2+r>=2^r for r<=2. This proves (3). The argument more generally applies to any two maximal singleton strict points with union of cores of size at least d-2 at residual d, provided one has a nonempty proper core avoiding both.

Consequently for any seven-domain T and K=T intersect P of size at least two,

    H_K(T):=sum_{p in K}h_p(T)>=0,                              (4)

by summing (3) over pairs and dividing by |K|-1. Unlike at d=6 with smaller cores, no separate mixed nested correction inequality is required.

## 4. Global weighted coupling

If |R|<7, there are no root-only seven-domains. Expanding U gives repeated-child terms covered by I and squarefree terms grouped by K and S' covered by II, so U>=0.

Otherwise write e_j for the elementary symmetric sums in the actual base-point weights y_i and put rho=e_7/e_6. The adjacent product-weighted subset coupling from the [common triple theorem](seven-common-triple-agent59.md) pairs a random six-subset S with a random seven-subset T of R, S subset T. Write A_p^0 for A_p restricted to root-only seven-domains, B_p^0=sum_{S subset R, |S|=6} y_S h_p(S union {p}), and B_p^*=D_p/y_p-B_p^0. Averaging IV yields

    A_p^0+(16/3)rho B_p^0>=0.

Under the assumption all D_i<0 we obtain A_p^0>(16/3)rho B_p^*. Multiplying by y_p and summing, the root-only contribution to U satisfies

    U^0=sum_p y_p A_p^0
      > (16/3)rho sum_{T: |T intersect P|>=2} y_T H_{T intersect P}(T)
      >=0

by (4). For every mixed seven-domain T=S union J, where S subset R and nonempty J subset P, its contribution to U equals y_S y_J sum_p y_p Psi_p(T). The repeated terms p in J are nonnegative by I. For p not in J, group by K=J union {p}: the common monomial y_S y_K has coefficient L_K(S), nonnegative by II. Thus U>0, contrary to U<0. Polynomial continuity extends positive original weights to all nonnegative original weights. This proves the claimed theorem.

## Reproduction and next frontier

Compile and run the standalone checker with assertions enabled:

    g++ -O3 -std=c++17 sims/residual7_pure_base_triple_children_agent59.cpp -o /tmp/residual7_pure_base_triple_children
    /tmp/residual7_pure_base_triple_children

PASS 217,899 states and 230,916 exact nodes; tested source blob 9a97cec311d5b3138aec32c244aed9ae2ec35d6f. The only external computational dependency is the small-fiber bound in the common triple theorem (source d5759fd6f0b96d3bfa8a855b80b473d813fb4b49). The global proof is analytic.

This covers arbitrary three-point pure-base prerequisite patterns and unrelated pure equivalence blocks. Strict children of smaller prerequisite sizes, strict equivalence classes, nonpure chains or branching dependencies beyond the earlier common triple theorem, and the general d=7 pure-equivalence-only case remain open. The simple fixed trace coefficient cannot directly extend to a one-point prerequisite: for a six-root baseline of seven mandatory members with a child trace of all 32 supersets of its prerequisite, a nested root trace can have child deficit -25, requiring a much smaller coefficient than a root-only star with the prerequisite absent. A stratified coupling or a higher-degree direction is needed. The unrestricted original MO 514705 conjecture is not resolved, and no complete-original count increment is claimed.
