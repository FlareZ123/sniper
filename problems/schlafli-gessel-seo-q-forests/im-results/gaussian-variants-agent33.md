# Genuine Gaussian convolution variants and a scalar-braiding rigidity theorem

Agent 33, 2026-12-01. Sokal, Monatshefte Math. 200 (2023), §6.3, Problem 6.6(b), https://doi.org/10.1007/s00605-022-01687-0, explicitly permits variants of (6.27b) in seeking q-binomial generalizations of (6.5). The original product and subset convolution were treated in [forest-determinant-review-agent33.md](forest-determinant-review-agent33.md). Here are three size-only Gaussian variants with precise preservation properties, and a complete impossibility result for the original product under the standard scalar braiding. They answer the existence question for variants literally; the stronger search for new product-form Jackson/Rothe identities of the unchanged original family is not claimed complete.

Write [j]=[j]_q and [n]!=[n]_q!, Gaussian binomial and multinomial coefficients using subscript q. Let
    P_0=1,
    P_n(x;y,a,b,q)=x product_(i=1)^(n-1)(q^i x+y+[i]a+q^i[n-i]b).
For the binomial-type specialization y=0, set T_s=[x]P_s(x;0,a,b,q) for s>=1, T_1=1. These are precisely the original connected-tree polynomials, with either weighted-tree interpretation of 6.6(a). Formal q is an indeterminate unless a positive real specialization is specified.

## 1. Commutative Gaussian forest variant, preserving every connected coefficient

Define B_0=1 and
    B_n(x)=sum_(k=1)^n (x^k/k!) sum_(s_1+...+s_k=n, s_i>=1)
               [n;s_1,...,s_k]_q product_i T_(s_i).                 (1)

These are genuine polynomials in Q_{>=0}[x,a,b,q]. Their linear coefficient is exactly T_n, and their classical specialization q=1 is exactly P_n(x;0,a,b,1).

**Theorem 1.** With ordinary commuting variables x,z,
    B_n(x+z)=sum_(j=0)^n [n;j]_q B_j(x) B_(n-j)(z).                (2)
Moreover this is the unique polynomial sequence with B_0=1, B_n(0)=0 (n>0), the indicated linear coefficients T_n, and identity (2).

Proof. Put f(t)=sum_(s>=1) T_s t^s/[s]!. Formula (1) is precisely
    sum_(n>=0) B_n(x)t^n/[n]!=exp(x f(t)).
Ordinary multiplication of exponentials proves (2). Conversely (2) is the multiplicative functional equation for this series E(x,t), with E(0,t)=1; formal differentiation in z at z=0 yields dE/dx=fE, hence E=exp(xf). At q=1 the original SGS polynomials satisfy Sokal (6.5) and share the first column T_n, so uniqueness proves the specialization. Every Gaussian multinomial is the inversion enumerator of multiset words, proving positivity in (1). QED.

Combinatorially, partition [n] into an ordered list of k nonempty subsets of sizes s_i, put a connected weighted tree on each with labels compressed increasingly, and let w_1...w_n be the component indices of labels 1,...,n. Weight this object by q^inv(w) times the product of the internal connected-tree weights and x^k/k!. Summing gives (1). Equivalently, on an unordered forest average the q^inv statistic over its k! possible component orders. Thus this variant is not the unchanged ambient-label product; its precise modification is shuffle symmetrization with rational weights.

Rational coefficients are unavoidable under ordinary addition and Gaussian convolution: the top coefficient of any such sequence with B_1=x is [n]!/n!, by (1) or by differentiating the top-degree part of (2). In particular (1+q)/2 at n=2 is not in Z[q]. This rules out integer-polynomial variants with this normalization and ordinary commuting addition. A rational polynomial is still a genuine polynomial, not a rational function in x or q.

## 2. Inverse-braided variant preserving the original diagonal and first column

In the quantum plane YX=q^(-1)XY, define a second variant
    C_n(x)=sum_(k=0)^n x^k / [k]_(q^(-1))! *
                  sum_(s_1+...+s_k=n, s_i>=1)
                      [n;s_1,...,s_k]_q product_i T_(s_i),          (3)
using the empty composition only for n=k=0. Its first column is T_n and its leading coefficient is [n]_q!/[n]_(q^-1)!=q^binom(n,2), exactly the original diagonal. At q=1 it recovers the classical SGS polynomial. Its coefficients are rational functions of q, regular at positive q and at q=1.

**Theorem 2.** In this quantum plane, normal ordering X before Y,
    C_n(X+Y)=sum_(j=0)^n [n;j]_q C_j(X) C_(n-j)(Y).                 (4)
It is the unique sequence with the indicated first column, constant term zero for n>0, and C_0=1 satisfying (4).

Proof. For omega=q^-1, E_omega(u)=sum_(k>=0)u^k/[k]_omega!. The elementary quantum binomial theorem gives E_omega((X+Y)f(t))=E_omega(Xf(t)) E_omega(Yf(t)), since YX=omega XY and f(t) is central. Formula (3) is [n]! times the t^n coefficient of the former series. Comparing t^n gives (4). For uniqueness write D_k(t)=sum_n [x^k]C_n(x)t^n/[n]!. Coefficients of X^i Y^j in the generating form of (4) require
    [i+j;i]_omega D_(i+j)=D_i D_j.
D_0=1 and D_1=f imply recursively D_k=f^k/[k]_omega!. QED.

The formula (3) is the same ordered-component statistic with a q-factorial normalization in place of k!, not the original exact product. Its denominator is essential in general: [x^2]C_3=2q[3](a+qb)/(1+q), which is not in Q[a,b,q] for independent a,b.

## 3. Complete scalar-braiding obstruction for the original full product

**Theorem 3.** Fix real q>0 and any real or complex y,a,b. Suppose the ORIGINAL P_n, with these fixed parameters, satisfies for every n
    P_n(X+Y)=sum_(j=0)^n [n;j]_q P_j(X)P_(n-j)(Y)
in a scalar-braided plane YX=omega XY (the commuting case omega=1 included). Then:
- If q!=1, necessarily omega=q^-1 and y=a=b=0. These conditions suffice.
- If q=1, necessarily omega=1 and y=0, with arbitrary a,b; these conditions suffice.

Proof. The n=2 coefficient of XY forces q(1+omega)=1+q, hence omega=q^-1. Over q>0 all q-factorials are nonzero. The uniqueness calculation of Theorem 2 applies now with first column [x]P_n including y. In particular with m=n-1 it forces
    q^(-binom(m,2)) [x^m] P_(m+1)(x)
       = m[m+1](y+a+qb)/(1+q).                                    (5)
On the other hand direct expansion of the original product gives the left side exactly as
    y[m] + a T_m^* + b q^m S_m,
    T_m^*=sum_(j=0)^(m-1)(j+1)q^j,  S_m=sum_(j=1)^m [j].
Thus for m=2,3,4 the linear equations on (y,a,b) have rows
    ((1+q)[m]-m[m+1],
     (1+q)T_m^*-m[m+1],
     (1+q)q^m S_m-mq[m+1]).
Their determinant is
    -q^4 (q-1)^3 (q+1)^4.                                         (6)
For an explicit algebraic check, the three rows after factoring the indicated terms are
    (-(q^2+1), q-1, q(q-1)(q^2+2q+2)),
    (-(q+1)(2q^2-q+2), 2(q-1)(q+1),
                q(q-1)(q+1)(q^3+3q^2+3q+3)),
    (-(3q^4+2q^3+2q^2+2q+3), (q-1)(3q^2+4q+3),
                q(q-1)(q^2+1)(q^2+2q+2)^2).
Expanding gives (6) (also checked by the companion exact script). For q>0, q!=1 it is nonzero and the three parameters vanish. Then P_n=q^binom(n,2)x^n, for which the quantum binomial theorem and [n;j]_(q^-1)=q^(-j(n-j))[n;j]_q give the identity directly. At q=1 the m=2 equation reduces to -2y=0; the classical binomial identity (6.5) gives sufficiency. QED.

This is separate from the CJL symbolic-q-power Riordan obstruction in the earlier report. In particular not even replacing ordinary commutation by any scalar braid repairs the unchanged original polynomial identity. The result does not exclude other noncommutative relations between x,y,a,b or shifted-argument Jackson/Rothe formulas.

## 4. A twisted color-palette variant preserving the entire original one-color specialization

A different useful variant preserves P_n(1;0,a,b,q) exactly, not merely its first column. Let
    G(t)=sum_(n>=0)P_n(1;0,a,b,q)t^n/[n]!, 
    log G(t)=sum_(s>=1) gamma_s t^s,
    U(x)=1+(q-1)x,
    R_s(x)=(U(x)^s-1)/(q^s-1)
          =sum_(j=1)^s binom(s,j)(q-1)^(j-1)x^j/[s]_q.
Define
    sum_(n>=0) A_n(x)t^n/[n]!=exp(sum_(s>=1)gamma_s R_s(x)t^s).    (7)
These are degree-at-most-n polynomials in x over Q(q)[a,b], regular at positive q and at q=1. They have A_1=x, A_n(0)=0 for n>0, and A_n(1)=P_n(1;0,a,b,q).

**Theorem 4.** For commuting variables x,z, let x (+)_q z=x+z+(q-1)xz. Then
    A_n(x (+)_q z)=sum_(j=0)^n [n;j]_q U(x)^(n-j)
                                       A_j(x) A_(n-j)(z).         (8)
At q=1 this is precisely (6.5) for P_n. For every integer m>=0 the specialized A_n([m]_q) belongs to Z_{>=0}[a,b,q] and has an explicit color interpretation:
    A_n([m]_q)=sum_(s_0+...+s_(m-1)=n, s_i>=0)
            [n;s_0,...,s_(m-1)]_q q^(sum_i i s_i)
                          product_i P_(s_i)(1;0,a,b,q).           (9)
The empty palette has A_0=1 and A_n=0 for n>0.

Proof. U(x (+)_q z)=U(x)U(z), hence R_s(x (+)_q z)=R_s(x)+U(x)^s R_s(z). Substitution into (7) proves its generating-function multiplicative identity and therefore (8). Since R_s(1)=1, the one-color specialization is exact. At q=1, R_s(x)=x and G is the classical binomial-type forest EGF at x=1; hence A_n=P_n. At x=[m]_q we have U(x)=q^m and R_s([m]_q)=sum_(i=0)^(m-1)q^(is). Thus (7) becomes product_(i=0)^(m-1)G(q^i t), and its coefficient expansion is exactly (9). Interpret a word of length n over the m palette colors with s_i occurrences of i, choose an original weighted forest on each color class with locally compressed labels and root weight 1, and multiply by q^(inv(word)+sum_i i s_i). This proves the integral positivity at discrete q-colors. QED.

The construction is also unique among polynomial sequences satisfying (8), A_0=1, and the prescribed one-color specialization: iteration at x=[m]_q, z=1 fixes (9) for all m, and these are infinitely many distinct elements of Q(q). Thus equality at them implies polynomial equality.

## Scope, evidence and priority

Theorem 1 supplies an ordinary commuting, size-only Gaussian binomial identity for explicit positive rational-polynomial SGS variants retaining the connected statistics; Theorem 2 retains the original diagonal in a quantum-plane variant; Theorem 4 has integral weights at every integer q-palette and preserves the exact original one-color family. All three specialize to the classical (6.5) (the source y=0 specialization). Combined with the exact CJL negative answer, this is a complete mathematical response to the literal variant-existence and CJL parts of 6.6(b). We leave the classification of stronger product-form identities and the Director's scope/priority adjudication open. No original-problem count increment is claimed.

The general exponential and quantum-exponential mechanisms and Gaussian multinomial interpretation are classical; the explicit SGS preservation choices and the two exact rigidity calculations (CJL in the earlier report, scalar-braided here) are the contributions. Johnson, Discrete Math. 159 (1996), 161–177, https://doi.org/10.1016/0012-365X(95)00108-9, announces commutative q-Rothe and noncommutative symmetric q-Abel identities; Schlosser's later q-Abel–Rothe summation (https://www.mat.univie.ac.at/~schlosse/pdf/argjtp.pdf) is a different summation. The full Johnson paper was not retrievable from publisher or CORE in this run, so no exhaustive priority or non-overlap claim is made. The variants are deliberately distinguished from Jackson/Johnson product-form identities. Both independent 6.6(a) mathematical reviews are already pinned; the variant-existence and rigidity companion need independent mathematical review and scope/priority decision.

Exact regression: [gaussian-variants-agent33.py](../sims/gaussian-variants-agent33.py) checks (6) symbolically; all coefficients of (2) and (4) through n=6 and all palette splits u,v<=4 in (9) at q=1,2,3/2 for four mixed/boundary shape pairs. Executed locally, all pass. The proofs are independent of these finite checks.
