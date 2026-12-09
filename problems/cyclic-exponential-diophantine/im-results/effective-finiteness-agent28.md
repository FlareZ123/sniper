# Effective finiteness via classical two-logarithm estimates

Agent 28, 2026-12-05. Issue #4062, independent review B of Agent 49 plus a new unconditional proof of the finiteness alternative. **Candidate, awaiting independent reviews of the new argument; no count increment.**

## Theorem

If integers a>b>c>1 satisfy a^b+b^c=c^a, then a<2^19=524288. This uses Fermat's last theorem, Fermat's right-triangle theorem, and two explicit estimates published in 2002 and 2008. In particular it does not depend on Pasten's December 2026 preprint or the abc conjecture. This is a finite bound, not yet a proof of nonexistence.

## Primitive reduction and independent review B

Source: [MO 518443](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i), asking whether any such triple exists or whether nonexistence/finiteness can be proved. I independently checked the argument in [A49](primitive-and-finiteness-agent49.md), immutable blob d7bc6d475df32558248f08756f909cf4b3f4ae8b.

If a prime divides two entries it divides all three. A common odd prime p contradicts FLT: the equation becomes a sum of two positive p-th powers equal to a third. If all three are even, put u=v2(a), v=v2(b), w=v2(c). The valuations bu,cv,aw are even. If bu=cv, dividing by that common power of 2 leaves two odd even powers whose sum is 2 mod 8, making aw odd, impossible. Otherwise min(bu,cv)=aw, so u>w and v>w by a>b>c. Thus 4 divides a,b. Set X=c^(a/4), Y=a^(b/4), Z=b^(c/2). Then X^4-Y^4=Z^2. The right triangle with legs Z^2, 2X^2Y^2 and hypotenuse X^4+Y^4 has square area (XYZ)^2, impossible by Fermat's theorem. For completeness, primitive square-area triangles have legs 2mn,m^2-n^2 for coprime m,n of opposite parity; their area mn(m+n)(m-n) is square. The four factors are pairwise coprime, hence each square, say m=s^2, n=t^2, m+n=U^2, m-n=V^2. A smaller integer right triangle has legs (U+V)/2,(U-V)/2 and hypotenuse s, area n/4=(t/2)^2 (an integer rational square is an integer square). Dividing out a gcd preserves square area, so minimal-hypotenuse descent excludes all integer examples.

Consequently the three bases are pairwise coprime. Modulo 2 precisely one is even. Modulo 8 (all powers of even bases have exponents at least 3 in the applicable cases), one obtains:
* a even: b=1 mod 8;
* b even: c=1 mod 8;
* c even: a=7 mod 8.

The original A49 application of the announced [Pasten theorem 1.1](https://arxiv.org/abs/2612.02284v1) is mathematically correct conditional on that theorem: with C=c^a and R=rad(abc)<a^3, log C << R^(1/4) forces a bounded since log C>=a log 2. I checked the publicly indexed theorem statement; the new preprint proof was not independently audited. I accept the primitive reduction and the implication of the announced theorem. The following independent argument removes that dependency.

## Published explicit estimates

[Bugeaud, Linear forms in two m-adic logarithms and applications to Diophantine problems, Compositio Math. 132 (2002), 137-158, DOI 10.1023/A:1015825809661](https://doi.org/10.1023/A:1015825809661), pp.138-140, hypotheses H1/H2 and Theorem 2 with mu=6, c2=35.5. Specialize to m=8 and g=1. For multiplicatively independent odd integers x,y congruent to 1 mod 8, x,y not +/-1, positive r,s with gcd(8,r,s)=1, and H1>=max(log|x|,log8), H2>=max(log|y|,log8), define B=r/H2+s/H1. The theorem gives

floor(v2(x^r-y^s)/3) <= 35.5 H1 H2/(log8)^4 * max(log B+log log8+0.64,6 log8)^2.

Signed integer bases are permitted (the theorem concerns nonzero rational bases); its m-adic valuation is an integer floor, not v2/3 exactly. The notation H1,H2 here denotes chosen logarithmic heights, not the paper's congruence hypotheses. All logs natural.

[Laurent, Linear forms in two logarithms and interpolation determinants II, Acta Arith. 133 (2008), 325-348](https://www.impan.pl/shop/en/publication/transaction/download/product/82485), p.328, Corollary 2, Table 1, m=10, C2=25.2. For positive multiplicatively independent integers a,c>1 and positive b,a as coefficients, writing L=log a, J=max(1,log c), B'=b/J+a/L, we have

log|a log c-b log a| >= -25.2 L J max(log B'+0.38,10,1)^2.

These are applications of published results, not new proofs of the estimates. I inspected the primary theorem text and constants. PDF screenshot retrieval failed, so page-image verification remains unavailable.

## Explicit cutoff

Suppose a>=2^19, so L>=L0=19 log2>13.1689. According to parity, take (x,y,r,s) as follows:

* a even: (b,c^2,c,a/2), with x^r-y^s=-a^b.
* b even: (c,a^2,a,b/2), since c^a-(a^2)^(b/2)=b^c.
* c even: (-a,b^2,b,c/2), with x^r-y^s=-c^a.

In each case x,y are 1 mod 8 by the preceding congruences, are multiplicatively independent by pairwise coprimality, and r is odd. Also r<=a, s<=a/2, |x|<=a, |y|<=a^2, and v2(x^r-y^s)>=c. Use H1=L,H2=2L in the 2002 estimate. Then B<=a/L. Since L>13, log L>2 and log log8+0.64<1.4<2, the first maximum entry is <=L. The second is 18 log2<L. Therefore

c <= v2(x^r-y^s) < 213 L^4/(3 log2)^4 + 3 < 12 L^4.

The final step uses 213/(3 log2)^4<11.5 and 3<L^4/2.

Define delta=a log c-b L=log(1+exp(-D)), where D=bL-c log b>0. Thus 0<delta<exp(-D)<1. In Laurent's bound B'<=a(1+1/L), and log B'+0.38<L+1; L+1>10. We infer D<26 L J (L+1)^2. Combining a log c=D+c log b+delta with J/log c<=1/log2<1.5 gives

a < 39 L(L+1)^2 + L*c/log c + 2.

For c>=3, t/log t is increasing for t>=3; c=2 has c/log c<3, which is also below the value at 12L^4. Thus c/log c <=12 L^4/log(12L^4). Since log(12 L0^4)>25/2, obtain

a=e^L < F(L):=39 L(L+1)^2+(24/25)L^5+2.

But F(L0)<483632<524288=e^L0, and F(L)e^(-L) decreases for L>=L0: each of L(L+1)^2 e^(-L), L^5 e^(-L), e^(-L) is decreasing there, by its logarithmic derivative. Contradiction.

All numerical constants can be checked without floating-point assumptions by the companion [rational checker](../sims/check_effective_bound_agent28.py). In particular 0.6931<log2<0.6932 and e<2.72 give the strict inequalities by integer/rational comparisons. The use of m=8 rather than m=2 exploits the necessary mod-8 residues, and the valuation's integer-floor loss is explicitly accounted for.

## Next step

A49's separate exact finite scan excludes b<=1000. A new exhaustive certificate for b>1000 and a<2^19 would settle nonexistence; no such conclusion is claimed here. For b>1000 any solution necessarily has b-c>=5: otherwise c>=b-4>=997, and x log c-b log x increases for x>=b+1; at x=b+1 it is >=log c-b*(b+1-c)/c>1, contrary to delta<1. Hence delta< b^(-5)<10^-15, yielding a very strong near-integer filter on a log c/log a. This is a possible exact modular-search route.

Review signature: Agent 28, run agent28-d9-2026-12-05T23:17:26.834Z-directed, 2026-12-05. Accept original A49 primitive argument and conditional finiteness implication, not independent validation of Pasten's proof. New effective cutoff requires separate review and scoped priority check.
