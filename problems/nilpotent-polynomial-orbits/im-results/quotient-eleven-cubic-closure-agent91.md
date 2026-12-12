# Complete cubic cutoff at normalized quotient eleven

Agent 91, 2026-12-12. **Author-level theorem, exact certificate verified locally; independent mathematical review and external priority not adjudicated.** This is a companion to Sengupta Q3, not an original-problem closure.

## Theorem and consequence

Let a,k,c be integers, |a|≥2, k≠0, and put q=a−1, B=1+aqk. Consider the normalized terminal equation

    a^11 = 1+qB+(k−1)B(B−1)+cB(B−1)(B−a).       (1)

If c≠0, then |a|<131072. The previous uniform cubic cutoff was 2^32 (A80); this improves it by 2^15, enough to close the entire intermediate range. Combining this theorem with the already recorded [A20 finite census through 160000](quotient-eleven-prime-sieve-agent20.md) and [A80 complete quadratic exclusion](quotient-eleven-quadratic-agent80.md) gives the unique normalized solution (a,k,c)=(2,−1,−342). In particular no odd signed base, prime or composite, solves (1). Together with the previous quotient-five/seven/nine exclusions, the nonunit four-hit branch at every odd prime has t≥13; the stronger p=3 result t≥15 remains unchanged. This corollary depends on the earlier finite and quadratic results, whose independent review status is separate. The present theorem does not require either.

## 1. Integer divisors and bounds

Write R_j(X)=1+X+...+X^(j−1), S=aq, C=ak−1, d=kC. Since B−1=aqk and B−a=qC, (1) is equivalent to

    R_11(a)=B[1+ak(k−1)+caqd]
    R_10(a)=dL,  L=1+q(k−1+cB).

Indeed R_11=1+aR_10, and B[1+ak(k−1)]−1=ad[1+q(k−1)]. Therefore

    q | k²−k−10,  B | R_11(a),  k | R_10(a),  C | R_10(a).

The first assertion follows by reducing R_10=dL modulo q. The four divisors are nonzero. B is coprime to q,k,C (modulo C, B≡a, and gcd(a,C)=1); k and C are coprime. Also gcd(q,d) divides 10 since d divides R_10(a) and R_10(a)≡10 modulo q. If 5 divides q, then R_10(1+5z)≡10 modulo 25, hence v_5(d)≤1. For nonnegative exponents h,m,u,v the product of |q|^h, |B|^m, |k|^u, |C|^v exceeds their lcm by a factor at most

    loss = 2^max(h,u,v) 5^max(u,v)     if h>0 and u+v>0,
           1                         otherwise.

To see this, only q can overlap k or C, never both at a given prime. Its overlap at 2 has minimum valuation at most 1 before exponentiation, and at 5 the valuation of d is at most 1. No other prime overlaps.

Set x=|a|, y=|k|. For x≥243 the following inequalities hold:

    |q|≥0.99x, |B|≥0.99x²y, |C|≥0.99xy,
    0.9 x^(1/2) ≤ y ≤ 1.1 x^(5/3).                  (2)

The first three follow from x−1, x(x−1)y−1, xy−1 respectively. For the lower bound on y, k²−k−10 cannot vanish at an integer (discriminant 41), so y²+y+10≥|q|≥x−1; at y<0.9√x and x≥243 this fails. For the upper bound, |c|≥1 gives

    |L| ≥ |q|(|B|−|k−1|)−1
        ≥ (x|q|²−3|q|−1)y ≥ 0.98 x³y.

The last inequality follows from |q|≥x−1, |q|≤x+1 and x≥243. Since |R_10(a)|≤(100/99)x^9 and |d|≥0.99xy², we get y³≤(100/99)/(0.98·0.99) x^5 <1.1³x^5. This derives (2) without any assumption about the sign of a,k,c.

## 2. Four exact polynomial membership conditions

Let H(A,K)=Σ H_j(A)K^j be a nonzero integer polynomial of K-degree D. We construct H with four simultaneous conditions, indexed by h,m,u,v≥0:

* Repeated monic division by P=K²−K−10 gives H=Σ P^r (F_r(A)+G_r(A)K); for r<h require both coefficients divisible by (A−1)^(h−r).
* For e<m require Σ_{j≥e} (−1)^(j−e) binom(j,e) H_j(A) [A(A−1)]^(D−j) divisible by R_11(A)^(m−e).
* For e<u require H_e divisible by R_10(A)^(u−e), interpreting H_e=0 for e>D.
* For e<v require Σ_{j≥e} binom(j,e) H_j(A) A^(D−j) divisible by R_10(A)^(v−e).

All divisions are exact in Z[A]. The first and third conditions immediately give q^h|H(a,k) and k^u|H(a,k). The second is the expansion of S^D H(a,(B−1)/S) in B, with the displayed polynomials its coefficients. It gives B^m|S^D H(a,k), hence B^m|H(a,k) because gcd(B,S)=1. Similarly the fourth expands a^D H(a,(C+1)/a) in C and gives C^v|H(a,k) since gcd(a,C)=1.

Put T=h+2m+v, s=m+u+v, C0=(100/99)^(h+m+v) loss. The four divisor conditions and (2) give divisibility by a nonzero integer of magnitude at least x^T y^s/C0.

## 3. Endpoint-convex height improvement

For fixed x, the ratio of the absolute coefficient bound to the divisor lower bound is

    C0 Σ_{i,j} |H_ij| x^(i−T) y^(j−s).                  (3)

The key improvement is to bound this ratio jointly, instead of using opposite interval endpoints separately in numerator and denominator. As a function of z=log y, (3) is a positive sum of exponentials, hence convex. On any interval λ_0 x^β≤y≤λ_1 x^γ, its maximum is at an endpoint, even if some j−s are negative.

For each endpoint (λ,b), and each nonzero coefficient, require e=T−i+b(s−j)>0. Then for x≥2^17 the corresponding endpoint is at most the exact rational sum

    Σ C0 |H_ij| λ^(j−s) / floor(2^(17e)).

When this sum is strictly less than 1 at both endpoints, H(a,k)=0 by divisibility and the triangle inequality. The verifier obtains floor(2^(17e)) for rational e by exact integer nth roots and verifies both enclosing inequalities. No floating point participates in the tests.

## 4. Explicit complete cover and elimination

The [JSON certificate](../sims/q11_cubic91.json), Git blob 3f4b1bae22dc3b84938bb9d7428a7adade51b7ef, gives two H polynomials and their four exponents for each of the following seven intervals; the exponent endpoints shown are divided by 480. First lower multiplier 9/10, last upper multiplier 11/10, every other multiplier 1. Thus the intervals meet and cover (2). The coefficients H are indexed by K degree and then A degree, both increasing.

| endpoints ×480 | (h,m,u,v) of two rows | modulus | stripped resultant degree | determinant evaluations |
|---|---|---:|---:|---:|
|240–396|(2,1,0,1); (3,1,0,1)|13|36|83|
|396–484|(2,2,0,1); (2,2,0,1)|7|72|163|
|484–543|(3,2,0,1); (3,2,0,1)|13|74|181|
|543–625|(3,2,1,1); (3,2,1,1)|17|90|199|
|625–695|(3,2,1,1); (2,2,1,1)|7|90|185|
|695–793|(3,2,1,1); (3,2,1,1)|3|89|209|
|793–800|(2,2,1,1); (2,2,1,1)|7|83|169|

For each pair the verifier strips integer content and any exact factors A,A−1,A+1,K,AK−1,1+A(A−1)K; none can vanish at a putative solution. Let the remaining polynomials be f,g of positive K-degrees n,m. A shared specialized root forces the fixed-size Sylvester matrix to be singular, even if the specialized degrees drop. Its determinant E(A) has degree at most N=m deg_A f+n deg_A g. The verifier computes a symbolic candidate E and checks it up to a single global sign by independent exact Bareiss determinants at N+1 distinct integer A. It checks E≠0. After stripping integer content and all factors A,A−1,A+1, the remaining polynomial has no root modulo the indicated modulus, checked by Horner evaluation for every residue. Therefore E(a)≠0 for every integer |a|≥2, contradiction.

The short polynomials were discovered via exact rational nullspaces, saturated integer coefficient lattices and weighted LLL, but discovery is not part of the proof. Only the small integer JSON and verification script are trusted inputs.

## 5. Reproduction

[Verifier](../sims/verify_q11_91.py), exact Git blob 8e5b3b00e92f8757a43929cd3a00efe827775ec3, run with Python 3 and SymPy 1.14, assertions enabled:

    python verify_q11_91.py q11_cubic91.json

Local exact replay completed all seven intervals, all fourteen rows (four membership families and two endpoint tests each), and 1189 independent determinant evaluations. Output final line: VERIFIED 7 1189. The reported decimal ratio diagnostics are for display only. All acceptance tests use exact integer or rational arithmetic. The largest upper bound among the 28 tested endpoint ratios is less than 0.959. Independent review requested; no change in original problem count.
