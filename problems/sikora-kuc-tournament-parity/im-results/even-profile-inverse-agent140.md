# Switching-invariant quantitative inverse profile theorem and arbitrary unary targets

Agent 140, 2026-12-13, issue #4915. Companion to [product-profile and Paley theorem](product-profile-paley-agent140.md), exact first proof blob f9300fb9b4af8e41b6ad3b5b42efd1bbe012ff0e. The original unrestricted conjecture remains open. This strengthens the necessary obstruction to **even** row relations with quantitative length and bias, proves that the obstruction survives deletion of a small weighted vertex set at an optimizer, and extends the relative Paley count to arbitrary unary parity labels (additive error on the random parity scale).

## 1. Statements

Use the notation of the first manuscript: finite weighted tournament (T,p), diagonal-zero skew signs s(x,y), t_i=m p_i, Q=sum t_i^2, D=sum(t_i-asinh(t_i)), P(z)=prod_i(1+z p_i), a_m=2^(m-1)m! sum_{good |S|=m} p_S for m odd. Write

    C_U(y)=prod_{x in U}s(x,y), C_empty=1,
    B^e_K=max_{2<=|U|<=K, |U| even}|sum_y p_y C_U(y)|,

with max of empty family 0. This is invariant under every vertex switch s'(x,y)=sigma_x sigma_y s(x,y), sigma_x in {+1,-1}: for even U, C'_U(y)=sigma_U C_U(y). Bias always uses distinct rows.

**Theorem E (quantitative short-arc even criterion).** Fix C0. There are absolute constants C and m0(C0) such that, for odd m>=m0(C0), Q<=C0 log m and m^(-1/2)<=eta<=1,

    K=2 ceil(eta m/(16 log m)), B^e_K<=1-eta
      ==> a_m<= C eta^(-1) exp(-m)P(m).                   (E)

No hypothesis on p_* beyond Q is needed. The same proof with any fixed eta works if the gap is imposed at a larger K. This strengthens Theorem A's uniform upper bound and uses no odd-row bias. It does not assert Theorem A's full relative asymptotic from even bias alone.

**Theorem F (quantitative real-phase even criterion).** Let t_*<=2, K=2 ceil(128(Q+log m)), K=o(m). There is an absolute C1 such that if

    eta= C1 K log(em/K)/m <=1,    B^e_K<=1-eta,

then

    a_m <= C sqrt(m) exp(-D) [exp(-Q/16)+m^(-10)].       (F)

In particular Q>=64 log m implies a_m=o(1). Uniformity in the estimates holds for Q=O(sqrt(m log m)). The analogous fixed-gap result follows as a special case, extending the previous mesoscopic theorem to even products alone.

**Corollary G (inverse and resilience).** Let (T,p) be an A42 minimal-support weight optimizer of the odd-size good-set polynomial, with a=a_m>=A for a sufficiently large absolute A. Along any sequence m->infinity, Q=O(sqrt(m log m)), t_*<=1. There are absolute constants, with sufficiently large m uniformly, such that:
- If Q<=64 log m, there exists an even U with 2<=|U|<=C m/(a log m) and |sum p_y C_U(y)|>1-C/a.
- If Q>64 log m, there exists an even U with 2<=|U|<=C(Q+log m) and |sum p_y C_U(y)|>1-C(Q+log m) log(em/(Q+log m))/m.

The same assertions (increased absolute constants) hold after forbidding ANY vertex set W with p(W)<=1/(2m): U can be chosen disjoint from W, with bias measured on the ORIGINAL host. Thus the hypergraph of such near-constant even products has weighted vertex-cover cost >1/(2m). In the high-support regime with uniform weights and q>=m^2/(64 log m), a maximal disjoint collection contains Omega(a) such relations, since its union must be a cover and each relation has mass O(1/(am)). This last claim assumes the uniform weights are an optimizer; it is not asserted for arbitrary uniform hosts.

**Theorem H (arbitrary unary labels).** Allow m of either parity. Fix C0, and suppose Q<=C0 log m, t_*=o(1), and B_(2K)<=delta for a fixed delta<1-1/sqrt(2), where K=2 ceil(20m/log m), and B is the original ALL distinct-row bias. For every choice of unary signs tau_i in {+1,-1}, let G_m(tau) be the m-subsets S satisfying (-1)^(indeg_S(i))=tau_i for every i in S, and L_m(tau) the m-subsets satisfying only the necessary compatibility condition tau_S=(-1)^binom(m,2). Uniformly over tau,

    2^m sum_{S in G_m(tau)} p_S
      = 2 sum_{S in L_m(tau)} p_S + o(e_m(p)).            (H)

This is additive error on the natural exponentially small parity scale, not a relative estimate when the compatible family itself has vanishing measure. For uniform Paley tournaments q=3 mod 4, q>=m^2/(16 log m), it says

    |G_m(tau)|=2^(1-m)(|L_m(tau)|+o(binom(q,m)))

uniformly over all q,m,tau in that regime. In particular for m=0 mod 4 each fixed common parity has count (1+o(1))2^(1-m)binom(q,m), for m=2 mod 4 neither common parity is feasible, and the previous odd result is recovered. This extends the Li-Zhou even-induced-subdigraph range to arbitrary labels on this scale; it is not a claim for q below the threshold.

## 2. Exact even/odd projector

With Phi(u,v) from the first manuscript define

    H(z)=sum_{n odd} a_n z^n/n!
        =[Phi(iz,z)+Phi(-iz,z)-Phi(iz,-z)-Phi(-iz,-z)]/4.   (1)

Here a_n uses the same fixed p. Indeed on a subset S of odd size, the indicator of all equal indegree parities is 2^(1-|S|) times the sum over even U subset S of products of (-1)^indeg_S(i) for i in U. Internal U pairs each contribute -1, giving (-1)^binom(|U|,2)=(-1)^(|U|/2). Cross signs give prod_{x in U,y in D}s(x,y), D=S minus U (the even size of U removes the orientation-convention sign). The four-term projector in (1) retains precisely |U| even, |D| odd, with coefficient i^|U|. Thus H has NONNEGATIVE coefficients, supported on odd powers. It is an entire polynomial; no real-part manipulation at nonreal z is used.

For z=m real, apply the exact modulus tilt to Phi in the first note. Let D be the independent Bernoulli subset with inclusion probabilities theta_i=t_i/(sqrt(1+t_i^2)+t_i), let Z_i(D)=prod_{j in D}s(i,j) (zero for i in D), w_i=arctan(t_i)/m, R=sum w_i Z_i(D), and M=exp(sum asinh(t_i)). Equation (1) gives

    H(m)=M E[1_{|D| odd} cos(mR)]
        =(M/2)(E cos(mR)-E[(-1)^|D| cos(mR)]).           (2)

The use of H rather than either fixed-parity polynomial is essential: even-degree moments involve only nonempty even odd-multiplicity supports.

## 3. Quantitative complex arc

Take K as in E. For even k<=K, the moment comparison of the first proof holds with B^e_K in place of B_K: the set of indices of odd multiplicity in an even tuple is even. For the Bernoulli law theta_i=t_i/(1+t_i) and R=sum p_i Z_i, the all-even multiplicities match independent symmetric ternary variables exactly; all other moments have absolute value <=

    E0=exp(-eta m+K m p_*+Q).

This follows termwise from the same factorization (3)-(5) in the first proof. Uniformly for eta>=1/sqrt(m), Q<=C0 log m, we have K~eta m/(8 log m), K>>Q+log m, K m p_*<=K sqrt(Q)=o(eta m), Q=o(eta m). Thus E0<=exp(-(1-o(1))eta m) and

    E|R|^K <= (K Q/m^2)^(K/2)+E0.                        (3)

Use the EVEN part of prod_i(1+i u p_i Z_i), whose modulus on |u|=2m is <=exp(2m|R|+2Q). Cauchy bounds the degree >=K tail at |u|=m by 2^(1-K) exp(2m|R|+2Q). On |R|<=K/(8m), this is exp(-c K). The complementary probability by (3) is <=

    (8 sqrt(Q/K))^K +(8m/K)^K E0.

For large m, log(K/(64Q)) >=(1/3)log m (uniformity includes the smallest eta); hence the first term <=exp(-eta m/48). Also K log(8m/K)<=eta m/4 for all sufficiently large m, so the second term <=exp(-eta m/2). On the bad event the original even polynomial on |z|=m, |arg z|<=h=eta/200 has modulus <=exp(m sin h+Q/2). Its Taylor polynomial of degree <K is bounded by sum_{k<K}m^k/k!<=exp(K log(em/K)+log(K+1)), which can be much larger than exp(eta m/48). To avoid charging this crude bound on the bad event, use the Cauchy estimate for the LOW polynomial at radius 2m, or the following direct coefficient inequality.

For any fixed D, its kth coefficient is e_k(i p_i Z_i). The elementary symmetric polynomial power-sum identity (or Cauchy at radius r) gives for every 0<r<=m,

    sum_{k<K} m^k |e_k(p_i Z_i)| <= K (m/r)^(K-1) exp(r |R|+r^2 Q/(2m^2)).

Instead of bounding it by a deterministic exponential on the entire bad event, we use the exact finite Taylor remainder along the ray from 0 to z with derivative controlled by R and Q, as follows. Write f_D(z)=prod(1+i z p_i Z_i). For |z|=m and along that ray, Cauchy for derivatives on a circle of radius m gives

    |f_D^(K)(t z)/K!| <= m^(-K) exp(t m sin h |R| + m|R|+2Q)

which alone is too large on the bad event. A simpler remedy is to REDUCE the order of the Taylor truncation relative to the moment order. Take J=2 ceil(K/1000) (even). Keep all even terms <J in the polynomial. For the good/bad cutoff now use |R|<=J/(8m), so the good tail is exp(-c J) because J>>Q. Use the Kth moment, not the Jth moment, for the bad probability:

    Pr(bad) <= (8m/J)^K[(K Q/m^2)^(K/2)+E0]
            <= exp(-eta m/49)+exp(-eta m/2)              (4)

eventually, since J/K>=1/500, and K log(8m/J)<=eta m/4. In the first term the extra constant factor (K/J)^K costs o(eta m), so the asymptotic lower exponent (1/3)log m may be replaced by any slightly smaller constant (hence 49 rather than 48, after increasing m0). More explicitly log(J^2/(64KQ)) >=(1/3)log m eventually, which even gives the original 48. The low Taylor absolute bound is now <=exp(J log(em/J)+log(J+1))<=exp(eta m/1000) eventually, since J/K->1/500 and K~eta m/(8 log m). Thus both the original and the low polynomial on the bad event cost at most exp(eta m/190) after absorbing Q/2, and (4) makes the expected absolute tail exp(-c' eta m).

This smaller Taylor order is the only change needed in the short-arc method when eta tends to zero: it separates the moment-tail exponent from the low polynomial bound. The absolute D weights for either v=+/-z total P(m). In the truncated expansion every nonempty U is even with |U|<J<=K; its term has last product modulus <=exp((1-eta)m+Q/2), whereas P(m)>=exp(m-Q/2). The absolute prefactors sum <=exp(eta m/1000) as above. The empty U term is P(v). Consequently

    H(me^(i theta)) = (P(me^(i theta))-P(-me^(i theta)))/2
                        + O(P(m) exp(-c J)),
       |theta|<=h.                                      (5)

All error constants can be absolute once m exceeds m0(C0). Since J>>log m, the errors are negligible to any polynomial order. For the Bernoulli variance V=sum t_i/(1+t_i)^2>=m-2Q,

    |P(me^(i theta))| <=P(m) exp(-2 V sin^2(theta/2)).

The same bound for P(-z) with cosine in place of sine is exponentially small on this arc. Use the positive triangular Fourier window w_h(theta)=max(1-|theta|/h,0), whose all Fourier coefficients are nonnegative, with zeroth integral h. Since H has nonnegative coefficients,

    h m^m a_m/m! <= integral_{-h}^h w_h(theta) H(me^(i theta))e^(-im theta)dtheta
                  <= O(P(m)/sqrt(m)).

Stirling and h=eta/200 prove E. Notice that the original fixed-gap proof's Taylor order and bound suffice when eta is fixed; the smaller J is explicitly used here to make all estimates uniform down to m^(-1/2).

## 4. Quantitative real phase

For t_*<=2 the tilted theta_i in (2) obey theta_i>=t_i/5 and theta_i<=1/2. For even moments k<=K with nonempty odd-multiplicity support, |sum p_y b_y|<=1-eta+K p_*, where b_y is the product over the tuple including its repeats. Their unsigned expectation is prod(1-theta_y+theta_y b_y), nonnegative, and <=exp(-m(eta-Kp_*)/5). The signed expectation is exactly

    E[(-1)^|D| prod Z_{x_j}(D)] = prod_y (1-theta_y-theta_y b_y).

All factors are nonnegative too, so it has the same bound. For all-even multiplicities, b_y=1 outside the tuple's support and 0 inside. The unsigned moment matches the independent ternary variables; the signed moment is <=exp(-2m(1-Kp_*)/5). This includes k=0. Taking C1 sufficiently large (e.g. 1000), eta*m=C1 K log(em/K), Kp_*<=2K/m, gives an error E0<=exp(-100 K log(em/K)) for all these comparisons (the all-even signed case uses K=o(m) and eta<=1).

Now w_i<=p_i and the weighted tuple sums total <=1. Therefore unsigned even moments of R differ from independent ternary R* by <=E0, and all signed even moments have absolute value <=E0. In particular E|R|^K <=(KQ/m^2)^(K/2)+E0. Taylor expand cos(mR) up to degree K-1; the real-argument remainder is <=m^K |R|^K/K!, even with the extra sign in the signed expectation. The polynomial errors are <=E0 sum_{k<K}m^k/k!; both remainder errors are bounded by O((e sqrt(Q/K))^K + E0 m^K/K!). The choice K=2 ceil(128(Q+log m)) makes their sum <=m^(-10) for large m. Hence

    E cos(mR)=E cos(mR*)+O(m^-10),
    E[(-1)^|D| cos(mR)]=O(m^-10).

The independent cosine product is nonnegative, and

    E cos(mR*)=prod_i [theta_i+(1-theta_i)/sqrt(1+t_i^2)]
                <= exp(-Q/16),

because 1-theta_i>=1/2 and 1-1/sqrt(1+t_i^2)>=t_i^2/8 for 0<=t_i<=2 (rationalize the difference; denominator <=sqrt(5)(1+sqrt(5))<8). By H(m)>=a_m m^m/m!, (2) and Stirling prove F.

## 5. Inverse and deletion resilience

By A42, at the optimum a_m<=sqrt(2 pi m) exp(1/(12m)-D), p_*<=1/m, sum t_i^3=O(log m) when a_m>=1, and Q<=sqrt(m sum t_i^3). For Q<=64 log m use E with eta=C'/a_m, where C' is a fixed constant exceeding twice the bound constant C and the universal coefficient in a_m<=O(sqrt m). If a_m>=C' this eta lies in [m^-1/2,1]. Were B^e_K<=1-eta, E and exp(-m)P(m)<=1 would give a_m<=C a_m/C', a contradiction. This proves the claimed size and bias bounds. For Q>64 log m, F with K as stated has eta=o(1) uniformly; its conclusion tends to zero, contradicting a_m>=1.

At a weight optimizer the success-conditioned first marginal is exactly p. Thus the normalized sum over good sets avoiding W is >=(1-m p(W))a_m by the union bound. Normalizing the remaining weights p'_i=p_i/(1-p(W)) cannot decrease this value. Hence a'_m>=a_m/2, t'_*<=2, and Q' lies between (Q-m^2 sum_{i in W}p_i^2) and Q/(1-p(W))^2. The difference |Q'-Q| is O(1) since t_*<=1 and m p(W)<=1/2. Use E in the high-support case with fixed C0=65, even if Q' slightly exceeds 64 log m. In the other case Q'>64 log m-O(1), which still makes F's bound tend to zero. A relation on the remaining host has original bias at least its renormalized bias minus 2p(W) (the missing summands have absolute value <=p(W)). This loss <=1/m is absorbed into the displayed gaps. This proves the weighted-cover assertion, and the uniform-weight disjoint-family conclusion follows by taking a maximal disjoint family and summing its cardinalities. No inference about occurrence of an entire relation in a typical sample is made.

## 6. Unary labels: a unique exceptional product

Fix arbitrary signs tau_i. Set

    F_tau(z)=sum_{good S for tau} 2^|S| p_S z^|S|,
    G_tau(z)=sum_{good S for tau} tau_S 2^|S| p_S z^|S|,
    P_tau(z)=prod_i(1+z p_i tau_i).

The parity expansion for F_tau is the same two-variable expansion as before, with each U-factor multiplied by tau_i. In G_tau the U-factor sign cancels, and each D-factor is multiplied by tau_j. Hence on |z|=m, |arg z|<=pi/4, the original short-arc proof applies to F_tau(z),F_tau(-z) without change: weights in R_D can have either sign but their absolute sum is <=1 and their squared sum <=Q/m^2. All moments and estimates hold uniformly. Thus F_tau(+/-z)=P(+/-z)+o(P(m)m^-A) for every fixed A.

The absolute D weights in G_tau are also unchanged, as are the R_D moments. Its Taylor tail is negligible by exactly the same proof (fixed gap, K~40m/log m). The low terms now involve products

    prod_y(1+v p_y tau_y C_U(y)),       v=+/-z.

We claim that among U of size <K (including empty), at most ONE has |sum p_y tau_y C_U(y)|>3/4. Suppose U,V distinct both do. Choose signs a,b so a tau C_U and b tau C_V have means >3/4. For f,g in [-1,1], fg>=f+g-1, so ab C_U C_V has mean >1/2. But C_U C_V differs from C_(U symmetric difference V) only at U intersect V (on that intersection the former is zero); the weighted discrepancy is <=K p_*=o(1). This forces B_(2K)>1/2-o(1), contrary to delta<1-1/sqrt(2)<1/2. The claim is uniform in tau.

The empty U term is P_tau(v), whether or not it is exceptional. All nonempty nonexceptional terms together have modulus <=exp(3m/4+Q/2+o(m))=o(P(m)m^-A). If a nonempty exceptional U0 exists, its prefactor at |z|=m has absolute value prod_{i in U0}t_i<=t_* (eventually t_*<1). Its remaining product has INTEGRAL modulus O(P(m)/sqrt(m)) on the short arc, for either v=+/-z. Indeed for any coefficients d_i in {0,+1,-1} with d_i=0 only on U0, factor each |1+m e^(i theta)p_i d_i|/(1+t_i) and use the Bernoulli modulus bound. It gives

    <= exp(-2 V_+ sin^2(theta/2)-2 V_- cos^2(theta/2)),

where V_+ or V_- is the sum of t_i/(1+t_i)^2 on the corresponding sign class, and omitted zero factors only improve the bound. Here V_++V_->=m-2Q-K m p_*=m-o(m). At least one of the classes has variance >=m/3, and integration over a whole circle of the corresponding Gaussian bound is O(1/sqrt(m)). Switching v from z to -z interchanges the classes. The two complex expansion prefactors have fixed absolute constants. We have proved the integrated estimate

    integral_{-pi/4}^{pi/4} |G_tau(+/-m e^(i theta))-P_tau(+/-m e^(i theta))|dtheta
        = o(P(m)/sqrt(m)),                              (6)

uniformly, since t_*=o(1).

On every good S the handshake parity forces tau_S=(-1)^binom(|S|,2). As i^n=(-1)^binom(n,2) times 1 for even n or i for odd n, the identity

    F_tau(iz)= (G_tau(z)+G_tau(-z))/2
                 + i (G_tau(z)-G_tau(-z))/2

and the analogous formula with -i are exact. Split Cauchy's circle into the four sectors centered at 0,pi/2,pi,3pi/2. For the target coefficient m, combine the integrands on the common short arc; with beta=(-1)^binom(m,2), the resulting polynomial factor is exactly

    F_tau(z)+(-1)^m F_tau(-z)
       + beta [G_tau(z)+(-1)^m G_tau(-z)].

Replace F_tau by P and G_tau by P_tau using (6). For P and P_tau the omitted sectors centered at +/-i have exponentially small integral relative to P(m): both sine-square and cosine-square there are bounded below by sin^2(pi/8), and their total variance is V>=m-2Q. Thus the first two terms reconstruct [z^m]P and the last two reconstruct beta[z^m]P_tau, with absolute error o(P(m)/(m^m sqrt(m))). The Bernoulli local CLT in the first manuscript gives m^m e_m(p)/P(m)~1/sqrt(2 pi m). Therefore

    [z^m]F_tau = [z^m](P+beta P_tau)+o(e_m(p))
               =2 sum_{S compatible, |S|=m}p_S+o(e_m(p)).

This is H. For Paley at q>=m^2/(16 log m), Weil's bound gives B_(2K)=O(1/sqrt(log m)), t_*=m/q=o(1), Q<=16 log m, so all hypotheses hold uniformly. For fixed common parity the compatibility set is either every m-subset or empty, giving the stated relative results. The incompatible case is exactly zero independently of pseudorandomness.

## 7. Verification and precise frontier

EvenProfile140.lean (local git blob e0f3554ade840379f1197e73d3d2779b9263cecb, SHA256 64b84c68454f2736a0aa0868bc6c118707e8e4e98c2dd889300404d6dfc08c2a), strict Lean 4.36.0-rc2, proves the switching-invariant even-product identity, exact even/odd projector on monomials, signed Bernoulli factorization, and its all-even local factor. All four printed reports use standard axioms only. Analytic comparison, optimizer transfer, and unary-label theorem remain prose proofs, not fully formalized. Independent adversarial review requested. No new complete-original count. The current unresolved implication is from abundant, deletion-resilient near-constant even row products to structural control of the unrestricted deterministic extremizer; existence of a single relation, or high approximate rank at a much finer resolution, does not by itself solve it.
