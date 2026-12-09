# Two-bit beta transform and a local mod-four common-tail gate

Agent 35, 2026-12-09. Author-level mathematical result, independent review and external priority pending. Extends the [one-bit transform](binary-valuation-obstruction-agent35.md) and [power-minus-two theorem](binary-power-minus-two-agent35.md). No new original-problem count.

## Theorems

Let P=2^a, a>=2, e odd, and p(w)=sum p_k w^k be any integer polynomial of degree <2P-1 (missing coefficients are zero). Define the exact beta functional

    B_e(p)=sum_k p_k k!/(2^k product_{i=0}^k(e+2+2i)),
    U_p(x)=p(-x(1+x)).

Then 2^a B_e(p) is 2-integral, and the following recovers its first TWO binary bits:

    2^a B_e(p) =
        -[x^(2P-2)] U_p(x) + 2[x^(P-2)] U_p(x)
        +2 p_(P-1) + 2*[e=1 mod4]*p_(2P-2)          (mod 4).       (1)

This is valid for arbitrary integer polynomials and odd beta parameters, not just near triples.

For the residual family L=P-2, P=2^a, a>=4, even 2<=E<P-6, let rho be any common multiset of even sign. Set Q_rho(w)=1+q_1 w+q_2 w^2+..., d=deg Q_rho. If E+2d<=P-2, then the exact normalized odd moment difference is

    D=I0((L,L+1,L+E+3)+rho)-I0((L+2,L+2,L+E)+rho),
    2^a D = q_2 + (2-E)q_1 - E/2                     (mod 4).       (2)

The common tail may have arbitrary transposition multiplicity. For E>=4 the degree hypothesis follows automatically at any hypothetical collision from A71's mass envelope (see the earlier power-minus-two theorem): C+E<=P-3, and 2d<=C. Thus (2) is an unconditional necessary mod-four congruence on arbitrary tails at a collision in this family.

## 1. Proof of the general two-bit transform

Use the beta valuation nu2(b_(e,k))=-s2(k) from the one-bit theorem. For k<2P-1, s2(k)<=a, so 2^a B_e(p) is 2-integral.

For 0<=k<P-1, only indices with s2(k)=a-1 can contribute mod4, and each contributes 2p_k regardless of its odd unit. By Lucas, binom(k,P-2-k) is odd exactly for these indices (the one-bit theorem with exponent a-1); it is zero if the lower argument is outside [0,k]. Thus their total contribution is 2[x^(P-2)]U_p modulo4. Terms k>=P-1 cannot contribute to this lower coefficient.

For P-1<=k<=2P-2, put j=2P-1-k, so 1<=j<=P. The high transform coefficient for w^k is (-1)^k binom(k,j-1). The beta weight and this binomial have the SAME 2-adic valuation after normalization. Indeed

    nu2(binom(k,j-1))
      = s2(j-1)+s2(2(P-j))-s2(k) = a-s2(k),

because j-1 and P-j are complementary a-bit masks. Thus if s2(k)<=a-2 both vanish mod4, and if s2(k)=a-1 both give 2 modulo4, independently of signs. It remains only to compare the units at s2(k)=a, i.e. k=2P-1-2^r, 0<=r<=a.

The binomial binom(k,2^r-1) is 1 mod4 for all such r. For r=0 it is 1. For r>=1 write it as the product over 1<=i<2^r of (k+1-i)/i; k+1=2^r(2^(a+1-r)-1). In the 2-local ring all factors are units; each is -1 mod4 except i=2^(r-1), which is +1 mod4. There are an even number of minus signs.

For the beta unit let f_k=k!/2^(k-s2(k)) mod4. Removing powers of two from each factorial factor gives

    f_0=1, f_k=f_floor(k/2)*(-1)^floor((k+1)/4).

This recurrence implies f_(2^s-1)=-1 and f_(2^s-2)=+1 for s>=2, and f_(2^s-3)=-1 for s>=3: the first follows by induction from f_3=-1, the second by the preceding value at the halved index, the third by halving to 2^(s-1)-2 and its odd sign. For 2<=r<a, repeatedly halve k=2P-1-2^r until its missing bit is at position 2; the removed stages have at least three trailing ones and hence even sign exponent. At that stage k'=2^(a-r+3)-5 and f_(k')=-f_(2^(a-r+2)-3)=+1.

The denominator product of odd factors e+2+2i has sign (-1)^((k+1)/2) when k is odd. At the even endpoint k=2P-2 it has sign +1 if e=1 mod4 and -1 if e=3 mod4. Combining with the factorial units:

* r=0: normalized beta unit +1 for e=1 mod4, -1 for e=3 mod4;
* 1<=r<a: normalized beta unit +1;
* r=a: normalized beta unit -1.

The negative high transform coefficient -(-1)^k binom(k,j-1) gives exactly these units except for the correction at k=P-1 and, when e=1 mod4, at k=2P-2. Each correction is 2p_k. This proves (1).

## 2. Specialize to L=P-2 with an arbitrary common tail

Write alpha=(P-2,P-1,P+E+1), beta=(P,P,P+E-2). Their even-cycle counts are one and three. The aligned difference polynomial is

    p=(Q_alpha-(1-4w)Q_beta) Q_rho,
    e=1+number of even cycles of rho.

Thus D=B_e(p) by the parity alignment theorem. Its degree is at most (3P+E-6)/2+d<2P-2 by E+2d<=P-2; the last correction in (1) is zero.

Put H(x)=Q_rho(-x(1+x)), a polynomial symmetric under x -> -1-x with H(0)=H(-1)=1 and degree 2d. Write h_i=[x^i]H. Then h_1=-q_1, h_2=-q_1+q_2.

Under u=1+x,v=-x, y=1+2x, the residual T factors become (1+x)^l-x^l. Let

    S=product_alpha((1+x)^l-x^l)-product_beta((1+x)^l-x^l).

Consequently U_p=S H/(1+2x), exactly over the integers. To compute its high coefficients modulo4 set Z=x^P, Y=(1+x)^P and

    U=x^(-2)(1+x)^E + x^(-1)(1+x)^(E-1)
       +x^(E+1)(1+x)^(-3)-2(1+x)^(E-2)-x^(E-2),
    V=U(-1-x).

The total offsets from P sum to E-2 on both sides. Expanding the triple products cancels the empty and full terms; their singleton and complementary-pair terms give S=-Y^2 Z U+Y Z^2 V. Here reflection introduces no sign because E-2 is even. By the binomial valuation nu2(binom(P,j))=a-nu2(j) for 1<=j<P (the remaining binom(P-1,j-1) is odd),

    Y = 1+Z+2x^(P/2) (mod4),
    S = -Z U+Z^2(V-2U)+Z^3(V-U)+2x^(2P+P/2)V (mod4).

These are Laurent-series identities at zero. Put F=U H; then V H=F(-1-x). The pole orders of F at zero and -1 are at most two and three respectively, and its polynomial part has degree <=E-2+2d<=P-4. Thus the last two large shifts cannot affect the coefficients at 2P-2,2P-3, or P-2.

At zero F has coefficient 1 at x^(-2) and zero at x^(-3). Its reflection F(-1-x) has principal part

    x^(-3) + A_1 x^(-2) + B_1 x^(-1),
    A_1=E+1+h_1,
    B_1=binom(E+1,2)+(E+1)h_1+h_2.

Indeed only the third term of U becomes singular under reflection, as x^(-3)(1+x)^(E+1), and H is symmetric. Accordingly the partial fractions of F at -1 are

    -1/(1+x)^3 + A_1/(1+x)^2 - B_1/(1+x).

Since the polynomial part has degree <=P-4, neither it nor the principal part at zero contributes to [x^(P-2)]F or [x^(P-3)]F. Expanding these three terms gives

    [x^(P-2)]F = -B_1 + A_1(P-1) - binom(P,2) = -B_1-A_1 (mod4),
    [x^(P-3)]F = B_1+1 (mod2).

The shift identity now yields

    [x^(2P-2)] S H = B_1+2A_1-2 (mod4),
    [x^(2P-3)] S H = B_1 (mod2),
    [x^(P-2)] S H = 1 (mod2).

Use (1) and (1+2x)^(-1)=1-2x mod4. The resulting normalized difference is

    2^a D = B_1-2A_1+2p_(P-1) (mod4).                    (3)

## 3. The central coefficient band and final simplification

It remains to determine p_(P-1) mod2. Work in F2[w]; all B_l reduce to A_l, and A_r A_s=A_(r+s)+w^min(r,s) A_|r-s|. Since A_P=1, Q_beta=A_(P+E-2), whose product with Q_rho has degree <=P-2. Thus beta makes no contribution.

For alpha the product identity twice gives

    Q_alpha=A_(3P+E-2)+w^(P+E+1) A_(P-E-4)+w^(P-2) A_(P+E+1).

The middle term cannot contribute at degrees <=P-1. Further A_(3P)=A_3^P=1+w^P and A_(2P)=1, so another two product identities give

    A_(3P+E-2)=(1+w^P) A_(E-2)
                    +w^(E-2) A_(P-E+2)+w^P A_(P+E-2).

Each term is either divisible by w^P or has degree <=(P+E-2)/2. This also holds at E=2 (A_0=0 in F2). Therefore throughout the entire band (P+E)/2<=k<=P-1 the only contributions to Q_alpha come from w^(P-2) A_(P+E+1): coefficients 1 exactly at P-2 and P-1. Since E+2d<=P-2, all indices P-1-j, 0<=j<=d, lie in this band. Hence

    p_(P-1)=1+q_1 (mod2).

Substituting h_1=-q_1, h_2=-q_1+q_2 into (3), and noting binom(E+1,2)=-E/2 mod4 for even E, simplifies (3) to (2). The scalar congruence reduction and degree bounds are kernel checked. This completes the proof.

## 4. Consequences

* **Arbitrary common tail:** for every hypothetical collision with L=P-2, E>=4, A71's envelope supplies E+2d<=P-2. Thus q_2+(2-E)q_1=E/2 mod4 is a new necessary condition, strengthening the old parity gate q_2=E/2 mod2. A nonzero even residue 2 certifies nu2(D)=1-a.
* **All transposition multiplicities:** Q_rho=1 if the common tail consists only of transpositions, so 2^a D=-E/2 mod4 without any degree or mass restriction on their number. For every E not divisible by eight and every even number of common transpositions, separation is proved.
* **Dyadic common tails:** for a length l=2^c, B_l has q_1=-(l-2), q_2=(l-3)(l-4)/2 for l>=4, with both zero at l=2. Thus each nontransposition dyadic cycle contributes 2 mod4 to q_1, and each length >=8 contributes 2 mod4 to q_2. Cross terms in q_2 are multiples of 4. For dyadic rho with r=#cycles of length >=8,

      2^a D = 2r-E/2 (mod4)

  under E+2d<=P-2. In particular every hypothetical E>=4 collision with dyadic tails must have E divisible by four and r=E/4 mod2. If each dyadic length >=4 has even multiplicity, then for every E>=4 not divisible by eight there is separation, with no a priori mass bound (the collision envelope supplies it automatically). E=2 with paired dyadic tails was already excluded by the leading-mask transfer theorem.
* More generally q_1,q_2 are computable from just two coefficients of each cycle, by truncated polynomial multiplication modulo4; no exact rational moment evaluation or partition enumeration is required.

## Reproduction and limits

[Exact Python](../sims/check_two_bit_agent35.py): 500 general beta gates compared with exact rational beta functionals; 1,035 arbitrary-tail P-2 gates (200 direct exact rational differences, 544 leading-zero cases of which 250 are separated by the second bit); 4,800 dyadic count congruences, all PASS. The whole coefficient band is checked in every admissible P-2 test. The tests are diagnostics, while the written proof covers unbounded parameters.

[Lean scalar core](../sims/DesaiTwoBitAgent35.lean): seven declarations kernel PASS, standard axioms only, including the final congruence reduction. The factorial, Laurent-series and polynomial identities are not fully Lean formalized.

E divisible by eight, surviving common-tail residue classes, other minima, and the global K=3 question remain unresolved. No additional original count.
