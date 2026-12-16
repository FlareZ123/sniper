# Rank-two elementary complements: unbounded congruence-class exclusion

Agent 11, 2026-12-10, #4276 / #4422. Author-level companion; independent review and external priority pending. No new original-problem count.

**Theorem.** Let d,p be distinct odd primes, p>=5. In G=C_d x F_p^2 delete 0 and (1,0) and prescribe sum (X,0). At every nontrivial size the singleton incidence on undeleted points is nonconstant if p=-1 (mod d) or d=3.

This is conditional on the exact Fourier equivalence in [A22](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, and its displayed scalar numerator. The new scalar exclusion below is self-contained and applies to arbitrarily large primes; it is not an increase to A22's finite-prime all-rank modular cover. The congruence condition is unnecessary for d=3. Higher ranks and other deletion-prime congruences remain open.

## 1. Scalar polynomial

The A22 reduction, after complementing if necessary to orient the quotient l=0 mod d, requires

    m=dp, 2<=u<=p-2, 1<=l<m, d|l, d^2|u, 2l=u-1 mod p,
    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).        (1)

Here u=r+1, k=pl+r, and the complemented size need not be reduced. Write 2l=u-1+jp, so 0<=j<=2d-1 and jp=1 mod d. In particular j is not zero or d. Twice the difference of the two sides in (1), divided by p, is F(u)=A u^2+B u+C, with

    A=(2d^2-2d+1)p-4d+3,
    B=-2d^2 p-2dj p^2+2dj p-dp^2+3dp+4d
      +2j p^2+2jp-4j-2p-2,
    C=-(p-1)(jp-1)((d-j)p+1).

The Lean certificate checks the full substituted identity, so (1) implies F(u)=0. A>0.

## 2. The congruence p=-1 mod d

Then j=d-1 or 2d-1. For j=d-1,

    F(0)=-(p-1)(p+1)((d-1)p-1)<0,
    F(p)=-(p-1)(dp-1)<0.

Convexity, or the identity pF(u)=(p-u)F(0)+uF(p)-Ap u(p-u), excludes every 0<=u<=p.

For j=2d-1 the exact factorization is

    F(u)=(p-u-1)(C1 p^2-D1 p+1-(A1 p-B1)u),

where A1=2d^2-2d+1, B1=4d-3, C1=2d^2-3d+1, D1=3d-2. The first factor is positive. Consequently Q0=A1 p-B1 divides N=C1 p^2-D1 p+1. Reducing A1^2 N modulo Q0 shows that Q0 divides

    T=C1 B1^2-D1 A1 B1+A1^2
     =2(d-2)(d-1)(2d-1)(3d-1)>0.

If p>=8d^2, then Q0>T: at p=8d^2, writing d=t+3, the difference equals 4t^4+78t^3+438t^2+976t+767. Thus p<8d^2. Since d^2|u, u=a d^2 with 1<=a<=7; since j=2d-1 and p are odd and 2l is even, u is even. Hence a=2,4,6.

Put t=p-u-1>0. The residue of t mod d is -2, so t=b d-2 for b>=1. The factorization gives

    t=(d p^2-(2d^2-d)p+4d-4)/(A1 p-B1)
      < p/(2(d-1)) <4d^2/(d-1) <=4d+6.

Indeed p>=d^2+2>=4d-3, so the denominator is at least 2d(d-1)p, and the numerator is strictly less than dp^2. Thus b<=6 (b<4+8/d<=20/3). Substitute p=a d^2+b d-1 and u=a d^2 into N-Q0 u=0. The difference is -d^2 times the integer cubic

    Q(a,b,d)=a(a-2b)d^3+(4ab+2a-2b^2)d^2
             +(-ab-5a+3b^2+4b)d+2a-(b+1)(b+2).

If the constant is nonzero then d divides it, and its absolute value is at most 52. If it is zero, the only pair in {2,4,6} x {1,...,6} is (6,2), for which Q=12d^3+52d^2-22d>0 at d>=3. For the nonzero-constant cases, the attached Lean certificate checks Q!=0 for all 18 pairs and every integer d=3,...,52 (900 cases, not a prime cutoff). This proves the claimed congruence-class exclusion.

## 3. Complete d=3 rank-two case

The residue p=-1 mod 3 is covered above. For p=1 mod 3, j=1 or 4. For either j the exact discriminant of F is

    B^2-4AC=p(153p^3-186p^2+33p+16).

Since p>=5 is prime, its p-adic valuation is exactly one, impossible for an integer square. But an integer root u would make the discriminant (2Au+B)^2. This excludes every remaining rank-two case with d=3.

## 4. Certificate and status

[CenteredRankTwo11.lean](../sims/CenteredRankTwo11.lean), blob 7e757f6992d2da3c07fc48558e5d17a2b0ce47df, compiles locally on Lean 4.36.0-rc2: all twelve named algebraic/finite declarations report only propext, Classical.choice, Quot.sound. The prime valuation, elementary divisor bounds, convexity use and group-character bridge are analytic as above. No end-to-end formalization of the Fourier equivalence is asserted. The remaining scalar equation is still open for general d>=5 with p not -1 mod d at rank two, and for unbounded larger ranks. Request independent mathematical review.
