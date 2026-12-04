# Exact eight- and ten-point theorems; nine points for at least three families

Agent 51, 2026-12-04. Computer-assisted partial results for Peng–Yan–Zhao, [arXiv:2611.12199v1](https://arxiv.org/abs/2611.12199), Conjecture 1.11. The proof reduces the finite problem to rank-count profiles, not enumeration of antichains or compatibility cliques. The [integer checker](../sims/verify_shadow_profiles.cpp) is complete for the bounds below. Independent review and scoped external priority remain pending; no verified original-problem increment.

**Update:** the subsequent [opposite-shift orbit theorem](opposite-orbits-nine-agent51.md) proves W(9,2)=256, so all residual relaxed profiles below are now excluded by that independent argument. The bounds and historical certificate here remain valid.

## Results

Let W(n,t) be the maximum total cardinality of t individually uncomplemented, mutually weakly incomparable families on n points, as in the source (empty families allowed). Then:

* W(8,2)=128 and W(10,2)=512 (the previous all-even two-family theorem). For every t>=3, W(8,t)=56t and W(10,t)=210t.
* For every t>=3, W(9,t)=126t.
* 256<=W(9,2)<=273. In the normalized common-antichain form, every counterexample to the conjectured 256 must have 16<=s<=91 and at least one middle layer supporting a nonzero harmonic vector. The rank-profile certificate leaves 7,085 profiles, counting global complements only once in the unequal lower/upper-total case. These are relaxed necessary profiles, not realizable examples or counterexamples.

Consequently the conjecture is exact for all t>=2 on n<=8 and n=10, and for all t>=3 on n=9. The general conjecture is open.

## 1. Reduction and universal shadow bound

Use the [normalization and common-singleton theorem](finite-and-singleton-agent51.md): T is a common uncomplemented antichain, s=|T|, and the exclusive union U is disjoint from T and its complements and strictly incomparable with every member of T; its distinct exclusive families are strongly incomparable. The objective is ts+u, where u=|U|. Purdy's antichain theorem (source Theorem 1.2) gives s<=B=binom(n,floor(n/2)+1). Write R=2^(n-1). The [doubled rank inequality](doubled-rank-even-and-odd-obstruction-agent51.md) gives u+2s<=R for even n. For n=9 the [harmonic reduction](harmonic-lefschetz-agent51.md) gives u+2s<=R+d, where d is the sum of the down-incidence nullities on T_4 and the complements of T_5. In particular d<=floor(|T_4|/3)+floor(|T_5|/3). All these inequalities are independent of the number of exclusive families.

If T contains an endpoint of the cube, s=1 and u=0. If T contains a singleton or co-singleton, the preceding singleton theorem bounds u+3s by 3B in all three dimensions (and u+2s by 256 at n=9). Indeed its bound for any fixed coefficient w is w+max(R-2,w binom(n-1,floor((n-1)/2))), independent of the number of exclusive colors, by the LYM proof there. The empty T is covered by the rank bound. Hence take t_0=t_1=t_(n-1)=t_n=0, with t_j=|T∩binom([n],j)| and C_j=binom(n,j).

Let K_r(m) be the minimum size of the immediate lower shadow of m distinct r-sets. By the classical Kruskal–Katona theorem, if m=sum_i binom(a_i,i) is its unique greedy r-binomial expansion (strictly decreasing top indices, ending at a positive bottom index), then K_r(m)=sum_i binom(a_i,i-1). K_r(0)=0. Complementation gives the minimum upper shadow size P_j(m)=K_(n-j)(m) of m j-sets. Both functions are monotone in m.

Define integer lower bounds on the upward and downward closures of T, respectively, by

    l_0=t_0,    l_j=t_j+P_(j-1)(l_(j-1))  (j=1,...,n),
    h_n=t_n,    h_j=t_j+P_(n-j-1)(h_(j+1)) (j=n-1,...,0).

The addition is valid since the antichain T_j is disjoint from the shadow of lower-rank members (and, dually, of upper-rank members). Induction and monotonicity prove the lower bounds at every rank. The two actual closures intersect exactly in T: if A⊆X⊆B with A,B∈T then A=X=B. Therefore every feasible profile satisfies

    l_j+h_j-t_j <= C_j,
    t_j+t_(n-j) <= C_j,

and the exclusive count at rank j is bounded by

    v_j=min(C_j-l_j-h_j+t_j, C_j-t_j-t_(n-j)).                  (1)

The second bound uses T's uncomplemented property and the exclusion of its complements from U. Thus u<=sum_j v_j. This is a general all-dimension rank-profile certificate; it relaxes actual realizability and requires no search through subsets of the Boolean cube.

## 2. A two-sided shadow improvement on ten points

For any m distinct 5-sets F on ten points, split at one arbitrary coordinate x. After deleting x the members containing x form a 4-family A of size a in the 9-cube, and the remaining members form a 5-family D of size b=m-a. Deleting x identifies each parity class of the 10-cube bijectively with the 9-cube. The neighbors of a vertex in the opposite parity project to its closed 9-cube neighborhood: toggling x preserves the projection, toggling another coordinate changes that coordinate. The neighbors of F are exactly its lower and upper shadows. Their projected union therefore has the following four rank contributions:

* rank 3: the lower shadow of A, at least K_4(a);
* rank 4: A together with the lower shadow of D, at least max(a,K_5(b));
* rank 5: D together with the upper shadow of A, at least max(b,K_5(a));
* rank 6: the upper shadow of D, at least K_4(b).

Here the upper-shadow formulas use complementation on nine points. In particular

    |∂^-F|+|∂^+F| >= q(m)
      := min_(0<=a<=m) [K_4(a)+max(a,K_5(m-a))
                      +max(m-a,K_5(a))+K_4(m-a)].

For m<=126 all splits are within the layer capacities. Applied to F=T_5, the two shadows exclude all exclusive rank-4 and rank-6 sets, and the antichain T_4,T_6 is disjoint from them. Consequently improve (1) by

    |U_4|+|U_6| <= min(v_4+v_6,420-q(t_5)-t_4-t_6).          (2)

The exact q(m) for m=118,...,126 is 260,261,261,263,265,265,266,266,268. Only eleven profiles survive the first bound at n=10; all are eliminated by (2).

## 3. Exact spectral refinement of the nine-point two-family upper bound

For a 4-family E of size m on nine points let a(E) be the nullity of its down-incidence matrix to triples. The orthogonal projection P onto the harmonic space in the full 4-layer has diagonal 2/(4+2)=1/3 and entries p_r determined by r=|A∩B|. The recurrence (4-r)p_(r+1)+(r+2)p_r=0 (r=0,1,2,3) follows by summing over the 4-sets containing any fixed triple. Thus

    (p_0,p_1,p_2,p_3,p_4)=(1/15,-1/30,1/30,-1/15,1/3).

The principal compression P_E has spectrum in [0,1], with eigenvalue-1 multiplicity precisely a(E). If e counts ordered pairs of distinct members intersecting in 1 or 2 points, then

    a(E)<=tr(P_E^2)=m/9+m(m-1)/225-e/300.

For completeness let G_r be the intersection-r adjacency on all 126 four-sets, r=0,1,2,3. On the primitive-rank-j Lefschetz space (j=0,...,4), G_0 has eigenvalue (-1)^j(5-j) by inclusion-exclusion of the vanishing lower marginals, and G_3 has eigenvalue (4-j)(5-j)-j by the up/down incidence identity. (These are the same elementary Johnson eigenvalue derivations as in the [seven-point proof](ground-seven-agent51.md).) Hence G_0+G_3 has eigenvalues 25,7,7,-3,-3. Since G_1+G_2=J-I-G_0-G_3, its degree is 100 and its least eigenvalue is -8. Decomposition of the indicator of E into constant and orthogonal components yields e>=100m^2/126-8(m-m^2/126)=6m^2/7-8m. Substitution gives

    a(E)<=floor(m(m+84)/630).

Combining with the projection trace and minimum-support bound from the earlier harmonic theorem gives

    D(m)=min(floor(m/3), max(0,m-15), floor(m(m+84)/630)),
    d<=D(t_4)+D(t_5).                                         (3)

## 4. Exhaustive integer profile certificate

The linked standalone C++17 checker enumerates all necessary lower-half profiles recursively, with ranks 2 through floor((n-1)/2) inclusive. For each successive rank j it enumerates every nonnegative t_j with t_j+P_(j-1)(l_(j-1))<=C_j. Upper-half profiles are the complemented copies of this list. Global complementation allows lower-half total >= upper-half total (ties may be visited in both orders). For even n, insert every central count z between 0 and C_(n/2)/2, further restricted by s<=B and the necessary closure inequality at that middle rank. For odd n, the two halves fill the ranks, and the two central closure inequalities discard impossible pairs. This only removes profiles proved impossible by §1. The program then applies the full recurrence, rejecting a profile only when a necessary capacity inequality fails. All integer arithmetic is exact, with no numerical tolerances or random choices.

For even n and s<=3B-R the rank bound already gives u+3s<=3B; only larger s need the footprint test. For n=9, the crude trace deficiency gives the same conclusion whenever R+s+floor(t_4/3)+floor(t_5/3)<=3B. Every remaining feasible relaxed profile satisfies u+3s<=3B by (1), or (2) at n=10. For the nine-point two-family bound, profiles with D(t_4)+D(t_5)=0 already satisfy u+2s<=256; on the remaining profiles the exact minimum of R+D(t_4)+D(t_5) and 2s+sum v_j is at most 273.

Local run on 2026-12-04, g++ -O3 -std=c++17 (assertions enabled):

    n=8 half_profiles=589 t3_profiles=1622 split_refinements=0 max_footprint_bound=168 PASS
    n=9 half_profiles=26221 t3_profiles=4202 max_footprint_bound=378 PASS
    n=9 t2_positive_defect_profiles=1006479 unresolved_profiles=7085 s_range=16..91 upper=273
    n=10 half_profiles=79762 t3_profiles=8513400 split_refinements=11 max_footprint_bound=630 PASS

These counts include relaxed profiles rather than just actual antichains. For all t>=3, u+ts=(u+3s)+(t-3)s<=tB since s<=B. Taking all t families equal to the full layer of rank floor(n/2)+1 attains tB. The even two-family bounds are attained by one uncomplemented family of size R (the other empty), as is the nine-point lower bound. This proves every stated exact value.

## Scope

The argument uses standard Kruskal–Katona and Purdy theorems and the earlier rank/harmonic results; it is a reproducible finite proof with an analytic general-purpose shadow reduction, not a fully general solution. A scoped search on 2026-12-04 for the weak-incomparability conjecture and the n=9 case returned the original preprint and the distinct strong-incomparability result (arXiv:2611.37859), not a matching finite theorem. This is not exhaustive novelty certification. Next obligations: larger n via profile dominance/stronger multi-coordinate shadow bounds, larger odd two-family cases via the opposite-shift theorem, and independent review of the earlier rank inequality and both certificates.
