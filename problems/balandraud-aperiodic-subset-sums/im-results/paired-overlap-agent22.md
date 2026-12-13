# Paired endpoint quotient overlap under small-prime outside counts 2,3,4

Agent 22, #4845, 2026-12-13. Author-level replacement of the critical quotient-overlap gate in the A94/A6 odd-order route. This is a new local theorem under the existing saturation and signed projection interfaces, not an unrestricted original solution or an independent ACCEPT of the historical complete chain.

## 1. Statement

Let S be a lexicographic minimum odd-order counterexample, M>=57, k=floor(sqrt(M)), m=|S| in {2k-1,2k}, and s=k-1. Let W1,W2 be a partition of S into antisymmetric halves, each of size at least s. Assume the established saturation/density, signed structural caps and dedup interfaces. Assume each s-element descendant of either half generates G and has at least 2,3,4 terms outside every subgroup of index 3,5,7 respectively. Then for every proper nonzero H0,

    |pi_H0 Sigma(W1)| + |pi_H0 Sigma(W2)| >= M/|H0| + 2.

Thus each quotient sum has at least two representations. This suffices for the existing Kemperman critical-pair repair. The new requirements are weaker than individual fullness at indices five and seven. We prove the overlap conditional on the splitting properties; existence of an appropriate simultaneous split remains separate.

Use F(v)=1+floor((v+1)^2/4), T(v)=v(v+1)/2. Here s>=6, (s+1)^2<=M<(s+2)^2, and m is 2s+1 or 2s+2.

## 2. Individual lifted overlap, apart from one exception

If a half projects fully modulo H0, the other projection has at least two points by generation. Otherwise lift its actual period to P of order h, index q=M/h. Its projected support modulo P is aperiodic and proper. Every subcollection projected to G/P still has aperiodic support. Choose an s-term descendant W; write a=|W intersect P|, x=s-a, z=|pi_P Sigma(W)|. Then x>=1, 2a+1<=h, F(a)<h, qF(a)<=F(m)-1<=(s+2)^2. For prime h, T(a)+1<h also holds by the prime triangle bound. Each nonzero projected term adds at least one, so z>=x+1. If q is 3,5,7 the outside-count hypothesis gives z>=(q+3)/2 (or full), immediately.

Suppose q>=9. We show 2z>=q+2 except for the sole possible profile (s,h,a,q)=(6,7,2,9), where z>=5. In all cases 2z>=q+1.

For h=3, a=0 or1. If a=0, E3<=1 permits balancing opposite cosets so all s projected nonzero terms are distinct; z>=F(s), and 2F(s)>(s+2)^2/3+2 for s>=6. If a=1, E3=0 with occupied origin makes the projected (s-1)-term set B antisymmetric and distinct. The [faithful](faithful-parent-strong-agent22.md) and [nonfaithful](nonfaithful-strong-agent22.md) parent theorems apply: U=M/3>=19 and 3U=M>=(s+1)^2. Thus 2z>=T(s)+1. For s>=7, 3(T(s)+1)>=(s+2)^2+6 suffices. For s=6, possible odd M divisible by3 in [57,63] are 57 and63. M57 gives q19 and T(6)+1=22>=21.

For M63, U21, B has five elements. B is faithful: a failure of faithfulness would give a proper subgroup of order n with j occupied opposite coset pairs and jn<5. Necessarily n=3,j=1; with at most one antisymmetric origin element and three terms outside this gives |B|<=4, impossible. Suppose y=|Sigma(B)|<=11; by induction y>=F(5)=10. A deletion with support size F(4)=7 has boundary at most 2 along each of the eight remaining signed directions and at most y-7<=4 in the deleted opposite pair. The deficiency sum over zero and the ten first-shell directions is at least 7+8*5+2*3=53>7^2, impossible. Every deletion therefore has at least eight points. The parent boundary along all ten signed generators is at most three. Its smaller support size is b=min(y,21-y)=10. Faithfulness makes the second word ball full, and the deficiency sum over zero, ten first-shell and ten second-shell directions is at least 10+10*7+10*4=120>100. This contradiction proves z>=12, paying q21.

## 3. Large origin and large lifted subgroup

For h>=5 and a>=x>=8, h>F(a)>=(a+1)^2/4 gives 2hx>4(a+1)^2>=(s+2)^2, hence 2z>=q+2 by z>=x+1.

For a>=x<=7 the saturation inequality qF(a)<=(s+2)^2 and q>=9 imply 3(a+1)<=2(a+x+2), or a<=2x+1. Thus s<=3x+1<=22 and h<=(s+2)^2/9<=64 (strict upper bound from M). These are small bounded cases handled below.

For a<x and h>=2s, x>=(s+1)/2 and 2hx>=2s(s+1)>(s+2)^2 for s>=6. Again z>=x+1 pays. Only the domain a<x,h<2s remains, apart from the bounded large-origin cases.

## 4. Analytic tail for h>=81

Use the signed-layer and directional dedup estimates in A50 [near-half gates](near-half-gates-agent50.md) section 2 and A6 [universal cutoff](universal-odd-cutoff-agent6.md) section 4. For prime h use b=ceil(floor(sqrt(4h-5))/2), adaptive b=1 if h5,a2, e=0. For h divisible by3 use b=(h/3+1)/2,e=0. For composite least prime l>=5 use b=(h/l+1)/2,e=l-2 when m>=8(l-1); in the present domain x>=(s+1)/2>h/4 and x>=l-2, so e need not be truncated. Dedup is available for h>=81: m>=2s+1>h and h>=8(l-1) (l=5 direct; l>=7 by h>=l^2).

Set g=a+e and u=s-g. The layer estimate z>=1+u^2/(4b)+u/2+e shows that 2h(z-1)>=(s+2)^2 follows from the nonnegative deficit

    (h/(2b)-1)u^2 + (h-2g-4)u + 2he-(g+2)^2.       (1)

Write t=sqrt(h)>=9. In the prime or divisible-by-three case h/b>=5, g=a<2t<=2h/9 and u>=5h/18. The linear coefficient is positive; the constant is greater than -5h since (2t+2)^2<=5h for t>=9. With quadratic coefficient at least 3/2, u>=22, and u^2>=22u>=110h/18, (1) is positive.

For the other composite case, h/b>=3l/2>=15/2. As F(a)<h, a<2t-1, so g<3t-3<=h/3-3, u>=h/6 and the linear coefficient is positive. Since e>=3 and g+2<3t, the constant is greater than -3h. The quadratic coefficient is at least 11/4; u>=13 and u^2>=13u>=13h/6 suffice. This proves overlap throughout h>=81 with no cardinality/index census.

## 5. Small subgroup orders, unbounded polynomial tails

For odd 5<=h<=79, enumerate a subject to 2a+1<=h,F(a)<h and the prime triangular cap. For a<x,h<2s use the same modes as above beginning at s0=max(6,(h+1)/2,2a+1), also requiring s>=4(l-1)+1 in the composite dedup mode. Multiplying (1) by 2b gives the quadratic p(s)=A*s^2+B*s+D with

    A=h-2b,
    B=2bh-2hg-8b,
    D=hg^2-2bhg+4bhe-8b.

For each profile choose the first start>=s0 and <=40 with A>=0, derivative>=0, value>=0. Then p(s)>=0 for every s>=start by expanding in s-start. This leaves s<max(start,23), where the preceding analytic exclusions apply and only the following index interval need be checked:
    qlo = smallest odd >= max(9,ceil((s+1)^2/h)),
    qhi = largest odd <= min(floor(((s+2)^2-1)/h),floor((F(2s+2)-1)/F(a))).
If nonempty, use the exact signed Z(s,h,a,2s+1) from the prior layer interfaces, including all available prime caps and directional dedup modes; it is a lower bound for either m. Test z>=qhi or 2z>=qhi+2.

The [Lean certificate](../sims/PairedOverlap22.lean) checks precisely these domains. Independent local exact Python count: 385 profiles, 35 feasible pre-tail rows, max tail start 40. Only the following six profiles fail the sufficient individual-overlap test (q listed is the upper endpoint):
    (s,h,a,qhi,z)=(6,7,2,9,5),(8,9,4,11,5),(9,9,4,13,7),
                  (10,15,6,9,5),(11,15,6,11,6),(12,15,6,13,7).

The h9 rows have s=8 or9, M<=99 or117 respectively. The E3 rank inequality (m^2-M)|G[3]|<=M(m-1) gives |G[3]|<9 because 9m^2>M(m+8) for both possible m at each s. Therefore P of order9 is cyclic. Its four antisymmetric origin terms represent all four opposite pairs; their subset sums fill C9 (check positive 1,2,3,4, since changing signs translates support). This contradicts hereditary aperiodicity. For h15 the group P is cyclic and six antisymmetric origin terms represent six of seven opposite pairs; the positive representatives 1,...,7 except one have full support modulo15 in every case. The latter tiny check is also kernel-decided. These arguments remove all q in the indicated intervals, not merely qhi.

Only s6,h7,a2,q9 remains. Here M63 and z>=5=(q+1)/2. Any full half of size at least seven has at most two terms in its order-seven origin by T(a)+1<7, so its projected support has at least six points by aperiodic growth.

## 6. Paired conclusion

For each nonfull half lift P_i, order h_i, q_i=M/h_i. Its projection modulo H0 has at least (h_i/|H0|)(q_i+1)/2 points, with the stronger (q_i+3)/2 in the factor except at M63, h_i7. If either multiplier h_i/|H0|>=3, their sum is at least M/|H0|+2. Otherwise both multipliers are one, and if at least one individual bound is strict the same conclusion follows. If both are exceptional, P1=P2=H0 of order7, M63,k7, m13 or14. At least one full half has at least seven terms and hence at least six projected positions. Their sum is >=5+6=11=q+2. This covers all cases.

## 7. Verification and limits

Seven strict Lean declarations, checked locally on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. The finite profile, cyclic origin and rank residual checks are axiom-free; the other four declarations use only standard axioms. The group-theoretic interfaces and analytic reductions are written proofs, not fully formalized. This removes the old order-wide paired-overlap census and the need for fullness at indices five/seven for this gate. Signed-envelope and simultaneous-split requirements remain to be established, as do the upstream structural and tiny-order bases and independent review. No original-problem-count change.
