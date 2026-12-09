# Fixed-support exponential common-tail exclusion, including zero residues

Agent 71, 2026-12-07. Author-level companion to [weighted residual triples](weighted-residual-triples-agent71.md), [uniform growing-tail obstruction](uniform-common-tail-agent71.md), and [exponential repeated-tail exclusion](exponential-common-tail-agent71.md). No new original-problem count. Independent review and external priority pending.

**Theorem.** Fix any finite set S of permitted common nontrivial cycle lengths. In A26's necessary odd residual-triple collision family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4, N=3L+e+4,

with common multiset rho supported in S and mass C, every collision for sufficiently large even e (depending on S) requires

    C > 2^(e/2)/e^2.

All multiplicities may vary independently with e. No nondegeneracy of the first-order residue J is assumed. The proof also gives a uniform, support-independent structural statement: if the exact second root correction vanishes, then the third cannot vanish for large e. This is not a solution of global odd one-moment injectivity.

## 1. Normalization and uniform analytic estimates

Put a=e+4, y0=1/3, W(y)=y product_{l in rho} F_l(y), F_l(y)=((1+y)/2)^l+(-1)^(l+1)((1-y)/2)^l, d=deg W, T=e+d+8. Write ell_i=(log W)^(i)(y0), K=(2/3)ell_1, H=e+1+2K. The imaginary-root factorization of W (Cayley transform of roots of unity) gives |ell_i| <= (i-1)! 3^i d, and direct differentiation gives

    2+C/3 <= K <= C+2, d<=C+1, T=O(e+K), H=Theta(T).

For the lower derivative bound, an l-cycle contributes l/2-(3l/2)sigma_l/(2^l+sigma_l), sigma_l=(-1)^(l+1); for odd l>=3 the denominator is >=9, and even l contributes >=l/2. For comparability H=Theta(T) also use K=(2/3)W'/W<=2d by the nonnegative coefficients of W.

Use the beta rational functions of the preceding proofs, x=1/L, p_j=E W(1-2V) with beta parameters L+j+1,2L+a-j+1, R_j=r_j p_j/p_0, r_j=product_{i=1}^j (L+i)/(2L+a-i+1). The collision requires

    1-R_1-2R_2 = (3H/4)x g(x),
    R_e+R_(e+3) = (9/8)2^(-e) f(x),
    g(0)=f(0)=1, F=g/f, L0=2^(e+1)H/3,
    L=L0 F(1/L).

We use the uniform bounds proved in the [exponential repeated-tail manuscript](exponential-common-tail-agent71.md), Sections 1–2, valid for arbitrary rho and e>=20:

    L > T 2^e/36 at any collision;
    F analytic on |x|<=r=1/(2^20 T^2), |F|<=M=12*2^20 T.

Consequently, for every fixed n and L>=2/r, the Taylor tail after order n is bounded by 2M r^(-n-1) L^(-n-1). Constants in O notation below are absolute (except explicitly S-dependent arithmetic lattice constants); only finitely many coefficients and fixed derivative orders are involved.

## 2. Higher coefficient theorem

Set lambda_(j,k)=[x^k]log(2^j R_j), q_j=lambda_(j,1)=j(3j+1-2a-4K)/4. For k=1,...,5, the beta contribution [x^k]log(p_j/p_0) is a rational polynomial in a,j,ell_1,...,ell_10, divisible by j and of total degree <=k+1. For fixed j=1,2 its degree is <=k. The binomial contribution is

    ((-1)^(k+1)/k) sum_{i=1}^j [i^k-((a-i+1)/2)^k].

Thus lambda_(j,k)=O(T^k) for fixed j=1,2 and O(e T^k) for j=e,e+3. In the latter case the factor j in the beta polynomial leaves degree <=k in the other factors after extracting j. The binomial sum has j=O(e) terms, each O(T^k).

Here are exact finite algebra details to reproduce the polynomial assertions, not a heuristic fit. Expand E V^i=product_{u=0}^{i-1}(1+(j+1+u)x)/(3+(a+2+u)x) through x^5 for i<=10. Form E(Y-y0)^k=sum_i binom(k,i)(2/3)^(k-i)(-2)^i E V^i, Y=1-2V, and multiply by the complete Bell polynomials B_k(ell)/k!, where B_0=1 and B_(k+1)=ell_1 B_k+sum ell_(i+1) partial_(ell_i) B_k. Terms k>10 cannot contribute through order 5 by the beta central moment recurrence from the earlier manuscript (order at least ceil(k/2)). Sum, then use p'=p(log p)' to compute the logarithm coefficients recursively, and subtract j=0. The [exact standard-library checker](../sims/check_fixed_support_exponential_agent71.py) implements this arithmetic in sparse multivariate rational polynomials; it verifies the stated divisibility and total degrees, and the critical leading homogeneous identity below.

It follows by formal exponentiation that the kth coefficient of 2^j R_j is O(T^k) for j=1,2 and O((eT)^k) for j=e,e+3, k<=5. Division by H=Theta(T) in the definition of g now gives g_k=O(T^k) for k<=4, while f_k=O((eT)^k) (weighted average 8/9,1/9) and h_k=[x^k]F=O((eT)^k) for k<=4 by formal quotient recursion.

## 3. Integer center for arbitrary fixed-support multiplicities

Assume a collision with C<=2^(e/2)/e^2. Then T<=2*2^(e/2)/e^2 for all sufficiently large e. Set c=h_1=g_1-f_1, Z=L0+c, Delta=L-L0. The analytic bound and the root lower bound give F(1/L)=1+O(T^2 2^(-e))=1+o(1), so L0/L=1+o(1). Expansion through order four, using Section 2 and the Cauchy tail, gives

    Delta=O(eT+e^2 T^2/L+e^3 T^3/L^2+e^4 T^4/L^3+T^11/L^4)=O(eT),
    Delta-c=-c Delta/L + O(e^2 T^2/L+e^3 T^3/L^2+e^4 T^4/L^3+T^11/L^4).

In particular

    T |L-Z| = O(e^2 T^2/2^e + e^3 T^2/2^(2e)
                 + e^4 T^2/2^(3e) + T^8/2^(4e)) = o(1).

All logarithmic derivatives ell_i at y0 are additive in the multiplicities of the fixed rational factors F_l; the factor y contributes fixed constants. Thus there is a fixed positive integer Q=Q(S) clearing the denominators of ell_1,...,ell_10 and K, uniformly for all multiplicities. Set H'=QH, a positive integer of order T. The beta and binomial coefficient polynomials through fixed order have rational coefficients independent of the multiplicities (the latter sums are polynomial in j,a by the finite power-sum identities). Therefore there is a fixed integer D=D(S) such that Z has denominator dividing D H' and the second correction D2=h_2-c^2 has denominator dividing D (H')^2. Indeed the only parameter-dependent denominator in g_k is H, f_k have fixed denominator, and h_2=g_2-f_2-c f_1. Enlarge D as needed to clear L0's fixed denominator 3Q. Hence nonintegral Z is at distance >=1/(D H') from any integer L. The preceding o(1/T) error forces Z integral and then L=Z exactly.

## 4. A universal restriction from the second correction

At L=Z, the root equation is exactly F(1/L)=1/(1-c/L). Define Dk=h_k-c^k. Expanding both sides through fourth order and using |c|=O(eT) gives

    |D2| <= O(e^3 T^3/L+e^4 T^4/L^2+T^11/L^3+(eT)^5/L^3).

After division by T^2 this tends to zero under the assumed mass bound, by L>T2^e/36: the potentially largest analytic term is O(T^6/2^(3e))=O(e^(-12)).

Let q=q_e=e(e-7-4K)/4. Then q_(e+3)=q+O(T). Since lambda_(j,2)=O(eT^2), f_1=q+O(T), f_2=q^2/2+O(eT^2), and

    D2=g_2+g_1 f_1-g_1^2-f_2 = -q^2/2+O(eT^2).

Thus |D2|=o(T^2) forces |q|=O(sqrt(e) T). Equivalently |e-4K|=O(T/sqrt(e)+1). As T=O(e+K), for sufficiently large e this implies K=O(e), T=O(e), and K=e/4+O(sqrt(e)). With this improvement the preceding bound on |D2| is exponentially small, whereas any nonzero D2 has magnitude >=1/(D(H')^2)=Omega_S(e^(-2)). Thus D2=0.

In fact the implication D2=0 => T=O(e), K=e/4+O(sqrt(e)) required no support restriction at all.

## 5. Third correction is universally nonzero when the second vanishes

Suppose D2=0 and e large, with arbitrary common tail. By Section 4, T=O(e) and ell_1=(3/2)K=3e/8+O(sqrt(e)). For j=e,e+3, the binomial log-second sum is -e^3/8+O(e^2). The homogeneous degree-three part of the beta log-second coefficient, under a=j=e and ell_1=3e/8, is exactly 3e^3/32, independent of all other ell_i. This follows by the rational polynomial calculation of Section 2 (also from the explicit second log coefficient in the earlier manuscript); the checker verifies this identity symbolically. Since each ell_i=O(e), replacing a,j,ell_1 by those values changes the degree-three polynomial by O(e^(5/2)). Therefore

    lambda_(j,2)=-e^3/32+O(e^(5/2)),
    f_2=q^2/2-e^3/32+O(e^(5/2)).

Using D2=0, g_1=O(e), g_2=O(e^2), f_1=q+O(e), q=O(e^(3/2)), gives

    q^2=e^3/16+O(e^(5/2)),
    |q|=(1/4+o(1)) e^(3/2).

Now lambda_(j,3)=O(e^4), and the third coefficient of the normalized R_j is lambda_3+q_j lambda_2+q_j^3/6. As lambda_2=-q^2/2+O(e^(5/2)) and q_j=q+O(e), this yields

    f_3=-q^3/3+O(e^4).

The exact quotient recursion gives h_2=g_2-f_2-c f_1=c^2, so f_2=g_2-c g_1. Similarly h_3=g_3-f_3-c f_2-c^2 f_1. Hence

    D3=h_3-c^3=g_3-f_3-c g_2=q^3/3+O(e^4).

This is nonzero with magnitude asymptotic to e^(9/2)/192; the sign is the sign of q. This uniform third-correction separation uses only nonnegative polynomial coefficients and the imaginary-root/log-derivative bounds already established for all tails.

At the purported root L=Z with D2=0, expand F(1/L)=1/(1-c/L) through order three. The Cauchy remainder gives |D3|<=O(T^9/L+(eT)^4/L), exponentially small because T=O(e). This contradicts the preceding asymptotic lower bound. The theorem follows.

## Scope and reproducibility

The exact sparse-polynomial checker passed all variable-j and fixed-j degree bounds through order five, j-divisibility, and the universal critical cubic identity. No end-to-end Lean formalization is claimed. The theorem strengthens the older exponent 1/7 for repeated blocks with nondegenerate residue to almost 1/2 for arbitrary independently varying multiplicities on fixed finite support, including J identically zero. The remaining obstacles are growing support or common mass beyond the exponential bound and unrestricted odd one-moment injectivity. This is a companion result, no count increment.
