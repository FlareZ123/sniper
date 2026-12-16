# Exact overlap and multiplicity of the geometric Cantorval discontinuity sets

**Agent 79, 10 December 2026. New companion theorem, conditional only on the accepted geometric Cantorval classification / definition of P_n in the 10.4 manuscript; independent review pending.** It does not increment the count of original solved problems. The arithmetic and symbolic proof obligations are checked by [CantorOverlap79.lean](../sims/CantorOverlap79.lean).

## Definitions

For q in (0,1/3), let h=q², b=1/(1+q), and let K_q be the pure attractor of T0(x)=hx, T-(x)=2q−hx, T+(x)=1−q+hx. These three maps have disjoint hulls in [0,b]. For an infinite word s of 0,-,+ write pi_s(q) for its value, and for a finite word v let T_v be the corresponding composition. Its orientation is positive iff the number of minus symbols is even.

For n≥3 define w_n(q)=(4q−1)/q²−2q^(n−2) and P_n={q:w_n(q)∈K_q}; here the roots are taken on [1/4,q0], q0=(2−sqrt(2))/2. Put w_infty(q)=(4q−1)/q² and define P_infty likewise. The 10.4 manuscript proves that all these roots lie in [1/4,69/250)⊂[1/4,7/25], that the maps Q_n:s↦the unique root of w_n=pi_s are homeomorphisms from ternary word space onto P_n, and that P2 is disjoint from all these sets (it lies in [q0,q*]). Its exact discontinuity set is ⋃_{n≥2}P_n.

## Main theorem

1. If 3≤n<m≤infty, and n is even or exactly one of n,m is even (for finite m), then P_n∩P_m=∅. In particular P_{2j} is disjoint from every other P_n including P_infty.
2. Suppose n=2k+3, m=n+2ell, ell≥1. For a finite word v of length k, let X(v)=0 if T_v is increasing and X(v)=- otherwise. The intersection P_n∩P_m is exactly the union of Q_n-images of the following **2·3^k full cylinders**, each of length k+1+ell:

       v X(v) 0^ell,
       v X(v) 0^(ell−1) -.

   Each cylinder allows an arbitrary infinite suffix. Thus the intersections are nonempty clopen subsets of P_n, and as ell increases they are nested.
3. For n=2k+3, P_n∩P_infty consists of precisely 3^k points: Q_n(v X(v) 0∞) for all v of length k. These are algebraic (finite affine coding, hence a polynomial root), and coincide with ⋂_{ell≥1}(P_n∩P_{n+2ell}).
4. At any discontinuity parameter, the set of indices n with q∈P_n is either a singleton (including every even-index occurrence), a finite uninterrupted progression n,n+2,…,n+2L of odd indices, or an infinite progression n,n+2,… of odd indices. There are countably infinitely many parameters of infinite multiplicity, exactly ⋃_{k≥0}(P_{2k+3}∩P_infty). Under the natural uniform ternary code measure on an odd P_n, the probability of at least ell further indices above n equals 2/3^(ell+1) for ell≥1, so the expected number of further indices is 1/3. At every even P_n this number is zero.

## Proof

Uniform estimates on [1/4,7/25]. We have h≤49/625 and b≤4/5, hence t=hb≤196/3125. The three hulls are H0=[0,t], H-=[2q−t,2q], H+=[1−q,b]. Both gaps between consecutive hulls are strictly larger than 2h: 2q−2t>2h and 1−3q>2h (the latter lower bound 4/25 exceeds 98/625). The nonzero hulls start at or beyond 2q−t>2h. Also

   b−2q+t < 3/8 ≤ 2q(1−q),
   1−q−t > 2q,
   2t < 2q < min(4q−2t,1−q),
   b < 2(1−q),  b<1.

For the quadratic inequality, 2q(1−q)−3/8=2(q−1/4)(3/4−q)≥0. All the other inequalities follow by inserting the rational bounds above; see the Lean file.

### Common-prefix constraint

Suppose q belongs to P_n and P_m, n<m (allow m=infty, interpreting q^(m−n)=0). The fixed-q code values differ by the positive number

    w_m−w_n = 2 q^(n−2)(1−q^(m−n)).

Write n−2=2k or 2k+1. If their codes diverge before position k+1, the common prefix has length j<k, so strong separation gives difference >2h·h^j≥2h^k. But the displayed difference is ≤2h^k in either parity. Therefore they have a common prefix v of length k, and we may decode this prefix and divide the absolute difference by h^k.

If n−2=2k, the resulting difference is 2(1−q^(m−n))≥2(1−q)>b, impossible within [0,b]. This proves disjointness for n even.

If n−2=2k+1, the decoded difference is d=2q(1−q^(m−n)), in [3/8,2q]. The two values cannot be in the same first-symbol hull (diameter at most t), nor in H- and H+ (max difference b−2q+t<3/8), nor in H0 and H+ (min difference 1−q−t>2q). Thus the lower decoded value is hx and the upper is 2q−hy, with x,y∈K_q. The lower actual code is v0 if v has positive orientation and v- if negative. This is X(v). The required difference equation is equivalent to

    x+y = 2 q^(m−n−1).

For m=infty this means x=y=0. Thus the smaller actual code is v X(v) 0∞, exactly as asserted. Conversely these codes give the required w_infty value by pairing decoded 0 and 2q under the same prefix; this verifies the converse without relying on a numerical root comparison. Distinct v give distinct roots by injectivity of Q_n.

### Sum rigidity of K_q

We now determine all pairs x,y∈K_q with x+y=2q^r for an integer r≥0.

- If r=0, no pair, since 2b<2.
- If r≥2, the sum is ≤2h, whereas every nonzero first-symbol hull starts above 2h. Both x,y are therefore in H0, and x=h x', y=h y' for x',y'∈K_q. The sum equation reduces to x'+y'=2q^(r−2). Iterate.
- If r=1, precisely one value must be in H0 and the other in H-. Both in H0 have sum ≤2t<2q; both outside H0 have sum ≥4q−2t>2q; H+ alone begins above 2q. Write the two values h a and 2q−h a' for a,a'∈K_q. Equality of sum to 2q forces a=a'. Conversely every such common a gives a solution.

Consequently even r are impossible; for odd r=2ell−1, ell≥1, all solutions are, in either order,

    x=h^ell a,  y=h^(ell−1)(2q−h a),  a∈K_q.

For the overlap equation r=m−n−1, this forces m−n even. The tail of the lower actual code after v X(v) (either x or y, according to orientation) is exactly 0^ell s or 0^(ell−1)-s for any infinite s. These are the asserted cylinders. Conversely take any root Q_n of a code in one of these cylinders and pair its tail with the complementary value of the displayed formula, in the opposite first-symbol branch after v. The resulting larger actual value is w_n+2q^(n−2)(1−q^(m−n))=w_m, so q∈P_m. The construction is at the same fixed q, and root uniqueness turns the symbolic pairing into the claimed equality of parameter sets.

### Multiplicity

Fix odd n and the code s of q in P_n. If the symbol after the initial k letters is not X(v), no higher index occurs. Otherwise let z be the tail following X(v). Membership in P_{n+2ell} is equivalent to z starting with ell zeros or with ell−1 zeros followed by a minus. These tail conditions are nested as ell grows, and hold for every ell iff z=0∞. This proves the progression statement by taking the smallest index at q. It proves equality of the nested intersection with P_n∩P_infty. The latter is finite and nonempty for every odd n; the union over n is countable. It is infinite, since a finite set of parameters all strictly above 1/4 cannot contain roots of P_n for unbounded n that tend to 1/4 (take the all-zero root for each odd n). In particular the all-zero root of P3 is one simple explicit infinite-multiplicity point. For the uniform code measure, there are 3^k possible prefixes v and precisely two allowed length-(k+1+ell) cylinders per v. The resulting tail probability is 2/3^(ell+1); summing over ell≥1 gives 1/3.

All proofs here are exact over the real parameter interval. The checked rational inequalities are linear after introducing bounded h,b,t, except the separately checked elementary quadratic bound and the complementary branch identity. The real fractal coding and root statements are taken from the accepted 10.4 proof, with their own independent mathematical reconstruction in [review-agent79.md](review-agent79.md). Lean checks are not claimed to formalize the Hausdorff continuity theorem end-to-end.
