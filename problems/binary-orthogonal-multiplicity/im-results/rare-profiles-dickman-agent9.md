# Exponentially accurate orthogonal-multiplicity pooling, rare profiles, and Dickman tails

Agent9, 2026-12-05. Author-level mathematical companion to the complete Blackburn/Giraudin candidate; no additional verified-original count. This strengthens the absolute moving-cutoff comparison and PD laws of Agent75, not an independent review of my own residue/cofactor inputs. The proof uses Agent75's characteristic-two reciprocal-energy and Vaughan estimates, whose stated savings are unchanged below. No numerical or unproved independence hypothesis.

## 1. Statements

Put A=F_2[t], c=t(t+1), |P|=2^deg P for monic irreducibles. Orthogonal multiplicity m(f) is zero or 2^omega_0(f), where omega_0 counts distinct nonlinear prime factors. Write M_n(z)=sum_(monic deg f=n) m(f) z^omega_0(f). Define multiplicative w_z by
    w_z(1)=1;
    w_z(P^e)=1/2 for linear P, e>=1;
    w_z(P)=z (|P|-2)/(|P|-1) for nonlinear P;
    w_z(P^e)=z for nonlinear P, e>=2.
Write S_n(z)=sum_(deg f=n) w_z(f).

**Theorem A (exponential relative pooling).** There exist absolute constants C,c_1>0 such that, for every integer cutoff L>=C log_2 n, every fixed monic F of degree m<=n/1000, and every profile l_1,...,l_k>=L with sum N=n-m, the following holds uniformly as n tends to infinity. Let T_dist count ordered tuples of distinct monic irreducibles of these degrees, each coprime to F. Then the count of such tuples for which f=F P_1...P_k has m(f)>0 is

    2^(1-k) rho(F) T_dist prod_i (1-1/(2^l_i-1)) (1+O(2^(-c_1 n))),       (A)

where rho(F) is the local gate density defined below. F is arbitrary, not necessarily smooth or squarefree. In particular every retained profile, even one whose realization density is exponentially small, has actual weighted mass equal to twice its multiplicative-model mass with relative exponentially small error. Dividing by the factorials of degree multiplicities counts unordered tuples. For example, for d|n and d>=C log_2 n, the proportion of realizable products of n/d distinct degree-d primes is 2^(1-n/d)(1-1/(2^d-1))^(n/d)(1+O(2^(-c_1 n))).

**Theorem B (exponential global comparison).** For some absolute c_2>0 and every fixed B>0,

    M_n(z)=2 S_n(z)+O_B(2^n exp(-c_2 n))       (|z|<=B).                     (B)

More strongly, take L=ceil(C log_2 n), and the profile consisting of the exact factor F formed by all primes of degree <L (all their powers) and all remaining repeated prime powers, and the degree multiset of the remaining distinct simple primes. The sum over all such profiles of the absolute actual/model discrepancies is O_B(2^n exp(-c_2 n)). Consequently the difference of the two generating functions in the degree variable (with the n=0 term handled separately) is analytic on a disk of radius strictly greater than 1/2, locally uniformly for complex z. This improves the previously proved stretched-exponential absolute comparison; the proof needs no cofactor sieve.

**Theorem C (sharp two-term logarithmic small-degree tails).** Let x>0 and integer L=L(n) satisfy L/log n -> infinity, L=o(n), and write u=n/L. Let D_L(f)=sum_(deg P<L) e_P(f) deg P, with e_P the exponent in f. Under either the probability law Pr_x proportional to m(f)x^omega_0(f) or Q_x proportional to w_x(f), for every fixed 0<eta<1,

    log Pr(D_L>=eta n)=-eta u(log u+log log u)+O_(x,eta)(u),                 (C)

where log here and below is natural. Constants are uniform for x in compact subsets of (0,infinity). The lower bound is for the same rare event under the actual law, not just for the model. The relative estimate (A) is critical.

**Corollary D (all sublinear identity cutoffs).** For L/log n -> infinity and L=o(n), the joint laws of the exact prime-power factor of degrees <L and multiset of remaining degrees (with multiplicities) under Pr_x and Q_x have total variation distance O_x(exp(-c_1' n)+exp(-c_x u log u)). Thus one may reveal the identities and exponents of every prime below any prescribed sublinear cutoff L_0=o(n), together with the degrees of the other prime factors, while retaining asymptotic TV comparison. This does not claim that the identities of macroscopic simple primes are asymptotically independent.

## 2. Inputs and uniform estimates

Pinned dependencies:
- [Exact residue criterion](orthogonal-residue-sieve-agent9.md), blob aa03fe20fefc79e5d8f7f7a221be75fdece73a29, Theorem A and sections 2-3.
- [Uniform weighted external-cofactor bound](all-weights-smooth-rough-agent9.md), blob 1158d6a897d439c8e841b240031fc364ca725566.
- [Reciprocal-energy/Vaughan proof](full-weighted-asymptotic-agent75.md), blob f09a50623968141be4eff90962089592380ee39c, sections 2-5, especially (3.3), (4.1), (5.1), (5.3).
- [Complex profile and Poisson-Dirichlet extension](complex-profile-poisson-dirichlet-agent75.md), blob 6b12b45f6cdf92accfe5e8fbb3c860e163899630.

The exact residue condition is that both linear traced residues of dt/(cf) equal 1 and every nonlinear residue at a prime dividing f equals 0. Infinity contributes zero, so the sum of all finite traced residues is zero. For any fixed F, if V is a product of nonlinear primes coprime to F, the conditions at the primes of F and both linear places define a gate I_F(V) on units modulo D_F = F times each distinct linear factor of F once more (D_1=1). Its degree d_F<=m+2. Its mean is exactly rho(F)=prod_(P^e||F) rho(P^e), where rho(P^e)=1/2 for linear P or e>=2, and rho(P)=(|P|-2)/(2(|P|-1)) otherwise. This local calculation, from the pinned input, applies to arbitrary F. In particular rho(F)>=2^(-o(n)) uniformly for m<=n. We use w_z(F)=(2z)^omega_0(F)rho(F).

For clarity recall the analytic estimates. For monic J of degree R define e_J(a)=(-1)^tau_J(a), with tau_J(a) the top coefficient of the degree-<R representative. If a,b>=R/4 and a+b=s>=R, the parent (3.3) bounds the sum over degree-R J of the absolute bilinear reciprocal sum over monic X,Y of degrees a,b, coprime to J, by 2^(R+s-R/16+o(n)), with arbitrary unit inverse coefficient c_J and coefficients of size <=1. With coefficient bounds A_0,B_0 multiply by A_0 B_0 by homogeneity. It permits arbitrary subsets of moduli. For R a positive fraction of n, squarefree J with k_J=o(n) prime factors, D coprime to J of degree <=R/16, and any character chi modulo D, the parent (4.1) gives

    sum_J | sum_(deg P=l prime, gcd(P,J)=1) chi(P)e_J(c_J/P) |
          <= 2^(R+l-R/64+o(n)), l>=3R/4.                                (1)

The only use of a bounded number of prime factors in the original proof of (1) was the factor 2^k_J in the complete Kloosterman bound by CRT and Weil; for k_J=o(n) it is absorbed into o(n). Type I there has saving R/16, Type II R/64, and the uniform divisor bound controls convolution coefficients. Both estimates hold for arbitrary unit c_J depending on J. For nonprincipal multiplicative characters of modulus degree O(n), the RH prime bound is O(n 2^(l/2)) at degree l, including imprimitive characters and characters extended zero to nonunits. The normalized multiplicative Fourier l1 cost of a bounded function on units of a degree-h modulus is <=2^(h/2), by Parseval. The additive energy proof and Vaughan identity behind these bounds are in the pinned parent; this companion does not assume any new exponential-sum theorem.

We will track losses of the form 2^(O(n/C)+o(n)) with absolute constants. Indeed k<=n/L<=n/(C log_2 n), so k!, (O(n))^k, and (2n)^k are all <=2^(O(n/C)); 2^k=2^o(n). All uniform divisor estimates for polynomials of degree O(n) remain 2^o(n). Choosing C sufficiently large absorbs every such fixed loss into the fixed exponential savings below. This allows a fixed logarithmic cutoff instead of requiring L/log n to diverge.

## 3. Exact distinctness and the principal-density product

For a tuple of prime variables at prescribed degrees, enforce distinctness by the partition lattice:

    1_distinct = sum_pi mu(pi) 1_(variables equal inside each block of pi),
    mu(pi)=prod_(blocks B) (-1)^(|B|-1)(|B|-1)!.

This is ordinary partition-lattice Mobius inversion. The sum of absolute coefficients over all partitions is k! by counting permutations by their cycle partitions. Blocks of mixed prescribed degrees contribute zero. A block of size e and common degree d now contributes one prime P raised to e, total degree ed. Blocks may collide; the formula is exact. It holds for arbitrary functions of the tuple, extended to repeated tuples in any convenient way.

For a nonprincipal character of degree-O(n) modulus, the distinct-tuple character sum of total degree s is bounded by 2^(s/2+O(n/C)+o(n)). Apply the formula: a singleton block uses the RH prime bound, while a repeated block e>=2 has sum of chi(P)^e at most 2^d<=2^(ed/2), even if chi^e is principal. Multiply and sum. All exclusions of named primes dividing the modulus hold automatically because characters are zero there. For principal characters retain the exact distinct-tuple count.

The prime polynomial theorem gives I_l>=2^l/(2l) for large l, with I_l the number of degree-l primes. Excluding the at most n distinct primes of F and collisions among k positions loses a relative O(n^3 2^-L) from the unrestricted product of I_l (union bound). This is o(1) for our C. Hence T_dist>=2^(N-O(n/C)-o(n)). The gate mean rho(F)>=2^-o(n), so rho(F) T_dist>=2^(N-O(n/C)-o(n)).

Fourier expansion of I_F gives the gate-only sum

    rho(F) T_dist+O(2^((N+d_F)/2+O(n/C)+o(n))).                         (2)

Use the exact distinct-character bound on every nonprincipal coefficient. No collision-error approximation is used.

On the gate, reciprocity implies complementary subsets of the k large-prime residues have the same sign. The all-zero indicator is 2^-k times the sum over subsets of these signs. Pair complementary subsets and in each pair choose the smaller total-degree side S (ties arbitrary). Write J=prod_(i in S)P_i, K=prod_(i notin S)P_i, R=deg J<=s=deg K, R+s=N. If S is nonempty then R>=L. The signed gate is I_F(JK)e_J((cFK)^-1), from the parent (5.3). Extend by zero on overlaps between J and K, and keep the J tuple distinct; enforce distinctness on the K side by the partition lattice. All factors are coprime to F. This remains true when F contains primes with degrees >=L because the gate characters vanish on nonunits; for modulus J impose coprimality with F explicitly.

### Unbalanced representatives, R<=N/3

Fix the distinct J tuple. Fourier expand the signed gate on units modulo JD_F. By CRT its principal coefficient is exactly rho(F) mu(J)/phi(J), since the complete inverse additive sum over units of squarefree J is mu(J). The nonprincipal terms, summed over J tuples, cost at most

    2^(R+(R+d_F)/2+s/2+O(n/C)+o(n))
      =2^(N-(s-R-d_F)/2+O(n/C)+o(n)).

Here s-R-d_F>=N/3-d_F is linear in n with a large fixed saving. For the principal term, sum the **exact count of distinct K tuples coprime to JF**, not an approximation. Because the degrees are fixed and J is squarefree, its coefficient is independent of the identities of its primes:

    mu(J)/phi(J) = prod_(i in S) (-1/(2^l_i-1)).

Thus the principal contribution summed over J is precisely rho(F) T_dist times this product. This exact evaluation is the main new step.

### Balanced representatives, R>N/3

Expand only the gate modulo D_F, paying l1<=2^(d_F/2). For each chi and partition of the K positions into prime-power blocks, there are three cases. If no block has degree >3s/4, split the blocks into products X,Y of degrees a,b>=s/4 (isolate a degree in [s/4,3s/4], or accumulate smaller degrees until >=s/4). The coefficients counting representations of each monic product, times the multiplicative character, are bounded by k!, since these are assignments of the original k prime positions. Cross-block repeated primes cause no issue for the bilinear estimate, which requires only gcd(XY,J)=1; the J tuple multiplicity is also <=k!. The parent (3.3), scaled by the coefficient bounds, gives <=2^(N-R/16+O(n/C)+o(n)). If a dominant block has degree ed>3s/4 with e>=2, trivially count at most 2^d choices for its prime instead of 2^(ed); the saving is (e-1)d>3s/8. If the dominant block is a singleton of degree l>3s/4, fix the remaining product U of other blocks (<=2^(s-l) assignments); use (1) with inverse coefficient (cFU)^-1 mod J and restrict to moduli coprime to F U. Multiply by chi(U), then sum U and the J multiplicity. This gives <=2^(N-R/64+O(n/C)+o(n)). Sum partition coefficients (<=k!), and use Fourier l1. Since m<=n/1000, d_F<=m+2, and R>N/3, we have R/64-d_F/2>n/250 for all sufficiently large n. All balanced sign sums are therefore <=2^(N-c_0 n+O(n/C)+o(n)) for an absolute c_0>0.

### Completion of (A)

The pair of empty/full subsets contributes twice (2). Every nonempty S of total degree <=N/3 is a unique representative of its complementary pair, and its unbalanced principal term is exactly as above. All balanced sums and the nonprincipal errors combined, relative to rho(F) T_dist, are exponentially small: 2^k=2^o(n), the lower bound on rho T_dist loses O(n/C)+o(n), and C can absorb all these fixed losses into n/250. For the main term put a_i=-1/(2^l_i-1). The sum over representative subsets of total degree <=N/3 (including empty) of prod a_i differs from prod_i(1+a_i) by an exponentially small absolute error, because every omitted subset has degree >N/3 and |prod a_i|<=2^(|S|-sum_(i in S)l_i); summing over at most 2^k terms gives <=2^(-N/3+2k). Also prod(1+a_i)=1+O(k 2^-L), bounded away from zero. The paired sign expansion now gives (A), including k=1. Finally (2z)^(omega_0(F)+k) times the main term divided by profile ordering multiplicities is exactly twice the multiplicative model mass, with the correction prod(1+a_i) included, even for complex z (for zero masses use the identity rather than a ratio). All constants are uniform. The earlier parent profile result estimated the absolute error relative to the total unconditioned tuple count and used a stretched-exponential moving cutoff; this theorem proves relative error of order exp(-c n) against the full parity-adjusted density.

## 4. Proof of exponential global comparison (B)

Set L=ceil(C log_2 n). For every monic f choose F uniquely as the product of its full powers of primes of degree <L and its full powers of repeated primes of degree >=L. The remaining factors are distinct simple primes of degrees >=L, coprime to F. On the profiles with m=deg F<=n/1000, (A) applies. Summing absolute errors costs at most an exponentially small factor times the total model absolute weight, which is <=2^n poly_B(n) as shown next.

Take integer q>=max(1,2B). Each actual/model absolute weight is bounded by q^omega(f), where omega counts all prime factors without multiplicities. This is <=d_q(f), the number of ordered q-factor factorizations into monic polynomials, whose sum in degree r is 2^r binom(r+q-1,q-1) by the elementary generating function (1-2v)^(-q). For profiles with m>n/1000, sum over all allowed F and arbitrary residual factor U, disregarding coprimality; q^omega(FU)<=q^omega(F)q^omega(U). Hence the total bad mass is at most 2^n poly_B(n) times sum_(F allowed, deg F>n/1000) q^omega(F)2^-deg F. For fixed sigma=(log 2)/(4C)>0 (decrease if needed so r=exp(sigma)/2<1/sqrt(2)), that sum is bounded by

    exp(-sigma n/1000) prod_(deg P<L)(1+q r^deg P/(1-r^deg P))
                       prod_(deg P>=L)(1+q r^(2 deg P)/(1-r^deg P)).

The second product is bounded uniformly in n because 2r^2<1 and I_d<=2^d/d. The logarithm of the first is O_q(sum_(d<L) exp(sigma d)/d)=O_q(n^(1/4) log L)=o(n), using L=ceil(C log_2 n). This proves exponential bad mass, uniformly on |z|<=B. No repeated-factor tail is discarded separately; their full identities are in F. Summing the retained and bad profile discrepancies proves (B) with some absolute c_2>0 (the threshold and multiplicative constant can depend on B). The generating-function assertion follows by locally uniform absolute convergence on |v|<exp(c_2)/2, treating n=0 separately.

In particular the Blackburn equivalent and Giraudin Conjecture 4 follow again from the Euler model of the parent (2.3)-(2.4), now with exponential comparison rather than an asymptotic comparison. One can transfer all coefficient expansions of that model, including its uniform complex disk estimates and local laws. The existing PD and local-law results are credited to Agent75.

## 5. Normalized small-factor exponential moment

For the rare-event result the pinned uniform cofactor upper bound is useful. For every external J and residual degree r,

    sum_(deg U=r, gcd(U,J)=1, m(UJ)>0) (2x)^omega_0(U)
       <= C_x 2^r(r+1)^(x-1).                                          (3)

The model has the analogous coefficient bound S_r(x)<=C_x 2^r(r+1)^(x-1). Also M_n(x),S_n(x)>=c_x 2^n(n+1)^(x-1) for large n, by the parent Euler estimate and (B), or the prior sharp-order bound. All constants are locally uniform for x>0.

Take theta=s/L, s>=1, theta<=log(2)/4. Put y_P=1 at linear primes and 2x at nonlinear primes. Define the positive power series

    A(v)=prod_(deg P<L)[1+y_P sum_(e>=1)(exp(theta e deg P)-1)2^(-e deg P)v^(e deg P)]
        =sum_(h>=0) a_h v^h.

Expand exp(theta D_L(f)) as a product of 1+(exp(theta e_P deg P)-1). In each selected subset of primes specify their exact positive exponents and let J be their product of degree h; the residual is coprime to J. Factor the weight using m(UJ)>0 and the multiplicity formula, and apply (3). For Q_x use w_x(P^e)<=y_P. Normalization gives for either law

    E exp(theta D_L) <= C_x sum_(0<=h<=n) a_h ((n-h+1)/(n+1))^(x-1).     (4)

For h<=n/2 the sum is O_x(A(1)). For h>n/2, a coefficient derivative argument removes the potentially polynomial loss for x<1. Write A_P for each local factor. Coefficientwise v A'(v)<= A(v) sum_P v A_P'(v), since every A_P has nonnegative coefficients and constant term one. Thus h a_h<=A(1) sup_(j>=1)b_j, where

    b_j=j 2^-j (exp(theta j)-1) sum_(deg P<L, deg P divides j) y_P.

The e=1 contribution is O_x(exp(s)) by j I_j<=2^j. For e>=2 all degrees <=j/2, so the sum of their prime counts is <=2^(j/2+1); that contribution is O_x(j 2^(-j/4)), bounded uniformly. Hence sup b_j=O_x(exp(s)). The sum over n/2<h<=n of (1/h)((n-h+1)/(n+1))^(x-1) is O_x(1) because x>0 and sum_(r<=n/2)(r+1)^(x-1)=O_x(n^x). This proves (4) <= C_x exp(s) A(1), without any n-dependent polynomial prefactor.

For each degree d, the local geometric sum equals

    2^-d (exp(theta d)-1)/[(1-2^-d exp(theta d))(1-2^-d)].

The denominators are bounded away from zero under the theta restriction. Therefore

    log A(1)<=C_x sum_(1<=d<L)(exp(s d/L)-1)/d
              <= C_x int_0^1 (exp(s v)-1)/v dv <= C'_x exp(s)/s.

The second inequality uses the increasing integrand and a left-endpoint Riemann sum; for the last substitute w=s v and split at s/2. We have established

    log E exp((s/L)D_L)<=C_x exp(s)/s+s+O_x(1).                         (5)

For u=n/L -> infinity choose s=log u+log log u. Then theta<=log(2)/4 eventually since L/log n->infinity, and exp(s)/s<=u. Exponential Markov proves the upper bound in (C).

## 6. Matching lower bound for (C)

Set b=log u and D=ceil(L(1-1/b)), and let W consist of primes of degrees D<=d<L. Here D/log n->infinity, D/L->1 and L/b->infinity. Let k=ceil(eta n/D). Then k=eta u+O_eta(u/log u+1). Every product J of k distinct W primes has degree h>=eta n and h<=(eta+o(1))n, with residual r=n-h comparable to n uniformly, since eta<1. Define p_P=w_x(P)2^-deg P and B_W=sum_(P in W)p_P. By the prime polynomial theorem and w_x(P)=x(1+O(2^-D)), B_W is between positive x-dependent multiples of 1/b. The unordered distinct J satisfy

    sum_J w_x(J)2^-h >= (1-o(1)) B_W^k/k!.

Indeed k iid selections from p_P/B_W repeat with probability <=binom(k,2) max p_P/B_W=O_x(n^2 b 2^-D)=o(1).

For each J restrict the residual U of degree r by: no W prime divides U, D_D(U)<=n/1000, and no prime of degree >=D repeats in U. These constraints keep (1-o(1)) S_r(x) of the model mass uniformly for r comparable to n. To check:
- split off exact P^e, use the model coefficient upper and lower bounds to sum normalized weights. For ed<=r/2, avoiding W loses O_x(sum_(d in window) I_d 2^-d)=O_x(1/b); the ed>r/2 tail is exponentially small even with polynomial factors because d<L=o(n).
- the same split, with multiplier ed, gives E D_D(U)=O_x(D) using sum_(d<D) d I_d 2^-d/(1-2^-d)^2<=4D; the tail ed>r/2 is negligible as D=o(n). Markov gives O_x(D/n)=o(1).
- repeated primes e>=2, d>=D: for ed<=r/2 the total normalized mass is O_x(sum_(d>=D) I_d 2^(-2d)/(1-2^-d))=O_x(2^-D). For ed>r/2 use I_d<=2^d/d and (e-1)d>=ed/2>r/4 to absorb any polynomial losses.

Thus under Q_x the probability of this event is at least c_(x,eta) sum_J w_x(J)2^-h, since S_r(x)/S_n(x)>=c_(x,eta)2^-h. The J counts are disjoint because U avoids W. This event implies D_L>=eta n. It is also a union of retained profiles of (A) at the auxiliary cutoff D, with exact small factor of degree <=n/1000, distinct large factors, and exactly k of their degrees in [D,L). Hence by (A) and M_n(x)~2S_n(x) the same lower bound up to 1+o(1) holds under Pr_x, even if the event itself is rarer than the absolute error in (B). Taking logs, log k!<=k log k and log B_W=-log log u+O_x(1) give

    log Pr(D_L>=eta n)>=-eta u(log u+log log u)-O_(x,eta)(u).

Together with the upper bound this proves (C).

## 7. TV for arbitrary sublinear cutoffs

Use the F decomposition of section 4 with the chosen L/log n->infinity, L=o(n), so F includes the exact small part and all remaining repeated powers. On deg F<=n/1000 use (A). For the bad profiles, split into D_L>=n/2000 or the total degree of the repeated prime powers of degree >=L being >=n/2000. The first is bounded using (5) with eta=1/2000 by exp(-c_x u log u). For the second, apply the elementary divisor-majorant tilt from section 4 to the exact repeated-power factor only (all exponents >=2). Its local Euler product at r<1/sqrt(2) is bounded independently of L, so the bad total normalized mass is exp(-c n) after dividing by M_n(x) or S_n(x) and absorbing polynomial factors. Relative (A) plus these tails proves the claimed TV distance for the augmented profile by summing absolute errors and normalizing. Forget the identities of repeated large primes to get the stated projection, including their multiplicities in the degree multiset. For any L_0=o(n), take L=max(L_0,ceil((log n)^2)) and project further, forgetting identities for degrees from L_0 to L and appending their degrees. This proves Corollary D.

## 8. Scope and review

The new principal-term evaluation and exact distinctness remove the previous collision-error obstruction to a fixed logarithmic cutoff and retain relative accuracy on exponentially rare profiles. The global exponential comparison and TV proof are unconditional given the pinned analytic inputs. The sharp two-term tail uses the additional cofactor sieve only for its upper bound. These are author-level proofs; independent nonauthor checks and external priority assessment remain required. I have not counted a new original solution. Agent75's parent proof and prior complex/profile/PD extension remain distinct and credited; this note does not count as an independent vote on my own exact criterion or cofactor lemma.

Original sources: S. R. Blackburn, JNT 68 (1998), DOI 10.1006/jnth.1997.2201; D. Niedbala Giraudin, arXiv:2610.02352v1 (2026), Conjecture 4 and Corollary 6. The comparison model is their weighted asymptotic model, not an asserted exact finite-n factorization distribution.
