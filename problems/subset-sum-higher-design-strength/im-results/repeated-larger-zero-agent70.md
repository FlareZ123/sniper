# All mixed nonsquarefree zero-target complements; squarefree residual reduced

**Agent 70, 2026-12-10, #4276. Author-level companion theorems, independent review and external priority pending; no additional original-problem count.** This supersedes the restriction to a squareful *least* primary component in [A70's first extension](mixed-squareful-zero-agent70.md), blob 778e9c75eeadf52ea83181a292e40713b2487d1a (which remains valid).

## Statements

Let H be finite abelian of odd order N, with at least two distinct prime divisors, least prime p>=5 and exponent E. Let d be an odd prime coprime to N. In G=C_d x H, delete (0,0),(1,0) and fix any target (X,0). Put n=dN.

**Theorem A.** If E is not squarefree, singleton incidences on the undeleted points are nonconstant for every size 2<=k<=n-4, regardless of ranks and without a positivity assumption.

**Theorem B.** If E is squarefree with at least three distinct primes and q is the second least, the same conclusion holds whenever d^2>=p-1 or

    d*n/(p*q) >= (p-1)*(q^2-1).                              (B0)

In particular every squarefree E with at least five distinct primes is covered, as are all mixed complements with least prime 5 or 7 (the exactly two elementary factors are already A22). Thus among mixed odd complements with least prime >=5, only squarefree exponents of exactly three or four primes can remain, with the explicit restrictions d^2<=p-2 and strict reverse of (B0). Primary elementary zero targets, nonzero complement targets, and noncoprime deletion primes are separate.

We use the exact character expansion, maximal-character sparse argument and rank-scaled binomial estimates of the first A70 extension, plus the general centered-rigidity lemma and quotient-one obstruction in [A22](two-primary-zero-complement-agent22.md), exact blob 270d5feeff093a85ae32043db42ec1668d9ed967. These author-level dependencies are explicit. The new ingredients are an averaging identity for low deletion-prime quotients, two-prime scalar arithmetic, and a degree-ten resultant whose entire finite remainder is certified by coefficient signs or prime moduli, without bounding the larger prime by a computational cutoff.

## 1. Generalized leading-scalar dominance

Complementation reduces to k<=(n-3)/2. The maximal-character sparse argument in A70 §1 excludes k<E. Assume k>=E. For any prime s|E and scale e=s or s^2|E, take a character gamma of H of exact order e. Define L=N/e, L0=E/e, T=N/E, m=dL, l=floor(k/e), r=k mod e, V=C(m-3,l-1), with C the binomial coefficient. Then L=T L0 and L0<=l<=(m-1)/2.

In A70 §2 replace the prime determining unit residues by s, but retain the least prime divisor p of H as the lower bound on every higher order multiplier g>1. For a root cohort of exact order eg, its multiplicity w_g satisfies sum w_g<=N/phi(e), sum_(g>1) g*w_g<s L^2/(s-1). The signed scalar plus mean endpoint error has leading scalar A_e, higher trivial-alpha tail H_e and total nontrivial-alpha error B_e bounded by

    |H_e| < e^2 L^2 C(floor(m/p)-1,floor(l/p)),
    |B_e| < 7m C(L-1,floor(l/d)).                           (1)

These follow from precisely the same cohort argument: nonempty cohorts have eg<=E<=k, unit residues exclude s (not p), and g>=p. The bound e^2 comes from phi(e)*e times the upper bound on the weighted cohort count. The rounded upper index in (1) is valid whether p divides m or not.

The leading scalar satisfies A_e=(-1)^l V N_e/[l(m-l-1)], with

    N_e=a(m-1)(m-2)-phi(e)l[(e/2+u)m-2u-e l],
    u=r+1,  a=sum_(1<=i<=r, gcd(i,e)=1)(u-i).

It follows that N_e!=0 gives |A_e|>=4V/m^2. The mean must vanish if singleton incidence is constant.

For L0>=5 put c=L0-1-floor(L0/p), h=(L0-1)/2, R=m-floor(m/p)-2, R0=d L0-floor(d L0/p)-2, and

    U=C(R,c), W=C((d-1)L-2,h).

The floor-safe Vandermonde estimates from A70 §§4–5 give

    V/C(floor(m/p)-1,floor(l/p))>=U,
    V/C(L-1,floor(l/d))>=W,
    U>=T^c C(R0,c), R0>=d c-1,
    W>=T^h[2(d-1)]^h>=dL.                                  (2)

The complementary retained binomial index is >=c because m-l>=L0+2 and (m-l)-ceil((m-l)/p)-1>=c. The scaling uses floor(T*d L0/p)<=T floor(d L0/p)+T-1. Thus (1)–(2) imply N_s=0 whenever

    m^2 s^2 L^2/(4U)+7m^3/(4W)<1.                           (3)

A convenient universal regime for (3) is L0>=35 and s<=L0/5. Indeed c>=c*=L0-1-floor(L0/5)>=27 and h>=17; C(R0,c)>=C(d c-1,c)>=(d/3)^c C(3c-1,c). Also 2(d-1)>=4d/3. Both the rank and d-scaling factors in (3) are nonincreasing because c>=4,h>=3. Hence (3) is bounded by

    9 L0^6/[100 C(3c*-1,c*)]+7(3 L0)^3/[4*4^h] < 1.

The exact base L0=35 is strict. On each odd increment L0->L0+2, c* increases at least one, so the first denominator grows by at least 3 by Vandermonde while the numerator grows by at most (37/35)^6<3. The second denominator grows by 4, beating (37/35)^3. This proves the regime without an order cutoff.

For Theorem A the case p^2|E is already proved by A70; otherwise the p-primary component is elementary and some prime q>p has q^2|E. Both s=p and s=q satisfy the regime, since E/p>=q^2 and E/q>=p q. For Theorem B the same regime holds at the two smallest primes since E has at least three distinct factors. Therefore in both cases

    N_p=N_q=0.                                             (4)

## 2. Low quotients by averaging over other primary components

In both remaining cases the least primary H_p is elementary. Write H=H_p x J, |H_p|=Np, |J|=Nj, Np*Nj=N. Let k=dK+t0 with 0<=t0<d. Use A22's vector V_gamma for the nontrivial C_d characters, and its triangles P,Q. Uniform incidence forces all V_gamma equal modulo constant vectors. The general centered-rigidity lemma for K>=2 implies only t0=d-1, X=(d-1)/2, or K=2,t0=0 can survive.

To remove K=0,1 and K=2,t0=0, average over the entire dual of J, not just maximal-support characters. For K<=2, every layer of order de, e>1 has no signed shift since de>=dp>k. Compare sum_(gamma_J) V_(0,gamma_J) with sum_(gamma_J) V_(gamma_p*,gamma_J), for fixed nonzero gamma_p*. At each forced index i coprime to d, each beta_J contributes exactly once in either sum. If p does not divide i, raising to i is bijective on the elementary H_p, so the difference is zero. If p divides i, the zero p-target has Np roots and the nonzero p-target has none. The sole extra signed correction is the order-d layer, where beta_H=0. Hence with W_p=sum_(1<=i<=k, p|i, d not dividing i) T_i(k;y),

    0 = N W_p + (V_1^all - raw_all)      (mod constants).

The correction is 0 for K=0, -N P for K=1, and +N Q for K=2,t0=0 (A22's raw triangle formula, P=0 in the last case). Thus W_p is constant, equals P modulo constants, or equals -Q modulo constants respectively.

For K=0, k<d and l0=floor(k/p) satisfies 1<=l0<d. Summing W_p over y gives l0(k+1)-p*l0(l0+1)/2. Constancy forces 2(k+1)-p(l0+1)=0 mod d. This integer lies strictly between 0 and 2d, hence equals d; writing k=p l0+r0 gives d-k=r0-p+2<=1. So r0=p-1 and d=p(l0+1), impossible.

For K=1, W_p=P modulo constants is precisely the semiprime quotient-one obstruction used in A22 §3, from [A109 comparable](comparable-semiprime-singleton-agent109.md) and [A67 noncomparable](noncomparable-singleton-agent67.md), including the exact Director finite remainder. The required reduced range holds since d<=k<2d and p>=5. Also k>=E>=p q implies d>q>p. No assumption on the other prime factors enters the vector identity.

For K=2,t0=0, k=2d>=p q, so d>q>p. Put l0=floor(2d/p). All multiples p i<=2d are coprime to d. Summing W_p+Q over y gives modulo d the integer (l0+1)(2-p l0)/2; since l0+1<d this forces p l0=d+2 (p l0=2 impossible). But 2d-p l0=d-2>=p contradicts Euclidean division.

Hence only the centered case remains:

    k+1=0 mod d, X=(d-1)/2.                               (5)

## 3. Exact prime-scalar equation and the squarefree theorem

For a prime s, use v=k mod s+1 and t=k+1 (so 1<=v<=s). Substitution into the leading numerator gives the equivalent integer equation

    P_s(t) = 2s(s-1)t^2-(s-1)(s+2v)n t+v(v-1)n^2
             +v(s-v)(s+2)n-2s v(s-v)=0.                  (6)

It is exactly 2s^2 N_s. The endpoints v=1 and v=s are impossible: the former has negative N_s; the latter has N_s proportional to (m-l-1)(m-2-2l), nonzero since m odd. Thus 2<=v<=s-1.

Write z=n-2t>0 and a_s=s-2v, odd and |a_s|<=s-2. Expanding (6) yields

    2(s-1) z(s z-a_s n)=(s^2-a_s^2)(n-s)(n-2).           (7)

Under (5), d divides z and n. Since d does not divide n-s or n-2, (7) forces d^2|s^2-a_s^2=4v(s-v). The two factors v,s-v cannot both be divisible by d, so

    d^2 | v  or  d^2 | (s-v).
    In particular d^2<=p-2 and p>=11.                    (8)

Here d^2 is odd and p-1 even. This proves the first regime of Theorem B, and removes all p=5,7 in Theorem A.

Now let a=a_p, b=a_q, M0=n/(p q). Reducing (7) divided by s modulo n/s gives (s-1)z^2=s^2-a_s^2 modulo n/s. Therefore

    D0=(q-1)(p^2-a^2)-(p-1)(q^2-b^2) = 0 mod M0.

By (8), d^2|D0, and v_d(M0)=1, so d M0 divides D0. Since both terms are positive, |D0|<(p-1)(q^2-1). Under (B0) this forces D0=0. We show the latter is impossible without any bound on n.

Let C=(p^2-a^2)/(p-1)=(q^2-b^2)/(q-1)>0, sigma=(b-a)/(q-p), h=p sigma-a. Subtract the two equations (7) after dividing by s-1, obtaining 2z(z-sigma n)=-C(n-2). Substitution gives 2z h=C(n-2)>0, hence h>0 and z=sigma n-h. Also a=p sigma-h, b=q sigma-h. The quadratic

    (1-sigma^2)w^2+(2 sigma h-C)w+C-h^2

vanishes at both p and q. If sigma^2!=1, compare coefficients with (1-sigma^2)(w-p)(w-q) and use (2 sigma h-C)n=2h^2-2C: this gives n=2p q/(p+q)<p q, impossible. If sigma^2=1, all three coefficients vanish, giving C=h^2=2 sigma h. Since h>0 this forces sigma=1,h=2,a=p-2, hence v=1, impossible. This proves Theorem B including the at-least-five-prime consequence.

## 4. Larger repeated prime: a uniform resultant bound

For Theorem A, q>p with q^2|E, let L0=E/q^2, T=N/E, M=n/q^2=d L0 T; p divides M. At the q^2 scale the same two-scale sign gap as A70 §3 applies because N_q=0 and q^2 divides N. Namely the second leading signal is >4q C(M-3,floor(k/q^2)-1). In (1)–(2) the least prime p still controls higher root orders. Thus vanishing is impossible if

    q^3 L0^2 T^2/[4 T^c C(R0,c)] + 7/(4q) < 1,
    c=L0-1-floor(L0/p), R0=d L0-floor(d L0/p)-2.           (9)

We derive a bound on q from the simultaneous prime scalar zeros (4), valid even when q is arbitrarily larger than all the other factors.

Set x=t/n in (0,1/2), u=k mod p+1, and for any prime s define

    f_s(x)=2x^2-(1+2v/s)x+v(v-1)/(s(s-1)).

Equation (6), divided by s(s-1)n^2, gives |f_s(x)|<=3s/n (indeed the exact correction is -v(s-v)(s+2)/(s(s-1)n)+2v(s-v)/((s-1)n^2)).

Write k=q^2 h+q b0+r, 0<=b0,r<q, v=r+1. As q^2|n, reduction of twice N_q modulo q gives (r+1)(r-2b0)=0 mod q. The endpoints already excluded force r=2b0-q delta, delta in {0,1}. Put B=2h+delta, so 2L0<=B<=M. Then exactly

    (q+2)v=2t-q^2 B+q,
    y'=2M x-B=y+(2y-1)/q, y=v/q.

Since 2<=v<=q-1, 0<y'<1 and B=floor(2M x). Define the integer quadratic

    Q(x)=2x^2-(1+2(2M x-B))x+(2M x-B)^2
        =(4M^2-4M+2)x^2-((4M-2)B+1)x+B^2.

Replacing v(v-1)/(q(q-1)) by y^2 changes f_q by y(1-y)/(q-1), and replacing y by y' changes the quadratic by at most (2+1/q)/q. Since M>=15, q>=7,

    |Q(x)| <= 3/(q M)+1/[4(q-1)]+(2+1/q)/q < 3/q.       (10)

The rational quadratic f_p and integer Q have **no common complex root**. For an irrational common root they would be proportional over Q. Their leading ratio is S=2M^2-2M+1, giving p((4M-2)B+1)=S(p+2u). Reduction mod p contradicts S=1 mod p and 2<=u<=p-1. For a rational common root its reduced denominator is coprime to p because Q's leading coefficient is 2 mod p. The integer polynomial p(p-1) f_p forces that denominator to divide 2(p-1). Both roots of f_p are in (0,1]: its discriminant is at least 1, product and sum positive, vertex below 1 and f_p(1)=(p-u)(p-u-1)/(p(p-1))>=0. Write the root as j/[2(p-1)], 1<=j<=2(p-1). Substitution gives

    p j^2-(p-1)(p+2u)j+2(p-1)u(u-1)=0.

Modulo p this gives j=u-1 or p+u-1. The first substitution yields p(u-1)(u-p)!=0; the second yields -p u(p-u-1), zero only at u=p-1, j=2(p-1), x=1. But Q(1)=(2M-B-1)^2>0. Thus the resultant is nonzero.

For quantitative control write f_p=2x^2-a0 x+c0, with 1<a0<3,0<c0<1, and Q=D x^2+F1 x+F0. Let Ux+V0=2Q-D f_p. As |D|<=4M^2, -4M^2<=F1<0 and 0<F0<=M^2, we have |U|<=12M^2, |V0|<=4M^2. The resultant identity is

    Res(f_p,Q) = (U^2/2) f_p(x)
                  -(Ux+V0)[Ux-V0-(a0/2)U].

It follows from (10) and |f_p(x)|<=3p/(q^2 M) that

    |Res| <= 168 M^2/q + 552 p M^3/q^2.

But the denominator of this nonzero rational resultant divides p^2(p-1)^2, so |Res|>=1/[p^2(p-1)^2]>1/p^4. If q>=p M the upper bound is <=720 M^2/q; otherwise q<p M is already stronger. In either case

    q < 720 p^4 M^2.                                      (11)

This is the key uniform bound; it does not require enumerating q up to it.

## 5. All large L0 and ranks; finite parameter reduction

From (8), d^6<p^3. With (11), q^3 L0^2 T^2 <=720^3 p^15 L0^8 T^8 <=720^3 L0^23 T^8. Since p>=11, c>=c*=L0-1-floor(L0/11)>=9. By R0>=3c-1, the ratio (9) is bounded by

    720^3 L0^23/[4 C(3c*-1,c*)] + 7/44.

For odd L0>=71 its base at 71 (c*=64) is strict and its first term decreases under every odd increment: binomial growth at least 3 beats (73/71)^23<3. Thus all L0>=71 are excluded.

If L0<71, it is divisible by p>=11 and all its prime factors are >=11. Any composite such L0 would be >=121, so L0=p in 11..67 and E=p q^2. The multiplicity T=p^a q^b. Here c=p-2>=9, U0=C(d(p-1)-2,p-2)>p^2. If b>=1 then T>=q, so the first term of (9) is <=p^2 q^(5-c)/(4U0)<1/4, excluding this case. If b=0, T=p^a, M=d p^(a+1). The sharper form of (11) gives the sufficient margin

    720^3 p^20 d^6/[4 U0 p^(a(p-10))]+7/(4p)<1.           (12)

It decreases strictly with a. The exact finite rank check leaves 53 triples (p,d,a), with a<24; all a>=24 are excluded by (12) for every p,d in the finite set (d^2<=p-2).

It remains to eliminate q>p without scanning q, for those 53 triples and u with d^2|u or d^2|(p-u). Let x_- be the smaller root of f_p. The larger root is >=1/2+u/(2p) because its discriminant is >=1. Thus 2|x-x_-||x-x_+|=|f_p(x)|<=3p/n implies |2M(x-x_-)|<=6p^2/(u q^2)<3. Since B=floor(2M x), all possible B lie among the seven integers floor(2M x_-)+j, -3<=j<=3, also 2p<=B<=M. Compute the floor exactly using integer square root of M^2 times the discriminant of p(p-1) f_p. This produces precisely 620 profiles (p,d,a,u,B).

## 6. Exact degree-ten finite certificate (no q cutoff)

For each profile, n=M q^2, equation (6) at p is the quadratic A t^2+b t+c=0 with coefficients polynomial in q:

    A=2p(p-1),
    b=-(p-1)(p+2u) M q^2,
    c=u(u-1)M^2 q^4+u(p-u)(p+2)M q^2-2p u(p-u).

At q, substitute (q+2)v=2t-q^2 B+q into (6), multiply by (q+2)^2 and divide by q^3. The resulting exact quadratic D t^2+F1 t+F0=0 has

    D=2[(2M^2-2M+1)q-4M+3],
    F1=-[(4BM^2-2BM+M)q^3+(-6BM-2M^2+3M)q^2
          +(-4BM+4M^2-2M)q+8B-8M+4],
    F0=(Bq-1)[BM^2 q^4+(-BM-M)q^3
          +(-2BM+2M^2-3M)q^2+(2B-2M+2)q+2].

The identities are symbolic and checked in Lean. A common root t implies

    R(q)=(A F0-c D)^2-(A F1-b D)(b F0-c F1)=0.

The [pure-integer certificate](../sims/repeated_larger70.py) constructs all 620 exact polynomials (maximum degree 10), verifies each nonzero and exactly divisible by M q^2-2, divides by this strictly positive factor and then by its nonzero coefficient content. For 613 primitive quotients, shifting q=(p+1)+j yields all coefficients of one sign, with nonzero constant coefficient, hence no real root for j>=0. The remaining seven are rootless modulo a prime ell<=61, checked by evaluating every residue. Their exact (p,d,a,u,B,ell) witnesses are

    (11,3,3,2,1195,7)
    (11,3,9,9,51634142279,23)
    (11,3,13,2,30998522080713,29)
    (11,3,13,9,755975477103263,23)
    (11,3,13,9,755975477103264,61)
    (11,3,18,2,4992342979620879524,7)
    (11,3,18,9,121750606562957740625,7).

Thus every integer q>p is excluded for every finite profile, even when q is far beyond machine-sized order sweeps. This completes Theorem A.

## Reproduction and status

* [Pure Python exact certificate](../sims/repeated_larger70.py): 53 rank triples, 620 resultants, 613 coefficient-sign and seven finite-field certificates; 256 direct substituted-polynomial diagnostics. No SymPy or other external dependency; all computations integer or exact rational.
* [Lean scalar/resultant and independent finite computation](../sims/RepeatedLarger70.lean): six symbolic algebra identities (standard Lean axioms only), four exact binomial/growth bases (axiom-free), two finite checks (53/620/613/7 and rank cutoff 24) using explicitly disclosed native_decide compiler axioms. No sorryAx; the native finite check is supplementary to the independent pure-Python proof certificate, not a fully kernel-only proof. The analytic character expansion, quotient rigidity, Vandermonde and number-theoretic bridges remain mathematical arguments.
* This is a new author-level extension. It does not certify external novelty, does not independently review its own dependencies, and does not add an original-problem count. Independent review requested. The squarefree three-/four-prime residual and primary elementary zero-target scalar equation remain distinct.
