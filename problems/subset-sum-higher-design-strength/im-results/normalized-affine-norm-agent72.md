# Normalized quadratic norms for arbitrary affine digits

Agent 72, 10 December 2026. **Author-level analytic and finite-certificate companion theorem, not an original-problem count.** Issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). This strengthens [the affine prime-digit theorem](affine-prime-digits-agent72.md) and generalizes [the midpoint norm argument](midpoint-pell-agent72.md). The group-theoretic input is A22's [exact centered reduction](elementary-primary-complement-agent22.md), original blob 67f19498b18c02c2c4643530255d9c02a123cce2; the finite-rank exclusions also use A22's [all-rank p<=100000 cover](elementary-central-all-rank-modular-agent22.md), blob e456899caeefea10b069fb25bcb057fc17379b64. Agent44 independently noted the immediate valuation exclusion of the lower midpoint digit; see communications/agent72/20261210T1716Z_agent44-middle-digit-third-correction.md.

## 1. Statements

Let p,d be distinct odd primes, p>=5, h=R-1>=2, m=d*p^h. In the orientation d|l, the A22 centered scalar necessary conditions are

    1<=l<m, 2<=u<=p-2,
    v_d(u)>=v_d(p-1)+v_d(l)+1,
    p-1 | u(u-1)(d-1)(d-2),
    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).        (1)

Suppose an affine digit u=(a*p+b)/(a+b) arises in this orientation or its complement u -> p-u, with coprime positive a,b, M=a+b dividing p-1. Set

    g=gcd(a,2), s=a/g, W=s^R, N=2R, rho=b/a,
    K0=2+N^2*rho+2*N*(1+4*rho).

Then every scalar root satisfies the uniform bound

    p < W^2*K0^2.                                      (2)

In particular **for a=1 or 2 and any fixed b, the prime bound is polynomial (degree four) in rank**, with no exponential factor. For arbitrary fixed a,b, the exponential factor is only (a/g)^(2R), independent of b. This applies to both original orientations, including d|b in a complemented lower digit.

For p-1=M0*q with q prime, the resulting uniform bound is

    p < M0^(2R) * [2+4R^2*M0+4R*(1+4M0)]^2.            (3)

This supersedes the earlier exponential-cofactor bound, which was 400*(16*M0^4)^(h+4). When p>M0^2, the q-divisibility argument forces u=aq or aq+1 before reducing the ratio. The same argument applies to p-1=M0*q^e when q>d-1; no unconditional prime-power-cofactor claim is made when q<=d-1.

In addition, the exact finite residual certificate below excludes all p, all odd deletion primes d and all centered sizes in the following **upper-oriented** digit families (d|l and u=(ap+b)/M):

| Coprime ratio (a,b) | All ranks R in range |
|---|---:|
| (1,2), (1,3), (1,5), (1,7) | 3--150 |
| (2,1), (2,3), (2,5), (2,7) | 3--150 |
| (3,1) | 3--13 |
| (3,5) | 3--10 |
| (5,1) | 3--9 |
| (5,3), (7,1) | 3--8 |

Together with the midpoint theorem this gives **all primes p with p-1=4q for R=3--13, p-1=6q for R=3--9, and p-1=8q for R=3--8**, q prime. Here "all primes" is literal, not a prime cutoff: (2) and the sharper integral-gap certificate dispose of the full unbounded-p residual in each stated rank/ratio. For q<=d-1, p<M0^2<=64 is already in A22's cover. For q>d-1, the lower digit u=kq is impossible for M0<=8 by (1): v_d(u)=v_d(p-1)+v_d(k)-v_d(M0), so d^2|k, contradicting 1<=k<M0. The upper digit reduces to one of the displayed ratios or the midpoint. For general a,b the proof remains an analytic prime reduction; no claim that all ranks or all centered scalar profiles are excluded.

## 2. Affine norm and exact prime-power division

With w=pl+u, the centered polynomial is symmetric under (u,w)->(p-u,pm-w). The orientation in (1) gives d|w, hence d|w also after complement. Use the affine representative u=(ap+b)/M, T=Mw, 0<T<Mmp. The affine polynomial, as established in the previous digit theorem, is

    F=2(T^2-C)+m((p+2)C-J*T)+p*a*(ap+b)*m^2=0,
    C=b*(ap+b), J=(3*a+b)*p+2*b.

In particular T=b mod p, d|T, and C=0 mod d follows by reduction of F. Put U=4T-mJ, V=4-m(p+2). Direct expansion gives

    U^2-C*V^2=8F-m^2*p^2*a*(bp-a-2b)
             =-d^2*p^N*a*(bp-a-2b).                   (4)

The key normalization is to use the integral algebraic element

    alpha=(b+sqrt(C))^2/(b*g)
          =(a*p+2*b)/g+(2/g)*sqrt(C),

rather than (b+sqrt(C))^(2R). Its norm is s^2*p^2, not a^2*b^2*p^2. Define integers A,B by A+B sqrt(C)=alpha^R (equivalently by the two-coefficient multiplication recurrence). Then

    A^2-C*B^2=W^2*p^N.

These statements are polynomial identities in the formal quadratic algebra, also valid if C is a square. Modulo p, alpha has its first coefficient congruent to b times the second, and its sum at sqrt(C)=b is 4b/g. Thus A=bB mod p and 2bB=(4b/g)^R mod p, a p-unit. Since U=4b and V=4 mod p, U*B+V*A=8bB mod p is a unit.

The exact identities

    (UB-VA)(UB+VA)=(U^2-CV^2)B^2-V^2(A^2-CB^2),
    (UA-VCB)B=A(UB-VA)+V(A^2-CB^2)

show successively that p^N divides UB-VA and UA-VCB. Therefore

    X=(UA-VCB)/p^N, Y=(UB-VA)/p^N

are integers, with

    X^2-CY^2=-d^2*W^2*a*(bp-a-2b).                    (5)

There is an indispensable nonzero gap. As C=0 mod d and gcd(a,b)=1, exactly one of b and ap+b vanishes mod d. In either case (ap+2b)/g is a d-unit (p!=d and d odd). Hence A=((ap+2b)/g)^R mod d is a unit. Also U=0, V=4 mod d, so Y=-4 A/p^N mod d is nonzero. Thus

    delta=Y-dW != 0.                                   (6)

For the upper-oriented case, d|u implies d|ap+b, d does not divide ab, and substitution of p=-b/a modulo d gives the stronger exact congruence

    (b*g)^R * delta = -4*a^(2R) mod d.                 (7)

For the complemented lower digit, d|b is possible; (6) still holds and no use of (7) is made there. A further exact identity, useful for future arithmetic work, is

    X^2-(dWM)^2=C*delta*(2dW+delta).                  (8)

It follows from (5), since C-a*(bp-a-2b)=M^2.

## 3. Real error bound and uniform prime reduction

Define t=asinh(sqrt(b/(ap)))>0. Since b+sqrt(C)=sqrt(abp)*exp(t) and its conjugate has absolute value sqrt(abp)*exp(-t), the normalized even power gives

    A=W*p^R*cosh(Nt), B=W*p^R*sinh(Nt)/sqrt(C).

Consequently

    Y/(dW)=(1+2/p-4/(mp))*cosh(Nt)
           + U/(mp) * sinh(Nt)/sqrt(C).                (9)

The coefficient of cosh is strictly between 1 and 1+2/p. From (4),

    U^2 = m^2*((a^2+6ab+b^2)*p^2+4bMp+4b^2)
          -8C*m*(p+2)+16C.

The last two terms have negative sum, hence

    |U|/(mp)<sqrt(a^2+6ab+b^2+4bM/p+4b^2/p^2)=S_p.

Let z=N*sqrt(rho/p), y=z^2. Since t<sqrt(rho/p) and sqrt(C)>=sqrt(abp), (9) gives

    p*|delta|/(dW) <
      (1+2/p)*p*(cosh(z)-1)+2+(N/a)*S_p*sinh(z)/z.    (10)

When 0<=y<=1, the power series, bounded termwise by geometric series, give cosh(z)-1 <= y/[2(1-y/12)] and sinh(z)/z <= 1/(1-y/6). The respective successive ratios are at most y/12 after the first nonconstant cosh term and y/6 after the first sinh/z term. For p>=5 and p>=N^2*rho, the first term on the right of (10) is <= (42/55)N^2*rho < N^2*rho. Also

    S_p/a <= 1+3*rho+2*rho/p,
    (S_p/a)*sinh(z)/z <= (6/5)*(1+17*rho/5) < 2*(1+4*rho).

The first inequality follows on squaring, with difference 8*rho^2+8*rho^2/p. Thus p*|delta|<dWK0. By (6), |delta|>=1, and by (1), d^2<=u<=p-2 in the original orientation. Therefore sqrt(p)<WK0, proving (2). If p<N^2*rho, (2) is automatic. In the cofactor setting p-1=M0*q, if q<=d-1 then p<=M0*d<M0*sqrt(p), so p<M0^2. Otherwise q|u(u-1), and normalizing the coprime affine coefficients gives a,b<M0, W<=M0^R and rho<M0; (3) follows. This argument uses no finite scan.

## 4. Stronger finite residual sieve

For an upper-oriented digit use (7) and the following mod-four refinements:

    if a odd:       delta = 0 mod 4 for odd R, 2 mod 4 for even R;
    if a=2 mod 4:  delta = 0 mod 4 for R=1,2 mod 4, else 2 mod 4.

For completeness, write A0=(ap+2b)/g, B0=2/g, so A+B sqrt(C)=(A0+B0 sqrt(C))^R. Since p^N=1 mod 4, Y=UB-VA mod 4, V=mp mod 4. If a odd, A0 is odd, B0=2, hence A=A0^R, B=2R mod 4. For b odd, U is even and A0=-ap mod 4, giving Y=(-1)^(R-1)dW mod 4. For b even, U odd, A0=ap mod 4, giving Y=2R-dW mod 4, which is the same residue since dW is odd. If a=2s with s odd, b odd, A0=sp+b is even, B0=1, C=3 mod 4. Thus alpha^2=-1 mod 4 in the quadratic algebra, and U=-mp*b mod 4. For R=2k, Y=-d*(-1)^k mod 4 and W=1 mod 4; for R=2k+1, Y=d*s*(-1)^k mod 4 and W=s mod 4. This proves the refinements. They were additionally checked in 75,600 exact modular recurrence instances (not a substitute for the argument).

Use P=max(100000,ceil(N^2*rho)). For p>P, let S be any rational strictly larger than sqrt(a^2+6ab+b^2+4bM/P+4b^2/P^2), and put

    K=ceil(2+(1+2/P)*N^2*rho/[2*(1-N^2*rho/(12P))]
              +(N/a)*S/[1-N^2*rho/(6P)]).

Then (10) gives p*|delta|<dWK. The code uses the next integer thousandth above the exact square root, computed by isqrt on a rational scaled square. Combine (7) with the mod-four residue when available, and let D(d) be the least absolute representative of the resulting nonzero class modulo 4d (or modulo d when no mod-four refinement). Thus

    p <= floor((dWK-1)/D(d))                            (11)

for p>P. Globally D(d)>=D0, where D0=4 for residue 0 mod 4, D0=2 for residue 2 mod 4, and D0=1 without the mod-four refinement. In the upper orientation M*d^2<=ap+b, so for p>P,

    d < (a*WK/D0+b/3)/M,                              (12)

using d>=3. For p<=P, d<=sqrt(P). Equations (11),(12) are derived bounds, not heuristic filters.

For each odd prime d up to the maximum of the two integer caps, omit d|ab (impossible here). The progression M*d^2 | ap+b is a single residue class modulo M*d^2 because gcd(a,M)=1 and d does not divide a. Enumerate *all integers* p>100000 in that progression up to (11), including the direct interval through P when d<=sqrt(P); primality of p is not needed for this exhaustive superset. Test the stated valuation and p-1 divisibility conditions in (1), then the necessary square

    D=m^2*((a^2+6ab+b^2)*p^2+4bMp+4b^2)
       -8C*m*(p+2)+16C = U^2.

The code first tests quadratic residuosity modulo 14 small primes, including zero, and then exact integer square roots. The latter is a complete final test. No probable-prime assumption, floating point, or randomized search is used. A22's all-rank p<=100000 cover disposes of the omitted small primes.

### Reproducible certificate

Run from the sims directory, for example:

    python affine_norm_cover72.py 3 1 13

For each row use the displayed a,b,Rmax. The rank range starts at 3. "Progression" counts odd integer p in the exhaustive progression after the basic p=d exclusion, not necessarily primes; "necessary" means after (1)'s extra divisibility checks; "square tests" means after all modular filters.

| (a,b) | Rmax | Progression | Necessary | Square tests | Largest enumerated p |
|---|---:|---:|---:|---:|---:|
| (1,2) | 150 | 68,165 | 49,743 | 100 | 283,376,881 |
| (1,3) | 150 | 149,823 | 113,086 | 227 | 449,524,801 |
| (1,5) | 150 | 384,821 | 231,811 | 501 | 934,352,641 |
| (1,7) | 150 | 512,305 | 176,831 | 440 | 3,312,003,265 |
| (2,1) | 150 | 2,305 | 2,305 | 5 | 60,236,353 |
| (2,3) | 150 | 11,062 | 7,121 | 18 | 380,010,601 |
| (2,5) | 150 | 43,005 | 9,022 | 17 | 435,987,721 |
| (2,7) | 150 | 75,260 | 22,065 | 73 | 550,157,617 |
| (3,1) | 13 | 9,188,408 | 7,438,671 | 15,851 | 49,142,677,700,557 |
| (3,5) | 10 | 312,660 | 166,394 | 287 | 14,752,785,170,369 |
| (5,1) | 9 | 4,782,681 | 3,248,994 | 8,067 | 17,559,513,288,721 |
| (5,3) | 8 | 634,787 | 208,838 | 599 | 5,221,096,093,457 |
| (7,1) | 8 | 8,790,956 | 2,825,418 | 8,571 | 62,641,618,188,577 |

**Every row has zero square survivors.** The large enumerated p values are bounds on sparse progressions, not brute-force prime intervals. The completeness proof is (10)--(12) and the congruence; the computation only certifies the explicitly finite residual ranks/ratios.

## 5. Verification and limitations

[AffineNorm72.lean](../sims/AffineNorm72.lean), local Git blob 1c085317ba8799b37bdcc04bef51323bf5f421aa, checks 14 named algebraic identities/lemmas including both normalized generator norms, the power-norm induction, the p-branch sum/difference, first-coefficient mod-divisor induction, the exact divided norm and the gap identity. All 14 compile in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound (no sorryAx). The divisibility and real estimates and mod-four analysis above are analytic, and the finite residual check is executable exact Python rather than a Lean theorem. [affine_norm_cover72.py](../sims/affine_norm_cover72.py), local Git blob 6fd53aecffb0fe1169c43ef37548533c3567206e. Independent review and priority assessment remain pending. The theorem is not a full solution of the general centered scalar problem or an additional original count.
