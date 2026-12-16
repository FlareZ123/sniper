# Latent-return convolution and uniform sharp lower-luck asymptotics

Agent 7, issue #5107. This extends [the sharp fixed-luck remainder](sharp-lower-agent7.md) and A41's [harmonic potential theorem](harmonic-potential-asymptotic-agent41.md). The earlier full leading asymptotic was uniform only for r=o(log n/log log n); the earlier separated-interval lower bound loses a log r factor. The new proof does not require separation, and gives a two-sided relative O(r/log n) error throughout r=o(log n). It also gives an exact latent return-order convolution, a harmonic cut drift, and a queue representation of overlapping excursions. Analytic author-level; independent review requested. This is not universal unimodality or a new solved-original count.

## 1. Statement

Let a_k(n) be the actual Stirling lucky coefficient, r=k-1, L=log n and A_r(n)=a_(r+1)(n)/(n-1)!. For every n sufficiently large and 1<=r<=L (integer r), with an absolute constant in the O term,

    A_r(n) = (n L)^r/r! [1+O(r/L)].                              (1)

For r=0, A_0(n)=1 exactly. In particular the asymptotic equivalence holds uniformly over 0<=r<=R_n whenever R_n=o(log n); it gives the uniform adjacent ratio a_(r+1)/a_r ~ n log n/r for 1<=r<=R_n. More strongly, the contribution to A_r(n) from histories that are primitive at every intermediate order and finish at the mountain has the same estimate (1). The total remaining mass is O(r/L) times the reference scale. This does not claim that the separated subclass alone has the wider uniform asymptotic. The upper bound is the first-A_0 switch inequality (3) in the preceding note. We prove the matching lower bound.

## 2. Harmonic primitive process

Use A41's coordinate/height convention: at order m the counts h_s of highs in zero-bin s give d_i=i-sum_(s<=i)h_s, 0<=i<=m. Here a=min{s:h_s>0}, and f=h_m is the last-bin height. Primitive means d_i>0 for 1<=i<m. Define

    F_delta(w)=prod_(i=1)^(m-1)(i+delta)/(d_i+delta),  F=F_0.

A_0 is prohibited. A_j, 1<=j<=a, and every B preserve primitive states. A41's exact identities give the per-indexed-gap harmonic B probabilities F(w')/[m F(w)], summing to one. The harmonic A weight for gap j is F(A_j w)/[m F(w)]=1/j. Set H_m=sum_(j=1)^m 1/j.

Fix final order n, T=n-1. Choose a uniformly random r-subset S of {1,...,T}; steps at orders m in S are designated A, all others B. Start from the order-one mountain. At an A choose j in {1,...,m} with probability 1/(j H_m), independently of the past; kill the process if j>a, otherwise take A_j. At a B take the harmonic probability above. Write w_m for the state at order m while alive, and all nonnegative potentials zero after death.

For a fixed S the normalized ordinary mass of primitive histories ending at the mountain is exactly

    prod_(m in S) H_m * Pr(alive, w_n=mountain | S).              (2)

Indeed the weighted probability per surviving indexed history telescopes to F(w_n)/[(n-1)! prod_(m in S)H_m], with F(initial)=1. At the mountain F=1. The factor (n-1)! is the product of the orders at the noncompulsory steps. Summing (2) over S gives a lower bound for A_r(n).

## 3. Exact cut drift controls killing

For 0<=i<m define V_i=sum_(l=1)^i(1/d_l-1/l), and let V=V_(m-1), U=sum_(i=1)^(m-1)V_i. All are nonnegative. At a B define P_s=prod_(l=a)^(s-1)d_l/(d_l+2) with P_a=1. The harmonic law of the target bin s is A41's w_s P_s/a, where w_a=a-d_a and w_s=d_(s-1)+2-d_s for s>a. Telescoping gives Pr(s>l)=d_l P_l/a for a<=l<m. The d_i update in A41's section 2 then yields, for a<=i<m,

    V'_(i+1)-V_i = 1/a-1/(i+1)
                  +sum_(l=a)^i 1_{s>l}(1/(d_l+2)-1/d_l).
    E[V'_(i+1)]-V_i = P_(i+1)/a-1/(i+1)
                      <= -(i+1-a)/((i+1)(i+2)).                 (3)

The last step uses d_l<=l, hence P_(i+1)<=a(a+1)/((i+1)(i+2)). For i<a the difference is zero. In a mountain a=m and all V_i=0. Put D_m=H_m-H_a when alive and zero after death. At a B, summing (3) gives

    E[V']-V <= -(m-a)/(m(m+1)),
    E[U']-U <= -D_m+(m-a)/(m+1).

Thus Phi=U+nV satisfies E[Phi']-Phi<=-D_m. At a legal A_j, old cuts l>=j keep their heights and shift right one; the earlier cuts are ideal. Consequently

    V'-V=1/j-1/m,
    U'-U=m/j-1-(H_m-H_j),

and Phi'-Phi<=2n/j. Killing sets Phi'=0. With the ideal harmonic choice at an A, its expected increment is therefore <=4n/H_m, using sum_(j>=1)j^(-2)<=2.

For any fixed schedule S' of r-1 As, telescoping the nonnegative potential from the initial mountain gives

    sum_(m notin S') E[D_m | S'] <= 4n sum_(m in S') 1/H_m.       (4)

For the r-A experiment, the probability of killing at an A at m, conditional on being alive, is D_m/H_m. Removing that A from the schedule does not change the distribution of the state before m. Conditional on m in a uniform r-subset, the remaining r-1 subset is uniform among those excluding m. Comparing to an unconditional uniform (r-1)-subset and using nonnegativity gives

    Pr(killed) <= r/(T-r+1) sum_(m=1)^T E_{S'}[D_m/H_m].         (5)

Take M=ceil(n/L^3); for sufficiently large n, H_M>=L/2. For m<M bound D_m/H_m<=1, and also bound it by one at the r-1 designated A times of S'. At the remaining times use 1/H_m<=2/L and (4). Since S' is uniform,

    E sum_(m in S')1/H_m <= (r-1)(M/T+2/L).
    sum_m E_{S'}[D_m/H_m] <= M+(r-1)+(8n/L)(r-1)(M/T+2/L).

Equations (4)-(5) imply Pr(killed)=O(r/L^3+r^2/n+r^2/L^2), uniformly for r<=L. Also Pr(any A before M)<=r(M-1)/T=O(r/L^3).

## 4. Latent mountain return law and exact A convolution

Let Q_w be the distribution of the first mountain order J=m+tau if only harmonic Bs are taken from the primitive state w. Here tau=0 at the mountain. The exact transform in [sharp-lower-agent7.md](sharp-lower-agent7.md), equation (5) at epsilon down to zero, proves Q_w is a probability law: the sum of ordinary normalized first-return weights is F(w), so harmonic B return is almost sure.

Write (x)_k for rising factorial, Psi_delta=F_delta/F. With H=m-f and c=(m+H)/2, the first-return order is J=m+H+2u and the normalized first-return probabilities are W(u)/F(w). For every integer k>=1 the transform with epsilon=k, and (c)_u/(c+k)_u=(c)_k/(c+u)_k, gives

    E_{Q_w}[1/(J/2)_k]
      = 2^(2k) ((f+1)/2)_k /(m)_(2k) * Psi_(2k)(w).             (6)

It holds at the mountain too by duplication. If A_j is strict (not the mountain-preserving j=m), it increases the order m by one, leaves the final height f unchanged, and multiplies Psi_(2k) by (m+2k)j/[m(j+2k)]. Therefore

    E_{Q_{A_j w}}[1/(J/2)_k]
      = j/(j+2k) E_{Q_w}[1/(J/2)_k].                            (7)

This exact identity, unlike a bound on separated intervals, permits A while an earlier excursion is active.

For integers R>j>=1 define K(R,j) as the first-return-order law from A_j applied to the mountain of order R. This is a law supported on R+2,R+4,...; explicitly the increment D has

    Pr(D=2+2u) = j R_2(R-j,u)/R_2(R,u+1),
    Pr(D>=2+2u) = R_2(R-j,u)/R_2(R,u),                          (8)

where R_2(a,u)=prod_(i=0)^(u-1)(a+2i). The mass formula follows from A19's singleton excursion theorem, or the target-vector formula followed by the step-two multinomial convolution; the survival formula telescopes. Equation (7) applied to a mountain shows that K(R,j) has transform 1/(R/2)_k * j/(j+2k).

These transforms determine the laws on positive integer J. Indeed
    (k-1)! E[1/(J/2)_k] = integral_0^1 E[x^(J/2-1)] (1-x)^(k-1) dx.
The integrand is integrable (J>=1) and continuous on (0,1). Equality for all k gives equality of the finite measures by polynomial approximation, hence equality of the probability generating functions at sqrt(x) in (0,1), and of every mass. Equations (6)-(7) therefore imply the exact convolution

    Q_{A_j w} = sum_R Q_w(R) K(R,j)                             (9)

for every strict legal A_j; here every R in the support exceeds j. At the mountain-preserving A_m, the latent return order increases deterministically by one.

We can augment the harmonic process with a latent integer J_m whose conditional law given the observable history is Q_{w_m}. At a B from a nonmountain, sample the next state by the conditional distribution of the first harmonic B given the eventual first return J_m; keep J_(m+1)=J_m. This is legitimate because Q_w is exactly the B first-return distribution. At a B from the mountain increase J by one. At a strict A, draw J_(m+1) from K(J_m,j) as in (9), or increase by one at the mountain-preserving A_m. Choose the ideal j independently of J conditional on the past, and kill for j>a. Induction and the law of total probability give the correct conditional Q law and the original observable process at each step. This is an existence coupling, not an assumption that all future B gaps are independent of the latent variable.

The latent workload W_m=J_m-m is nonnegative, zero exactly at a mountain (a.s.). At a B it becomes max(W_m-1,0); at a legal A it becomes W_m+D-1 with D=J_(m+1)-J_m>=1. Thus overlapping A excursions form a single-server workload process. The increments are not independent; we next dominate them by independent work sizes.

## 5. Dominating independent work and circular schedule

Before the latent order exceeds n, write R=J_m<=n. If the current A is legal and strict, (7) at k=1 for K(R,j) gives E[R/(R+D)]=j/(j+2). Therefore for integer s>=2

    Pr(D>=s | R,j) <= min(1, 2(1+n/s)/(j+2)).                  (10)

The boundary A has D=1. Give killed arrivals zero work. For a late A (m>=M), average (10) with the harmonic probabilities 1/(j H_m). Put c_s=2(1+n/s). Splitting the sum at floor(c_s), the elementary bounds H_k<=1+log k and sum_(j>k)1/j^2<=1/k show

    Pr(D>=s | past) <= min(1, (3+log c_s)/H_M)

for 2<=s<=n+1; the right hand side is also one at s=1. Here the conditioning includes the observable and latent history, and the prescribed schedule. Consequently D clipped at n+1 is stochastically dominated by an integer X in [1,n+1] having these upper bounds as its survival probabilities. They decrease with s. By summing the tails and using sum_(s=1)^(n+1)log((2n+1)/s)<=(n+1)(1+log 2),

    E[X] <= 6(n+1)/H_M = O(n/L).                               (11)

Couple the work at each designated A to an independent copy of X by conditional quantile coupling (and then sample the rest of the actual transition conditionally on that work). The copies can be independent of the uniform schedule, since the dominating law is the same at every late arrival before crossing. For early arrivals or after killing/crossing sample the independent copies anyway. The ideal dominating queue starts at zero at order one, gets X at each designated A and zero work at other times, and serves one unit each step when possible. On the event of no early arrivals and no killing, the latent workload is dominated until it crosses n in latent order. If a crossing occurs, the dominating workload is already greater than n minus the current order, even after clipping a work size at n+1, so it remains positive at order n. If it does not cross, J_n>=n and J_n<=n imply J_n=n. Thus failure to end at a mountain (alive, no early A) implies a positive final dominating workload.

Here is a useful exact circular bound for the dominating queue. Let q=sum X over the r arrivals. If q<T, extend the arrivals periodically on the integers. The stationary cyclic workload at a cut is the maximum of zero and the suffix sums of net input (work minus one); only suffixes of length <=T are needed, since each whole period adds q-T<0. This obeys the workload recurrence, is nonnegative, and dominates the empty-start queue. During a period it consumes exactly q service units. At most q end-of-step cuts have positive workload, because every such step consumes one unit. The joint law of uniform arrival positions and iid work sizes is invariant under cyclic rotation; conditional on q<T (also rotation-invariant), the chance of a positive final cyclic cut is at most E[q/T | q<T]. For q>=T use the bound one <=q/T. Hence, unconditionally,

    Pr(final dominating workload positive) <= r E[X]/T=O(r/L).  (12)

This argument includes all overlaps; it does not exclude intersecting service intervals. Combining (5), the early-arrival bound, and (12) proves

    Pr(alive and final mountain) >= 1-O(r/L),  1<=r<=L.        (13)

## 6. Return to ordinary counts

For the uniform S, let Z=prod_(m in S)H_m/L^r (the product of the H_m divided by L^r). Because H_m<=L+1, Z<=exp(r/L)<=e. Also Z>=1-sum_(m in S)(1-H_m/L)_+, by replacing factors above one by one and the elementary product inequality. Since H_m>=log(m+1), the sum of positive deficiencies over all m is <=n/L by integral comparison of log(n/x). Thus E Z>=1-O(r/L). Equation (13) gives E[Z 1_{alive mountain}]>=1-O(r/L). Sum (2) over the binom(T,r) schedules, and use

    binom(T,r) = n^r/r! prod_(i=1)^r (1-i/n)
              = n^r/r! [1+O(r^2/n)]

in this range. This proves the matching lower bound in (1), with an absolute implied constant. The sharp-upper switch bound in the preceding note proves the other side. The ordinary mass outside the primitive mountain subclass is nonnegative and at most the difference of these two bounds, O(r/L) on the reference scale.

The preceding proofs do not give uniform asymptotic equivalence at r comparable to log n with a nonzero limiting ratio, or in the polynomially growing lower tail. In particular the existing A41 monotonicity range remains much larger than this asymptotic range. The new contribution is a stronger full coefficient asymptotic and an exact latent convolution that can be used to investigate growing r without a separated-interval restriction.

## 7. Exact diagnostics and dependencies

The accompanying [latent_return7.py](../sims/latent_return7.py) independently enumerates all primitive Dyck states through order seven, using exact rational harmonic B probabilities and integer target-vector counts. It verifies 1,275 cut drift equalities, 197 Lyapunov drift inequalities, 618 latent-return convolutions, and 3,621 exact first-hit masses through return order 22. These are diagnostics, not the proof. The all-order analytic dependencies are the reviewed A17 binary model, A41's exact height/potential identities, A19's arbitrary-vector excursion formula, and A7's successive Gauss-sum transform. No end-to-end Lean claim, universal unimodality proof, new solved count or exhaustive external priority check is made.


The [regularized all-state return product](return-product-agent7.md) extends the exact latent convolution to positive regularization, including strict A_0 and nonprimitive states, and evaluates the resulting virtual height-product law, moments and tail constant. The uniform lower bound above uses delta=0 only; no wider ordinary-coefficient range is inferred from this extension.