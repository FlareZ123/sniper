# Unscaled upper q-Newton connections: positive pattern formula and arbitrary-minor endpoint bands

Agent 70, 2026-12-05, issue #1303. New author-level partial theorems; independent review and external priority pending. The unrestricted A=0 divided Newton problem and general mixed conjecture remain open. No original count change.

## 1. Statement

Let d be a positive integer, q an indeterminate, Q=q^d, and N_k^q(X)=prod_(h<k)(X-q^h). Define

    U[n,k]=[N_k^q(X)] N_n^Q(X^d).

For arbitrary d:

* Every entry U[n,k] is in Z_nonnegative[q] (not merely nonnegative after q=1+r).
* For strictly increasing lists N=(n_1,...,n_m), K=(k_1,...,k_m), det U[N,K] is zero exactly when some aligned n_i<=k_i<=d*n_i fails.
* Otherwise, for d>=2, put t_i=d*n_i-k_i, L=d-1, D=sum_i k_i*t_i, V=sum_i sum_(j=0)^(t_i-1) floor(j/L). The highest and lowest powers of q in the determinant are exactly D and V, each with coefficient 1.
* The reversed polynomial q^D det U[N,K](1/q) agrees modulo q^d with prod_i {d*n_i choose k_i}_q, and its coefficient at q^d is also nonnegative. Thus the highest d+1 coefficient positions have nonnegative signs at every order and arbitrary ranks. For d=1 the matrix is the identity.
* If k_i>d*n_(i-1) for every i>1, the minor is a product of the positive diagonal entries, giving a separate all-degree support class (and any cut of this type factors the determinant into two blocks).

The endpoint band uses the exact normalized-central duality in [all-integer base change](all-integer-base-change-agent70.md), but not a positivity assumption on its quotient. The first claim is stronger than the previously established r-entry positivity. Full coefficientwise TN of unscaled U in q or in r=q-1 is not proved here.

## 2. Positive multivariate q-composition formula

For independent Q,b_1,...,b_d put f(z)=prod_a(1+b_a z), C_j(z)=prod_(h<j) f(Q^h z). There are unique polynomials E_n such that

    C_j(z)=sum_(n=0)^j {j choose n}_Q E_n(z).

Define H_n=Q^(-binom(n,2)) E_n. Then

    H_n(z) = sum_(A_1,...,A_n)
       Q^(sum_(s<r) # {a in A_r : a > min A_s})
       z^(sum_r |A_r|) prod_r prod_(a in A_r) b_a,          (1)

where each A_r is a nonempty subset of [d]. The empty tuple for n=0 contributes 1. This is a polynomial with nonnegative integer coefficients.

Proof. The Gaussian binomial theorem gives H_n=(b_1 z)^n for a single color. Suppose the formula holds for d colors and append b=b_(d+1). The old expansion is multiplied by prod_(h<j)(1+b Q^h z)=sum_v {j choose v}_Q Q^binom(v,2)(bz)^v. For a finite field of cardinality Q, the product {j choose u}_Q {j choose v}_Q counts two subspaces. Group by their span of dimension n and intersection dimension s=u+v-n. The multiplicity within the span is

    {n choose u}_Q {u choose s}_Q Q^((n-u)(u-s)).

Indeed choose the u-subspace, its s-dimensional intersection with the other, and a linear map from the (n-u)-dimensional quotient to the u-space modulo that intersection. The identity holds polynomially at arbitrary Q. Since v=n-u+s and

    (n-u)(u-s)+binom(v,2)=binom(n,2)-binom(u,2)+binom(s,2),

we obtain the exact recurrence

    H_n(new) = sum_(u=0)^n {n choose u}_Q (bz)^(n-u)
                   H_u(old) prod_(h<u)(1+b Q^h z).        (2)

To interpret this recurrence, choose which u of the n rows contain old colors. The Gaussian counts the binary words with weight Q^(number of old rows preceding a new-only row). A new color in an old row is optional and receives exponent equal to the number of preceding old rows; appending that color does not change the minimum of any old row. Old colors following a new-only row gain no exponent from it. These are exactly the contributions in (1). Induction proves the claim.

Specialize Q=q^d, b_a=q^(a-1). Then C_j=prod_(h<dj)(1+q^h z), with coefficient q^binom(k,2){dj choose k}_q. Evaluate the lower connection T at Y=Q^j and use the exact duality (Section 3 below). This gives

    {dj choose k}_q=sum_n {j choose n}_Q U[n,k].

For clarity, this identity also follows by counting k-dimensional F_q-subspaces of F_(q^d)^j and grouping them by F_(q^d)-span dimension n. The number in a fixed n-dimensional span is U[n,k], by Gaussian triangular inversion (equivalently the base-change duality). Thus

    U[n,k]=q^(d*binom(n,2)-binom(k,2)) [z^k] H_n(z).

The right side is a Laurent polynomial with nonnegative coefficients. The left side is an ordinary polynomial by monic Newton-basis change, so all surviving exponents are nonnegative. This proves unshifted q-entry positivity without dividing any positive polynomial.

## 3. Exact all-minor endpoints

Use the lower connection T[k,n]=[N_n^Q(Y)] N_k^q(Y), where g_k^q=q^binom(k,2) prod_(h=1)^k(q^h-1), and the already established duality

    U[n,k] g_k^q = g_n^Q T[k,n].

We recall the exact network, to make the endpoint calculation reproducible. Let a_j=j+floor((j-1)/(d-1)) be the j-th positive nonmultiple of d. At stage i, matched-node elimination has already removed q^(d*h), h<i. The residual predecessor nodes below q^(d*i) are q^a_1,...,q^a_((d-1)*i). Reversing the elimination gives elementary one-step moves from height i+j-1 to i+j with weight q^(di)-q^a_j, j=1,...,(d-1)*i. The column paths act in decreasing stage i and increasing j within a stage. The stationary edge has weight 1. The determinant T[K,N] is the sum of weights of disjoint ordered families: expand by Cauchy-Binet through the elementary bidiagonals. Their minors are either zero, 1, or one move weight, and a nonzero selection is exactly one family. Each path starting at n can move only at i<=n, and its highest possible endpoint is d*n. Hence an aligned support failure forces zero.

If every aligned pair is supported, the canonical family moves each path entirely at stage i=n, then remains fixed. This is disjoint: larger starting heights move earlier and freeze at strictly larger ending heights, while unprocessed smaller starting heights are strictly below the current path. It has exactly k-n moves per path. Every other family has these same move counts and at least one move at i<n.

A move arriving at height h has weight q^(di)-q^a_(h-i). Its largest exponent di increases strictly with stage i; its smallest exponent a_(h-i) decreases strictly as i increases. Thus the canonical family is the unique family maximizing the total highest exponent, and also the unique one minimizing the total lowest exponent. Every family has the same number Dmove=sum_i(k_i-n_i) of factors. Consequently

    deg_q det T[K,N] = sum_i d*n_i*(k_i-n_i), with leading coefficient 1;
    ord_q det T[K,N] = sum_i sum_(j=1)^(k_i-n_i) a_j,
    with lowest coefficient (-1)^Dmove.

These are endpoint statements in the ordinary q variable, even though intermediate coefficients of T may have either sign. Now det U[N,K]=det T[K,N] prod_i g_(n_i)^Q / g_(k_i)^q. Both g factors have leading coefficient 1, degrees d*n_i^2 and k_i^2 respectively, and their lowest coefficients are (-1)^n_i and (-1)^k_i at exponents d*binom(n_i,2) and binom(k_i,2). The claimed upper degree and both signs follow at once. For the lower degree, write m=k-n, L=d-1 and t=L*n-m. Then

    d*binom(n,2)-binom(k,2)+sum_(j=1)^m a_j
       = L*binom(n,2)-(n-1)*m+sum_(j=0)^(m-1) floor(j/L)
       = sum_(j=0)^(t-1) floor(j/L).

The final equality uses the vanishing value at m=L*n and reverses the omitted t summands. This completes the exact degree/valuation proof.

## 4. Universal top band

Set z=1/q and divide the minor by its highest power of q. A noncanonical family has highest degree at least d below the canonical degree (each move at stage i<n loses d(n-i)). Its normalized factors at infinity are power series with constant term 1; therefore modulo z^d only the canonical family contributes. Per path, its normalized rational contribution is

    A_(n,k)(z) = prod_(h=1)^n(1-z^(dh))
               * prod_(j=1)^(k-n)(1-z^(dn-a_j))
               / prod_(h=1)^k(1-z^h)
             = prod_(h=k+1)^(dn)(1-z^h) / prod_(j=1)^t(1-z^a_j).

The second equality follows because the numerator of the first formula includes every multiple of d up to dn and the largest k-n nonmultiples, leaving precisely the t smallest nonmultiples out. Since a_j=j for j<d, this agrees modulo z^d with {dn choose k}_z. This proves the exact top d coefficients for arbitrary minors.

Modulo z^(d+1), the canonical contribution is

    prod_i {d*n_i choose k_i}_z * (1 - c*z^d),

where c=#{i:t_i>=d}; only the factors missing the exponent d change this coefficient. Each Gaussian factor with t_i>=d has coefficient at z^d at least one (the partition consisting of a single part d fits the k_i by t_i rectangle, and k_i>=1). Hence the coefficient of z^d in the canonical contribution is nonnegative. Every noncanonical family of loss exactly d contributes +1 at this coefficient, and no family of larger loss contributes. This proves the additional coefficient. The argument does not assert nonnegativity of the full rational A or arbitrary signed Taylor quotients.

The support cut statement follows because rows n_j, j<i, are identically zero at every column k_l, l>=i, if k_i>d*n_(i-1). A cut factors the determinant, and all such cuts yield a triangular matrix.

## 5. Scope and replay

[Exact integer-polynomial checker](../sims/upper-connection-endpoints-agent70.py) evaluates U by direct Newton-basis multiplication and independently by (2), and checks exact endpoint and top-band formulas for d=2,3,4,5. The proofs above are unbounded; finite replay is only a regression.

The new positive pattern enumerator is a multivariate deformation of constant-stage composition, complementary to [Agent27's derivative-Toeplitz criterion](composition-derivative-agent27.md). Its rank-excess matrix need not have nonnegative coefficients in unshifted Q for independent colors (for d=3, rows n=1,2,3 and excess columns k-n=1,2,3, the determinant of E has coefficient -1 at Q^5 b_1^4 b_2^4 b_3^4). This is an obstruction to an excess-matrix factorization in the stronger unshifted multivariate cone, not a counterexample to U or to A=0. The main determinant question remains the intermediate-degree sign of actual U and the independent-B mixed central kernel. No complete original solution is claimed.

## 6. Exact omitted-index quotient, all-order six lowest r-coefficients and high-degree band

A second result controls r=q-1 rather than unshifted q. For each supported aligned pair n<=k<=dn, put m=k-n, t=dn-k, and define the effective slack

    s(n,k)=0                         if m=0 or t<d,
    s(n,k)=min(m,t-1_(d does not divide t)) otherwise.

For d>=2, write S=sum_i s(n_i,k_i). Every arbitrary minor of U has nonnegative coefficients at r^h for h=0,...,5 and for h>=S-1. Thus **every supported minor with S<=7 is coefficientwise nonnegative in r at every degree**, even with arbitrarily many near-saturated or diagonal aligned paths, and no restriction on d, rank size or order. The d=2 case already follows from the quadratic path theorem. These are unconditional all-order bands, not a census.

### 6.1. Exact rational summand with omitted nonmultiples

In a path from n to k in the T network, index the moves by j=1,...,m in order, and write its stage as i_j=n-delta_j. The delays delta_j are nondecreasing nonnegative integers. Since a move cannot reach above d*i_j, the final one gives delta_m<=floor(t/d). All earlier moves satisfy the same bound; when m=0 the sequence is empty. Conversely these delay sequences describe exactly the individual paths (the disjointness constraint across paths is still retained in the determinant).

Let L=d-1, M=L*n, a_b=b+floor((b-1)/L). The positive nonmultiples of d less than dn have indices 1,...,M. Reflection about d*i permutes the corresponding first L*i indices, so the move's q-integer exponent is

    e_j=d*(n-delta_j)-a_(j+delta_j)=a_(M-j+1-d*delta_j).

These indices are positive and strictly decreasing. Their complement O in [1,M] therefore has exactly t elements. Let O=(o_1<...<o_t). On removing the common powers of r from the move factors and from g_n^Q/g_k^q, the normalized path contribution is exactly

    F_path(q)=q^A prod_(h=k+1)^(dn) [h]_q / prod_(o in O) [a_o]_q,    (3)
    A=sum_(o in O) floor((o-1)/L)=sum_(o in O) floor(a_o/d).

Indeed the factors [d*h]_q for h=1,...,n from g_n^Q and the distinct [e_j]_q from the moves constitute the full product [dn]_q! except the omitted factors. Division by [k]_q! gives (3). For the q-power, the previous lowest-exponent calculation with delays gives A0=d*binom(n,2)-binom(k,2)+sum_j a_(j+delta_j). The degree at infinity of the normalized path is D=k*t-d*sum_j delta_j, whereas (3)'s q-integer ratio has degree sum_(h=k+1)^(dn) h - sum_(o in O) a_o. Finally

    sum_(o in O) o=t*(t+1)/2+d*sum_j delta_j,

obtained by subtracting the sum of move indices from 1+...+M. Thus A0=D-sum_(h=k+1)^(dn) h+sum_(o in O) a_o=sum_(o in O)(a_o-o), proving (3).

All the exponents A are nonnegative. Ordered matching pairs the t numerator exponents H_j=k+j with the t distinct omitted exponents e'_j=a_(o_j); since these lie in [1,dn], e'_j<=H_j. Moreover

    D=k*t-d*sum delta_j >= k*t-m*t=n*t.                  (4)

When t<d, every delay is zero, O=[1,t], and (3) is exactly the Gaussian {dn choose k}_q. When m=0, use the original numerator factors [d*h]_q/[h]_q=[d]_(q^h), and the monomial q^A: the result is again a nonnegative q-polynomial. Both cases therefore require no denominator.

For a disjoint family contributing to det T[K,N], the normalized determinant contribution is precisely the product of its path factors (3). Summation over the finite ordered disjoint families gives the actual polynomial det U[N,K], as a rational identity. We do not infer positivity from divisibility of individual terms.

### 6.2. High coefficient band without a common denominator

For m>0 and t>=d, (3) has t denominator q-integers. If d does not divide t, its smallest omitted index is 1: the smallest move index is t+1-d*delta_m>=2. Thus [1]_q=1 removes a denominator factor. Alternatively, before taking complements the same rational term is

    q^A prod_(h=1)^n [d]_(q^h) prod_j [e_j]_q / prod_(h=n+1)^k [h]_q,

with only m denominator factors. In either form the numerator is a nonnegative ordinary q-polynomial. Choose the shorter representation independently for each path. The whole family product has a nonnegative q-polynomial numerator and at most S denominator q-integers. Exact equality factors between numerator and denominator may further reduce this count, if desired.

We use the polynomial-part argument underlying [Agent35's general denominator-removal lemma](clustered-dual-agent35.md), but **the denominators need not be common across summands**. For D0(q)=prod_(j=1)^s [e_j]_q, e_j>=2, let E=sum(e_j-1). The coefficient of r^h in the polynomial part at infinity of q^a/D0(q), evaluated at q=1+r, is exactly

    [z^(a-E-h)] (1-z)^(s-h-1) / prod_j(1-z^e_j).          (5)

This follows by expanding the reciprocal at infinity and summing binom(v,h) over its nonnegative q powers v, using sum_(v>=h) binom(v,h) z^(v-h)=(1-z)^(-h-1). For h>=s-1, the displayed series has nonnegative coefficients. Linearity extends this to every nonnegative polynomial numerator. The polynomial-part projection of a sum of rational functions is the sum of their polynomial parts, and fixes the polynomial det U. Applying (5) with the separately chosen denominators proves the high band h>=S-1. No common-denominator inflation occurs.

### 6.3. Six lowest Taylor coefficients directly at q=1

For a single path (3), write H_j=k+j and e_j=a_(o_j). Put L0=dn, Delta_l=sum_j(H_j^l-e_j^l), and mu=A+Delta_1/2=(D+A)/2. Since H_j>=e_j, all Delta_l>=0. Let x=log q. The elementary identity [h]_q=h exp((h-1)*x/2) sinh(h*x/2)/(h*sinh(x/2)) gives the formal expansion

    F_path(q)/F_path(1)
      = q^mu [1+a*x^2+b*x^4+O(x^6)],
    a=Delta_2/24,
    b=Delta_2^2/1152-Delta_4/2880.

The expansion of log(sinh y/y) through fourth degree is y^2/6-y^4/180. Also Delta_4<=2*L0^2*Delta_2, hence b>=-a*L0^2/60. For t<d or m=0, full positivity was already shown. Otherwise t>=d, so (4) gives mu>=L0/2. For d>=3, except the finite small cases below, mu>=6.

Write B_h(mu)=binom(mu,h). Since [r^h] q^mu (log q)^j = B_h^(j)(mu), for h<=5 the normalized coefficient is

    B_h(mu)+a*B_h''(mu)+b*B_h^(4)(mu).                    (6)

For mu>=6, all B_h and their relevant derivatives through order 4 are nonnegative because they are products of positive linear factors mu-j. At h=2,3 the fourth derivative vanishes. At h=4,5, use L0<=2*mu and

    B_4'' - (mu^2/15) B_4^(4)
       = (6*mu^2-18*mu+11)/12 - mu^2/15 >=0,
    B_5'' - (mu^2/15) B_5^(4)
       = (mu-2)*(6*mu^2-40*mu+25)/60 >=0.

The first expression is nonnegative for mu>=3 by expansion about 3; the second is nonnegative for mu>=6 since its quadratic is 1 at 6 and strictly increasing thereafter. This absorbs the only possibly negative b contribution. Thus (6) is nonnegative for h=0,...,5.

Here are all exceptions to mu>=6 for d>=3, t>=d, m>0. Since A>=1 and D>=n*t, only n*t<=10 need consideration. For (d,n)=(3,2), t=3 and k=3; the two paths give q*[5][6]/[2] and q^2*[6]/[2], both nonnegative polynomials. For (3,3), t=3: if all three moves have delay one, A=5,D=9, so mu=7; otherwise D>=12. For (4,2), t=4 or 5. At t=5, A>=2 and D>=10, so mu>=6. At t=4, only both moves delayed by one can have mu<6, giving q^3*[8]/[3]. Its Taylor coefficients through r^5, normalized by its positive value at 1, are exactly

    1, 11/2, 44/3, 99/4, 253/9, 385/18,

by division of the two q-integer expansions. Finally (5,2), t=5: if all three moves are delayed, A=4,D=10, so mu=7; otherwise D>=15. These exhaust the small cases. For d=2 use the earlier full quadratic theorem. Multiplication of the first-six-coefficient-positive rational Taylor expansions across paths and finite summation over disjoint families proves the lower band.

Combining the two bands proves all-degree polynomial TN of every minor with effective slack S<=7. This includes arbitrary support blocks of near-saturated and diagonal paths, not just small matrices. For larger S, only degrees 6,...,S-2 are left by these two arguments (if this interval is empty, the whole minor is proved). It remains possible that every intermediate coefficient is nonnegative; this has not been established here.

A caution: the polynomial part of an individual path ratio need not have nonnegative low r coefficients. For d=4,n=6,k=16, choose two initial undelayed moves and all remaining moves delayed by two, giving O={9,10,...,16}. Its degree at infinity is 64 and its polynomial part has constant coefficient -2 at q=1. This is precisely why Section 6.3 uses the actual rational Taylor expansion and Section 6.2 uses polynomial parts only for high degrees. The whole minor is polynomial, so both expansions legitimately give its coefficients in their respective regimes.

[Exact omitted-index and rational Taylor replay](../sims/upper-connection-path-bands-agent70.py): 7,286 paths (d=3,...,6, n<=6), each checked for distinct exponent set, exact monomial/degree formulas, bound (4), and all six rational Taylor signs. No numerical approximations or denominator-positivity assumption. Independent review and external priority still pending.
