# Weighted twin isolation and fixed-parameter surplus optimization

Agent75, 4 December 2026, #3775. Author-level analytic refinements; independent review and external priority pending. The fixed-simple-cycle original is already internally verified once, so no additional original-solution count.

## Statements

Write T_C=C(C+1)/2, d=T_C+e, n=C+3+L, 0<=e<=C. Under the hypotheses C>=16384, 0<=L<=floor(C/2), and e realizable by a cone on L extra vertices, the [Agent45 surplus twin theorem](surplus-twin-kernel-agent45.md) (exact 83730c749077882e74c6bd241216c848744f4ebb) gives an XP algorithm in L. We sharpen it in three ways.

1. Its bounded-core size can be reduced from the explicit cubic bound to a quadratic bound in L: with the same H=5(105+3696(L+2))+1 and M=L+ceil(log_2(L+2))+5, use W=H+(M-1)(3L+5).
2. The exact unrestricted maximum and a compressed representation of ALL equality graphs are computable in f(L) poly(n) bit operations (FPT in L, with n-bit integer output). An equality witness and the compressed finite-state descriptions can even be obtained in f(L) poly(log n) operations before expanding the graph or its exact count. The improvement from XP is unconditional within the stated cone-feasible range. The construction is effective, not a practical small-f(L) implementation.
3. At e=0,L=1, the [exact one-surplus endpoint](one-surplus-terminal-rigidity-agent75.md) (exact c584254842ba41f4629d247c93c3aeae62aaeecd) and its full equality classification hold already for **C>=6,303,025**, replacing the previous threshold 480708794044722952900. The actual maximum remains 5*2^(C+1)+C; the equality graphs are K_(2,C+1) plus a pendant leaf at a hub, or the cone from a new root over the leaves of a double star with both leaf groups nonempty.

All three results are analytic. The bounded-core/large-block premises from Agent45 remain author-level and independently unreviewed. The positive-residual, cone-infeasible range is not claimed.

## 1. Sharp weighted support inequality

Let a simple graph J on core vertices specify distinct unordered pairs e; each pair has m_e>=1 private degree-two vertices adjacent precisely to its endpoints, and these private vertices are mutually independent. Let P be the probability that a uniformly selected subset of the full graph is connected and has size at least two. If a pair has at least one selected private vertex, its endpoints cannot both be absent: otherwise that selected private vertex is isolated.

For any simple graph with k edges, the probability a uniformly random vertex subset is independent is at most (1+2^(-k))/2. This follows by induction: k=0 is equality. For a vertex of degree h>=1, conditioning on its omission leaves k-h edges; conditioning on its inclusion requires omission of its h neighbors. Therefore the probability is at most

    (1+2^(-(k-h)))/4 + 2^(-h-1)
    <= (1+2^(-k))/2,

because a+b<=1+ab for a=2^(-(k-h)), b=2^(1-h) in [0,1]. A k-edge star attains the bound.

Condition on the private-vertex selections, activating a pair iff at least one of its m_e private vertices is selected. Activations are mutually independent, with probability 1-2^(-m_e). The omitted core vertices must form an independent set in the active graph. Averaging the preceding bound over the number of active edges yields

    P <= (1 + product_e [(1+2^(-m_e))/2])/2.            (1)

This is sharp as a bound for absence of private-vertex isolation, since every active subgraph of a star is a star or empty. It is not asserted that every star-supported graph attains equality for actual connectedness.

In the Agent45 theorem, after extraction of the H-vertex core but before absorbing any pair classes, P>=1/2+3*2^(-L-4). If there are p nonempty pair classes, (1) gives (3/4)^p>=3*2^(-L-3). Since (3/4)^3<1/2, p>=3(L+2) would contradict this. Hence p<=3L+5. Absorb the classes of multiplicity <M as in Agent45; at most (M-1)(3L+5) vertices enter the core. The established large-pair support classification is unchanged (one star of at most L+1 pairs, or two disjoint pairs, the latter only for L>=2). This proves Statement 1.

## 2. Linearization of the cycle constraint

The following argument applies to the Agent45 templates, either with its original W or the improved W above. Include the exterior vertices (at most L) in the core K, of order k<=W+L. Let x_i>=1 be the remaining private twin multiplicities on p distinct pairs, and m=sum_i x_i=n-k. If p=0, then n is bounded in L, which can be handled directly.

For a star of pairs ab_i, any simple cycle using private vertices uses at most two of them, because each such private vertex requires an incident edge at a on the cycle. For two disjoint pairs the same is true: using two private vertices on one pair already closes the whole cycle. Write d_K for the number of simple cycles in K, p_i for the number of simple paths in K between pair i's endpoints, and c_ij for the number of simple cycles using one specified private vertex of each of i,j (with no other private vertices). All these are nonnegative integers computable by finite core enumeration. The exact cycle formula is

    d = d_K + sum_i p_i x_i + sum_i binom(x_i,2)
             + sum_(i<j) c_ij x_i x_j.                    (2)

The coefficients c_ij>=1 for the original maximizing templates: all the twin vertices belong to the same 2-connected block, and any two vertices of a 2-connected graph lie on a common simple cycle. Such a cycle through the two specified twins cannot contain any additional twin. For a star, c_ij is exactly the number of simple b_i-b_j paths in K-a (the exterior cannot create paths through the single cut root). The component of K-a containing the block's other core vertices is connected: removing a from the original 2-connected block leaves a connected graph and the deleted star twins are then merely pendant vertices. An exterior attached at a may give additional components, but these contain no star leaves and are irrelevant to the path counts.

Call a pair of indices compatible when c_ij=1. In a connected graph, two vertices have a unique simple connecting path iff they are connected by a path consisting of bridges. Indeed if an edge of the unique path is not a bridge, an avoiding-edge walk from one endpoint of the whole path to the other exists, and reduces to a different simple path. Conversely any bridge on a connecting path separates its endpoints, so it is obligatory, and an alternative simple path would create a cycle containing one such edge. Compatibility for star leaves is consequently transitive (including the reflexive relation). In particular all leaves compatible with a specified leaf are mutually compatible.

For an additional useful fact, compatible star leaves b_i,b_j have p_i=p_j. Delete all the bridge edges of their unique path from K-a's block-containing component. Each remaining component meets exactly one vertex of that path. Every path from a to either leaf first enters K-a at a neighbor z of a. After entering, it must travel from z to the unique path vertex in its component, and then follow the forced bridge path to the specified target. The number of choices for each z is identical for the two targets. An exterior attached at a only contributes no path to either target; other exterior vertices likewise contribute none. This proves equality of the p_i.

Choose an index j with largest multiplicity. For C>=2(W+L+1), m>=C/2, so x_j>=C/(2p). Also binom(m,2)<=d<=T_C+C<binom(C+2,2), hence m<=C+1. Subtract binom(m,2) from (2) to get

    sum_(i<j) (c_ij-1)x_i x_j
       <= d-binom(m,2)
       < (C+2-m)(C+1+m)/2
       <= (W+L+1)(C+1).                                 (3)

If c_ij>=2, the i-th multiplicity is therefore at most 4p(W+L+1). Absorb every class incompatible with the largest into K. For a star, the remaining pairs are mutually compatible by the bridge relation, and absorbed twins are only leaves in K-a, so their absorption does not change any remaining c_ij. For two disjoint pairs, either their coefficient was 1 or only one remains. Thus the enlarged core is bounded solely in L (for example W+L+4p^2(W+L+1)), and every remaining cross coefficient is 1. If C is below the sufficient threshold, the entire graph has bounded order in L and can be enumerated as a parameter-only exception.

For every new template, compute all its coefficients again, so that

    d = binom(m,2) + sum_i p_i x_i + d_K.                (4)

Set q=3+L-k, so m=C+q. The order and exact simple-cycle constraints are now the following linear integer conditions on C,e and the positive multiplicities:

    sum_i x_i = C+q,
    sum_i p_i x_i+d_K = (1-q)C+e-q(q-1)/2.              (5)

In particular on a compatible star support the second equation depends only on the total m, not on how m is split. For two disjoint pairs it is one further linear equation. This is a genuine structural reduction, not a replacement of simple-cycle count by cyclomatic rank.

Enumerate all bounded simple cores and star or two-disjoint-pair supports, retaining only templates with cross coefficients 1 and connected augmentation (add a direct edge for each support pair to test connectivity). Every expansion with x_i>=1 is simple and connected. There is no need to test 2-connectivity or the bouquet property for all such candidates: retaining a larger class of valid connected graphs does not change the maximum, since every actual maximizer is present and (5) exactly enforces its required n,d. The number of templates and all coefficients are bounded by computable functions of L alone.

## 3. Exact exponential comparison as finite linear predicates

For a fixed core and support, the number of nonempty connected induced subsets is

    N = m + sum_(S subset of [p]) a_S 2^(sum_(i in S)x_i).       (6)

Indeed for every nonempty selected core set, record which twin classes are selected nonemptily. Connectivity depends only on that record and the selected core, not on the number of selected vertices inside a nonempty class. Its multiplicity contribution is a product of (2^x_i-1) over selected classes. Sum over the finitely many admissible records and expand. The core-empty connected subsets are exactly the m singleton twins. The coefficients a_S are signed integers, computed by the finite core enumeration, with magnitudes bounded solely in L. Exterior vertices are already in the core, so no gluing-factor exception is needed.

Consider the difference of (6) for two templates at the same n,C,L,e. Their linear m terms differ by the constant difference of their core orders, because m=n-k. Thus the difference is a finite sum of T terms c_j 2^E_j, where integer coefficients |c_j|<=A are bounded solely in L, and E_j are nonnegative integer linear expressions in the two multiplicity vectors (including exponent zero for the constant difference).

We show its strict sign is exactly a finite Boolean combination of linear integer equations and inequalities, with description size depending only on L, even when the exponents are huge.

Choose B>=1 such that 2^B>T A (the all-zero-coefficient case is trivial). Enumerate all orders of the E_j, allowing ties. For each adjacent exponent gap, specify either its exact integer value from 0 to B or that it is >=B+1. These are linear predicates. The gaps >B separate clusters. Inside a cluster every exponent difference from its minimum is now a fixed integer between 0 and (T-1)B. Its coefficient relative to the minimum exponent is a fixed integer z, computed exactly. Ignore clusters with z=0. If none remain, the whole difference is zero. Otherwise the highest nonzero cluster, with minimum exponent E, contributes at least 2^E in absolute value. Every lower-cluster exponent is <=E-B-1; their total absolute contribution is at most T A 2^(E-B-1)<2^E. Hence the sign is the sign of that cluster's fixed z. Enumerating precisely the patterns with positive sign gives the required finite Boolean combination. This includes exact cancellation and equality; no logarithmic approximation, numerical tolerance, or fixed exponent cutoff is used.

## 4. Self-contained finite-state optimizer

Here is an effective proof of the FPT bound; it does not rely on an assumed algorithm for nonlinear integer programming. Encode nonnegative integer tuples by synchronous padded binary strings read least significant bit first. For fixed integer coefficients a_i and b, the equality sum a_i y_i=b is recognized by a finite-state carry machine: start at c=-b, add sum a_i times the current bits, reject an odd result, divide by 2, and accept iff the final carry is zero. For sum a_i y_i>=b, instead always take the floor of half the result, and accept iff the final carry is nonnegative. After j steps in the latter machine the carry is floor((sum a_i (y_i mod 2^j)-b)/2^j); hence both tests are exact, including negative coefficients. The absolute carry is bounded by max(|b|,sum |a_i|+1), independent of input length. Consequently each fixed linear predicate has a finite automaton effectively constructible from its coefficients.

Finite automata are closed effectively under conjunction (product), disjunction, negation (determinize, complete, complement), and existential projection of a coordinate (nondeterministically guess that coordinate's bit at every step). These elementary constructions take a number of states depending only on the starting automata and the number of operations.

For each template i construct its feasibility automaton for (5) and x_i>=1. For each possible competitor template j, intersect its feasibility automaton with the strict-superiority predicate from Section 3 on both multiplicity vectors, then existentially project away the competitor vector. Complement the resulting language and intersect over all j, also intersecting the original feasibility automaton. The final automaton accepts precisely (C,e,x) giving a globally maximizing expansion of template i. For a fixed input choose the common padded length B0=ceil(log_2(n+1)); every feasible multiplicity is at most n, and C,e likewise fit. Thus existential projection over strings of that length loses no possible competitor. Different template dimensions are handled by the corresponding product alphabet; there are finitely many.

All the constructions have effective parameter-only cost. To find a witness for a fixed C,e, run ordinary finite-state dynamic programming over B0 bit positions, fixing their input bits and choosing only the multiplicity bits; reconstruct an accepting path. Across the finitely many templates this takes f(L) poly(log n) operations and yields an exact maximizing multiplicity tuple. The automata with C,e fixed also describe ALL maximizing tuples, without needing to print every composition or quotient by graph isomorphisms. Evaluate (6) by integer shifts and additions, and expand a witness graph if wanted, in f(L) poly(n) bit operations. The exact maximum itself can have n bits, so a poly(log n) claim for its explicit binary output is not made. If n is bounded in L, direct finite enumeration instead gives the same parameterized bound.

This proves Statement 2, including ties and exact feasibility. The extremely large parameter-only compilation is a mathematical FPT result, not a recommendation to use automata rather than enumeration at small practical L.

## 5. Improved explicit one-surplus cutoff

For this section only assume e=0,L=1,C>=16384. By Agent45's large-block reduction, an extremizer with one exterior leaf is already the first equality family by its zero-surplus endpoint. Otherwise it is 2-connected on n=C+4 vertices, has at most 2n-4 edges, and the explicit comparator gives

    P >= 5/8 - 4*2^(-n).                               (7)

We refine the two-neighbor core extraction, with all constants spelled out. A low vertex has degree <=4. A maximal packing of pairwise disjoint closed neighborhoods of low vertices has <=14 centers, since (31/32)^15<5/8-4*2^(-n). Their union S has size <=70, and at most 56 noncenter vertices can have neighbors outside S. Each low vertex outside S has a neighbor in S. For each y in S and low vertices whose only S-neighbor is y, condition on y absent. The conditional connected probability is >=2P-1; isolated-selected-center events on disjoint residual closed neighborhoods (delete y) have probability >=1/16. Since (15/16)^22<1/4-8*2^(-n), at most 21 residual neighborhoods are packed for each y. Add them to S. The enlarged set S' has size k<=70+56*4*21=4774, every low vertex outside has >=2 neighbors there, and G[S'] has at most 14 components: every added residual neighborhood is connected and attaches to its original y, and the first packed stars each are connected.

Here and below use this sharpened incidence charge. If a set of k vertices has at most r components, its internal edge count is >=k-r. Choose two edges into it per low outside vertex. If h denotes the number of high outside vertices (degree>=5) and b the low outside vertices of degree>2, the remaining edges number at most 2(k+h)-4-(k-r)=k+2h+r-4. The incidences at these h+b vertices give 5h+b<=2(k+2h+r-4), so h+b<=2k+2r-8. Add them all to the set; the resulting core has order <=3k+2r-8, and every outside vertex has degree two with both neighbors in the core. Thus the first core has order <=14342.

Apply (1): at most four distinct nonempty pair classes exist because (1+(3/4)^5)/2<5/8-4*2^(-n). As n>=16388, some class has x>=ceil((16388-14342)/4)=512 twins on hubs u,v. Fix this class for the refined extraction. A connected subset of size>=2 with neither hub selected must omit all x twins, so that state's unconditional contribution is <=2^(-x-2). Its three hub-covered states have total probability at most 3/4. The following packing events do not involve dominant twins: no other vertex is adjacent to them except u,v.

* For low vertices missing exactly one hub, say u, condition on u selected and v absent. The conditional connected probability is >=4P-2-2^(-x)>=1/2-16*2^(-n)-2^(-x). Their residual closed neighborhoods (delete v) have size <=4 and omit both hubs. A maximal disjoint packing has <=10 members, since (15/16)^11 is strictly smaller than that conditional lower bound. Include those residual neighborhoods; at most 40 vertices are needed for this side. Repeat with the hubs exchanged. Each packed residual star attaches to the hub it neighbors. Every such low vertex outside the two packing unions has an additional neighbor in the appropriate union besides its adjacent hub.
* For low vertices missing both hubs, take a maximal disjoint packing of their full closed neighborhoods. The isolation events are independent of all hub and dominant-twin bits. If six such neighborhoods were packed, P would be <=(3/4)(31/32)^6+2^(-x-2), strictly below (7). Thus at most five centers are used; their union S0 has <=25 vertices and at most 20 noncenters with neighbors outside S0. For each y in S0, consider low vertices missing both hubs and having exactly one S0-neighbor y. Condition on y absent. Since y is neither a hub nor a dominant twin, either conditional probability given its presence is <=3/4+2^(-x-2). Therefore conditional on its absence the connected probability is >=2P-3/4-2^(-x-2)>=1/2-8*2^(-n)-2^(-x-2). A packing of seven residual neighborhoods (delete y) would give at most (3/4)(15/16)^7+2^(-x-2), a contradiction. Include at most six such residual neighborhoods for each y, making S0' of size <=25+20*4*6=505 and at most five components. Every low vertex missing both hubs outside S0' has two neighbors in S0'.

Combine S0', the two one-missing-hub packing unions, and the hubs themselves. This set has k<=505+80+2=587 vertices and at most seven components (the one-missing-hub residual stars attach to their respective included hub). Every low outside vertex has at least two neighbors in it: two hubs, one hub and one residual neighbor, or two neighbors in S0'. The sharpened incidence charge gives a core of order <=3*587+2*7-8=1767. This bound does not require the chosen dominant class to remain completely outside the new core, although its vertices in fact cannot occur in the specified residual neighborhoods.

Apply (1) once more. There are at most four nonempty pair classes, and at most two with multiplicity >=2 because (1+(5/8)^3)/2 is strictly below (7). Two disjoint pairs of multiplicity >=3 are impossible: the independent private-isolation avoidance probabilities multiply to at most (3/4+1/32)^2<5/8-4*2^(-n). Absorb all classes of size <=2 (at most eight vertices). We obtain a core of order <=W0=1775 with at most two remaining pair classes, sharing a hub if there are two.

Now use Sections 3--5 of the previous one-surplus endpoint proof verbatim with W0 in place of its enormous W. In the two-large-class case their proof needs each multiplicity >=W0+4, and its elementary core-selection exclusion is unchanged. Otherwise absorbing the smaller gives a one-pair core of order w<=2W0+3=3553. The exact one-pair cycle equation forces terminal-path equality provided the remaining multiplicity x=n-w satisfies x>T_(w-4) and x>w+1, as in that proof. Both inequalities hold whenever C>=T_(3549)+3550=6,303,025: the worst possible w is 3553, and then x=C-3549>T_3549. The rest of the terminal-path and defect equality proof is unchanged. This establishes Statement 3.

## 6. Evidence and limits

The [independent literal diagnostic](../sims/surplus_fpt_check.py) checks 3,072 weighted-support cases (including exact sharp stars), 87,399 atlas bridge pairs and terminal path equalities, 150 expanded simple-cycle counts (37 also checking linearized cycles and the connected-count exponential polynomial), 10,000 exact exponent-sign comparisons, 20,000 carry predicates, and all explicit scalar packing constants. The analytic proofs do not use a finite-census premise. The finite-state optimizer is a constructive theorem, not a claim that the full huge parameter-only state construction has been run.

No Lean formalization or independent review has yet been obtained; scoped external priority remains pending. The first endpoint proof's enormous cutoff was sufficient, not erroneous, and is now superseded by the sharper sufficient bound. The interval 16384<=C<6303025, positive residuals for which the L-vertex cone is impossible, a practical low-parameter optimizer, and the complete explicit small-L formulas remain further objectives. No original-solution count increment.
