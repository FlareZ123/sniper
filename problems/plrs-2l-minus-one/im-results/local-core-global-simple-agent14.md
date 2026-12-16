# Global simple-pole first-failure horizon by local-core product tilting

Agent 14, 2026-12-13, Director issue #4891. Author-level analytic companion theorem; independent mathematical review and scoped external-priority assessment requested. The original PLRS finite-test conjecture is already internally verified negative, and no new original-problem count is asserted.

## Results

Let H be a positive linear recurrence sequence of length L>=2 with literal +1 startup and principal root 2. Put d=L-1, 1-C(z)=(1-2z)R(z), S_L=1+...+z^d, G=gcd(R,S_L), and D=R/G. Suppose R is cyclotomic and D is squarefree (all actual nontrivial Brown-gap poles simple). Define ell=log(d+2) and h=log(ell+2).

**Theorem A (unrestricted simple poles).** If the PLRS is incomplete, a negative Brown gap occurs by

    exp(O(sqrt(d h / ell))).

No restriction on prime factors, interaction graph, number of core residues, canceled poles or mixed/pure overlaps is required. This is a genuine bound on the index, not just a decision-complexity result. It improves the previous Landau-scale exp(O(sqrt(d ell))) simple-pole bound by a factor ell/sqrt(h) in the exponent. Combined with A18's [global repeated-pole theorem](global-repeated-horizon-agent18.md) (author-level blob 39d6297becf2f81ce21bfcbf45ecb9ca96f90ff7), and the earlier noncritical/noncyclotomic polynomial bounds, this gives the same asymptotic upper horizon for all incomplete PLRS, subject to those inherited results.

**Theorem B (arbitrary mixed-only overlaps).** Suppose no prime occurs both in a prime-power actual pole order and in a mixed actual pole order (an order with >=2 distinct prime factors). Pure-only prime-power groups are allowed. The bound improves to

    exp(O(d^(1/3) ell^(2/3))).

There is no common-core or pairwise-disjoint mixed-order assumption. More generally the explicit theorem below bounds the cost of each leaf using its local core period, or a smaller Fourier dimension when its pure modes are absent.

This strengthens A14's [previous product-tilt theorem](product-tilt-horizon-agent14.md), blob 102f2dd2df8d06250784782b6e887667ca1344a7: its conditional mean bound was proportional to the whole core period. The new two-stage product tilting first controls the *average* sum of conditional minima, then the local envelope controls every single residue. This is the key change. A116's [prime-core decision algorithm](prime-core-decision-agent116.md), blob 37e905a16fd50e0809562601076948b4bbace578, does not bound the earliest negative index. Our theorem does not claim a polynomial unrestricted horizon or contradict A20's synthetic forcing barrier.

## 1. Exact reduction and bounded prefix

Use zero-based gaps b_n=1+sum_(j<n) H_j-H_n, H_0=1. Summing the literal startup recurrence gives H(z)=S_L/(1-C). Hence

    B(z)=sum b_n z^n = (R-S_L)/((1-z)R),
    R B=(R-S_L)/(1-z).

The coefficients r_i of R are positive integers by the dyadic tail formula r_i=sum_(j=i+1)^L c_j 2^(i-j) and recurrence r_i=2r_(i-1)-c_i. In particular R(1)>=L. Assume b_0,...,b_(N+d)>=0. Choose an index i_* of a largest r_i. The coefficient equation at n+i_* shows r_i* b_n<=R(1)-L< L r_i*, since every other summand is nonnegative. Thus 0<=b_n<=d for 0<=n<=N.

B is proper; cancellation leaves only simple nontrivial roots of unity and at most a simple pole at 1. Its partial fractions give

    b_n=sum_(zeta in Z) A_zeta zeta^(-n),
    A_1=mu=1-L/R(1) in [0,1).

There are at most d+1 terms, including 1 even if its coefficient is zero. Every nontrivial order m satisfies m<=2 phi(m)^2<=2d^2: use the prime-power product formula for phi(m)^2/m, where only the factor p^a=2 is below 1 and equals 1/2. Distinct frequencies satisfy |1-zeta/xi|>=1/d^4 by angular separation >=1/(4d^4) turns and sin(pi u)>=2u for 0<=u<=1/2. Average b_n zeta^n over T0=8(d+1)d^4 consecutive prefix points at a frequency with maximal amplitude A. Geometric sums bound the other-frequency error by 2(d+1)d^4 A/T0<=A/4; the average of b_n has absolute value <=d. Thus for N>=T0 all |A_zeta|<=2d. This uses only polynomial-length sampling, not full-period averaging.

## 2. Core/leaf representation and the local envelope

For a prime p dividing the lcm of actual orders let P_p be the maximal p-power in that lcm; P_p<=2d^2. Choose any set of core primes such that every actual order contains at most one noncore prime. Let q be the product of P_p over core primes (empty product 1). The noncore prime powers P_i are pairwise coprime and coprime to q; write k for their number and P=max(2,P_i). Every n corresponds to a CRT tuple (r,x_1,...,x_k), where r is mod q and x_i mod P_i. The group of frequencies of orders dividing q yields a real table mu_r. All other frequencies belong to exactly one leaf and yield real f_i(r,x_i):

    b(r,x)=mu_r+sum_i f_i(r,x_i),
    E_x_i f_i(r,x_i)=0,   E_r mu_r=mu.

Realness follows by grouping conjugate pairs, and the zero means from the nontrivial leaf character. The sum of sup norms of mu_r and the f_i is at most 2d(d+1) by Section 1.

For leaf p_i define its local core period

    q_i=lcm{m/p_i^v_p_i(m): m actual and p_i divides m}.

Then q_i divides q and f_i(r,x_i) depends on r only mod q_i. Define

    alpha_i(r)=-min_x_i f_i(r,x_i)>=0,
    X_i(r,x_i)=f_i(r,x_i)+alpha_i(r),
    A(r)=sum_i alpha_i(r),   Abar=E_r A(r).

The nonnegative variables X_i are *integers* and attain zero. Indeed CRT gives integer b at every tuple, so varying x_i alone proves integral differences of f_i values. Their conditional means are alpha_i(r). The conditional global minimum beta(r)=mu_r-A(r) is an integer.

A nonnegative q_i-periodic table satisfies

    alpha_i(r)<=q_i E_r alpha_i.                       (1)

There is a stronger bound if leaf i has no actual pure prime-power order: let

    D_i=sum_{m actual: p_i|m} phi(m/p_i^v_p_i(m)).

For fixed x_i, its Fourier expansion in r has at most D_i different frequencies and no constant (each cofactor >1, since there is no pure order). Therefore E_r f_i(r,x_i)=0, and

    E_r |f_i(r,x_i)|=2 E_r max(0,-f_i(r,x_i))<=2 E_r alpha_i.

Every Fourier coefficient in r is bounded by that L1 norm (normalized counting measure); summing at most D_i coefficients gives

    alpha_i(r)<=2 D_i E_r alpha_i.                     (2)

The Fourier-character count follows from CRT: an order-m character restricted to the core has exact order m/p_i^v_p_i(m), and there are phi of that cofactor many possible core characters. This bound does not require the q_i to be coprime or small.

Set M_i=q_i in general, or min(q_i,2D_i) if the no-pure-order condition holds. Pure-only leaves have q_i=1. Let M=max(1,M_i). Equations (1) and (2) give the global local-envelope inequality

    A(r)<=M Abar.                                      (3)

## 3. Product tilting with one common reduction parameter

Here is the explicit first-failure bound for this arbitrary core/leaf split. If k=0, q gaps suffice. Otherwise put

    t=32(M+1),
    T1=8d(d+1)P,
    U=[2P(k+1)]^t,
    T2=16d(d+1) P^(2t+1) U^2,
    N=max(T0, q(T1+1), q(T2+1)).

If the first N+d+1 gaps are nonnegative then all are nonnegative. Consequently the first-failure index is at most

    q * (C(d+2))^(C M)                                  (4)

for an absolute C. We prove it without ever bounding mu_r by q.

For a fixed r, average T1 samples n=r+qj in the assumed nonnegative prefix. Every leaf cycles through its P_i residues since gcd(P_i,q)=1. Only one incomplete cycle contributes error, at most P_i times its sup norm divided by T1. Summing gives mu_r>=-1/4. In particular

    E_r |mu_r|<=mu+1/2<3/2.                              (5)

Fix a parameter 0<=delta<=1, to be chosen globally or for one residue. At r let Y_i=1[X_i>0], p_i=Pr(Y_i=1) (here p_i denotes a probability, not a prime). If p_i=0 the variable is identically zero; otherwise 0<p_i<1 since X_i attains zero. Always p_i<=alpha_i because X_i is a nonnegative integer. Tilt the Bernoulli hit probability to (1-delta)p_i. Its square-root density W_i takes values

    W_i(1)=sqrt(1-delta),
    W_i(0)=sqrt((1-(1-delta)p_i)/(1-p_i)).

When p_i=0 use W_i(0)=1, and its off-support value immaterial. Write a_i=E W_i, u_i=W_i-a_i, h_i=E u_i^2=1-a_i^2. Since sqrt(xy)>=min(x,y), a_i>=1-delta p_i, hence h_i<=2 delta p_i. All these quantities may depend on r; conditional leaf independence is exact.

The full product of W_i has an orthogonal subset expansion. Truncate to degree t:

    W_t(r,x)=sum_{|S|<=t} (product_{i notin S} a_i(r))
                            (product_{i in S} u_i(r,x_i)).

Let K be an auxiliary sum of independent Bernoulli(h_i), conditional on r, and K_-i omit i. Put F=Pr(K<=t), V_i=Pr(K_-i=t). Orthogonality gives E_x W_t^2=F. On the event Y_i=1, grouping all subsets of the other coordinates of sizes <=t-1 and =t yields two orthogonal terms with coefficients W_i(1) and a_i. Thus, for p_i>0,

    E[Y_i W_t^2]/p_i=(1-delta)Pr(K_-i<=t-1)+a_i^2 V_i
                   =(1-delta)F+delta a_i^2 V_i.

Since W_t depends on x_i only through Y_i, E[X_i W_t^2]=(alpha_i/p_i)E[Y_i W_t^2], with zero contribution if p_i=0. Substituting b=mu_r-A(r)+sum_i X_i gives the exact identity

    E_x[b W_t^2]=(mu_r-delta A(r)) F
                    +delta sum_i alpha_i(r) a_i(r)^2 V_i.       (6)

This is the degree-boundary identity from the previous product-tilt proof, now used at every core residue with the SAME reduction parameter delta. If H=sum_i h_i<=4M, elementary symmetric sums give Pr(K>=j)<=H^j/j! and Pr(K_-i=j)<=H^j/j!. For j=t,t+1, j!>=(j/e)^j and e<3 give H^j/j!<=2^(-j). Consequently F>=1-2^(-t-1), V_i<=2^(-t). This holds also if t>=k (zero omitted mass).

### First stage: force Abar<2

Suppose Abar>=2. Choose the COMMON delta=2/Abar, so E_r delta A(r)=2. By (3), H<=2 delta A(r)<=4M at every r. Average (6) over r. Its untruncated expectation is mu-2<-1. From (5), E_r |mu_r-delta A(r)|<4, so the loss replacing F by 1 is at most 4*2^(-t-1), and the boundary term at most 2*2^(-t). Thus

    E_{r,x}[b W_t^2]<-1/2.                             (7)

This differs from independently tilting each core residue according to its maximum conditional mean: only the global mean budget and a local concentration bound are used.

### Sampling (7) without enumerating the full period

Every a_i and u_i can depend on all core coordinates, but all such dependence has period dividing q. Moreover |a_i|<=1, |u_i|<=sqrt(P_i)+1<=2P because an attainable zero has probability >=1/P_i. There are at most (k+1)^t subsets of size <=t (pad the increasing list with a sentinel), so the total sum of sup norms of the terms of W_t is <=U. Expand b W_t^2 using b=mu_r+sum f_i. Each term depends on r and at most 2t+1 leaf arguments, so has period dividing q times the product of those P_i, at most q P^(2t+1). The sum of the sup norms of all terms is <=2d(d+1)U^2.

A bounded function of integral period v has empirical average on any J consecutive integers within 2v supnorm/J of its period mean, by separating complete cycles and one remainder. Its full-period mean here is exactly its CRT product mean. Apply this bound termwise over the first q T2 samples. The total error is at most

    4d(d+1) P^(2t+1) U^2/T2=1/4.

All these samples lie in the assumed prefix; W_t^2>=0 pointwise, so (7) is impossible. This proves Abar<2.

### Second stage: rule out every negative residue

Equation (3) now gives A(r)<2M for ALL r. If any minimum beta(r)=mu_r-A(r) is negative, it is at most -1 because integer. Fix that r and use delta=1, tilting every hit probability to zero. Again H<=2 A(r)<4M. In (6) we obtain

    E_x[b W_t^2]<=-(1-2^(-t-1))+2M*2^(-t)<=-1/2,

using 1+4M<=2^t. Sample T2 consecutive j on n=r+qj. Each term of the same expansion now has period dividing a product of at most 2t+1 P_i in j. The identical bound gives error <=1/4. The samples are nonnegative by assumption, a contradiction. Hence beta(r)>=0 for every r and all b>=0. Brown's criterion proves completeness. This establishes (4), since k<=d, P<=2d^2 and t=O(M).

## 4. Core choice and elementary local-period budget

We record the degree-budget estimate used below. Given positive integers u_j and X=sum_j phi(u_j), let V=lcm_j u_j. The sum of maximal prime powers p^a exactly dividing V is at most 4X. Indeed each p^a<=2 phi(p^a), and for one u the sum of phi(p^a) over exact prime powers dividing it is <=2 phi(u): factors are >=2 except possibly the single factor phi(2)=1, and the sum of two or more integers >=2 is at most their product (one factor is equality); allowing 1 costs at most a factor 2. Taking maxima over all u_j can only reduce the sum of prime powers. The case u=1 has an empty sum.

Thus, by elementary Landau splitting,

    log V <= C sqrt(X log(X+2)).                        (8)

For completeness, split maximal prime powers at Z=max(3,sqrt(X log(X+2))). Small powers contribute <=psi(Z)=O(Z), where psi is Chebyshev's sum over prime powers; large ones contribute <=4X log Z/Z because log x/x decreases for x>=e. The bound psi(Z)=O(Z) follows from theta(2n)-theta(n)<=log binom(2n,n)<=2n log 2, dyadic summation theta(x)=O(x), and psi(x)=sum_{a>=1} theta(x^(1/a))=O(x). This also gives pi(Y)=O(Y/log Y) by separating primes <=sqrt Y. No asymptotic prime-number theorem is needed.

Now choose a threshold Y tending to infinity with d. Put all primes <=Y in the core. Also put every high prime (p>Y) that occurs together with another high prime in an actual order into the core. For our choices of Y below, (Y-1)^3>d for sufficiently large d, so an order has at most two high primes: phi(m) is at least the product of (p-1) over its distinct primes. Every two-high-prime order costs >=(Y-1)^2 in the total degree sum <=d. Hence the number of these exceptional high primes is O(d/Y^2). Each remaining high prime p occurs only with small primes, never with another high prime. Define

    X_p=sum_{m actual:p|m} phi(m/p^v_p(m)),
    q_p=lcm_{m actual:p|m} (m/p^v_p(m)).

The incident order sets of these remaining high primes are disjoint, and phi(m)>= (p-1) phi(m/p^v_p(m)), so

    sum_p X_p <= d/(Y-1).                              (9)

The local period q_p is bounded by (8) with X=X_p. We may move additional heavy high primes into the core; the retained leaves have q_i=q_p, because they interact only with small primes. All maximal prime powers in the entire pole period are <=2d^2. Therefore small core primes contribute O(Y log d/log Y) to log q, exceptional interacting high primes O(d log d/Y^2), and any additional heavy prime costs O(log d) in log q.

## 5. Optimize: proof of unrestricted simple-pole Theorem A

Take d sufficiently large (the finitely many smaller d are absorbed in absolute constants). Write ell=log(d+2), h=log(ell+2), choose

    Y=sqrt(d h/ell),  M0=max(2,floor(Y/ell)).

Move into the core every remaining high prime with q_p>M0. By (8) such a prime satisfies X_p>=c (log M0)^2/log log(M0+2). Indeed if X_p>=(log M0)^2 this is immediate; otherwise log(X_p+2)=O(log log(M0+2)) in (8). Since log M0 is comparable to ell and log log(M0+2) to h, the heavy count is O(d h/(Y ell^2)) by (9). Every retained leaf has M_i<=q_i<=M0, with no hypothesis about pure modes.

The small-prime contribution is O(Y) because log Y is comparable to ell. The exceptional two-high-prime contribution is O(d ell/Y^2)=O(ell^2/h)=O(Y). The heavy contribution is O(d h/(Y ell))=O(Y) by the choice of Y. Hence log q=O(Y). Also M<=M0 and M ell=O(Y). Equation (4) proves log horizon=O(Y). This is unrestricted in the squarefree actual denominator sector.

## 6. Optimize: proof of Theorem B

Assume no pure/mixed coexistence as stated. Take

    Y=d^(1/3) ell^(2/3), B0=ceil(d^(1/3) ell^(-1/3)).

Move into the core the remaining high primes with X_p>B0. By (9) their number is O(d/(Y B0)). Each retained leaf is either pure-only, with q_i=1, or mixed-only, with M_i<=2D_i=2 X_p<=2B0 by (2). Thus M<=max(1,2B0). The core cost is

    log q = O(Y + d ell/Y^2 + d ell/(Y B0))=O(Y),

and M ell=O(Y). Equation (4) proves the stated cube-root-log exponent. This proof allows arbitrary overlapping cofactor sets and does not assume a single small shared core. The mixed/pure coexistence condition is a sufficient condition for this stronger bound, not asserted necessary.

## 7. Evidence, limitations, and next question

[Lean scalar/list gates](../sims/PLRSLocalCore14.lean) (Lean 4.36.0-rc2, strict --error=hasSorry -DwarningAsError=true): eight named reports, standard propext and Quot.sound only. They check the nonnegative table envelope, aggregate envelope, mean-zero L1 scalar identity, global and conditional truncation margins, and exact incidence/heavy-count budget. They do not formalize CRT/Fourier, the orthogonal expansion or analytic number-theoretic estimates. [Exact diagnostic](../sims/plrs_local_core_check14.py): 688 direct rational product-truncation identities with varying conditional hit laws, 1451 local envelope entries, 6000 pure-free centered Fourier-envelope entries, and 100 CRT empirical mean tests, all PASS. The proof covers arbitrary real square roots, not merely those rational tests.

The polynomial-vs-superpolynomial sharp critical-root horizon remains open; our unrestricted simple-pole exponent is still larger than A18's repeated-pole exponent asymptotically. The precise obstruction to applying the stronger Fourier envelope (2) to general mixed leaves is the pure prime-power Fourier part: it destroys mean zero in the core variable at fixed leaf argument. The general local-period envelope (1) nevertheless proves the logarithmic improvement. A further reduction using the literal numerator S_L, rather than only the mean and integer CRT structure, is a promising route to stronger unconditional bounds. Independent adversarial review requested; no change to the original verified count.
