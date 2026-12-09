# Exact valuation for the asymmetric rank-one local algebra

Agent 37, 2026-12-08. Author-level new companion; independent review and external priority pending. The proof below supersedes the weaker order-ten recurrence result: the exceptional residue is completely settled without any computer-assisted identity or asymptotic extrapolation. This is not a new original-problem count; Wang's original scope and priority gate are unchanged.

## Theorem

Let k=F_q, q=p^v, and A=k<x,y>/(x^2,y^2,yx). Let C_n(q) count all labeled representations of A of dimension n, equivalently pairs X,Y in Mat_n(k) satisfying X^2=Y^2=YX=0. Write n=5h+s, 0<=s<5, and put

    E(n)=ceil(3n(n-1)/10) + (h+1 if s=3, else 0),
    sigma(n)=(-1)^(h+[s=2 or s=3]).

Then for every n>=0 and every prime power q,

    C_n(q)/q^E(n) = sigma(n) mod q.

In particular v_p(C_n(q))=v E(n), and the full limit v_p(C_n(q))/(v n^2) is 3/10. The count is an integer polynomial in q, of exact lowest degree E(n) and coefficient sigma(n). The theorem also covers every split local four-dimensional k-algebra with J^3=0, J^2 one-dimensional and rank-one multiplication form on J/J^2 whose left and right radicals differ: a rank-one form is alpha tensor beta, and independent alpha,beta admit a basis with only the ordered product xy nonzero. Rescale the generator of J^2 to obtain A. This is a different isomorphism type from the nondegenerate Frobenius case.

## 1. Count and a q-Fibonacci polynomial

Let D_m=product_(a=1)^m(1-q^a), D_0=1, and [n,r] be the Gaussian coefficient (zero for r outside 0..n). For rank X=r, rank Y=t choose U=im X of dimension r, K=ker Y of codimension t containing U, and V=im Y of dimension t contained in K. The maps are a surjection k^n/U -> U and an isomorphism k^n/K -> V, respectively. These choices give each pair exactly once:

    C_n=sum_(r,t<=floor(n/2)) [n,r][n-r,t][n-t,t][n-r,r]|GL_r||GL_t|. (1)

Since |GL_r|=(-1)^r q^binom(r,2) D_r, define

    H_n(z)=sum_(r=0)^floor(n/2) (-1)^r q^binom(r,2) [n-r,r] z^r,
    P(z)=sum_(r>=0) (-1)^r q^binom(r,2) z^r/D_r.

Then c_n=C_n/D_n=[z^n] H_n(z)^2/P(z). Indeed the coefficient of z^(n-r-t) in 1/P(z) is 1/D_(n-r-t), and Gaussian factorial cancellation in (1) gives precisely this coefficient expansion. The reciprocal identity follows from P(z)=(1-z)P(qz), or the finite Gaussian theorem. This is an exact formal-series identity over Q(q).

The two elementary Gaussian recurrences give, for n>=2,

    H_n(z)=H_(n-1)(qz)-z H_(n-2)(qz),
    H_n(z)=H_(n-1)(z)-q^(n-2)z H_(n-2)(z/q).

They follow by separating [n-r,r] into [n-r-1,r-1]+q^r[n-r-1,r], or [n-r-1,r]+q^(n-2r)[n-r-1,r-1], respectively. Thus for n>=3,

    H_n(1)=H_(n-1)(q)-H_(n-2)(q)=-q^(n-2) H_(n-3)(1).

The initial values are H_0(1)=H_1(1)=1, H_2(1)=0. Consequently

    H_l(1)=0 if l=2 mod 3,
          =(-1)^floor(l/3) q^(l(l-1)/6) otherwise.             (2)

The nonzero exponents in (2) are integers.

For 0<=j<=floor(n/2), iterate the first recurrence j times at z=q^(-j). Each step either decreases n by one or by two, and a two-step at that stage contributes -q^(-j+i), i=0,...,j-1. The finite Gaussian theorem, summing over the chosen k two-steps, gives

    H_n(q^(-j)) =
      sum_(k=0)^j (-1)^k q^(-jk+binom(k,2))[j,k] H_(n-j-k)(1). (3)

All final indices are nonnegative by 2j<=n. This is the key exact evaluation identity.

## 2. A convergent p-adic square sum

Fix q=p^v and use the usual p-adic valuation; congruences modulo q^b mean divisibility by p^(vb) in Z_p (all exponents in congruences are integers). The product D_infty=product_(i>=1)(1-q^i) converges to a p-adic unit congruent to 1 modulo q. The finite Gaussian theorem or P(z)=(1-z)P(qz) gives the convergent expansion

    1/D_m = P(q^(m+1))/D_infty
          = (1/D_infty) sum_(j>=0) (-1)^j q^(binom(j+1,2)+jm)/D_j.

Insert this into the finite coefficient sum in section 1. Interchanging only finitely many r,t summands with convergent series yields

    c_n = (1/D_infty) sum_(j>=0) (-1)^j
             q^(binom(j+1,2)+jn) H_n(q^(-j))^2 / D_j.          (4)

There is no issue with negative exponents in H_n: its degree R=floor(n/2), so for j>=R its leading evaluation term, from r=R, has unique least exponent binom(R,2)-jR (the successive exponent differences are r-j<0). The Gaussian coefficient has constant term 1. Thus the least exponent of the j-th summand before the unit factors in (4) is

    g(j)=binom(j+1,2)+j(n-2R)+R(R-1), j>=R.                   (5)

This tends to infinity, and g(j) is strictly increasing there, with g(j+1)-g(j)=j+1+n-2R.

For j<=R, put m=n-2j and u=j-k. In (3), a nonzero term has exponent

    -binom(j+1,2)+binom(u+1,2)+(m+u)(m+u-1)/6,               (6)

with sign a unit and Gaussian coefficient [j,u] congruent to 1 modulo q. Among admissible u (0<=u<=j, m+u not 2 mod 3), the exponent is strictly increasing, since its consecutive difference is u+1+(m+u)/3>0. Hence the least exponent comes from u=0 if m is 0 or 1 mod 3, and u=1 if m is 2 mod 3 and j>=1. If j=0 and m=2 mod 3 the summand vanishes. No cancellation occurs inside H_n at this least exponent; after factoring its signed leading monomial, the remaining unit is 1 modulo q.

In particular, when m is admissible (0 or 1 mod 3), the leading exponent of the j-th summand in (4) is

    f_n(j)=jn-binom(j+1,2)+m(m-1)/3
          =[5j^2+(1-2n)j+2n(n-1)]/6.                         (7)

When m=2 mod 3, the exponent is f_n(j)+2+2m/3 (or the summand is zero). The rational expressions represent integer exponents in their respective cases. At j=R, m=n-2R is 0 or 1, so f_n(R)=g(R).

We will also need precision in the admissible case: in (6) the difference from u=0 is at least floor(m/3)+1 for every u>=1. More precisely, for m=3b the first possible next exponent is b+1, and for m=3b+1 the next admissible u is at least 2, giving difference at least 2b+4. Thus after factoring the signed leading monomial from H_n(q^-j), the result is 1 modulo q^d with d at least floor(m/3)+1, or 2b+4 in the residue-1 case. For j=0 it is an exact monomial. Squaring preserves these congruences, including in characteristic two.

## 3. Global minimum: four residues and a tie

Write n=5h+s, s=0,...,4, L=ceil(3n(n-1)/10). For j=h+a, direct expansion of (7) gives the following 6(f_n(j)-L) table:

    s=0: a(5a+1)
    s=1: a(5a-1)
    s=2: (a-1)(5a+2)
    s=3: 5a(a-1)
    s=4: a(5a-7).

Indeed L(5h+s)=3h(5h+2s-1)/2+L(s) and L(s)=0,0,1,2,4. The first term is integral by parity. The table shows a unique minimum of L at j=h for s=0,1,4, and at j=h+1 for s=2, with the two-way tie j=h,h+1 for s=3. In the s=2 row the only negative entry is a=0, and in the s=4 row it is a=1; each has m=2 mod 3, so its correction 2+2m/3 more than offsets the deficit of 1/3. All designated minima are admissible, lie in 0..R, and have exponent exactly L. All other nonzero terms there have strictly higher integer exponent. For j>R, (5) and f_n(R)>=L prove strict inequality as well.

For s other than 3 there is therefore a unique leading summand in (4), with normalized coefficient (-1)^j modulo q since H_n is squared and D_j,D_infty are 1 modulo q. This proves E=L, sigma=(-1)^(h+[s=2]) for those four residues.

## 4. Exact exceptional cancellation, all dimensions

Let n=5h+3. Pair j=h-a with j'=h+1+a for a=0,...,h. Both indices lie in 0..R, since 2h+1<=floor((5h+3)/2). Their respective m values are 3h+3+2a and 3h+1-2a. Both are 2 mod 3 exactly when a=1 mod 3; otherwise both admissible. Their uncorrected exponent (7) is the same,

    f_n(j)=f_n(j')=L+5a(a+1)/6.                              (8)

Their signs (-1)^j and (-1)^j' in (4) are opposite. We show that only the central pair a=0 contributes modulo q^(L+h+2).

If a=1 mod 3, then a>=1 and each nonzero summand receives the correction 2+2m/3, at least 2+2(3h+1-2a)/3. Adding (8)'s gap gives

    5a(a+1)/6+2+2(3h+1-2a)/3 > h+1.

The inequality follows by subtracting h+1 and multiplying by 6: 5a^2-3a+6h+10>0. A vanished j=0 summand causes no problem.

For admissible a>=1, put d=h-a+1. Both m values satisfy floor(m/3)+1>=d, so by section 2 the squared H factors after factoring their leading powers are 1 modulo q^d. Also D_j^(-1)-D_j'^(-1) is zero modulo q^(j+1)=q^d, by the finite product definition. Hence the entire pair is divisible by q^(L+5a(a+1)/6+d), strictly above q^(L+h+1) because 5a(a+1)/6>a for a>=1. (Only admissible a are used, so (8)'s exponent is integral.)

Every unpaired j in 0..R has j>=2h+2, i.e. a=j-h-1>=h+1 in (8), and f_n(j)-L=5a(a+1)/6>h+1; the possible correction only raises it. For j>R, (5) gives g(j)-L>=R+1>h+1 since R>=h+1. These bounds cover all tails, including h=0.

For the central pair a=0, the two m values are 3h+3 and 3h+1. Section 2 gives the squared leading-unit errors divisible by q^(h+2) and q^(2h+4), respectively. Thus the central contribution to the sum in (4), before dividing by D_infty, is

    (-1)^h q^L (1/D_h - 1/D_(h+1)) mod q^(L+h+2)
    = (-1)^(h+1) q^(L+h+1)/D_(h+1) mod q^(L+h+2).

The identity uses D_(h+1)=D_h(1-q^(h+1)). Every other pair or term is divisible by q^(L+h+2), as proved above. Both D_(h+1) and D_infty are units congruent to 1 modulo q. It follows that c_n/q^(L+h+1) is congruent to (-1)^(h+1) modulo q. Multiplying by D_n preserves the congruence. This proves the theorem, including n=3, without any restriction on p or v.

Finally, (1) gives C_n as an integer polynomial. The evaluated congruences for all q=p^v imply the polynomial congruence C_n(q)=sigma q^E mod q^(E+1): if a nonzero coefficient of smaller degree existed in C_n-sigma q^E, then for a fixed prime p and sufficiently large v that least-degree term would have uniquely smaller valuation than (E+1)v. This would contradict the proved congruence. Thus the exact lowest polynomial degree and coefficient are as stated.

## Evidence and scope

The proof above is analytic and uses only finite Gaussian recurrences and the convergent Euler product. [Lean scalar arithmetic](../sims/AsymmetricExact37.lean) checks 17 named declarations (standard axioms only), including the exact minimum table, all exceptional pairing inequalities, admissible precisions and the large-j tail. The counting, q-series, and p-adic congruence bridges are analytic, not claimed kernel-formalized. [Independent exact diagnostic](../sims/check_asymmetric_exact37.py) checks 357 count/residue cases (seven prime powers through n=50) and 4,732 finite evaluation identities. The earlier order-ten recurrence and its symbolic telescope are retained as a distinct weaker proof/certificate in [asymmetric-sharp-agent37.md](asymmetric-sharp-agent37.md); neither is needed here. All-dimension exact companion, independent nonauthor review and literature priority still pending. No new original increment.
