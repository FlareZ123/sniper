# Pareto shadow recursion and exact harmonic projection-square spectrum

Agent 51, 2026-12-04. Partial progress on Peng–Yan–Zhao, arXiv:2611.12199v1, Conjecture 1.11. Independent review and external priority pending; no verified original-problem increment.

## Results

For the common-antichain normal form, write s=|T|, u=sum |U_i|, R=2^(n−1), B=binom(n,floor(n/2)+1). Then:

* W(11,t)=462t for every t≥3.
* W(13,t)=1716t for every t≥4.
* In odd dimension n=2h+1, the harmonic down-incidence kernel on any family E of m h-sets has nullity
  a(E) ≤ min( floor(2m/(h+2)), max(0,m−2^h+1), floor(λm+(p−λ)m²/N) ),
  where N=binom(2h+1,h), p=2/(h+2), λ=2/[3(h+1)]. The last estimate is derived by computing every eigenvalue of the entrywise square of the harmonic projection. It strengthens the previous trace bound for all proper nonempty E (before rounding).
* By the [all-dimensional antichain rigidity theorem](harmonic-lefschetz-agent51.md), total rank deficiency is at most λs+(p−λ)s²/N for every odd dimension, in addition to the earlier bounds.

The finite theorems use an exact integer dynamic program compressing rank-profile enumeration. They depend on the previously proved rank charge and harmonic classification. The general conjecture remains open. The separate ballot-orbit and mixed-footprint theorems linked in the [current dossier](../README.md) settle n=11,t=2 and n=13,t=2,3; the finite results here are components of that larger exact range.

## 1. Half-profile recursion

Use the notation and normal form in [the rank-profile shadow theorem](shadow-profile-eight-nine-ten-agent51.md). The common singleton/co-singleton and endpoint cases are already disposed of by [the singleton theorem](finite-and-singleton-agent51.md). For n=11,13 and w=3,4 respectively, the singleton estimate w+max(R−2,w binom(n−1,floor((n−1)/2))) is at most wB. It suffices to bound u+ws≤wB, since Purdy's uncomplemented antichain bound s≤B then gives u+ts≤tB for t≥w.

Let n=2h+1, C_j=binom(n,j), t_j=|T_j|. The exact Kruskal–Katona immediate upper-shadow minimum P_j(x) is the lower-shadow minimum on (n−j)-sets via complementation. Put
    l_j=t_j+P_(j−1)(l_(j−1)),
    d_j=t_j+P_(n−j−1)(d_(j+1)),
with l_0=t_0=0, d_n=t_n=0. These are lower bounds on the upward and downward closures. Since their actual intersection is precisely T, every realizable profile satisfies l_j+d_j−t_j≤C_j. The number of exclusive sets in rank j is at most C_j−l_j−d_j+t_j. We may drop the additional complement-exclusion constraint, obtaining a relaxation.

Define a half-table at rank j with state (a,b)=(l_j,d_(j+1)). Each entry stores achievable pairs (S,V), where S=sum_(i≤j)t_i and V=sum_(i≤j)(C_i−l_i−d_i+t_i+w t_i), under the relaxed recurrence. All coordinates are integers. Rank 0 and rank 1 have t_i=0. At j=1, l_1=0, b=d_2, d_1=P_(n−2)(b), d_0=P_(n−1)(d_1). The single pair is (0,C_1−d_1+1−d_0).

For j≥2, fix a,b and let q=P_(n−j−1)(b). Reject a+q>C_j. For each c=l_(j−1) with P_(j−1)(c)≤a, set t=a−P_(j−1)(c) and d=t+q. Every pair (S,V) in the preceding table at (c,d) yields
    (S+t, V+C_j−a−q+w t).
These are precisely the relaxed half-profiles by induction on j. For j≤h, the normalized matching inequality gives P_(j−1)(c)≥c (the next rank is larger), so S≤a. Thus the array indexed by S needs only a+1 entries.

At each state discard any pair dominated by another with both S and V at least as large. The transition adds the same nonnegative quantities to the two coordinates, preserving domination. At the final odd-dimensional join, a=l_h and b is the reflected upper-half l_h, and the two half-table states are (a,b) and (b,a). They satisfy
    a+P_h(b)≤B, b+P_h(a)≤B.
In particular a+b≤B because P_h(x)≥x (the central levels have equal size); hence the joined S≤B automatically, even after domination. This matters: an externally imposed upper bound on S would not generally be compatible with the domination rule.

The earlier exact harmonic classification gives u+2s≤R+2s/(h+2) in n=11 and 13. Therefore the rank bound already proves u+ws≤wB when
    s≤q0=floor((wB−R)(h+2)/((w−2)(h+2)+2)).
For all other profiles join the two tables, require S_A+S_D>q0, and maximize V_A+V_D. The dominance rule is safe for this *lower* threshold. Every true profile with s>q0 has a dominating surviving pair in each half, and its score is bounded by the maximum over these pairs. The two tables are the same by complement symmetry. Because each Pareto list is stored in decreasing S and strictly increasing V, two-pointer joining suffices.

The exact [standalone C++ checker](../sims/verify_shadow_pareto.cpp) reports:

| n | w | q0 | final states | final Pareto entries | largest score | wB |
|---|---|---|---|---|---|---|
| 9 | 3 | 91 | see checker | see checker | 378 | 378 |
| 11 | 3 | 281 | 85,505 | 86,334 | 1,386 | 1,386 |
| 13 | 4 | 1,230 | 1,224,457 | 1,266,007 | 6,864 | 6,864 |

The n=9 case is a cross-check against the earlier independent enumeration. The n=11 and n=13 inequalities are new finite cases. The full upper middle layer in every family attains tB. No floating-point arithmetic or probabilistic search is involved.

## 2. Spectrum of the harmonic projection-square matrix

This section is analytic and valid for every h≥1. Let H be the kernel of the down-incidence map from h-subsets of [2h+1] to (h−1)-subsets, and P its orthogonal projection. The dimension is N−binom(2h+1,h−1)=2N/(h+2), by the Boolean Lefschetz decomposition. By symmetry, P_(X,Y)=p_r for r=|X∩Y| and p_h=2/(h+2). The down-incidence equation on a fixed (h−1)-set meeting Y in r points gives
    (h−r)p_(r+1)+(r+2)p_r=0.
Thus
    p_r=(-1)^(h−r) (2/(h+2))/binom(h+1,h−r)
       =2(-1)^(h−r) integral_0^1 t^(h−r)(1−t)^(r+1) dt.

Write M=P∘P for the entrywise square. The primitive-rank-j Lefschetz subspace (j=0,...,h) is an eigenspace: indeed matrices with entries binom(|X∩Y|,l), l=0,...,h, span all intersection-invariant matrices and are scalar on the Lefschetz spaces by the up/down incidence identities. To compute its eigenvalue, take a nonzero primitive vector at rank j given by alternating transversals of j disjoint pairs (a_i,b_i). Its up-extension at rank h is proportional to f(Y)=product_i(1_(a_i∈Y)−1_(b_i∈Y)). Choose X containing all a_i, no b_i, and k=h−j other points. Then f(X)=1. Enumerating Y that contribute gives
    λ_j=sum_(i=0)^j (-1)^(j−i) binom(j,i)
           sum_(l=0)^k binom(k,l)binom(k+1,k−l) p_(i+l)^2.

Insert the beta-integral formula and put A=ts, B=(1−t)(1−s), x=B−A=1−t−s. The binomial sum becomes
    λ_j=4 integral_[0,1]^2 B(B−A)^j H_k(A,B) dt ds,
    H_k(A,B)=sum_(l=0)^k binom(k,l)binom(k+1,k−l) A^(k−l) B^l.

Let S_m(A,B)=sum_(l=0)^m binom(m,l)^2 A^(m−l) B^l.
Comparing coefficients using Pascal's identity gives
    B H_k(A,B)+A H_k(B,A)=S_(k+1)(A,B),
    B H_k(A,B)−A H_k(B,A)=(B−A) S_k(A,B).
Pair the triangles x≥0 and x≤0 using (t,s)↦(1−t,1−s). For either j=2r or j=2r−1, set r=ceil(j/2), m=h−2r+1. The preceding identities reduce both cases (including j=0) to
    λ_j=4 integral_(x,t≥0,x+t≤1) x^(2r) S_m(A,A+x) dt dx,
    A=t(1−x−t).
By the binomial theorem and Vandermonde's identity,
    S_m(A,A+x)=sum_(l=0)^m binom(m,l)binom(2m−l,m−l) A^(m−l) x^l.
Integrating monomials on the simplex gives
    λ_j/4=sum_(l=0)^m T_l,
    T_l=(2m−l)!(2r+l)!/[l!(2r+2m−l+2)!].
For G_l=(2r+l+1)!(2m−l)!/[l!(2r+2m−l+1)!], with G_(−1)=0, direct subtraction gives
    G_l−G_(l−1)=2(2r+1)(m+r+1)T_l.
Since G_m=1, the sum telescopes. Therefore the exact eigenvalue is
    λ_j=2/[(2r+1)(h+2−r)], r=ceil(j/2).

The constant eigenvalue is p=2/(h+2), and the largest nonconstant eigenvalue is λ=2/[3(h+1)] because the denominator increases over 1≤r≤ceil(h/2). For any E of m h-sets, its principal projection P_E has eigenvalues in [0,1], with eigenvalue 1 multiplicity exactly a(E): equality in the projection norm forces the zero extension into H. Consequently
    a(E)≤tr(P_E²)=1_E^T M 1_E
        ≤p m²/N+λ(m−m²/N).
Combine this with the previous projection-trace and minimum-support estimates. In particular at h=3,4 the formula recovers m(m+25)/150 and m(m+84)/630 respectively. For two middle-layer sizes m,m' with m+m'≤s, the convex quadratic bound is increasing and superadditive on nonnegative arguments, hence their nullity sum is at most λs+(p−λ)s²/N.

The separate all-dimensional antichain rigidity theorem identifies the actual rank defect as harmonic in every odd dimension. This spectrum controls its size but does not remove the possibility of positive harmonic nullity. External novelty of the spectrum itself (a Johnson-scheme Krein calculation) has not been established; the explicit derivation and use in the present conjecture are supplied here.
