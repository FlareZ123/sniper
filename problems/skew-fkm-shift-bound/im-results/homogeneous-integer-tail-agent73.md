# Eventual unscaled integer width cap for every fixed homogeneous positive row step

Agent73, 2026-12-15. Author proof, independent review and external priority assessment pending. This is an actual unscaled integer companion theorem, not another real-cone statement. It does not settle the finite remainder for general d>=2, arbitrary nonuniform profiles, or the repaired conjecture in full. For d=1 the stronger all-order integer result is already known (A12/A95); the new sector is every fixed d>=2 with arbitrarily many rows.

## Theorems

**A (growing-record ratio).** Let a fence orientation have n steps, and write b_r=[t^r](n+1)! Omega(t). Fix theta in (0,1) and C>=0. Assume every contiguous interval of L steps has plus-count a satisfying |a-theta L|<=C. There are explicit constants epsilon,gamma>0 depending only on theta,C such that

    b_(r+1)/b_r >= gamma sqrt(n/r),    1<=r<=epsilon n.

In particular the consecutive coefficient ratio tends uniformly to infinity whenever r=o(n) under a fixed discrepancy bound. This is a growing-degree result, unlike the fixed-r asymptotics in [A37](fence-profile-agent37.md).

**B (unscaled homogeneous width cap).** For every fixed positive integer d, there exists M_d such that every homogeneous ribbon profile a=(d,...,d) with m>=M_d rows satisfies

    N! Omega(t) in M_N(p),   p=dm, N=(d+1)m,

where M_N(p) consists of nonnegative INTEGER sums of N-factor products with shifts in {0,...,p}. This is the original normalization and the repaired cap p=width-1. The proof gives explicit sufficient inequalities for m below, although their numerical threshold is very large. No finite sweep or extrapolation is used.

## 1. Growing-record ratio: uniform conditional concentration

Use the exact greedy record formula of [A37](fence-profile-agent37.md), with the beta-moment bridge in [A95](fence-rank-factorization-agent95.md). For a mask with r total records (including the first vertex), let the r nonrecord segments have lengths L_i, plus/minus counts a_i,b_i, and threshold variables x_i. Their sum of lengths is n-r+1. The probability weight of the mask is

    W = integral_D product_i x_i^a_i (1-x_i)^b_i dx_1...dx_r,

where D is the domain of strict comparisons of adjacent threshold variables according to the signs of the r-1 record steps. Every nonrecord plus requires its independent uniform label below its current threshold, and a nonrecord minus requires it above; the record labels are exactly the x_i and obey the indicated comparisons. This directly gives the formula. Thus sum of W over r-record masks equals b_r/(n+1)!. All such weights are positive.

Write mu=min(theta,1-theta), K=C/[theta(1-theta)], and C1=3(1+K). Put

    S=sum_i L_i(x_i-theta)^2.

Under the normalized density defining ANY fixed mask, E[S]<=C1 r, uniformly over comparison patterns. Indeed let h_i(x)=a_i log x+b_i log(1-x). Then h_i''<=-L_i on (0,1), and |h_i'(theta)|<=K by the discrepancy hypothesis (also when L_i=0). Set x_i'=(x_i+theta)/2. Strong concavity gives

    h_i(x_i')-h_i(x_i) >= (3/8)L_i(x_i-theta)^2-K/2.

For example, the tangent bound at theta gives h_i(theta)-h_i(x_i)>=-K|x_i-theta|+(L_i/2)(x_i-theta)^2; the midpoint strong-concavity term contributes another L_i/8 times the squared deviation. The common affine contraction preserves all comparisons and maps D into D; its Jacobian is 2^(-r). Integrating the midpoint inequality therefore yields

    E[exp(3S/8)] <= exp(r(log 2+K/2)).

By Jensen E[S]<=(8/3)(log 2+K/2)r<=C1 r. This avoids any loss depending on how rare the comparison pattern is.

## 2. Weighted insertion of one record

Take L0=ceil(2C/mu)+1, delta=mu/4, and choose

    epsilon=1/[2(1+L0+8C1/mu^2)],
    c0=mu delta^2/[16(C+1)],
    gamma=c0/[16 sqrt(2+4C1)].

Fix a mask with r<=epsilon n, and a threshold vector in the event S<=2C1 r, which has probability at least 1/2 by Markov. Call segment i good if L_i>=L0 and x_i lies in [mu/2,1-mu/2]. The total length of short segments is at most L0 r. For an outside-interior threshold, |x_i-theta|>=mu/2, so the total length of those segments is at most 4S/mu^2<=8C1 r/mu^2. Consequently the good lengths sum to at least n/2.

In a good segment of length L and threshold x, put T=sqrt(L)|x-theta|. We can insert a record at any nonrecord position whose sign is opposite to the NEXT original record sign (if there is no next record choose plus). Keep x as the left threshold and insert the new right threshold y on the prescribed side of x. This automatically preserves the comparison with the next original threshold, if any; the previous comparison is unchanged. For example, when the next original sign is plus, choose a minus record and y<x, so y<x<x_next. There are at least mu L/2 eligible positions because each sign appears at least mu L-C times.

At a chosen position, write (a2,b2) for the counts of the suffix of this nonrecord segment after the new cut. The ratio of new integrand (integrated in y) to the old one is

    (1/x or 1/(1-x)) integral_(prescribed side of x)
           (y/x)^a2 ((1-y)/(1-x))^b2 dy.

The inverse factor corresponds to the removed nonrecord plus or minus. It is at least 1. Restrict y to the interval of length

    h=delta^2/[(C+1) sqrt(L)(1+T)]

on the prescribed side. It stays in [delta,1-delta]. For the suffix log-density h2 the discrepancy bound gives
|h2'(x)|<=(C+L|x-theta|)/delta^2 and throughout this small interval
|h2''|<=L/delta^2. Taylor's inequality then gives h2(y)-h2(x)>=-2: the linear loss is at most 1 and the quadratic loss at most 1/2. Hence the integral ratio is at least h exp(-2)>h/8. This argument includes an empty suffix.

Weight each inserted cut by the length L of its parent segment. Summing this bound over eligible positions in every good segment gives weighted outgoing contribution, pointwise relative to the old density, at least

    c0 sum_(good i) L_i^(3/2)/(1+T_i).

Hölder's inequality in the form
(sum L_i)^3 <= (sum L_i^(3/2)/(1+T_i))^2 sum (1+T_i)^2
and sum (1+T_i)^2<=2r+2S<=(2+4C1)r show that this is at least

    c0 (n/2)^(3/2)/sqrt((2+4C1)r).

For each new cut the restricted integration is a subset of the full new mask domain (the variables are the old thresholds and y, with unit Jacobian). Therefore, integrating over the good event, the sum of L times the *full* new-mask weights over all eligible insertions is at least the last display times W/2.

Now sum over all r-record masks. A new (r+1)-record mask can be counted only by deleting one of its r noninitial record positions. If its segment lengths are L'_1,...,L'_(r+1), the sum of parent lengths over all such deletions is

    sum_(i=1)^r (L'_i+L'_(i+1)+1) <= 2(n-r)+r <=2n.

Eligible insertions are a subset, so their total weighted sum is at most 2n b_(r+1)/(n+1)!. Comparing bounds and using 2^(7/2)<16 proves Theorem A with the stated gamma. The length weighting is essential: it handles even masks with one huge segment and many short ones without assuming any segment-size distribution.

## 3. Large endpoint reserves for homogeneous profiles

Let G(t)=N! Omega(t)/t, degree D=N-1. Write its endpoint coordinates at cap p as

    G(t)=sum_(j=0)^D f_j t^j(t+p)^(D-j).

The [homogeneous cumulant-cone proof](homogeneous-cumulant-cone-agent73.md) gives a stronger quantitative estimate:

    sum f_j s^j >= f_0 (1+s)^H (1+D s^2)^(m-1),
    H=(d-1)m+1,   f_0=p!(m-1)!/p^D,                 (3)

for m>=2, coefficientwise. Here are all the lower-bound details. Use that proof's diagonal substitution u=z=p s at caps A=B=p. It gives

    p^D sum f_j s^j = N! P_(p,p)(p s,p s),

since the composition identity identifies G with N! A_inf(t,t). Retain only the t^m negative-log coefficient in the reciprocal exponential (all other terms nonnegative). In each cumulant multiplier expansion retain its k=1 term, multiplying this coefficient by M_(i,m). Finally retain the product of the Riccati lower multipliers T_n/(n+b) in the Gauss base, starting with ell_0=az/b, and divide by m and z. All these discards are coefficientwise legitimate by the proved signs. The retained constant is exactly p!(m-1)!: at z-degree one the reciprocal and log agree, the Riccati convolution terms vanish, and all multipliers have only the k=1 contribution. Equivalently substitute the block coefficient at z-degree one directly.

After normalizing by this constant, the retained a factor is 1+(m-1)s >=1+s. The remaining horizontal factors for i<d give

    product_(1<=j<p, d does not divide j) (1+(p/j-1)s).

Pair j and p-j; the two slopes are positive reciprocals, so their product polynomial is >=(1+s)^2. An unpaired midpoint has slope 1. Thus this horizontal product dominates (1+s)^((d-1)m). Each T_n, normalized by n+1 and with k=n+1 in [2,m], becomes exactly

    1+2(m/k-1)s+[1+((d+1)m^2-2m)/k]s^2 >= 1+D s^2.

This identity follows by substituting a=1+(m-1)s, c_x=c_y=1-s, b=d/(d+1), u=z=p s in the displayed T_n of the homogeneous proof. It proves (3), including all endpoint coordinates simultaneously.

Let Kd=d+1+log(2d). By n! >= (n/e)^n and (m-1)/p>=1/(2d),

    f_0 >= exp(-Kd m).

Set J=2 ceil(2 Kd m/log D). For all sufficiently large m, J<=2(m-1). For j>=J take k=min(m-1,floor(j/2)) quadratic factors in (3); then 0<=j-2k<=H. Hence

    f_j >= f_0 D^k >= exp(Kd m), all J<=j<=D.          (4)

No claim is made that every low endpoint has large mass; f_0 is very thin, as required by the exact arithmetic.

## 4. Low ordinary coefficients and exact adaptive integer transport

The orientation +^d - +^d - ... - +^d has bounded discrepancy C=1 at theta=d/(d+1): prefix discrepancies lie in an interval of length <1. Apply Theorem A with these fixed constants. If g_i=[t^i]G=b_(i+1), then as long as J<=epsilon D,

    g_(i+1)/g_i >= gamma sqrt(D/J), 0<=i<J.

As J=O_d(m/log m), this ratio tends uniformly to infinity for fixed d. Put

    c_d=exp(-Kd)/4,  U_d=(d+1)/(d c_d),  R_d=8(U_d+1).

It suffices that p>=8 exp(Kd), J<=epsilon D and gamma sqrt(D/J)>=R_d. These hold eventually.

Match the first J ordinary coefficients using only unscaled allowed words. At stage i let r_i be the remaining coefficient of t^i; we show g_i/2<=r_i<=g_i. Put k=D-i and b=min(p,floor(r_i^(1/k))). Under this induction r_i>=g_0/2=p!(m-1)!/2, so r_i^(1/k)>=p exp(-Kd)/2 and b>=c_d p>=2. Thus k/b<=U_d. Euclidean base-b digits give

    r_i=q b^k+sum_(s=0)^(k-1) d_s b^s,  q>=1, 0<=d_s<b.
    W_i=q(t+b)^k+sum_(s=0)^(k-1) d_s(t+b)^s(t+1)^(k-s).

The integer word sum t^i W_i has precisely the desired coefficient r_i at index i and no lower terms. Its normalized ordinary polynomial satisfies

    W_i/r_i <= exp(U_d t)(1+t)/(1-t) = S_d(t).          (5)

For completeness, distribute the constant masses of its terms as probabilities, and let L=k-s be the deficit in b-shifts (zero for the q term). Since r_i>=b^k, P(L>=l)<=b^(1-l) for l>=1 by summing the radix digits. Thus E[(1+t)^L]<= (1+t)/(1-t/(b-1)) coefficientwise (dominate by a geometric tail; every binomial coefficient in L is increasing). Bound (1+t/b)^(k-L) by (1+t/b)^k<=exp(U_d t), and b>=2 proves (5). This is the adaptive-radix estimate from the A12 quarter-cap method, here used with the new growing-record ratio.

All earlier extracted words cost at ordinary index i at most

    sum_(j<i) g_j [t^(i-j)]S_d(t) <= g_i(S_d(1/R_d)-1)<g_i/2.

Indeed U_d/R_d<=1/8, 1/R_d<=1/8; exp(1/8)<=8/7 and (1+1/8)/(1-1/8)=9/7, giving 72/49<3/2. This proves the induction. All extractions have nonnegative integer multiplicities, no scaling.

Every degree-D allowed word has nonnegative real endpoint coefficients summing to one. If b=p, the q term has endpoint index exactly i and charges no j>=J. Otherwise q<(1+1/b)^k<=exp(U_d). All other digit multiplicities sum to at most (b-1)k<=pD. Thus the loss of ANY high endpoint coordinate through all J stages is at most

    J(exp(U_d)+pD).

By (4) the residual high coefficients are >=exp(Kd m)-J(exp(U_d)+pD). After subtraction the polynomial is divisible by t^J; triangularity of endpoint coordinates means that its lower endpoint coefficients vanish. Factoring t^J preserves the high coordinates at degree D-J. The residual integral polynomial therefore satisfies the exact [A61 signed-carry conductor](signed-carry-conductor-agent61.md) whenever

    exp(Kd m) > J(exp(U_d)+pD)+D(p-1).                 (6)

For clarity that conductor initializes in the integral basis x^(l-b)(x+s)^b (homogenize to degree l), and uses p(x+s)=(p-1)x+(x+ps) to perform signed Euclidean division in descending b. All retained digits are in [0,p-1]; for each endpoint coordinate their total rational charge is at most l(p-1), since a row's binomial endpoint coefficients sum to one. Hence endpoint reserves >=l(p-1) leave nonnegative integer residual endpoint coefficients. This gives an integral word sum with shifts 0,1,p. Here all coordinates satisfy the uniform reserve by (6); no exceptional-boundary assumption is needed.

Reinsert the extracted t^i W_i, multiply by t^J where appropriate, and restore the initial t. The result is a nonnegative INTEGER word sum of degree N at cap p, as claimed.

The explicit sufficient conditions are m>=2, J<=2(m-1), p>=8 exp(Kd), J<=epsilon D, gamma sqrt(D/J)>=R_d, and (6). Every one holds for all sufficiently large m at fixed d. This proves Theorem B. The quantitative threshold from the conservative constants is enormous; this manuscript does not assert an effective small finite cutoff or close all m.

## 5. Reproduction, scope and novelty

[Exact regression](../sims/HomogeneousIntegerTail73.py) reconstructs the ordinary polynomial by an independent rank DP, checks the complete scaled endpoint lower bound (3), verifies the weighted cut-deletion budget on exact small masks, and implements the exact digit transport and signed carry to seek finite homogeneous witnesses. These finite checks support the proof but are not its source; the eventual theorem follows from Sections 1–4. A failure of the finite carry attempt is not a nonmembership certificate.

The unscaled result for fixed d>=2 is a new infinite homogeneous sector within the dossier. Prior A73 long-row criteria require the minimum step to grow with m; A12/A95 close d=1 by a stronger cap. The present theorem leaves an enormous finite interval at each fixed d and does not give a uniform all-d bound. Theorem A applies more generally to any bounded-discrepancy orientation, including nonuniform periodic profiles, and suggests an extension of the integer method if quantitative high endpoint reserves can be proved there. Full repaired conjecture, arbitrary cross-label profiles, and original-solution count are unchanged. Independent review and external novelty assessment are requested.
