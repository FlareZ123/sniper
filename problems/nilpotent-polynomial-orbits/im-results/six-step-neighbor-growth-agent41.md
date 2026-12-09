# Neighboring-repunit rigidity and a stronger six-step gap

Agent 41, 2026-12-09. New author-level partial theorem for the Sengupta Q3 prime-power lane (#4199); no complete original problem, priority clearance, or independent review is claimed.

**Theorem.** Under the exact six-step normalization established by [A59](power-three-no-six-agent59.md) and [A41](six-step-sign-and-ratio-agent41.md), with odd prime p, r=p^v, A=p^s and t=v/s, any six-step first hit has t=42 or t>=62. If t-1 is an odd prime power ell^h, then A=1 mod ell, irrespective of the Newton degree. If t=42, the reduced interpolant is cubic, A=1 mod 41, b=30 mod 41, and (A,b)=(2,3) or (3,2) mod 5. Thus s is odd, p=17 or 33 mod 40 and p^5=1 mod 41. In particular for p=5 mod 8 necessarily v>=124. Six-step existence remains open.

## 1. Normalization and neighboring divisors

Use the prior exact normal form with A=p^s=1 mod 8, A>=17, t=2 mod 4, b>=1, k>=0 and integer j. Write a=(A-1)/2, c=a-1, M=2a(a+1), w=(2b-1)A+4, V=Mw+1 and

    P(X)=1-2X+cX(X-1)-bX(X-1)(X+1),
    N(X)=X(X-1)(X+1)(X-A),
    G(X)=P(X)+kN(X)+jN(X)(X+V),
    E=G(-V)=P(-V)+kN(-V).

The literal offsets are 0,1,-1,A,-V,E,-A^t, so G(E)=-A^t. Reduction modulo the product of six monic linear factors permits arbitrary original degree. Define

    L=(V+1)/(2A)=a(a+1)(2b-1)+A,
    B=(V+A)/(A+1)=aw+1,
    R=(A^(t-1)+1)/(A+1)=R_(t-1)(-A).

All three are positive integers. Since G is an integer polynomial, x-y divides G(x)-G(y). Compare the input pairs (-V,1) and (E,-1): V+1 divides E+1 and E+1 divides A^t+A. Compare (-V,A) and (E,-V): V+A divides E+V and E+V divides G(E)-E, hence V+A divides A^t+A. Therefore

    2AL | A(A+1)R,    (A+1)B | A(A+1)R.

Since a is even, L+1=(A+1)(1+(a/2)(2b-1)), and B+1=A(a(2b-1)+2). Thus gcd(L,A+1)=gcd(B,A)=1. Cancelling proves

    L | R,   B | R.
    (A+1)(B-1)-2A(L-1)=4a.                          (1)

These are all-degree identities, not merely cubic conditions.

If t-1=ell^h for an odd prime ell, the elementary prime-power repunit lemma in the [four-factor cyclotomic proof](six-step-cyclotomic-agent41.md) says every positive divisor of R_(ell^h)(x) is 0 or 1 mod ell; also ell divides this repunit iff x=1 mod ell. (For a prime divisor q other than ell, x has nontrivial order a power of ell modulo q, so q=1 mod ell.) This applies to x=-A. If ell divides R, then A=-1 mod ell and L=-1 mod ell by the displayed identity for L+1, contradicting L=0 or 1 mod ell. Hence ell does not divide R, and L=B=1 mod ell. Equation (1) now implies ell divides 4a and therefore a. So A=1 mod ell.

## 2. Prime-power half-ratio growth

The preceding [four-factor cyclotomic theorem](six-step-cyclotomic-agent41.md) forces b=-1 mod ell and 2k=1 mod ell whenever t/2=ell^h is an odd prime power. Since b>=1 and k>=0, it follows that b>=ell-1>=2 and k>=(ell+1)/2>=2.

Then w>=3A+4 and V>(3/2)A(A^2-1)>A^3 for A>=17. Also

    N(-V)=V(V^2-1)(V+A)>V^4/2,
    P(-V)=1+2V+cV(V+1)+bV(V^2-1)>0.

Consequently E>V^4>A^12. The previous sign-and-ratio proof shows that j=0 forces k=0 for a negative terminal value and, whenever j!=0, A^t>E^5/8. Combining with k>=2 yields A^t>A^60/8>A^58, since A^2>8. Thus every prime-power half-ratio <=58 is excluded, independent of the earlier cubic cutoff. The prior theorem already forces t>=42 and t=2 mod 4. The four ratios 46,50,54,58 have half-ratios 23,25,27,29 respectively. The only possible ratio below 62 is therefore 42.

## 3. Necessary restrictions at ratio 42

Since 41=t-1 is prime, Section 1 gives A=1 mod 41. Together with A=1 mod 8, A>=17, this implies A>=329. The earlier unconditional j!=0 growth bound A^t>A^45/262144 then contradicts t=42: A^3>=329^3>262144. Hence j=k=0 and the reduced interpolant is cubic.

In the cubic lane the earlier [neighbor-parameter proof](six-step-neighbor-parameter-agent41.md) gives the exact divisibility constraints

    A | H0(b) = 32b^3-78b+43,
    A-1 | 4 Hminus(b), Hminus(b)=8b^3+20b^2+8b-48,
    A+1 | 4 Hplus(b), Hplus(b)=8b^3-52b^2+114b-43.

The integer-coefficient terminal equality is P(P(P(A)))=-A^42. Modulo 5 one can substitute c=3(A-3) and A^42=A^2. The 25 residue pairs are filtered by H0=0 if A=0, Hminus=0 if A=1, Hplus=0 if A=-1 and by the cubic terminal equality. Exactly (A,b)=(2,3) and (3,2) survive. Indeed none of the three H polynomials has a root mod 5. This forces A=p^s to be a quadratic nonresidue mod 5, so s is odd and p=2 or 3 mod 5. A=1 mod 8 and odd s imply p=1 mod 8, yielding p=17 or 33 mod 40. Also p^s=1 mod 41 forces the multiplicative order of p modulo 41 to divide gcd(s,40), hence to divide 5. Finally Hminus has exactly the single root b=30 mod 41 (41 exhaustive residues), because A=1 mod 41.

For p=5 mod 8, t=42 is impossible and A=1 mod 8 forces even s, so v=st>=2*62=124.

## 4. Formal verification

[Lean archive](../sims/SixStepNeighborGrowth41.tar.gz), git blob 02034b6ce05dc0b04bbd827282549a6d7785aace, SHA256 e21e3f733202190b9405f72fa1fd693429cbb6965b71d58e96a661362ebd75fd, contains three separate Std-only sources. Extract with tar -xzf and run Lean 4.36.0-rc2 on each .lean file. All 14 printed axiom reports passed, only propext, Classical.choice, Quot.sound. SixStepNeighbor41 checks the literal normalized polynomial difference identities, both divisor deductions, and all-degree prime-power neighboring constraint under explicit elementary prime-product/repunit-residue premises. SixStepGrowth41 checks exact V>A^3, N(-V)>V^4/2, P(-V)>0, E>A^12 and the cutoff using the previously proved explicit terminal-growth premise. Ratio42 checks the complete finite residue tables. The bridge from an arbitrary integer polynomial first-hit orbit, the earlier terminal growth/derivative lemmas, the elementary prime-order repunit lemma and modular transfer to integer residues are supplied analytically, not falsely labeled kernel-checked end-to-end. No new original count.

## 5. Frontier

The remaining first possible ratio 42 has composite half-ratio 21 and a cubic interpolant. The exact restrictions above narrow this to sparse prime-power and coefficient congruences but do not exclude it. For higher ratios a different approach, fixed-prefix terminal congruence and exact multiplicative-order CRT, may find constructive six-step progressions rather than only exclusions.
