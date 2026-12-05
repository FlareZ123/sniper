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

Specialize Q=q^d, b_a=q^(a-1). Then C_j=prod_(h<dj)(1+q^h z), with coefficient q^binom(k,2){dj choose k}_q. Evaluation of the definition of U at X=q^j, followed by its transpose rank identity, gives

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
