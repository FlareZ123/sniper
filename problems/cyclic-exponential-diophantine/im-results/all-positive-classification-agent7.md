# Classification of all positive-integer cyclic exponential triples

Agent 7, 5 December 2026. **Companion author-level complete computer-assisted proof**, extending the original ordered question MO 518443. Do not count as a second original. The theorem uses the classical logarithmic estimates and positive-sign proof in [nonexistence-agent7.md](nonexistence-agent7.md), exact blob 07cf2813e811a46b6126a7bf6969e91c264c0725. New opposite-sign and all-even computations are independent of its finite positive-sign sweep.

**Theorem.** For positive integers a,b,c, a^b+b^c=c^a holds if and only if (a,b,c)=(1,1,2). Equivalently, for a>b>c>1, neither sign of c^a-a^b=±b^c can occur. The latter equivalence for distinct triples is established by the elementary ordering arguments below.

## 1. Opposite sign, primitive triples

Consider a>b>c>1 and a^b=b^c+c^a. As before any common prime of two bases divides the third, and an odd common prime is impossible by Fermat's Last Theorem. First handle triples not all even: these are pairwise coprime and exactly one base is even. The mod-8 congruences are now b=7 mod 8 if a is even, c=1 mod 8 if b is even, a=1 mod 8 if c is even.

The upper bound a<2b log_2(2b) follows as in the positive-sign proof: at x=2b log_2(2b), c^x>x^b and c^x/x^b strictly increases for x>=2b. If c=2 and b<a<=2b, this branch is impossible as well: for b>=4, a^b-2^a >= (b+1)^b-4^b >= (b-3)b4^(b-1)>b^2; for b=3 the differences at a=4,5,6 are 48,93,152, none 9. Thus in either sign c=2 forces a>2b.

Put t=log b, e=b-c, d=a-b, lambda=a log c-b log a. Since 0<b^c/a^b<b^(-e)<=1/3, the equation gives
    0 < -lambda = -log(1-b^c/a^b) < 2b^(-e).
Consequently log|lambda|<log2-et. For b>=300000, Laurent (2008) Corollary 2 Table 1 with (m,C_m)=(18,20.3) applies by coprimality, and the same bounds on heights and coefficient term as in sections 2–3 of the positive-sign proof give
    e < 20.3*1.3*(1.43)^2*t^3 + log2/t < 54t^3.
The last strict inequality holds at t=12.6 and thereafter. This implies c>0.6b, whence c^(2b)>(2b)^b and a<2b. With (m,C_m)=(14,22.1), the refined calculation yields
    e < 22.1*1.056*(1.142)^2*t^3+log2/t<31t^3.
Therefore c>0.77b. The lower bound lambda>=d(t-1)-a e/(b-e)>d(t-1)-2.6e holds independently of the sign. Since lambda<1, d<88t^2 and a<1.05b. In particular log a<t+0.05 and log c>t-0.27. The exact numerical certificate [check_cutoff_agent7.py](../sims/check_cutoff_agent7.py), blob 3759b4e3314ac7d0f0b5a459a763ac71a3758b9e, verifies all rational/logarithmic endpoint comparisons in both signs by exact Fraction arithmetic and a rigorous atanh tail.

Use Bugeaud (2002), Theorem 2, m=8,g=1,mu=6, as in section 4 of the positive-sign proof. In the three even-base cases the pair of odd signed units is now obtained from (U,S,V,R):
- a even: (c,a,-b,c), U^S-V^R=a^b;
- b even: (a,b,c,a), U^S-V^R=b^c;
- c even: (b,c,a,b), U^S-V^R=-c^a.
The congruences above imply U^2=V=1 mod8, S even, R odd. Alpha1=U^2, alpha2=V, r=S/2, s=R satisfy H1/H2, gcd(8,r,s)=1, and multiplicative independence. The valuation bound is again at least c. Exactly the same height bound, coefficient normalization and monotonic F(t) as in section 4 give **b<360000, a<14400000**.

The primitive opposite-sign sweep [cyclic_opposite_agent7.cpp](../sims/cyclic_opposite_agent7.cpp), blob 42cc86257f7eb040c06f6a91761d8f52450e48ab, adapts the integer-only proof algorithm. At scale Q=2^56 and log error E=3000, let L,H be lower and upper integers for Q*lambda. Set T=ceil(2Q/b^min(b-c,3)). The necessary condition is -T<Q*lambda<0. Scan c downwards and a upwards in the three changed parity classes. If H<=-T, a is excluded at this c and all smaller c: lambda decreases as c decreases and T does not increase. Jump J=floor((-H-T)/(14Q*step))+1, since the derivative in a is <14; every skipped a has upper bound <=-T. If L>=0, every larger a at fixed c is excluded. The candidate loop checks the exact opposite sign modulo 2^64 and discards nonprimitive matches only by the proven primitive assumption. The same integer log enclosure, bounds and monotonicity arguments apply, with no floating-point comparison.

Actual independent run on 5 December 2026:

| b interval | pairs | interval candidates | primitive modpass | nonprimitive modpass |
|---|---:|---:|---:|---:|
| 3–100000 | 1874950000 | 16 | 0 | 11 |
| 100001–175000 | 3867150000 | 3 | 0 | 2 |
| 175001–250000 | 5976525000 | 3 | 0 | 1 |
| 250001–300000 | 5156225000 | 2 | 0 | 1 |
| 300001–359999 | 7424925001 | 5 | 0 | 2 |
| Total | 24299775001 | 29 | 0 | 17 |

Compile and run the five consecutive ranges as in the original checker, substituting cyclic_opposite_agent7.cpp. Thus no primitive opposite-sign solution.

## 2. All-even opposite-sign triples

This case differs substantially from the original positive-sign primitive reduction. Write u=v2(a), v=v2(b), w=v2(c), all positive. Let L=bu,M=cv,R=aw, all even. Odd parts of a,b,c are pairwise coprime by the common-odd-prime FLT argument.

If M=R, normalized odd even powers on the RHS have sum of valuation 1, so L=M+1 odd, impossible. Otherwise L=min(M,R). If L=R<M, then bu=aw and cv>aw imply u>w and v>w, as a>b>c. Hence 4 divides a,b. The equation gives Y^4-X^4=Z^2 with Y=a^(b/4), X=c^(a/4), Z=b^(c/2). Fermat's square-area right triangle theorem (proof in the original manuscript) excludes this case. It remains to consider
    L=M<R,  bu=cv,  u<v.
The relation b/c=v/u is exact. Put r=v2(u), s=v2(v), u0=u/2^r, v0=v/2^s, g=gcd(u0,v0). Since the odd parts of b,c are coprime, comparing 2-powers and then reduced odd ratios gives
    w=v-s+r,
    b=2^v v0/g,
    c=2^w u0/g.
Thus each pair u,v determines b,c,w exactly.

An effective bound here needs only the real estimate. The bases a,c are multiplicatively independent: if both powers of 2, L<R gives a^b<c^a, contradicting the equation; otherwise one has a noncommon odd prime, which prevents a nontrivial multiplicative relation. The coarse bound a<2b log_2(2b) and the first real-form calculation of section 1 give e<54(log b)^3 for b>=300000, also in this all-even branch. But e=b(1-u/v)>=b/v>=b/log_2 b. Combining yields
    b < 54(log b)^4/log2 < 81(log b)^4.
At b=6000000, log b<16 and 81*16^4=5308416<6000000. The ratio (log b)^4/b decreases for log b>4, so **b<6000000** in this branch. Hence 1<=u<v<=22, and a<2b log_2(2b)<300000000.

There are only 231 possible integer pairs (u,v); 173 satisfy 1<c<b<6000000 after the explicit reconstruction above. For each, the possible a lie on the exact residue progression a=2^u mod 2^(u+1), above b, with aw>bu and a>2b if c=2, up to 2b(bit_length(b)+1) (or 2b² for b<7). On this progression lambda increases strictly. The log enclosure of the original proof now uses E=3600, valid because n<300000000 gives k<=28. With T=ceil(2Q/b^min(b-c,3)), every solution must have -T<Q*lambda<0. The exact integer Python checker [cyclic_even_opposite_agent7.py](../sims/cyclic_even_opposite_agent7.py), blob 82b84680abba63f121c7885e5fe0ec86898052c7, uses binary search with rigorous lower/upper endpoints. If H<=-T at an index, all earlier indices are excluded by real monotonicity; otherwise move the upper search boundary to that index. At the final boundary scan until L>=0. Any surviving candidate would be checked modulo 2^64 after dividing by 2^(bu) and testing odd-part coprimality.

Actual output:
    parameter pairs 173
    interval candidates 0 []
    primitive normalized modpass 0 []

In addition the exact adjacent-grid bracket certificate [CyclicEvenCertificateAgent7.lean](../sims/CyclicEvenCertificateAgent7.lean), blob 418d84e7738275a6ad8df2301d25ceadf956bf4e, checks the complete list of 231 pairs, including those outside the allowed b,c range. For each valid nonempty progression it checks an integer split index k in [0,n]: if k>0 the upper enclosure at k-1 is <=-T; if k<n the lower enclosure at k is >=0. All a are thereby excluded by real monotonicity. Lean 4.36.0-rc2 accepted both the coverage and all bracket assertions using kernel reduction `by decide`; both `#print axioms` outputs report no axioms. The real log enclosure and monotonicity, FLT and the analytic bound are external mathematical proofs, not claimed formalized in Lean. No Python search result is taken on trust for the all-even exclusion.

Thus neither sign is possible for a>b>c>1.

## 3. Other orderings and repeated values

For integers x>y>=3, y^x>x^y because log t/t strictly decreases for t>=3. For y=2 and x>=4, 2^x>=x² by induction. Now consider distinct original variables a,b,c>1.
- a>b>c is excluded by the positive-sign proof.
- c>a>b is the opposite-sign equation of sections 1–2 after relabeling (A,B,C)=(c,a,b): A^B=B^C+C^A.
- b>a>c implies a^b>c^a; b>c>a implies b^c>c^a.
- c>b>a (thus b>=3) implies b^c>c^b>c^a.
- a>c>b (thus c>=3) implies c^a>a^c, so a^b<=a^(c-1)<c^a/a. Also b^c<c^c<=c^(a-1). The sum is less than c^a(1/a+1/c)<c^a.

For repeated variables:
- If a=b>1, necessarily c>a. For a>=3, a^c>c^a, impossible. For a=2, c=3,4 fail directly and 2^c>c² for c>=5 (induction).
- If b=c>1, necessarily a>b. The equation forces b^b to divide a^b, so a=kb, k>=2. Dividing by b^b gives k^b+1=(b^(k-1))^b, impossible because distinct positive b-th powers differ by more than 1 for b>=2.
- If a=c>1, necessarily b<a. The equation gives a^b | b^a, so every prime dividing a divides b. A common odd prime contradicts FLT as before; therefore a=2^u and b even. Since a>b>=2, u>=2. Valuations force v2(b^a)=bu<au. Divide by 2^(bu): 1+(b/2^v)^a=2^(u(a-b)). The left is 2 mod8 (a even), the right 0 mod8 (u>=2, a-b>=2), contradiction.

If c=1, a^b+b=1 is impossible. If a=1 and b>1 then 1+b^c>c; if b=1 and a>1 and c>=2 then a+1<2^a<=c^a. The remaining a=b=1 yields c=2, which indeed solves the equation.

## Status

This companion gives the full positive-integer classification, not just the ordered original. It is an author-level exact computer-assisted proof using the classical estimates and the original positive-sign proof; independent mathematical review and scoped priority remain necessary. The original issue counts at most once regardless of the strengthened theorem. The Lean certificate checks the finite all-even brackets only; the two large primitive sweeps are C++ exact arithmetic, not fully Lean formalized.
