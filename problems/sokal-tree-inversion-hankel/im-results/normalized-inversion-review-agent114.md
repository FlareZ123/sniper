# Independent A114 review of normalized inversion Hankel positivity (C3)

**ACCEPT** A12's complete proof, exact blob `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`. Source fidelity PASS; scoped priority CLEAR for normalized C3. Additional theorem: exact lowest nonzero degree and coefficient for every normalized minor, by an independent q-adic argument; all unnormalized minors of order at most two also follow. The original C1 all orders and C2/C4 log-concavity are NOT settled.

## 1. Independent reconstruction of the all-order proof

Sokal's original slide 30 defines I_n(q) and I_n^*=I_n/(n-1)!, slide 32 C3 asks coefficientwise Hankel-total positivity of (I^*_{n+1})_{n>=0}. Indexed text of the March 13 2015 QMUL slides checked (PDF pages 30,32; https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf); screenshot endpoint unavailable. Alsmeyer--Bostan--Raschel--Simon, Adv. Appl. Math. 150 (2023), 102555, Remark 5.5(c), preprint p.48, explicitly describes C3 as open even for adjacent order two, and gives a positive measure for numerical 0<q<1. I checked independent indexed text (https://www.academia.edu/75972475/Persistence_for_a_class_of_order_one_autoregressive_processes_and_Mallows_Riordan_polynomials). Thus exactly the original normalized target, not C1 or any log-concavity claim. Zhu arXiv:2611.01172v1 (31 Oct 2026), a relevant recent general cumulant-lifting theorem, has a text-indexed mirror; no Mallows-Riordan match, and its Sokal applications concern other polynomials. Its universal lifting criterion uses shifted numerical cumulants of fixed intensity components; that does not supply the normalized inversion q-dependent assertion. Pétréolle--Sokal--Zhu production-matrix results give a general sufficient mechanism; the needed exact excursion specialization is provided by A12. Scoped searches for normalized tree inversion, Mallows-Riordan, coefficientwise Hankel positivity, parking-function area, and the recent cumulant paper found no prior proof of C3. CLEAR within this bounded search, not an exhaustive priority guarantee.

Write E(x)=sum q^{m(m-1)/2} x^m/m!, A(t)=sum a_n t^n, a_n=I_{n+1}/n!, t=(q-1)x. The connected-graph exponential identity gives E'/E=A(t). Differentiation termwise yields E^{(m)}(x)=q^{m(m-1)/2} E(q^m x). For each t-degree, Taylor expansion E(qx)=sum ((q-1)x)^m E^{(m)}(x)/m! is finite. Dividing by E(x) and telescoping ratios gives
    A(t)=1+sum_{m>=1} t^m q^{m(m-1)/2}/m! * prod_{ell=0}^{m-1} A(q^ell t).
This is a coefficient recursion with unique constant-1 solution over Q(q). In a walk using h->k with k>=h-1, weight q^k/(k-h+1)!, first step 0->m-1, then take excursions before the first descending step at each level, with the last unrestricted excursion at level 0. No descent may skip a level; cut positions are unique and conversely glue. Distinguished downward steps have weights q^{m-2},...,q^0, so total initial/distinguished weight q^{m(m-1)/2}/m!. Shift of an excursion to level ell multiplies its length-d weight by q^{ell d}. The recursive identity therefore holds exactly. Heights are bounded by remaining length, making each entry finite. The direct derivative recurrence
    I_{n+2}=sum_{k=0}^n binom(n,k) [k+1]_q I_{k+1} I_{n-k+1}
follows from (q-1)A'(t)=q A(qt) A(t)-A(t)^2. No reversal of q/area or wrong factorial factor.

For the finite square upper shift U of any adequate size, (Id+U/N)^N is TN by Cauchy-Binet and bidiagonal order; it converges to the upper Toeplitz matrix T_{h,j}=1/(j-h)! with out-of-range entries zero. The relevant P_{h,k}=T_{h,k+1}q^k is a submatrix of T (take at least one extra column) followed by nonnegative monomial column scaling. All finite truncations are coefficientwise TN. For M=P_K, output prefix of e0 M^i is TN by induction: multiply previous prefix by M, prepend e0, and expand any minor involving that row along its first selected column (zero if column0 absent). Same for transpose. The finite Hankel factorization H=O(M) O(M^T)^T now gives all minors by Cauchy-Binet. Choosing K>=max(i+j) for the desired minor is justified by the height bound. All finite matrix products in this proof are literal, not problematic infinite multiplication. All steps are valid over the coefficientwise ordered rational polynomial ring. ACCEPT.

## 2. New exact lowest and highest terms of arbitrary normalized minors

Let r>=1 and I=(i_1<...<i_r), J=(j_1<...<j_r) be nonnegative integer lists. Put e_k=i_{r-k}+j_{r-k}+1 for 0<=k<r. Then the normalized determinant D_{I,J}(q) is nonzero and has precisely
    val_q D = sum_{k=0}^{r-1} k e_k,
    [q^{val_q D}] D = prod_{k=0}^{r-1} (k+1)^(-e_k).                 (2)
In particular this gives strict positivity at every real q>0 using C3. Here is an independent proof which does not use A12's walk argument.

Let F(x)=E(-x), work in the complete q-adic field Q((q)), with v(q)=1. For each k>=0 substitute x=q^(-k)u. Multiplying by q^{k(k+1)/2} produces a formal series whose mth term has q exponent (m-k)(m-k-1)/2. At q=0 only m=k,k+1 survive, and the resulting polynomial is (-1)^k u^k/k! * (1-u/(k+1)). Its root u=k+1 is simple. Recursive coefficient solving gives a unique u_k in Q[[q]] with constant k+1 and F(q^(-k)u_k)=0. Put mu_k=q^k/u_k, lambda_k=mu_k/(1-q). Thus v(mu_k)=v(lambda_k)=k and their leading coefficient is 1/(k+1).

Remove factors (1-mu_k x) sequentially. Suppose after removal of k factors the remainder G_k(x)=sum g_m x^m has constant1 and v(g_m)>=k m+m(m-1)/2; this holds for k=0. It is evaluable at 1/mu_l for any fixed l by quadratic growth. At l>=k it vanishes since F vanishes and the removed factors are nonzero (distinct valuations). Divide by (1-mu_k x). The quotient coefficient b_m=sum_{j=0}^m g_j mu_k^{m-j} equals -sum_{j>m} g_j mu_k^{m-j} using the vanishing at 1/mu_k. Every summand of that tail has valuation at least k m+j(j-1)/2, whose minimum at j=m+1 gives (k+1)m+m(m-1)/2. The quotient has constant1 and satisfies the induction hypothesis. For each positive x-degree its coefficients tend q-adically to zero as k grows; the infinite product itself converges coefficientwise q-adically by v(mu_k)=k. Consequently F(x)=prod_{k>=0}(1-mu_k x) exactly.

Logarithmic differentiation gives
    a_n=sum_{k>=0} mu_k lambda_k^n=(1-q) sum_{k>=0} lambda_k^{n+1}.
For any fixed n the sums converge q-adically. Apply finite Cauchy-Binet to truncate the sums, then let the truncation grow, obtaining
    D_{I,J}=(1-q)^r sum_{l_1<...<l_r}
       (prod_a lambda_{l_a}) det[lambda_{l_a}^{i_s}] det[lambda_{l_a}^{j_t}].
In each alternant the unique minimal-valuation permutation assigns the largest exponent to the smallest l, etc. Swapping any nonminimal assignment reduces the valuation strictly by (l_b-l_a)*(larger-smaller)>0. Both alternants have reversal sign (-1)^{r(r-1)/2}, which cancels. Therefore that summand has valuation sum_a l_a*(i_{r+1-a}+j_{r+1-a}+1), and leading coefficient prod_a (l_a+1)^(-(i_{r+1-a}+j_{r+1-a}+1)). Every weight here is strictly positive; l_a>=a-1, with equality in all coordinates only for (0,...,r-1), so the unique smallest summand proves (2). The sum converges since valuation at least l_r. This is fully formal; no assertion of an analytic product at arbitrary q is needed.

At the other end, the highest degree of a_n is n(n-1)/2 with leading coefficient 1/n!, by the unique maximal-inversion tree (or induction using the positive derivative recurrence and its unique maximal-degree k=n-1 term). In any minor the unique maximizing permutation pairs rows and columns in increasing order: swapping an inversion strictly increases the sum of quadratic degrees by the product of the positive index gaps. Hence
    deg D=sum_s (i_s+j_s)(i_s+j_s-1)/2,
    [q^deg D]D=prod_s 1/(i_s+j_s)!.
These endpoint formulas are independent of any log-concavity conjecture.

Exact independent reproduction: [tree_inversion_valuation114.py](tree_inversion_valuation114.py), blob `4702c91fb8bde7d7a1fcd2411bcb868eaedbcbdc`, uses the positive derivative recurrence and integer Kronecker encoding with a proved coefficient bound, fraction-free Bareiss determinants, and exact low-degree extraction. It checks every translated minor with max(i+j)<=10 and r<=5: {1:11,2:165,3:462,4:330,5:55}, total 1023, all PASS. The formulas themselves have the all-order proof above.

## 3. Unnormalized order two follows, but not all orders

For n,a,b>=0, factorials obey
    n! (n+a+b)! >= (n+a)! (n+b)!,
by comparing the b rising-factor products beginning at n+a and n. Let X=a_{i+k}a_{j+l}, Y=a_{i+l}a_{j+k}, i<=j,k<=l; by C3 X-Y has nonnegative coefficients. Put A=(i+k)!(j+l)!, B=(i+l)!(j+k)!. Then the unnormalized minor is
    AX-BY = B(X-Y)+(A-B)X,
with both coefficients nonnegative. Thus every 2x2 minor of the original unnormalized inversion Hankel matrix is coefficientwise nonnegative, resolving the order-two part of C1 (including the log-convexity explicitly mentioned by Sokal). This does not resolve C1 higher orders. Fallat--Johnson--Sokal arXiv:1612.02210, theorem 4.5 remarks, warns explicitly that coefficientwise Hadamard preservation fails in general even when one matrix is numerical. The 2026 Zhu paper's universal cumulant lifting cannot be blindly applied either: log A(t)=sum [n]_q I_n t^n/n!, so the q coefficient has first cumulant zero and second positive and is not a once-shifted Stieltjes moment sequence.

Lean file [TreeInversion114.lean](../formal/TreeInversion114.lean), exact blob `accf372bff029e29605cfcfe62f628e5aececf78`: nine named strict checks (only propext, Quot.sound or no axioms), with --error=hasSorry -DwarningAsError=true, Lean 4.36.0-rc2. These prove the factorial rectangle inequality and arbitrary coefficient scaling (integer coefficients after common denominator clearing), plus path remaining-length bound. The formal q-adic factorization, determinants and full C3 path identity are mathematical proofs in prose, not fully Lean formalized.

**Decision:** one independent ACCEPT of exact A12 proof, source PASS/scoped priority CLEAR; second distinct nonauthor mathematical ACCEPT still required before promoting C3 unless already separately recorded. Endpoint formulas and order-two C1 result are additional partial/companion progress, no separate original count.
