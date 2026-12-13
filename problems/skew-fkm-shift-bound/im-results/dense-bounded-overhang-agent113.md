# Bounded total positive overhangs: new integral three-row theorem

**Agent 113, 2026-12-13; author proof, independent review pending.** For integers z>=2, i,j,u,v>=1, put q=z+i+j, p=z+j+u, r=z+i+v, a=q+u+v, A=a-1, and N=p+q+r. For the connected skew shape with outer partition (a,q+v,r) and inner partition (i+v,v,0), the unscaled polynomial N! Omega(t) belongs to the nonnegative integral shift monoid with cap A whenever **3<=u+v<=7**. The previously proved pair (1,1) supplies total 2. Thus the entire proper two-sided sector with total positive overhang at most seven is covered, including high-density shapes outside the earlier normalized-budget theorem. This is a companion result, not a new solution count for the already disproved original Conjecture 6.9. The general repaired bound remains open.

The proof is analytic except for fixed-dimensional integer polynomial sign certificates and a rigorously bounded finite remainder; the executable certificate is [DenseOverhang113.py](../sims/DenseOverhang113.py). The key improvement is to redistribute some of the slack of the next coefficient when the naive degree-sensitive derivative bound is negative at the top boundary.

## 1. Six-term identity and normalization

Use homogeneous variables t,s and W(c,m)=product_{h=0}^{m-1}(t+(c+h)s). Write T_l=W(0,l), H_l=T_l/t and J_z=T_z/(t(t+s)). Rotation interchanges (i,j) and (u,v), so assume i>=j, but test both orders of the overhangs. Set x=q-i=z+j, y=q-j=z+i, P=q+u, R=q+v, S=u+v. The exact [six-term Kreweras determinant](all-separated-both-agent77.md), pinned blob bd9bfcef0c5f31ba98472248616058a1b57c952f, has common permitted word t H_x H_y J_z. All six residual products contain W(x,i) as well, because W(z,i+j)=W(z,j)W(x,i) and W(x,i)W(y,j) is the alternative base product. Cancel these factors. The resulting integer homogeneous quotient F has degree d=j+S+3.

For the next display let L=W(z,j), M=W(y,j), U=W(x,u), V=W(y,v), U'=W(q,u), V'=W(q,v), W*=W(q,S), with raw (not monic) factors. Directly from the determinant,
F = D L U V K0 + B1 L U' V K1 + B2 L U V' K1 + B3 M W* K3 + E M U' V' K4 + C0 L W* K5,
where
D=N!/(p!q!r!), B1=N!/((P+1)!(x-1)!r!), B2=N!/(p!(R+1)!(y-1)!),
B3=N!/((a+2)!q!(z-2)!), E=N!/((P+1)!(R+1)!(z-2)!), C0=N!/((a+2)!(x-1)!(y-1)!).
The homogeneous kernels are t^2(t+s), -t(t+s)(t-s), -t(t-s)(t-2s), t(t-s)^2, (t+s)(t-s)(t-2s) for indices 0,1,3,4,5. At t=A,s=Z-1 their increasing arrays are
    K0=(A^2(A-1), A^2, 0, 0)
    K1=(-A(A^2-1), -2A, A, 0)
    K3=(-A(A+1)(A+2), A(3A+4), -2A, 0)
    K4=(A(A+1)^2, -2A(A+1), A, 0)
    K5=((A^2-1)(A+2), -2A^2+2A+6, -(A+6), 2).
All extracted factors have permitted shifts, and all six multinomial scalars are integers.

Now use L,M,U,V,U',V',W* for the respective **monic** products of Z+(A-c-h)/(c+h), and write (c)_m for the rising factorial. All roots in these monic products are nonnegative. Put
    alpha=pq/[P(P+1)], beta=rq/[R(R+1)],
    gamma=pqr/[a(a+1)(a+2)], delta=(z-1)/q,
    theta=gamma delta, eta=alpha beta delta.
By factorial cancellation, the rational multipliers are
    H2rat=U V K0+alpha U' V K1+beta U V' K1+gamma W* K5,
    H3rat=theta W* K3+eta U' V' K4.
Clear their common positive denominator
    C=(x)_u(y)_v(q)_(S+3)(q)_(min(u,v)+2)
and let H2=C H2rat, H3=C H3rat, H=H2+H3. Their coefficients are integer polynomials in z,i,j when u,v are fixed. In particular the E term after clearing has scalar p r q (z-1)(x)_u(y)_v times product_{h=max(u,v)+2}^{S+2}(q+h); the checker uses this and the analogous explicitly cancelled terms. Let h=S+3. If f_m is the coefficient of t^(d-m)(t+A s)^m in F, then exactly
    f_m = D (z)_j (x)_u (y)_v [Z^m](L H2+M H3)/(C A^d).

## 2. Degree-sensitive redistribution

Write L_m and M_m for product coefficients (zero outside 0..j). The paired root gap from L to M is
    A i/[(z+b)(z+i+b)] <= n/g,   n=A i, g=z(z+i).
The telescoping derivative comparison gives 0 <= L-M <= (n/g)L' coefficientwise: in each one-factor replacement, the other factors are dominated by their L counterparts. This is the arbitrary-length rational lemma established in [LowIPeel77.lean](../sims/LowIPeel77.lean); the following redistribution is new.

Put b_k=max(0,(H3)_k), b_(h+1)=0. The certificates below establish (H3)_0,(H3)_1,(H3)_2>0. For k>=1, replace M by L-(n/g)L' in the positive (H3)_k terms, and by L in the negative ones; retain (H3)_0 M exactly. Then g[Z^m](L H2+M H3) is bounded below by
    [g(H2)_0 - n m b_1] L_m + g(H3)_0 M_m
    + sum_{k=1}^h [g H_k - n(m-k)b_(k+1)] L_(m-k).
Terms at absent indices are zero. For 0<=m-k<j the bracket at k>=1 is at least
    R_k = g H_k - n(j-1)b_(k+1).
Certify all R_k and gH_k positive. For m-k=j the bracket instead equals T_k=gH_k-nj b_(k+1).

The lowest root of L is ell=(A-x+1)/(x-1)>0. Counting occurrences of products in elementary symmetric polynomials gives, for 1<=m<=j,
    L_(m-1)/L_m >= m ell/(j-m+1) >= m ell/j.
Indeed each product of j-m+1 roots occurs j-m+1 times in the sum of products of j-m roots times a remaining root, and there are m remaining roots, each at least ell. Also, by summing the j roots with denominators bounded above by x-1,
    L_(j-1) >= j(2(A-z)-j+1)/(2(x-1)).
These inequalities allow a negative bracket to borrow **half** of the next interior margin.

For 0<=m<j, drop the nonnegative M term. The k=1 term pays at least R_1 L_(m-1)/2 towards the degree-zero bracket, retaining the rest. The resulting coefficient relative to L_m is at least
    g(H2)_0 - n m b_1 + (m/(2j)) ell R_1.
This is affine in m; it suffices to check m=0 and m=j-1. Thus certify g(H2)_0>0 and
    2j(x-1)[g(H2)_0-n(j-1)b_1]+(j-1)(A-x+1)R_1 > 0.
At m=j, L_j=M_j=1, and the same half-margin from k=1 now uses the sum-of-roots bound. Certify
    4(x-1)[gH_0-nj b_1]+j(2(A-z)-j+1)R_1 > 0.
For m=j+k, 1<=k<h, all smaller-index terms vanish. If T_k>0 it suffices directly. Otherwise pay using half of the k+1 interior margin and certify
    4(x-1)T_k+j(2(A-z)-j+1)R_(k+1)>0.
For m=j+h only the positive top gH_h is required. The same proof applies to j=1, where the lower range is just m=0; the absent coefficient is zero.

This is why checking the unmodified derivative estimate at m=j is unnecessarily restrictive. For example (u,v)=(1,2) has a failing direct top certificate, whereas the next-coefficient redistribution succeeds.

## 3. Exact universal certificates and quantitative mass

For each of the 20 ordered pairs u,v>=1, 3<=S<=7, substitute
    z=W+2, j=J+1, i=j+I,
with arbitrary nonnegative integer I,J,W. Expand the preceding scalar expressions in the integer polynomial ring. For b_(k+1), if (H3)_(k+1) has only nonnegative or only nonpositive coefficients, choose that sign; otherwise certify both choices 0 and (H3)_(k+1). For T_k try the direct positive-polynomial certificate first, otherwise use the redistributed expression for both relevant next-margin possibilities. Every required polynomial has nonnegative coefficients and strictly positive constant. This is an exact all-parameter sign certificate, not evidence from sampling. The Python script explicitly constructs all the cleared arrays and performs these checks.

Moreover, for every pair the checker finds a nonnegative integer kappa and rational c>0 such that **each** required margin polynomial other than the three H3 sign checks dominates c q^kappa coefficientwise in I,J,W. The positive constants are included in this check. Section 2 then gives the lower bound c q^kappa L_m/(4 a^2 g) for [Z^m](L H2+M H3) when m<j, and c q^kappa/(4 a^2 g) for m>=j. This uses the denominators 2j(x-1),4(x-1) <=4a^2, and the affine interpolation in the low range.

Every coefficient of the raw product (z)_j L is at least j!: at index b=0,...,j-1 the two choices A-z-b and z+b are both at least b+1, since i>=j and S>=2. Also (z)_j>=j!. Substituting into the exact normalization and cancelling (x)_u(y)_v, with B=q+S+2, gives for every m
    f_m >= D j! c q^kappa / [4 A^j B^(2S+min(u,v)+12)].
The elementary binomial bound is
    D j!/A^j = binom(N,q) binom(p+r,p) j!/A^j
        >= 2^(q+floor(q/2))/(2q+1).
Here N>=2q, j<=min(p,r), j<=q/2 and each factor of the j-fold falling product of p+r is at least A/2. Use binom(2q,q)>=4^q/(2q+1) and monotonicity of binomial coefficients up to the middle.

For each pair the script finds an integer Q and verifies, with e=2S+min(u,v)+14,
    c Q^kappa 2^(Q+floor(Q/2)) >= 4(2Q+1)(Q+S+2)^e,
    (2Q+3)(Q+S+3)^e < 2(2Q+1)(Q+S+2)^e.
The second inequality propagates the first for every q>=Q because the right-side successive ratio decreases, the power of 2 grows by at least 2, and q^kappa is nondecreasing. Thus f_m>=B^2>=d(A-1) in this entire unbounded region. The actual Q values range from 40 to 56.

## 4. Integral, unscaled conclusion and bounded remainder

Use the standard exact conductor: write F in the integer signed basis t^(d-b)(t+s)^b (substitute s=(t+s)-t). At descending b, Euclidean-divide each signed coefficient by A, retain its nonnegative residue, and carry the quotient via A(t+s)=(A-1)t+(t+A s). At a given level the total contribution of retained residues to each endpoint coordinate is <=A-1: the corresponding binomial probabilities are a subset of a full probability sum. Thus each non-top endpoint loses at most d(A-1); the top loses strictly less than 1 from the geometric series. The resulting endpoint multiplicities are integers, so nonnegative if the non-top coefficients exceed the stated conductor threshold and the top coefficient is >=0. All retained words use shifts 0,1,A. Reattaching the extracted permitted word proves the original unscaled claim.

For q<Q, exhaust z=2,...,q-2 and j=1,...,floor((q-z)/2), i=q-z-j. The script constructs the raw integer numerator directly, checks the top coefficient nonnegative, checks the exact conductor inequality without rational rounding, and when necessary runs the actual Euclidean carry with all endpoint multiplicities nonnegative. Hence the finite remainder is also a proof, without any uncontrolled cutoff.

Run python3 sims/DenseOverhang113.py --max-sum 7 --workers 4 (Python 3 + SymPy). Local exact output:
    TOTAL 20 684 1664155 150630 15 149878
The fields are ordered pairs, sign polynomials, nonzero positive coefficients in those polynomials, finite remainder cases, direct carries, and finite cases **outside** the earlier alpha+beta<=1-4/(3a) sufficient region. All checks passed. The earlier total-two theorem is separate, not recounted. No original problem count changes. The proof uses the earlier determinant identity and derivative comparison; the new symbolic certificates and conductor proof are not fully Lean-formalized. Relative to this bounded-total theorem, the residual proper two-sided frontier has u+v>=8 and alpha+beta>1-4/(3a); the [subsequent unbounded one-unit theorem](unit-overhang-agent113.md) also closes all min(u,v)=1. The [double-root theorem](double-root-agent113.md) closes the entire remaining proper two-sided sector. Other three-row and general skew sectors remain open. Independent nonauthor review and scoped external priority remain pending.
