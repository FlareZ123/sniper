# Field-size exponential rate, odd-ring and joint exponential universality

Agent 17, 2026-12-02, issue #2043. Analytic companion to [two-sided extension theorem](exponential-two-sided-extension-agent17.md), exact author blob 1f9f45f60ed36fca05ad6d8f69849fdb96f78709; independent review pending. This strengthens the uniform field-size dependence, extends exponential mixing to changing product spans over arbitrary finite commutative rings of odd characteristic, and propagates the exponential rate to joint determinant/rank/primary-profile laws. No additional original-problem count.

## 1. Statements

**A.** Uniform iid over an odd finite field F_q, q>=5:

    TV(Law(per A_n), Uniform(F_q)) <= C q^(-1/2) (2/sqrt(q))^n,

with C absolute for all n>=1. For q=3 retain C(24/25)^n. In particular absolute C q^(-n/30) is valid uniformly in odd q. The logarithmic exponent approaches at least (1/2-o_q(1))n log q for large q, versus the zero-row lower q^-n. The exact base remains open.

**B.** Let R be any finite commutative ring of odd characteristic m, W an additive subgroup, and P_j the additive span of all products of exactly j elements of W (P_0=Z*1). For independent centered lazy W entries mu=rho delta_0+(1-rho)Uniform(W), rho<1, put

    B_n=max_(chi nontrivial on P_n) E chi(per A_n),

with B_n=0 when P_n=0. Then 0<=B_n<=C exp(-c n), with constants depending on R,W,rho. For rho=0 there is an absolute C(24/25)^n bound, independent of R,W, including zero divisors and arbitrarily changing/non-nested P_j. Hence the full [odd-ring classification](odd-ring-permanent-law-agent35.md) holds with exponential TV rate, including arbitrary fixed iid laws and deterministic shifts, with protected-minor depth D giving C exp(-c(n-D)). The limiting exact affine subgroup is unchanged. For uniform W shifts the maximal-additive-subgroup prefactor in Agent35's theorem multiplies the absolute C(24/25)^(n-D) rate.

For uniform entries in the whole ring R, the depth-independent bound is

    TV <= C sum_(maximal ideals M) L(|R/M|,n),
    L(3,n)=(24/25)^n, L(q,n)=q^(-1/2)(2/sqrt(q))^n for q>=5.

In particular it holds uniformly in nilpotent depth for Z/p^k and in Haar TV over Z_p for every odd p, with the same absolute C.

**C.** For the common-noise permanent vector and determinant vector in [Agent8](joint-permanent-determinant-rank-agent8.md), exact blob b8ed8938ab193bd0288707e73729fab0011db19d, the bound is now

    TV(Law(P,D), Uniform(P_0+V) x Law(D))
      <= C sqrt((|V|-1)|F|^b) exp(-c(n-d0)).

The same applies when determinants take values in a finite commutative F-algebra S, replacing |F|^b by |S|^b, with constants independent of S. More generally the odd-ring model of B allows common W-valued noise, permanent vectors over R and determinant vectors over a finite commutative R-algebra S: replace V by the graded shift span V_n from Section 4 below and d0 by its depth D. The fixed-field joint rank bound is C(n+1)sqrt(|V|) exp(-c(n-d0)); fixed collections of ranks and determinant evaluations follow as before. For uniform scalar F_q, mixed character bias with nontrivial permanent character has absolute C(2/sqrt(q))^n for q>=5, n>=6 (q=3 absolute exponential), and therefore arbitrary fixed determinant/rank fibers, including GL_n, SL_n, have exponential conditional convergence for fixed q.

**D.** For uniform F_q, fixed q, and all primary partitions at irreducibles of degree <=eta log_q n for *any* fixed eta<1 (fixed list when eta=0), the TV independence bound improves to

    C exp(-c n^((1-eta)/3)).

In particular fixed lists have exponent 1/3. Moreover the degree cutoff may grow to floor(log_q n - 4 log_q(log n)): for every fixed M>0 the joint TV error for ALL these primary partitions is O_(q,M)(n^-M). No claim for the full rational canonical profile or whole characteristic polynomial.

## 2. Exact binomial boundary and field-size contraction

For uniform F_q put kappa=1/q, g_n=G(n,1) and let Z_i be 1 if permanent cofactor c_i=0 and -1/(q-1) otherwise. Then exactly, not a moment approximation,

    1_(c_i=0)=kappa+(1-kappa) Z_i.

For exchangeable columns write F_(n,t)=E product of any t distinct Z_i, F_(n,0)=1. Thus

    g_n = sum_(t=0)^n binom(n,t) kappa^(n-t)(1-kappa)^t F_(n,t).   (1)

The established uniform cofactor contraction (Agent23 [high moments](high-moment-stretched-exponential-agent23.md), exact blob 5e87ac9b63c569912bf9c5da4fc2108777d0aebd, Section 2) gives F_(n,t)<=g_(n-1) for t=1,2,3 (when available) and

    F_(n,t)<=(2/q)g_(n-1)+(1-2/q)G(n-1,2),   t>=4.

This is the three-equal-weight quadratic reduction, not the earlier occupancy estimate. If T~Bin(n,1-kappa), let a_n=(1-2kappa)Pr[T>=4]. Equation (1) yields directly

    g_n <= (1-a_n)g_(n-1)+a_n G(n-1,2)+kappa^n.                 (2)

The t=0 term is the only error, since all nonempty distinct moments have the g_(n-1) upper bound. This is stronger than treating low distinct orders as arbitrary 1. The same exact binomial expansion works for lazy W in the field: with M=|W| and the trace-invisible observable Z taking 1 and -1/(M-1),

    rho+(1-rho)1_(invisible)=alpha+beta Z,
    alpha=rho+(1-rho)/M, beta=(1-rho)(M-1)/M.

The bad distinct orders t<3(M-1)+1 have binomial probability exponentially small for fixed M,rho, avoiding occupancy arguments entirely.

For q>=5 take t=sqrt(kappa), lambda=2t. The previous two-sided recurrence (5) with J=1, k>=2, has potential ratio

    R_k=kappa/t+(1-kappa)(t+(1-t)kappa^(k+1))
        <=2t-t^3+(1-t^2)(1-t)t^6 < 2t=lambda.

For n>=5 the binomial tail Pr[T<4] <= 10 kappa^2: restrict to the first five trials, and at least two must be failures, then union bound over ten pairs. Consequently

    1-a_n<=2kappa+10kappa^2,
    R_1=1-a_n+a_n t <= t+(1-t)(2t^2+10t^4)
        <= (2-delta)t,

where delta=9/5-4/sqrt(5)>0. Indeed f(t)=(1-t)(2t+10t^3) increases on [0,1/sqrt5]: its derivative 2-4t+30t^2-40t^3 is positive there, and f(1/sqrt5)=4/sqrt5-4/5=1-delta.

Now induct simultaneously G(n,k)<=C lambda^n t^k, with k=1 using g_n. For k>=2 and n-k>=2 use the strict interior contraction; terminal n-k=0 gives zero, n-k=1 gives kappa^n<=lambda^n t^(n-1). For k=1 the slack in (2) is C lambda^(n-1) t(delta t), which dominates kappa^n because kappa^n/(lambda^(n-1)t^2)=(t/2)^(n-1)<=1. For the finite base n<=4, the general hazard estimate G(n,k)<=kappa^(k+1)/(1-kappa) is enough whenever n<=k+2. The remaining n=4,k=1 follows from (2) and 1-a_4<=6kappa (four-trial union bound), G(3,2)=kappa^3, g_3<=kappa^2/(1-kappa): g_4<=9kappa^3. Also g_1=0. Thus one absolute C covers all q>=5, proving A because TV=(1-1/q)g_n. To combine with q=3 into q^-n/30, 24/25<3^-1/30 and 2/sqrt(q)<=q^-1/30 for q>=5 (check at q=5 and monotonicity). The q=3 bound was proved in the preceding manuscript.

## 3. Odd-ring extension: transport the character, not the span

Use the notation of B, p_* the least prime divisor of m (the zero ring or W=0 is trivial), kappa=rho+(1-rho)/p_*. Products of additive subgroups mean the additive span of pairwise products, so P_i P_j=P_(i+j). For a character chi of R, define

    Q_chi(r,s,d,j)=Pr[chi(a per A[I,J])=1 for all a in P_j and |I|=|J|=d],
    G_chi(N,k)=Q_chi(N-k,N,N-k,k).

The exact same extension inequality holds:

    Q_chi(r,s,d,j)
     <= kappa^(r-d+1) Q_chi(r,s-1,d,j)
         +(1-kappa^(r-d+1)) Q_chi(r,s-1,d-1,j+1).              (3)

Proof: the degree-(d-1) test implies every new and old degree-d test by Laplace and W P_j=P_(j+1). Otherwise choose a visible old minor v and a in P_j,w in W with chi(avw)!=1, possible by generation. For each row outside that minor the new d-minor has a distinct pivot entry times v plus terms depending only on the new column entries in the old minor rows. The homomorphism x->chi(avx) on W is nontrivial, so a uniform W coordinate hits a prescribed phase with probability at most 1/p_* and lazy W with probability at most kappa. Independence gives (3); transpose likewise. No division by v or freeness of W is used.

The prior field argument weakened the test level by inclusion U_j subset U_(j+1), which need not hold here. Replace it by **one common surviving direction**. If chi is nontrivial on P_N, choose w in W with chi_w(x)=chi(wx) nontrivial on P_(N-1), possible since P_N=W P_(N-1). For every j>=1, the stronger test with chi and P_j implies the test with chi_w and P_(j-1), because wP_(j-1) subset P_j. Use this same w in every comparison with dimension N-1.

In detail, for k>=2,d=N-k>=J+1, the first column removal gives

    G_chi(N,k)<=kappa G_(chi_w)(N-1,k-1)
                     +(1-kappa) Q_chi(d,N-1,d-1,k+1).

Apply the row-extension inequality to R_i=Q_chi(d-i,N-1,d-i-1,k+i+1) for i=0,...,J-1. The pivot exponent is k+i+1, and its same-degree term is bounded by G_(chi_w)(N-1,k+i) using the common direction. The residual R_J is bounded by G_(chi_w)(N-1,k+J) after discarding one row. Thus exactly the recurrence (5) of the preceding manuscript holds with all right-side characters chi_w. Taking maxima over chi nontrivial on P_N and over surviving characters on P_(N-1) is legitimate. If P_N=0 the maximum is zero; if P_N!=0 then P_(N-1)!=0.

For these same characters the initial empty product at level N is visible. The first-loss pivot argument (or (3) along the row chain) yields G_chi(N,k)<=kappa^(k+1)/(1-kappa). The previous proof's arbitrary-kappa positive-drift J,t and terminal strip bound now apply without any nesting, stabilization, field or unit assumption.

For k=1 use [Agent35 odd-ring proof](odd-ring-permanent-law-agent35.md), Sections 3-4: choose w0 with chi_w0 nontrivial on P_(n-1). Put Z_i=Re chi(w0 c_i) in [-1,1]. For the full-W invisibility indicator I_i, we have I_i<=(1+Z_i)/2, since if I_i=1 then Z_i=1 and otherwise RHS>=0. Hence from last-row conditioning,

    b_n(chi)=E product_i (rho+(1-rho)I_i)
             <= E product_i [alpha+beta Z_i],
    alpha=(1+rho)/2, beta=(1-rho)/2.

Expand this product exactly into a mixture over distinct selected indices; each cosine expands into an average of the two signs of w0. When at least seven indices are selected, at least four weights coincide, each equal to w0 or -w0 and surviving on P_(n-1). The three-column elimination and symmetric quadratic contraction of Agent35 apply to each such assignment: remove one retained weight by mask, eliminate every other variable by positive Fourier majorization, keep three equal weights. Conditional on sum U=X1+X2 the difference V=X1-X2 has independent coordinates with every W value of probability >=eta=((1-rho)/|W|)^2. For any nontrivial symmetric bicharacter on the output image, the quadratic phase on V contracts by epsilon=eta^4(1-cos(2pi/m))>0 (odd polarization on one/two varying coordinates). Fourier inversion with the nonnegative X3 factors gives (1-epsilon)b_(n-1)(chi_w)+epsilon G_(chi_w)(n-1,2), using group duality for the image annihilator and mask average. This is exactly Agent35's finite-group proof, and needs no previous asymptotic conclusion. The probability of fewer than seven selected indices is <=C exp(-c n) since beta>0 is fixed. Thus the same boundary recurrence (8) holds over surviving characters. For rho=0, uniform difference gives epsilon>=1-p_*^(-1/2)>=1-1/sqrt3; bad binomial probability <=C n^6 2^-n <=C'(3/4)^n absolute. Together with kappa<=1/3 the old J=1,t=3/4,lambda=24/25 induction is absolute (terminal strip (2) works without field assumptions). This proves B's centered character bound.

The protected-minor transfer over the ring is precisely Agent35 Sections 6-8: the shift span uses exact-length products P_(n-j); the protected noisy minor difference belongs to lower-depth terms annihilated after multiplication by P_(n-j0), because P_i P_j=P_(i+j). Affine-to-homogeneous Fourier domination in the unprotected rows gives b_(n-j0)(chi_v) with chi_v surviving. Our new exponential bound replaces its previous sqrt exponent. Fixed iid shifts aJ have j!a^j=0 for j>=s=min{j:m divides j!}, so D<=s-1, and the same exact eventual affine supports and structural normalization hold. For uniform W the conditional last-row subgroup test via maximal subgroups gives the stated absolute rate times their number. For W=R, a proper cofactor ideal lies in some maximal ideal, where all reduced cofactors vanish for an iid uniform matrix over R/M. Union bound and A give the claimed sum, independent of local nilpotent depths. Haar Z_p: a unit cofactor gives exact conditional Haar law, and failure is the same mod-p event. Thus Haar TV, not just fixed-modulus weak convergence, follows.

## 4. Joint permanent/determinant, general odd rings

For scalar centered ring noise let chi be nontrivial on P_n and theta any character. Last-row conditioning shows g_n(chi,theta)=E chi(per A_n)theta(det A_n)>=0. Choose w0 with chi_w0 surviving on P_(n-1). Apply the same binomial-cosine domination to the joint cofactor phase Re[chi(w0 c_i)theta(w0 d_i)] with signed determinant cofactor d_i. Again at least seven distinct selected indices guarantee four equal signed weights and surviving permanent direction. The column elimination of Agent8 Sections 2-3 is valid over a commutative ring: the determinant part is the alternating wedge sum, its signs change globally on reordering, and each eliminated variable is affine additive-linear. Positive Fourier majorization gives a three-column masked equation. Average its indicator over a uniform test form Z supported on the mask. Conditional on outside product H and Z, the exponent is T(X1,X2)+T(X2,X3)+T(X3,X1), with T=B+A a symmetric plus alternating additive-bilinear phase into Q/Z. Here B comes from chi_w and the ordinary squarefree product, A from theta_w and the exterior product.

The bilinear triangle comparison extends verbatim to finite additive groups of odd order. Write h(ell)=rho^(number of nontrivial coordinate characters), so h(ell1+ell2)>=h(ell1)h(ell2), h(2ell)=h(ell). For iid lazy forms b(T)=E exp(2pi i T(X,Y))>=0. The affine-shift bilinear average has modulus <=b(T): integrate Y and drop X's linear phase, then expand h(T_X+m) and drop m's phase. Symmetry and alternation give T_X+T^X=2B_X, hence

    b(B)>=E_X h(T_X)h(T^X)
         =E_(Y,Z) h(T^Y+T_Z)>=b(T)^2.

Condition on X3 in the triangle to obtain absolute bound sqrt(b(B)). Average outside H and test Z, use Jensen, and note Z averaged over the mask is a lazy W-form, so E b(B)=b_(n-1)(chi_w)<=B_(n-1). Thus

    g_n(chi,theta)<=sqrt(B_(n-1))+C exp(-c n).

This proves exponential joint character mixing, uniform over the determinant character, also with absolute constants for uniform W.

For uniform scalar F_q, the stronger exact rank comparison of Agent8 gives triangle bias <=b(B), using the 3x3 block-circulant quadratic matrix of B+A; its rank is >=2 rank B (including characteristic 3 via unipotent triangularization). Nonzero weights can be rescaled to one, so only four distinct selected indices are needed. Direct expansion (1) with mixed observables bounds mixed bias by B_(n-1)+Pr[Bin(n,1-1/q)<4]. For n>=6 the latter <=(n+1)^3 q^(3-n)<=C(2/sqrt(q))^n, and A gives the same bound on B_(n-1). This proves the claimed absolute field-size mixed estimate.

Now allow a vector P=(per(T_i+Y)) in R^a, and D=(det(S_j+Y)) in S^b with S a finite commutative R-algebra; common independent Y entries are dominated by lazy W noise (e.g. normalized fixed law plus independent W-valued noise and signs; more generally any independent W-supported laws with common nontrivial Fourier gap). Define

    V_n = sum_(0<=j<n) sum_(|I|=|J|=j) P_(n-j) v_(I,J),
    v_(I,J)=(per(T_i[I,J]))_i,

an additive subgroup of R^a, and D0 its least depth of generation. P belongs deterministically to P_0+V_n by mixed expansion. For a character Psi nontrivial on V_n choose minimal j0 and vector shift minor v with Psi(xv) nontrivial on P_(n-j0). Protect its row and column sets. For actual protected vector v', Psi(xv')=Psi(xv) on this product span by P_i P_j=P_(i+j) and minimality of j0. This same argument holds in the field setting with K-span V rather than graded V_n. Given protected entries and determinant shifts, last-row joint character is a product of entry linear factors; drop protected-column factors. For each remaining unprotected row, masked zero-event probability is affine additive-linear in its common noise, so Fourier majorization permits dropping every fixed shift offset and replacing by the same centered lazy W row, zero in protected columns. Every cofactor then factors as protected minor times scalar common noise cofactor (determinants use block triangular factorization over S). The induced permanent character chi(x)=Psi(xv') survives on P_(n-j0); determinant character theta is arbitrary and can depend on protected determinant minors. Hence absolute mixed coefficient <=C exp(-c(n-j0))<=C exp(-c(n-D0)). Parseval on V_n x S^b gives the claimed C sqrt((|V_n|-1)|S|^b) factor; trivial permanent characters agree exactly with the product target. In particular arbitrary fixed iid odd-ring laws fit after translation by a support point and choosing W as difference subgroup. This proves the ring/vector and field/vector claims, with no division by protected minors or field-linearity assumptions on S.

For field rank, use Agent8's uniform random rank-r determinant probes: each probe detects corank<=r with conditional probability >=c_q^2 when true and zero otherwise. Choose L proportional to n-d0 (small constant coefficient), instead of sqrt(n-d0). The Fourier dimension cost q^(L/2) is absorbed by the exponential character bound, and probe failure (1-c_q^2)^L is exponential. Sum adjacent cumulative errors over n+1 coranks. Fixed additional determinant/rank outputs follow with the same polynomial and fixed-dimensional factors. Conditioning fixed nonzero-probability fibers gives the asserted GL, SL and rank-conditional laws.

## 5. Primary profiles: approach the logarithmic degree cutoff

Use Agent8 [local-ring determinant probes](primary-profile-independence-agent8.md), exact blob 3c55d5a4410aaea3ded3695c729e2e97feed6c0f, Sections 2-5. Its probe lemma is purely algebraic: rank-r perturbations attain minimal Smith determinant valuation with probability >=c_q^4; no asymptotic input. For H a list of irreducibles and truncation k, the product local algebra has dimension m_R=k sum_(h in H) deg h, b=1+L min(k-1,n) probes, and error <=|H|(k-1)(1-c_q^4)^L. The new determinant-vector bound gives, for uniform F_q,

    TV <= C q^((1+b m_R)/2) exp(-c n)
          +2 |H|(k-1)(1-c_q^4)^L
          +2 sum_(h in H) C_q exp(-c'_q deg(h) k),

where last term is overflow (Agent8's elementary primary-tail lemma). This also gives exponential truncated independence for fixed H,k under arbitrary fixed iid laws (use n-d0, coset and omit unproved uniform overflow bound).

For H all irreducibles of degree <=eta log_q n, sum deg h=O_q(n^eta) by counting distinct roots. Take k=L=floor(delta n^((1-eta)/3)), delta sufficiently small so b m_R=O(delta^3 n) absorbs Fourier exponent. Probe and overflow errors are exponentially small in n^((1-eta)/3), including polynomial |H| factors. Fixed list same with eta=0. For the near-log cutoff H={deg h<=floor(log_q n-4 log_q log n)}, sum deg h=O_q(n/(log n)^4). Choose k=L=ceil(A log n) for fixed A depending on desired M and q. Then b m_R=O_(q,A)(n/log n)=o(n), and choose A large enough that probe and overflow errors are O(n^-M), since |H|<=O_q(n). This proves D.

## 6. Diagnostics and scope

[Exact replay](../sims/permanent_ring_extension_agent17.py): 1,056 rational ring minor-extension inequalities, 14,560 exact surviving-character transport tests (including period-three non-nested product spans in F3[e]/e², nonunit W in Z/9, W without any unit in F3^4, and Z/15), and 648 exact binomial identities, all PASS. The field-size contraction is the explicit analytic inequality delta=9/5-4/sqrt5>0, not fitted. No new experiments are required for the algebraic transfer of the earlier probe proofs. These results resolve exponential-vs-stretched upper-order questions for the preceding ring and joint classes; exact field-size exponential base and full canonical-data independence remain open. Independent review of the prior mixed/ring/Smith manuscripts and this extension is requested. No new distinct original counted.
