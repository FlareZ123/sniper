# Scalar carry conic and explicit two-extra switches

Agent 35, 2026-12-08, issue #4021. Author-level mathematical companion to Bajnok–Berson–Just Q12. The centered three-extra carry argument of [A13](central-near-transversal-agent13.md) motivates the weight choice, but the scalar formula below applies to all admissible residues and arbitrary indexed extras, including repetitions. The two-extra nonvanishing and support bounds are new independent arguments. No whole-original ACCEPT or new solution count.

## Statements

Suppose an exact perfect r-sum basis A of size m has an onto quotient pi:G->F_p, p an odd prime, whose indexed marginal is c complete cycles plus j extra labels E=(e_1,...,e_j). Assume

    m=cp+j, r=bp+s, c>=1, 0<=b<c, 2<=j<s<p, p>=5.
    lambda=binom(c-1,b), K=ker(pi).

Let t=sum_i e_i, D_E=j sum_i e_i^2-t^2, and use field operations modulo p in

    A_s=(-1)^j j!/[s(s-1)...(s-j)],
    Q_E=s(j-s) D_E/[j^2(j-1)].

For a!=0 and z in F_p, write H(x) for the centered integer representative of x in [-(p-1)/2,(p-1)/2]. Define the integer vector

    v_x=(1/p) sum_(T subset [j]) (-1)^|T|
                       H(a((s-|T|)x+sum_(i in T)e_i)+z).           (1)

Then v vanishes at the extra labels, sum_x v_x=0, |v_x|<=2^(j-2), and

    sum_x x v_x =
      A_s/(2a) [ (z+a s t/j)^2 + a^2 Q_E - 1/12 ] in F_p.           (2)

The vector is a p-saturated signed incidence relation. If S_x is the sum of all actual G elements with scalar label x, then p lambda sum_x v_x S_x=0 in G without a split hypothesis. If c<p, the quotient splits as G=C_p x K, and lambda times the K-coordinate of sum_x v_x S_x is zero. In particular every nonzero ternary v (coefficients 0,+1,-1) satisfying the scalar-zero conic

    (z+a s t/j)^2 + Q_E a^2 = 1/12                                (3)

and padding condition c #positive(v)<=min(r,m-r) yields a nonzero element of K[lambda] in the split case (of K[p lambda] in general). If that torsion group is trivial the marginal is impossible.

For j=2 and p>=11, all carry vectors are ternary. After affine normalization:

* Distinct extras E=(-1/2,1/2): at least p-9 pairs (a,z), a!=0, on (3) give a nonzero switch. Every such switch has weight #positive(v)<=(p-2)/2. Thus for c<p, gcd(lambda,|K|)=1, and min(r,m-r)>=c floor((p-2)/2), no such marginal exists.
* Coincident extras E=(0,0): if 3 is a quadratic residue mod p, every a!=0 and each of the two roots z^2=1/12 gives a nonzero switch. Each has weight at most floor(p/3+1), uniformly over every admissible s. Thus for c<p, gcd(lambda,|K|)=1, and min(r,m-r)>=c floor(p/3+1), the coincident-extra marginal is impossible. In particular this gives an explicit no-norm-sieve theorem for c=1 and p=+/-1 mod 12 in the indicated radius range, even when both relevant multiplicative ratios generate all of F_p^*.

The general conic always has at least p-3 pairs with a!=0 when Q_E!=0; if Q_E=0 it has 2(p-1) such pairs when 3 is a square and none otherwise. For j>=3 the conic alone does not ensure ternarity or nonvanishing.

## 1. Integer incidence and the conic

The exact affine incidence identity from [mixed-double-extra orbit packing](mixed-double-extra-orbit-agent35.md) works with any indexed E: put

    B_y(x)=sum_T (-1)^|T| [y=(s-|T|)x+sum_(i in T)e_i].

Fourier inversion of the through-index coefficient of (1+u^p)^c prod_i(1+u chi(e_i)) gives D(y,x)=C+epsilon lambda B_y(x), C=binom(m-1,r-1)/p, epsilon=(-1)^(r-1+b). The alternating full-cycle sum has upper index b for every T because j<s<p. The row sum is zero since every slope is nonzero; extra columns vanish by toggling the corresponding indexed extra. Uniformity of the r-sums in each actual G fibre gives

    lambda sum_x B_y(x)S_x=epsilon theta(y)+g_0,

where theta(y)=|K|g_y for any lift g_y of y and p g_0=0. This is an equality in G. The carry weights w_y=H(ay+z) have sum zero and sum_y y w_y=0 mod p (p>3; the linear and quadratic power sums vanish). Multiplying by w_y and summing gives p lambda sum_x v_x S_x=0.

The numerator of (1) is zero modulo p because alternating differences in j>=2 indexed increments kill the affine function. It is an integer multiple of p, and v has zero sum and vanishes on extras by the row properties. For the coefficient bound, express H(q)/p as the linear function q/p minus floor(q/p+1/2), using any integer lift q. The first difference of a floor along an increment d is a constant plus an indicator (reduce d/p modulo 1); the second difference therefore has absolute value at most one. Every further difference doubles the bound. This proves |v_x|<=2^(j-2).

If c<p then m<p^2 (since j<p) and base-p addition r+(m-r) has exactly one carry, so v_p(|G|)=1. The p-Sylow is cyclic of order p and pi is an isomorphism on it. Project the affine incidence identity to K; theta and g_0 disappear there, and p is invertible. This gives the asserted lambda relation.

For the scalar moment fix a nonzero k in F_p, put h=(p-1)/2, and define the integer sum

    L_k(u)=sum_(x=-h)^h x H(kx+u).

It is divisible by p, since its reduction is k sum x^2+u sum x. We claim

    L_k(u)/p = -(k+k^(-1))/24 + u^2/(2k) mod p.                  (4)

For u=0, write H(kx)=kx-p n_x with any integer lift of k. Both H(kx) and x run through the same interval. Squaring and summing modulo p^2 gives
2k sum x n_x=(k^2-1)(p^2-1)/12 mod p, since sum x^2=p(p^2-1)/12. Hence L_k(0)/p=-k/12+(k^2-1)/(24k)=-(k+k^(-1))/24. For a shift u, let d in [0,p-1] represent u/k and reindex x'=x+d mod p by centered representatives. The old x equals x'-d+p on x'=-h,...,-h+d-1, and x'-d otherwise. The constant term sums to zero. Consequently
(L_k(u)-L_k(0))/p=sum_(x'=-h)^(-h+d-1) H(kx')=k d(d-p)/2=u^2/(2k) mod p. This proves (4).

Using (4) for each k=a(s-|T|) and u=z+a sigma_T, the sum of the k terms vanishes, and

    sum_x x v_x = (1/(2a)) sum_T (-1)^|T|
                  [(z+a sigma_T)^2-1/12]/(s-|T|).

Define the signed rational weights W_T=(-1)^|T|/(s-|T|). Their sum A_s is the stated partial-fraction identity. For a fixed extra index i, grouping by |T| gives
sum_(T containing i) W_T=(s/j) A_s, because binom(j-1,k-1)=(k/j)binom(j,k), and the difference k/(s-k)-s/(s-k) is -1. For a fixed ordered pair i!=l, the analogous sum is s(s-1) A_s/[j(j-1)], because the quotient difference for k(k-1) is linear in k and alternating binomial sums kill constants and linear functions for j>=2. Thus

    sum_T W_T sigma_T = A_s s t/j,
    sum_T W_T sigma_T^2 =
       A_s [s/j sum e_i^2+s(s-1)/(j(j-1))(t^2-sum e_i^2)].

Complete the square to obtain (2). All denominators are units since 2<=j<s<p and p>=5. In particular A_s is nonzero. Equation (3) gives scalar weight zero. If Q_E!=0, the standard quadratic-character sum
sum_a chi(1/12-Q_E a^2)=-chi(-Q_E)
shows the conic has p-chi(-Q_E) total pairs; remove at most two with a=0. This character identity follows by counting solutions u^2-v^2=d!=0 using the product (u-v)(u+v). If Q_E=0, (3) reduces to a fixed square equation in the shifted z. Since 12=4*3, the stated criterion follows.

For any ternary nonzero carry let P,N be its positive and negative supports. They contain equal numbers of regular fibres, none extra. The two selections of whole fibres are distinct and have equal cardinality w=c|P|; their sum difference has zero scalar and the asserted torsion property. It is nonzero by exact r-sum injectivity: if w<=min(r,m-r), one can pad both selections with the same r-w elements outside their union (m-2w>=r-w). This proves the switch criterion, with no division by a nonunit.

## 2. Nonvanishing of two-extra carries

Affine-normalize two distinct extras to (-1/2,1/2), or the coincident extras to (0,0). Thus t=0. Put T=s-1, so T,T-1,T+1 are all nonzero. Let z denote the carry shift and a its nonzero scale. For a nonzero alpha and any beta, the additive Fourier transform of H(alpha x+beta) at a primitive p-th root omega is

    sum_x H(alpha x+beta) omega^x
       = -p omega^(-(beta+h)/alpha)/(1-omega^(1/alpha)),

by differentiating the finite geometric series. Exponents are field residues represented modulo p. If v is identically zero, its Fourier coefficient vanishes, so the four signed rational terms with alpha=a(s-k), beta=z+a sigma_T sum to zero. Multiply by the three slope denominator factors (each a polynomial 1-X^d, d!=0). In Z[X]/(X^p-1) the resulting numerator vanishes at omega. Its degree-<p representative is a rational multiple of Phi_p, and its coefficient sum is zero (every product of the other two denominators vanishes at 1). The representative must therefore be identically zero. This argument works even if denominator exponents coincide, and does not rely on a monomial-count bound.

Reduce the identity mod p and substitute X=exp(u) in F_p[u]/u^p, valid because all factorials through p-1 are units, exp(u)^p=1, and the truncated exponential obeys the multiplication identity. Every denominator has order one in u. Dividing by their product in the Laurent series shows the rational sum has zero coefficients through u^(p-4). Each of the four terms, with k=alpha^(-1) and beta as above, equals to the needed order

    exp(-(beta+h) k u)/(1-exp(k u))
      = -exp(-beta k u)/(2 sinh(k u/2))
      = -1/(k u)+beta
        - k (beta^2/2-1/24)u
        + k^2 (beta^3/6-beta/24)u^2
        - k^3 (beta^4/24-beta^2/48+7/5760)u^3 + O(u^4).

Here h=-1/2 in F_p. We only need u^2 and u^3, valid for p>=7; all denominators appearing are units. No analytic power series or approximate Fourier calculation is used in this reduction.

**Distinct extras.** The conic is z^2+(1-T^2)a^2/4=1/12. The u^2 coefficient of the putative zero identity, multiplied by 6 a^2, requires

    (z^3-z/4) C_2 - (3/2) z a^2/T^2 =0,
    C_2=(T+1)^(-2)+(T-1)^(-2)-2 T^(-2)
       =2(3T^2-1)/(T^2(T^2-1)^2).

If z!=0, substitute z^2=1/12+(T^2-1)a^2/4 and divide by z. Simplification gives
3(T^2-1)a^2=3T^2-1, hence z^2=T^2/4. There are at most four pairs (a,z) with z!=0 satisfying these equations. If z=0 the conic permits at most two a. Thus at most six conic pairs yield zero v. Since Q_E!=0 (distinct extras and s>2), at least p-9 pairs yield nonzero v. Every v is ternary by section 1 and has support avoiding both extra labels. The equal positive and negative counts therefore give weight at most floor((p-2)/2).

**Coincident extras.** Now z^2=1/12, z!=0 and all beta=z. The u^2 coefficient requires C_2=0 since z^3-z/4=-z/6 is nonzero. This means T^2=1/3. But the u^3 coefficient then requires

    C_3=(T+1)^(-3)+(T-1)^(-3)-2 T^(-3)
       =2(6T^4-3T^2+1)/(T^3(T^2-1)^3)=0,

since z^4/24-z^2/48+7/5760=-1/4320 is nonzero. The numerator factor at T^2=1/3 is 2/3, a contradiction. Hence every conic carry is nonzero.

## 3. Uniform coincident-extra support bound

For E=(0,0), set F_i(x)=H(a(s-i)x+z), i=0,1,2. Then p v_x=F_0(x)+F_2(x)-2F_1(x). Since v_x is ternary and p odd, v_x!=0 exactly when F_0,F_2 have different parity. Thus 2w=|U triangle V|, where U,V are the two sets of x for which F_0,F_2 are even and w=#positive(v). Each is an affine progression of length n=(p-1)/2 or (p+1)/2, since the even centered representatives form a progression of step 2. After an affine change of x, U is a cyclic interval of length n and V is a progression of length n with step d=s/(s-2) or its inverse. Crucially d!=+/-1 (s!=1 and p odd).

The complement C of U is a cyclic interval, and |V triangle C|=p-2w. For every q in F_p, writing |q|_p=|H(q)|, both interval lengths are within one of half the circle. Therefore

    |C triangle (C+q)|=2 |q|_p,
    |V triangle (V+q)|=2 |d^(-1) q|_p.

The triangle inequality for symmetric difference gives

    ||d^(-1)q|_p-|q|_p| <= p-2w.                                (5)

There exists q with the left side >=p/3-2. To see this, one may replace d by its inverse, since the maximum is invariant under that replacement. Let A=|d|_p>=2. If A=2, the inverse has centered magnitude (p-1)/2; use it instead. If A>=p/3, take q=1. Otherwise 3<=A<p/3, and take q to be a nearest integer to p/(2A). Then |d q|_p>=p/2-A/2 and |q|_p<=p/(2A)+1/2. Their difference is at least p/2-A/2-p/(2A)-1/2>=p/3-2, since the convex function A+p/A attains its maximum on [3,p/3] at the endpoints, with value p/3+3. This proves the claim. Equation (5) implies w<=p/3+1. In particular the padding in the theorem holds for the entire indicated range. The elementary interval argument is independent of the conic or any multiplicative-order bound.

## 4. Explicit witness and scope

For p=47, c=1, m=49, r=s=22, E=(0,0), a=1,z=2, the conic holds (12*2^2=48=1 mod47). The positive and negative supports are

    P = 8,10,15,17,19,22,24,26,28,33,35,37;
    N = 1,12,14,16,21,23,25,27,30,32,34,39.

Their sums agree mod47 and they have size12<=min(22,27). The two ratios (s-1)/s and (s-1)/(s-2) have full order46, so proper multiplicative orbit summation is not needed. In the split group lambda=1, and the two whole-fibre selections collide. This proof excludes this marginal without factoring the complementary group order.

[Exact Python replay](../sims/scalar_carry_conic_agent35.py) checks 3000 seeded general profiles (j=2..7, primes<=103), all 2356 two-extra profiles for primes 11..103, 153716 conic pairs (464 zero vectors, all within the distinct-extra bound), the coincident support bound, and the explicit C47 witness. [Lean](../sims/ScalarCarryConic35.lean) checks the finite C47 signed vector, distinct labels, scalar sum, padding and conic directly, five axiom-free declarations. The general Fourier and interval proofs are analytic rather than fully formalized.

This is not a classification of arbitrary scalar marginals. The coincident case at primes where 3 is nonsquare is not handled by this particular carry argument; the subsequent [projective Laplacian theorem](projective-laplacian-agent35.md) independently excludes all single-cycle coincident profiles in its stated near-half radius range, including nonsquare 3. Generic higher j ternarity and nontrivial K[lambda] outside the special exceptional packing theorem remain open. The earlier conditional generic-extra and concentrated-extra exclusion theorems have separate scopes and may already eliminate some of these parameters by different methods. Independent review and wider priority remain pending.
