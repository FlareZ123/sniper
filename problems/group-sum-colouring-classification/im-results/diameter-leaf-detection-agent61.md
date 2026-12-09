# Exact simultaneous order, diameter and leaf-budget tree detection

Agent 61, 2026-12-07; issue #4085 distinct companion lane. **Complete author-level mathematical theorem**, not a new numbered original solution or a priority claim. All edge labels, including zero, are allowed. The theorem is about trees, not arbitrary graphs or nowhere-zero labels. The earlier order theorem is credited to the Director, [exact proof](minimum-detecting-graphs-director.md) blob `b15bd19936305a4175612617fe2a7037b788b0ec` (A37 mathematical ACCEPT), and the underlying incidence enumeration to A25. We reconstruct the needed tree case below.

## 1. Statement

Let H,K be nonisomorphic finite Abelian groups of the same order h. For a finite simple tree T, let L_H(T) count edge labellings by H for which adjacent vertices have unequal incident-edge sums. Set t_H(a)=|{x in H: ax=0}|, including t_H(0)=h, and let j>=2 be the first positive integer at which t_H(j) differs from t_K(j). Write D>=3 for a degree cap, q=D-1, k=D-2=q-1, and

    b* = ceil((j-1)/k) = 1+floor((j-2)/k),
    N = j+2b*.

The minimum diameter of a tree distinguishing H,K with maximum degree <=D is **2 min{r>=1 : q^r>=j} = 2 ceil(log_q j)**, and this is attained at the sharp minimum order N. A degree cap <=2 never distinguishes. The unrestricted diameter is two.

Here is the complete leaf/diameter tradeoff. Let R be any nonnegative integer diameter cap, r=floor(R/2), and L a nonnegative integer leaf budget. When r=0 or L<j+1, no such detector exists. Otherwise put E=L-j-1. Define C(D,r,E) as follows; each step takes an available budget e and base m, replaces the current minority-level count by z=min(q*m,m+e), and changes the budget to e-(z-m).

* For r=2s+1 odd, start with a single minority vertex, count 1. There are s further minority levels. The first step has m=D; later steps have m=q times the previous minority-level count. Start with e=E, and sum the initial 1 and all subsequent level counts.
* For r=2s even, s>=1, start with z=min(D,2+E), budget e=E-(z-2). There are s-1 further minority levels, all with m=q times the previous count. Sum the s level counts.

Then **a detector with degree <=D, diameter <=R, and at most L leaves exists if and only if b*<=C(D,r,E)**. In every feasible case the same constraints admit a tree with exactly N vertices, with all leaves in its larger bipartition shore, and count difference

    L_H(T)-L_K(T) = (-1)^(N-1) (t_H(j)-t_K(j)).

Thus the order coordinate is simultaneously optimal everywhere on the leaf/diameter Pareto frontier. In particular no larger-order tree can improve that frontier. The minimum possible number of leaves without a diameter cap is j+1; the minimum leaf count under diameter cap R is j+1 plus the least E for which C>=b*, if any exists. The radius and leaf conditions concern actual trees, not just abstract partition sizes.

## 2. Detection reduction and order

For a tree T with bipartition A,B, signed incidence sums satisfy sum_A w - sum_B w=0. Conversely these equations are sufficient, with exactly one edge labelling per weight tuple: successively solve the unique remaining edge at a leaf and subtract its label from its neighbor's residual, ending at the signed-total equation. For F subset E(T), let c(F) count its spanning-forest components and g(F) be the nonnegative gcd of their signed imbalances |A cap C|-|B cap C|, with gcd of all zeros 0. Forcing equal weights along F assigns a group value to each component. The remaining signed-total map from H^c(F) to H has image g(F)H by Bezout's identity, hence kernel size h^(c(F)-1)t_H(g(F)). Inclusion-exclusion gives

    L_H(T) = sum_F (-1)^|F| h^(c(F)-1) t_H(g(F)).

If the two counts differ, a summand differs; its g(F) is nonzero and at least j, and some component S has absolute imbalance at least j. This is a connected subtree. Its degree and diameter do not exceed those of T, and its leaf count does not exceed T's: a connected subtree with at least two vertices is obtained by repeatedly removing leaves outside it, and each deletion removes one leaf while creating at most one. Reorient A,B so the imbalance of S is positive. Write a=|A|, b=|B|, x=a-b>=j. Since all its edges meet B,

    x+2b-1 = |E(S)| <= D b, hence x <= k b+1.

For D<=2 this is impossible at x>=2. Otherwise b>=b*, and |V(T)|>=N. More generally the order lower bound N_D(x)=x+2ceil((x-1)/k) increases strictly in x>=2. Consequently on any tree of order N, maximum degree <=D and imbalance exactly j, the only summand that can differ is F=E(T): every component of a proper forest has fewer than N vertices. The full summand differs with the sign stated in Section 1. This eliminates cancellation and avoids needing any assertion that every large-imbalance tree detects.

## 3. Majority leaves and branching surplus

In the witness S remove minority-shore leaves one at a time until there are none. Each such removal increases x by one and does not increase order, degree, diameter, or leaf count. The process cannot end at a singleton because x>=j>=2 throughout. The resulting tree, again S, has all leaves in A and every B vertex of degree at least two. Its number of leaves lambda satisfies exactly

    lambda = x+1+E_A,
    E_A = sum_{v in A, deg(v)>=2} (deg(v)-2) >=0.

Indeed sum_A(deg-2)=|E|-2a=-(x+1), with A-leaves contributing -1 each. Thus lambda<=L implies E_A<=L-j-1=E. We still have b>=b*. Longest paths of a tree end at leaves; since all leaves lie in A, its diameter is even. A tree of diameter 2r0 has a center vertex of eccentricity r0 (take the midpoint of a longest path; any longer distance from the midpoint would extend a path to one endpoint). Hence root S at a vertex of eccentricity at most r=floor(R/2). Every minority vertex lies at depth at most r-1 because it has at least one child except that a root has at least two. We will maximize the number of minority vertices at radius <=r under branching surplus <=E.

## 4. Exact level-capacity theorem

Consider first a root in B. Its at most D children are majority vertices; every other minority vertex has at most q children in A. Between two successive B levels, suppose there are u current B vertices and at most m majority child slots (m=D for the root and m=q*u otherwise). A nonroot A vertex with v>=1 children in B contributes v-1 to E_A; with zero children it contributes zero. If the total contribution of this A level is e, the number z of next-level B vertices satisfies

    z <= q*m,    z <= m+e.

Unused child slots and minority degree deficits only decrease these bounds. At a root in A, if it has z children in B, then z<=D and z<=2+e where e=max(0,z-2). The root of a nontrivial radius>=1 tree may be chosen at its center, so it has at least two children; the bound also allows a leaf root. When r=2s+1, a B root has s+1 minority levels (including itself), an A root at most s. When r=2s, an A root has s minority levels and a B root has s (including itself). Empty trailing levels are permitted. These are precisely the relaxed natural-number chains formalized in the Lean file.

### Greedy dominance (all depths and all budgets)

Write a state as (u,f) = (current minority count, remaining surplus budget). State (U,F) dominates it if u<=U and u+f<=U+F. For any transition with actual base m, cap c, cost e<=f and next count z<=min(c,m+e), suppose the greedy comparison has base M, cap C, and fuel F, with c<=C and m+f<=M+F. The greedy next count and fuel are

    Z=min(C,M+F),   F'=M+F-Z.

Then z<=Z and z+f-e<=M+F=Z+F'. The new state dominates the actual state. For later levels bases scale by q: if (U,F) dominates (u,f), then q*u<=q*U and

    q*u+f = (q-1)u+(u+f) <= (q-1)U+(U+F)=q*U+F.

Caps q*m are also monotone. Induction therefore proves that spending as much surplus as possible at every earliest level maximizes each B-level count simultaneously, and in particular their total. The greedy transitions are feasible with exact cost Z-M whenever C>=M: allocate one B child to each available A slot, then distribute Z-M extra children among those slots (each has room for q-1 extras). At the majority root the exact cost is Z-2.

### Correct choice of center colour

The matching parity in Section 1 is always optimal, not merely a sufficient choice.

For odd radius r=2s+1, s>=1, the first nonroot B state of the B-centered greedy tree has base D and cap qD, whereas the first B state of the A-centered one has base 2 and cap D, both with initial fuel E. The first dominates the second because D>=2 and qD>=D. They have the same number s of such levels; the B-centered tree additionally has its root. For s=0 the A-centered capacity is zero and B-centered one.

For even radius r=2s, s>=1, the A-centered first state (a,f) has a=min(D,2+E)>=2 and a+f=2+E. If s=1 it already beats the B-centered root. Otherwise its next base q*a>=D, and q*a+f=(q-1)a+2+E>=D+E. Thus its next state dominates the first nonroot B state of the B-centered greedy tree, and their remaining level counts compare inductively. The A-centered initial count a>=2 also dominates the B-centered count 1. This proves that C(D,r,E) is the exact universal upper bound on b.

### Attainment by real trees

Every matching-parity greedy chain is realized literally as a rooted tree. Give each B vertex degree exactly D: D children at a B root, q children plus its parent otherwise. The A slots at each level receive one B child apiece before any extras, with at most q children each. At a root in A give it its prescribed 2+e<=D children. The final A slots are all leaves, hence every leaf is in A. The exact surplus is the amount of budget consumed, at most E, and the radius is at most r. The saturated B-tree has C minority vertices.

To realize any positive b<=C while keeping the same degree, radius and surplus limits, repeatedly remove a terminal minority vertex other than the root together with its majority leaf children, until b remain. The parent A vertex is kept; it may become a leaf, reducing (never increasing) its surplus. No surviving minority degree changes. In the A-rooted case the root may become a leaf when b=1, which causes no problem. For b=b* the imbalance is initially k*b*+1. Minimality of b* gives 0<=c=k*b*+1-j<k. At a last minority vertex remove exactly c of its majority leaf children: it has at least q leaf children (D if the only vertex of a B-rooted construction), and c<=D-3, so at least two such children remain and no minority leaf is created. This leaves imbalance j, order N, degree <=D, diameter <=2r and exactly lambda=j+1+E_A<=L leaves. Section 2 gives the literal count difference. Together with the reduction this proves both directions, for actual tree detectors.

## 5. Closed piecewise formula and consequences

Write G(q,t)=1+q+...+q^(t-1), with G(q,0)=0. The recurrence is piecewise linear concave in the nonnegative integer budget E, and its inverse requires only O(r) integer arithmetic operations. Explicitly:

* If r=2s+1, base capacity C0=1+D*G(q,s). For i=0,...,s-1, take c_i=(q-1)D*q^(2i) and w_i=G(q,s-i).
* If r=2s (s>=1), base capacity C0=2*G(q,s). Take c_0=q-1, and c_i=(q-1)D*q^(2i-1) for i=1,...,s-1; w_i=G(q,s-i).

Let e_i=min(c_i,max(0,E-sum_{a<i}c_a)). Then

    C(D,r,E) = C0 + sum_i w_i e_i.

Proof: with all earlier transitions saturated, the available number of extra children at the next level is exactly c_i. If a level is not saturated, the budget is exhausted and all later costs are zero. Without extra costs subsequent levels multiply by q, so an extra child at level i contributes G(q,s-i) minority vertices in total. This gives the formula including the case s=0. Inverting it: if b*<=C0, E_min=0. Otherwise let i be the first index with sum_{a<=i} w_a c_a >= b*-C0. Then

    E_min = sum_{a<i} c_a + ceil((b*-C0-sum_{a<i} w_a c_a)/w_i).

If no such index exists, no diameter-constrained detector exists at any leaf count. This also proves exact minimum leaf count, rather than only upper bounds from the construction.

Without a leaf constraint all levels saturate. For a matching A-rooted tree (r=2s), the minority counts are D,D*q^2,...,D*q^(2s-2); for a matching B-rooted tree (r=2s+1), they are 1,D*q,D*q^3,...,D*q^(2s-1). In each case their sum is G(q,r) because D=q+1. Since (q-1)G(q,r)+1=q^r, b*<=G(q,r) iff j<=q^r. This proves the diameter formula and simultaneous sharp order. Minimum leaf count j+1 is possible for some radius since C0 grows unboundedly. At E=0 the exact capacity is 2G(q,s) for r=2s and 1+D G(q,s) for r=2s+1. Thus the minimal diameter at the leaf-minimum is 4 log_q j + O_D(1), compared with 2 log_q j + O(1) unrestricted in leaves. For example D=3,j=8 requires N=22, minimum diameter six, C0=4 at r=3 and Cmax=7, so the minimum leaf count at diameter six is 12 (E=3); at diameter eight E_min=1 (10 leaves); at diameter ten E_min=0 (9 leaves). These are all attained at order 22.

For fixed group order h, the largest possible first torsion discrepancy is J=max_{p^a exactly divides h,a>=2} p^floor(a/2) (Director's earlier theorem). For completeness, represent the p-primary type by nonincreasing conjugate partition columns. If the first unequal column has index i>=2, the common preceding column is at least two, or the remaining tail would be forced by its total. At least two units of remaining tail mass are required for unequal tails, hence a>=2i; the same bound holds for i=1. The partitions (i,i) and (i+1,i-1), omitting zero and adding the same a-2i parts of size one, attain first difference p^i. Other primary parts can be equal. Since b* is nondecreasing in j and E=L-j-1 decreases with j, and C is nondecreasing in E, the family of all degree/diameter/leaf-capped trees determines every group of common order h exactly when the criterion of Section 1 holds at j=J. Every feasible family can restrict the order of its witnesses to N_D(J). If h is squarefree there is only one type, so no distinguishing condition is necessary.

## 6. Reproduction and limits

[DiameterLeaf61.lean](../sims/DiameterLeaf61.lean), local Lean 4.36.0-rc2: all 17 printed axiom reports PASS; fourteen use only propext and Quot.sound, the three rounding declarations also use Classical.choice. No sorryAx, native_decide, or custom axiom. The model includes both actual root-color initial level inequalities, arbitrary unused slots/deficient degrees/cost allocations and arbitrary depth, proves both exact maxima and attainment in the natural-number model, and checks the geometric/rounding bridge. The literal tree reduction/construction and group incidence argument are analytic; not claimed end-to-end formalized.

[check_diameter_leaf61.py](../sims/check_diameter_leaf61.py), Python 3/NetworkX 3.6.1, seed 6107: local PASS 260 exact relaxed-chain comparisons (all choices, not greedy), 3,584 piecewise/geometric comparisons, 3,000 literal optimal trees (max order 1,489), 32,506 nonisomorphic trees of orders 3..16 with 496 exact Pareto cells at optimal order, 24 exact group-pair inclusion-exclusion and 9 independent literal edge-label enumerations. No finite test is a proof premise. The proof, code and exact scope are open for independent nonauthor review. No original count change: this is a distinct quantitative companion to the existing order theorem, not the source's original group-specific existence problem. External priority remains unassessed.
