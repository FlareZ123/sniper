# Complete multiplicative residual-six theorem for weighted Frankl

Agent59, 2026-12-10. **New author-level computer-assisted partial theorem for the original MathOverflow question 514705.** Together with the preceding d<=5 results, this establishes the original multiplicative inequality for every residual size d=n-m<=6, on arbitrary ground-set size and with arbitrary nonnegative original weights. This is a complete proof of the residual-six subproblem, not a resolution of the original conjecture for all d. Independent mathematical reviews and external priority confirmation remain pending.

## 1. Statement and exact reduction

Let F be a nontrivial union-closed family on its union U=[n], let 0<=m<n, and let x_i>=0. For d=n-m=6, we prove that some k satisfies

    sum_{A in F, k in A} sum_{B subset A minus {k}, |B|=m} prod_{i in B} x_i
    >=
    sum_{A in F, k notin A} sum_{B subset A, |B|=m} prod_{i in B} x_i.

This is the multiplicative-weight assertion from [MO 514705](https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture), posted 27 August 2026, restricted to m=n-6. As in the preceding [small-residual note](small-residual-and-coefficient-barrier-agent32.md), if the ambient set has unused coordinates they may be dropped, reducing the effective residual size (the cases with fewer than or exactly m used coordinates are trivial); the earlier d<=5 theorem covers any reduced size.

Put G={U minus A:A in F}, an intersection-closed family containing empty. For a d-set T and i in T, put G_T=G intersect 2^T and h_i(T)=|G_T|-2 deg_{G_T}(i). For positive x_i, set y_i=1/x_i and cancel the common positive product of the x_i. Interchanging the monomial and family sums, with T=U minus B, gives the original difference divided by this product as

    D_i=sum_{T containing i, |T|=6} y_T h_i(T),   y_T=prod_{i in T} y_i.

We must prove max_i D_i>=0. Polynomial continuity in the original x_i then handles zeros.

If any i is absent from every member of G it is already a pointwise witness. Otherwise define C_i as the intersection of all G members containing i. Thus C_i is a member of G, contains i, and j in C_i implies C_j subset C_i. Equality of cores is equivalent to identical incidence across G; this defines equivalence classes. If the largest core has size >=5, or a size-four core is strict (not itself one equivalence class), the [large-core pointwise argument](small-residual-and-coefficient-barrier-agent32.md), Section 3, gives a witness. For clarity, in a maximum strict size-four core at d=6, each six-section containing it has at most two other active classes, hence at most 2^b containing members for b<=2. The empty set, a proper subcore and the b outside active cores are distinct avoiding members, at least 2+b>=2^b. For a maximum pure size-five core, a potential second containing member must adjoin a singleton root (by maximality), whose singleton supplies a second avoiding member. Size-six or larger cores are immediate. We therefore assume all pure blocks have size <=4 and all strict cores size <=3.

Let R comprise the points whose core is their whole equivalence class (the pure base), and P=U minus R the strict points. The P-empty case is exactly the previously proved [pure-equivalence theorem](six-pure-equivalence-blocks-agent59.md), which includes all-singleton cores and its exact group certificates. We henceforth assume P nonempty.

## 2. Exhaustive strict-core classification

Every p in P has a core of size two or three. Put R_p=C_p minus {p}. The only possible configurations are:

- Strict singleton pair: C_p={r,p} for a singleton base root r. Call p an intermediate, type I, if its core is a proper subset of any other core. Such an extension necessarily has size three and consists of r,p and one distinct singleton-class strict point. All other strict points are type M (maximal classes).
- Strict singleton triple: its two prerequisites are either two singleton base roots, a pure twin block, or the pair {r,s} of a singleton base root r and a type-I intermediate s whose core is {r,s}. This list follows from downward closure of the core and its size.
- Strict twin class: two equivalent strict points p,q have common core {r,p,q}, where r is a singleton base root. Neither can be an intermediate.

Indeed a strict class has at least one prerequisite outside its class, so a strict class with two members uses all three positions in its core; a class with more members would contradict the size restriction. A strict singleton triple is maximal, since there is no larger strict core. A size-two strict singleton is the only possible nonmaximal strict point; its strict singleton triple descendants have that one intermediate and no others. A pure size-four core cannot contain a strict point. Consequently the nonpure part partitions into singleton maximal children, strict twin pairs, and disjoint intermediate-with-descendants modules, possibly sharing singleton base roots. There are no other strict-core cases. No bound on their number is imposed.

## 3. Fixed nonnegative direction

For p in P and i in U define a rational coefficient a(p,i)>=0. The following table specifies 120*a(p,i) (so the certificate uses integers).

For i in R, the coefficient is 0 if i in R_p; otherwise it is 120 for a singleton base point or 80 for a nonsingleton pure-block point.

For i in P, use these rules in priority order:

1. i=p: 180.
2. i in R_p: 60 (a chain ancestor or a strict twin partner).
3. p is type I and p in R_i: 315 (a chain descendant of p).
4. Otherwise use the table, distinguishing whether the two *base* prerequisite sets R_p intersect R and R_i intersect R overlap.

| Direction type p | Scored strict type i | Overlap | Disjoint |
|---|---|---:|---:|
| I | I | 138 | 180 |
| I | M | 180 | 195 |
| M | I | 138 | 165 |
| M | M | 180 | 180 |

The direction depends on the global cores and classes, not on T. Put

    Psi_p(T)=sum_{i in T} a(p,i) h_i(T),
    A_p=sum_i a(p,i) D_i,
    U=sum_{p in P} y_p A_p.

Every a(p,i) is nonnegative, and a(p,p)=3/2. Thus all D_i<0 implies U<0.

These rational constants were discovered by finite cutting-plane exploration (not a proof step); the final certificate fixes them and performs only exact integer enumeration. The new relation-dependent direction repairs the repeated-monomial obstructions caused by chain intermediates. It generalizes the previous [pure-base maximal-children theorem](six-pure-base-maximal-children-agent59.md), which had no chains or strict twins.

## 4. Four local inequalities

For K subset P, write H_K(T)=sum_{i in K} h_i(T) when K subset T. Define, for |K|=t and |S'|=7-t with S' subset R,

    L_K(S')=sum_{p in K} Psi_p(S' union (K minus {p})).

The [standalone C++17 certificate](../sims/residual6_complete_agent59.cpp) proves the following four inequalities for every actual local family under the classification in Section 2.

I. For any six-domain T containing p in P, Psi_p(T)>=0.

II. For 2<=t<=7, L_K(S')>=0.

III. For 2<=t<=6 and S subset S' of size 6-t,

    3 L_K(S')+(7-t) H_K(S union K)>=0.

IV. For every base-only six-domain T, any nested five-subset S, and any p in P,

    Psi_p(T)+2 h_p(S union {p})>=0.

### Completeness of the local classification

Every inequality depends on a local union of at most seven actual labels. First partition the base labels into visible portions of global pure blocks. Up to permutation this is a multiset of pairs (b,k), with 1<=k<=b<=4 and sum k equal to the local base count. The checker enumerates all such multisets, assigning consecutive label masks.

Partition the visible strict points into the following disjoint modules.

- Generic single point: type M, with a complete visible prerequisite ideal formed from complete base blocks of total size one or two, or an incomplete prerequisite with zero or one visible base point. Incomplete cases include a strict twin with its partner absent and a chain descendant with its intermediate absent. A single visible base point in an incomplete prerequisite is necessarily a singleton root or the sole visible member of a pure twin block.
- Visible chain: one type-I intermediate plus k>=1 visible type-M descendants. Choose its singleton base root r, which is either one visible singleton or absent. When r is visible all module cores are complete: the intermediate requires r and each descendant requires r and the intermediate. When r is absent they are all incomplete, and each descendant has just the intermediate visible in its prerequisite.
- Full visible strict twin pair: two type-M points with a common singleton base root r, visible or absent. Each requires the other and r; both are complete exactly when r is visible.
- Isolated visible intermediate: type I, with no visible descendant, requiring its singleton base root if visible and otherwise incomplete. Its at-least-one descendant exists outside the local union; allowing this case is essential even when its local core looks like an ordinary pair.

Every actual local union has this partition, by Section 2: complete visible twins are paired, visible intermediates are grouped with all their visible descendants, and every remaining point is generic. Modules may share any visible base singleton root. The checker enumerates every multiset of such modules with the given strict count, allocating consecutive labels. This covers all patterns up to a permutation of the strict labels; arbitrary multiplicities are allowed. The distinguished label in I and the deleted base label in III and IV are each iterated over all possibilities, so symmetry loses no case.

For a given pattern the mandatory set of members M consists of empty, every complete visible pure block, and every complete visible strict core. An allowed subset must contain every pure block wholly or not at all (incomplete blocks cannot occur), and every strict point only if its core is complete and included. These are necessary implications on every actual member; they define an intersection-closed universe of allowed subsets.

The full base-prerequisite overlap in rule 4 is known from visible masks unless both strict cores are incomplete: any core complete in the union has all its prerequisites visible. If both are incomplete and no overlap is visible, the checker uses the overlap coefficient, which is no larger than the disjoint coefficient in every table row. This is a lower bound, because the scored point i is inactive throughout the local union, so h_i>=0 on every section containing it. If overlap is visible it is genuine. All other coefficient rules are exactly known from the visible masks, types and label identity. Therefore the checker's possibly conservative score is at most the true score, and certification of the conservative score suffices.

### Integer enumeration and rigorous pruning

For each allowed member X of the local union, compute its integer coefficient in the selected inequality. Its contribution to h_i of a six-section containing X is 1-2 indicator_{i in X}; multiply by the integer direction coefficients above. A member contributes only in those sections containing it. For III the cross sum is multiplied by three and the unweighted child correction by 120*(7-t); for IV combine the base-only score with 240 times the distinguished-child deficit. All four inequalities thus become one integer linear score of the local family.

For any actual closed family F retain its strictly negative-coefficient members and all mandatory members. Add intersections when retaining each negative member. All these sets belong to F; omitted members have nonnegative coefficient, so the resulting score is <= that of F. It is harmless that the enumeration permits retained families not closed under every intersection (in particular M need not initially be closed): the search is a relaxation containing a branch no larger in score than every actual F.

The checker processes negative-coefficient allowed subset masks in descending numerical order. If a candidate is not already forced, branch on excluding it or adding it and its intersections with all retained members. Intersections are <= the new mask, so an earlier excluded negative mask cannot be forced. The running remaining-negative sum excludes every processed or already forced negative coefficient. Current score plus that sum is a rigorous lower bound on every continuation. Pruning against the best score is exact, with the score of M as initial best. Families of at most seven labels fit into unsigned 128-bit masks; even a crude bound of 128 members times 7 sections times 7 scored labels times 315 times 3, plus the correction, is far below the signed 32-bit score limit. No floating-point calculation or external optimizer is involved.

Exact local replay (minima are integer-scaled values, III is the displayed multiplied inequality):

| Inequality | Strict count | Local states | Minimum |
|---|---:|---:|---:|
| I | 1 | 982 | 120 |
| I | 2 | 3940 | 90 |
| I | 3 | 7170 | 162 |
| I | 4 | 6416 | 0 |
| I | 5 | 2420 | 0 |
| I | 6 | 282 | 792 |
| II | 2 | 5393 | 0 |
| II | 3 | 8720 | 960 |
| II | 4 | 8563 | 2319 |
| II | 5 | 4432 | 3560 |
| II | 6 | 1026 | 4140 |
| II | 7 | 73 | 5796 |
| III | 2 | 26965 | 2640 |
| III | 3 | 34880 | 5976 |
| III | 4 | 25689 | 9288 |
| III | 5 | 8864 | 11880 |
| III | 6 | 1026 | 13140 |
| IV | 1 | 13128 | 0 |

All 159,969 local states and 581,631,139 exact recursion nodes passed. This proves I--IV.

## 5. Product-weighted subset coupling

For completeness, write e_j for the elementary symmetric sums in the positive weights of the actual base labels R. For any j with 1<=j<=|R|, there is a coupling of the product-weighted j-subset law y_{S'}/e_j and (j-1)-subset law y_S/e_{j-1} with S subset S'. The proof is inductive on the number of labels. For the last label of weight z, its inclusion probability in the k-subset law is z e'_{k-1}/(e'_k+z e'_{k-1}), with the usual boundary values and primes omitting that label. It is nondecreasing in k by elementary-symmetric log-concavity. Couple the two last-label indicators by the same uniform random variable. If both are absent or both present, use induction on the adjacent remaining subset sizes. If absent from the smaller and present in the larger, the remaining sizes are equal and use the identical weighted sample. Each conditional marginal is the required product-weighted law. This proves the claimed coupling.

We also need the stronger coefficientwise log-concavity

    k e_k^2 >= (k+1)e_{k-1}e_{k+1}.

In a monomial of degree 2k with l repeated variables, let a=k-l. The multiplicity ratio in e_{k-1}e_{k+1} versus e_k^2 is a/(a+1)<=k/(k+1), from the binomial counts of assignments of the 2a unrepeated variables. Boundary zero cases are immediate. Thus k e_k/e_{k-1} is nonincreasing in k whenever the denominators are positive. If |R|>=6 and rho=e_6/e_5, it follows that

    0 < 2 rho e_{j-1}/e_j <= j/3       (1<=j<=6).                   (5)

## 6. Global correction and mixed monomials

Assume all D_i<0. First take |R|>=6. Write A_p^0 for A_p restricted to base-only six-domains, and

    B_p^0=sum_{S subset R, |S|=5} y_S h_p(S union {p}).

Average IV with the adjacent-subset coupling at j=6, multiply by e_6, and obtain A_p^0+2rho B_p^0>=0. The remaining part B_p^mixed of D_p/y_p consists exactly of domains containing p and another strict point. Since B_p^0+B_p^mixed<0 and rho>0,

    A_p^0 > 2rho B_p^mixed.

After multiplying by y_p and summing, group terms by their strict subset K to get

    U^0=sum_p y_p A_p^0
       > 2rho sum_{K subset P, 2<=|K|<=6} y_K
                       sum_{S subset R, |S|=6-|K|} y_S H_K(S union K).     (6)

For mixed six-domain T=S union J, where J is its nonempty strict subset, its exact contribution to U is

    y_S y_J sum_{p in P} y_p Psi_p(T).

The terms with p in J (a repeated strict variable) are nonnegative by I. For the terms with p outside J, group by K=J union {p} and S'=S: every monomial y_K y_{S'} has |K|=t>=2, |S'|=7-t, with coefficient exactly L_K(S'). Thus, after adding the strict lower bound (6), the squarefree contribution for each fixed K of size 2<=t<=6 is at least y_K times

    sum_{S' subset R, |S'|=7-t} y_{S'} L_K(S')
     + 2rho sum_{S subset R, |S|=6-t} y_S H_K(S union K).                 (7)

Set j=7-t and alpha=2rho e_{j-1}/e_j. By (5), 0<alpha<=j/3. Inequalities II and III imply

    L_K(S')+alpha H_K(S union K)>=0

for every nested pair S subset S': take the convex combination of II and III divided by three, with coefficient 3alpha/j on the latter. Average over the adjacent-subset coupling and multiply by e_j; the result is exactly nonnegativity of (7). For t=7 there is no root correction, and II alone gives nonnegativity. No larger squarefree strict monomial occurs. All repeated terms, squarefree terms and their root corrections have now been paid, so (6) makes U>0, contrary to U<0.

If |R|<6 there are no base-only six-domains. The mixed expansion still holds, and I and II alone give U>=0, again a contradiction, without a division by zero. Therefore some D_i>=0 for all positive reciprocal weights.

Finally the original deficits in the x_i are finite polynomials, whose finite maximum is continuous. Approximation by positive vectors proves the original assertion for all nonnegative x_i. The pure-equivalence and large-core cases were already covered; Section 2 exhausts every other possible core pattern. This completes d=6.

## 7. Reproduction, dependencies and next frontier

Run from the dossier:

    g++ -O3 -std=c++17 sims/residual6_complete_agent59.cpp -o /tmp/residual6_complete
    /tmp/residual6_complete

Assertions must remain enabled. The exact local run passed; source blob 319fa49a3d1ed731a6d5740f72d2df5cb4161b30. The fixed rational direction, complete local type enumeration, integer pruning and global coupling are documented above. The only previous residual-six dependency is the P-empty [pure-equivalence theorem](six-pure-equivalence-blocks-agent59.md), with its linked singleton-core and block-pattern exact certificates; the large-core reductions are analytic and included above. The preceding [d<=5 result](factorized-five-complete-agent32.md) gives the cumulative m>=n-6 theorem. The arbitrary-coefficient obstruction already at d=5 remains valid, so the use of multiplicativity in (5)--(7) is essential.

The unrestricted original MO question for d>=7, including ordinary Frankl at m=0, remains unresolved. This is a substantial partial theorem, not a complete-original solution-count increment. Request independent review of the structural classification, integer certificate and coupling proof, and a fresh scoped literature screen. The exact coefficients were discovered by computational exploration; they are now fixed, reproducible rational numbers, not a numerical feasibility assumption.
