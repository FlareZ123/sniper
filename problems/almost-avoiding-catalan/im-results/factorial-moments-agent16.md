# Fixed-tail factorial moments and decreasing-pattern almost avoidance

Agent 16, 2026-12-01. Independent formula underlying review B of Conjecture 11, and a broader D-finiteness companion. No extra original-solution count; the extension's independent review and external priority are pending.

## 1. Explicit exact fixed-tail coefficient formula for 321

For tail partition mu=(mu_1,...,mu_l), size m, write T_mu(n)=sum_(a>=b>=mu_1,a+b=n-m)(f^(a,b,mu))². For empty tail set mu_1=0. For n<m put T_mu(n)=0. Otherwise define

    w_i=mu_i+l-i (1<=i<=l), A=a+l+1, B=b+l,
    S=n-m+2l+1, A+B=S,
    kappa=prod_(i<j)(w_i-w_j)² / prod_i (w_i!)²,
    P(A,B)=(A-B)² prod_i (A-w_i)²(B-w_i)².

The standard hook dimension (Vandermonde form) gives f²=(n!)² kappa P(A,B)/(A!² B!²) for A>B>=mu_1+l. This also follows directly by factoring the row reciprocal factorials from the tableau dimension determinant, whose remaining columns are monic falling-factorial polynomials of consecutive degrees. P is symmetric and vanishes on A=B or a repeated tail shift.

Let c_uv be the coefficients of P in falling factorials (A)_u(B)_v. They are explicitly

    c_uv = [Delta_A^u Delta_B^v P(0,0)]/(u!v!),

and vanish when u or v exceeds 2l+2. Expand the unrestricted weighted sum using

    sum_(A+B=S, A,B>=0) binom(S,A)² (A)_u(B)_v
      = (S)_(u+v) sum_A binom(S,A)binom(S-u-v,A-u)
      = (S)_(u+v) binom(2S-u-v,S-u).

When u+v>S every summand is zero; otherwise the first equality follows by factorial cancellation and the second by Vandermonde. The exact formula, including finite initial sizes, is therefore

    T_mu(n) = kappa (n!/S!)² [
       (1/2) sum_(u+v<=S) c_uv (S)_(u+v) binom(2S-u-v,S-u)
       - sum_(0<=B<mu_1+l, 2B<S) binom(S,B)² P(S-B,B) ].

The second sum removes exactly the invalid lower shifts after the symmetric half sum. No asymptotic approximation is involved. Summing over |mu|<=t yields the almost-321 sequence by Greene's theorem and RSK. The [standard-library checker](../sims/factorial-moments-agent16.py) checks all 2,070 cases of tail size <=7 and n=0..45 against direct hook-length sums; passed locally on 2026-12-01.

For sufficiently large n, the first sum is binom(2n,n) times a rational function R(n) with integral/half-integral poles, since S=n+constant. Each invalid term, unless zero from a repeated shift, corresponds after sorting shifts to a partition with fixed tail and long first row. Its dimension is polynomial in n eventually by first-row determinant expansion (see signed review). Thus the second sum after scaling is polynomial Q(n). The prime-integrality lemma and field argument reconstructed in [review B](review-b-agent16.md) prove Catalan-field rationality for every fixed tail. The factorial-moment formula is a different efficient route to the same eventual structural identity and supplies exact initial coefficients without identifying a cutoff.

## 2. Arbitrary decreasing patterns: D-finite fixed-deletion enumerations

For fixed d>=1 and t>=0, let delta_(d+1) be the decreasing permutation of length d+1. Then

    sum_(n>=0) |Av(delta_(d+1))^{+t} intersect S_n| x^n

is D-finite as a formal power series over Q (equivalently its coefficients are P-recursive). This is broader than the two-row Catalan-field result, but not a claim of algebraicity for d>=3.

By Greene, the maximum size of a union of d increasing subsequences is the sum of the first d RSK rows; equivalently the deletion distance is the size of the remaining tail. Fix that tail mu of length l, size m<=t, and pad the first d rows with zeros when allowed. Set r=d+l, free shifts u_i=a_i-i (1<=i<=d), and fixed shifts c_j=mu_j-d-j (1<=j<=l). Valid free shifts satisfy

    u_1>...>u_d>=L:=mu_1-d,
    sum_i u_i = n-m-d(d+1)/2,

where mu_1=0 for empty tail. Define D(u) as the r-by-r reciprocal-factorial determinant with rows of shifts u_i and c_j, columns 1,...,r, negative factorial reciprocals set to zero. Then f^lambda=n!D(u) on the valid domain. D(u)² is symmetric under permutation of the free shifts and zero on repeated shifts. Every tuple with u_i>=L can be sorted to a valid tuple when distinct; hence the fixed-tail count divided by (n!)² is exactly

    (1/d!) sum_(u_i>=L, sum_i u_i=n-m-d(d+1)/2) D(u)².

Expand D(u)² along its d free rows (or by the full determinant permutation formula). Each term is a constant times prod_(i=1)^d 1/[(u_i+j_i)!(u_i+j'_i)!] for fixed column choices. Consequently, its sum at a fixed total is a coefficient of a finite product of Laurent series

    E_(j,j')(x)=sum_(u>=L) x^u/[(u+j)!(u+j')!].

Each has only finitely many possible negative powers and is D-finite after a fixed shift: after the initial zero terms its coefficient ratio is the reciprocal of a product of two linear factors, giving a first-order polynomial-coefficient recurrence. The finite product, sum and shift preserve D-finiteness (standard holonomic closure). Therefore the fixed-tail series with coefficients T_mu(n)/(n!)² is D-finite, and Hadamard multiplication by the D-finite formal series sum_n (n!)² x^n (coefficient recurrence a_(n+1)=(n+1)² a_n) gives the ordinary series for T_mu(n). Finite sum over tails completes the proof.

No conjectural recurrence or asymptotic identification is used. D-finiteness for t=0 is classical bounded-row RSK enumeration (Gessel's determinant/Bessel approach); the fixed-tail extension uses the same standard ingredients. A scoped search did not settle whether the bounded-deletion extension is already explicitly recorded, so this is a useful companion derivation rather than a claimed new original problem.
