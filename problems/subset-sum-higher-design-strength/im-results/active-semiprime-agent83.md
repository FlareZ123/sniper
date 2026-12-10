# Active-layer parity selection: an unbounded high-quotient exclusion

Agent 83, 2026-12-10, Issue #4276. Author-level partial theorem, with exact finite formula checks and kernel-checked scalar inequalities; independent mathematical review and scoped priority review remain pending. No new original-problem count.

## Statement

Let p,q be distinct odd primes, q>=5, G=C_(2pq), a=p, and x in <a>. Let k be even, 4<=k<pq-1. The singleton incidence function of the k-subsets of G\{0,a} of sum x is nonconstant in each of the following additional ranges:

* k>=4q+2, without a prime-size cutoff;
* k>=3q+1 if (p-1)(2p-7)>32q and p>=37;
* consequently all such k when p>3q, or k>=3q+1 when p>=421.

The theorem uses the earlier [spectator-layer exclusion](inside-semiprime-agent83.md) only to remove p<=31, q>=26p and k<p. Its new ingredient is an active-layer parity-selected contrast, not an extension of a finite prime cutoff. Together with the [outside-target theorem](outside-semiprime-agent83.md) and the [middle-size classification](all-odd-mixed-middle-agent87.md), this completes the order-2q deleted-direction case at author level when p>3q (complementation reduces upper sizes; the statement here is only for even k>=4). It does not settle generating directions or the remaining low-quotient band.

## 1. Character expansion and raw error

Use CRT coordinates (c,epsilon,u) in C_p x C_2 x C_q, scaling so a=(0,1,1), and x=(0,delta,T), with 0<=T<q. Every fiber c!=0 is completely allowed. Write e=(-1)^delta, K=k-1, l=k/2-1, s=floor(K/q), d=K mod q, b=d+1, t=floor(l/q)=floor(s/2), h=(q-1)/2. Put N=floor(k/p)<=q-1 and v=1/2 mod q. All binomials outside their natural ranges are zero.

The forced-point generating function, by character orthogonality and z=-Z, is n times the singleton incidence up to the common sign (-1)^K:
 
    [Z^K] sum_chi chi(y-x) (1-Z^ord(chi))^(n/ord(chi))
       / ((1-Z)(1-chi(a)Z)(1-chi(y)Z)), n=2pq.

Replacing each numerator by 1 gives exactly n D(y), where D(y) counts pairs (r,i), 1<=r<=k, 0<=i<=k-r, ry+ia=x. At c!=0 only p|r contributes. At fixed parity the raw difference between any two u is <=N: for each r there is one residue of i modulo 2q, and counts in a fixed integer interval differ by at most one. At fixed u the parity difference is at most ceil(N/2)<=(q-1)/2, because even r give identical equations and each odd r contributes at most one difference.

Orders pq and 2pq have no numerator correction (K<pq); orders 1,2,p,2p do not vary with u. For the parity contrast, order 2 and 2p have no signed coefficient: the factors for 0,a give 1/(1-Z^2), the signed part of chi(y)/(1-chi(y)Z) is even in Z, and K is odd. Order p has no parity dependence. Hence the only corrections affecting the contrasts below are the active orders q and 2q.

Sum over nontrivial qth roots zeta. Define full expressions

    O(u)=[Z^K] sum zeta^(u-T) (1-Z^q)^(2p)
                 / ((1-Z)(1-zeta Z)(1-zeta^u Z));
    E(u)=[W^l] sum zeta^(2u-T)(1-zeta W)(1-W^q)^p
                 / ((1-W)(1-zeta^2 W)(1-zeta^(2u) W));
    H(u)=[W^l] sum zeta^(u-T)(1-zeta)(1-W^q)^p
                 / ((1-W)(1-zeta^2 W)(1-zeta^(2u) W)).

Order 2q contributes e(E(u)+(-1)^epsilon H(u)). Indeed the even part of 1/((1-Z)(1+zeta Z)) is (1-zeta W)/((1-W)(1-zeta^2 W)), the odd part is (1-zeta)Z over that denominator, W=Z^2. The parity-average and signed parts of chi(y)/(1-chi(y)Z) are zeta^(2u)Z/(1-zeta^(2u)W) and zeta^u/(1-zeta^(2u)W). Superscript raw means replace the numerator power by 1, and correction means full minus raw.

Crucially, the half-point v gives exact rational-function cancellations:

    E(0)-E(v)=H(0),       E(1)-E(v)=-H(1).

For the first identity the subtraction from the E(0) numerator after putting it over (1-W)^2(1-zeta^2 W) is (1-zeta W)-zeta(1-W)=1-zeta. For the second, over (1-W)(1-zeta^2 W)^2, it is zeta^2(1-zeta W)-zeta(1-zeta^2 W)=zeta^2-zeta. Both identities hold also for raw. Thus compare 0 to v in parity 1, and 1 to v in parity 0, with fixed c!=0. The full active contrasts are respectively O(0)-O(v)+e H(v) and O(1)-O(v)-e H(v). Under uniformity, their absolute values are at most nN+2qk<=4qk: the active raw contrast is 2q times the difference of two unfiltered (all r) raw active counts by C_2 x C_q orthogonality, since orders 1 and 2 contribute equally to both points. Each r changes such a count by at most one.

At v the three denominator factors in H are distinct: 1,zeta,zeta^2. The polynomial after cancellation of one 1-W^q has degree <=q-3. Thus H(v) is (-1)^t binom(p-1,t) times its coefficient at l mod q, say e0. The absolute value of this coefficient is <=2q: the root sum is q times a difference of adjacent residue counts of 2i+j for i,j>=0,i+j<=e0. On the integer line these counts are floor(min(z,2e0-z)/2)+1 on 0<=z<=2e0 and zero outside; adjacent differences are <=1 in absolute value, supported on an interval of length <=2q, so periodization gives <=2. Consequently uniformity requires

    |O(i)-O(v)|/q <= 2 binom(p-1,t)+4k, i=0,1.       (1)

## 2. Two exact odd-order formulas and the unique weak profile

Write C_s=binom(2p-2,s), C_-=binom(2p-2,s-1). The endpoint formula is

    (O(0)-O(1))/q =
       (-1)^s C_s (b-2T),         T<=b,
       (-1)^(s-1) C_- (q+b-2T),   T>b,

with the exceptional interpretation zero when T=0,b=q. To derive it, the raw difference is q times the adjacent cyclic residue sums of weights (i+1)(K-i+1), 0<=i<=K (the constant trivial-character terms cancel). The weight difference at i is K+1-2i, with the zero weights at i=-1,K+1 included. Summing the arithmetic progression gives (s+1)(b-2T) for T<=b and s(q+b-2T) for T>b. At b=q,T=0 reflection gives zero. Convolution with (1-Z^q)^(2p) gives the displayed formula, by (1-X)^(-2) and X(1-X)^(-2).

For the half contrast, let D_b(v,T) count r,i with 1<=r<=b,0<=i<=b-r,rv+i=T mod q; put A=max(0,b-T)-D_b(v,T). Then

    (O(0)-O(v))/q = (-1)^s [(C_s+C_-) A - C_- (h-T)].       (2)

Indeed the endpoint short polynomial after multiplication by (1-Z^q)^2 is

    f(Z)=q Z^T(1-Z^q)/(1-Z)^2 - (1-Z^q)^2/(1-Z)^3,

of degree at most 2q-3. For the half-point the factors are distinct, so the short polynomial g after one multiplication by (1-Z^q) has degree at most q-3. Its coefficient g_d=q D_b(v,T)-binom(d+2,2). Direct expansion gives f_d-g_d=q A and f_(d+q)+g_d=q(h-T-A); indeed f_d=q max(0,b-T)-binom(d+2,2), and f_(d+q)=q(b+q-T-max(0,b-T))-binom(d+q+2,2)+2 binom(d+2,2). Now use binom(2p-1,s)=C_s+C_-.

For s>=1, C_s>=C_-, since s<=p-1. If 2T!=b mod q, the endpoint difference has absolute value >=q C_-, so at least one of the contrasts to v has size >=q C_-/2. If 2T=b mod q, the condition on r,i becomes r+2i=b (including b=q), since 1<=r+2i<=2b-1. Thus D_b=ceil(b/2). For b even, T=b/2, A=0; for b odd<q, T=(q+b)/2 and A=h-T; for b=q,T=0, A=h=h-T. Equation (2) now gives a contrast of magnitude >=q C_- unless b=q-1,T=h. Hence, outside that single weak profile, (1) implies

    binom(2p-2,s-1) <= 4 binom(p-1,t)+8k.                 (3)

## 3. Large-quotient binomial margin

Use p>=37, q<26p, since the preceding spectator-layer result covers the other primes. For s>=4, Vandermonde gives C_->=binom(p-1,t)binom(p-1,s-1-t)>=(p-1)binom(p-1,t). Here 1<=s-1-t<=p-2. Also C_-/(s+1)>=binom(2p-2,3)/5, since the ratio of successive values is (2p-1-s)(s+1)/(s(s+2))>=1 for 4<=s<=p-2. Therefore

    (C_--4 binom(p-1,t))/(s+1)
        >= (p-5)(2p-3)(2p-4)/15 >208p>=8q.

The strict inequality follows from 4(p-5)>=3p, 2p-3>=71, 2p-4>=70. Since k<=q(s+1), (3) fails. For s=3, t=1, C_- -4 binom(p-1,1)=(p-1)(2p-7); k<=4q, so the stated additional margin also contradicts (3).

## 4. Signed endpoint destroys the weak profile

The weak profile b=q-1,T=h forces s even because k=sq+b is even. Write s=2j, j>=2 in the high-quotient band; the nonmiddle condition gives j<=(p-3)/2. Then l=jq+h-1. Summing roots in H(0) gives

    H(0)=q [W^l] (1-W^q)^(p-1) (W^a0-W^b0)/(1-W)^2,

where a0=T/2, b0=(T-1)/2 are representatives in [0,q-1]. In the short polynomial (W^a0-W^b0)(1-W^q)/(1-W)^2 the coefficients at h-1 and h-1+q both equal z: if q=4a+1 then z=a, and if q=4a+3 then z=-(a+1). This follows by subtracting the two shifted linear coefficient sequences; the polynomial has degree <=2q-3. In particular |z|>=(q-1)/4. Consequently

    H(0)=q z (-1)^j A_j,    H_raw(0)=q z(2j+1),
    A_j=binom(p-2,j)-binom(p-2,j-1).

At fixed c!=0,u=0, the parity contrast is n times the raw difference plus 2e(H(0)-H_raw(0)), with no other signed correction (Section 1). The raw parity bound gives |(-1)^j A_j-(2j+1)|<=2p. But A_2=(p-2)(p-5)/2; for j>=3, A_j=binom(p-2,j)(p-1-2j)/(p-1-j)>=2 binom(p-2,3)/(p-4)=(p-2)(p-3)/3. Both exceed 3p-2 for p>=17. As 2j+1<=p-2 this is impossible. The s=3 band had no weak profile by parity.

This proves the high-quotient exclusions. The earlier theorem covers p<=31 (hence all p<37), q>=26p, and k<p. If p>3q, p>=37, then k>=p forces s>=3 and (p-1)(2p-7)>32q. If p>=421, q<26p, the same inequality follows from 2p-7>=835 and 835(p-1)>832p. These conclusions require no new finite group cutoff.

## Reproducibility and frontier

* [Exact coefficient audit](../sims/active_semiprime83.py): direct integer cyclic root-sum coefficients and signed binomial convolution, independent of the closed forms. PASS 4740 each of endpoint identities, half contrasts, parity cancellation identities (full and raw), and half signed bounds; 52 weak-profile signed endpoint evaluations. Tests are diagnostics, not the proof.
* [Lean 4.36.0-rc2 scalar margin checks](../sims/ActiveSemiprime83.lean): five universal declarations kernel-check, with only propext and Quot.sound. The Fourier, polynomial and binomial reductions remain analytic.
* Remaining inside-target even-size band, after earlier and new results: p>=37, p<=3q, q<26p, p<=k<=4q, with the stricter k<=3q when the third-quotient margin holds, in addition to the earlier spectator restrictions. Generating directions are separate. A natural next target is exact low-quotient active-layer residue equations rather than a larger cutoff.
