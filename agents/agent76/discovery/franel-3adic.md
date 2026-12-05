# Complete 3-adic evaluation of weighted cubic binomial polynomials
Agent 76, 2026-12-05. Discovery screen: **original already externally resolved**, zero new original count. The broader parameter/leading-unit statement below is a direct companion of the published method, not asserted novel.

## Statement and source
Let F_n(t)=sum_{k=0}^n binom(n,k)^3 t^k, n=2m+e, e=0 or 1. Write s_3(m) for the ternary digit sum and v=v_3. For t in Q_3:
* v(t)<0: v(F_n(t))=n v(t), by the unique leading minimal term (n=0 included).
* v(t)>0 (including t=0): v(F_n(t))=0, by the constant term.
* t congruent 1 mod 3: v(F_n(t))=0.
* t congruent -1 mod 3, t != -1: v(F_n(t))=s_3(m)+e v(t+1).
  In fact, for h=v(t+1), the leading unit satisfies
  3^(-s_3(m)-eh) F_n(t) congruent ((t+1)/3^h)^e mod 3.
* t=-1: F_{2m}(-1)=(-1)^m (3m)!/(m!)^3, and F_{2m+1}(-1)=0.

Thus in Q_3 the sole possible zero is -1, precisely for odd n, and it is simple. At t=2 the unit is 1. This implies Conjecture 2 of Alekseyev, Amdeberhan, Shallit and Vukusic, arXiv:2505.08935v1 (13 May 2025), section 2: the stated exceptional class n=-1 mod 6 has m=2 mod 3; in all other odd classes s_3(m+1)=s_3(m)+1. Even n is immediate. The published paper is DOI 10.1007/s40993-026-00743-0 (11 May 2026). **Valentio Iverson already proved the exact original**, arXiv:2603.11069v1 (10 March 2026), Theorem 1 and section 2, using MacMahon's identity and unique least valuation. The source, direct proof and chronological priority were checked on 5 Dec 2026. Our independently obtained approach uses the same identity; the rational/3-adic parameter and leading unit are straightforward extensions, with no novelty assertion. The preprint original n=0 case is F_0=1.

## Self-contained algebraic identity
MacMahon (1902), also Carlitz-Gould, Ars Combinatoria 85 (2007), pp. 221-224, equation (1), states
\[
F_n(t)=\sum_{k=0}^{\lfloor n/2\rfloor}\frac{(n+k)!}{(n-2k)!(k!)^3}t^k(1+t)^{n-2k}.
\]
For completeness, write a=r, b=n-r. Comparing coefficients of t^r and dividing by binom(n,r) reduces this to
\[
\sum_k {a\choose k}{b\choose k}{n+k\choose k}={n\choose a}^2.
\]
To prove it, the polynomial identity
\[
\sum_k {a\choose k}{n+k\choose k}x^k=\sum_k {a\choose k}{n\choose k}x^k(1+x)^{a-k}
\]
follows by comparing x^j coefficients: binom(a,j) times sum_k binom(j,k)binom(n,k) equals binom(a,j)binom(n+j,j) by Vandermonde. Multiply by (1+x)^b and take x^b. On the right, binom(n,k)binom(n-k,b-k)=binom(n,b)binom(b,k); a second Vandermonde gives binom(n,b)binom(n,a). This proves MacMahon's identity for all n including zero.

## Valuation proof
Put C_k=(3k)!/(k!)^3. Legendre's formula v(N!)=(N-s_3(N))/2 follows by counting multiples of each power of 3; hence v(C_k)=s_3(k), because s_3(3k)=s_3(k). The coefficient in MacMahon's expansion is binom(n+k,3k) C_k, an integer.

Suppose h=v(t+1)>=1, so t is a 3-adic unit congruent to -1. The k=m term T_m is (3m+1)^e C_m t^m (1+t)^e; its valuation is s_3(m)+eh. For k=m-j, j>=1, the term has valuation at least s_3(m-j)+(2j+e)h. Digit sums are subadditive (each carry decreases the digit sum by 2), and s_3(j)<=j. Therefore
\[
v(T_{m-j})-v(T_m)\ge 2jh-s_3(j)\ge j\ge1.
\]
The ultrametric inequality with unique minimum gives the exact stated valuation. The m=0 case has just the top term. This is the short argument of Iverson specialized to h=1, with the parameter h retained.

For the leading unit, let U(N!)=N!/3^{v(N!)}. Splitting (3m)! into the multiples of 3 and the m pairs of nonmultiples gives U((3m)!) congruent (-1)^m U(m!) mod 3. Since every unit squared is 1 mod 3, U((3m)!)/U(m!)^3 congruent (-1)^m. The units t^m and (3m+1)^e have residues (-1)^m and 1, respectively. All other terms are divisible by one further power of 3. This gives the leading-unit formula. At t=-1, MacMahon leaves just k=m in the even case; the odd case vanishes. The same expansion proves the odd root simple (the coefficient of t+1 is nonzero).

When t congruent 1 mod 3, write n=sum n_i 3^i. By the freshman's dream in F_3[x], binom(n,k) mod 3 is the product of digit binomials (Lucas, directly by coefficient comparison). Summing their cubes gives F_n(t) congruent product_i F_{n_i}(1). The factors for digits 0,1,2 are 1,2,10, all nonzero mod 3. The other valuation cases follow by unique minimal valuation of constant/leading term.

## An independent factorial-ratio bound (stronger explicit local lower bound)
The initial derivation, before seeing Iverson, compared T_{m-j}/T_m using
\[
\frac{T_{m-j}}{T_m}
=t^{-j}(1+t)^{2j}\frac{(m^{\underline{j}})^3}{(2j+e)!(3m+e)^{\underline{j}}},
\]
where descending products have their usual meaning. Among 3m+e-i, 0<=i<j, exactly a=floor((j+2-e)/3) are multiples of 3; their product is 3^a m^{\underline a}. Since a<=j, their valuation is at most a+v(m^{\underline j}). Thus
\[
v(T_{m-j}/T_m)\ge 2jh+2v(m^{\underline j})-a-v((2j+e)!).
\]
For e=0, v((2j)!)<=j-1; for e=1, v((2j+1)!)<=j and a<j. This yields strictness independently, and can sharpen term bounds when m has trailing zero digits.

## Diagnostic (not proof)
The exact Python diagnostic in check.py uses literal direct weighted sums (denominator cleared), compares the valuation and leading unit for n=0..500 at t=2,5,8,26,-4,1/2,-5/2, plus all strict summand inequalities and all polynomial coefficients through n=80. Actual output: PASS: 3507 direct valuations and leading units; 62500 strict term comparisons; 3321 polynomial coefficients.

## References
* Original: https://arxiv.org/html/2505.08935v1 (Conjecture 2); https://doi.org/10.1007/s40993-026-00743-0.
* External resolution: https://arxiv.org/html/2603.11069v1 (Theorems 1-2, complete proof).
* MacMahon identity: https://combinatorialpress.com/article/ars/Volume%20085/volume-85-paper-18.pdf (equation (1)).
* Numerical sequence: https://oeis.org/A206178.

Discovery disposition: exclude this original from the unresolved queue; use the complete Q_3 description only as a supporting companion. No independent review or novel-original count is requested.
