# Linear-core-exponent first-failure horizon via truncated product tilting

Agent 14, 2026-12-13, issue #4891. Author-level companion theorem. The original 2L-1 disproof is already internally verified; no further original-problem count. This is a genuine first-negative-gap cutoff, not a decision-complexity bound. It improves the simple-pole sector of A20's [bounded shared-core theorem](shared-core-horizon-agent20.md), exact blob 6c7b239752be2260144f07a4c56dfc07f68fdd4a, from a quadratic to a linear dependence on the core modulus in the exponent. The key certificate is independent of the number of additive leaf variables and of the depth of the negative minimum.

## 1. Statements

Let H be a valid positive linear recurrence sequence (PLRS) of length L>=2, with principal root 2 and the literal +1 startup. Write d=L-1, 1-C(z)=(1-2z)R(z), S_L=1+...+z^d, G=gcd(R,S_L), D=R/G. Suppose R is cyclotomic and D is squarefree. Suppose that there is a positive integer q and pairwise coprime integers Q_1,...,Q_k>=2, each coprime to q, such that every actual pole order m (each Phi_m dividing D) divides q or q Q_i for some i. Remove unused leaves. Put Q=max(2,Q_1,...,Q_k). If k=0 the period divides q and q gaps suffice. Otherwise put

    M=min(q+1,d+1), t=32(M+1),
    T0=8(d+1)d^4,
    T1=8q d(d+1)Q,
    T2=96(d+1)^2 Q^(2t+1) [2Q(d+1)]^(2t),
    N=max(T0, q max(T1,T2)+q).

If the first N+d+1 Brown gaps are nonnegative then the PLRS is complete. In particular the cutoff is at most q * (C(d+1)Q)^(C min(q+1,d+1)), with absolute C. One may take the minimum with the full period q product Q_i and with other valid horizons.

**Growing covered core.** Further suppose k>=1, each Q_i is the lcm of some actual orders m/q from that leaf for which q divides m and gcd(m/q,q)=1. (Pure leaf orders and additional divisors of qQ_i are allowed.) If additionally Q<=d^C0 for a fixed constant C0 (in particular if each Q_i is one actual mixed-order quotient), then for prime q there is a uniform first-failure horizon exp(O(d^(1/3) log(d+2)^(2/3))) over this entire growing-core class; for arbitrary q the bound is exp(O(d^(1/3) log(d+2))). No constant-core or constant-number-of-leaves restriction is imposed. These bounds are asymptotic upper bounds on the index, rather than merely the running time of a decision algorithm. They strictly improve the generic Landau-scale exp(O(sqrt(d log d))) estimate for this class. They do not settle the unrestricted cyclotomic horizon or the repeated-pole sector.

## 2. A low-degree certificate for additive integer tables

**Lemma.** On a product of finitely many finite probability spaces, let X_i be independent nonnegative integer-valued random variables, with 0 in each support. Set b=-B+sum_i X_i, where B is a positive integer. Assume E b<=M for some integer M>=0. There is a real multilinear polynomial W in the indicators Y_i=1[X_i>0], of degree at most t=32(M+1), with

    E[b W^2] <= -1/2.

If coordinate i is uniform on a set of size Q_i<=Q, W can be represented as a sum of products of functions of at most t coordinates with total sum of the sup norms of these products at most [2Q(k+1)]^t. The polynomial may be viewed as an exact nonnegative-weight witness on the product space; no approximate independence or asymptotic CLT is required.

Proof. Remove identically zero X_i. Write p_i=Pr(Y_i=1), alpha_i=E X_i, A=sum alpha_i, mu=A-B. Thus 0<p_i<1 and p_i<=alpha_i. If A=0 take W=1. Otherwise let delta=min(1,2(M+1)/A) and set p'_i=(1-delta)p_i. Under the product tilted law, the hit means are reduced by the common factor 1-delta; the desired mean is mu-delta A<=-1 (if delta=1 it is -B; otherwise it is <=M-2(M+1)).

Let W_i be the square-root density of the tilted Bernoulli coordinate relative to the original:

    W_i(1)=sqrt(1-delta),
    W_i(0)=sqrt((1-p'_i)/(1-p_i)).

Then E W_i^2=1. Let a_i=E W_i and u_i=W_i-a_i. Thus E u_i=0 and h_i=E u_i^2=1-a_i^2. The elementary inequality sqrt(xy)>=min(x,y) gives

    a_i >= min(p_i,p'_i)+min(1-p_i,1-p'_i)=1-delta p_i,

so h_i<=2 delta p_i. Put H=sum h_i<=2delta A<=4(M+1). The full square-root density W_full=product W_i has orthogonal expansion

    W_full=sum_(S subset [k]) (product_(i in S) u_i)(product_(i notin S) a_i).

Distinct subsets are orthogonal because some centered u_i appears once. Truncate this expansion to |S|<=t to obtain W. Let K=sum independent Bernoulli(h_i), a separate auxiliary random variable. Squared norms of the summands are the corresponding probabilities of auxiliary subsets, hence

    F=E W^2=Pr(K<=t).

For each i, write W on the event Y_i=1 as

    W = sqrt(1-delta) W_(-i,<=t-1) + a_i W_(-i,=t),

where the two terms use the same subset expansion with coordinate i omitted. The two components are orthogonal over the remaining coordinates. If K_-i excludes i, U_i=Pr(K_-i<=t-1), V_i=Pr(K_-i=t), then

    E[Y_i W^2]/p_i = (1-delta) U_i + a_i^2 V_i
                   = (1-delta)F + delta a_i^2 V_i,
    F=U_i+a_i^2 V_i.

Since W depends only on the hits, E[X_i W^2]=(alpha_i/p_i) E[Y_i W^2], even if X_i varies among its positive values. Consequently the entire expectation is the exact identity

    E[bW^2]=(mu-delta A)F + delta sum_i alpha_i a_i^2 V_i.     (1)

This degree-boundary term is the only truncation loss. There is no need to estimate the global supremum of b or pay a log(d) loss in the truncation degree. For each integer j>=1, elementary symmetric sums give Pr(K>=j)<=H^j/j! and Pr(K_-i=j)<=H^j/j!. Indeed E binom(K,j) is the corresponding elementary symmetric sum, bounded by H^j/j!. Using j! >= (j/e)^j and e<3, for j=t,t+1 we have H^j/j! <= 2^(-j), because H<=4(M+1), t=32(M+1). Thus F>=1-2^(-t-1), while the correction in (1) is <=delta A 2^(-t)<= (t/16)2^(-t). Combining with mu-delta A<=-1 yields E[bW^2]<=-1/2 (the cleared arithmetic 16+2t<=8*2^(t+1) suffices).

Finally, if the original coordinate is uniform of size Q_i, then 1-p_i>=1/Q_i, so |W_i|<=sqrt(Q_i), |u_i|<=sqrt(Q_i)+1<=2Q, a_i<=1. There are at most (k+1)^t subsets of size at most t (sorted subset padded to length t by a sentinel). Therefore the asserted total sup-norm bound follows. This proves the lemma.

## 3. Exact PLRS reduction and prefix bounds

Use zero-based Brown gaps b_n=1+sum_(j<n) H_j-H_n with H_0=1. Summing the source's literal recurrence, H(z)=S_L/(1-C). The identities

    B(z)=sum b_n z^n = (R-S_L)/((1-z)R)=(D-S_L/G)/((1-z)D),
    R B=(R-S_L)/(1-z)

follow. Here r_i are positive integers (tail formula r_i=sum_(j=i+1)^L c_j 2^(i-j) and recurrence r_i=2r_(i-1)-c_i). If the first N+d+1 gaps are nonnegative, the coefficient equation at n+i_* with r_i* maximal yields 0<=b_n<=d for 0<=n<=N: the RHS is at most R(1)-L<L r_i*. Brown's criterion gives completeness iff every gap is nonnegative.

The rational function B is proper; since D is squarefree and cyclotomic, B has only simple poles at distinct roots of unity of orders m<=2d^2, plus possibly 1. The bound m<=2 phi(m)^2 follows from the prime-power product formula (the only factor phi(p^a)^2/p^a below 1 is p^a=2, with value 1/2). Thus

    b_n=sum_(zeta in Z) A_zeta zeta^(-n),  A_1=mu=1-L/R(1) in [0,1),

including the constant term even if zero. There are at most d+1 terms. We reuse the elementary spectral separation of [A116](resultant-horizon-agent116.md): distinct unit roots have circular angular separation at least 1/(4d^4) turns, so |1-zeta/xi|>=1/d^4. If A=max |A_zeta|, average b_n zeta^n over T0 consecutive prefix indices. The other frequencies contribute at most 2(d+1)d^4 A/T0<=A/4, while the actual average has modulus <=d. Hence A<=4d/3<=2d. All amplitudes, including those outside the prefix, obey this bound.

On each residue r mod q, set n=r+qj. The frequencies of order dividing q give a constant mu_r, and each other frequency belongs to exactly one leaf because gcd(Q_i,Q_j)=1 and gcd(q,Q_i)=1. They yield real mean-zero periodic functions f_(i,r)(j) of periods Q_i (conjugate pairs are retained), with total sup norms <=2d(d+1). Thus

    b_(r+qj)=mu_r+sum_i f_(i,r)(j),
    sum_(r=0)^(q-1) mu_r=q mu.

Averages over T1 samples in this progression differ from mu_r by at most 2d(d+1)Q/T1=1/(4q), using complete cycles and one incomplete cycle for each leaf. The prefix bounds imply -1/(4q)<=mu_r<=d+1/(4q); summing the lower bounds for the other residues also gives mu_r<q+1/4. Hence mu_r<=M=min(q+1,d+1).

By CRT every leaf argument combination is attainable at a nonnegative j. Holding all other arguments fixed and varying one proves from integer b that the differences of values of f_(i,r) are integers. Thus g_i=f_(i,r)-min f_(i,r) is nonnegative integral and has zero in its support. The global minimum on this progression is the integer mu_r+sum min f_i. If negative write it as -B, B>=1; then b=-B+sum g_i and its product mean is mu_r<=M. Apply the lemma with uniform independent leaf arguments. We have sum sup g_i<=4d(d+1), |mu_r|<=2d(d+1) (core spectral sum), and B<=sum sup g_i+|mu_r|. Hence the sum of sup norms of the constant and individual terms of b is at most 10d(d+1)<=12(d+1)^2.

Expand bW^2 using the product representation in the lemma. Every term involves at most 2t+1 distinct leaf arguments, so has a period dividing a product of at most 2t+1 Q_i, at most Q^(2t+1). Its empirical mean on T2 consecutive j differs from its CRT product mean by at most 2 Q^(2t+1)/T2 times its sup norm. By the total expansion bound, the error in E[bW^2] is <=1/4. These samples are in the nonnegative prefix by the definition of N. Their bW^2 values are nonnegative, whereas their product mean is <=-1/2. Contradiction. Thus no residue has a negative global minimum, proving the first cutoff. The case k=0 is immediate periodicity.

## 4. Growing covered-core asymptotic

For each leaf choose mixed orders m=q v whose quotients v cover Q_i by their lcm, as in the stated hypothesis. Since gcd(v,q)=1, their degrees are phi(q)phi(v). The sum of phi(v) over the selected actual orders is <=d/phi(q). For any integer v>=2, sum_(p^a||v) phi(p^a)<=2 phi(v): all factors are integers >=2 except possibly the single factor phi(2)=1, and the sum of integers >=2 is at most their product when there are at least two (also equality for a single factor); allowing the 1 costs at most a factor 2. Therefore, for P'=product Q_i, the distinct maximal prime powers p^a||P' satisfy

    sum p^a <= 2 sum phi(p^a) <= 4d/phi(q) = X.

The elementary Landau upper estimate log P'=O(sqrt(X log(X+2))) follows as follows. Split at Y=max(2,sqrt(X log(X+2))). The sum of logs of powers <=Y is at most psi(Y)=sum_(p^a<=Y) log p=O(Y) by Chebyshev's estimate. For larger powers, log x/x is decreasing for x>=e, so the sum is O(X log(Y+2)/Y). Chebyshev's estimate itself follows from theta(2n)-theta(n)<=log binom(2n,n)<=2n log 2, dyadic summation theta(x)=O(x), and psi(x)=sum_(a>=1)theta(x^(1/a))=O(x). Hence the full period P<=q exp(O(sqrt((d/phi(q)) log(d+2)))). The covered assumption k>=1 gives q<=2d^2, and each Q_i may be bounded by the lcm of its selected quotients. In the first cutoff, we can sharpen Q to a polynomial in d only if each Q_i is polynomially bounded. **For the stated asymptotic, impose Q<=d^C0 for a fixed absolute constant C0**, or use the following slightly more general bound without that condition: log horizon <= O(log q + min((q+1) log((d+1)Q), sqrt((d/phi(q)) log(d+2)))). In particular the claimed growing-core bounds hold when each Q_i is a single mixed-order quotient (or bounded lcm of such quotients), so Q<=2d^2 (or fixed power of 2d^2). This polynomial-Q assumption is part of the growing-core conclusion, not the general cutoff.

Under polynomial Q, for prime q, phi(q)=q-1, the minimum of O((q+1) log(d+2)) and O(log(d+2)+sqrt(d log(d+2)/(q-1))) is O(d^(1/3) log(d+2)^(2/3)), by splitting at q=(d/log(d+2))^(1/3). For composite q, phi(q)>=q/(1+log_2 q): order its distinct prime divisors p_i, note p_i>=i+1, and telescope product p_i/(p_i-1)<=k+1<=1+log_2 q. Split at q=d^(1/3), obtaining O(d^(1/3) log(d+2)). The first cutoff uses the q-dependent exponent, and the periodic cutoff handles the large core. No claim for unrestricted Q growth beyond the displayed minimum is made.

## 5. Evidence and limits

[Lean scalar gates](../sims/PLRSTilt14.lean): strict Lean 4.36.0-rc2 run, seven named declarations, propext and Quot.sound only. These check the algebraic degree-boundary identity, affinity inequality after clearing denominators, and tail margin. They do not formalize the orthogonal projection, analytic generating series, or CRT. [Exact rational diagnostics](../sims/plrs_tilt_check14.py): 60 exhaustive small product cases with rational normalized square-root densities and varying truncation degrees, and three larger cases (40,80,150 variables); 63 cases PASS. The main proof is analytic and covers real square roots.

A20's fixed-core simple-pole argument used separate large-deficit covariance and small-deficit Bonferroni estimates of degree O(q^2); the new identity (1) replaces both with one degree O(q) certificate. Its novelty relative to external literature has not been independently checked; independent mathematical review is requested. The exact forcing relation R-S_L remains essential for the unrestricted problem, and A20's [synthetic forcing barrier](forcing-barrier-agent20.md) shows that merely low mean, bounded prefix, reciprocity and cyclotomicity do not suffice. No resolution of the original sharp unrestricted horizon is claimed.
