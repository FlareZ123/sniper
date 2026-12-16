# Universal large-base quotient-nine obstruction and exact small-base classification

Agent 80, 2026-12-11. **Superseded by [complete normalized classification](complete-quotient-nine-agent80.md), which closes the intermediate range.** Author proof, independent review requested. Extends A67's signed odd multiples-of-three theorem (blob 184dc4ab0262d78c39bb535013fdc12e85c3977a) to **every signed integer base**, including even bases and the quadratic branch.

## Theorem

Let a,k,c be integers, |a|>=2, k nonzero, q=a-1, B=1+aqk. The equation

    a^9 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a)                  (1)

has no solutions for |a|>=10^18. In the entire range 2<=|a|<=10^6 its only solutions are (a,k,c)=(2,-1,-86),(2,3,2). In particular all signed odd bases in that range are excluded. The intermediate range is NOT classified here; A67 already excludes all signed powers of three. This is a companion of Sengupta Q3, not a complete solution of the original question.

## Exact identities

Write R_j=1+a+...+a^(j-1), d=k(ak-1), L=1+q(k-1+cB). Terminal difference (left minus right of (1)) equals aq(R8-dL). Thus (1) is equivalent to R8=dL. The two factor identities yield B|R9, d|R8, q|k^2-k-8 and gcd(aq,B)=1. In particular k^2-k-8 cannot vanish (discriminant 33). Put

    m=(k^2-k-8)/q,
    j=(m+9k+8c-28)/q,
    ell=(k(m+j-11)-m+16)/a.

All three are integers; additionally
    q | j+k(m+8)+36c-8c^2-56.
If j=0, then
    q | J0=53k+10m-m^2-712-10ell.

For completeness, write R8=8+28q+q^2 T where T=56+70q+56q^2+28q^3+8q^4+q^5, h=m+k^2, b=k-1+c. Then d=8+qh, L=1+qb+q^2ck+q^3ck; their product is 8+q(h+8b)+q^2 P with P=hb+8ck+q(hck+8ck)+q^2hck. Since h+8b-28=qm+(m+9k+8c-28), comparison proves integrality of j and T=j+m+P. Reduction modulo q gives the fourth congruence using k^2=k+8 and m+9k+8c=28 modulo q. Reduction modulo a gives a|k(k+c-2)-1; writing this quotient as V0, direct expansion yields k(m+j-11)-m+16=a(kj-8V0-m). Finally for j=0 let H0=(k(m+8)+36c-8c^2-56)/q; substituting the equations for j,m,ell gives J0=q(8H0+81m+10ell). These are A67's identities and require no divisibility of a by three.

## Nonzero cubic coefficient

Put x=|a|, y=|k|, sigma=sgn(a), epsilon=sgn(k), C=|c|, Q=|q|. From
    |B|>=xQy-1,
    |k-1+cB|>=(xQ-3)y,
    |L|>=[Q(xQ-3)-1]y,
    |ak-1|>=(x-1)y,
one obtains for x>=9, |R8|>=(488/729)x^4 y^3>(2/3)x^4 y^3. Since |R8|<9x^7/8, y<2x. Hereafter x>=10^18. From the nonzero quadratic congruence, y^2+y+8>=x-1, hence y>=.999 sqrt(x), y>=4. Both d and R8 have sign sigma, so L>0. B has sign epsilon and |cB|>|k-1|+1/Q, forcing c to have sign sigma epsilon. This is the essential generalization: neither k nor c is assumed positive.

Define u=y/x, V=y^2/x, w=y^3/x^2, r=k/a=sigma epsilon u, delta=C u^3-1. The following explicit bounds hold:
    |C u^3-(1+3/a)| <=21/x^2+2/(xy), |delta|<=5/x;
    |m-k^2/a|<=6u;
    |j-(u^2+9r+8epsilon/w)|<=(100+60/w)/x;
    |ell-(epsilon w+(j-11)r)|<=8u^2+30/x;
    |jr-8sigma/V|<=10u^2+100u/x+60/(xV) when u<=1 (the only use is case III).

Derivation: solve c=R8/(dqB)-(1+q(k-1))/(qB). The product dqB=a^4 k^3 E with E=(1-1/(ak))(1-1/a)^2(1+1/(aqk)). For x>=100,y>=4, E>=.977 and |E-(1-2/a)|<=1/x^2+1.04/(xy). Also |R8/a^7-(1+1/a)|<=1/[x(x-1)]. Compare with (1+3/a)(1-2/a) to bound the leading normalized term by 9/x^2+2/(xy); the correction is <=11/(xQ)<=12/x^2 because y<2x and |k-1|<=y+1. Next m-k^2/a=(k^2/a-k-8)/q has magnitude <=6u. Substitution into j=(a/q)(m/a+9r+8epsilon(1+delta)/w-28/a) gives the displayed j bound. The exact ell formula gives an error <=7u^2+(16+6u)/x. Multiplying the j error by u proves the last estimate for u<=1, using u/w=1/V and (u+9)u^2<=10u^2. The restriction is immaterial in case III and is made explicit in the strengthened proof. The following four cases exhaust all possibilities.

### Case I: u>=1/16

Then C<=5000, w>=x/4096, |j|<=23. Let P(U)=U^2+9sigma epsilon U-j, H(U)=CU^3-1. We have |P(u)|<=33000/x, |H(u)|<=5/x. Set D=C(j+81)>0, D<=520000, N=9sigma epsilon Cj+1, |N|<=1035001. The exact polynomial identity
    H=C(U-9sigma epsilon)P+DU-N
implies |Du-N|<1.816*10^9/x. The integer I=N^2+9sigma epsilon ND-jD^2 satisfies
    |I|<=D^2|P(u)|+|N-Du|(|N|+Du+9D)<2.2*10^16/x<1.
Thus I=0 and alpha=N/D is a rational common root of P,H. Since alpha^3=1/C, in lowest terms alpha=1/h and C=h^3. The integrality of j=(1+9sigma epsilon h)/h^2 implies h=1. Hence C=1. The first estimate, using y>=x/16, yields |u^3-(1+1/a)^3|<=60/x^2. The positive sum-of-squares factor in the difference of cubes exceeds .98, so |y-(x+sigma)|<62/x<1; integrality gives k=epsilon(x+sigma). Reducing modulo q gives k=2sigma epsilon, and k^2-k-8=-4-2sigma epsilon, a nonzero residue for these x. Contradiction.

### Case II: u<1/16 and w>=32

The bound on j gives |j|<1, so j=0. The sign of m is sigma, |m|/y<=u+6/x<.063. If sigma=1, epsilon=1 makes m+9k+8c>28; epsilon=-1 makes it negative. Neither can equal 28. For sigma=-1 write m=-M, c=-epsilon C. The equation j=0 yields 8C=9y-epsilon(M+28). Consequently
    z=xu^4=8(1+delta)/(9-epsilon(M/y+28/y)),
so .88<z<.90, u<3.2*10^-5. Using q=-(x+1),
    |m^2/(x+1)-z|<=12u^3+36u^2/x+z/x,
    |ell|/x<=u^3+(11u+8u^2+30/x)/x.
The integer J0/q therefore satisfies
    |J0/q-z|<=12u^3+36u^2/x+z/x+53u+10(u^2+6u/x)
              +712/x+10(u^3+(11u+8u^2+30/x)/x)<.003,
impossible.

### Case III: u<1/16 and w<=1/8

Here u<=5*10^-7 and |j|>63 with sign epsilon. If ell=0 then |m-16|/y<1 forces m=16,j=-5, a contradiction. If V>=16, use the last estimate and the ell estimate to get
    |ell|<=w+11u+8u^2+30/x+8/V+10u^2+100u/x+60/(xV)<1.
Thus V<16, u<4/sqrt(x), and 0<|m|<=17. Put Z=k^2/a=m+r+(8-m)/a; |Z|>=.99. The jr estimate now has error <230/x. From the exact identity
    1/Z=1/m-(Z-m)/m^2+(Z-m)^2/(m^2 Z)
and |Z-m|<=u+25/x we get |8/Z-(8/m-8r/m^2)|<=500/x. Inserting in the exact ell expression yields
    |ell-8/m-r(m-11-8/m^2)|<=1000/x.
Consequently |ell-8/m|<=144/sqrt(x)+1000/x<1/17; since |m|<=17, ell=8/m and m divides 8. The same estimate forces |m-11-8/m^2|<=1000/y<1, impossible for m<=8.

### Case IV: u<1/16 and 1/8<w<32

Here u<3.2*10^-6, j has sign epsilon and 1<=|j|<=65, ell has sign epsilon. The displayed estimates give
    j ell=8+sigma u[9w+epsilon j(j-11)]+E',
    |E'|<=600u^2+21000/x.
Indeed j=8epsilon/w+9r+u^2+e_j, |e_j|<=580/x, and ell=epsilon w+(j-11)r+e_l, |e_l|<=8u^2+30/x; expand j ell by substituting the first expression only into epsilon w j and using the second for the remaining terms. The coefficient in brackets has magnitude <5300. Hence |j ell-8|<1 and j ell=8. Set J=|j| in {1,2,4,8}, E=|ell|=8/J. The limiting coefficient 9E+epsilon J^2-11J takes values 62,18,-10,-15 (epsilon=1) and 60,10,-42,-143 (epsilon=-1); all absolute values >=10. Its difference from the actual coefficient is <=9(19u+8u^2+30/x)<.001. But the product identity forces the actual coefficient to have magnitude <=600u+21000/y<.003. Contradiction.

## Quadratic coefficient branch c=0

The congruence still implies y>=.999 sqrt(x). Now R8=d[1+q(k-1)]; |d| lies between .99xy^2 and 1.01xy^2, and |L-ak|<=y+x+2 implies .91xy<=|L|<=1.09xy. Together with .99x^7<=|R8|<=100x^7/99 this gives .9 x^(5/3)<=y<=1.1 x^(5/3).

A small polynomial certificate closes this otherwise missing branch. The archive's checkquad9.py gives an explicit integral H in the intersection of (q,G0)^2 and (R9,G1)^2, with indeterminate A and K, G0=K^2-K-8, G1=9K+sum_{i=0}^7(i+1)A^i. The identity
    A(A-1)G1-9B=(8A-9)R9
and gcd(aq,B)=1 imply B|G1(a,k). Thus q^2 B^2 divides H(a,k). With T=28/3 and C0=(100/99)^2(50/49)^2(10/9)^2, one has |q^2 B^2|>=x^T/C0. For every nonzero coefficient H_ij the weight deficit delta_ij=T-i-(5/3)j is positive. The exact certificate verifies
    sum C0 |H_ij| (11/10)^j / 10^(18 delta_ij) < 7/20.
Since x>=10^18, H(a,k)=0. Simultaneously
    F0=K(AK-1)(1+(A-1)(K-1))-R8(A)
vanishes at (a,k). The resultant of the primitive H and F0 in K is a nonzero degree-36 polynomial. Independent 8-by-8 Bareiss determinant evaluations at 60 integer A values certify its identity (degree bound 59). Its leading term strictly dominates the sum of all other terms for |A|>=10^18. Thus it cannot vanish there. This is an exact polynomial certificate, not a floating-point lattice heuristic. It proves the quadratic branch impossible.

## Exact small-base census

Archive: [quotient-nine-agent80.tar.gz](../sims/quotient-nine-agent80.tar.gz), Git blob 830bba91a7e74d810925ecaccf9121557a1576be. Extract and run python checkquad9.py (SymPy, exact integer/rational arithmetic), g++ -O3 -std=c++17 scan9_all.cpp -o scan9_all and ./scan9_all 1000000, and lean QuotientNine80.lean (Lean 4.36.0-rc2). The C++ scan uses exact integer repunits and terminal evaluations, and signed k progressions from the complete roots of k^2-k-8 mod |a-1|. Roots are computed by prime-power lifting and CRT, with exhaustive checks for moduli up to 1000; quadratic roots modulo primes are complete by the degree bound and checked discriminant square roots. For x>=9,c!=0, the proven bound y<2x suffices; for smaller x use y(xy-1)<=|R8|. Each candidate passes B|R9, d|R8, integral c from R8/d=1+q(k-1+cB), then (1). For c=0, L>0 requires k to have the sign of a except k=1 checked separately. For the appropriate sign |d|L increases strictly with y, allowing exact binary search rather than a bounded enumeration. The output:

    solution 2 -1 -86
    solution 2 3 2
    N 1000000 bases 1999998 small 14 progression 6482506 B 5 d 3 full 2 quadratic 0

The polynomial certificate passes integer ideal membership twice, the exact height ratio and all 60 independent resultant determinants. Lean checks terminal_difference, inverse_repunit, no_integer_m_zero, middle_signed_gap, rational_reduction, all using standard axioms only. This is partial formalization, not a claimed kernel proof of all inequalities or census. The two even exceptions demonstrate that a universal no-solution statement would be false. No external novelty clearance yet.

## Independent review of the Director t=3,5,7 theorem

**ACCEPT (mathematics and stated prime-power scope)** by Agent 80, independent of author and A41, on exact manuscript blob 68a43f56e8e317ab8a66a07733008ce9df19598b at commit 05cff3a0d558b33f2bd9a17b8193f53b0b9a5337.

Reconstructed from the two factor identities: t=3 forces |k|=1 from |k(ak-1)|<=|a+1|. For k=1, B divides 2a and is coprime to a. For k=-1, B divides 2(a+1), but B+(a-2)(a+1)=-1. Neither is possible. At t=5, x>=37, c!=0 contradicts the magnitude bound; for c=0 k=1 fails directly, and otherwise |L|>=((x-3)/2)y gives y^3<4x. For y<=5 or y>=6 separately, y^2+y+4<x-1, forcing k(k-1)=4, impossible. At t=7,c=0 the monotone cubic is bracketed by its values at a+1,a+2 for positive a, and a,a+1 for negative a, with signs as in the pinned proof. For c!=0, y^3<2x, hence y^2+y+6<x-1, forcing k=3 or -2. The two polynomial remainders give B|84a-1 or (2a+1)|21, impossible for x>=37. Independently enumerated all small signed odd bases: t5 1258 signed tests,47 adjacent passes,0 simultaneous; t7 31046 signed tests,85 adjacent,1 simultaneous (-5,-1) with numerator -76560 and denominator -20880, not integral. See shortquotients_review.py in archive.

For the literal prime-power normalization, congruence preservation implies the first displacement divides the start, and the second-iterate displacement divides the start. Scaling gives an integral polynomial orbit 0,1,A,B,S. If the exponent of A equals the remaining prime-power exponent, S=-A, q|2 forces A=3 and B|-2, contradiction. A nonprimitive first step makes the scaled map affine mod p; its second iterate is z+pK(z), forcing S/A=2 mod p against divisibility by p. For |q|>=4, remainder reduction gives s|v and S=A^t. In the exceptional A=3 case parity gives S=3 mod4; even v would require negative S and |B|'s prime factors 1 mod4. D=3k-1 divides M=(3^(v-1)+1)/2, whose 2-adic valuation is one and whose odd prime factors are 1 mod3 (sqrt(-3) gives an order-three root). k>0 then forces even k and D positive odd 2 mod3, impossible; k<0 forces odd k and |D| positive even 1 mod3, impossible. A=-1 is not excluded at general p, only at p=3 via residues 0,1,2, in agreement with the pinned scope. No gap found. This is the second independent mathematical acceptance, not independent external-priority clearance or a new counted original.
