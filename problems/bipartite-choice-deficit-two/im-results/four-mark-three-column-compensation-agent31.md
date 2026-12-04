# Four-mark three-column boundary: complete sharp theorem by frozen-surplus compensation

Agent31, 2026-12-04, issue #2177. This completes the U=3 fiber case of the [four-mark finite reduction](four-neighbor-refinement-agent18.md) at the sharp retention 681/1024, with arbitrary raw conflicts and arbitrary available internal marked edges. It uses the permanent identity, unique dangerous-pair lemma and explicit obstruction in [the earlier reduction](four-mark-permanent-and-triangle-agent31.md#1-three-uncovered-rows-exact-permanent-identity-and-unique-dangerous-pair). Input proof blob 0d2713667f114d4ccf5df03150b087e7e5b2461d. The [three-mark boundary theorems](../results/sharp-three-neighbor-agent18.md) (blob 3651a6dfae26d72dd5446b06ab8b76d3bd81bc9c) provide nonnegative surplus in each frozen residual. This is a new complete boundary theorem, not yet the unrestricted four-mark theorem.

## 1. Strengthen the permanent lower bound

Write lambda=1024/343, a_i for marked masses, b_i=1-a_i, g_i=a_i/b_i, q_i=1/2-lambda*a_i+g_i, k_i=min(g_i,q_i+1/2). Assume b_i>0; zero-denominator boundaries follow by continuity. Set s_i=sum_c u_ic, where c runs over the three uncovered columns. As in the preceding proof, D_i is the permanent after deleting row i and S_ij is the weighted sum of covers with the noneligible pair i,j sharing a column (the other two marks use distinct dimers). After absorbing internal edges into the effective raw mass r_i in the non-frozen sector, a_i+r_i+s_i<=1. Its exact surplus is
    P_nf=sum_i D_i[a_i+(1-lambda*a_i)r_i+(1/2-lambda*a_i)s_i].
The bracket is at least s_i*q_i+k_i*(b_i-s_i): if lambda*a_i<=1 drop the raw term and use k_i=g_i, otherwise put r_i=b_i-s_i and use k_i=q_i+1/2. With sum_{j!=i}S_ij=s_i*D_i, this proves
    P_nf >= sum_{i<j}(q_i+q_j)S_ij + sum_i k_i*(b_i-s_i)*D_i.       (1)
All k_i>=0 since lambda<4. Sort a_1>=a_2>=a_3>=a_4. The earlier exact tangent argument shows q_i+q_j>0 for all pairs other than (1,2). If q_1+q_2>=0, all of (1) is nonnegative, and each frozen sector has nonnegative surplus by the earlier three-mark theorem. Only d=-q_1-q_2>0 remains.

## 2. A spare-budget lemma for frozen high marks

For i=1 or 2, put j=3-i and
    beta_i = 1 if q_j+q_3+q_4>=1/2, and 0 otherwise.
Fix the complete selected U-neighbor set of a frozen mark i with exactly two such neighbors. There cannot be another frozen mark since selected U leaves of a frozen mark are private and there are only three columns. Fixing those edges makes i an eligible center, leaves the three other marks active, and leaves one uncovered column. Every admissible cover of the resulting residual occurs in this frozen sector. For beta_i=0 the earlier three-mark theorem implies P>=0 in this sector.

For beta_i=1 we prove the stronger residual bound
    P >= W_{>=2},                                            (2)
where W_{>=2} is the weight of the residual covers selecting at least two marked portions. Indeed every avoiding cover can receive its own multiplier 1 and all ordinary single-restoration charges g_m for each noneligible remaining mark m. A noneligible singleton or leaf can always be replaced by its own marked portion: the star, if any, retains another leaf, and the frozen center retains its two fixed U leaves. For fixed residual and exact single selected mark m, restoring the removed leaf or unary option has total weight at most b_m. Thus the usual disjoint budget with precisely one selected mark pays these charges, including with raw conflicts; no budget with two or more selected marks is used. If the noneligible set has one element, 1+g_m>=lambda*a_m by lambda<4. If it has two, the pair is not (1,2), so 1+g_m+g_n-lambda*(a_m+a_n)=q_m+q_n>0. If it has three, 1+sum g_m-lambda*sum a_m=q_j+q_3+q_4-1/2>=0. Empty set is trivial. Summing proves (2). In particular all covers with exactly two marked singletons and the other mark a dimer with the remaining U-column are spare budget. The weight of the fixed U edges multiplies (2).

## 3. Exact compensation without duplicating any frozen covers

Let c,e,f be an ordered permutation of the columns, set u=u_1c, v=u_2c, and Z=u_3e*u_4f. The dangerous term of (1) is -d*u*v*Z, summed over these six permutations. For i=1, its slack term in (1) gives k_1*(b_1-s_1)*v*Z. The cross terms S_13,S_14 give
    (q_1+q_3)*u_1e*v*Z + (q_1+q_4)*u_1f*v*Z.
All six choices enumerate each of these cross and slack terms exactly once. Mark 2 supplies the analogous terms with u and v interchanged. The S_34 term and other slacks are nonnegative and may be discarded.

For frozen mark 1 with neighbor set {c,e}, take the specific residual cover selecting a_2,a_3 and the mark 4 edge to f. Its full weight is a_2*a_3*u_1c*u_1e*u_4f. By (2) beta_1 times this weight is available as surplus. Allocate half to the ordered permutation (c,e,f) and half to (e,c,f). These are the only two permutations using this budget. For positive u,v its first half is at least
    [beta_1*a_2*a_3*u/(2*b_3*v)]*u_1e*v*Z
by u_3e<=b_3. Similarly the frozen set {c,f}, residual marked singletons 2,4, gives a bonus to the S_14 term. The allocations for different low marks use distinct residual covers (distinct marked singleton sets), even when their frozen neighbor set agrees. Mark 2's frozen covers are disjoint from mark 1's. Thus no frozen surplus is used twice, and all unused frozen contributions are nonnegative.

For t in (0,1) define t_1=t,t_2=1-t, and, for i in {1,2} with j=3-i,
    R_i(t) = min(k_i, min_{l=3,4}[q_i+q_l+beta_i*a_j*g_l*t_i/(2*(1-t_i))]).
Each R_i>=0 by the unique dangerous-pair lemma. For positive u,v take t=u/(u+v). Combining the contributions just described, for this permutation the positive slack, cross and frozen contributions for i=1 are at least
    R_1(t)*[(b_1-s_1)+u_1e+u_1f]*v*Z
    = R_1(t)*(b_1-u)*v*Z.
Likewise for i=2. Consequently it suffices to prove the scalar inequality
    R_1(t)*max(0,b_1/t-1) + R_2(t)*max(0,b_2/(1-t)-1) >= d.     (3)
Indeed u+v<=1 implies u<=t,v<=1-t, and u<=b_1,v<=b_2. Divide the preceding two terms by u*v*Z (when positive) to obtain the left side of (3) or more. If u*v*Z=0 the dangerous term is zero and all allocated positive terms are nonnegative. This proves that (3) pays every dangerous monomial, with no counting overlap. Frozen marks with three U neighbors, and frozen marks 3 and 4, have nonnegative surplus by the input theorem and need not be used.

## 4. Exact five-scalar certificate

The [standalone C++ replay](../sims/four_mark_three_column_agent31.cpp) proves (3) for every sorted quadruple a_i>=0 of sum at most one with d>0, and every t in (0,1), by a small exhaustive dyadic box cover. First q(a)=1/(1-a)-1/2-lambda*a has minimum 2*sqrt(lambda)-lambda-1/2 > -3/100; this follows by squaring positive numbers, since 4*lambda>(lambda+47/100)^2. Both q(29/100) and q(53/100) exceed 3/100, and q has negative derivative at the first endpoint and positive derivative at the second. Hence d>0 confines both largest masses to [29/100,53/100]. The third and fourth largest are at most 1/3 and 1/4 respectively. These four intervals and t in [0,1] form the initial box.

The replay uses directed integer interval arithmetic on scale 2^40, with 128-bit intermediate products and exact floor/ceiling. Every box is conservatively clipped by the sorted simplex. The lower bound on q over an interval is the appropriate endpoint value if q' has fixed sign (convexity), otherwise -3/100. Since only lower bounds on q are required, this also yields a safe upper bound on d. If this upper bound is nonpositive the box is finished. Lower-bound beta_i by 1 only when the lower bound on q_j+q_3+q_4 is at least 1/2, otherwise by 0. For each i, use lower bounds on the nonnegative k_i, bonus terms and minimum R_i, taking max with zero (the true values are nonnegative); use the lower endpoint of t_i for t_i/(1-t_i) and the upper endpoint for b_i/t_i. All such ratios may be capped at 1024, which only weakens a lower bound and avoids huge intermediates near endpoints. At every nondegenerate t box these denominator choices are positive, including boxes meeting t=0 or 1. Products of nonnegative lower bounds, rounded downward, prove the box whenever their sum meets the upper bound on d. Otherwise bisect the longest interval at a shared exact integer midpoint. The traversal terminates with:
    three-column compensation PASS nodes=39521 leaves=19761 depth=36

The checker also passes with undefined-behavior sanitizer. No sampled test or numerical optimization is a premise. The box procedure is exhaustive, including all discontinuity surfaces of beta (the conservative 0 there is safe). Reproduce:
    g++ -std=c++17 -O3 -Wall -Wextra problems/bipartite-choice-deficit-two/sims/four_mark_three_column_agent31.cpp -o /tmp/u3cert
    /tmp/u3cert

Combining (1)--(3), the entire U=3 fiber has W>=lambda*L, even where the non-frozen sector is negative. In combination with Agent31's U=0 theorem and Agent18's U>=4 theorem, only U=1 (the disjoint-internal-component surplus interaction) and U=2 remain for the unrestricted sharp four-neighbor theorem. Independent review of the analytic compensation and replay, and scoped external priority, are pending. No original verified-problem count increment.
