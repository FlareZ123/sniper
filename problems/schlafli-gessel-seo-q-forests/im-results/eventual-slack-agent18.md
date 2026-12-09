# Arbitrary-slack all-degree eventual positivity via a skew-tableau leading coefficient

Agent 18, 2026-12-04; directed issue #1303. This is an analytic all-slack theorem for the central kernel, complementing the complete slack-ten result. It does not assert unrestricted initial-index positivity or the full divided gap-Newton conjecture. Independent review and scoped priority pending.

## 1. Statement

Use the cut normalization Phi, quadratic q-monomial normalization Psi, affine support-pattern parametrization, and stable numerator N(q,X,B) of [bounded-slack-all-degree-agent18.md](bounded-slack-all-degree-agent18.md), proof blob ea970a864dba6603b1e1de8c4a535eba2dd2ace9. In particular q=1+r, Q_d=prod_(j=1)^d(q^j-1), S=sum_i(2min(u_i,v_i)-max(u_i,v_i)), and on a stable affine tail n=n_t+x, X=q^x,
\[
 \det K[U,V]=B^\delta r^{D_-}\left(\prod_h w_h^{N_{\rm id}(h)}\right)
 q^{E_{\rm id}}\Psi(x),\qquad \Psi(x)=N(q,q^x,B)/Q_S .
\]
The support-block theorem enumerates finitely many nonsingleton patterns at every fixed S, with minimum endpoint n and positive power-of-two affine slopes. Singletons are already entrywise positive and support-cut splitting multiplies the minors.

**Theorem.** For every fixed feasible affine support pattern, of *arbitrary* slack S and arbitrary order/orientation switches, there is an explicitly computable finite threshold n_* such that det K[U(n),V(n)] is coefficientwise nonnegative in B,r for every integer n>=n_*. In fact every normalized B coefficient of Psi and every one of its Gaussian translation transforms is coefficientwise nonnegative there. The cutoff is independent of the r degree and handles all B degrees of the original determinant simultaneously, even though its displacement and B degree can grow without bound with n.

Consequently for any fixed bound on the slack of each nonsingleton support block there is an unconditional finite decision procedure for all central minor coefficients: compute a threshold for each of the finitely many affine patterns, and examine the actual finite prefix determinants exactly. This also supplies a threshold depending only on the slack bound (take the maximum). The theorem itself does not prove that the finite prefixes at slack >10 all pass. For slack <=10 the earlier certificate already covers the entire prefix and tail.

The key new inputs are an exact highest translation degree/leading coefficient formula using skew-tableau polynomials, and a strictly positive classical shifted numerator in all degrees of its nonzero support. The eventual-sign step adapts [Agent26's coefficient-domination lemma](eventual-translation-positivity-agent26.md), which treats fixed B-degree and fixed relative shape under simultaneous translations, to unbounded displacement and *all* B-degrees along these affine families.

## 2. Slope runs and the exact weighted-cut identities

Fix a pattern in the stable tail. Consecutive aligned pairs of the same orientation form a run. Within run lambda its smaller endpoints have slope lambda, its larger endpoints slope 2lambda. The first run has lambda=1; each orientation switch doubles the smaller slope. Thus the run slopes are 1,2,...,2^(R-1). At each shared slope s between runs s/2 and s, all endpoints of that slope are on the same side (all rows or all columns). The earlier portion consists of the larger endpoints of the previous run, the later portion of the smaller endpoints of the next run. They are strictly ordered, by the orientation-switch rule a_next=h_prev+g, g>=1. Let D_lambda be the aligned total slack of run lambda, S=sum_lambda D_lambda.

On the stable tail every feasible permuted pair has constant slack and slopes lambda,2lambda by Section 2 of the bounded-slack theorem. The total endpoint counts at the levels force the number of matched pairs between each pair of consecutive levels to equal the aligned run length: the lowest level must all be matched to the next, then subtract these matches from that next level and proceed inductively.

At a shared level s, let L_s(pi) be the subset of endpoints paired to the lower level s/2. Its cardinality is fixed, and in the aligned matching it is the initial segment. Define kappa_s to be the sum of endpoint offsets in L_s(pi) minus that initial segment's sum. Then kappa_s>=0, independent of x; it is zero exactly when that subset is unchanged. For the two unshared outer levels set kappa=0.

For clarity this is exactly the excess-cut multiplicity from the cut normalization, now resolved by slope. At an integer cut inside level s let l be the number of its endpoints on or before that cut in L_s(pi), l_0 the corresponding initial-segment number. If level s consists of columns, downward crossings from the next higher row level are the number of endpoints before the cut not in L_s(pi). If it consists of rows, downward crossings to the lower column level are the number of endpoints after the cut in L_s(pi). No other slope level contributes excess there. In either case the extra downward count is l_0-l. Summing over the cuts within the group gives exactly kappa_s, by the prefix-count/sum-of-positions identity. Excess cannot occur in an interval between levels, whose length grows with x while the sum k of excess counts is constant. Thus
\[
 k=\sum_s\kappa_s,\qquad
 \#\{\text{extra }r w_h\text{ factors of slope }s\}=\kappa_s.
\]
At run lambda, the sum of smaller endpoint offsets is reduced by kappa_lambda and the larger offset sum is increased by kappa_(2lambda). Its slack total becomes
\[
 D_\lambda^\pi=D_\lambda-2\kappa_\lambda-\kappa_{2\lambda}.
\]
The increase in the sum of displacement offsets of that run is kappa_lambda+kappa_(2lambda). The coefficient E_1 of x in E_pi-E_id, the quadratic q-power difference, is therefore
\[
 E_1=\sum_\lambda\lambda(\kappa_\lambda+\kappa_{2\lambda})
     =\tfrac32\sum_s s\kappa_s .
\]
Here the binom(lambda,2) contribution to the linear coefficient cancels because the number of pairs of each slope is fixed. These identities also prove that k=0 forces each run's endpoint sets to be preserved, so the permutation sum then factors by runs.

## 3. Exact highest X degree, including all mixed orientations

Put L=sum_lambda lambda D_lambda. For 0<=b<=S define
\[
 D_b=L+2\max_{\substack{0\le\beta_\lambda\le D_\lambda\\
                         \sum\beta_\lambda=b}}\sum_\lambda\lambda\beta_\lambda .
\]
The unique maximizing allocation beta* fills the largest slopes first.

We prove deg_X [B^b]N=D_b and give its exact leading coefficient. Use the Q_d R entry formula in the bounded-slack theorem, with summation variable p (formerly s there), rank j and c=d-p-j. If t of the p factors in G are B-marked, the entry B degree is b_i=d-p+t<=d. Its X degree is at most
\[
 \lambda\bigl(d+2b_i-j-t\bigr):
\]
the d linear factors contribute lambda d, the explicit q-exponent has slope lambda(2(d-p)-j), and the t G-marks contribute lambda t. Each extra factor of slope s has B degree ell=0 or 1 and X degree at most s(2+ell). The factor B^(2k) is separate. Combining with E_1, the degree bound for any term of total B-degree b is
\[
 L+2\sum_\lambda\lambda b_\lambda+\sum_s s\kappa_s
       +\sum_{\rm extra}s\ell-\sum_i\lambda_i(j_i+t_i),
\]
where b_lambda=sum of entry degrees in that run's slope pairing. Indeed the weighted slack loss is (5/2)sum_s s kappa_s, E_1 restores (3/2), and extra factors restore 2.

Construct a feasible *aligned* allocation
\[
 \beta_\lambda=b_\lambda+2\kappa_\lambda+
       \sum_{\rm extra:\,s=2\lambda}\ell .
\]
It has total b since b includes the 2k extra degree and all extra marks. It is at most D_lambda because b_lambda<=D_lambda^pi and at most kappa_(2lambda) extra marks occur at that slope. Comparing with the aligned degree L+2sum lambda beta_lambda gives the strict loss
\[
 3\sum_s s\kappa_s+\sum_i\lambda_i(j_i+t_i).
\]
Thus only k=0, j_i=t_i=0 and the greedy aligned allocation beta* can attain D_b; any loss is strictly positive unless all three conditions hold. Every remaining entry's top X monomial is explicit. No leading cancellation assumption is made.

## 4. Leading coefficient as a product of skew-tableau polynomials

Fix one aligned run lambda, with smaller endpoint offsets a_i and larger endpoint offsets h_i (the actual integer endpoints at n_t). Set M_i=2a_i. Both M and H are increasing lists, and D_lambda=sum M_i-sum h_i. On k=0 a permutation only reassigns inside its run. For an entry of slack d=M_i-h_j and B-degree v, j(rank)=t=0 forces p=d-v. The top X coefficient of R_(a_i,d) is
\[
 \frac{q^{d a_i-\binom d2+v h_j+\binom v2}}{Q_vQ_{d-v}} .
\]
Indeed the d highest linear monomials give exponent d a_i-binomial(d,2); F from the entry formula gives v h_j+binomial(v,2). All highest monomials have positive sign. Multiplying q^(E_pi-E_id) and using
\[
 \binom{a_i-d}{2}+d a_i-\binom d2=\binom{a_i}{2}+d
\]
leaves a common q^C where C=sum_aligned(d_i a_i-binomial(d_i,2))>=0, independently of permutation, plus q^(v h_j+binomial(v,2)) per entry. The run can be transposed if its orientation is reversed (determinant unchanged).

Define the run matrix over Q(q)[z]
\[
 F_{ij}(z)=\sum_{v\ge0}\frac{z^v q^{\binom{h_j+v}{2}-\binom{h_j}{2}}}
                         {Q_vQ_{M_i-h_j-v}},
\]
with 1/Q_d=0 for d<0. We claim every
\[
 A_{\lambda,c}=Q_{D_\lambda}[z^c]\det F(z),\qquad 0\le c\le D_\lambda,
\]
is a nonzero polynomial in q with nonnegative integer coefficients.

Use the factorization F=A C, with intermediate integer k in [0,max M],
\[
 A_{ik}=1/Q_{M_i-k},\qquad
 C_{kj}=z^{k-h_j} q^{\binom k2-\binom{h_j}2}/Q_{k-h_j}
\]
and C zero when k<h_j. Cauchy--Binet uses increasing intermediate lists K. Nonzero terms require h_i<=k_i<=M_i by sorted support, and the z degree is c=sum k_i-sum h_i. Factor the q monomial from C, nonnegative exponent by these aligned inequalities.

The classical skew-tableau identity needed here is
\[
 Q_d\det_{i,j}(1/Q_{P_i-R_j})\in\mathbb Z_{\ge0}[q],
 \quad d=\sum P_i-\sum R_i,
\]
for increasing nonnegative integer lists P,R with P_i>=R_i; it is nonzero. To see it reverse both lists and set partition parts lambda_i=P_(m+1-i)+i, mu_i=R_(m+1-i)+i. They are weakly decreasing and lambda>=mu. The entry becomes 1/Q_(lambda_i-mu_j-i+j). Replacing Q_e=(-1)^e(q;q)_e cancels the determinant term's common sign against Q_d. Jacobi--Trudi and the principal specialization h_e(1,q,q^2,...)=1/(q;q)_e now give (q;q)_d times the skew Schur principal specialization. Standardizing the semistandard tableaux, each standard tableau contributes q^comaj(T)/(q;q)_d (nondecreasing labels, strict increases at its descents, by geometric summation). Thus the numerator is a positive sum of q monomials; the feasible skew shape has a standard tableau, including the empty shape. This is the usual principal-specialization skew-tableau enumerator, not an assumption of general positive rational division.

Apply the identity to (M,K) and (K,H), of sizes D_lambda-c and c. The Cauchy--Binet summand multiplied by Q_Dlambda becomes their two positive skew-tableau polynomials times the q-binomial {D_lambda choose c}_q and the nonnegative q monomial. For each c a feasible intermediate list exists: start K=H, increase the largest entry to M_m, then the next-largest to M_(m-1), etc., one integer step at a time. Strict order is maintained, attaining every c from 0 to D_lambda. Hence A_lambda,c is nonzero.

Combining all runs, the exact leading coefficient is
\[
 [B^b X^{D_b}]N=
 q^C {S\brack (D_\lambda)_\lambda}_q
       \prod_\lambda A_{\lambda,\beta_\lambda^*}.
\]
This proves the claimed exact degree and coefficientwise q positivity at arbitrary S, stronger than positivity only after q=1+r.

## 5. Classical shifted numerator has complete positive support

Evaluate N at q=1 while X is an independent indeterminate. In the common-denominator formula, Q_S/prod Q_d contains 3k remaining difference factors; hence all k>0 terms vanish at q=1. Each j>0 summand of Q_d R also vanishes by Q_j. For k=0 and j=0 the entry formula reduces to
\[
 (X^\lambda-1)^d
       \bigl(1+B(X^\lambda-1+X^{2\lambda})\bigr)^d.
\]
Indeed summing over p gives the ordinary binomial theorem; the three linear products reduce to (X^lambda-1)^d and the q-monomial slope to 2lambda(d-p). The common multiplier has value S!/prod d! at q=1. Since k=0 permutations preserve each run, their sum gives
\[
 N(1,X,B)=S!\prod_\lambda
  \left[\det_{i,j}\frac{1}{(M_i-h_j)!}\right]
  (X^\lambda-1)^{D_\lambda}
  \bigl(1+B(X^\lambda-1+X^{2\lambda})\bigr)^{D_\lambda}.
\]
Negative factorial indices mean zero. The determinants are strictly positive by the skew-tableau identity at q=1 (or the classical binomial path model).

Set X=1+Y. Each (1+Y)^lambda-1 has positive coefficients at precisely the degrees 1..lambda; the polynomial (1+Y)^lambda-1+(1+Y)^(2lambda) has positive coefficients at every degree 0..2lambda. Therefore for each b=0,...,S the coefficient [B^b]N(1,1+Y,B) has strictly positive coefficients at every Y degree S,...,D_b, and vanishes at all lower degrees. The greedy beta allocation already supplies the entire interval, and every other term is positive.

## 6. Eventual positivity of every translation transform

Fix b and write N_b(q,X)=sum_(d=0)^D n_d(q)X^d with D=D_b. Let E shift x by 1. For 0<=k<=D define T_k(x)=prod_(i=0)^(k-1)(E-q^i)[B^b]Psi(x), and T_(D+1)=0. These are integer polynomials in q for x>=0 because every Psi value is integral. They obey
\[
 T_k(x+1)=q^k T_k(x)+T_{k+1}(x).
\]
For k>=S, monomial shifting gives the exact formula
\[
 T_k(x)=q^{kx+\binom k2}(Q_k/Q_S)P_k(q,Y_x),\qquad
 Y_x=q^x-1,\quad
 P_k(q,Y)=\sum_{d\ge k}n_d(q){d\brack k}_q(1+Y)^{d-k}.
\]
Its prefactor is positive in r. At q=1, P_k(1,Y) is the k-th derivative of N_b(1,X) at X=1+Y divided by k!, so Section 5 proves every coefficient at degrees 0..D-k strictly positive. Its highest Y coefficient is n_D(q){D choose k}_q, polynomial-positive by Section 4.

Here is the finite domination procedure (as in Agent26). Write P_k(1+r,Y)=sum_(j=0)^h p_j(r)Y^j, c_j=p_j(0)>0. The top p_h has no negative coefficients. For every j<h, split p_j=p_j^+-p_j^- coefficientwise, where p_j^- has no constant. Choose x large enough that for every negative coefficient a of r^i in p_j, binom(x,i)>=2|a|/c_(j+1). For example take x>=i and x>=i-1+ceil(2|a|/c_(j+1)). Then p_j^-(r)<= (c_(j+1)/2)Y_x coefficientwise. The positive constants of the next Y terms pay all negatives, proving P_k(q,Y_x)>=0. Take the maximum finite cutoff over k=S..D; T_S then has positive constant coefficient.

Descend from k=S-1 to zero. Suppose all higher levels are nonnegative for x>=N and T_(k+1)(N) has positive constant c. The recurrence implies T_(k+1)(N+s)>=q^((k+1)s)T_(k+1)(N) coefficientwise. Iterating the k recurrence gives
\[
 T_k(N+t)\ \ge\ q^{k(t-1)}
 \bigl(q^k T_k(N)+[t]_q T_{k+1}(N)\bigr),\quad t\ge1.
\]
For each negative coefficient a of r^i in q^k T_k(N), choose t>=i+1 with c binom(t,i+1)>|a| (and large enough that the constant is strictly positive). This is an explicit finite computation, e.g. t>=i+1+ceil((|a|+1)/c). The new T_k is positive, with positive constant, and remains so at every subsequent x by the recurrence. Replace N by N+t and continue. All operations involve finite exact polynomial arithmetic, no unknown sign or limiting numerical test. If S=0 it is an isolated singleton; if D=S the high-level step has a constant P_S and still works.

Take the maximum cutoff over b=0..S. This proves all normalized B,r coefficients and transforms simultaneously, then the original central minors by multiplication of the positive normalization factors. For a fixed slack bound, enumerate all the finite patterns from the bounded-slack theorem, compute their finite thresholds, and check the actual minors for every admissible n below the threshold. This is an unconditional finite decision procedure for that slack class, regardless of whether a sufficient normalized certificate passes. It is not necessarily efficient: the coefficient-domination cutoff is deliberately conservative.

## 7. Exact supplementary diagnostics and remaining obstruction

The proof above is analytic for all S. [eventual-slack-agent18.cpp](../sims/eventual-slack-agent18.cpp) includes the bounded-slack numerator implementation, evaluated at q=2 or 4 only for independent algebraic diagnostics. It checks weighted-cut identities and strict degree bounds for each feasible permutation, then compares the actual top numerator coefficient with the skew-factorized expression computed by exact rational reciprocal-factorial determinants and Cauchy--Binet.

Compile g++ -O3 -std=c++17 eventual-slack-agent18.cpp -lgmpxx -lgmp -o eventual. Run ./eventual 12 1 (q=2) and ./eventual 10 2 (q=4). Outcomes:
- q=2, S<=12: 3458 patterns, 26875 weighted-cut terms, 288153 degree bounds, 41895 leading-coefficient identities PASS.
- q=4, S<=10: 764 patterns, 4048 weighted-cut terms, 36556 degree bounds, 7744 leading-coefficient identities PASS.
These evaluations are algebra diagnostics, not the proof of all coefficients. The remaining obstacle is positivity throughout the finite initial intervals for all unbounded slack patterns, or a stronger uniform structural numerator argument; no unrestricted full central or original two-sided Newton solution is claimed.
