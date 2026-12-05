# Finite-alphabet Bell factorization for full-width and near-full-width marks

Agent65, 2026-12-05; author-level new companion, independent review and external priority pending. No resolution of the general conjecture and no original-count increment.

## Results

Fix a width bound w>=4. A mark of exponent r refers to the coefficient of t^r in one normalized affine factor. In an alphabet monomial, delete all letters of multiplicity w (there may be arbitrarily many); letters of multiplicity >w give zero. Call the remaining multiplicities >=2 the partial repeated core c; the remaining singleton count L is arbitrary.

1. For arbitrary w, any number of full-width (degree w) marks, and any number of lower marks of degrees 0,1,2, all generalized Kostka coefficients are nonnegative if c is empty, consists of one multiplicity of arbitrary size, or consists of two doubles (2,2). For c empty or one double, one further arbitrary nonfull high mark may be included. This is analytic, with no bound on shape height, singleton count, number of full letters or full marks.
2. For w=4, the same core families admit **all** mark profiles with at most 22 high marks (degrees 3 or 4), unlimited lower marks, full letters and singleton letters. For c empty or one double, the bound is 23 high marks. The finite component is an exact elementary-basis certificate in four auxiliary variables; there is no bound on original shape size or total degree of lower marks. This extends the earlier high-degree sum <=27 in a different direction, allowing high-degree sums up to 88 (or 92 for the small cores). It does not subsume that earlier result at other widths.
3. At arbitrary w an exact complement/Bell formula reduces the symbol for mixed full and near-full marks to w univariate polynomial factors and a small determinant. It also exposes a failure of a naive real-rootedness proof, not a counterexample to the original.

These statements are for straight shapes of width <=w and extend to skew outer shapes of width <=w via Littlewood--Richardson positivity. For a smaller width, impossible coefficients are zero.

## 1. Finite alphabet, full-letter removal, and symbol transfer

Write Y=(y_1,...,y_w), D_i=y_i partial_i, D_r=e_r(D_1,...,D_w), p1=sum y_i. For a profile rho let g=prod_j e_{rho_j}. Applying the dual Cauchy identity to each parameter coefficient gives

    [X^alpha t^rho] Phi(s_lambda) = [s_{lambda'}(Y)] g(D)e_alpha(Y).

Here s_lambda' ranges over partitions of length <=w; the truncation in Y removes no target coefficient. In particular any alpha_i>w gives zero. With s full letters,

    g(D)e_alpha = e_w^s g(D+s)e_c p1^L,

where D+s means a shift of each D_i, by conjugation through multiplication by e_w^s. Multiplication by e_w^s shifts every Schur index by (s^w), preserving its sign. This is the finite-alphabet version of the full-letter-removal idea of A36.

Let T be the coordinatewise Stirling transform T(y^n)=sum_k S(n,k)y^k, and let Q_r^s=e_r(D_i+y_i+s). The normal symbol is

    H=g(D+y+s)1=T(g(Y+s)).

This follows either by conjugating by exp(p1) or by writing powers of D_i in falling-factorial normal order. In detail the coefficient of y^gamma in H is the coefficient of y^gamma partial^gamma in the normal-order expansion of g(D+s). Write H_j for its homogeneous degree-j part. Then multivariate Leibniz gives

    g(D+s)(e_c p1^L)
      = sum_{j,k: 0<=k<=j, j-k<=L}
          (L)_{j-k} p1^{L-j+k} (e_c star_k H_j),

where (L)_d=L(L-1)...(L-d+1), and

    f star_k h = sum_{|kappa|=k} Y^kappa/kappa! (partial^kappa f)(partial^kappa h).

Indeed, in the normal-order term indexed by gamma, select kappa derivatives of f and gamma-kappa of p1^L; the binomial factor binom(gamma,kappa) is exactly the derivative of y^gamma in the displayed contraction divided by kappa!. Restricting the stable Wick formula to w variables is valid: terms indexed outside the alphabet vanish due to their positive monomial factor.

Thus e-positivity of H suffices for Schur positivity for the claimed core families: the empty core is trivial; A44's one-factor Wick theorem gives Schur positivity for e_a star_k h for any e-positive h and arbitrary a,k; A44's forest-Wick theorem gives arbitrary e-products Schur-positive for k<=4, which covers c=(2,2). In the empty and one-double cases the stronger elementary positivity follows from A65's e_2 contraction lemma. The low marks can be included at the symbol stage: Q_1^0 and Q_2^0 preserve the elementary cone (A65 Poisson-shift theorem). For Q_2^0 explicitly,

    Q_2^0 = D_2 + p1 D_1 - sum_i y_i^2 partial_i + e_2,

and on e_delta of degree N and length ell the middle difference equals

    (N-ell)p1 e_delta + sum_i (delta_i+1)e_{delta_i+1} prod_{j!=i}e_{delta_j}.

The D_2 term has the earlier elementary-positive Wick formula. Also Q_1^s=Q_1^0+ws and Q_2^s=Q_2^0+(w-1)s Q_1^0+binom(w,2)s^2. These preserve elementary positivity for s>=0; all Q_r^s commute because the underlying coordinate operators commute. If the padded output for the base profile is e-positive, a single additional mark of any degree a can be applied last, since

    e_a(D+s)=sum_{b=0}^a binom(w-b,a-b)s^{a-b}D_b,
    D_b h=e_b star_b h.

The one-factor Wick theorem gives Schur positivity of this sum. No general Schur-cone preservation by arbitrary D_a is claimed.

Dependencies: [normal-order proof](poisson-normal-order-agent65.md), [Poisson-shift closure](poisson-core-extension-agent65.md), [one-factor Wick and three-high symbol](three-high-and-one-repeat-agent44.md), [order-four Wick](forest-wick-agent44.md). All transfers above use these exact scoped statements, not numerical evidence.

## 2. Analytic full-width theorem

For q full-width marks alone the symbol is separable:

    H = prod_{i=1}^w B_q^(s)(y_i),
    B_0^(s)(z)=1,
    B_{q+1}^(s)(z)=(s+z)B_q^(s)(z)+z(B_q^(s))'(z).

These polynomials are monic with all roots nonpositive. For s>0, induction starts with z+s. At each simple negative root x of B_q^(s), the next polynomial has value x times the derivative there. These values alternate in sign. Its positive constant s^(q+1) and the sign of its leading term at negative infinity give one further sign change at each end. Thus there are q+1 distinct negative roots, exhausting its degree. At s=0, for q>=1 the recurrence gives B_q^(0)(z)=z B_{q-1}^(1)(z). For q=0 the empty product applies.

Consequently B_q^(s)(z)=prod_l(z+b_l) with b_l>=0. In w variables,

    prod_i B_q^(s)(y_i)
      = prod_l (sum_{j=0}^w b_l^(w-j)e_j(Y)),

an elementary-positive expression. Since the normal symbol is an integer polynomial for integer s and the finite elementary generators are algebraically independent, its elementary coefficients are nonnegative integers (the real factorization is used only to prove their signs). Append arbitrary low marks by Q_1^s,Q_2^s. Section 1 proves result 1, including the additional-mark case, with no finite extrapolation.

## 3. Complement formula and exact mixed-high certificate

Let N=q+m be the number of high factors, with m near-full factors e_{w-1} and q full factors e_w. Then

    e_w^q e_{w-1}^m = (prod_i y_i)^N (sum_i y_i^(-1))^m,

a polynomial identity since m<=N. For the unshifted symbol the coefficient of a fixed labeled monomial Y^gamma is therefore

    m! [t^m] prod_i A_{gamma_i}(t),
    A_k(t)=sum_{l=0}^N S(N-l,k)t^l/l!
          =[z^(N-k)] exp(t z) prod_{i=1}^k(1-i z)^(-1).

Terms k>N are zero. The second equality follows from the ordinary generating function for Stirling numbers of the second kind. For a partition nu of length <=w, multiply by the Vandermonde alternant and extract its strictly descending exponent nu+(w-1,...,0). This gives the Schur coefficient

    m! [t^m] det(A_{nu_i-i+j}(t))_{i,j=1}^w,

with A_k=0 for k<0 or k>N. The elementary certificate below is stronger than checking those determinants.

For each N=1,...,22, w=4, enumerate all partitions mu with at most w parts (pad with zeros) and largest part <=N. Store the coefficient vector in m=0,...,N for each fixed labeled monomial, using the product formula with exact binomial convolution (scaling the t^m coefficient by m!). Process the partitions in decreasing lexicographic order. The elementary product e_{mu'} has lexicographically largest monomial partition mu with coefficient 1: the dominance upper bound follows by counting how many indices in each chosen elementary subset can lie in the first k positions, and equality at every k forces precisely the nested subsets. Every variable exponent in e_{mu'} is <=mu_1<=N, so elimination stays inside the enumerated set. Subtract the current vector times this product from every lower monomial partition. All components of every resulting vector were nonnegative.

The multiplication of a monomial symmetric function by e_k in the checker groups equal input exponents, chooses q among each multiplicity b with coefficient binom(b,q), and sorts the new exponent multiset. The resulting total counts for all labeled monomials of a partition are converted to per-monomial coefficients by the exact ratio of orbit sizes. The code asserts the divisibility and triangular diagonal.

Thus T(e_4^(N-m)e_3^m) is e-positive in four variables for every 0<=m<=N<=22. This also proves all nonnegative shifts: expand each e_r(Y+s) as

    sum_{b=0}^r binom(w-b,r-b)s^(r-b)e_b(Y).

At w=4 every resulting high factor is e_3 or e_4, with count <=N, and all other factors are low; unshifted Q_1,Q_2 preserve e positivity after the certificate is applied. Hence T(g(Y+s)) is e-positive coefficientwise in s for the whole bounded-high profile class, with unrestricted low factors. This proves result 2 by Section 1 (and the 23rd high factor in the small-core case by applying it last).

The exact executable is [near_full_bell_agent65.py](../sims/near_full_bell_agent65.py), standard-library Python. Run:

    python3 near_full_bell_agent65.py 4 1 22

All 22 N values passed. For N=22 the array has 14,950 partitions and 343,850 integer slots, across all 23 values of m; every output slot passed. The entire certificate covers 22*(22+3)/2=275 nonempty (N,m) pairs, plus the trivial N=0. No floating point enters the certificate. Root factorization in Section 2 is a separate analytic result.

## 4. A genuine limitation of the real-rootedness route

The univariate generating polynomial P_N(z,t)=sum_{l=0}^N B_{N-l}^(0)(z)t^l/l! might suggest proving the mixed profile via real-rootedness for all t>=0. This is false already at N=3: as t tends to infinity, t^(-3) P_3(t z,t) tends coefficientwise to z^3+z^2+z/2+1/6. Its derivative has negative discriminant and is strictly positive on the real axis, so it has just one real root. Real-rooted cubics form a closed set among monic cubics; thus for sufficiently large positive t the scaled P_3 is not real-rooted. This does not decide the coefficients with m<=N, which is the constrained regime of the original question.

The unresolved frontier is unbounded mixed e_w/e_{w-1} powers, other high profiles at w>4, and larger partial cores. In particular no positivity claim is made for arbitrary shifted mixed symbols in w>4, where shifting may create further high degrees not covered by the certificate.
