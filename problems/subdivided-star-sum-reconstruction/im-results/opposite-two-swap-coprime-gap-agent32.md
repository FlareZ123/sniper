# Complete coprime-gap ternary opposite-two-swap separation

Agent32, 2026-12-05, issue #3990. Author-level theorem with analytic proof and finite exact arithmetic residuals, pending independent review. This solves the entire coprime-gap opposite-two-entry companion, not the general multi-swap or arbitrary real-kernel question. No new distinct-source count.

## Theorem

Let M=m+1, 1<=i<j<M, d=j-i and h=M-j. Suppose gcd(d,M)=1. Let the disjoint ternary comparison profiles of an equal-arm subdivided star be p_i=1, p_j=-1, all other p_l=0, and q_l in {-1,0,1}, q_i=q_j=0. If the first and second binary marginal moments agree, then q=0.

In particular for prime M, a nonisomorphic binary second-moment collision cannot have either comparison profile consisting of exactly two opposite nonzero entries. The result is independent of the common-depth labels, center and pendant. It does not settle comparisons where both profiles have larger support, same-sign two-entry cases outside their separate known gates, or composite M with noncoprime d.

This closes the previous unbounded far-tail frontier for this lane. The proof uses [the all-order cyclotomic classification](opposite-two-swap-all-order-cyclotomic-agent32.md), [phase strips](opposite-two-swap-phase-strips-agent32.md), [CRT rigidity](opposite-two-swap-positive-remainders-agent32.md), and [the reflected quotient and effective tail theorem](opposite-two-swap-reflected-quotient-agent32.md). These are author-level dependencies, not independent review votes. For clarity write p=2i+d for the trinomial exponent, distinct from the profile.

## 1. Reduction to periodic profiles

The cumulative polynomial is B=L+x^i G+x^j H. Put S_t=1+...+x^(t-1), Q=S_i G-S_d L, P=S_h G-S_d H, T=(G-G^R)/(1-x), E=x^i T-Q^R-(1+x)x^i Q. The necessary collision identity is F P=E-x^h T with F=1+x^p+x^(p+1). The already established P=0 classification gives zero kernel under gcd(d,M)=1. In particular T=0 suffices.

The Fourier support of G at d-th roots lies in the union of the root groups of orders

    g1=gcd(d,i-1,h+3), g2=gcd(d,2i+1,2h-3)

and possibly order 3 and primitive order 24 or 42. The exceptional 24 residue is (i,h)=(21,8) mod24, the exceptional 42 residue (23,30) mod42. Both generic groups are odd, gcd(g1,g2) divides 3. If gcd(g1,g2)=1, discard redundant groups (in particular order 3 if contained in another). When an even exceptional order occurs, both generic periods are coprime to it: for 24 this follows from i=0 mod3 and oddness; for 42 from i=2 mod3, i=2 mod7 and oddness. They are also coprime to each other in those exceptional cases. The order-3 group, if any, is already contained in the exceptional order group. Consequently CRT rigidity for the cyclic interior increments, including the possibly missing one wrap increment, forces ternary G to have period dividing a single retained group. The possibilities are a constant, an odd generic period (i=1,h=-3 mod that period, or 2i=-1,2h=3), period 3, or period 24/42. For the last two even periods, if the exceptional primitive frequency is absent, any surviving pure exceptional-group profile has period at most 3. All cases with minimal odd period <=31, or odd period repeated at least three times in the middle block, were already eliminated by the reflected-quotient periodic theorem.

If gcd(g1,g2)=3 and one equals 3, there is no even exception (their required residues are incompatible), and the union lies in the larger generic group. This is again a generic odd periodic case. If both exceed 3, handle their union in Section 5 without invoking CRT rigidity for overlapping groups.

The rest of the proof eliminates both pure generic odd period cases, the pure exceptional even periods, and the remaining overlap. The full theorem then follows.

## 2. Analytic exclusion of large pure generic periods

Take g to be the minimal positive period of G. After cancellation by S_(d/g)(x^g), use the same symbols for reduced polynomials; Q=S_i G-S_g L, P=S_h G-S_g H. Reflection spans for T,Q,E are g-2,i+g-2,e=2i+g-1. Set ell=p-e=d-g+1. The identities

    F P=E-x^h T,
    E^R-(1+x)E=x^i(Phi_3 Q-T)

hold after cancellation. Suppose T!=0. A nonzero collision is impossible whenever an exact identity x^a(1+x)^k E=(-1)^k x^b T holds for k>=1, a=max(0,-s), b=max(0,s), h=kp+s (the earlier phase proof, independent of how the exact identity was obtained). If k=0 and the identity holds, P=0 instead. These statements also hold after period cancellation: the exact identity persists under further support-complement cancellation, and the previous exact-phase proof then applies to the actual Fourier support.

We need only d=g or 2g, since d>=3g is already settled. Write H_max for the effective upper tail p+1+(p+1) log(16(j-2))/log(theta), K=floor(H_max/p), theta the plastic constant. Thus h<=H_max for ternary collisions. We use

    K <= (1+1/p)(1+4 log(16(j-2)))

since log(theta)>1/4 (theta>33/25). If g>=512 and i>=2g-3, then K<=i-g+1: indeed the crude upper bound 2+8 log(16(i+2g)) is less than i-g+1 at i=2g-3,g>=512 (use log 2<.7), and grows more slowly in i. Hence i>=g+max(K-1,g-3), excluded by the reflected-quotient theorem. So i<2g-3, j<4g, and

    g > 6(K+1)+17

for g>=512. To see the last inequality, K <= (1+1/(g+2))(1+4 log(64g)); at g=512 the right side is below 44, and the derivative of six times this upper bound is below 1 thereafter.

### Two copies, d=2g

Write h=k0 p+s0, 0<=s0<p, k0<=K. Since ell=g+1, the positive strip (or degree gate if k0=0) eliminates s0<=p-g+2. Otherwise t=p-s0 satisfies 1<=t<=g-3. In generic branch one, i=1,h=-3 mod g, so t=2k0+5 mod g, hence t=2k0+5<=g-k0 for large g as above. In branch two, 2i=-1,2h=3 mod g, so t=(g-5)/2-k0 mod g; this representative lies in [1,g-k0]. Thus the signed strip with quotient k0+1 and remainder -t eliminates both. This settles d=2g for g>=512.

### One copy, d=g, branch one

For g>=512 only i=1 or g+1 can survive the reflected-quotient gate, since i=1 mod g. In fact the following calculation applies whenever i=1 or g+1 and g>6k+17 in the representation below.

Write p=m_0 g+2 with m_0=1 or 3, h=l g-3, l=k m_0+v, 0<=v<m_0. Thus h=kp+s with s=v g-(2k+3). For large g the chosen k<=K+1: h>=k(p-2)-3 and h<(K+1)p imply k<K+2 when p-2>2(K+1)+3. For v=0, s<0 and k>=1; for v>=1, s>0. Put a=max(0,-s), b=max(0,s), epsilon=(-1)^k. Define the polynomial A by

    x^a(1+x)^k E=epsilon x^b T+F A.              (1)

The exact-phase lemma excludes A=0 (or P=0 if k=0). Since ell=1, deg A<=3k+1 for v=0, while deg A<=k-2 for v>=1. In the latter case k=0,1 immediately gives A=0. We may assume k>=1.

Let Psi_g=(x^g-1)/(x-1), with Phi_3 also removed if 3|g. It has degree at least g-3. At all roots of Psi_g, the generic phase equation gives G^R=-x^2 G, hence Q/T=(1-x)/(1+x^2) at nonzero T, and E/T=x^2(1+x)/(1+x^2). These follow by substituting i=1,h=-3 in the phase formula (orders 1 and 3 excluded). The polynomial cross-multiplied identities also hold at roots where G=0, since then G^R=Q=T=E=0 there. At these roots F=1+x^2+x^3. Define

    B_k=x^(2k+5)(1+x)^(k+1)-epsilon(1+x^2),
    C=(1+x^2)(1+x^2+x^3),
    c=0 if v=0, otherwise c=-2k-3.

Since s=-2k-3 mod g, equation (1) yields C A=x^c B_k T mod Psi_g. Write star for x->1/x in Laurent polynomials. Because T^*=x^2 T at g-th roots, eliminate T from this and its reflection:

    x^c B_k C^* A^* - x^(-c+2) B_k^* C A = 0 mod Psi_g.       (2)

The Laurent width (highest minus lowest exponent) of the left side is at most 6k+14. Indeed deg B_k=3k+6, deg C=5, and deg A<=3k+1 or k-2 as above; the minimum possible exponent is -3k-6, maximum 3k+8. If g>6k+17, width<deg Psi_g, so (2) is exact. Let a0=ord_x A, a1=deg A. Comparing the lowest exponents of its two nonzero terms gives

    a0+a1=2c+3k-1.

For v>=1 the right side is -k-7, impossible.

For v=0, prove gcd(B_k, B_k^R C) has degree at most 5 (R denotes ordinary polynomial reversal at degree 3k+6). A common root alpha of B_k and B_k^R is nonzero and not +/-i; the two root equations imply alpha^(5k+9)=1. As B_k is rational, choose the principal primitive conjugate of its root order n. At such a common root |1+alpha|^(k+1)=|1+alpha^2|. Orders n>=5 impossible since |1+alpha|>=golden ratio and k>=1, so left side>2. Orders 1,2,4 are also impossible by direct magnitudes. Only order 3 remains, and its roots are simple in B_k: a double root z would give (2k+5)/z+(k+1)/(1+z)=2z/(1+z^2), or -(2k+5)-(3k+6)z=-2, impossible. Therefore gcd(B_k,B_k^R) has degree at most 2. B_k is coprime to 1+x^2, so gcd(B_k,C) has degree at most 3. The exact equality (2) forces B_k/gcd(B_k,B_k^R C) to divide A (monomials are units in the Laurent ring and B_k(0)!=0). This gives a1>=3k+1, contradicting a0+a1=3k-1. Branch one is eliminated whenever this large-period gate applies.

### One copy, d=g, branch two: small quotient classes

Here i=(m_0 g-1)/2 with m_0=1 or 3 for g>=512. Write p=(m_0+1)g-1, h=l g+(g+3)/2, l=k(m_0+1)+v, 0<=v<=m_0. Then s=h-kp=(v+1/2)g+k+3/2. For g>4k+15 we have 0<s<p and k<=K (the latter also follows from k(p+1)<=l g<h). Define A by the positive-remainder identity

    (1+x)^k E=epsilon x^s T+FA.

If v<m_0, deg A<=k-2. For k=0,1 this is already impossible. Otherwise use x=w^2 at g-th roots (a bijection since g odd); X=x^i=w^-1, x^h=w^3. The phase relation is G^R=-G at all nontrivial g-th roots outside order 3, giving Q/T=(1-X)/2 and 2E/T=2+x^-1-xX. Thus, with

    B_k(w)=(1+w^2)^k(1+2w^2-w^3)-2epsilon w^(2k+5),
    C(w)=2(1+2w^2),

the quotient equation gives C(w)A(w^2)=B_k(w)T(w^2) mod Psi_g(w). As above the cross-multiplied equation holds even at zero frequencies. Here T(w^-2)=w^4T(w^2) modulo Psi_g. Eliminating T gives

    B_k C^* A(w^-2) - w^4 B_k^* C A(w^2)=0 mod Psi_g(w).

Its width is at most 4k+6: deg B_k=2k+5, deg C=2, deg A<=k-2, so exponents lie in [-2k-1,2k+5]. For g>4k+15 it must be exact. Comparing minimum exponents gives 2(a0+a1)=2k-1, impossible by parity.

### One copy, d=g, branch two: last remainder class

Now v=m_0. Set D=e+k, delta=k-2, u=2i+1+k-s=-(g+3)/2. The quotient satisfies deg A<=(g-1)/2+k. Reflect W=(1+x)^k E at span D and subtract (1+x)W. By the same low-degree computation as the reflected-quotient theorem,

    (1+x)(R_delta A-A)+epsilon[x^u-(1+x)x^s]T = 0 below degree i,      (3)

including negative exponents; omitted high terms have minimum exponent at least i. If m_0=3, then i=(3g-1)/2 and both the anti-reciprocal first term and x^u T lie entirely below i, since their maximum exponents are at most (g+1)/2+k and (g-7)/2 respectively. The other shifted term starts above i. Equality of an anti-reciprocal polynomial with a shifted reciprocal nonzero polynomial is impossible, as reflection would force T times a sum of two monomials to vanish.

It remains m_0=1, so g=2i+1, s=3i+k+3, u=-i-2 and deg A<=i+k. Assume g>4k+15, equivalently i>2k+7. Since x^u T lies below i and the other shifted term above, (3) yields a short polynomial J with deg J<=k+1:

    (1+x)(R_delta A-A)+epsilon x^(-i-2)T=x^i J.               (4)

In fact x^i J is the negative high part (degrees >=i) of (1+x)A, because (1+x)R_delta A has maximum exponent <=k-1<i. Reflect (4) at span k-1 and add. The first term is anti-reciprocal at that span, so

    (1+x^(k+4))T=epsilon[x^(g+1)J+R_(k+1)J].               (5)

At g-th roots the right side becomes N=epsilon(xJ+R_(k+1)J), deg N<=k+2.

The phase/quotient equation at these roots, in the x variable (rather than w), is

    2(1+2x)A = [(1+x)^k(1+2x)-x^(i+2)((1+x)^k+2epsilon x^(k+1))]T
        mod Psi_g(x).

Indeed x^s=x^(i+k+2) there and 2x E/T=1+2x-x^(i+2). Multiply by 1+x^(k+4) and substitute (5). Both sides have degree at most i+2k+5<g-3; the congruence is exact. Put D'=[(1+x)^k+2epsilon x^(k+1)]/(1+2x), a polynomial of degree k since the numerator vanishes at -1/2. Cancel 1+2x:

    2(1+x^(k+4)) A = [(1+x)^k - x^(i+2)D'] N.              (6)

For k>=1, the factor 1+x^(k+4) is coprime to the bracket in (6). Suppose a common root of order n exists, and use its principal primitive conjugate z. It must have even order n, and u0=|1+z|. Equality of moduli of (1+z)^k and z^(i+2)D'(z), after multiplying by 1+2z and squaring, requires

    u0^(2k+2)/2 <= 1+u0^k,

because |1+2z|^2=1+2u0^2. If n>=5, u0>=golden ratio, and the left side is strictly greater than the right for every k>=1. If n=4, z^(k+4)=-1 forces k=2 mod4, k>=2; the inequality becomes 2^k<=1+2^(k/2), false. If n=2 it is simpler to use the equality of moduli directly: (1+z)^k=0 but D'(-1) is nonzero. Thus coprime. Equation (6) forces 1+x^(k+4) to divide N, impossible unless N=0 since deg N<=k+2. Then A=0, already excluded.

For k=0, (6) reads 2(1+x^4)A=(1-x^(i+2))N, J=a+b x, N=b+2a x+b x^2. From the high-part definition (1+x)A=S_<-x^i J where deg S_<<i, multiply (6) by 1+x and rearrange to get

    2(1+x^4)S_<-(1+x)N=x^i[2(1+x^4)J-x^2(1+x)N].

The left degree is at most i+3, so the bracket has degree at most 3. Its coefficient of x^5 is b, hence b=0. Equation (5) now gives (1+x^4)T=a x(1+x^g). As g is odd, no primitive eighth root satisfies x^g=-1; hence a=0, T=0, contradiction. This handles k=0 as well.

Together these two branch calculations exclude all large g>=512, and give the explicit gates used for smaller residual periods (g>6k+17 in branch one, g>4k+15 in branch two, under the displayed one-copy i hypotheses).

## 3. Exact residual for pure generic periods

For g<=31 or d>=3g use the previous periodic theorem. For remaining 33<=g<=511, d=g or 2g. If a collision survives the reflected-quotient theorem, i<g+max(K-1,g-3), hence j<4g+K<=2044+K. Since K<2+8 log(16j), at j=4096 the upper bound is below 4096 (log 2<.7), and its derivative is less than 1 thereafter. Therefore j<4096. The generator enumerates each branch's exact congruences, all these g,d,i,j and the effective integer upper tail using

    H_int=(p+1)(1+3 ceil(log_2(16(j-2)))),

valid because theta^3>2. It filters gcd(d,M), the original degree/phase strips, the reflected-quotient gate and the new explicit one-copy gates. No assumption of the actual generic period being prime is made; the root group may have any odd composite order.

The prefix rank test of the previous manuscript checks each remaining parameter over F_1000003: after period cancellation, the identity F S_g H=F S_h G-E+x^h T implies (1-x)E-FG+x^h(FG-(1-x)T)=0 mod F(x^g-1). The q_j=0 boundary is E(0)+G_(g-1)-G_0=0. Unknown prefix increments number i+g-2, and full rank excludes every possible nonzero prefix; zero prefix forces zero tail. This is exact modular rank, not numerical inference.

## 4. Pure exceptional periods 24 and 42

If the CRT collapse retains a pure exceptional even period, take g=24 or 42 with the appropriate exceptional residues; otherwise the actual period divides 3 and is settled. Period cancellation by S_(d/g)(x^g) is reciprocal and preserves the exact identities. The reflected-quotient and phase-strip theorems apply with the upper span r=g also in this case: all their degree arguments use only the displayed spans, and if an exact phase identity results, further cancel the complement of the actual retained Fourier support, which then satisfies the all-order theorem. This does not require the actual support to contain the forbidden order 2.

As in the previous periodic finite reduction, if d>=3g then j<5K; if d=g or2g then j<4g+K<=168+K. Both contradict j>=256 using K<(258/257)(1+4 log(16j)). Thus j<=255 suffices. The exact generator uses these bounds, exceptional congruences and the earlier gates. The same prefix rank test applies for even g without change.

## 5. Overlapping generic groups, gcd=3 and both >3

No even exceptional order is compatible with i=1,h=0 mod3, necessary here. Thus retained support degree r=g1+g2-3, and G has odd period g=lcm(g1,g2)=g1*g2/3 dividing d. Both g1,g2 are odd multiples of 3 at least 9. Consequently

    r<=d/3+6

because (g1-9)(g2-9)>=0, giving g1*g2/9>=g1+g2-9. A nonzero ternary collision requires K>d-2r+3>=d/3-9 by the phase strips, and i<r+max(K-1,r-3) by the reflected quotient. Therefore d<3(K+9), r<K+15 and i<2K+27. Hence j<5K+54. For j>=256, K<(258/257)(1+4 log(16j)); at 256 use log 2<.7 to check 5K+54<256 and then derivatives. So j<256. The generator enumerates every remaining i,d,h using the coarse integer H_int above and exact g1,g2,r, phase/degree/reflected gates. The test uses period g=lcm(g1,g2) for the prefix rank, a superset of the actual support. It is not necessary to assume a ternary decomposition into disjoint pure periods in this overlap case.

## 6. Reproduction, scope and status

Use [generic branches generator](../sims/generic_branches_agent32.py), [exceptional-period generator](../sims/exceptional_period_agent32.py), [overlap generator](../sims/overlap_period_agent32.py) with the earlier [C++ exact prefix-rank checker](../sims/reflected_quotient_residual_agent32.cpp):

    g++ -std=c++17 -O3 reflected_quotient_residual_agent32.cpp -o check
    python3 generic_branches_agent32.py | ./check
    python3 exceptional_period_agent32.py | ./check
    python3 overlap_period_agent32.py | ./check

The finite checks are for residuals of the analytic bounds and do not impose a finite M cutoff on the theorem. The generic generator produces 282 branch-one triples / 7,929 cases and 175 branch-two triples / 6,585 cases (457 triples, 14,514 cases; max j=551,g=275,M=36,023, prefix dimension 549). Exceptional generator: 8 triples, 447 cases (24:227,42:220), max dimension105. Overlap generator: 6 triples, 58 cases, max r=45,j=166,M=7588, dimension164. The earlier pure odd-period generator contributes 21,905 full-rank cases. All the above ranks are over the exact prime field; full column rank establishes injectivity over Q and R of the prefix system.

The key new mechanisms are reciprocal elimination of short quotients, the long last-class anti-periodicity identity (5) and unit-circle coprimality in (6), and the overlapping-group bound. The theorem covers every ternary coprime-gap opposite-two-entry comparison, including the prime-M subcase, without extrapolating the previous finite M<=90 census. It leaves unrestricted prime multi-swap reconstruction open. Independent mathematical and certificate review requested before promotion to independently verified companion; no distinct-source count increment or broad external-priority claim.
