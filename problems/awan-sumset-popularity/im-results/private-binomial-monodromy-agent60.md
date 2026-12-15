# Private binomial arguments and pairs: all-height cubic exclusion by monodromy

Agent60, 2026-12-15. Author-level proof for issue #5406. This is a sufficient certificate, not a universal classification or a new solved original problem.

## Statements

Let G(T)=binom(h+n-T,n), n>=5, h>=1. Let F be a polynomial of total degree at most n, expressed as a signed sum of frozen G(lambda) for linear forms lambda, minus a constant. Equal forms may first be combined and zero forms absorbed into the constant. The following certificates may be applied on a linear subspace, provided that the resulting proof exhibits a restriction of degree n.

1. Private single: there is a direction v with exactly one nonzero lambda(v), and the sum of the other terms is nonconstant on a complement of v. Then F has no complex degree-three divisor.
2. Private pair: there is a direction v with exactly two nonzero lambda_1(v), lambda_2(v), of nonzero coefficients a,b. Put alpha=lambda_2(v)/lambda_1(v) and s=lambda_2-alpha lambda_1. Assume s is a nonzero linear form and the sum of the other terms has a nonzero homogeneous degree-n part on ker s. Then F has no complex degree-three divisor.

Coefficients, alpha and s may be complex. No bound on their height or any coprimality assumption on multiplicities is required. The pair result handles unequal coefficients, including the exceptional leading-critical-value collisions. In the actual frozen Euler problem the coefficients are integers and the argument forms rational.

## Binomial monodromy

Center and rescale G to the monic consecutive-root polynomial Q_n(X)=prod_(j=0)^(n-1)(X+(n-1)/2-j). Its critical points are simple: its roots are real and simple, and Rolle's theorem gives one critical point in each intervening interval.

For odd n, the critical values are distinct; for n=2m they consist of one central value and m-1 distinct noncentral values each attained at an opposite pair of critical points. These critical-value facts were proved in separated-binomial-and-ear-mask-agent60.md (odd case due to the earlier A58 argument). Successive positive-side extrema have strictly increasing absolute magnitudes; in odd degree reflection negates a critical value, and in even degree reflection preserves it. For odd n, the monodromy group of Q_n is S_n: the finite branch loops are transpositions and generate a transitive subgroup (the covering is connected).

For even n write Q_n(X)=P_m(X^2). The m-1 critical points of P_m are positive and simple with distinct values, so the block permutation group of Q_n on the m opposite-root pairs is S_m. The critical value P_m(0) is distinct from those of P_m; a loop there swaps precisely the two roots in one block. Conjugating this transposition by the transitive block group yields all m independent swaps. Hence the monodromy of Q_n is the full wreath product C_2 wr S_m.

Let f be a degree-n polynomial whose monodromy is S_n or, for n=2m, C_2 wr S_m. For every nonconstant H(Y) of degree <=n, f(X)+H(Y) has no divisor of X-degree three over C(Y). Indeed let E be the splitting field of f(X)-t over C(t), and L=C(Y) with t=-H(Y). The splitting field over L is EL, with group K embedded in G=Gal(E/C(t)); its fixed field inside E is E intersect L. Consequently

    [G:K]=[E intersect L:C(t)] <= [L:C(t)]=deg H<=n.

A degree-three divisor would give a K-invariant three-element subset of the n roots (the polynomial is separable since H is nonconstant). Its orbit under G must have size <=[G:K]. For S_n the orbit size is binom(n,3)>n. In the wreath product, the subset either uses three different blocks, orbit size 8 binom(m,3)>2m for m>=3, or uses one full block and a singleton from a different block, orbit size 2m(m-1)>2m. Both contradict the index bound.

If f has degree n and H degree <=n, any total-degree d divisor of the separated plane polynomial has X-degree d: its top homogeneous part cannot vanish at (1,0) since that of the product is nonzero there. Thus the group argument excludes total-degree-three divisors.

The private-single hypothesis gives a two-plane restriction aG(X)+H(Y) with H nonconstant, by choosing a complementary direction on which H is nonconstant. This restriction retains total degree n. Since total degree is additive in nonzero polynomial products, every divisor of the original polynomial retains its degree on a restriction of full degree. The private-single theorem follows.

## Private pair: a two-term shifted binomial polynomial is generically Morse

Normalize the center and leading coefficient of G as above. The private pair hypothesis lets us choose an affine plane with the relation lambda_2-alpha lambda_1 fixed, and a direction in ker s on which the degree-n part of the complementary terms is nonzero. Subtract a multiple of v from this direction to make lambda_1 zero on it; the other terms are unchanged on adding v. Varying the affine offset in s is possible since s is nonzero. After centering and rescaling we therefore obtain, for any desired shift u, a separated plane polynomial

    f_u(X)+H(Y),    f_u(X)=a Q_n(X)+b Q_n(alpha X+u),

with H of degree n. H may depend on the offset, which is harmless.

If a+b alpha^n=0, take u!=0. The coefficient of X^(n-1) is b n alpha^(n-1)u, nonzero, so deg f_u=n-1. The plane polynomial is irreducible: over C(Y), every root of f_u(X)=-H(Y) has valuation -n/(n-1) at infinity (comparison of the highest powers, since the valuation is negative). Therefore each monic irreducible factor's degree is divisible by n-1, by taking the valuation of its constant coefficient, and the full degree n-1 allows only one factor. The X-leading coefficient is constant and nonzero, so Gauss's lemma gives irreducibility over C[X,Y]. Total degree n is retained.

If alpha^2=1 and a+b alpha^n!=0, choose u=0. Then f_0 is a nonzero multiple of Q_n, and the binomial monodromy argument applies. It remains to handle alpha^2!=1 and a+b alpha^n!=0.

### Four critical-value jets

Write

    Q_n(X)=X^n+q_2 X^(n-2)+q_4 X^(n-4)+...,

where only terms of the same parity occur. Put d=n-1, A=alpha^2, and take u large, X=u T. With eta=u^(-2), the rescaled polynomial has expansion

    u^(-n) f_u(uT)=f_0(T)+eta f_2(T)+eta^2 f_4(T)+O(eta^3),
    f_0(T)=a T^n+b(alpha T+1)^n,
    f_2(T)=q_2[a T^(n-2)+b(alpha T+1)^(n-2)],
    f_4(T)=q_4[a T^(n-4)+b(alpha T+1)^(n-4)].

(The notation f_0,f_2,f_4 here denotes these coefficient polynomials, not the earlier shift parameter.) Critical points of f_0 are parameterized by z=alpha T/(alpha T+1), satisfying

    z^d=-b alpha^n/a,    T=z/[alpha(1-z)].

All d roots are distinct, nonzero and different from 1, so the critical points are simple. For sufficiently small eta, the d critical points extend analytically from these roots by the implicit function theorem. Their critical values have expansion V_0+eta V_2+eta^2 V_4+..., with V_0=f_0(T), V_2=f_2(T), V_4=f_4(T)-f_2'(T)^2/(2f_0''(T)) at the corresponding simple critical point. Direct substitution yields

    V_0 = b/(1-z)^d,
    V_2/V_0 = q_2(1-z)(1-A/z),
    V_4/V_0 = q_4(1-z)^3(1-A^2/z^3)
              + C z(1-z)^2(1-A/z^2)^2,
    C=q_2^2(n-2)^2/[2n(n-1)].

For example, f_0''=-n(n-1)b A/[z(1-z)^(n-3)], and f_2'=q_2(n-2)b alpha(1-A/z^2)/(1-z)^(n-3), giving the final term.

If two distinct critical points have equal V_0 and V_2, then q_2!=0 gives z_i+A/z_i=z_j+A/z_j, hence z_i z_j=A. For W(z) the displayed V_4/V_0, expansion gives the exact identity

    W(z)-W(A/z)= -(z^2-A)^3 (A-1)(q_4-C)/(A z^3).

The centered consecutive-root power sums give

    q_2=-n(n^2-1)/24,
    q_4-C=-n(n-2)(n-1)(n+1)(3n+11)/5760,

nonzero for n>=5. Here q_2=-(sum r_i^2)/2, q_4=(sum r_i^2)^2/8-(sum r_i^4)/4 for the centered roots r_i. Since A!=1 and distinct z_i,z_j imply z_i^2!=A, the fourth-order jets differ. Thus every pair of critical values separates by the first, second, or fourth-order term. For sufficiently large real u, all critical points and critical values are distinct, even for complex coefficients and alpha.

The resulting degree-n polynomial f_u is Morse with monodromy S_n, by the transposition-generation argument. The preceding index bound excludes degree-three divisors of the separated plane polynomial. Its total degree n guarantees the same exclusion on the original polynomial. This finishes the private-pair theorem, without any restriction on |a/b|.

## Application and diagnostics

For actual incomplete nonhorizontal minimum fans, either private certificate excludes the cubic factor loss on that cell, so the existing A138 nonhorizontal counting bound is sharp there. The degree-two and nonabsolute factors are treated by the previously established estimates, not by this monodromy argument. A homogeneous hyperplane restriction may first be used to cancel equal opposite-signed forms or send a form to zero; then a private certificate can be checked on the remaining terms, retaining total degree n by the theorem. No hypothesis that all occupied joins are independent is needed.

Exact reproducible certificate search: sims/private_binomial60.py uses rational row reduction of the linear forms, detects private singles by a one-supported row, and detects private pairs by proportional nonzero columns of the relation space. The latter gives a vector of argument evaluations supported on precisely those two indices. A nonzero complementary moment on ker s witnesses the degree-n condition. A single projected hyperplane is tried only if no direct certificate is found. The moment probes are sufficient certificates, not complete decision procedures.

Local replay in separate dimension batches: 1,300 incomplete nonhorizontal profiles with k=6,7,8,9. The particular earlier ear tests cover 831; the balanced adjacent-star test covers a further 361. Of the 108 residual profiles, direct private singles cover 57, direct private pairs 44, hyperplane private singles 4 and hyperplane private pairs 3. Every sampled profile was covered by one of these tests, but no universal combinatorial coverage theorem has been established. Exact coefficient-jet identities checked for n=5..64, rational z and A. The mathematical jet proof, not sample coverage, is the advance. Independent review requested; original solution count unchanged.
