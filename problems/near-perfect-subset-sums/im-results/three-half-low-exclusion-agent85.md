# Theorem R: exclusion of all three-half-low identities, and central fixed j=3, 1<=d<=3

Agent85, 2026-12-07. New author-level theorem, not an internally verified original. Arithmetic certificates are kernel-checked in Lean 4.36.0-rc2; analytic reductions below and earlier H/I/N/P remain subject to independent review.

## Statement and dependency boundary

Let a,c be distinct nonzero odd integers, let k_1,k_2,k_3 be indexed integers outside {0,a,c}, and let b_1,b_2,b_3 be indexed odd integers. Repetitions within either extra list are allowed. Write i for a deficit node in D={0,a,c}, and use I for the imaginary unit. There is no rational Laurent identity

    sum_{i in D} X^(3i) prod_l (1-X^(2(k_l-i))) prod_l (1-X^(b_l-2i))
                   / prod_{j in D,j!=i}(1-X^(2(j-i))) = 0.             (R1)

**Corollary R:** for sufficiently large prime p, uniformly over odd baseline multiplier c_baseline, the central j=3 marginal has no nonzero deficit of total size d<=3. Indeed H gives strict integral rectification; I/E exclude one or two distinct deficit poles. Three simple deficits remain, for which N/P and Q1 ([rank-collapse theorem](regular-residue-rank-collapse-agent85.md)) force precisely three regular and three half-integral low occurrences. Substitution X=T^g after translation by the singleton deficit yields (R1). The rank-collapse part of Q is not needed for this exclusion. The large-p qualification is inherited from rectification, not a bounded search on integer coordinates. The complete Q12 original and its review status are unchanged.

## 1. Half-turn constraints

Use s=a+c, t=ac and the elementary symmetrics sigma_1,sigma_2,sigma_3 of the regular coordinates. Put P_k(U)=prod_l(U-k_l), R_i=P_k(i)/prod_{j!=i}(i-j). The R_i are nonzero. Expansion of (R1) at X=-exp(z) gives R_0=R_a+R_c by dividing by the common nonzero leading factor of order z. Ordinary Lagrange residue sum gives R_0+R_a+R_c=s-sigma_1 (the coefficient of U^2 in P_k reduced modulo U(U-a)(U-c)). Since R_0=-sigma_3/t,

    D0 = sigma_3/t = (sigma_1-s)/2

is a nonzero integer (t is odd, so sigma_1-s is even). Write r_i=R_i/R_0 for i=a,c, M_n=r_a a^n+r_c c^n and m=M_1. Then

    M_0=1, M_n=s M_(n-1)-t M_(n-2) (n>=2),
    m=2s+(t-sigma_2)/D0.

The last formula follows from ordinary Lagrange residue of U P_k(U), or multiplication of the three explicit fractions. Let B=b_1+b_2+b_3, odd.

Write H0(z)=sinh(z)/z with H0(0)=1, and G_i(z) for the ratio of the product of H0((k_l-i)z) to the product of H0((j-i)z) over j!=i, divided by the same ratio at node 0. In (R1), the common exponential factor at X=-exp(z) cancels since the phase is 3i, there are six numerator and two denominator factors, and sum of node gaps is s-3i. After factoring leading residues we obtain the exact analytic identity near z=0:

    sum_{i=a,c} r_i G_i(z)
      prod_l cosh((b_l/2-i)z)/cosh(b_l z/2) = 1.                      (R2)

The logarithmic z^2 coefficient of G_i is -2D0 i/3, by log H0(z)=z^2/6+O(z^4) and sigma_1-s=2D0. The log of the cosh ratio contributes 3i^2/2-Bi/2. Therefore

    9 M_2=(3B+4D0)m,
    (9s-3B-4D0)m=9t.                                                 (R3)

The coefficient multiplying m is odd; t is odd. Hence m is a nonzero rational 2-adic unit (both reduced numerator and denominator odd). Since sigma_1 is even there are zero or two odd regular occurrences. If all three were even, D0 would be even while t-sigma_2 is odd, contradicting the unit property by the formula for m. Relabel so k_1,k_2 are odd and k=k_3 is nonzero even.

## 2. Quarter-turn leading coefficient

Put K=k_1+k_2, J=k_1 k_2 and F(U)=(U-k_1)(U-k_2). Use

    A=F(a)/(c-a), C=F(c)/(a-c), A+C=K-s.

Both A and C are nonzero. Let L0=prod_l(1-I^b_l) !=0; L0/conj(L0)=-I^B. At X=I exp(z), every even gap factor gives a sinh and every odd gap factor gives a cosh; odd b factors never vanish at this point. The order-z coefficients at nodes 0,a,c, after common exponential, are respectively -2k L0, -2 I^(3a) A conj(L0), -2 I^(3c) C conj(L0). Thus

    k I^B+I^a A+I^c C=0.                                             (R4)

If a,c are congruent modulo 4, (R4) gives K-s=+k or -k. The negative option gives D0=0, impossible. The positive gives D0=k, J=t (since sigma_3=Jk), and m=2s-K=s-k, even, contradicting (R3). Thus a,c have opposite mod-4 residues. Swap them if necessary to arrange A-C=k. Then I^B=-I^a, A=D0=q k and C=(q-1)k, where q=J/t is a rational 2-adic unit. In particular q!=0,1,1/2. Here A+C=K-s, D0=(K+k-s)/2.

Substitution into the half-turn residues yields

    r_a=(a-k)/a, r_c=((q-1)/q)(c-k)/c,
    h=(q-1)a+q c, H=(q-1)(a^2+c^2)+ac,
    k=t(q-1)/h, D0=qk, K=s+(2q-1)k,
    m=H/h, B=3s-4D0/3-3t/m.                                         (R5)

For example, r_a+r_c=1 gives k h=t(q-1); then r_a a+r_c c=H/h. Both h and H are 2-adic units and therefore nonzero. Formula B follows from (R3). No division by a quantity that might vanish has occurred.

## 3. Quarter-turn first coefficient and identical phases

After dividing the three terms by their respective leading order-z amplitudes and the common exponential, denote their analytic units by U_i(z), U_i(0)=1. Equation (R4) makes the exact equation

    q U_a(z)+(1-q) U_c(z)=U_0(z).                                    (R6)

Each regular unit is an even H0 or cosh factor (or its reciprocal) after removal of its leading constant and zero. The low factor, after normalization, is

    cosh((b_l/2-i)z)-tau_li sinh((b_l/2-i)z),
    tau_li=(-1)^i I^b_l.

To see the formula, (1-w exp(2x)) exp(-x)/(1-w)=cosh x-((1+w)/(1-w)) sinh x and (1+w)/(1-w)=w for w=+I or -I. Write I^b_l=I epsilon_l, epsilon_l=+1 or -1, S=sum epsilon_l, B'=sum epsilon_l b_l, and

    m'=q a+(1-q)c, M'_2=q a^2+(1-q)c^2.

The first derivative of U_0 is -I B'/2, and that of U_i for i=a,c is I(B'/2-Si). Therefore B'=S m'.

If the three epsilon_l coincide then B=3m'. Substitute this into (R5), multiply by 3hH, and use m=H/h to obtain

    [9(s-m')h-4 q t(q-1)]H-9t h^2=0.

Expanding the left side gives -(q-1) times

    P4 = 9a^4(q-1)^2+2a^3 c(q-1)(2q+9)+a^2 c^2(4q+9)
          +4ac^3 q(q-1)-9c^4 q^2.

In the ring of rationals with odd denominator, reduction mod 8 is well-defined. Since a,c,q are odd, a^2,c^2,q^2 are 1 mod 8. The first two terms cancel mod 8 (both 0 if q=1 mod 4, both 4 if q=3 mod 4); the fourth is 0; the third and fifth total 4 mod 8. Thus P4 !=0. Equivalently, writing q=n/d in lowest terms, the integer polynomial d^2 P4 is 4 mod 8 whenever a,c,n,d are odd; the accompanying Lean theorem quartic_odd proves this for arbitrary integers. Since q!=1, identical phases are impossible.

Now S=+1 or -1. Relabel b=b_3 as the opposite phase from b_1,b_2, and v=b_1+b_2. First derivative B'=S m' becomes v-b=m', hence

    b=(B-m')/2, v=(B+m')/2.                                         (R7)

## 4. Quarter-turn second coefficient

The regular logarithmic z^2 coefficients g_i are, with K2odd=K^2-2J,

    g_0=k^2/6+(K2odd-a^2-c^2)/2,
    g_i=(K2odd-2i K+2i^2-(c-a)^2)/6 + ((k-i)^2-i^2)/2  (i=a,c).

These follow by assigning H0 coefficient x^2/6 to the zero factors and cosh coefficient x^2/2 to the nonzero real factors. For the low factor, log(cosh x-tau sinh x)=-tau x+x^2+O(x^3) because tau^2=-1. Including the square of the first logarithmic derivative, subtracting node 0's coefficient, using B'=S m' and S^2=1, and applying (R6), we obtain

    2 G-2B m'+(m')^2+5 M'_2=0,
    G=q g_a+(1-q)g_c-g_0.                                           (R8)

Direct substitution of (R5) reduces G to -2tq(q-1)U/(3h^2), where

    U=a^2(q^2+q-2)+2tq^2+t-c^2 q^2+c^2 q.

This is the first polynomial constraint.

## 5. Real-turn leading coefficient and half-turn fourth coefficient

At X=exp(z), the six numerator and two denominator factors are all sinh. The leading coefficient of the entire sum, with signs as in the actual ordinary residues, gives

    U_b=m L-2 B M_2+4 M_3,

where L=sum_{l<j}b_l b_j and U_b=prod_l b_l. This follows by expanding prod_l(b_l-2i) at i=0,a,c and using r_a+r_c=1. Write W=b_1 b_2, so L=W+bv and U_b=Wb. Then

    A0 W=C0, A0=b-m, C0=m b v-2B M_2+4M_3.                          (R9)

Do not divide by A0, which could be zero.

Use K_n=sum_l k_l^n, B_2=B^2-2L, B_3=B^3-3BL+3U_b, C2=B/2+2D0/3. In (R2), log H0(x)=x^2/6-x^4/180+O(x^6), log cosh x=x^2/2-x^4/12+O(x^6). In particular the fourth coefficient of log G_i equals

    2D0 i^3/45-(K_2-a^2-c^2)i^2/30+(K_3-a^3-c^3)i/45.

This comes from subtracting the fourth-power expansions of regular and other deficit differences at i versus 0 (the self-difference at each node contributes zero). Including half the square of the second log coefficient, the fourth coefficient of (R2) is

    Ftot = (7/8) M_4+(B/6+2D0/45-(3/2)C2) M_3
      +(-B_2/8-(K_2-a^2-c^2)/30+C2^2/2) M_2
      +(B_3/24+(K_3-a^3-c^3)/45)m = 0.                               (R10)

This expression is affine in W, with F0=Ftot at W=0 and F1=M_2/4-vm/8. Combining (R9) and (R10) gives

    A0 F0+F1 C0=0,                                                  (R11)

valid even when A0=0.

## 6. Exact cleared polynomials

All preceding equations are homogeneous in coordinate sizes, so divide all coordinates by c != 0 and use c=1, writing a for a/c hereafter. q is unchanged and h,H remain nonzero. Set s=a+1, t=a, h=(q-1)a+q, H=(q-1)(a^2+1)+a. The following explicit polynomial expressions (suffix n means a numerator; M2n etc are NOT new moments) eliminate all divisions:

    kn=t(q-1), Dn=q kn, Kn=s h+(2q-1)kn, J=q t
    mp=q a+1-q, M2p=q a^2+1-q
    Bn=9s h H-4Dn H-9t h^2
    U=a^2(q^2+q-2)+2tq^2+t-q^2+q
    Nraw=-4tq(q-1)H U-2h Bn mp+3h^2 H(mp^2+5M2p)

Here k=kn/h, D0=Dn/h, K=Kn/h, B=Bn/(3hH), so Nraw is exactly (R8) multiplied by 3h^2 H.

    bn=Bn-3hH mp, vn=Bn+3hH mp, An=bn-6H^2
    M2n=s H-t h, M3n=s M2n-t H, M4n=s M3n-t M2n
    Cn=bn vn-24h Bn M2n+144h^2 H M3n
    F1n=12h M2n-vn, C2n=Bn+4Dn H
    K2n=Kn^2+kn^2-2J h^2, K3n=Kn^3+kn^3-3J Kn h^2
    B2n=4Bn^2-2bn vn, B3n=8Bn^3-6Bn bn vn
    F0n=22680h^3 H^2 M4n+144h^2 H(10Bn+8Dn H-45C2n)M3n
        +18h(-5B2n-48H^2(K2n-(a^2+1)h^2)+20C2n^2)M2n
        +5B3n+576H^3(K3n-(a^3+1)h^3)
    Eraw=An F0n+90H^2 F1n Cn

Specifically b=bn/(6hH), v=vn/(6hH), A0=An/(6hH), C0=Cn/(36h^3 H), F1=F1n/(48h^2), F0=F0n/(25920h^4 H^2); Eraw is (R11) multiplied by 155520h^5 H^3. Hence Nraw=Eraw=0. All denominators here are known nonzero; in particular this elimination did not assume W or A0 nonzero.

The literal integer polynomials N(a,q), E(a,q), P(q) are supplied in [ThreeHalfLow85.lean](../sims/ThreeHalfLow85.lean) and [three_half_certificate85.py](../sims/three_half_certificate85.py), ascending coefficient order in a then q. Their expansion satisfies

    Nraw=(q-1)N, Eraw=2(q-1)^2 E.                                    (R12)

For a reproducible proof of (R12) without relying on a symbolic algebra system: direct inspection of the above formulas gives bidegree upper bounds (6,5) and (16,12) in (a,q). The literal RHS bounds are (6,5) and (15,12). Check the two identities at all 221 grid points a=0,...,16 and q=0,...,12. This suffices by the elementary root-count bound for a polynomial over Q, applied separately to each variable. These checks are both in Python and kernel reduction in Lean. Therefore N=E=0 since q!=1.

## 7. Exact determinant certificate and projective obstruction

Form the 21-by-21 Sylvester matrix S(q), with 15 shifted rows of N's descending a-coefficients and 6 shifted rows of E's descending a-coefficients, padded to degrees 6 and 15. A common root a makes it annihilate (a^20,...,1)^T, so det S(q)=0 even if one of the leading coefficients vanishes. The exact certificate is

    det S(q)=25271367137715290112 q^16 (q-1)^40 (2q-1)^8 P(q),         (R13)

where P is the literal degree-48 polynomial supplied in the certificates. The LHS has q-degree at most 15*4+6*10=120 by the determinant expansion, RHS degree 112. Check (R13) at all q=0,...,120 by exact integer Bareiss elimination; 121 points prove the identity over Q. Both Python (in-place row swapping) and Lean (recursive trailing blocks) check all points, including singular matrices, with exact division tests.

For clarity, the determinant routine is justified by the Schur-complement determinant identity: for a current m-by-m matrix M with nonzero first pivot p (after moving a suitable row to first), write M=[[p,v],[u,A]]. The next block is (p A-u v)/ell, where ell is the preceding pivot (initially 1). Its determinant equals p^(m-2) det M / ell^(m-1). Inductively the current determinant is ell^(m-1) times the original determinant times the accumulated row sign. The last scalar, multiplied by that sign, is the original determinant. A zero first column implies determinant zero. This argument uses only elementary determinant rules, not an external resultant implementation; exact divisibility at every evaluated step is checked.

Since q is neither 0,1,1/2, (R13) forces P(q)=0. Write q=n/d with coprime integers and d!=0. Its degree-48 homogenization must vanish at (n,d). However [ThreeHalfLowMod85.lean](../sims/ThreeHalfLowMod85.lean) proves p_no_coprime_root: the homogeneous polynomial has no root for any coprime pair of integers. In fact all 1680 nonzero ordered pairs mod 41 are checked, including the projective point with denominator zero, and congruence of polynomial evaluation is proved by induction. Coprimality rules out n=d=0 mod 41. This contradicts P(q)=0. The theorem follows.

## Reproduction and epistemic scope

Run python3 sims/three_half_certificate85.py from the problem directory; no CAS or third-party dependency is needed. The 221 raw checks, 121 exact determinant checks, 256 odd quartic checks and 1680 nonzero pairs mod 41 pass. Run lean sims/ThreeHalfLow85.lean and lean sims/ThreeHalfLowMod85.lean with Lean 4.36.0-rc2, importing only Std. The first kernel-checks 14 declarations (two raw grid checks, degree certificate, eleven determinant blocks). The second kernel-checks the quartic congruence and arbitrary coprime projective non-root theorem. Printed dependencies are only the standard propext, Classical.choice, Quot.sound, or none; no sorry/native_decide. The Python certificate is an independently structured exact arithmetic replay, not independent mathematical reviewer approval.

The proof above supplies the interpolation argument, denominator clearing and analytic moment derivation. Those arguments are not fully formalized in Lean. No claim is made of independent review or of a full formalization of Q12, and no new original is counted. Reviewers should focus on the quarter-turn leading amplitudes, the two log expansions and elimination; then the previous H/I/N/P/Q1 dependencies. A useful next step is to remove the Conway-Jones dependency for the specialized j=3 two-low branch, or extend the phase/moment method to larger j,d.
