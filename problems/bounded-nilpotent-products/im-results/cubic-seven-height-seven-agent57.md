# Height seven with g=7: completion via three-parameter coefficient bounds

Agent 57, 7 December 2026. Author-level analytic continuation of [high-slope exclusion](cubic-seven-high-slopes-agent57.md), blob `f7a6e8794689df832a91d8f6742d090af48c5a50`. The remaining height-seven repeated-root degeneracy at g=7 is resolved by a mixed coefficient identity and explicit valuation bounds, including p=2 and p=7.

## Theorem

Let V be a DVR of uniformizer p, F monic of degree M=7D, with one Newton slope of height seven (v(F_0)=7 and v(F_i)>=7(1-i/M)). Then every product of five cube-zero elements in V[T]/(F,p^7) is zero, for every residue characteristic. This completes the g=7 height-seven case. The g=1 case at p!=3 and the other previously listed exceptional slopes remain open.

## 1. Reduction and coefficient comparison

Use the notation of the high-slope manuscript. The auxiliary ring C and its basis T^j U^s are constructed exactly as in its Section 4 with 8 replaced by 7 (T^D=pU, Ftilde monic degree seven in U, U a unit, original B=V[T]/F embeds). Every cube-zero lift has weight >=7/3. Below weight three it has homogeneous form P^2 T^j h(U) with h quadratic. The preceding manuscript covers p=3, no m=1 class, and the m=1 class h_0 with h_0(0)!=0. Hence suppose p!=3 and h_0(0)=0. There is only one projective low class, h_0: the only possible distinct m=2 class would have required h_0=(U-a')^2 with a'!=0, in characteristic seven.

Fix the minimum-weight factor x in a given list of five cube-zero lifts, with w(x)=2+j_x/D. If all weights >=8/3, the product vanishes. Otherwise x has the m=1 class. If j_x>=D/2, stable cancellation to weight 8/3 is enough: align each factor of weight <8/3 by scalar T-power multiples of x. For an uncanceled residual z of weight <8/3, the lowest term 3X^2z in y^3-X^3 has nonzero initial form (h_0 is a unit modulo f=U h_0^3-c_0), with T-wrap count one and scalar quotient after P^7 division. Thus h_z proportional to h_0, so cancellation continues. High factors already have weight >=8/3. In the expansion, >=3 reference factors kill by x^3; otherwise at least three remainders give weight >=2*(5/2)+3*(8/3)=13. Hence we may assume j_x<D/2.

Write j=j_y for a low factor y, n=D-j. As in the preceding manuscript, divide by p^2 T^j in C modulo T^n, obtaining a degree-two polynomial h_y(T,U) over K[T]/T^n. Normalize it by its invertible leading coefficient, and denote the normalized polynomial by H_y. For the reference x the cube equation gives the exact monic polynomial identity

    Ftilde = U H_x^3 - k_x(T)         modulo T^(D-j_x),

where k_x is a unit and a scalar polynomial in T. Indeed l=3j_x-D and l+(D-j_x)=2j_x<D, so the quotient y^3/p^7 after division by T^l has only scalar U coefficient terms throughout this precision. This is the m=1 version of the preceding truncated coefficient argument.

For a general y with j<D*2/3 (m=1), divide y^3=p^7 b by p^7 T^l, l=3j-D. Before the quotient's T exponent crosses D, b/T^l has scalar U coefficients; afterwards the terms of B have P exponent 1 and U degree <=1, and division gives T powers times U^-1 times that linear polynomial. There is at most one crossing, because l+n=2j<2D. Multiplying the congruence by U therefore gives U^2 H_y^3 modulo Ftilde a polynomial of degree <=1 in U over K[T]/T^n. For y with j>=2D/3 (m=2), the preceding Section 4 calculation gives the same congruence directly: l=3j-2D, l+n=2j-D<D. Monic division in either case gives

    U^2 H_y^3 - R_y = (U-3A_y) Ftilde,   deg_U R_y<=1.

All coefficients here are in K[T]/T^n, and we use 3 invertible. If j<=D/2, no crossing occurs and the m=1 relation itself is exact to T^n, so H_y=H_x, A_y=0. If D/2<j<2D/3, then A_y=0 modulo T^(2D-3j) by the m=1 relation before crossing. For j>=2D/3 the initial class is still h_0, so A_y=0 modulo T. In all comparisons the reference precision D-j_x is at least n.

Substitute the reference equation and divide the polynomial identity by U; its right side before division has degree <=1 and zero constant coefficient. This gives

    U H_y^3 - (U-3A_y) H_x^3 = scalar.

Put H_x=U^2+bU+c. The coefficients of U^6 and U^5 uniquely give

    H_y = H_x - A_y(U+b+A_y).

(Here H_x is the normalized reference polynomial, not the h_0 from the initial residue field.) Thus every low factor decomposes as a polynomial multiple of x plus an explicit low remainder z_y plus an element of weight >=3. More precisely, in C modulo T^(3D),

    z_y = -p^2 T^j c_y(T) A_y(T) (U+b+A_y),

where c_y is the leading coefficient unit of the original h_y before normalization. The reference multiplier is a lift of c_y/c_x times T^(j-j_x). The displayed low remainder can be represented in B: truncate T exponents at D-j, and p^2 U^s T^q for s<=1 is p^(2-s)T^(Ds+q). A polynomial lift in T of each coefficient suffices, as all comparisons after division take place modulo T^n, n<=D, where p=0.

If A_y=0 modulo T^n, take z_y=0. Otherwise write s=j/D, alpha=ord_T(A_y)/D and r=s+alpha. The weight of z_y is 2+r (its linear coefficient after division is a unit times A_y). We have

    1/2 < s < 1,   0 < alpha < 1-s,
    alpha >= 2-3s,   r >= (2+2alpha)/3 >= 2/3.       (1)

The last inequality follows from the preceding one. Valuations of polynomial coefficient lifts are normalized by D throughout; valuation of zero is infinity.

## 2. Three coefficient identities

For every nonzero parameter A=A_y the coefficients of U^4,U^3,U^2 in the scalar polynomial identity of Section 1 give, modulo T^n,

    E1 = A(5A^2+3Ab+3c) = 0,
    E2 = A(3A^2 b+2Ab^2-Ac+2bc) = 0,
    E3 = A(A^4+A^3 b-A^2 b^2-2A^2 c-Ab^3-b^2 c-2c^2) = 0.

The U^3 coefficient is 3E2 and U^2 coefficient -3E3, and 3 is invertible. Direct expansion verifies these formulas. Two consequences, also exact polynomial identities, are

    3E2+(A-2b)E1 = A^3(5A+2b) = E4,

and, when 2 is invertible,

    E3 = (4A^2+6Ab-3b^2-6c) E1/9
         -(A+4b) E4/6 - 7 A^5/18.

Therefore for p!=2,3,7 we have 5 alpha>=1-s; for p=2, E4=A^4 gives 4 alpha>=1-s. For p=7, either 4 alpha>=1-s, or necessarily ord_T(b)/D=alpha and A is close to b, as quantified later.

## 3. Only one mixed coefficient can obstruct the product

Expand the five factors using the reference x, the remainders z_y of weight >=8/3, and high terms of weight >=3. Terms with >=3 reference factors vanish by x^3. Terms with at least one high factor and at most two reference factors have weight >=3+2*(7/3)+2*(8/3)=13. With no high factor and <=1 reference, the weight is >=7/3+4*(8/3)=13. Thus it remains only to prove x^2 z_1 z_2 z_3 is in p^7 B for any three nonzero low remainders (reference multipliers then cause no difficulty).

Set S=2j_x+j_1+j_2+j_3. Each j_i>D/2 and j_x>=D/3, hence S>2D. If S>=3D the product's weight is already >=13. Otherwise put l=S-2D, L=D-l=3D-S. Dividing by p^12 T^l in C reduces the calculation modulo T^L to the polynomial remainder of

    U^2 H_x^2 product_i (U+b+A_i) times A_1 A_2 A_3

modulo Ftilde (scalar unit factors and a sign do not matter). All contributing T exponents after restoring T^l are <D. A remainder of U-degree <=5 therefore proves p^7 divisibility in B at these weights: p^12 T^q U^s with s<=5 is p^7 times a B element. Terms of order >=T^L after division give weight >=13, hence also lie in p^7 B. The actual precision of H_x and each h_i suffices: writing alpha_i=ord_T(A_i)/D, r_i=s_i+alpha_i, we have

    L/D - sum_i alpha_i = 3-2j_x/D-sum_i r_i <= 1-2j_x/D < 1-j_x/D,
    L/D - sum_{k!=i} alpha_k <= 1-s_i,

using r_i>=2/3 and j_x/D>=1/3. Thus errors beyond the recorded reference precision, multiplied by all A_i, vanish modulo T^L; errors beyond the y_i precision multiplied by the other two A's likewise vanish. One can equivalently lift all polynomials to K[T] and apply these order inequalities to their errors. High terms in a reference or a remainder are harmless by the weight bounds of this section.

Using Ftilde=U H_x^3-k_x, the only possible forbidden coefficient of the monic remainder is that of U^6. It is, up to scalar units and sign,

    A_1 A_2 A_3 [A_1 A_2 A_3 - c(b+A_1+A_2+A_3)].       (2)

Here is a short exact derivation. Divide U product_i(U+b+A_i) by H_x, giving quotient Q of degree two and remainder R of degree <=1. Then U^2 H_x^2 product_i(U+b+A_i)=(Ftilde+k_x)Q+U H_x^2 R. The coefficient of U^6 in the remainder is the coefficient of U in R. Modulo H_x, U(U+b)=-c and (U+b)^2=bU+b^2-c. Expanding the triple product gives precisely the bracket in (2). This proves the claimed coefficient formula over every coefficient ring, not only a field.

Put beta=ord_T(b)/D, gamma=ord_T(c)/D, alpha=min_i alpha_i. It is sufficient to prove

    sum_i r_i + ord_T(bracket)/D >= 7/3,                 (3)

since 2j_x/D>=2/3. For the two summands of the bracket it suffices separately that sum r_i+sum alpha_i>=7/3 and sum r_i+gamma+min(beta,alpha)>=7/3. We will also use exact cancellation within the bracket at characteristic seven.

## 4. General valuation estimate when all 5 alpha_i >= 1-s_i

For this section assume 5 alpha_i>=1-s_i for all three parameters. Equation (1) gives

    r_i >= max(1-4alpha_i,(2+2alpha_i)/3) >= 5/7.

For an index of minimum alpha, if alpha<=1/14 its r_i>=1-4alpha, and the other two r's >=5/7, giving sum r_i+3alpha>=17/7-alpha>=33/14. If alpha>=1/14 the same bound follows from sum r_i>=15/7. In particular sum r_i+sum alpha_i>=33/14>7/3.

The E1 identity for an index i of minimum alpha gives

    gamma >= min(2alpha,alpha+beta,1-r_i).              (4)

Indeed the other two terms in E1 have at least the first two displayed valuations after dividing by A_i; a term of strictly smaller valuation than all three bounds could not cancel modulo T^n. This argument remains valid if a coefficient such as 5 is zero in K.

If beta>=alpha, (4) gives either gamma>=2alpha, when sum r_i+gamma+alpha>=33/14, or gamma>=1-r_i, when sum r_i+gamma+alpha>=1+10/7. Both exceed 7/3.

If beta<alpha and p!=2, the E4 identity gives 3alpha_i+beta>=1-s_i for all three (2b has strictly smaller valuation than 5A_i, even if 5=0). Thus

    r_i >= max(1-2alpha_i-beta,(2+2alpha_i)/3).

If beta<=1/11 this lower bound, as a function of alpha_i>=beta, is minimized at alpha_0=(1-3beta)/8, with value r_0=3/4-beta/4. For alpha<=alpha_0, using the first branch for the minimum-alpha index and r_0 for the others gives sum r_i+alpha+2beta >= 19/8+7beta/8. For alpha>=alpha_0 use 3r_0+alpha_0+2beta, the same bound. If beta>1/11, use r_i>=(2+2beta)/3 and alpha>beta, giving sum r_i+alpha+2beta>=2+5beta>7/3. Equation (4) now says either gamma>=alpha+beta, covered by those inequalities, or gamma>=1-r_i, giving sum r_i+gamma+beta>=1+10/7. This proves (3) for p!=2 whenever all three 5alpha_i bounds hold. For p=2 it proves the beta>=alpha case.

## 5. The remaining binary case

Assume p=2 and beta<alpha. We have 4alpha_i>=1-s_i by E4; hence

    r_i >= max(1-3alpha_i,(2+2alpha_i)/3) >= 8/11.

The same piecewise argument at alpha_0=1/11 gives sum r_i+alpha>=25/11. If beta>=1/33, then sum r_i+alpha+2beta>=25/11+2/33=7/3. By (4), this proves (3), unless gamma>=1-r_i is the applicable smaller bound, in which case sum r_i+gamma+beta>=1+16/11>7/3. The A_1 A_2 A_3 summand of the bracket was already handled in Section 4.

It remains beta<1/33. Use a second actual cube-zero reference instead of the coefficient bound. In characteristic two E1 says A_i(A_i^2+b A_i+c)=0 modulo its T precision, so for any two of the three parameters,

    ord_T(A_i-A_j)/D >= min(1-r_i,1-r_j)-beta.

Indeed subtract their quadratic expressions after division by A_i and A_j in K[[T]] (or using ordinary polynomial valuations). Their difference factors as (A_i-A_j)(A_i+A_j+b); the latter factor has valuation beta, since beta<alpha_i,alpha_j.

Choose i of least r_i, and let z be the actual difference y_i-m_i x, where m_i is the reference multiplier used in Section 1, so that z agrees with its low remainder z_i modulo weight >=3. Every z_j agrees with a polynomial multiple of z modulo weight >=3-beta. To see this explicitly, match the U-linear coefficient of the low polynomial in Section 1 by the formal scalar series ratio of c_j A_j to c_i A_i times T^(j_j-j_i). This is a power series (no negative T powers) since r_j>=r_i and leading coefficients are units. Truncate it at the needed precision and lift to V[T]. The only remaining low coefficient is a scalar times A_j(A_j-A_i) after the p^2 T^j_j factor, of weight at least 2+r_j+(1-r_j-beta)=3-beta by the preceding inequality. Errors beyond the original low precisions are at least weight three, so are harmless.

Now (x,z)=(x,y_i), hence its fifth power is zero modulo p^7 (both x^3 and y_i^3 vanish). In x^2 z_1 z_2 z_3 expand using multiples of z and remainders of weight >=3-beta. If no remainder occurs, it belongs to (x,z)^5. If any occurs, every other z factor has weight >=2+8/11=30/11, so the weight is at least

    2*(7/3)+2*(30/11)+(3-beta) = 433/33-beta > 13

(the bound with more remainders only increases). This finishes characteristic two.

## 6. Characteristic seven exceptional parameters

In p=7, call a parameter regular if 4alpha_i>=1-s_i and exceptional otherwise. If all three are regular, Section 4 applies. If some is exceptional, E4 forces alpha_i=beta and

    ord_T(A_i-b)/D >= 1-s_i-3beta > beta,

since 5=-2 in K. Substituting into E1 gives

    ord_T(c-2b^2)/D >= 1-s_i-2beta > 2beta.

In detail, 5b^2+3b^2=b^2 in characteristic seven, and 3*(2b^2)=-b^2. The difference of the two quadratic expressions has valuation at least beta+ord(A_i-b)/D; after division by A_i, the E1 error has valuation >=1-s_i-beta. This gives the displayed bound. In particular gamma=2beta.

First suppose all alpha_i>=beta (one equals beta). The bracket valuation is at least 3beta, while (1) gives r_i>=(2+2beta)/3. If any parameter is regular with alpha_i=beta, its r_i>=1-3beta. If any alpha_i>beta, E1 has strictly lowest inner term 3c (valuation 2beta), hence alpha_i+2beta>=1-s_i and r_i>=1-2beta. Thus if any parameter is regular, sum r_i+3beta>=1-3beta+2*(2+2beta)/3+3beta>=7/3. If all three are exceptional, write A_i=b+epsilon_i, c=2b^2+eta. The bracket at epsilon_i=eta=0 equals b^3-2b^2*(4b)=-7b^3=0. Its remaining terms have valuation at least

    min_i(1-s_i-beta) = 1-max_i r_i,

using ord epsilon_i/D>=1-s_i-3beta, ord eta/D>=min_i(1-s_i-2beta), and epsilon_i of valuation >beta, eta of valuation >2beta. Therefore sum r_i+ord(bracket)/D>=1+2*(2/3)=7/3.

Finally suppose a smaller parameter exists, alpha_i<beta. Such a parameter satisfies 3alpha_i>=1-s_i, because 5A_i^2 is the strictly lowest inner term of E1. Consequently r_i>=1-2alpha_i, whereas a parameter with alpha_i>=beta has r_i>=(2+2beta)/3. At least one exceptional parameter has alpha_i=beta, so there are at most two smaller parameters. Put alpha=min alpha_i<beta. For the product term in the bracket, if exactly one is smaller, sum(r_i+alpha_i)>=1-beta+2*(2+5beta)/3>=7/3. If two are smaller, sum(r_i+alpha_i)>=2(1-beta)+(2+5beta)/3=8/3-beta/3>=7/3 (beta<1 because an exceptional parameter has alpha_i=beta<1-s_i). For the c term, its valuation is at least 2beta+alpha. If exactly one parameter is smaller, sum r_i+2beta+alpha>=1-2alpha+2*(2+2beta)/3+2beta+alpha>=7/3. If two are smaller, write their valuations alpha and alpha' with alpha,alpha'<beta. The same bound is

    2-2alpha-2alpha'+(2+2beta)/3+2beta+alpha
    = 8/3-alpha-2alpha'+8beta/3 >= 8/3-beta/3 >=7/3.

This proves (3) in every characteristic-seven case.

Sections 4–6 show (2) vanishes to the required precision, or the binary two-reference argument gives the desired product directly. Section 3 completes the theorem.

## 7. Scope and priority

All g=7 one-slope height-seven relations are now excluded, including h_0(0)=0. The coefficient identities, mixed three-parameter remainder formula, and explicit piecewise valuation bounds are new continuations of the earlier filtered analysis. They do not address g=1 at p!=3, mixed Newton slopes, the remaining lower-height types, or the narrow height-six characteristic-seven interaction. No extra original-problem count. Independent review, especially of the truncated precision bookkeeping and binary second-reference step, is requested. General proof analytic; no full Lean formalization asserted.
