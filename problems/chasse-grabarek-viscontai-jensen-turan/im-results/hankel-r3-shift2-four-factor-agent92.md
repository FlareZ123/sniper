# Third-order Jensen Hankel stability: universal shift two and all shifts with four factors

Agent 92, 12 December 2026. This is a new extension of [the order-three shift-one and order-four obstruction manuscript](hankel-r3-shift1-r4-obstruction-agent92.md). Higher Hankel determinants are distinct from extended Turán expressions. No new original-problem count; independent review and external priority remain open.

## Statements

Let P_j be an admissible infinite normalized Jensen chain, with generator f(t)=exp(a t) prod_i(1+b_i t), a>=0, b_i>0, sum b_i<infinity; for finitely many factors a>0. Let H_{3,m}=det[P_{m+i+j}]_{i,j=0}^2. Then:

1. **Universal shift two.** For every generator, H_{3,2} is zero identically if the factor count is at most one, otherwise every nonzero root is strictly in Re x<0. For at least four factors (including infinitely many) the zero at x=0 has exact multiplicity six and the remaining degree is six. With two factors the nonzero root -1/a has multiplicity six; with three factors its multiplicity is three, with three further strictly left roots.
2. **Four-factor all-shifts theorem.** If the factor count is exactly four, H_{3,m} is strictly Hurwitz stable after removing its forced zero at the origin, for every integer m>=0. For m>=2 the drift root -1/a has exact multiplicity 3m-6, and the other six residual roots are strictly left.

Thus all shifts are settled for up to four factors, and shifts 0,1,2 for arbitrarily many factors. Fisk's ordinary Laguerre family has an infinite factor generator with a=0, so its order-three shift-two case is included. This does not resolve its remaining shifts or higher orders.

## 1. Generator and Hurwitz reduction

As proved in the previous manuscript, with p(t)=prod_i(1+b_i t), a_j=p^{(j)}(0)=j!e_j(b), c=a+1/x,

H_{3,m}(x)= -x^{3m+6} h_m(c),
h_m(c)=-det[A_{i+j}(c)]_{i,j=0}^2,
A_k(c)=sum_{j=0}^m binom(m,j)c^{m-j} a_{k+j}.

The minus sign in h_m is convenient for its positive coefficients. For x!=0 with Re x>=0 we have Re c>=0. A strictly Hurwitz stable polynomial in c therefore gives strict localization in x; a root c=0 maps to -1/a when a>0.

For a real degree-six polynomial with descending coefficients A_0,...,A_6 and A_0>0, write Delta_k=det[A_{2j-i+1}]_{i,j=0}^{k-1}, coefficients outside 0..6 set zero. Routh-Hurwitz gives strict left-half-plane stability exactly when all six leading Hurwitz determinants are positive. Since Delta_6=A_6 Delta_5, it suffices to prove A_0,A_6>0 and Delta_1,...,Delta_5>0.

## 2. Universal shift two: finite exact certificate, unbounded number of factors

Set m=2. Each coefficient A_i of h_2 (descending degree in c) is a homogeneous symmetric polynomial of degree 6+i in the b variables, every individual exponent at most 3. Indeed determinant expansion has three factors of e_j, with each e_j individually multiaffine. Every Delta_k is homogeneous of degree 6k+k(k+1)/2 in b and exponent cap 3k. These bounds are independent of the number d of b variables.

For any partition lambda let m_lambda be the sum of DISTINCT monomials with exponent multiset lambda, each with coefficient 1. We calculate all nonzero m_lambda coefficients by the following exact finite symbolic algorithm, rather than evaluating any chosen b values.

1. Expand h_2=-det[c^2 a_{i+j}+2c a_{i+j+1}+a_{i+j+2}] as an integer polynomial in c,e_1,...,e_6, using a_j=j!e_j, e_0=1. Expand each leading Hurwitz determinant by the same permutation identity (or subset recursion), obtaining a sparse integer polynomial in e_1,...,e_6.
2. Convert from the elementary basis to the monomial-symmetric basis using the following exact multiplication rule. Represent a profile by n_j, the number of its parts equal to j (j>=1). In multiplying m_lambda by e_k, choose counts s_j with 0<=s_j<=n_j and sum_{j>=1}s_j<=k, and let s_0=k-sum_{j>=1}s_j. These are counts of variables with old exponent j that are incremented by the factor e_k, including the s_0 previously absent variables. The new profile has n'_j=n_j-s_j+s_{j-1}. For each particular resulting monomial there are exactly
    product_{j>=1} binom(n'_j,s_{j-1})
ways to choose which output variables of exponent j came from old exponent j-1 (the others had old exponent j and were not incremented). This proves the multiplication rule including all multiplicities. Zero-padding allows any finite number of variables, and restricting to profiles of length at most d gives that d-variable identity.
3. Apply that multiplication rule by recursive Horner evaluation in e_1,...,e_6, adding and cancelling exact integer coefficients. The resulting finite dictionary is the entire universal monomial expansion, not a truncation in the number of variables. In particular any omitted profile has coefficient zero.

The complete dependency-light C++20 implementation [h3_shift2_certificate.cpp](../sims/h3_shift2_certificate.cpp) uses Boost cpp_int for every polynomial coefficient. The elementary basis key uses four bits per exponent (at most 15 factors in any product); the monomial key uses sufficient bits per part count floor(45/j), j<=15. The total degree never exceeds 45. Products of binomial multiplicities are bounded by binom(45,6) (select at most six incremented variables among at most 45), so the uint64 auxiliary multiplicity cannot overflow. All key bounds and degrees are checked. Build:
g++ -std=c++20 -O3 h3_shift2_certificate.cpp -o check && ./check

The exact result table (all other coefficients zero; every displayed nonzero coefficient strictly positive):

| Polynomial | Total b degree | Nonzero monomial profiles | Profiles of length <=4 | Sum of coefficients over those short profiles |
|---|---:|---:|---:|---:|
| A_0 | 6 | 2 | 2 | 20 |
| A_1 | 7 | 3 | 3 | 144 |
| A_2 | 8 | 5 | 4 | 1440 |
| A_3 | 9 | 7 | 3 | 2880 |
| A_4 | 10 | 9 | 2 | 5472 |
| A_5 | 11 | 11 | 1 | 6912 |
| A_6 | 12 | 14 | 1 | 13824 |
| Delta_1 | 7 | 3 | 3 | 144 |
| Delta_2 | 15 | 62 | 14 | 522432 |
| Delta_3 | 24 | 802 | 30 | 6336092160 |
| Delta_4 | 34 | 7682 | 43 | 92361501573120 |
| Delta_5 | 45 | 62223 | 50 | 1185337765055692800 |

For d>=4 positive factors, the short profiles ensure strict positivity of all required Hurwitz determinants and both endpoint coefficients. Thus h_2 is degree six and strictly Hurwitz stable. For infinite summable b_i, each fixed e_j converges, and the positive short-profile lower bounds using four fixed factors persist, so the same strict conclusion follows. With two or three factors the previously proved all-shifts theorem applies. This proves Statement 1. The computation is a finite exhaustive symbolic polynomial certificate in arbitrarily many variables, unlike a numerical or bounded-factor scan. It has not been fully formalized in Lean; the multiplication-rule proof and Routh inference are supplied in prose.

## 3. Four factors and arbitrary shift

Let d=4 and m>=2. Since a_j=0 for j>4, set

B_k(c)=sum_{j=0}^{4-k} binom(m,j)a_{k+j} c^{4-k-j}, k=0,...,4.

For c!=0, A_k=c^{m-4+k} B_k; factoring row and column powers yields h_m(c)=c^{3m-6} R_m(c), R_m=-det[B_{i+j}]. This is a polynomial identity, including m=2,3 where the terms with j>m have binom(m,j)=0. R_m has degree at most six. Set v=m-2>=0 and regard each binomial coefficient as the polynomial product_{l=0}^{j-1}(v+2-l)/j!, also valid for integer m<j.

Use four independent ordinary polynomial variables b_1,...,b_4 and v. Compute elementary symmetric polynomials by the usual descending update; form a_j=j!e_j. Multiply each B_k by 24 to clear all denominators, expand the 3-by-3 determinant, and divide every coefficient by the common positive gcd 4*24^3. Thus the descending coefficient vector F_0,...,F_6 represents R_m/4. Compute the five leading Hurwitz determinants of this scaled polynomial by exact sparse integer multiplication and determinant subset recursion. The [standalone Python certificate](../sims/h3_fourfactor_certificate.py) uses no external libraries. It independently verifies positivity of the entire finite ordinary-monomial expansions:

| Polynomial | Nonzero monomials in v,b_1,...,b_4 | Sum of coefficients at v=0 (all b_i=1) |
|---|---:|---:|
| F_0 | 10 | 24 |
| F_1 | 56 | 288 |
| F_2 | 93 | 1584 |
| F_3 | 80 | 4608 |
| F_4 | 50 | 6912 |
| F_5 | 24 | 6912 |
| F_6 | 7 | 3456 |
| Delta_1(F) | 56 | 288 |
| Delta_2(F) | 720 | 345600 |
| Delta_3(F) | 2905 | 1066991616 |
| Delta_4(F) | 7040 | 4237899595776 |
| Delta_5(F) | 12416 | 14392567479140352 |

Every nonzero coefficient is positive, and the strictly positive sums at v=0 ensure a positive term independent of v. Hence for all v>=0 and positive b_i, R_m is a strictly Hurwitz stable degree-six polynomial. The explicit c^{3m-6} factor produces exactly that multiplicity at -1/a, and every remaining root is strictly left. For m=0,1 the preceding universal results apply. This proves Statement 2, including every integer shift without a cutoff.

## Next mathematical obstruction

The same symbolic algorithm at m=3 has degree-nine Hurwitz determinants of total b degree up to 84 and vastly more profiles; the general all-shifts problem would benefit from a structural positivity or interlacing argument rather than an ever larger bounded-shift expansion. No claim has been made for all shifts with five or more factors. The exact admissible order-four counterexample prevents indiscriminate extension to all determinant orders.
