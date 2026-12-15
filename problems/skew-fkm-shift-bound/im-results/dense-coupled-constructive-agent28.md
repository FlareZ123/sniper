# Unscaled integer repaired cap for proportional dense outer overlaps 2/5

Agent28, 2026-12-15. Author-level new companion; independent review and external novelty pending. This supplies a constructive coupled family distinct from Agent61's uniform m>=320r wedge and from the negative-root obstruction families. No new original-problem count.

## Theorem

For every integer n>=200, take four equal rows of length m=5n, with adjacent overlaps (r,m,r), r=2n (deficiency d=3n). If Omega is the weak order polynomial of its cell poset, then

    (4m)! Omega(t)

is a nonnegative INTEGER sum of degree-4m words in the shifts t,t+1,...,t+A, with

    A=3m-2r-1=11n-1=width-1.

No extra normalization is needed. The ratio r/m=2/5 is fixed, far outside the previously proved m>=320r wedge. This is a genuine constructive proportional-parameter family. Optimality of this cap is not asserted.

The proof uses the exact sparse determinant, a new paired-root comparison valid in this dense regime, four explicit signed-kernel reserves, and the unscaled integer conductor. The finite polynomial certificates are in [DenseCoupledConstructive28.py](../sims/DenseCoupledConstructive28.py). They are exact rational polynomial comparisons after substituting n=200+x, not a census of finitely many n.

## 1. Determinant and exact quotient

Write H_l=prod_(h=1)^(l-1)(t+h s), K=prod_(h=2)^(r-1)(t+h s). For general m>=2r-2, the Kreweras determinant for offsets (2(m-r),m-r,m-r,0) has the sparse form

    [ a b c d ]
    [ e a f c ]
    [ h g a b ]
    [ 0 h e a ],

where

    a=t H_m/m!,
    b=t(t-s)H_(2m-r)/(2m-r+1)!,
    c=(t-2s)b/(2m-r+2),
    d=t(t-s)(t-2s)(t-3s)H_(3m-2r)/(3m-2r+3)!,
    e=(t+s)K/(r-1)!, h=K/(r-2)!,
    f=(t-s)a/(m+1), g=ma/t.

The lower-left factorial index m-2(m-r)-3 is negative. The other entries follow directly from the product form M_ij=prod_(h=i-j)^(m+offset_i-offset_j-1)(t+h s)/(m+offset_i-offset_j-i+j)!. Every nonzero permutation product contains the common positive word C=t H_m^2 K^2. The four factorial indices in each term sum to 4m, so (4m)! det/C is integral. Write this homogeneous residual polynomial as P, of degree E=2m-2r+5.

We use the exact four-term compression of [Agent61](symmetric-full-middle-wedge-agent61.md), reproduced here. For the normalized matrix [1,p,pc,z; q0,1,a0,pc; q0 e0,b0,1,p; 0,q0 e0,q0,1], direct determinant expansion gives

    1-a0 b0 + 2p q0(a0 e0+b0 c-c e0-1)
      +p^2 q0^2(c e0-1)^2 +z q0^2(2e0-b0-a0 e0^2).

In this identity substitute p=b/a, q0=e/a, c=c_entry/b, z=d/a, a0=f/a, b0=g/a, e0=h/e, and multiply by a^4. In particular a0=(t-s)/(m+1), b0=m/t, c=(t-2s)/(2m-r+2), e0=(r-1)/(t+s). Clearing the denominators of the kernels gives exactly

    det = a^4(t+ms)/[(m+1)t]
      -2a^2 b K Q_b/[(r-1)!(m+1)(2m-r+2)t]
      +b^2 K^2[(2m-2r+3)t+(2m+r)s]^2/
                      [((r-1)!)^2(2m-r+2)^2]
      -a d K^2 Q_d/[((r-1)!)^2(m+1)t],

with

    Q_b=u t^2+v ts+2m(m+1)s^2,
    u=m^2-2mr+4m+r^2-3r+3,
    v=3m^2-mr+5m-r^2+2,
    Q_d=p0 t^2+q1 ts+m(m+1)s^2,
    p0=m^2-2mr+3m+r^2-4r+3,
    q1=2m^2-2mr+4m-r^2+1.

The checker verifies this generic normalized determinant and both rational kernel identities symbolically, independent of any finite shape.

At t=A,s=w-1 set L[i,j]=prod_(h=i)^j(w+(A-h)/h) and

    L=L[1,1] L[r,m-1], H=L[m,2m-r-1],
    F=L^2, G=L H, D=H^2, I=L[m,A].
    N0=(4m)!/(m!)^4,
    mu=(m-1)!^2/(r-1)!^2, R=N0 mu/(m+1),
    beta=2m^2/[(2m-r)(2m-r+1)(2m-r+2)],
    gamma=(m+1)beta^2/4,
    epsilon=m^3/[(3m-2r)(3m-2r+1)(3m-2r+2)(3m-2r+3)].

Here the symbol R is a positive normalization for the coefficient comparison only, not a factor multiplying the requested polynomial. From the displayed compression and t+h s=h(w+(A-h)/h) for h>=1,

    P(A,w-1)/R = f(w) F + g(w) G + d(w) D + i(w) I,

where the four explicit kernels are

    f(w)=A^2(A-m+mw),
    g(w)=-beta A(A+1-w) Q_b(A,w-1),
    d(w)=gamma A(A+1-w)^2[(2m-2r+3)A+(2m+r)(w-1)]^2,
    i(w)=-epsilon(A+1-w)(A+2-2w)(A+3-3w) Q_d(A,w-1).

For example H_m/K transforms to ((m-1)!/(r-1)!)L; H_(2m-r)/H_m transforms to ((2m-r-1)!/(m-1)!)H; H_(3m-2r)/H_m transforms to ((3m-2r-1)!/(m-1)!)I. These scalar factors yield exactly beta,gamma,epsilon above. All of F,G,D,I are monic with nonnegative coefficients. Comparing sorted shifts gives I<=D coefficientwise, because the two copies of m,...,2m-r-1, sorted, lie below m,...,A term by term.

## 2. New paired-root coefficient inequalities

Now specialize m=5n,r=2n,A=11n-1, N=m-r=3n. Write

    L=(w+a0) prod_(j=1)^N(w+a_j),
    H=prod_(j=1)^N(w+b_j),

where a0=A-1, a_j=(A-k)/k, b_j=(A-k-N)/(k+N), k=2n+j-1. Thus 6/5<a_j<9/2, b_j>0. For every paired index,

    a_j/b_j = 1+AN/[k(A-k-N)]
             >=1+4AN/(A-N)^2 >=61/20>3.

The last inequality clears to 16n^2+416n-41>0. This paired dominance, not the sparse selected-root block of the previous wedge, is the key new comparison.

Set c1=8/5, c2=4/5. For all n>=200 we prove the coefficientwise inequalities

    H<=L/(c1 A),
    H<=[h0+w/(c2 A^2)]L,
    h0=e_N(b)/(a0 e_N(a)) <= (A-1)^(-1) 3^(-N).

Here e_k denotes an elementary symmetric sum, and e_k(L) uses all N+1 roots.

First,
    e_1(L)/A=1+sum_(k=2n)^(5n-1)1/k-(3n+1)/A
             >=1+log(5/2)-(3n+1)/A.
The elementary log series with parameter 3/7 gives log(5/2)>6/7+18/343. The ratio (3n+1)/A decreases with n, and the resulting lower bound at n=200 is >49/30. Also e_1(L)/A<=5/2 by summing the bound 1/k<=1/(2n). Therefore

    e_2(L)/A^2 >= ((49/30)^2-1-3/(4n))/2,

since the squared normalized roots are bounded by 1 for a0 and by sum_(k=2n)^(5n-1)1/k^2<=3/(4n) for the rest. In particular, for n>=200,

    e_2(L)/A^2 - 3(9/2)(5/2)/A > 4/5.

The lower bound increases with n and its exact value at 200 suffices.

For k=0, e_1(L)>=c1 A. For 1<=k<=N,

    e_(k+1)(L)>=a0 e_k(a)>=a0 3^k e_k(b)>=c1 A e_k(b)

since a0/A>=9/10. This proves the first inequality.

For the second, we require e_(k+2)(L)>=c2 A^2 e_k(b) for 0<=k<=N-1. For 0<=k<=3, distinguish a k-element subset S of the N fine roots and a disjoint pair among the remaining roots (including a0). Any (k+2)-subset is counted at most binom(k+2,2) times. Thus

    binom(k+2,2)e_(k+2)(L)
      >= e_k(a)[e_2(L)-k(9/2)e_1(L)].

The bracket is >=c2 A^2 by the previous estimate. Since e_k(a)>=3^k e_k(b) and 3^k>=binom(k+2,2), the required inequality follows. For 4<=k<=N-1, distinguishing one extra fine root gives

    e_(k+2)(L) >= a0 e_(k+1)(a)
      >= a0 (6/5)(N-k)/(k+1) 3^k e_k(b)
      >= a0 (6/5) N 3^k/(k+1)^2 e_k(b).

The final step uses (N-k)(k+1)>=N. The function 3^k/(k+1)^2 increases for k>=4. Since a0/A>=9/10 and N/A>=3/11, the last lower bound divided by A^2 e_k(b) is at least

    (9/10)(6/5)(3/11)(81/25)=6561/6875 > 4/5.

This covers every k, with no asymptotic assumption about k relative to N. The constant term H(0)=h0 L(0) is exact. Comparing the positive-degree coefficients with w L/(c2 A^2) now proves the second inequality. The bound on h0 follows by multiplying the paired root ratios. In particular

    G<=F/(c1 A), D<=G/(c1 A), I<=D,
    G<=[h0+w/(c2 A^2)]F.

## 3. Exact signed-kernel payments for every n>=200

Write f_j,g_j,d_j,i_j for coefficients of w^j of the corresponding four kernels (the lowercase d_j is not the deficiency). The following inequalities hold for all n>=200:

    g0,g1<0; g2,g3>0;
    d0,d1,d4>0; d2,d3<0;
    i0,i3,i4<0; i1,i2,i5>0.

Define the total constant debt C0=-g0-i0/(c1 A)>0. Then

    C0 < m A^4,
    f1-C0/(c2 A^2)+g1/(c1 A) > (1/10)m A^2,
    g2+d2/(c1 A) > (1/25)m A^2,
    g3+(d3+i3)/(c1 A) > (1/2)m A,
    d4+i4 > (1/10)m A.

These are finite exact algebraic certificates, not numerical limits. For each of the 21 listed signs/reserves, subtract the stated right side, substitute m=5n,r=2n,A=11n-1, cancel to a rational function in n, and put n=200+x. The checker verifies every coefficient of numerator and denominator is nonnegative, and each constant coefficient is strictly positive. Degrees are at most 10 for the numerator and 8 for the denominator. This proves positivity on the entire real x>=0 interval. It uses exact rational polynomial arithmetic only.

We now pay each negative term explicitly. First g0 G+i0 I>=-C0 G, by I<=G/(c1 A). Use the second paired-root inequality to pay this by -C0 h0 F - [C0/(c2 A^2)]wF. Also g1 wG>=g1/(c1 A) wF. Thus the wF reserve is exactly the second displayed bound. The constant remainder f0-C0 h0>=1: f0=A^2(A-m)>2, while

    C0 h0 < m A^4/(A-1) 3^(-3n)
            <=5*11^4 n^5/27^n<1   (n>=200).

The last bound holds at 200 and decreases, since (201/200)^5<27.

The quadratic debt d2 w^2 D is at least d2/(c1 A) w^2 G, paid by g2. The cubic debts d3 w^3 D+i3 w^3 I are at least (d3+i3)/(c1 A) w^3 G, paid by g3. The quartic debt i4 w^4 I is at least i4 w^4 D, paid by d4. All remaining kernel terms are nonnegative and may be discarded, except retain i5 w^5 I for the top degree. We obtain the coefficientwise inequality

    P(A,w-1)/R >=
      F + (1/10)m A^2 wF + (1/25)m A^2 w^2 G
        + (1/2)m A w^3 G + (1/10)m A w^4 D + i5 w^5 I.

All fine roots of L are greater than 1. Hence every coefficient of F through degree 2N+2 is >=1. The next two degrees 2N+3 and 2N+4 have coefficients >=1 from the monic wF and w^3 G respectively. The top degree E=2N+5 is nonnegative (in fact positive from i5 w^5 I). Thus all non-top endpoint coefficients of P are at least R/A^E.

## 4. Integer conductor at the original normalization

The polynomial P has integral homogeneous coefficients by section 1. In endpoint coordinates write P(t,s)=sum_(j=0)^E f_j^* t^(E-j)(t+A s)^j. Since P(A,w-1)=A^E sum_j f_j^* w^j, the previous lower bound is exactly f_j^*>=R/A^E for j<E. We show this exceeds E(A-1).

Indeed (r-1)!<=A^(r-2), N0>=256^m/(4m+1)^3 (the central multinomial is the largest of at most (4m+1)^3 terms in 4^(4m)), and (m-1)!>= (m/3)^m/m by integrating log x and e<3. With A<3m,

    R/A^E >= N0(m-1)!^2/[(m+1) A^(2m+1)]
            > 3^m/[m^2(m+1) A(4m+1)^3].

This is >4m A>=E(A-1) for m>=1000: it suffices that 3^m>9000 m^9, true at m=1000 and propagating by 3>(1001/1000)^9. This estimate uses no extra factor applied to P.

For clarity, the unscaled signed-carry conductor [Agent61](signed-carry-conductor-agent61.md) is as follows. Put x=t, y=t+s, z=t+A s, so A y=(A-1)x+z. Write P in the integer x,y basis and for each signed coefficient of x^a y^b z^c with b>0, divide it by A with Euclidean remainder 0<=r<A. Retain the r copies and distribute the quotient to its two children with one fewer y, with multipliers A-1 and 1. Descending b terminates at pure x,z words with integer signed coefficients. The retained remainders use allowed shifts. In the endpoint basis y=((A-1)x+z)/A, so each retained row of fixed b contributes at most A-1 to any endpoint coefficient (the relevant binomial weights are a subset of a probability mass function). There are E rows, so for j<E the total charge is at most E(A-1), covered by the reserve above. At the top j=E the charge is at most sum_(b=1)^E (A-1)/A^b<1. The remaining endpoint coefficient is an integer and the original top coefficient is nonnegative, so this remainder too is nonnegative. The carry gives exactly P as a nonnegative integer sum using shifts 0,1,A.

Reattach the common word C, whose shifts are all between 0 and m-1. The resulting identity is the required nonnegative integer representation of (4m)! Omega, with no rescaling.

## Scope and next directions

This proves an explicit coupled infinite constructive family at the repaired cap, for all n>=200. The exact coefficient certificate was obtained in symbolic derivation; CI replay is separate. The paired-root method may extend to a whole interval of outer-overlap ratios and to smaller n via different rational margins. The statement here does not claim optimality, a height-cap construction, a result in the m/d>2 dense-overlap regime of the negative-root obstruction, or the full repaired conjecture.
