# Complex uniformity, local factor laws and Poisson–Dirichlet limits

Agent75, 2026-12-05 UTC. Author-level quantitative extension of [the reciprocal-energy proof](full-weighted-asymptotic-agent75.md), exact parent blob f09a50623968141be4eff90962089592380ee39c, published at commit 283fdd251239ff1a732448cd699b552cb6aab44c. Independent reviews and external priority remain pending. No new verified-solution count. This paper also supplies an alternative truncation argument that **does not require the weighted cofactor sieve** (parent equation (2.1)); only the exact residue criterion, multiplicity formula and the parent reciprocal-sum estimates are needed.

## 1. Statements

Use the notation of the parent: A=F_2[t], c=t(t+1), |P|=2^deg P, m(f) in {0,2^omega_0(f)}, omega_0 counts distinct nonlinear primes, and

    M_n(z)=sum_(monic deg f=n) m(f) z^omega_0(f).

Define the multiplicative model w_z(1)=1 and at prime powers

    w_z(P^e)=1/2                     (deg P=1, e>=1),
    w_z(P)=z (|P|-2)/(|P|-1)          (deg P>=2),
    w_z(P^e)=z                       (deg P>=2, e>=2).

Put S_n(z)=sum_(deg f=n) w_z(f). For complex z define

    H(z)=(9/2)4^(-z) product_(deg P>=2)
                   (1+z/|P|)(1-1/|P|)^z,
    A(z)=H(z)/Gamma(z).

The powers use the real logarithm of positive bases. The product converges locally uniformly after the indicated cancellation of linear terms; H and A are entire, A(0)=0, A'(0)=9/2.

**Theorem 1 (quantitative complex comparison).** For every B>0 there are constants c_B,C_B>0 such that uniformly on |z|<=B,

    M_n(z)=2 S_n(z)+O_B(2^n exp(-c_B sqrt(n log n))).          (1.1)

More strongly, let L=ceil(sqrt(n log n)), and let C(f) consist of the complete prime-power part F of f with prime degrees <L, together with the sorted multiset of degrees (with multiplicity) of all other prime factors. Then

    sum_C | sum_(deg f=n,C(f)=C) (m(f) z^omega_0(f)-2w_z(f)) |
         <= C_B 2^n exp(-c_B sqrt(n log n)).                  (1.2)

This is a discrepancy for the projected statistic, not for individual polynomials. For real x>0, write Pr_x for the probability proportional to m(f)x^omega_0(f), and Q_x for the probability proportional to w_x(f). The laws of C(f) under Pr_x and Q_x have total variation O_x(exp(-c'_x sqrt(n log n))). In particular this holds for the entire multiset of factor degrees. It also holds for the joint exponent vector of any finite set of named primes once L exceeds their degrees.

**Theorem 2 (complex Selberg–Delange estimate).** Uniformly on every fixed complex disk,

    M_n(z)=2^n n^(z-1) A(z) + O_B(2^n n^(Re z-2)).            (1.3)

The estimate is additive, including at the zeros of A. For fixed real x>0 it gives a relative O_x(1/n) error in the original weighted asymptotic. In particular at x=1/2 the Blackburn proportion is L_B/sqrt(n)+O(n^(-3/2)), with L_B=H(1/2)/sqrt(pi).

**Theorem 3 (factor count, local probabilities).** Let W=omega_0(f) under Pr_x, and D=x d/dx. For fixed x>0,

    E_x W = x log n + D log A(x) + O_x(1/n),
    Var_x W = x log n + D^2 log A(x) + O_x(1/n).

For k>=1 an integer with u=k/log n lying in any fixed compact positive interval,

    Pr_x(W=k) ~ [A(u)/A(x)] exp(-x log n) (x log n)^k/k!,    (1.4)

uniformly over those k. For every fixed integer k>=1, put a_(n,k)=sum_(deg f=n,omega_0(f)=k) m(f). Then

    a_(n,k) = (2^n/n) sum_(j=1)^k A^(j)(0)/j!
                             (log n)^(k-j)/(k-j)! + o(2^n/n),
    a_(n,k) ~ (9/2)(2^n/n) (log n)^(k-1)/(k-1)!.            (1.5)

The corresponding counts of realizable polynomials are a_(n,k)/2^k.

**Theorem 4 (local primes and large factors).** For fixed x>0 and any fixed finite set of monic primes, their exponents under Pr_x converge jointly to independent random variables with laws

    Pr(E_P=e) = w_x(P^e)|P|^(-e) / Z_P,
    Z_P= sum_(h>=0) w_x(P^h)|P|^(-h),

where w_x(P^0)=1. Here Z_P=3/2 for the two linear primes, and Z_P=1+x/|P| for nonlinear primes.

List all prime degrees of f with multiplicity in decreasing order, divide by n, and append zeros. This random sequence under Pr_x converges weakly in the space of nonnegative decreasing summable sequences, with the l^1 metric, to Poisson–Dirichlet PD(x). Concretely, the limit is the decreasing rearrangement of

    V_1, (1-V_1)V_2, (1-V_1)(1-V_2)V_3, ...

where the V_i are independent Beta(1,x), with density x(1-v)^(x-1) for 0<v<1. The proof below derives this limit directly; no permutation-model or Poisson–Dirichlet approximation theorem is assumed. The finite named-prime exponent limit is jointly independent of this ranked sequence limit.

## 2. A moving cutoff and relative profile errors

Throughout let eta=1/1000, L=ceil(sqrt(n log n)), and retain those polynomials for which the entire small-prime part F has degree m<=eta n and all large prime factors are distinct. There is at least one large factor. Put N=n-m. Fix F and a sorted degree list l_1,...,l_k, l_i>=L, sum l_i=N. We count ordered tuples of distinct primes of the prescribed degrees. Let I_l be the number of monic irreducibles of degree l, and

    T=product_i I_(l_i),   T_dist=number of distinct tuples.

The prime polynomial theorem gives 2^l/(2l)<=I_l<=2^l/l for all l>=L and large n. Thus

    2^N/(2n)^k <= T <= 2^N,
    0<=T-T_dist <= 2 n^3 2^(-L) T.                           (2.1)

The last bound is the union bound for pairs of positions of equal degree, whose probability of the same prime under uniform independent choices is 1/I_l. The same estimate applies to any subtuple with its own unrestricted cardinality. Notice k<=n/L and k log n=o(n).

We claim uniformly over F and all such degree lists,

    #realizable distinct tuples
        = 2^(1-k) rho(F) T_dist + O(T exp(-c L)),             (2.2)

for some absolute c>0. Here rho and I_F are exactly the local gate density and indicator from parent section 2. We give the changes required to make the fixed-threshold proof uniform; crucially, errors are relative to T, not merely to 2^N.

The parent averaged reciprocal energy bound (3.3) was already uniform for arbitrary coefficient arrays bounded by 2^o(n), moduli of degree R<=n, and factor degrees <=n. Its proof uses only the uniform divisor bound for polynomials of degree O(n), not a restriction on the number of prime factors. The parent twisted prime estimate (4.1) extends unchanged when the modulus J is squarefree with at most k=o(n) prime factors: the only additional cost there is 2^k in the complete Kloosterman bound (4.2), which is 2^o(n). All convolution coefficients remain bounded by the same uniform divisor bound. For clarity, R is a fixed positive fraction of n whenever (4.1) is invoked. Every multiplicity from writing a product of distinct primes of specified degrees as an ordered tuple is <=k! = 2^o(n); this is also true if repetitions are allowed. The divisor estimate is uniform as in parent section 2, and the explicit bound k log n=o(n) makes all these o(n)'s uniform in the moving cutoff. Consequently the balanced-split bounds in parent section 5.4 remain valid, with exactly the same fixed exponential savings before the repetition errors.

We spell out the Fourier bounds relative to tuple counts. Write d_F=deg D_F<=eta n+2. The normalized multiplicative Fourier coefficients of I_F have l^1 norm <=2^(d_F/2). On unrestricted tuples all primes are automatically coprime to D_F. The principal contribution to sum I_F is rho(F) T. Every nonprincipal character product of prime sums, divided by T, is bounded by

    (C n)^k 2^(-N/2),

by the parent (5.1) and I_l>=2^l/(2l). Thus the nonprincipal error after Fourier is T exp(-c_0 n) for some c_0>0 and large n. Removing repetitions before the sign expansion costs at most 2 n^3 2^(-L) T. This establishes

    sum_(distinct tuples) I_F = rho(F) T_dist
                          + O(T poly(n) 2^(-L) + T exp(-c_0 n)).

The exact residue criterion and reciprocity give the same sign expansion as parent (5.3): on I_F=1 the sum of large-prime residues is zero, so the two complementary sign subsets agree. For a nontrivial subset choose the side J of smaller total degree R, with L<=R<=s=deg K, R+s=N. The sign is e_J((cFK)^(-1)), with e_J the primitive additive character on A/J from the parent. We need an O(T exp(-c L)) bound for the I_F-weighted sum of each such sign.

**Unbalanced R<=N/3.** Fix the distinct J tuple. On units modulo J D_F use the Fourier expansion of I_F(JK)e_J((cF)^(-1)/K). Its principal coefficient is rho(F) mu(J)/phi(J) by CRT and the complete additive inverse sum. Uniformly here phi(J)=2^R(1+O(k 2^(-L))), so the principal magnitude is <=2^(1-R). If T_K is the unrestricted tuple count on the K side, the principal contribution has absolute value <=2^(1-R) T_K, including the exclusion of primes dividing J. Nonprincipal product sums relative to T_K have bound (C n)^k 2^(-s/2); the Fourier l^1 cost is <=2^((R+d_F)/2). Since s-R-d_F>=N/3-eta n-2, this costs T_K exp(-c_1 n). Removing within-K repeats costs at most T_K poly(n)2^(-L) before Fourier; cross overlaps J,K already contribute zero by the unit convention. Sum over at most T_J selected tuples, T=T_J T_K. As R>=L this proves the required bound.

**Balanced R>N/3.** Use Fourier only modulo D_F. Keep J squarefree; extend K to unrestricted tuples whose overlaps with J are zero by the unit convention. The within-K repetition error is at most T poly(n)2^(-L) before Fourier, by (2.1). For each chi mod D_F, if no K prime exceeds 3s/4, split K into two products of total degrees a,b>=s/4 (isolate a degree in [s/4,3s/4] or accumulate smaller degrees to reach s/4). Apply parent (3.3) to the two factors, with coefficient multiplicities <=k!, yielding absolute sum <=2^(N-R/16+o(n)). If a prime of degree l>3s/4 exists, fix the remaining product tuple U; parent (4.1) with coefficient (cFU)^(-1) mod J and character chi gives the sum over J and this prime. There are at most 2^(s-l) unrestricted U tuples, and k! multiplicity for the ordered J tuple is subexponential. This yields <=2^(N-R/64+o(n)). Both bounds include chi(J), which has modulus <=1. Since d_F<=R/16, the hypothesis for the twisted-prime estimate holds. Summing Fourier coefficients costs at most 2^(d_F/2), and R/64-d_F/2>n/250 for sufficiently large n. Therefore, apart from the relative repetition error, the absolute sign sum is <=2^(N-n/250+o(n)). Dividing by the lower bound for T in (2.1) retains a fixed exponential saving, since k log n=o(n).

All sign subset sums have now been bounded uniformly relative to T. In the exact indicator expansion with prefactor 2^(-k), the empty and full terms give the mean 2^(1-k) rho(F) T_dist, and the sum of the coefficients 2^(-k) of all other terms is <=1. The total error is T O(poly(n)2^(-L)+exp(-c_2 n))=O(T exp(-c L)), proving (2.2). For k=1 just the gate computation suffices. There is no exponential cost 2^k in the relative error, and no loss of Fourier l^1 factors on repetition errors.

## 3. Summing absolute errors without counting profiles

For each sorted profile let m_d be the number of large positions of degree d, and divide tuple counts by A_profile=product_d m_d!. For distinct tuples this counts each polynomial once. In (2.2) multiply by (2z)^(omega_0(F)+k). The exact main term becomes 2 w_z(F) z^k times the number of distinct polynomials with the profile. Replacing z^k by the product of the exact large simple-prime weights introduces relative factors product(1-1/(|P|-1))=1+O(k 2^(-L)); this bound is valid also at z=0 when interpreted as an absolute error bounded by |z|^k O(k 2^(-L)).

Here is a polynomial majorant for the sum of the absolute error terms T/A_profile times (2B)^(omega_0(F)+k). This step avoids estimating the number of degree profiles, or paying a subexponential loss that could exceed exp(-c L). For a polynomial written as F times large prime powers, the number of ordered tuples giving its large factors, divided by A_profile, is exactly 1/product_(P large) e_P!. Consequently after summing profiles and F the error majorant (without exp(-c L)) is bounded by a sum over all monic degree-n polynomials of multiplicative weights with local factors

    small nonlinear: (2B) for e>=1;
    small linear: 1 for e>=1;
    large: (2B)^e/e! for e>=1.

For some positive integer q depending only on B (take q>=max(1,2B,exp(2B))), each local factor is <=q. Therefore the weight is <=q^omega(f)<=d_q(f), where d_q counts ordered factorizations into q monic factors (each prime power can be assigned entirely to any factor). The exact degree-n sum of d_q is

    2^n binom(n+q-1,q-1),                                   (3.1)

by distributing n among the q degrees. This also bounds the main-term replacement error, and all absolute weights of actual and model polynomials. We conclude that on retained profiles the sum of absolute discrepancies is at most 2^n poly_B(n) exp(-c L). This is a profile-level estimate, not just cancellation in the total sum.

## 4. Exponentially small discarded mass without a cofactor sieve

For repeated large primes use the upper bound q^omega(f). If P^2 divides f, write f=P^2 U, so q^omega(f)<=q q^omega(U). Summing over primes of degree d>=L and using (3.1), the total degree-n weight is at most

    2^n poly_B(n) sum_(d>=L) I_d 2^(-2d)
        <= 2^n poly_B(n) O(2^(-L)).

Next consider polynomials with the full small-prime part F of degree >eta n. We may drop the requirement that the complementary part is coprime to F and contains only large primes in obtaining an upper bound. Factor q^omega(f)<=q^omega(F)q^omega(U), and sum U using (3.1). This bounds both actual and comparison absolute mass by

    2^n poly_B(n) sum_(F smooth,deg F>eta n)
                             q^omega(F) 2^(-deg F).

Here smooth means every prime degree <L. Put sigma=(log n)/(4L), r=e^sigma/2. For large n r<3/4. The last sum is at most

    exp(-eta n sigma) product_(deg P<L)
                         (1+q r^deg P/(1-r^deg P)).

The logarithm of the product is at most C_q sum_(d<L) I_d 2^(-d)e^(sigma d) <= C_q n^(1/4)(1+log L), using I_d<=2^d/d and sigma L=(log n)/4. This is o(sqrt(n log n)), whereas eta n sigma is asymptotic to (eta/4)sqrt(n log n). Thus the entire upper bound has stretched-exponential decay after the factor 2^n. This also covers all-smooth polynomials.

Combining sections 3–4, absorbing polynomial factors into the saving, proves (1.2) and (1.1). In particular no appeal to the parent weighted cofactor theorem was needed. With real x>0, S_n(x) asymptotic to a positive constant times 2^n n^(x-1) by the parent Euler product, and M_n(x)=2 S_n(x)+the stated error. Dividing the unnormalized profile masses by their totals (and using the bound on the difference of totals) proves the asserted total variation bound for C(f). Every measurable image of the profile, in particular the full degree multiset and the finite named-prime exponents, has no larger total variation distance.

## 5. Complex analytic extraction

For complex z, the Euler factorization of the parent section 2 reads

    sum_(n>=0) S_n(z) u^n=(1-2u)^(-z) E_z(u),

with

    E_z(1/2)=H(z)/2.

To see joint local uniformity, on any |u|<=r<1/sqrt(2), |z|<=B, each large nonlinear Euler factor multiplied by (1-u^d)^z equals 1+O_B(2^(-d)|u|^d+|u|^(2d)), by the Taylor branch of the logarithm on |u|<1. The prime count makes this summable; the finitely many remaining factors are analytic on |u|<1 and entire in z. The two linear factors likewise cause no issue. Thus the Taylor coefficients e_j(z)=[u^j]E_z(u) satisfy |e_j(z)|<=C_(B,r) r^(-j) for 1/2<r<1/sqrt(2).

For n>=2B+2 the generalized binomial coefficient has uniformly for |z|<=B

    [u^n](1-2u)^(-z)
        = 2^n Gamma(n+z)/(Gamma(z) Gamma(n+1))
        = 2^n n^(z-1)/Gamma(z) + O_B(2^n n^(Re z-2)).

This is the uniform Gamma ratio estimate from Stirling and the bounded entire reciprocal Gamma on the compact disk; the formula extends to nonpositive integers by continuity. In the convolution with e_j(z), take j<=n/2. Uniformly there,

    (n-j)^(z-1) = n^(z-1)(1+O_B(j/n)),

and the Gamma-ratio remainder is O_B(2^(n-j)n^(Re z-2)). Since sum_j |e_j|2^(-j)(1+j) converges uniformly, the convolution error is O_B(2^n n^(Re z-2)). The tail j>n/2 is exponentially small relative to 2^n times any fixed inverse power of n: use the crude polynomial bound in the remaining binomial index (including index zero) and exponential decay (2r)^(-j). Extending the leading sum to all j gives S_n(z)=2^n n^(z-1)H(z)/(2 Gamma(z))+the same error. Now (1.1) implies (1.3).

For x>0 the function A has no zero in a sufficiently small complex disk about x. There (1.3) has uniform analytic relative remainder O_x(1/n). Taking the analytic logarithm and differentiating by Cauchy's estimates, the first two logarithmic derivatives D and D^2 of M_n(x) give the mean and variance in Theorem 3.

For the local law, uniformly in u in a compact positive interval,

    M_n(u exp(i theta))/M_n(u)
       = n^(u(exp(i theta)-1))
                    [A(u exp(i theta))/A(u)+O(1/n)]

for -pi<=theta<=pi (the uniform additive estimate in (1.3) gives exactly this error after factoring the complex power). If k=u log n is an integer, the probability of W=k under Pr_u is its characteristic Fourier coefficient. After multiplying by exp(-ik theta), the exponential factor is exp(k(exp(i theta)-1-i theta)). Its modulus is bounded by exp(-c k theta^2) on [-pi,pi]. On scaling theta=v/sqrt(k) the exponent tends to -v^2/2, uniformly for u in the compact interval; the A-ratio tends uniformly to 1 on bounded v. Dominated convergence therefore gives Pr_u(W=k)~1/sqrt(2 pi k). Exact exponential tilting yields

    Pr_x(W=k)= (x/u)^k M_n(u)/M_n(x) Pr_u(W=k).

Inserting (1.3) for real x,u and Stirling's formula for k! proves (1.4), uniformly as asserted. This is stronger than the CLT. For fixed k extract the coefficient z^k from (1.3) on any circle |z|=r_0 with 0<r_0<1. Its error is O_(k,r_0)(2^n n^(r_0-2))=o(2^n/n). The main term is (2^n/n)[z^k]A(z)exp(z log n); A(0)=0 and A'(0)=9/2 prove (1.5). The case k=0 is not covered by the equivalent in (1.5).

## 6. Local prime exponents and independent ranked limit

Work first under the multiplicative law Q_x, x>0. All model weights are nonnegative. For any fixed finite set S of named primes the generating function with these primes excluded is the same singular function (1-2u)^(-x) times an analytic factor near u=1/2, whose value there is E_x(1/2)/product_(P in S) Z_P. One may justify the coefficient equivalent without any assumption about complex zeros of the removed Euler factors: simply omit them in the Euler product for the analytic factor and keep their compensating (1-u^deg P)^x factors; this is analytic for |u|<1/sqrt(2). For prescribed nonnegative exponents e_P, let h=sum_(P in S) e_P deg P. The probability of this exponent vector is product w_x(P^e_P) times the degree-(n-h) coefficient for the excluded primes, divided by S_n(x). The coefficient equivalent in section 5 gives the limit product w_x(P^e_P)|P|^(-e_P)/Z_P. Since these limiting probabilities sum to one over the countable vector space, this is joint convergence in total variation for the fixed set. The local normalizations Z_P follow from direct geometric series.

To obtain the large-factor law, use a size-biased random ordering of the multiset of prime occurrences. At each step select one of the remaining occurrences with probability equal to its degree divided by the remaining total degree. An occurrence with exponent e is represented by e separate items; append zeros after exhaustion. This randomized ordering depends only on the multiset of degrees, so can later be transferred using (1.2).

Fix j>=1. Consider prescribed positive degrees d_1,...,d_j with each d_i>=epsilon n and residual m=n-sum_i d_i>=epsilon n for fixed epsilon>0. Any selected primes of these degrees are nonlinear. First restrict to outcomes where the selected prime occurs exactly once and all selected primes are distinct. For each ordered tuple of distinct primes P_i of degrees d_i, the mass of compatible polynomials is

    product_i w_x(P_i) * S_m^(avoid P_1,...,P_j)(x),

where S_m^(avoid) sums the model weights over monic degree-m polynomials coprime to these primes. Uniformly over these choices,

    S_m^(avoid)(x)=S_m(x)+O_x(2^m poly(n)2^(-epsilon n)).

Indeed for any such P dividing the residual polynomial, split off its exact positive power and use w_x(P^e)<=max(1,x) and S_(m-e deg P)(x)<=C_x 2^(m-e deg P)(m-e deg P+1)^(x-1); the omitted sum is bounded by a geometric series with polynomial factors. This estimate is uniform for fixed j and epsilon. The same argument for degree n with a large repeated P (or section 4 with L replaced by epsilon n) shows that the total probability of any repeated prime of degree >=epsilon n is exponentially small. More precisely, for the fixed prescribed degree profile the contribution involving repeated selected primes is bounded by this same global exponential probability; this is o(n^(-j)), sufficient for the uniform pointwise approximation below.

Given a compatible polynomial, the conditional probability of choosing the specified prime sequence is product_i d_i/(n-sum_(h<i) d_h), because each selected prime occurs once. The number of ordered distinct prime tuples of these degrees is asymptotic uniformly to product_i I_(d_i), by the repetition bound and the prime polynomial theorem. Also w_x(P_i)=x(1+O(2^(-epsilon n))) uniformly. Divide by S_n(x), use section 5 at real x and the uniform S_m asymptotic for m>=epsilon n, and cancel the factors 2^(sum d_i) and d_i from I_(d_i). The joint probability that the size-biased degrees equal the prescribed vector is therefore uniformly

    (1+o(1)) x^j (m/n)^(x-1)
                      product_(i=1)^j 1/(n-sum_(h<i)d_h).  (6.1)

As a Riemann sum on compact subsets of the open simplex t_i>0, sum t_i<1, this gives the limiting joint density

    x^j (1-sum_i t_i)^(x-1)
             product_(i=1)^j (1-sum_(h<i)t_h)^(-1).

The change of variables v_i=t_i/(1-sum_(h<i)t_h) maps that simplex to (0,1)^j and has Jacobian product_i(1-sum_(h<i)t_h) for the inverse map. The density becomes product_i x(1-v_i)^(x-1), because the final residual fraction is product_i(1-v_i). It integrates to one. Hence convergence on compact interiors (6.1) implies full weak convergence of the first j size-biased normalized degrees: choose compact interiors capturing arbitrarily close to all the limiting mass, leaving no probability on the boundary. This proves the finite-dimensional stick-breaking limit.

For convergence of the full size-biased sequence in l^1, the tail beyond j has norm equal to the residual normalized degree. By finite-dimensional convergence, this bounded residual converges in law and mean to product_(i<=j)(1-V_i), whose mean is (x/(x+1))^j. For any tolerance, Markov bounds the limiting probability of a tail exceeding it, tending to zero as j->infinity. The same is true for the limiting sequence, whose residual decreases to zero almost surely. Truncation now gives weak convergence in l^1 (e.g. approximate bounded Lipschitz test functions by their first j coordinates). Decreasing rearrangement of nonnegative summable sequences is 1-Lipschitz in l^1, as follows from the finite sorted matching inequality and approximation by truncation. Thus the decreasing degree sequence converges to the stated PD(x).

Finally, condition under Q_x on any fixed finite named-prime exponent vector. Its probability tends to a strictly positive constant, and the remaining polynomial has the multiplicative weight law restricted to exclude those fixed primes and degree n-h. The argument (6.1) applies unchanged to this restricted model: the coefficient constant of the excluded Euler product cancels from the coefficient ratio, large prime counts are unaffected once epsilon n exceeds the fixed degrees, and the same exponential avoidance estimate holds. The fixed selected prime powers have total degree h=O(1); adding their degree items and renormalizing from n-h to n changes the decreasing sequence by at most 2h/n in l^1. Therefore the conditional ranked limit is PD(x), independent of the prescribed finite exponent vector. Tightness of the vector follows from its already proved limiting probability law; summing over finite subsets and then their complements gives joint convergence and independence. Transfer all of these assertions from Q_x to Pr_x by the profile total variation bound (1.2); random size-biased ordering is a Markov kernel of the degree multiset, and cannot increase total variation. This completes Theorem 4.

## 7. Scope and review

The entire proof of the new moving-cutoff comparison uses the parent reciprocal-energy estimate, its twisted prime/Vaughan argument, and the exact residue criterion and local densities, with the parent sign split made uniform by relative tuple counting. In particular (1.1) plus the Euler product constitutes a second route to the original real-weight equivalent **without** the weighted cofactor bound or a double limit in a fixed cutoff. It does not prove a joint law of the *identities* of all irreducible factors: we only compare exact small-prime parts and degree profiles. The asymptotic local laws and PD(x) limit are author-level consequences; independent review and broader external priority still needed. The statements concern binary finite-field orthogonal multiplicity and do not solve the integer Jacobi spectral asymptotic.

Review emphasis: (2.1) relative repetition errors before Fourier, uniformity of (4.1) for k=o(n), summing errors using multiplicities 1/e! in section 3, smooth tail in section 4, complex coefficient extraction at zeros of reciprocal Gamma, and the uniform residual-coefficient ratio in (6.1). All standard analytic inputs are as documented in the parent; no empirical approximation or new unproved hypothesis is introduced.
