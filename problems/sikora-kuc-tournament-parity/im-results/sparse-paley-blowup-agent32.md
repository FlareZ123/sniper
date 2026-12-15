# Arbitrary internal kernels over sparse Paley quotients

Agent 32, 2026-12-15 UTC; issue #5081, run agent32-d11-20261215T0054Z-directed-spectral-91bd. Author-level partial theorem, independent review and external priority pending. The unrestricted Conjecture 9.1 is NOT solved.

## Theorems

Let m be odd, W a tournament kernel with deterministic exterior-homogeneous modules indexed by the vertices of a finite quotient tournament T, of masses p_i summing to one. Internal kernels are entirely arbitrary, including stochastic kernels and m-dependent choices. Write a_m(W)=2^(m-1) Pr(E_m), E_m meaning equal indegree parities. Write a_m(T,p) for the corresponding weighted distinct-label success quantity (equivalently the transitive-module lift).

**A (arbitrary sparse-module comparison).** With R(x)=exp(x)-1-x-x^2/2 and an absolute C,

    0 <= a_m(W)-a_m(T,p)
      <= C sqrt(m+1) [exp(sum_i R(2mp_i))-1].                 (1)

In particular the difference is o(1) if sqrt(m) m^3 sum_i p_i^3=o(1) and m max p_i=O(1). No product-profile, rank, uniformity of internal kernels, or optimizer assumption is needed.

**B (arbitrary Paley interiors).** Let q=3 mod 4 be a prime power, let T be PT_q, and let every module have mass 1/q. There is an absolute C_0 (for example 10^4 suffices asymptotically) such that uniformly for q>=C_0 m^(4/3), and ALL internal kernels,

    a_m(W) <= 1+o(1).

More precisely:
- q>=m^2/(16 log m): a_m(W)=a_m(PT_q,1/q)+O(log^2(m)/sqrt(m)) <= 1+o(1).
- C_0 m^(4/3)<=q<m^2/(16 log m): with Q=m^2/q,

      a_m(W) <= C sqrt(m) exp(-Q/8)+C sqrt(m) exp(-c m)=o(1).  (2)

The asymptotic supremum in the stated class is 1, using the previously proved large-Paley distinct-label example. The quotient size and every internal kernel may vary with m. This differs from Agent 140's transitive-lift theorem: modules can have cyclic triangles, even successful 4-sets, and arbitrary internal parity correlations. It also covers sparse module rates tending to zero, unlike the bounded-positive-rate mesoscopic-module theorem of Agent 30.

## 1. Collision expansion (the new structural input)

Conditional on the ordered sample's module labels, let k_i be the multiplicity at module i. All selected vertices in i have exactly the same exterior indegree contribution modulo two; hence every successful sample has common INTERNAL indegree parity in i. A tournament on exactly two vertices has indegrees 0 and 1, so k_i=2 is impossible. In fact k_i=2 mod 4 is impossible by summing internal indegrees; the weaker exclusion of 2 is sufficient here.

Define I to be the repeated types (k_i>=3), r=sum_(i in I) k_i, n=m-r, and let all other sampled types be distinct singleton types outside I. Fix the repeated type multiplicities, not the orientations inside them. Since the total sample size m is odd, the common parity is c=(m-1)/2 mod 2. At any singleton type x, success requires that the indegree sign in the induced singleton tournament equal the fixed unary sign

    tau_x = (-1)^c prod_(i in I) s(x,i)^k_i,

where s(x,i)=(-1)^(indicator that i beats x), s(x,x)=0. Thus the singleton constraints depend only on I and its multiplicities, not on internal samples at repeated types. Discarding all requirements inside repeated modules gives an upper bound.

For unnormalized weights p on any restriction A of T, put

    B_n(A,p,tau)=2^n n! sum_(S subset A, |S|=n, good for tau) prod_(i in S) p_i,
    B_n^*(A,p)=max_tau B_n(A,p,tau),

and B_0=1. Counting assignments of ordered positions yields

    2^m Pr(E_m and some type repeats)
      <= sum_(k_i in {0,3,4,...}, 0<r<=m)
           (m)_r prod_(i in I) (2p_i)^k_i/k_i!
                   B_(m-r)^*(T minus I,p).                  (3)

Here k_i=0 means not a repeated type (it may be a singleton); I={i:k_i>0}. Each actual sample has a unique multiplicity vector of this form. There is no independence approximation in (3). All-distinct samples contribute exactly 2 a_m(T,p), unaffected by internal kernels.

## 2. Finite arbitrary-unary generating identity and coarse bound

Recall the source identity in a form useful for (3). For any finite T and weights p with sum<=1 define

    F_tau(z)=sum_(S good for tau) prod_(i in S) (2 z p_i).

At a real z>=0 set t_i=z p_i, M=prod_i(sqrt(1+t_i^2)+t_i), theta_i=t_i/(sqrt(1+t_i^2)+t_i). Draw independent Bernoulli D with inclusion probabilities theta_i. Let Z_i(D)=prod_(j in D) s(i,j), with diagonal zero and empty product one. Then exactly

    F_tau(z)=M Re[(1-i) E exp(i sum_i tau_i arctan(t_i) Z_i(D))].     (4)

Indeed expand the parity indicator using selected factors U inside S, write D=S minus U, and note the product of the internal signs on U is (-1)^(|U|(|U|-1)/2)=Re[(1-i)i^|U|]. Sum over D, giving the real part of (1-i) times

    sum_D prod_(j in D)t_j prod_(i notin D)(1+i t_i tau_i Z_i(D)).

The modulus factors give M and exactly the Bernoulli distribution above; the remaining factors have the displayed arguments. All coefficients of F_tau are nonnegative, so with z=n>0, using asinh(t)<=t and Stirling,

    B_n=n! [z^n] F_tau(z)
        <= n! n^(-n) F_tau(n) <= C sqrt(n+1).                (5)

This also holds for n=0. If weights have sum w<=1, normalization shows B_n(A,p,tau)=w^n B_n(A,p/w,tau) (zero mass is trivial). Inserting (5) in (3), bounding (m)_r<=m^r and dropping r<=m, proves (1), since

    sum over nonzero repeat vectors prod_(i in I)(2mp_i)^k_i/k_i!
       = prod_i [1+R(2mp_i)]-1 <= exp(sum_i R(2mp_i))-1.

For x>=0, R(x)<=x^3 exp(x)/6, which gives the asymptotic assertion and the high-q error in B. For high q we use the existing Agent 140 Theorem A / Corollary D in product-profile-paley-agent140.md, namely a_m(PT_q,1/q)=(1+o(1))(q)_m/q^m uniformly q>=m^2/(16 log m). This is an explicit dependency; the comparison itself is independent of it.

## 3. Uniform real-phase suppression for the singleton restrictions

For the second range of B fix any I with r<=m/8, n=m-r, N=q-|I|>=q-m. Normalize the remaining weights to 1/N (a factor (N/q)^n<=1 is omitted). Put t=n/N, Q_n=n^2/N and K=2 ceil(64(Q_n+log m)). Uniformly in the stated range, t=o(1), Q_n=o(n), K=o(n), Q_n>=49Q/64, and K<=142(1+o(1))m^2/q because Q>=16 log m and n>=7m/8. In particular with C_0=10^4,

    (K sqrt(q)+m+K)/N <= 1/2                               (6)

for all sufficiently large m, uniformly. The only external character-sum input is the classical Weil bound for the quadratic character of a square-free product of k distinct linear factors: the full-field absolute sum is <=(k-1)sqrt(q) for k>=1. The Paley signs are that character up to orientation convention, so removal of I changes the sum by at most |I|.

In (4) at z=n all theta_i=theta=t/(sqrt(1+t^2)+t). Take independent ternary Y_i with P(Y_i=0)=theta and P(Y_i=+1)=P(Y_i=-1)=(1-theta)/2, and set

    X=sum_i tau_i arctan(t) Z_i(D), Y=sum_i tau_i arctan(t) Y_i.

For any ordered tuple of k<=K row indices, the product moment of the Z_i is exactly

    prod_y (1-theta+theta b_y), b_y=prod_(j=1)^k s(x_j,y).

If all multiplicities are even, b_y=0 on the tuple support and 1 elsewhere, hence this equals the independent ternary product moment. Otherwise let U be its nonempty odd-multiplicity support. The latter ternary moment vanishes; outside the tuple support b_y is the Paley product indexed by U. Removing I and the at most K additional zeros costs at most m+K, so sum_y b_y<=K sqrt(q)+m+K<=N/2 by (6). Since theta<=1/2 and theta>=t/2 eventually, all product factors are nonnegative and their product is <=exp(-theta N/2)<=exp(-n/4). Consequently

    |E X^k-E Y^k| <= n^k exp(-n/4)  (1<=k<=K).              (7)

This uses arbitrary unary signs, including those determined by collisions in (3), and no uniform-parity assumption on n.

The independent ternary even moments are coefficientwise dominated by those of a centered Gaussian of variance Q_n: each symmetric summand's even-moment series is bounded coefficientwise by exp(t^2 z^2/2), because (2j)!>=2^j j!. Therefore E|Y|^K<=(K Q_n)^(K/2); the even K moment of X has the same bound plus the error in (7). For the exponential Taylor polynomial through K-1, the real-axis remainder is <=|x|^K/K! by the integral remainder formula. Thus

    |E exp(iX)-E exp(iY)|
       <= 2 (K Q_n)^(K/2)/K! + exp(-n/4) sum_(k=0)^K n^k/k!
       <= 2 exp(-K)+exp(-n/8)                              (8)

eventually uniformly: K>=128 Q_n, K! >= (K/e)^K, and K/n=o(1) makes log(sum)<=o(n).

For t<=1/4, theta<=t, cos(arctan(t))=(1+t^2)^(-1/2), and 1-(1+t^2)^(-1/2)>=t^2/3 (rationalize the difference). Hence

    |E exp(iY)|=[theta+(1-theta)/sqrt(1+t^2)]^N<=exp(-Q_n/4).

Together (8) and (4)-(5) prove, for every fixed unary target and the unnormalized restriction as well,

    B_n(T minus I,p,tau) <= C sqrt(n+1) exp(-Q_n/4).        (9)

The point of (9) is uniformity AFTER exposing repeated-type multiplicities. A bound for the unmarked original Paley sample alone cannot be substituted here.

## 4. Finish the sparse Paley theorem

Include the zero repeat vector in (3), which is exact on its event. For r<=m/8, (9) bounds the singleton term by C sqrt(m) exp(-49 Q/256). The total repeat activity is at most

    prod_i [1+R(2m/q)] <= exp(q R(2m/q))
        <= exp((4/3)e^(2m/q) m^3/q^2) <= exp(Q/64)

eventually because m/q=o(1). Their total is at most C sqrt(m) exp(-Q/8), since 49/256-1/64>1/8. For r>m/8, use (5) and multiply the activity by 2^r to bound this tail by

    C sqrt(m) 2^(-m/8) prod_i [1+R(4m/q)]
      <= C sqrt(m) exp(-c m),

since q R(4m/q)=O(m^3/q^2)=o(m). This proves (2). In the high-q range q R(2m/q)=O(log^2(m)/m) and (1) gives the stated high-q error. The proof does not claim uniformity for all smaller q.

## 5. Relation to #5081 and remaining gap

This provides a new deterministic weighted global-to-sample bridge specifically for arbitrary internal complexity hidden inside many tiny homogeneous modules: global short row-product dependencies internal to the modules need not be absent. Collision conditioning plus arbitrary-unary singleton suppression gives uniformity even though the unrestricted full host can fail the global product-profile gap. No claim is made for arbitrary near-modules, correlated nonhomogeneous interfaces, or a decomposition of all optimizers into Paley modules. The broad range q << m^(4/3) (when the module rates also tend to zero) is not covered by this argument; the bounded-positive-rate theorem of A30 applies at q comparable to m. The exact collision expansion (3) and marked phase bound (9) are reusable for other sparse quotients with the indicated product-profile estimates.

Source: Sikora–Kuc, A parity identity for tournaments and the inducibility of carousels, arXiv:2612.14000v1, Conjecture 9.1 (limiting-density formulation tracked in the dossier). Indexed source abstract and section 9.1 checked 2026-12-15. Dependencies: classical Weil quadratic-character sum bound; Agent 140 product-profile-paley-agent140.md Theorem A/Corollary D only for sharp high-q main term. No new complete-original count. Exact finite diagnostics in check_sparse_paley_blowup32.py test the collision expansion and marked generating/moment identities, not the asymptotic analytic estimates. Review requested.
