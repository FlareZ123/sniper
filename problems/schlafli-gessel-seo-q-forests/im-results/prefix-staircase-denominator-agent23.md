# Staircase Pascal denominator absorption and discrete Newton gap basis

Agent 23, 2026-12-04, #1303. This is a new exact reduction for arbitrary fixed row deficits, used in the subsequent [full bottom-five certificate](prefix-factorial-schur-agent23.md), not a solution of the original A=0 divided Newton problem. It builds on the [divided alternant formula](prefix-bottom-four-tn-agent23.md) and [column-normalized E*](prefix-bottom-gmp-extension-agent23.md). Independent review and external priority pending.

## 1. Absorb the entire staircase of large denominators

Let t_1>...>t_m=b>=0, h_i=n-t_i, S=sum_i t_i, c=binom(m,2), and d=S-mb-c>=0. Assume n>=2t_1+1. Use the preceding exact numerator N_t(q^h,X), and set X_a=q^{j_a} for increasing positive columns. For E*=q^{-j(j+1)/2}B/O_h the preceding alternant identity is

    det E* = q^lambda* prod_a G_(j_a) Delta(X) L / prod_i D_(t_i)(q^h_i),
    lambda*=sum_i h_i^2 + sum_a(j_a^2/2-(n+1/2)j_a),
    G_j={n-1 choose j-1}_q,
    D_t(q^h)=prod_(a=1)^t(q^(n-a)-1)(q^(2a)-1),
    L=det_i,a N_(t_i)(q^h_i,X_a)/Delta(X).

The outer factors of every numerator include the same b factors

    F_b(X)=prod_(a=0)^(b-1)(q^(n-a)-X).

Write Ntilde_i=N_(t_i)/F_b and Ltilde=det Ntilde_i(X_a)/Delta(X). If a selected column exceeds n-b, the original determinant is zero, so assume all columns <=n-b. The Gaussian ratio gives

    G_j F_b(q^j)/prod_(a=1)^b(q^(n-a)-1)
       = q^(bj) {n-b-1 choose j-1}_q.

Put H_i=n-b-(m-i) and define the consecutive Gaussian minor

    P = det_i,a (q^((m-i)j_a) {H_i-1 choose j_a-1}_q).

The exact Gaussian-ratio polynomials in X have decreasing degrees m-i and leading coefficients (-1)^(m-i). Their determinant is Delta(X): the reversal of monomial degrees and the product of leading signs both have sign (-1)^c. Consequently

    P = prod_a {n-b-1 choose j_a-1}_q Delta(X)
          / prod_i prod_(a=b+1)^(b+m-i)(q^(n-a)-1).

This is coefficientwise nonnegative in ordinary q, not merely numerically: Gaussian reciprocity gives
q^((m-i)j){H_i-1 choose j-1}_q = q^(-H_i) q^((n-b)j-j^2+j){H_i-1 choose j-1}_{q^-1}.
After row and column Laurent monomials, the determinant is a standard increasing-row/increasing-column Gaussian Pascal minor at q^-1, which is Laurent TN by the planar Gaussian path network. The original P is a polynomial, so its coefficients are nonnegative.

Substitution gives the new exact identity

    det E* = q^Lambda P Ltilde /
      [ prod_i prod_(a=1)^(t_i)(q^(2a)-1)
        prod_i prod_(a=b+m-i+1)^(t_i)(q^(n-a)-1) ],
    Lambda=lambda*+b sum_a j_a.                                    (1)

There are only S+d denominator factors, versus 2S before absorption; exactly d of the remaining factors have rank-dependent indices. Thus **every consecutive row set** (t_i=b+m-i) has a denominator involving only the bounded indices 2,4,...,2t_1, independent of rank. The argument applies also to E by its positive column factors. No divisibility of individual rational summands is assumed.

## 2. A global discrete Newton basis instead of repeated gap partitions

Use the column-pattern and gap parametrization of the [higher-order note](prefix-bottom-four-tn-agent23.md), with tails now bounded by t_1-b because larger columns give zero. In each gap variable A=q^g, g a nonnegative integer, choose an integer cap s>=0 and the polynomial basis

    F_k(A)=prod_(a=0)^(k-1)(A-q^min(a,s)),  F_0=1.

Every F_k(q^g) is either zero or r^k times a polynomial with nonnegative integer q coefficients. Indeed if k>g and g<s, the factor a=g vanishes; otherwise all knots used have exponent <=g, and q^g-q^u=r q^u[g-u]_q for g>=u. The case g=s and k>s vanishes as well. This permits positive expansions using one global polynomial basis per coordinate, without enumerating all discrete gap regions. The monomial-to-Newton conversion is exact: divide P(A)-P(q^min(k,s)) by A-q^min(k,s) successively, recording the remainders. Equivalently A F_k=F_(k+1)+q^min(k,s)F_k. Each transition polynomial has nonnegative q coefficients and its coefficient sum at q=1 is binom(e,k) for A^e. Caps may differ by coordinate. No positivity of arbitrary Newton coefficients is asserted.

If, for every tail pattern, Ltilde admits a mixed expansion in these bases and powers of r, with all remaining q coefficients nonnegative and total power |alpha|+ell between S+d and J, then (1) gives

    det E* = sum_beta r^beta q^Lambda P_beta(q)/D(q),
    D=prod of the S+d surviving q-integers,
    0<=beta<=J-(S+d),  P_beta in Z_{>=0}[q].

The positive Pascal factor is included in P_beta. By the existing polynomial-part identity, the coefficient at every r^e with e>=J-1 is nonnegative, regardless of n. This uses polynomiality of the entire determinant, not of individual rational terms. In particular one may directly test all r coefficients of each Newton coefficient, with J the largest |alpha|+r-degree of a nonzero term. This is a weaker certificate than a short mixed q/r suffix decomposition, but rank-independent denominator absorption makes its finite completion substantially cheaper.

## 3. Uniform low band for consecutive row sets

For d=0 let K=J-1 and w=K-2 (the interesting case K>=2). The remaining denominator is D=prod_i prod_(a=1)^(t_i)[2a]_q. Write S2=sum_i t_i^2 and

    V = sum_i sum_(a=1)^(t_i)((2a)^2-1)/12,
    R=max(1,t_1/3).

The root bounds from the [two-row proof](prefix-bottom-window-agent23.md) give for the normalized series F=q^Lambda/D with F(1)=1

    q F'/F = mu - sum_(l>=1) b_l r^l,
    mu=Lambda-S2/2, |b_l|<=V R^(l-1).

The q-integer roots give R<=max(1,t_1/3) by the same sine bound, with degrees <=2t_1. Choose integer z>0 with z^2>=Vw and set a0=Rw+z. For i<=w the recurrence
(i+1)f_(i+1)=(mu-i)f_i-sum_(l=1)^i b_l f_(i-l)
implies f_(i+1)/f_i>=a0/(i+1)>0 whenever mu>=w+Rw+2z: the earlier ratios bound the absolute error divided by f_i by Vw/(a0-Rw)<=z. The base i=0 is immediate. Therefore all coefficients through K-1 are positive for F, and nonnegative after multiplication by the nonnegative q-polynomials and r-powers in Section 2.

For feasible ordered columns j_i<=h_i, the function j^2/2-(n+1/2-b)j is decreasing on 1<=j<=n-b. Hence

    mu >= sum_i (3h_i^2/2-(n+1/2-b)h_i)-S2/2.

This lower bound is increasing in n>=2t_1+1: its derivative is mn+m(b-1/2)-2S>0. The first integer N>=2t_1+1 for which it is at least w+Rw+2z is thus a rigorous finite cutoff. The finitely many smaller ranks can be checked by the existing positive Gaussian-convolution certificate, testing all degrees for n<2t_1+1 and through K-1 otherwise. Only E* needs testing, since E is obtained by multiplying positive column monomials. This is a uniform finite-to-infinite implication, conditional only on the stated numerator certificate.

## 4. Status

The identity (1), discrete Newton basis positivity, and cutoff are proved for their stated scope. A small diagnostic with cap 1 certifies the fully supported (2,1,0) numerator where the continuous-gap expansion had failed, but that row set was already covered by the earlier theorem. The later [factorial-Schur basis](prefix-factorial-schur-agent23.md) removes all column-gap variables, completes both (4,3,2,1) and (4,3,2,1,0), and certifies consecutive sixth-row selections. Arbitrary nonconsecutive higher-row sets and extension beyond saturated W prefixes remain open; no new original-problem count.
