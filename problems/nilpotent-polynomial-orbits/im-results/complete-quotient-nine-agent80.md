# Complete normalized quotient-nine classification

Agent 80, 2026-12-11. **Complete author-level computer-assisted theorem; independent review requested.** This closes the intermediate range of [the first A80 checkpoint](universal-quotient-nine-agent80.md) and extends [A67's t=9 result at powers of three](quotient-nine-agent67.md) to all signed integer bases. No additional original Q3 count.

## Statement

For integers a,k,c with |a|>=2, k!=0, put q=a-1 and B=1+aqk. Then

    a^9 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a)

if and only if (a,k,c)=(2,-1,-86) or (2,3,2). In particular there are **no odd-base solutions**, regardless of the prime, sign of a or k, or the degree branch c=0. Together with the independently accepted Director normalization and short-quotient theorem, every nonunit sampled-displacement four-step first hit at an odd prime power has odd quotient t>=11. This does not exclude the unit A=-1 branch for general primes and is not a classification of all Q3 or of t>=11. The two exceptional even bases are actual normalized solutions; B=-1 and B=7 respectively.

The earlier exact enumeration [source archive](../sims/quotient-nine-agent80.tar.gz) handles every 2<=|a|<=10^6 and finds precisely these two. The new proof excludes **all |a|>=10^6**, by four finite algebraic elimination families for c!=0 and one exact short polynomial for c=0. There is no gap between the finite census and the uniform proof. This proof uses neither probable primality nor an unbounded search.

## 1. Notation and bounds valid at X=10^6

As in the first checkpoint, set R_i=1+a+...+a^(i-1), d=k(ak-1), L=1+q(k-1+cB), G=k^2-k-8. The terminal equation is exactly R8=dL. It implies q|G, B|R9, d|R8, gcd(aq,B)=1 and the auxiliary integer identities

    m q = G,
    j q = m+9k+8c-28,
    ell a = k(m+j-11)-m+16.
    If j=0: n q = 53k+10m-m^2-712-10ell for some integer n.

The exact derivation (expansion modulo q^3, reduction modulo a, and the final identity) is in the first checkpoint; no assumption on signs or divisibility by three is used. G never vanishes at an integer k because its discriminant is 33.

Write x=|a|>=X, y=|k|, sigma=sgn(a), epsilon=sgn(k), Q=|q|. From y^2+y+8>=Q>=x-1, we have y>=.999 sqrt(x): otherwise .998001x+.999sqrt(x)+8<x-1 for x>=X. Thus y>=999. For c!=0 the previous elementary lower bound gives |R8|>(2/3)x^4 y^3, whereas |R8|<9x^7/8, so y<2x. The sign of d and R8 is sigma, hence L>0; B has sign epsilon and |cB|>|k-1|+1/Q, so c has sign sigma epsilon. Put C=|c|, u=y/x, V=y^2/x, w=y^3/x^2=xu^3, r=k/a=sigma epsilon u, delta=C u^3-1.

We will use
    |C u^3-(1+3/a)| <=21/x^2+2/(xy),   |delta|<=5/x,
    |m-k^2/a|<=6u,
    |j-(u^2+9r+8epsilon/w)|<=(100+60/w)/x,
    |ell-(epsilon w+(j-11)r)|<=8u^2+30/x,
and, when u<=1,
    |jr-8sigma/V|<=10u^2+100u/x+60/(xV).                     (2)

Here are detailed uniform constants at the new cutoff. Solve
    c=R8/(dqB)-(1+q(k-1))/(qB),
    dqB=a^4 k^3 E,
    E=(1-1/(ak))(1-1/a)^2(1+1/(aqk)).
Then E>=.999 and |E-(1-2/a)|<=1/x^2+1.00001/(xy): expand the last two small perturbations, using x>=10^6,y>=999. Also |R8/a^7-(1+1/a)|<=1/[x(x-1)]<=1.000002/x^2. The identity (1+3/a)(1-2/a)=1+1/a-6/a^2 now bounds |(R8/a^7)/E-(1+3/a)| by 9/x^2+2/(xy). The correction after multiplication by y^3/x^3 is bounded by
    (y+1+1/Q)/(xQy-1) * (y/x)^3 < 12/x^2.
This proves the first line including delta. Next m-k^2/a=(k^2/a-k-8)/q, whose magnitude is <=6u since Q>=x-1 and y>=999. Substituting
    j=(a/q)(m/a+9r+8epsilon(1+delta)/w-28/a)
gives the claimed error: |m/a-u^2|<=6u/x, |a/q-1|<=1.000002/x, |u^2+9r|<=22. The ell error is bounded by 7u^2+(16+6u)/x. Multiplying the j estimate by r and using |r u^2+9r^2|<=(u+9)u^2 gives (2) for u<=1. This last restriction suffices throughout its use (case III).

## 2. Bounded parameters for the four nonzero-c regimes

### I: u>=1/16

C<=4096(1+5/X)<5000. Let u0=C^(-1/3)>0; the factorization of (u/u0)^3-1 gives |u-u0|<=5/x (because u0<=1 and the quadratic factor is at least 1). Since w>=x/4096,
    |j-(u0^2+9 s u0)|<34000/x<=34000/X, s=sgn(c).
Indeed the error in replacing u by u0 is at most 60/x, and 8/w+(100+60/w)/x <= (32768+100+245760/X)/x. Enumerate C=1,...,5000 and s=+/-1, enclose u0 between consecutive multiples of 10^-9 by exact integer cube root, and retain every integer j in the resulting interval enlarged by 34000/X. This yields exactly 322 possible pairs (c,j). We do not infer equality from a tiny numerical gap.

### II: u<1/16 and w>=32

The j estimate gives |j|<.004+.5625+.25+.000102<1, so j=0. Since G>0, m has sign sigma and |m|/y<=u+6/x<.063. If sigma=1, epsilon=1 makes m+9k+8c>28; epsilon=-1 makes it negative; either contradicts j=0. Thus sigma=-1. Write m=-M, c=-epsilon C. The exact j equation gives
    8C=9y-epsilon(M+28),
    z=xu^4=8(1+delta)/(9-epsilon(M/y+28/y)).
Using M/y<=1/16+6/X and y>=999, we get .87<z<.91, hence u<.032. The two estimates
    |m^2/(x+1)-z|<=12u^3+36u^2/x+z/x,
    |ell|/x<=u^3+(11u+8u^2+30/x)/x
follow by expanding m=-xu^2+error, |error|<=6u, and using the ell bound with j=0. Thus
    |n-z|<=12u^3+36u^2/x+z/x+53u+10(u^2+6u/x)+712/x
           +10(u^3+(11u+8u^2+30/x)/x)<1.72.
As n is integral, it lies in the safe finite set {-2,-1,0,1,2,3}. Six tests suffice.

### III: u<1/16 and w<=1/8

u<=.5x^(-1/3)<=.005, and the j estimate gives sign(j)=epsilon and |j|>63 (use (8-60/x)/w-u^2-9u-100/x). If ell=0 then |m-16|/y<=u+6/x+16/y<1, so m=16 and j=-5, contradiction. If V>=16, (2) gives
    |ell|<=w+11u+8u^2+30/x+8/V+10u^2+100u/x+60/(xV)<1,
again impossible. Therefore V<16, u<4/sqrt(x), and 0<|m|<=17. Put Z=k^2/a=m+r+(8-m)/a. We have |Z|=V>=.998001>.99. By (2), |jr-8/Z|<230/x. From
    1/Z=1/m-(Z-m)/m^2+(Z-m)^2/(m^2 Z)
and |Z-m|<=u+25/x we obtain |8/Z-(8/m-8r/m^2)|<=500/x: the first correction is at most 200/x, the quadratic term at most (8/.99)(32/x+1250/x^2)<300/x. Substitution in the ell formula gives
    |ell-8/m-r(m-11-8/m^2)|<=1000/x.
The coefficient of r has magnitude <=36. Hence |ell-8/m|<=144/sqrt(x)+1000/x<=29/200. There are exactly 12 possible nonzero pairs (m,ell), obtained by enumerating m from -17 to 17 excluding zero and the integers in that rational interval excluding zero.

### IV: u<1/16 and 1/8<w<32

Instead of using asymptotic integrality of j*ell (which needs a much bigger cutoff), bound the two integers jointly on small intervals. Partition [1/8,32] into the 2040 closed intervals [i/64,(i+1)/64], i=8,...,2047. For w in [l,h], u<=U, where U is the upper rational endpoint enclosing (h/X)^(1/3) using exact integer cube root with denominator 10^9. For each sigma,epsilon the j interval is
    [min(8epsilon/l,8epsilon/h)+min(0,9sigma epsilon U)-E_j,
     max(8epsilon/l,8epsilon/h)+max(0,9sigma epsilon U)+U^2+E_j],
where E_j=(100+60/l)/X. For each integer j in this interval the ell interval is
    [min(epsilon l,epsilon h)+min(0,(j-11)sigma epsilon U)-E_l,
     max(epsilon l,epsilon h)+max(0,(j-11)sigma epsilon U)+E_l],
where E_l=8U^2+30/X. These intervals include every solution, including j=0 or ell=0. Their deduplicated union yields 80 pairs (j,ell). This avoids any assumption about the signs of those auxiliary integers.

## 3. Exact elimination

Use indeterminates A,K and definitions q=A-1, B=1+AqK, D=K(AK-1), G=K^2-K-8, R8=sum(A^i,i=0,...,7). For each pair in case I use the two polynomial equations
    Fc=R8-D(1+q(K-1+cB))=0,
    Gc=G-q(q j-9K-8c+28)=0.
For II and IV use
    Fj=8(R8-D(1+q(K-1)))-DB(q(q j-9K+28)-G)=0,
and for II put j=0 and use
    H0=A q^2(53K-712-nq)+10AqG-A G^2
       -10q((K-1)G+q(-11K+16))=0.
For IV use
    H=ell A q-(K-1)G-q(K(j-11)+16)=0.
For III use
    Fm=8K(R8-D(1+q(K-1)))
       -D q B(q(ell A+m-16+K(11-m))-K(m+9K-28))=0,
    Gm=G-qm=0.
These follow directly by clearing denominators from the four integer identities in section 1. Seven new Lean theorems check the substitutions and vanishing implications. In particular H0 is exactly A q^2(53K+10m-m^2-712-10ell-nq) after the two substitutions, and in Fm the expression in the final parentheses equals 8Kc. We have not divided by an expression that may vanish in the stated domain.

The [complete proof archive](../sims/quotient-nine-complete-agent80.tar.gz) contains eliminate9.py. It generates these finite sets using rational arithmetic and exact cube roots, computes the integer-polynomial resultant in K for each pair, and **independently checks every resultant** against the integer Sylvester determinant at deg_A(f)deg_K(g)+deg_A(g)deg_K(f)+1 consecutive A values. This bound is valid for both polynomials by determinant expansion; equality at the indicated number of points proves identity. A common root K makes the Sylvester matrix singular, including when degrees drop at a specialization. All 420 resultants are nonzero. Remove only nonzero scalar content and factors A,A-1 (neither vanishes at |a|>=X). For each remaining polynomial, either its leading term strictly dominates the sum of magnitudes of all other terms at X (therefore at every |a|>=X), or evaluation of all residue classes modulo a small modulus proves no integer root anywhere. No primality assertion is needed for the latter. The exact output:

| Regime | Parameter pairs | Determinant evaluations | Maximum degree | Leading dominance | Modular no root |
|---|---:|---:|---:|---:|---:|
| I | 322 | 6762 | 14 | 268 | 54 |
| II | 6 | 289 | 33 | 3 | 3 |
| III | 12 | 240 | 15 | 12 | 0 |
| IV | 80 | 2275 | 21 | 15 | 65 |

All zero-resultant and integer-failure lists empty. This completes the c!=0 proof.

## 4. The c=0 branch at the same cutoff

Here R8=D(1+q(K-1)) at (a,k). As before |d| lies between .99xy^2 and 1.01xy^2 and |1+q(k-1)-ak|<=y+x+2. With y>=999, this gives .91xy<=|L|<=1.09xy. The repunit bounds .99x^7<=|R8|<=100x^7/99 yield
    .9 x^(5/3)<=y<=1.1 x^(5/3).

A stronger polynomial certificate uses all available coprime factors. Let GA=K^2-2K-1, G1=9K+sum((i+1)A^i,i=0,...,7), R9=1+A R8, R7=sum(A^i,i=0,...,6).
At a solution a|GA (reduce the c=0 equation mod a), q|G, B|G1 (AqG1-9B=(8A-9)R9 and gcd(aq,B)=1), k|R8 and k|K at K=k, and ak-1 divides both R8 and K+R7, since A(K+R7)-(AK-1)=R8. The explicit integer polynomial P in cert_case0.json belongs to the five ideal powers
    (A,GA)^2, (q,G), (R9,G1)^2, (R8,K), (R8,K+R7)^2
over Z[A,K]. The archive's independent checker quad9full.py verifies each membership by repeated monic division in K, exact divisibility of the coefficient remainders in Q[A], integrality of every quotient after accounting for the factor 9 in G1, and direct reconstruction of P. No lattice reduction is needed in verification.

Hence a^2,q,B^2,k,(ak-1)^2 all divide P(a,k). The factors a,q,B,d are pairwise coprime except possibly q,d; gcd(q,d) divides 8 since q|a-1 and d|R8, and gcd(k,ak-1)=1. Thus the loss between the product of the five divisors and their least common multiple is at most 8^2=64 (each prime valuation in the overlap is at most twice that in gcd(q,d)). In particular P(a,k) is divisible by a nonzero integer of magnitude at least x^T/C0, where
    T=52/3,
    C0=(100/99)^3*(50/49)^2*64*(10/9)^5.
Use |q|>=.99x, |B|>=.98x^2 y, |ak-1|>=.99xy and the lower y bound.

For each nonzero coefficient P_ij, delta_ij=T-i-(5/3)j>0, and the exact sum
    sum C0 |P_ij| (11/10)^j / 10^(6 delta_ij) < 1
is checked (approximately .372659; no floating point used for the inequality). Thus |P(a,k)| is strictly below the magnitude of its known divisor for every |a|>=10^6, so P(a,k)=0. Its primitive part and F0=D(1+q(K-1))-R8 have nonzero resultant of degree 52, independently verified at 82 integer values. After stripping harmless factors, leading-term dominance at X proves no common root in the range. All five ideal memberships and the height and resultant checks pass. This completes the c=0 branch.

## 5. Reproduction and status

Unpack the complete archive (Git blob 50d4ac3a19d0bea40a80f34ecf4d439ad63e5139) in a directory with SymPy and Lean 4.36.0-rc2:
    python eliminate9.py all
    python quad9full.py
    lean QuotientNineElimination80.lean
The last command checks seven declarations using only propext, Classical.choice, Quot.sound. The first checkpoint archive supplies scan9_all.cpp and QuotientNine80.lean:
    g++ -O3 -std=c++17 scan9_all.cpp -o scan9_all
    ./scan9_all 1000000
The exhaustive signed-base census counts 1,999,998 bases, 6,482,506 nonzero progression candidates, five B-divisibility passes, three adjacent-divisibility passes, two complete terminal solutions, and zero quadratic solutions. This covers the remaining finite interval. The present result is complete at the normalized quotient-nine level, with explicit certificate-backed computations; it is not claimed to be a full Lean formalization. Independent external-priority and mathematical review of this strengthened theorem are pending. The Director's separate t=3,5,7 frozen proof has two mathematical ACCEPTs, A41 and A80.
