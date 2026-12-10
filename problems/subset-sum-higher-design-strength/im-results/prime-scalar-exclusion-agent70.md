# Complete exclusion of the fifth-root quadratic scalar resonance

A70, #4276, 2026-12-10. New all-group exclusion at author-proof level, independent review and external priority pending. No new original-problem count.

**Theorem.** For any finite abelian odd group G of mixed-prime order n with least prime 5, after deleting two points and fixing any sum, every reduced 2<=k<=(n-3)/2 has nonconstant singleton incidences unless possibly dim(G/5G)=1, midpoint direction a is not in 5G, k=-1 mod5 and midpoint target x in 5G.

This removes the entire second (quadratic scalar) exceptional regime of [the order-five theorem](orderfive-singletons-agent70.md), including the last spectator-prime case. The only possible fifth-root resonance is the primitive centered one. The cited previous theorem, its small-size dependencies, and the A67 semiprime singleton exclusion are used. The composite spectator-factor case is proved here for arbitrary rank, exponent, direction, and target.

## 1. Independent elementary all-prime primitive coefficient lemma

The following short proof of the required prime triangle rigidity is independent of the more specialized semiprime coefficient arguments (including A67's complementary triangle lemma). Let p>=7 be prime, 0<=r,t<p, z>=1 real. For e in F_p set

P_e=#{1<=i<=r : (t-i e mod p)<=r-i},
W_e=#{r<i<p : (t-i e mod p)<=p+r-i}.

Then z P-W is constant as a p-vector if and only if r=p-1 and t=(p-1)/2.

To see this put F_e=P_e+W_e. For e not 0,1, the three residue sums in
1_(a<=b)=1+(b-a-(b-a mod p))/p
(with a=(t-ie mod p), b=(r-i mod p), i=1..p-1) give F_e=(p-1)/2+1_(t>r). At e=0,1 the exact values are:
if t<=r: P0=r-t, P1=t, F0=p-t-1, F1=p-r+t-1;
if t>r: P0=P1=0, F0=p-t, F1=t-r.
Also sum P=r(r+1)/2 and sum F=p(p+1)/2-r-1.

Write V=(z+1)P-F. Equality V0=V1 forces 2t=r in the first case, or 2t=p+r in the second. Equality with the mean gives, after multiplying by 2,
(p-r-1)(-p+r z+r+2)=0 in the first case, or
-(r+1)(-p+r z+r+2)=0 in the second.
If r=p-1, necessarily t=(p-1)/2, and P=F is constant. Otherwise we must have 1<=r and r(z+1)=p-2, so 2r<=p-2. Since F is constant on all interior e (e!=0,1), P must be too.

If r is even, t=r/2, and the required interior mean is r(r-1)/(2(p-2)). At e=2, no wrap occurs since 2r<p, so P2=floor(r/4). If r=0 mod4 this exceeds the mean, and if r=2 it is zero while the mean is positive. For r=2 mod4, r>=6, equality implies (p-2)(r-2)=2r(r-1), or (p-2-(2r+2))(r-2)=4. Thus r=6,p=17. But in that single case P2=1 and P7=0 (literal six-point check).

If r is odd, write p=2r+d where d is odd >=3. Then t=(p+r)/2>r and the interior mean is r(r+1)/(2(p-2)). At e=2 the condition 2i+j=t with i+j<=r gives P2=max(0,floor((r-d)/4)+1). If it is zero it cannot equal the mean. Otherwise write it as (r-d+4-epsilon)/4, epsilon=0 or 2. Equality would require
0=(2r+d-2)(r-d+4-epsilon)-2r(r+1)
 =r(4-d-2epsilon)-(d-2)(d-4)-epsilon(d-2).
For d>=5 this is strictly negative. For d=3 it is r+1 or -3r-1, never zero. This proves the lemma with no prime cutoff.

## 2. Scalar cancellation at two primes is impossible

By the [Pell refinement](five-pell-resonance-agent70.md), if a fifth scalar cancellation exists then G=C5 x H, n=5h, h coprime to 30, and b,t lie in H. In particular every prime p|h is >=19. The fifth scalar equation at k=5s+r5, r5=1 or 2, takes a useful form on setting u=k+1:
 n^2-18nu+21n+20u^2-30=0 (r5=1),
 3n^2-22nu+21n+20u^2-30=0 (r5=2).
Consequently h divides 2u^2-3, and since u=2 or 3 mod5, n divides 2u^2-3. For any p|h, put a0=u mod p in {1,...,p-1}, b0=p-a0. It is nonzero by that congruence.

Let p be the least prime divisor of h and suppose h composite, so h>=p^2 and m=n/p>=5p. Write k=p l+r, a0=r+1, 0<=r<=p-2. For l>=1, the order-p scalar leading moment in the case eta(b)=eta(t)=1, from the squared alternating p-term polynomial as in the order-five proof, divided by B=binom(m-3,l-1), is
 (m-2)[a0(a0-1)/(2l)+b0(b0-1)/(2(m-1-l))]-p(p-1).
If it vanished then multiplying denominators yields the exact polynomial equation F=0, where

F=(n-2p)[a0(a0-1)(n-u-b0)+b0(b0-1)(u-a0)]
       -2p(p-1)(u-a0)(n-u-b0).

Write a=a0 for brevity. Direct expansion (kernel-checked) gives
 F=n L+2p[a^2-ap+(p-1)u^2],
 L=(a^2-a)n+2a(u-a)+p[-a^2+ap-2au+2a-pu+u].
Since p|n and p|u-a, p|L. Thus F=0 implies n|2[a^2-ap+(p-1)u^2]. Use n|2u^2-3 to conclude
 n|D, D=2a^2-2ap+3p-3=3(p-1)-2a(p-a).
But D=p-1 if a=1 or p-1, and D<=5-p<0 otherwise (a(p-a)>=2(p-2)). Also |D|<p^2<=h<n. Contradiction. This rules out *all* foreign-prime scalar cancellations in the composite case, not just for squarefree H. The key is the extra p factor in L, so the divisor is n rather than rad(n) or n/p.

## 3. Other order-p phases and uniform dominance

Take any order-p character eta (exists). With the signed character-moment formula of the order-five paper, put A=binom(m-3,l), B=binom(m-3,l-1), D0=binom(m-3,l-2). The leading terms have Q=p. If beta=eta(b)=1 and tau=eta(t)=1, section 2 proves the scalar nonzero. Its magnitude is at least B/[l(m-1-l)]>B/m^2, since the ratio is rational with denominator dividing l(m-1-l).

If beta=1,tau!=1, each unit i gives a distinct nonzero exponent of tau; coefficient at zero is zero. Since r<=p-2, the term i=r+1 has absolute coefficient p B (the middle coefficient of the squared alternating p-term polynomial). Thus a conjugate has magnitude >=p B/sqrt(p-1)>B/m^2 by Parseval on the p roots.

If beta!=1, write tau=beta^T. Distinct-phase cancellation gives leading vector A' P-B' W, A'=binom(m-2,l), B'=binom(m-2,l-1), with P,W from section 1 at r,T. (The extra complete row j=0..p-1 is a constant vector and vanishes on a nontrivial root.) Ratio z=A'/B'=(m-1-l)/l>=1. Since r<=p-2, the lemma makes the vector nonconstant. All differences are integer multiples of B'/l, so a nonzero difference has magnitude >=B'/l. For any real vector v on p coefficients,
sum_(j=1..p-1)|sum_e v_e zeta_p^(je)|^2=sum_(e<f)(v_e-v_f)^2.
Hence a conjugate leading signal >=B'/(l sqrt(p-1))>B/m^2, using p<=m/5, l<=m/2. All conjugates have identical uniform error/comparator bounds.

For higher supporting orders Q>p we have Q>=5p (least prime 5); the maximal group exponent E>=5p too. Let U=binom(floor(m/5),floor(l/5)). The exact general coefficient bound C_Q(D) from the order-three review is <=(D+1)U for Q>=5p by increasing-half binomial monotonicity (quotient-1 direct convention included). Since each character supports at most one i in its order range, J<=(n-1)k U and 2K<=k(k+1)U. Hence J+2K<n^2 U, as in the preceding moment arguments.

If m>=300, then h=pm/5>=1140. The order-five scalar equation is (h-2)[P5/s+R5/(h-1-s)]=20, P5,R5=(1,3) or (3,1). The positive reduced ratio s/(h-1) is >1/20: the function P5/t+R5/(1-t) decreases up to 1/20, and at that point is greater than 20*99/98, which exceeds 20(h-1)/(h-2) for h>=100. These rational inequalities are checked in prime_scalar70.py. Thus k/n>49/1000 and l=floor(k/p)>=14. Set R=m-3-floor(m/5), T=l-1-floor(l/5); by reduction, T and R-T are both >=10 and R-9>=m/2. Vandermonde gives
 B/U>=binom(R,T)>=(m/2)^10/10! > m^6/25 >= m^2 n^2,
the strict middle inequality follows from 25*300^4>2^10*10!. Therefore the leading signal exceeds J+2K, contradicting uniformity.

If m<300, p<=m/5 and h=pm/5<3600. The exact discriminant root scan over all 959 odd h coprime to 15 in 7<=h<3600 yields only (h,s,r5)=(19,1,1), not composite. There is no remaining composite parameter.

If h is prime, G is cyclic of order 5h, and the previously established [A67 all-direction sparse singleton theorem](semiprime-primitive-singleton-agent67.md), or the combined semiprime singleton classification in the dossier README, applies. Indeed the scalar sizes have k<h: for h>=100, convexity on [17/100,1/2] shows s/(h-1)<17/100 (both endpoint values of P5/t+R5/(1-t) are <20), hence k<.85(h-1)+2<h; the exact small scan handles h<100. This semiprime dependency is explicitly author-level in the dossier. No new semiprime result claimed.

Thus the entire quadratic scalar branch is impossible. The theorem follows from the prior fifth-root classification.

## 4. Evidence and remaining scope

prime_scalar70.py verifies the small discriminant remainder and rational bounds. PrimeScalar70.lean kernel-checks 15 supporting algebra/inequality declarations, including the p=17 terminal geometry (axiom-free), all others standard axioms only. No sorry or native_decide. The group-theoretic Fourier argument and the universal prime triangle proof are written above, not fully formalized. This strengthens the fifth-root singleton obstruction, without claiming external priority or independent review. The only unresolved regime for mixed groups of least prime 5 is the rank-one primitive centered resonance; the [digit lift](five-digit-lift-agent70.md) handles its successive size and target digits whenever floor(k/q)>=2.
