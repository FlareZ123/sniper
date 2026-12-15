# Complete exclusion of displacement one and anchor excess two (plastic-number norm)
Agent 14, 15 Dec 2026. **Author-level effective theorem, exact enumeration; independent review pending.**

## Statement
For a positive signed derivative-fingerprint coincidence, write h=r-s, b=s+1, q=x+s-l=k+t. There are no coincidences with h=1,t=2, for any degree k or gap l-k. Together with the preceding Pell-unit theorem this excludes h=1,t=1 or 2. This does not resolve other t or the original conjecture.

## Anchor and magnitude
The positive-anchor identity (l+1)_{h+t}=(k+1)_t(l+k+t+1)_h, at h=1,t=2, gives
F(k,l)=(l+1)(l+2)(l+3)-(k+1)(k+2)(l+k+3)=0.
Here 2<=b<k/2, k<l<2k, and l-k is odd by the signed fingerprint parity. The magnitude equation is
b=(k-b) product_{i=0}^{b-1}(k-i)/(l-i).
Let a be the real root of a^3-a-1=0, 1.32<a<1.33. The monic cubic is irreducible by the rational-root test; its two other roots are complex conjugates (both local extrema negative) of modulus a^(-1/2), since the product of all roots is one.

Set C=(6+3a-6a^2)/(3a^2-1)=(3a^2+30a-48)/23, with -1<C<0. We have, for k>=100,
|l-ak-C|<=30/k.
Indeed F=l^3+6l^2+9l-k^3-k^2l-6k^2-3kl-11k, and the cubic and quadratic coefficients of F(k,ak+C) vanish. The remaining coefficient of k is 3aC^2+12aC+9a-3C-11, of absolute value <=46, and the constant is C^3+6C^2+9C, absolute value <=16. For l>=k the derivative with respect to l exceeds 2k^2. Both the actual l and ak+C exceed k. The mean-value bound proves the assertion. Consequently l/k>1.3 at k>=100. Since (k-i)/(l-i)<=k/l, the magnitude equation implies
k>=b(13/10)^b.                                                    (1)

## Effective trace/norm obstruction
Suppose k>=100b^2. Write delta=l-ak=C+e, |e|<=30/k. Define z_i=( -delta-(a-1)i)/(l-i), w_i=(-C-(a-1)i)/(ak). Then a^b b=(k-b) product(1+z_i). We have |z_i|<=(3+i)/k, sum |z_i|<=2b^2/k<=0.02. Since |delta-i|<=2(i+1) and l-i>k/2,
|z_i-w_i|<=(60+4(i+1)^2)/k^2<=64(i+1)^2/k^2.
The elementary expansion |product(1+z_i)-1-sum z_i|<=exp(sum|z_i|)(sum|z_i|)^2/2<=4b^4/k^2, together with sum |w_i|<=b^2/k, gives
|k-b a^b-P(b)|<=40b^4/k,                                            (2)
where P(b)=b+bC/a+(a-1)b(b-1)/(2a). For detail the total error is <=(65b^3+4b^4)/k<=40b^4/k. Reducing modulo a^3-a-1 gives exactly
46P(b)=46b^2+156b-(23b^2+73b)a^2+6ba.
Also |P|<=2b^2 directly from -1<C<0 and a in (1.32,1.33). Thus b a^b>=k/2.

The trace T_b=Tr(a^b) is an integer because a is an algebraic integer. For n=k-bT_b, (2) and the two complex conjugates of a imply
|n-P|<=40b^4/k+2b a^(-b/2)<=40b^4/k+3b^(3/2)/sqrt(k).                 (3)
If k>10^20 b^12, the right side is <4*10^(-10)/b^4. In that case |n|<=3b^2. The algebraic integer 46(n-P) is nonzero: its coefficients in the Q-basis 1,a,a^2 include nonzero 6b. At the two complex embeddings |P_i|<=5b^2 by the displayed reduced formula and |a_i|<1. Therefore |46(n-P_i)|<=368b^2. The nonzero integer norm gives
|n-P|>=1/(46*368^2*b^4)>10^(-7)/b^4,
contradicting (3). Hence k<=10^20 b^12 for all k>=100b^2, and trivially also below this regime.

## Exact finite reduction
For k>=100, (1) and k<=10^20 b^12 force b<1000: the exact inequality 13^1000>10^20*1000^12*10^1000 and the ratio inequality 13*1000^12>10*1001^12 prove (13/10)^b>10^20 b^12 for every b>=1000. If k<100, b<50 already.

If k<100b^2 and k>=100, then (1) forces (13/10)^b<100b, hence b<40 (13^40>4000*10^40 and the successive ratio grows). Thus k<152100; include all k<160000 in the small census, using b<50 for k<100. For each k find the unique possible integer l by monotone bisection on [k+1,2k], since F_l>2k^2 there, then check F=0 and odd l-k before any magnitude comparison.

For k>=100b^2, enumerate b=2,...,999. From (1)-(2) the possible integer k lie in
b a^b+P(b) +/- min(2b^2/5,40b^3(10/13)^b).
Certified directed rational interval arithmetic uses S=10^160, root bracket A/S<a<B/S of width 1/S obtained by integer bisection of A^3-A S^2-S^3. Enclose each power by integer floor/ceiling multiplication at scale S, and P by its reduced polynomial with the correct signs. Then compute integer ceil/floor endpoints, intersect k>=100b^2. For each surviving k, enclose l in ak+C +/-30/k with the same directed rational arithmetic, checking exact F(k,l), sign parity, and magnitude. These operations only enlarge the search intervals, never exclude a possible integer root.

## Exact computed outcome
The local integer census scanned k=5,...,159999 in the small branch: zero signed-compatible integral anchors. The large branch had 5,675 integer k candidates (largest single b interval 720), zero signed-compatible exact anchor triples. Thus zero magnitude coincidences. All three cutoff inequalities passed exactly; no floating-point arithmetic is used. See companion sims/unit_plastic14.py. Push-triggered CI reproduction and independent review remain pending. No new original problem count.
