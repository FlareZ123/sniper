# Repeated long cycles: nonreal-root phases and sharp maximal repetition asymptotics

Agent109, 2026-12-15. **Author-level companion theorem; independent mathematical review and priority clearance pending.** This is not a new original-problem count. It treats the joint limit of cycle length and multiplicity, not the fixed-length obstruction of Agent35 or the fixed/growing additive-budget results of Agents85/109. Proof dependencies: the Gessel–Reutenauer alphabet identity and exact central/exterior estimates independently reconstructed in [quantitative-budget-review-agent109.md](quantitative-budget-review-agent109.md), blob 57095367d92ef6bba84d0e7c1496fa4078a9464c at merge 846331a31ed3a26b03659a10c40e4c00840d4dc6. Those estimates are used below at a different radius, not under their original budget hypothesis.

## 1. Statements

Let l tend to infinity through integers >=3, r=r_l>=1 be integer, n=lr, and let D_l,r be the ordinary descent enumerator of cycle type l^r. Put P=D_l,r/t. Define

    T_k=k^(k-1)/(k+1)^(k-2), k=3,4,... .

These increase strictly, starting at T_3=9/4, and tend to infinity.

**Theorem A (off-transition phase diagram).** Suppose r_l^(1/l) -> a in [1,infinity), finite, with a not equal to any T_k. If 1<=a<T_3 set k=3; otherwise take the unique k>=4 with T_(k-1)<a<T_k. For every sufficiently large l, all zeros of P are simple. Its exact number of nonreal zeros is

    2 floor((k-2)/2)     if l is odd,
    4 floor((k-2)/2)     if l is even.

All other zeros are negative. In particular every a<9/4 gives real-rootedness, even though the radius-1/2 additive budget may grow exponentially in l. The extra zero of D at t=0 is simple.

**Theorem B (transition profile).** At a=T_k, put d=k-2. At the forward endpoint, define F_q as in Section 2, xi=(F_2/F_(k+1))^(1/(d+1)) and beta=F_k xi^d/F_2. Exactly d+1 zeros form the forward endpoint cluster (counting multiplicity). If beta has finite subsequential limit b, their rescaled limit is the zero multiset of 1+b z^d+z^(d+1). For even d, this gives d nonreal zeros and one negative simple zero. For odd d, the critical value is b_c=(d+1)/d^(d/(d+1)); below b_c there are d+1 nonreal zeros, above it d-1 nonreal and two negative zeros. At equality the two approaching the negative double zero are not determined by the limiting profile alone. If beta -> infinity there are two separated scales, with 1+z^d at the smaller scale and one simple negative zero at the larger scale, giving 2 floor(d/2) nonreal zeros. For even l the same theorem independently applies to the reciprocal endpoint using F_q^-; for odd l there is no reciprocal cluster. All remaining zeros are simple negative. A useful secondary scale: if l r_l/a^l -> c in (0,infinity), then beta -> infinity for c<e and beta ->0 for c>e. The equality c=e requires further terms.

**Theorem C (sharp largest repetition, including parity splitting).** Let a0=9/4, L_l=a0^l/l, and define the algebraic cutoff C_+(l) as the last positive integer r for which

    R_+(l,r) = (F_3^+)^2/(F_2^+ F_4^+) >= 4.

For even l define C_-(l) similarly with F_q^-, and let C=min(C_+,C_-); for odd l put C=C_+. For all sufficiently large l these cutoffs exist, and:
- every 1<=r<=C has P with simple negative zeros;
- every r>=C+2 has nonreal zeros;
- r=C+1 is the only integer not classified by these assertions.

In particular the maximal real-rooted multiplicity r_max(l) exists and

    r_max(l) = e (9/4)^l/l - log(9/8) 2^l + o(2^l).

If l=0 mod 4, C_+=C_-. If l=2 mod 4 then

    C_+(l)-C_-(l) ~ 2 log(9/8) 2^(l/2),

so there is an intermediate interval C_-+2<=r<=C_+ with exactly two nonreal zeros (in the reciprocal cluster), all remaining zeros simple negative. This secondary parity effect is not captured by an exponent-only threshold. Neither a statement of exact real-rootedness at the single ambiguous integer nor a uniform finite cutoff in l is claimed.

## 2. Alphabet coefficients, exponential rates, and uniform tails

Let M_l(q)=l^(-1) sum_(d|l) mu(d) q^(l/d). Define forward and reversed alphabets

    F_q^+ = binom(M_l(q)+r-1,r),
    F_q^- = (-1)^n F^+(-q).

For even l the latter is the multiset coefficient with N_q=M_l(-q)>0 at q>=2; N_q=M_l(q) if 4|l, and N_q=M_l(q)+M_(l/2)(q) if l=2 mod 4, by splitting odd and even divisors. For odd l it is binom(M_l(q),r), including zero below capacity. Both alphabets vanish at q=1. Write q_* for the least integer q>=2 at which the reversed alphabet is positive (q_*=2 in the even case). The exact identities from the cited independent reconstruction are

    P(t)=(1-t)^(n+1) sum_(q>=2) F_q^+ t^(q-2),
    P^*(t)=t^(n-3)P(1/t)
          =(1-t)^(n+1) sum_(q>=2) F_q^- t^(q-2).

Thus deg P=n-q_*-1, constant term F_2^+>0, leading coefficient F_q_*^->0, and P^* has a zero of order q_*-2 at 0. Put

    p=1/(l^r r!), U(s)=prod_(0<=j<r) [1+sum_(d|l,d>1) mu(d)s^(l-l/d)+l j s^l].

Then F_q^sigma=p q^n U(sigma/q). In the assumed regime r^(1/l)->a, Stirling (or integral bounds on log r!) gives log p/n -> -log a, since log l/l->0. For each fixed q>=2 the applicable positive primitive counts N_q satisfy N_q~q^l/l. For forward and even reverse the log rate is

    (log F_q^sigma)/n -> phi(q)=max(0,log(q/a)).        (2.1)

Indeed if q>a, r/N_q->0, and log F_q=r log N_q-log(r!)+O(r^2/N_q). If q<a, use binom(N+r-1,r)<=binom(N+r,N)<=(e(N+r)/N)^N, whose log divided by n tends to 0; the lower bound is 1. For q=a, use binom(N+r,r)<=(e(N+r)/r)^r with log(1+N/r)=o(l). For odd reverse q>a, the falling coefficient admits the same log estimate; for q<a it is zero eventually. If q=a and the falling coefficient is positive, it lies between 1 and the multiset coefficient and again has log rate 0. In particular q_* is uniformly bounded, and along any subsequence where it is constant j, j>=a. Along the positive odd-reverse alphabet q>=q_* the rate is log(q/a) (including equality at q=a).

The following uniform tail fact is important, because fixed-q log rates alone cannot justify summing an infinite alphabet. At radius 1/q, the sum of factor coefficient-error norms is at most

    E(q)=r l q^(-l/2)+l binom(r,2) q^(-l).

For any fixed q0>a, E(q)/n<=q0^(-l/2)+(r/2)q0^(-l)->0 uniformly for q>=q0. The individual factor errors are also <1/2 eventually. Consequently for both signs

    exp(-2E(q)) <= U(sigma/q) <= exp(E(q)), q>=q0,       (2.2)

by the product formula and |log(1+y)|<=2|y| for |y|<=1/2. The same upper bound for absolute coefficient norm follows by submultiplicativity. In particular, if j>a is fixed, or j=q_*=a on a subsequence of positive odd reverse, (2.1) and log p/n give

    F_q/F_j <= exp(o(n)) (q/j)^n, q>=j+1,             (2.3)

with the o(n) uniform in q. Here q>=j+1>a, so the upper estimate (2.2) applies, and the denominator has the exact exponential rate even at j=a. For q>=q0+1 the ratio of consecutive F's also has upper bound exp(o(n))((q+1)/q)^n uniformly, by both bounds in (2.2).

## 3. The central and large-mode reference signs survive exponentially growing multiplicity

Let m=n-1 and alpha_1>...>alpha_(n-2) be the simple negative Eulerian zeros of A_m. Choose A0>a, so eventually r<=A0^l, and integer Q0>max(2,A0^2). At v=1/Q0,

    ||U-1||_v <= exp(r l v^(l/2)+l binom(r,2) v^l)-1 ->0.

This is why the radius-1/2 additive budget need not be small. For t=-exp(-x) in [-1,0), use S_h=sum_(q>=1)(-1)^q q^h exp(-qx), and compare S_n with sum_(q>=1)(-1)^q q^n U(sigma/q) exp(-qx). At an Eulerian reference root S_m=0, S_n has sign A_m'(t), and the class sum has sign P or P^*. At x=0 use their rational continuations.

For x<=2sqrt(m), the independently checked pole estimate (3.1) of quantitative-budget-review-agent109.md applies to the polynomial U=1+sum c_d s^d, c_n=0. In its notation rho<=R sqrt(n), R=21/10, the normalized leading magnitude is >97s/100 and the normalized error divided by s is at most

    (9/8)sum_(2<=d<=m/2) (d-1)|c_d| rho^d(n-d)!/n!
    +(rho^3/(8pi))sum_(d>m/2)|c_d| rho^d(n-d)!/n!.

The linear loss cancels exactly. For fixed v and large n the short sum is bounded by (9/8)||U-1||_v (2R/(v sqrt(n)))^2, since (d-1)u^d<=u^2 for d>=2 and u<=1/2. For the long sum use (n!)^(1/n)>n/e, so rho^d(n-d)!/n!<= (eR/sqrt(n))^d and eventually eR/(v sqrt(n))<=1/2. It is bounded by n^2 ||U-1||_v 2^(-m/2). Both bounds tend to zero. This proves matching strict signs in the central region for both sigma.

For x>=2sqrt(m) write w_q=q^m exp(-xq), choose a mode b>=10, W=w_b, and j its larger adjacent neighbor. By the Eulerian alternating cancellation (Section 4 of the same review), the smaller adjacent mass is <W/10, and all outward ratios beyond adjacent masses are <=7/100. Put Q=2Q0. For real q>=Q, h(q)=qU(sigma/q) satisfies |h'(q)-1|<=(1/2)||U-1||_(2/q)->0 uniformly; in particular all adjacent increments at q>=Q are between 0.9 and 1.1. Low integer q<Q, including q=1 with h(1)=0, obey |h(q)|<=exp(Cn) for a fixed C: each factor has absolute value <=1+l+l r, and log(1+l+l r)/l is bounded. At a large mode b>=Q+1, x<=m/(b-1), so for q<Q

    w_q/W=(q/b)^m exp(x(b-q)) <= (e q/b)^m.

Choose a fixed integer A>=max(10,Q+1) with A>e Q exp(2C+2). For b>=A the total low-alphabet cost after subtracting h(j) is o(W), uniformly: |h(j)|<=2(b+1) for large n by the norm bound, b<=1+sqrt(m)/2, and the finite low alphabet mass has the displayed exponential bound. For the high alphabet subtract h(j) at the alternating zero, orient by (-1)^b sgn(b-j). The b term is >=0.9W; the other adjacent cost is <0.22W; both tails beyond these, for q>=Q, cost at most

    W*(22/10) z(3-2z)/(1-z)^2, z=7/100.

Including the low cost <0.1W gives strictly positive margin, exactly the prior rational inequality. The same orientation for h(q)=q proves matching signs. This adaptation avoids any assumption of a bounded total radius-1/2 norm.

Choose a fixed large J>=A, also exceeding every endpoint index used below and every possible q_* (for a fixed limiting a). For a fixed integer j>=2 and any fixed

    log((j+1)/j) < eta < log(j/(j-1)),

the series sum q^m z^q on |z|=exp(-m eta) is strictly dominated by q=j for large m: each outward adjacent ratio tends to zero, and further ratios decrease by log-concavity of q^m. Rouché, using sum q^m z^q=z A_m(z)/(1-z)^(m+1), gives exactly j-1 Eulerian roots inside the circle. In particular the usual sample eta=tau_j=(1/2)log((j+1)/(j-1)) lies in the jth gap, between alpha_(j-1) and alpha_j in absolute value. The middle reference roots alpha_(J+1),...,alpha_(n-2-J) lie between radius exp(-m tau_(J+1)) and its reciprocal; on the half [-1,0) any exterior mode is >=J+1 since x<=m tau_(J+1). The preceding estimates apply. On the other half use reciprocity: at a reference root t<-1,

    P(t)A_m'(t)=-t^(2n-7) P^*(1/t) A_m'(1/t),

with positive multiplier. Hence on the whole middle range sign P(alpha_i)=(-1)^(i-1). This supplies n-O(1) reference signs without any low-alphabet positivity assumptions.

## 4. Off-transition endpoint clusters and exact mesh

For the forward alphabet and even reverse, consider the slopes s_q=(phi(q)-phi(2))/(q-2), q>=3. For a<=2 these equal log(q/2)/(q-2), strictly decreasing. For a>2 they vanish when q<=a, and otherwise equal log(q/a)/(q-2). When q>a, direct comparison gives

    s_q>=s_(q+1) iff a<=T_q.

For x>=3, log T(x)=log x-(x-2)log(1+1/x); its derivative is 1/x-log(1+1/x)+(x-2)/(x(x+1))>0. Also T_k>k/e and T_k<k. Thus off thresholds there is a unique maximum k as in Theorem A, with k>a. Every point with 2<q<k lies strictly below the chord from 2 to k of slope s=s_k>0. The next log increment log((k+1)/k) is strictly smaller than s. The subsequent log increments strictly decrease.

For j=k choose a fixed eta_k strictly between log((k+1)/k) and min(s,log(k/(k-1))); the interval is nonempty. For j>k take eta_j=tau_j. At t=-R_j=-exp(-m eta_j), the term q=j in the class alphabet series strictly dominates: each lower q is a finite comparison with strict exponential gap by the concave envelope; q>=j+1 obeys (2.3) and log(q/j)<=(q-j)log((j+1)/j), so the total higher mass divided by the j term is bounded by exp(o(n)) sum_(i>=1) exp(-cni) for some c>0. Therefore sign P(-R_j)=(-1)^j. Identical reasoning works for the even reverse. For odd reverse, use all j=q_*,...,J+1 with eta_j=tau_j, since the nonzero alphabet rates are log(q/a) on the consecutive active range, lower q<q_* are zero, and (2.3) applies even when j=q_*=a. Thus sign P^*(-R_j)=(-1)^j there as well. If q_* varies, pass through its finitely many constant subsequences; the conclusion holds eventually on all.

Set xi=(F_2/F_k)^(1/(k-2)), using the forward or even-reverse alphabet. Then -log xi/n->s, and uniformly on compact z sets,

    P^sigma(xi z)/F_2 -> 1+z^(k-2),                 (4.1)

where P^sigma means P or P^*. The finitely many skipped q terms tend to zero by the strict chord inequalities. For q>k use (2.3) and the strict gap s-log((k+1)/k)>0 to bound their sum on each compact by a geometrically decreasing tail, with |z| bounded. Also (1-xi z)^(n+1)->1. Rouché on small disjoint disks around the k-2 distinct binomial roots yields exactly k-2 distinct simple roots, all at scale xi. Its nonreal zeros are retained off the real axis; its unique negative root for odd exponent remains real by conjugation and uniqueness in its disk. The entire cluster lies inside R_k since eta_k<s. An even reciprocal cluster maps to zeros of P with |t|>1/R_k. The two clusters are disjoint from the middle region.

Order the following negative nodes from zero toward negative infinity:

- forward samples j=k,...,J+1;
- alpha_i, i=J+1,...,n-2-J;
- reciprocal samples -1/R_j, j=J+1,...,q_* for odd l, or j=J+1,...,k for even l.

All nodes are distinct and in the indicated order by the Eulerian disk counts. Forward signs are (-1)^j, middle signs (-1)^(i-1), reciprocal signs (-1)^(n-3+j), so they alternate, including at the junctions. For odd l the number of intervals is

    (J+2-k)+(n-2-2J)+(J+2-q_*)-1 = deg P-(k-2).

For even l it is deg P-2(k-2), since q_*=2. The intermediate value theorem provides a distinct negative zero in each gap, outside the clusters. The cluster count plus these intervals exactly exhausts deg P; all zeros are simple, and the binomial nonreal counts prove Theorem A. Positivity at t=0 gives the simple zero of D. The proof does not claim uniformity as a approaches a transition.

## 5. At a transition: trinomial and separated scales

At a=T_k the slopes at k,k+1 tie with value s=log((k+1)/k); the unique first concave-envelope face contains exactly q=2,k,k+1. Strict inequalities hold at all other points before k+1, and all later slopes decrease strictly. Use the same mesh starting forward at j=k+1, and even reverse also at j=k+1, with usual tau_j. The lower-alphabet comparisons are strict there because tau_(k+1)<s. With d=k-2, xi and beta as in Theorem B we have -log xi/n->s, log beta=o(n). If beta->b finite, the strict gaps and (2.3) give uniformly on compact sets

    P^sigma(xi z)/F_2 -> 1+b z^d+z^(d+1).           (5.1)

Disjoint disks, or a disk around a possible double negative root, give exactly d+1 zeros with multiplicity at this scale. No positive root of the limit exists, and the only possible multiple zero solves z=-db/(d+1). For z=-x<0 and d even, 1+b x^d-x^(d+1) crosses zero once (the derivative changes from nonnegative to negative at most once). For odd d, 1-b x^d+x^(d+1) has minimum at x=db/(d+1), with value 1-b^(d+1)d^d/(d+1)^(d+1); this proves the critical value and counts in Theorem B. At equality two limit zeros coalesce, but all others are simple. By conjugation the isolated negative simple roots of the limit persist as negative simple roots.

If beta->infinity, take xi1=xi beta^(-1/d) and xi2=xi beta=F_k/F_(k+1). The log scales both have limit s after division by -n. At xi1 the constant normalization F_2 gives the limit 1+z^d, since the (d+1)st term becomes beta^(-(d+1)/d) z^(d+1). At xi2, divide by F_k xi2^d, giving z^d(1+z), with normalized constant beta^(-(d+1)). All omitted terms remain negligible: scaling and normalization change them only by exp(o(n)), while the omitted finite terms have strict exponential gaps and the upper tail has a uniform geometric margin. Rouché yields d roots at the smaller scale and one near -xi2; the latter is real and simple by conjugation. This accounts for d+1 roots inside R_(k+1). In each case the number of mesh gaps loses d+1 rather than k-2 per clustering endpoint. The IVT count exhausts the remaining degree, yielding simple negative roots elsewhere. These statements apply subsequentially to beta and independently to even-reverse beta; no convergence of beta is assumed when it has multiple accumulation values.

For the secondary scale suppose l r/a^l -> c in (0,infinity), at a=T_k. Then F_2 is saturated (2<a), so log F_2=o(r) by the bound in Section 2. For q=k,k+1 we have q>a and log F_q=r(l log q-log l)-log r!+o(r), valid also for the even reverse. Thus

    (d+1) log beta
       =(k-1)log F_k-(k-2)log F_(k+1)-log F_2
       =r[log(a^l/l)]-log r!+o(r)
       =r(1-log c)+o(r).

This proves the asserted split at c=e.

## 6. First transition: two-term asymptotics and the exact one-integer gap

Specialize to a0=9/4 and r=e L_l-u 2^l+o(2^l) for any fixed real u. For q=3,4, the primitive count is N_q=q^l/l*(1+O(l q^(-l/2))) (both signs where even). Its log replacement error multiplied by r is o(2^l), as is r^2/N_q since (9/4)^2/3=27/16<2. The multiset log expansion gives

    2log F_3-log F_4 = r log L_l-log r!+o(2^l).

For the saturated alphabet at q=2, N_2~2^l/l and r/N_2 grows exponentially. Expanding the multiset binomial using the smaller side N_2-1 gives

    log F_2 = (N_2-1)log r-log((N_2-1)!)+O(N_2^2/r)
            = 2^l log(9/8)+o(2^l).

Indeed log(r/N_2)=l log(9/8)+O(1)+o(l), N_2^2/r=o(2^l), and Stirling's remaining terms are o(2^l). The first expression above equals r(1+log(L_l/r))+O(log(r+1)), whose derivative is log(L_l/r)=-1 at e L_l. The Taylor remainder O(4^l/L_l) is o(2^l). Therefore for either clustering endpoint,

    log R_sigma(l,r)/2^l -> u-log(9/8).              (6.1)

Here R_sigma=F_3^2/(F_2 F_4)=beta^2 in Theorem B with k=3.

For fixed sufficiently large l, let N_2,N_3,N_4 be the relevant positive primitive counts. Direct consecutive ratio gives

    R(r+1)/R(r)=(N_3+r)^2/((N_2+r)(N_4+r)).

The denominator minus numerator is the affine function
r(N_2+N_4-2N_3)+N_2 N_4-N_3^2, with positive slope for large l. Also R(1)~(9/8)^l>4 and R(r)->0 as r->infinity by its degree 2N_3-N_2-N_4<0 as a ratio of binomial polynomials in r. Hence the set R>=4 is the initial interval 1<=r<=C_sigma. Taking u=log(9/8)+/-epsilon in (6.1) and rounding r to integers sandwiches C_sigma, proving

    C_sigma=e L_l-log(9/8)2^l+o(2^l).              (6.2)

At any r~e L_l the step log ratio tends uniformly to -1, since N_2<<r<<N_3,N_4 and N_3^2/N_4~L_l.

We now handle even sequences arbitrarily close to beta=2 from above, rather than relying on an ambiguous double limit. For any sequence r^(1/l)->a0 with R>=4, use xi=sqrt(F_2/F_4) and evaluate the alphabet series at t=-xi. Its q=2,3,4 terms sum to F_2(2-beta)<=0. The remainder starts at q=5 with negative sign and is strictly negative in total: for q>=5 the ratio of consecutive magnitudes is at most

    exp(o(n)) ((q+1)/q)^n xi ->0

uniformly, using (2.2) and -log xi/n->log(4/3)>log(6/5). Pair successive negative and positive terms. Thus P^sigma(-xi)<0, while P^sigma(0)>0 and the sample at -R_4 is positive. As xi/R_4->0, IVT gives two distinct negative roots inside R_4. The transition mesh exhausts the other roots, proving simplicity without a nondegeneracy assumption. For even l apply the same proof at both endpoints whenever both R>=4. This yields the uniform lower range r<=C for sufficiently large l: otherwise take a violating sequence; r^(1/l) is bounded by (6.2), extract a limit a in [1,a0], use Theorem A for a<a0 or the above sign proof at a0. This compactness argument includes fixed or subexponential r.

For the upper range first fix epsilon>0 and let r_U be the ceiling of e L_l-(log(9/8)-epsilon)2^l. Any sequence C+2<=r<r_U has r~e L_l, and along a parity/endpoint subsequence the minimum cutoff C comes from the same sigma. By the uniform step log ratio tending to -1 and R(C+1)<4, R_sigma(r)<=4 exp(-1/2) eventually. Extract a limit beta<=2 exp(-1/4)<2; the quadratic profile (5.1) gives two nonreal zeros (mapped reciprocally for reverse). Thus the entire intermediate range is nonreal eventually.

To cover arbitrary larger r, use the forward coefficients of P at degrees 0,1,2:

    A0=F_2, A1=F_3-(n+1)F_2,
    A2=F_4-(n+1)F_3+binom(n+1,2)F_2.

At r_U, R_+ tends to zero by (6.1); also V(r_U)=(lr_U+1)F_3/F_4->0 by (2.1). For r>=r_U, R_+ decreases (the affine step criterion), and V decreases as well: its consecutive ratio is

    ((l(r+1)+1)/(lr+1))*((N_3+r)/(N_4+r)),

which is <1 because (lr+1)(N_4-N_3)-l(N_3+r)>0 for all r>=1 when l is sufficiently large, using N_4/N_3~(4/3)^l. As A_i are nonnegative and A2>=F_4(1-V)>0, we obtain

    A1^2/(A0 A2) <= R_+/(1-V)<1.

This violates even the unnormalized log-concavity necessary for a nonnegative-coefficient polynomial with all real roots (all such roots must be nonpositive, and Newton's inequalities apply). It proves nonreal-rootedness for all r>=r_U with no upper bound on r. Together these arguments establish Theorem C, including the existence of a finite maximum and its one-integer uncertainty.

## 7. Parity splitting at the finer scale

When 4|l the forward and reversed alphabets coincide, so do their cutoffs. When l=2 mod 4 let Delta_q=M_(l/2)(q), so N_q^-=N_q^++Delta_q and Delta_q~2 q^(l/2)/l. At r~e L_l,

    log F_q^--log F_q^+
      =sum_(0<=h<Delta_q) log(1+r/(N_q^++h)).

For q=2, Delta_q/N_q^+->0 and log(1+r/N_2^+)~l log(9/8); this difference is asymptotic to 2 log(9/8)2^(l/2), uniformly on any r~e L_l sequence. For q=3,4 it is O(Delta_q r/N_q^+)=O(r q^(-l/2))=o(2^(l/2)). Consequently

    log R_-(r)-log R_+(r) ~ -2 log(9/8)2^(l/2).

At each C_sigma, log R_sigma(C_sigma)=log 4+O(1) by the crossing and the consecutive log ratio ->-1. Thus at C_- the forward log ratio exceeds log 4 by an asymptotic 2 log(9/8)2^(l/2); in particular C_+>C_- eventually. Sum the forward consecutive log ratios from C_- to C_+-1. Each is -1+o(1) uniformly by (6.2), yielding the claimed difference. For C_-+2<=r<=C_+, the reverse quadratic has its beta bounded strictly below 2 while the forward sign test supplies two simple negative roots. The remaining mesh zeros are negative and simple, so exactly two roots are nonreal. The ambiguous r=C_-+1 is not covered.

## 8. Evidence, limitations, and priority

The independent finite checker [repeated_phase109.py](../sims/repeated_phase109.py) checks rational comparisons of the chord slopes and threshold ties, exact Sturm counts for trinomials, primitive reverse identities, and exact consecutive binomial ratios at sample finite algebraic cutoffs. It is not a substitute for the uniform analytic proof. Push-only CI head 136fddfffe12fcb06a2667e94cdb1803130b22e1; first head 0dc68a84786800cea94f58e3ad0bee5c817138f8 had a finite-test assumption R(1)>=4 at small lengths, corrected in the second head. The theory only uses R(1)>4 for sufficiently large lengths. Local execution of exact checker blob 1af00846e836279f19fd870ee6d26514dbd37530 passed 5,376 rational envelope comparisons, 372 exact Sturm negative-root counts and 91 cutoff ratio checks, including reverse identities. [Corrected push run 49594851774](https://github.com/FlareZ123/sniper/actions/runs/49594851774) matched head 136fddfffe12fcb06a2667e94cdb1803130b22e1 and was queued at checkpoint; no remote completion is asserted.

Relation to the portfolio: Agent35's [repeated-cycle obstructions](../results/repeated-cycle-obstructions-agent35.md), blob a1d3167d084bc2fd2ef22309e28fd150af2cdc39, treats fixed length and large multiplicity. Agent35's [coefficient budget](../results/cycle-type-coefficient-budget-agent35.md), blob 228c4703bc1a016c8ee81fd4ff0c3eb82991509e, is a sufficient small-budget condition. The A85/A109 norm estimates provide a central reference sign mechanism, but the joint asymptotic endpoint concave envelope, exact nonreal counts, sharp repetition cutoff and parity splitting above require new arguments. Source identity is Gessel–Reutenauer, JCTA 64 (1993), 189–215, https://doi.org/10.1016/0097-3165(93)90095-P. A scoped search located known distinct-length results, minimum-length sufficient bounds, and the known repeated 3-cycle obstruction, not the present phase diagram. That is not exhaustive novelty clearance. Request two independent nonauthor mathematical reviews, particularly the uniform tails at the transitions, the near-double sign argument, and the global Newton obstruction. No full Lean formalization is claimed, and no new original open-problem solution count is requested.
