# Ordinary band products: integrated all-thickness balancing, thickness-four balls, and actual sphere counterexamples

**Update (2026-12-03, later Agent7 checkpoint):** the remaining ordinary pointwise all-thickness problem in this note is now fully solved by [positive telescoping](all-thickness-ordinary-ball-balancing-agent7.md), including exact first-loss radius and sharp gap. Historical intermediate results below remain valid; phase-dependent and unrestricted finite-radius cases remain open.

Agent 7, 2026-12-03, Director task #2087. New analytic companions to the [one-anchor identity](anchored-phase-splitting-agent4.md), [thickness-three phase balancing](thickness-three-two-group-phase-balancing-agent16.md), and [uniform eventual envelope](eventual-balanced-envelope-agent16.md). Independent review and scoped external priority pending; no numbered-original count increment.

## Results and exact scope

Fix thickness N>=2 and k>=2 rank-one synchronized bands of positive widths g_1,...,g_k summing to w, centered at their zero cuts. Write B_g(R) and S_g(R) for their product's ball and sphere counts, and bal for the partition whose widths differ by at most one.

1. For all N,k,w and every integer R>=0, sum_(r=0)^R B_g(r) <= sum_(r=0)^R B_bal(r). This is an all-radius **integrated** ball inequality for ordinary fixed partitions, not the unintegrated ball conjecture and not the phase-dependent model.
2. At N=4, B_g(R)<=B_bal(R) at **every** radius, all widths and ranks. This extends ordinary thickness-three balancing; it is not an unrestricted or phase-dependent transfer.
3. At every N>=4 the balanced ordinary sphere claim is false for actual posets, not merely abstract phase maps. For rank two, total width w>=6, set R=(w-2)(N-1)+2. The product of widths 2,w-2 has sphere 4*N^(w-2)*R+2*(N-1); every balanced product has sphere 4*N^(w-2)*R+4. In fact 2,w-2 uniquely maximizes that sphere among ordinary two-band partitions, up to swapping bands. For w=6,N=4,R=14 the exact counts are 14342 and 14340. This leaves the actual unrestricted sphere envelope open and does not contradict cumulative balancing.

## 1. Exact band profile

The rank-one band H_(g,N) consists of integer cuts x_i satisfying -N+1<=x_i-x_j<=N for i<j. It is the finite-change ideal lattice of g doubly infinite chains (i,t), t in Z, with cross precedences (j,t-N)<=(i,t) and (i,t-(N-1))<=(j,t) for i<j and their transitive closure. All strict precedences increase t. Its width is g: the zero-level elements are incomparable and the original chains cover. For N>=3, two mutually incomparable N-element chains would have time spans each >=N-1, and cross time gaps <=N-1 (gaps >=N are comparable). This forces both spans exactly N-1 with the same endpoints. Each then uses only one original label, because changing labels costs at least N-1>=2 while every step must cost one. The asymmetric cross bound at gap N-1 contradicts mutual incomparability. Thus m_N=1; N=2 is covered by the established thickness-two construction. Products are disjoint unions of these posets and have thick rank exactly k. Hasse distance equals sum_i |x_i| from zero, since finite differences can be removed/added one at a time in ideal order and each cover changes one cut.

Fix each cut's residue in 0,...,N-1. Writing x_i=a_i+Nq_i, the q_i differ by at most one, with their higher values forming a prefix of labels sorted by (residue,label). The allowed configurations form one chain, incrementing one label by N at each step in that cyclic order. If A=(a_1,...,a_p) is the multiset of nonzero residues sorted increasingly, the central costs are c_0=sum(N-a_j), c_j=c_(j-1)+2a_j-N, 0<=j<=p; zero residues stay at zero in this segment and both tails advance by N at every step. Thus G_A=sum_j z^c_j + z^N*(z^c_0+z^c_p)/(1-z^N).

Put t=1-z and [d]=1+z+...+z^(d-1), [0]=0. Summing one freely varying anchor residue, the one-anchor identity gives F_A=(1+z)/t * Q_A, where Q_A=sum_j z^c_j - sum_(j=1)^p z^(c_(j-1)+a_j). For completeness, insert anchor phase b>0 after all marks <b. At old vertex j it can contribute r=b if b<=a_(j+1) or r=N-b if b>a_j, with endpoints a_0=0,a_(p+1)=N. The summed central terms are z^c_j*(1+sum_(r=1)^min(a_(j+1),N-1) z^r + sum_(r=1)^(N-a_j-1)z^r). The summed tails are z^N*(z^c_0+z^c_p)/t. Multiply by t: endpoints cancel and each edge exponent is counted twice via c_j+N-a_j=c_(j-1)+a_j. This yields the identity. Let H_m be the sum of Q_A over all independent phases of m labels (zeros omitted). The ordinary width-(m+1) sphere series is (1+z)H_m/t.

## 2. Positive divided differences after one cumulative operation

Write h=floor((N-1)/2),
P_i=sum_(r=0)^i z^r + sum_(r=1)^(N-i-1) z^r (0<=i<=h),
P=P_h,
delta_i=z^i[N-2i], U_i=2z^(N-i)[i] (1<=i<=h),
T_i=sum_(j=i+1)^h delta_j (0<=i<=h).
Thus P_i-P_(i-1)=t*delta_i, P-P_i=t*T_i. U_i is coefficientwise increasing in i (nested high-degree intervals), delta_i coefficientwise decreasing (nested intervals). If N even, V=z^(N/2)[N/2]; otherwise V=0. Define D_m(A,B)=sum_(j=0)^(m-1) A^(m-1-j)B^j, with D_0=0.

The exact polynomial identity is
H_m=P^m+t R_m,
R_m=sum_(i=1)^h U_i D_m(P_(i-1),P_i)+V*m*P^(m-1),    (1)
where the last term is zero for m=0. To see it, in the weighted path Q_A choose the central vertex including marks a<=h, excluding marks a>h (for even N choose the first equal-cost plateau endpoint). Its cost is sum min(a,N-a). Each other vertex paired with the adjacent edge toward this vertex contributes z^cost*(1-z^min(a,N-a)), where a is the crossed mark. For a<N/2, a distinguished phase a at the far negative vertex contributes z^(N-a)*(1-z^a). The phases of earlier and later original labels at this vertex have sums P_a and P_(a-1) (tie order by label); summing all m choices gives D_m. Reflection a -> N-a doubles it. At a=N/2, each such mark contributes z^(N/2)*(1-z^(N/2)) and all other phases have sum P. This proves (1), including h=0. In particular H_m/t has nonnegative coefficients.

Define d_m=(H_(m+1)-P H_m)/t, e_m=(P d_m-d_(m+1))/t. Both are polynomials. Using D_(m+1)(A,B)=A^m+B D_m(A,B), then P_(j-1)^m=P_0^m+t sum_(i<j) delta_i D_m(P_(i-1),P_i), yields
d_m=(sum_i U_i)P_0^m+V P^m
    +t sum_(i<j) (U_j delta_i-U_i delta_j) D_m(P_(i-1),P_i).    (2)
Indeed prior to regrouping this is sum_i U_i*(P_(i-1)^m-t T_i D_m)+V P^m. Every determinant U_j delta_i-U_i delta_j is coefficientwise nonnegative: expand as (U_j-U_i)delta_i+U_i(delta_i-delta_j).

Applying the operator (P d_m-d_(m+1))/t to the prior expression gives
e_m=sum_i U_i*((T_(i-1)+T_i)P_(i-1)^m-t T_i^2 D_m).
Use the same regrouping and T_i^2=sum_(j>i) delta_j(T_(j-1)+T_j) to get
e_m=(sum_i U_i(T_(i-1)+T_i))P_0^m
    +t sum_(i<j) (U_j delta_i-U_i delta_j)(T_(j-1)+T_j)D_m(P_(i-1),P_i).    (3)
These identities show d_m/t>=0 and e_m/t>=0 coefficientwise as formal series for all N,m. They do NOT automatically imply positivity of the finite polynomials d_m,e_m: t times a nonnegative polynomial can have negative coefficients.

## 3. Balancing exchanges

For 0<=m<n-1 (widths m+1,n+1), using the recurrence definitions twice and telescoping gives the exact identity
(H_(m+1) H_(n-1)-H_m H_n)/t^2
 = H_m sum_(j=m)^(n-2) P^(n-2-j)e_j
   +d_m sum_(j=m)^(n-2) P^(n-2-j)d_j.                (4)
Indeed the unnormalized difference is t(d_m H_(n-1)-H_m d_(n-1)); expand H_(n-1)=P^(n-m-1)H_m+t sum P^(n-2-j)d_j and P^(n-m-1)d_m-d_(n-1)=t sum P^(n-2-j)e_j.

The two-band integrated-ball difference has generating series (1+z)^2/t^4 times the numerator of (4), i.e. (1+z)^2 times the sum of products (H_m/t)*(e_j/t) and (d_m/t)*(d_j/t) with nonnegative P powers. All coefficients are nonnegative by (1)-(3). Multiplying by the nonnegative sphere series of every unchanged band preserves this comparison for a k-band product. Every unbalanced integer partition can be balanced via finitely many unit transfers, proving Result 1.

At N=4 there is only one noncentral transition: h=1, A=P_0=1+z+z^2+z^3, P=1+2z+z^2, delta_1=z(1+z), U_1=2z^3, V=z^2(1+z). The double sums vanish in (2)-(3), so d_m=U_1 A^m+V P^m and e_m=U_1 delta_1 A^m themselves have nonnegative polynomial coefficients. Consequently (1+z)^2/t^3 times the numerator of (4) has nonnegative coefficients: divide H_m by t in the first term and d_m by t in the second. This is the ordinary **ball** difference, proving Result 2 at every radius and any rank. The argument also recovers N=2,3. For general N>=5, establishing finite-polynomial positivity of d_m,e_m would prove the remaining ordinary pointwise ball assertion by the same identity. The diagnostic supports it in tested cases but we have not proved it. No assertion about general phase-dependent group maps follows.

## 4. Leading coefficients and actual sphere counterexamples

For N>=3, H_0=1, and H_1=1+2 sum_(a=1)^(N-1) z^a-(N-1)z^N. For m>=2,
deg H_m=m(N-1)+1, leading coefficient -2.               (5)
Proof from the exact Q_A path: all vertex exponents are <=m(N-1); every edge exponent is at most m(N-1)+1, because the distinguished edge mark contributes N and each other mark contributes <=N-1. Equality forces all m phases nonzero. Any already included other mark must be N-1, and any not yet included other mark must be 1. By sorted order, if the distinguished mark is interior then neither is possible. If it is 1, all other marks must be 1 and the edge is first; if it is N-1, all must be N-1 and the edge is last. Since m>=2 and N>=3, precisely these two distinct phase vectors/edges give the top exponent. No vertex cancels them. This proves (5).

Also H_m(1)=N^m, H_m'(1)=0. For a given Q_A, the value at 1 is 1, and the derivative is sum_j c_j - sum_(j=1)^p(c_(j-1)+a_j)=c_p-sum a_j=0. Summing proves both assertions.

For rank two, set m+n=w-2 and R_*=(w-2)(N-1)+2. Let Z(z)=(1+z)^2 H_m H_n, whose degree is at most R_*+2; its sphere series is Z(z)/t^2. The equalities above give Z(1)=Z'(1)=4N^(w-2). Thus the extrapolated linear coefficient sum at R_* is
sum_d Z_d (R_*-d+1)=4N^(w-2) R_*.
Only the d=R_*+2 term differs from the actual truncated coefficient (the d=R_*+1 factor is zero). Therefore the actual sphere equals this linear value plus Z_(R_*+2). If m=0 or n=0, this top coefficient vanishes. If m=1,n>=2 or vice versa, it is 2(N-1). If m,n>=2, it is 4. For w>=6 the balanced pair is in the last case, and exactly the 2,w-2 pair is in the middle case up to swapping. At N>=4, 2(N-1)>4, proving Result 3. More generally the same leading-coefficient argument shows every transfer from widths 2,g with g>=4 to 3,g-1 loses exactly 2(N-3) sphere points at R=g(N-1)+2. The ball difference need not have this sign.

## 5. Reproduction and remaining work

[Exact standard-library replay](../sims/ordinary_band_balancing_agent7.py): 44 direct phase sums; 209 recurrence signs; 495 integrated exchanges; 72 exact negative sphere comparisons, all PASS. The analytic proofs do not depend on these tests. The general ordinary all-radius ball question for N>=5 is now solved by the [positive telescoping theorem](all-thickness-ordinary-ball-balancing-agent7.md); arbitrary phase-dependent maps beyond known cases and actual unrestricted finite-radius/sphere envelopes remain open. No original P51 count change.
