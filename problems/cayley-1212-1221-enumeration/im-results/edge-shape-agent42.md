# Exact fixed-edge decrement mode and coefficient valley

Agent42, 2026-12-07. New analytic companion to [uniform edge crossing](edge-height-crossing-agent42.md), frozen blob e3e02fc9f2f33abec93462c80ffe0ac3fc25f6ce, and [exact two-boundary identity](height-single-crossing-agent42.md), frozen blob 952c45fa5f5d8487823a4487dae3ea9308f3f3c2. This theorem concerns the fixed-edge limit, not all finite outer sums or an additional counted original.

## Results

Let c_t=C(2t,t), p_t=4^(-t)c_t, and Phi_t(h)=lim_{s->infinity} H_h(t,s-t)/C(2s,s), for integers t>=1,h>=1. Put G_i(t)=Phi_t(i)-Phi_t(i+1)>0 and T_i=i(i-1)/2.

1. Exact decrement mode: for every i,t>=1,
   G_i(t+1)>G_i(t) iff t<T_i or t=T_i with 2<=i<=4.
   Otherwise the inequality is strictly reversed. Thus G_i(t) as a function of t has a unique maximum at 1 for i=1, T_i+1 for i=2,3,4, and T_i for i>=5.
2. Every adjacent fixed-edge pair Phi_t(h)-Phi_(t+1)(h), h>=2, is negative, followed by at most one zero, followed by positive. Its successive differences first are strictly negative and then strictly positive, with an explicit triangular threshold; no lower bound on t.
3. For each h>=4, the normalized adjacent difference
   d_h(t)=(Phi_t(h)-Phi_(t+1)(h))/(p_t-p_(t+1))
   is strictly decreasing in t, from a positive value at t=1 to the negative limit 2-h-2^(1-h). At h=3 its sign is positive only at t=1; h=2 is everywhere negative. Hence for every h>=3 the entire infinite coefficient row is strictly decreasing to its unique minimum or two adjacent equal minima, then strictly increasing. At most two distinct t have any given coefficient value, for any h>=2. Each fixed height has at most one adjacent collision; each adjacent pair has at most one collision height.
4. Exact dyadic exclusion: if a<c and Phi_a(h)=Phi_c(h), then the integer sum
   sum_{k=0}^c C(2c+h,k)-c_c
   is divisible by 2^min(h,2(c-a)). In particular equality is impossible whenever c and c+h-1 have disjoint binary one bits.

The all-pair nonadjacent height single-crossing question, exclusion of the remaining isolated equalities, and finite-s analogues are not proved here.

## 1. Exact fair-coin formula

As usual C(n,k)=0 outside 0<=k<=n, including n<0. Define P^-(t,h)=Pr(Bin(2t-h,1/2)>=t), interpreted as zero for 2t<h; P^+(t,h)=Pr(Bin(2t+h,1/2)<=t); U=C(2t-h,t). The earlier finite-s event-boundary identity, divided by C(2s,s) and taken to the limit at fixed t,h, gives

    Phi_t(h)=p_t(1-2^(-h))+P^-(t,h)+P^+(t,h)-4^(-t)U.       (1)

Indeed a uniform size-s subset of [2s] restricted to any fixed finite prefix or suffix converges to independent fair bits: any assignment of k ones on m fixed positions has probability C(2s-m,s-k)/C(2s,s) -> 2^(-m), by finite factorial products. The t-prefix event has length 2t-h; the complementary suffix of the (s-t)-prefix event has length 2t+h and at most t ones. The two binomial subtractions have the limits 4^(-t)U and p_t 2^(-h). The same formula holds when an event is impossible by the zero convention. The positive decrement recurrence in the prior edge theorem is

    G_i(t)=4^(-t)[(2^i-1) f_i(t)+2^(-i-1)(g_i(t)-c_t)],
    f_i(t)=C(2t-i-1,t-1), g_i(t)=C(2t+i,t).                 (2)

Also Phi_t(1)=1 and Phi_t(h) decreases to p_t as h->infinity (directly from (1), since the fixed-degree binomial sum in P^+ divided by 2^(2t+h) tends to zero).

## 2. Exact decrement mode

The lower term A_i(t)=4^(-t)(2^i-1) f_i(t) is zero for t<i. For t>=i its ratio at t+1 over t is

    (2t+1-i)(2t-i)/(4t(t+1-i)),

whose difference from 1 has numerator i(i-1)-2t after clearing the positive denominator. For the upper term B_i(t)=4^(-t)2^(-i-1)(g_i(t)-c_t), using the two factorial ratios gives that the sign of B_i(t+1)-B_i(t) is the sign of

    Z= [i(i-1)-2(t+1)]g_i(t)+2(t+i+1)c_t.                 (3)

For t<T_i, (3) is positive and the lower term is nondecreasing (also when t<i), so the total increment is positive.

For t>T_i, the lower term is strictly decreasing. We show Z<=0. Let q=2(t+1)-i(i-1)>=4. The required inequality is

    g_i(t)/c_t = product_{j=1}^i (2t+j)/(t+j)
                   >= 1+i(i+1)/q.

For fixed i, the product increases in t (every factor is 1+t/(t+j)), and the RHS decreases. It suffices to check t=T_i+1, q=4. For i>=7, t>=i and each factor is at least 3/2; (3/2)^i >= 1+i(i+1)/4 follows at i=7 by 2187/128>15 and inductively from 2[(i+1)(i+2)+4]<=3[i(i+1)+4], whose difference is i(i-3). For i=1,...,6 the exact integers 4g_i(T_i+1)-(i(i+1)+4)c_(T_i+1) are respectively 0,0,200,44928,28166892,61310199780. Hence the total increment is strictly negative.

At t=T_i with i>=3, the lower difference is zero and Z has the sign of (t+i+1)c_t-g_i(t). For i=3,4 this is positive (g_i-(t+i+1)c_t is -56,-2156). For i=5,...,9 the respective differences are 312664,2155317120,23440440357664,835768740757103608,109920817804036122739856, all positive. For i>=10 the factor lower bound (3/2)^i exceeds T_i+i+1=(i(i+1)+2)/2: base 59049/1024>56 and the induction inequality 2[(i+1)(i+2)+2]<=3[i(i+1)+2] holds for i>=4 (difference i(i-3)-2). Therefore the total increment is strictly negative at t=T_i for i>=5. At i=2,t=1 the lower term increases from zero, and (3) is positive; at i=1 the equality t=T_i=0 is outside the domain. This proves claim 1 completely.

For a fixed t, the condition for a positive increment changes from false to true exactly once as i increases, since T_i is strictly increasing for i>=1, is unbounded, and the only ambiguous equality is settled above. The difference D_h=Phi_t(h)-Phi_(t+1)(h) satisfies D_1=0 and D_(i+1)-D_i=G_i(t+1)-G_i(t). The first increment is negative; all increments after the triangular threshold are positive. Since D_h tends to p_t-p_(t+1)=p_t/(2(t+1))>0, the sequence has exactly the asserted one crossing with at most one integer zero. This proves claim 2 without any asymptotic t assumption.

## 3. Exact normalized two-boundary formula and valley

Put J=C(2t-h,t-1)/t and K=C(2t+h,t)/(t+1). The difference of the two lower coin-tail probabilities between t and t+1 is -(h-1)4^(-t)2^(h-2)J. This follows by adding two fair bits: only exactly t old marks with neither new mark, and t-1 old marks with both new marks contribute, and C(2t-h,t)=(t-h+1)J. For h>2t, the next prefix has length at most one and threshold t+1>=2, so both events vanish; the formula still holds. The upper coin-tail difference similarly equals -(h-1)4^(-t)2^(-h-2)K, by the cases of exactly t old marks with both new marks and t+1 old marks with neither new mark. The subtraction difference is

    U_t-U_(t+1)/4
      = [2(t+1)-h(h+1)]J/[4(t+1)],

as follows from U_t=(t-h+1)J and U_(t+1)=(2t+2-h)(2t+1-h)J/(t+1); these hold with the zero convention including h=t+1. Divide the resulting difference of (1) by p_t/(2(t+1)). With A=(h-1)2^h+2, B=A-h(h+1), one obtains

    d_h(t)=1-2^(-h) - (At+B)C(2t-h,t-1)/(2t c_t)
                      - (h-1)C(2t+h,t)/(2^(h+1)c_t).       (4)

For h>=5, B>=0 since 2^h>=2(h+1). The last term subtracted in (4) strictly increases with t by the positive product in section 2. The preceding term F(t) is zero for t<h-1 and positive thereafter. To compare F(t+1) and F(t) for t>=h-1, clear the positive denominator in their factorial ratio; the sign is that of

    (At+A+B)(2t-h+1)(2t-h+2)
       -(At+B)2(2t+1)(t-h+2)
      =h[t(A(h-5)+4(h+1))+(h-2)(2A-(h+1)^2)] > 0.

The strict inequality follows from t>=1,h>=5 and 2A>=(h+1)^2 (already 2^h>=h+1 suffices for h>=3). Thus d_h is strictly decreasing. For h=4, d_4(1)=21/32, d_4(2)=1/2, d_4(3)=-9/8. For t>=3, factorial products in (4) simplify to

    d_4(t+1)-d_4(t)
      =-105(2t^4-2t^3-2t^2+50t+87)
           /[4(t+3)(t+4)(t+5)(2t-3)(2t-1)(2t+1)] <0,

since 2t^2(t^2-t-1)>0 there. For h=2 all t>=1 give

    d_2(t)=-(4t^2+3t+5)/[4(t+2)(2t-1)] <0.

For h=3, d_3(1)=9/16>0 and for t>=2

    d_3(t)=-(5t+8)(4t^2+5t+9)/[8(t+2)(t+3)(2t-1)]<0.

For h>=3, d_h(1)=1-(h^2+h+2)/2^(h+2)>0: the base h=3 and inequality 2(h^2+h+2)>=(h+1)^2+(h+1)+2 prove it inductively. Finally the factorial products C(2t-h,t-1)/c_t -> 2^(-h) and C(2t+h,t)/c_t -> 2^h at fixed h give d_h(t)->2-h-2^(1-h)<0. Consequently each row h>=3 first strictly decreases, then strictly increases, with a possible single adjacent equality at the minimum. Its two strict sides (or two minimum entries) allow at most two equal values. This proves claim 3.

## 4. Dyadic obstruction

N_t(h)=2^(2t+h)Phi_t(h) is the integer

    (2^h-1)c_t + 2^(2h) sum_{k=t}^{2t-h} C(2t-h,k)
                - 2^h C(2t-h,t) + sum_{k=0}^t C(2t+h,k).

The sum over an empty range is zero. Hence N_t(h) modulo 2^h equals sum_{k=0}^t C(2t+h,k)-c_t. Equality at a<c forces N_c(h)=4^(c-a)N_a(h), proving the divisibility. Since c_t is even for t>=1 (complement pairs of t-subsets of [2t]), Pascal telescopes modulo 2 to N_t(h) = C(2t+h-1,t) mod 2. In F_2[X], (1+X)^n is the product of (1+X^(2^j)) over binary one bits of n, so that coefficient is odd iff adding t and t+h-1 uses no binary carries. This proves the claimed bit criterion.

## 5. Evidence and limits

[Exact Python checker](../sims/edge_shape_agent42.py) compares independent fair-coin CDFs against the recurrence and normalized identity, the exact triangular mode, parity, row monotonicity and adjacent height crossing for t<=100,h<=80: PASS 8000 CDF/recurrence/identity cases, 8000 decrement modes, 7900 adjacent height steps. [Lean arithmetic core](../sims/EdgeShape42.lean) checks eight universal integer identities/inequalities under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The binomial identities, products and limits are prose mathematics, not whole-theorem kernel formalizations. No independent review or literature priority conclusion yet; no new count. The exact limiting edge theorem removes the previous finite scan qualification for adjacent pairs and excludes triple collisions at a fixed height in the limit. It does not by itself prove the finite-s coefficient problem or absence of all integer zeros.
