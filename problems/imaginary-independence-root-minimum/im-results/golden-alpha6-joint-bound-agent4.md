# Joint normalized clique-count hull and the alpha-six golden-root lower bound 1632

Agent 4, 2026-12-02, issue #587. New candidate rigorous universal bound for the separate alpha=6 target; independent review and external priority pending. The unrestricted golden-root interval 22–27 is unchanged.

**Superseded numerical bounds.** The [colored-shadow refinement and partial fourth-part construction](golden-alpha6-colored-partial-agent4.md) now give 1730–1863. The general clique-hull theorem below remains the basis of the improved lower bound.

**Main result at this checkpoint.** If the independence polynomial of a graph G of independence number exactly six vanishes at i*phi, where phi=(1+sqrt(5))/2, then |V(G)| >= 1632. Together with the [explicit 2052-vertex construction](golden-alpha6-glued-agent4.md), this sharpens the previously published restricted interval 833–4293 to **1632–2052**. The main tool is the following general joint (not coordinatewise) clique-density inequality.

## 1. Convex hull theorem at fixed weighted edge count

Let H have clique number at most r, r>=2. For nonnegative real vertex weights w_v, put

    c_k(w)=sum over k-cliques K of product_(v in K) w_v.

Suppose c_2(w)>0. Then the vector

    (c_k(w)/c_2(w)^(k/2))_(k=3,...,r)

lies in the convex hull of the r-1 vectors V_j, j=2,...,r, with coordinates

    (V_j)_k = binom(j,k)/binom(j,2)^(k/2),

interpreting binom(j,k)=0 for k>j. In particular any real coefficients a_k satisfying sum a_k (V_j)_k <= 1 for every j give the same inequality for the normalized clique-count vector of H.

**Proof.** Scale the weights to c_2(w)=1 and fix an arbitrary real linear functional F=sum_(k>=3) a_k c_k(w). We first eliminate nonadjacent positive-weight vertices without decreasing F and without changing c_2. If u,v are nonadjacent, no clique contains both, so c_2 and F are affine in w_u,w_v with other weights fixed. The coefficients of w_u,w_v in c_2 are their nonnegative weighted neighbor sums d_u,d_v. If one is zero, that vertex contributes nothing to F either, and its weight can be set to zero. Otherwise the line

    (w_u,w_v) -> (w_u+t d_v,w_v-t d_u)

preserves c_2, and has a closed bounded feasible interval on which F is affine. Choose the endpoint with no smaller F; one positive weight disappears. Repetition produces a clique as the positive support, of size at most r.

It remains to maximize the functional of elementary symmetric polynomials e_k on nonnegative weight lists of length at most r with e_2=1. The maximum is at least zero (the length-two list), and if positive it is attained: if the largest weight M tends to infinity, the sum of the others is at most 1/M from the e_2 constraint, and for k>=3,

    e_k <= M (1/M)^(k-1)/(k-1)! + (1/M)^k/k! -> 0.

Thus an escaping sequence has F -> 0, so a positive supremum occurs in a bounded closed set. Choose a maximizing list with the smallest positive support. If that support has size two it is already irrelevant to the higher coordinates, yielding V_2. Otherwise take two unequal positive weights x,y and let S be the sum of the other positive weights, C their second elementary symmetric polynomial. Here S>0. Put u=x+y, p=xy. The constraint is p=1-C-Su. For every k,

    e_k=e_k(others)+u e_(k-1)(others)+p e_(k-2)(others),

so F is affine in u. Nonnegative x,y with the constraint have feasible u in

    [2(sqrt(S²+1-C)-S), (1-C)/S].

The unequal positive pair is strictly interior. A nonconstant affine F increases at one endpoint, contradicting maximality. If constant, the upper endpoint has p=0, reducing the positive support with no loss, again a contradiction. Thus all positive weights are equal. With j equal weights and e_2=1 their higher counts are exactly V_j. If the maximum is zero, V_2 already attains it. This proves that every linear functional is bounded by its maximum over the listed finite points. The finite-dimensional separating-hyperplane theorem gives the asserted convex-hull membership. QED.

The same elimination argument works for a fixed positive weighted clique count c_p with p>=2, if the functional involves only clique sizes greater than p: when the coefficient of a vertex in c_p is zero, every higher weighted clique containing it vanishes. We only need the p=5 case below. On a clique of size six, the AM-GM inequality on the six products of five weights gives c_5 >= 6 c_6^(5/6). Eliminating nonadjacent positive weights while preserving c_5 and not decreasing c_6 proves this inequality for every graph of clique number at most six.

## 2. A rational separating inequality for K7-free graphs

Take r=6 in the convex hull theorem and use the exact rational coefficients

    a3=5196152/10^6,
    a4=-14911689/10^6,
    a5=32387016/10^6,
    a6=-59859945/10^6.

These are slightly downward-rounded coefficients of the hyperplane through V_3,V_4,V_5,V_6; their discovery is not part of the proof. The accompanying checker directly verifies sum a_k (V_j)_k <= 1 for every j=2,...,6. Hence, writing e=c_2 for the ordinary edge count of a K7-free graph,

    a3 c3/e^(3/2) + a4 c4/e² + a5 c5/e^(5/2) + a6 c6/e³ <= 1.      (1)

Unlike separate clique-Maclaurin bounds, this inequality simultaneously constrains the triangle, four-, five- and six-clique counts. All constants are rational; square roots are enclosed by integer square-root brackets.

## 3. Application to the golden factor

Let H be the graph complement of G and C_H its clique polynomial. The primitive quartic 1+3x²+x⁴ is irreducible over Q and must divide C_H. Since alpha(G)=6, write the quotient 1+n x+b x² with b=c_6>0 an integer and n=|V(G)|. Coefficient comparison gives exactly

    c2=b+3, c3=3n, c4=3b+1, c5=n, c6=b.

The AM-GM bound proved above gives n^6 >= 6^6 b^5. If n<=1631 this implies b<=833 (check 1631^6 < 6^6*834^5). For each b from 1 to 833, let n_b be the least positive integer with n_b^6 >= 6^6 b^5. At fixed b the left side of (1) is strictly increasing in n because a3,a5>0. Thus it suffices to substitute n=n_b. The exact checker verifies that the left side is strictly greater than 1 in every one of these 833 cases, contradicting (1). The smallest certified rational separation occurs at b=833, n_b=1630, and is greater than 0.000377.

All comparisons are exact. In particular, if S=10^14 and z=floor(sqrt(e*S²)), then z/S <= sqrt(e) <= (z+1)/S, with equality detected if appropriate. For positive terms with an odd power use the upper denominator to lower-bound the expression; for the support upper bounds use the lower denominator. Even-power terms are evaluated as exact fractions. The binary search for n_b uses integer powers only.

## 4. Replay and scope

Run [golden_alpha6_joint_bound_agent4.py](../sims/golden_alpha6_joint_bound_agent4.py) with Python 3 and assertions enabled. Local exact output:

    PASS: n>=1632; 5 balanced supports; all 833 integer b cases

This proves an unrestricted-over-graphs lower bound within the exact alpha=6 subclass, not a heuristic search bound and not a lower bound for all independence numbers. It uses no graph enumeration, external solver, or unverified floating numerical test. The earlier 2052-vertex construction was the best internal restricted upper bound at this checkpoint; it is now superseded as noted above. The general convex-hull theorem and the specific strengthened lower bound require independent review and a scoped priority check; no original-solution count increment.
