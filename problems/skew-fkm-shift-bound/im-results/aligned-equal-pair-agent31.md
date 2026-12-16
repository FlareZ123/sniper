# An aligned equal-row pair with arbitrary third-row overlap (Agent 31)

**Theorem (author-level companion).** Let a connected three-row skew diagram have first two rows horizontally identical, of length q, and last row of length r. Write y for the second/third overlap. If q,r>=3 and 1<=y<min(q,r), its normalized width is a=q+r-y, and its weak order polynomial N! Omega(t), N=2q+r, is a nonnegative integral sum of degree-N products of factors t+i, 0<=i<=a-1. Thus the repaired integer cap holds in this previously uncovered partial-overlap family, with unbounded q,r,y. Rotating the diagram also allows the identical pair to be the bottom two rows. The endpoint certificate and finite remainder below are exact. Independent mathematical and priority reviews are pending; no additional original problem count. The short-row and fully overlapped/straight boundary cases are covered by the earlier companion theorems.

## 1. Exact quotient of the determinant

Normalize the shape as (a,a,r)/(r-y,r-y,0). Put A=a-1, m=min(q,r), M=max(q,r), s=m-y>=1, H_j=prod_{i=1}^{j-1}(t+i), T_j=t H_j, and
L=prod_{j=y}^{m-1}(t+j), U=prod_{j=M}^{a-1}(t+j).
All factors have shifts in [0,A]. Let
D=N!/(q!q!r!), D'=D/(q+1), B1=qD',
B2=N!/(q!(a+1)!(y-1)!), C=B2 q/(a+2).
These quantities are integers (D'=D-B1, B1=N!/((q+1)!(q-1)!r!)).

Use the classical Kreweras determinant, as in FMP arXiv:2503.16403v3 Proposition 2.2:
Omega(t)=det binom(t+lambda_i-mu_j-1,lambda_i-mu_j-i+j).
For y=1 the lower-left entry vanishes. The four permutation terms combine to
N! Omega = t H_q H_M F,
F = t(D't+B1)L - (t-1)[(B2-C)t+2C] U.                     (1)
For y>=2 put J_y=H_y/(t+1), E=C(y-1)/q, V=B2(y-1)/(q+1). Both E and V are multinomial integers. The six terms combine to
N! Omega = t H_q H_M J_y F,
F = t(t+1)(D't+B1)L
    +(t-1)U[-B2 t(t+1)+C(t-2)(t+1)-E t(t-2)+V t(t-1)].   (2)
Indeed the two terms containing H_q^2 H_r in N!Omega/t combine to t(D't+B1)H_q^2H_r. The other four contain H_q H_a J_y(t-1) with the displayed multipliers. The identities H_qH_r=H_M H_y L, H_a=H_M U and H_y=(t+1)J_y give (2); for y=1 use H_1=1. These exact quotients have integer coefficients and degree d=s+2 or s+3, respectively (homogenize to that degree even if the leading coefficient vanishes).

## 2. Endpoint identity and positivity, y=1

In the homogeneous degree-d quotient use endpoint coordinates f_i defined by
F(t,h)=sum_i f_i t^(d-i)(t+A h)^i.
Thus A^d f_i=[Z^i]F(A,Z-1). Set
ell_j=(A-y-j)/(y+j), k_j=(s-1-j)/(M+j), 0<=j<s,
Lm=prod_j(Z+ell_j), Um=prod_j(Z+k_j),
den=a(a+1)(a+2), num=(q+1)qr, eta=num/den.
Factorial cancellation gives
B2 prod_{j=M}^{a-1}j / [D' prod_{j=y}^{m-1}j] = (q+1)qr/[a(a+1)].
Consequently in (1)
A^d f_i = D' (y)_s [Z^i]W,  W=Lm P+eta Um R,
where (y)_s=y(y+1)...(y+s-1) and
P0=A(r-2), P1=Aq,
R0=-(A+1)((r+1)A-2q),
R1=(r+1)A-2q(A+2), R2=2q.
Here P=P0+P1 Z and R=R0+R1 Z+R2 Z^2. The endpoint substitution directly gives these signs and coefficients.

Pair the lowest shift 1 with the highest shift A, for which the high monic constant is zero and the low one is A-1. All other low shifts are smaller than all high shifts; hence Lm>= (Z+A-1)U* coefficientwise, where Um=Z U*. In particular Lm>=Um. The following two polynomials have strictly positive ordinary coefficients after q=3+X,r=3+Y (ignoring zero coefficients):
den P1+2 num R1,
den P1(A-1)+2 num R0.
They have 19,27 nonzero coefficients and constants 1080,3960. The exact small sparse-ring checker supplies the expansions. Group (P1/2) Z Lm with the negative coefficients of eta Um R using Z Lm >= Z Um+(A-1)Um. Both budgets above are positive; P0/2 and R2 are nonnegative. It follows that W >= (1/2)Lm P coefficientwise, and in particular W >= A^(-2)Lm P.

## 3. Endpoint identity and positivity, y>=2

Now write u=q-y>=1, v=r-y>=1, w=max(u,v), so s=min(u,v), A=y+u+v-1. Use the same Lm,Um,den; now num=qr and eta=num/den. The endpoint identity A^d f_i=D'(y)_s[Z^i]W holds with W=Lm P+eta Um R and
P0=A(A-1)(v-1), P1=A((A-1)q+v-1), P2=Aq,
b2=(u+2)(a+2)-(u+1)(q+1),
b1=(q+y)(a+2)+(q+1)(q-2y+2),
b0=2q(q+1),
S0=b2 A^2-b1 A+b0, S1=b1 A-2b0, S2=b0,
R0=-(A+1)S0, R1=S0-(A+1)S1, R2=S1-(A+1)S2, R3=S2.
Indeed the negative bracket in (2) is -B2 (b2 t^2+b1 t+b0)/[(q+1)(a+2)]. This proves the claimed identity and all signs are checked at the polynomial level, not inferred from sampled diagrams.

Let L_i=[Z^i]Lm, U_i=[Z^i]Um, outside their ranges zero. We have U0=0, U_s=1 and U_i>0 for 1<=i<=s. Compare the factors in their displayed order: ell_j-k_j=A w/[(y+j)(M+j)] >= delta=w/(m-1)>0. Thus L_i>=U_i and, by expanding the elementary symmetric products,
L_(i-1)>=U_(i-1)+delta*i*U_i.
If s>1, k_j<=K=(s-1)/M, so L_i>=(1+delta/K)^(s-i) U_i >= (1+delta(s-i)/K)U_i. For s=1 only i=s=1 has U_i>0 and L_i=U_i=1.

Define four positive-budget numerators p_j and signed numerators z_j:
p1=(m-1)den P0+den P1 w s,          z1=(m-1)num R0;
p2=(m-1)den P0+den w(P0 M+P1),       z2=(m-1)num R0;
p3=den P1,                         z3=num R1;
p4=den P2,                         z4=num R2.
For each of the two regions (u<=v or v<=u), all nonzero ordinary coefficients of the four polynomials A^2(p_j+z_j)-p_j are positive integers after the substitutions (u,v,y)=(1+X,1+X+Y,2+Z0) or (1+X+Y,1+Y,2+Z0), respectively. The counts are (266,279,160,118) and (268,268,161,119), with constants (9504,9504,756,5238) in both cases. This is a fixed-dimensional exact sign certificate over an unbounded region. Together with the y=1 case it contains 1,685 positive coefficients. See the checker.

Set P'_j=(1-A^(-2))P_j. The third and fourth inequalities give P'_j+eta R_j>=0 for j=1,2. Use L_(i-1)>=U_(i-1)+delta*i*U_i to pay R1 and reserve P'_1 delta i U_i for R0. Use L_(i-2)>=U_(i-2) to pay R2. The remaining possibly negative part at 1<=i<=s is bounded below by
[P'_0(1+delta(s-i)/K)+P'_1 delta i+eta R0] U_i.
For s>1 the bracket is affine in i; its endpoint inequalities at i=s and i=1 are precisely the first and second sign certificates divided by A^2(m-1)den. For s=1 use the first only. At i=0 or i>s the problematic U_i is zero. R3 is positive. We conclude in both cases
W >= A^(-2) Lm P coefficientwise.                        (3)
For v=1, P0=U0=0, so f0=0. For v>=2 all coefficients of P are positive. The quotient in the former case is divisible in Z[t,h] by the monic factor t+A h, and after division the endpoint coefficients are f1,...,f_d.

## 4. Quantitative endpoint mass and the integral conductor

Every coefficient of (y)_s Lm is >=s!: the j-th unnormalized affine factor has both coefficients >=j+1, since y+j>=j+1 and A-y-j>=w>=s>=j+1. Every nonzero coefficient of P is >=A. Thus (3) yields for all i<d (except the zero f0 just identified)
f_i >= D' s! / A^(s+4).
Also f_d=D'(y)_s eta R_last/A^d >= 2 D's!/[A^(s+3)(A+3)^3].
Here the last coefficient is 2q or 2q(q+1), den<=(A+3)^3 and d<=s+3. There is no cancellation at this top coordinate.

If m>=20 and A>=80, the exact identity D'=binom(N,q)binom(q+r,q)/(q+1) and q>=s, q<=N/2 give
D's!/A^s >= binom(q+r,q)/(q+1)
because binom(N,q)>=binom(N,s) and N-s+1>A.
Furthermore binom(q+r,q)>=binom(q+r,20)>100 A^8: all 20 numerator factors are >=A-16>=4A/5 and (4/5)^20 80^12/20!>100. With q+1<=2A and (A+3)^3<=2A^3, these bounds give f_i>d(A-1) for i<d and f_d>=1.

For m<=19 and q>=100, necessarily r=m and A<=q+17,s<=18. The central binomial bound gives
D'>=4^q/[(2q+1)(q+1)].
For q>=100 one has 4^q>2(2q+1)(q+1)(q+20)^24. Check q=100 exactly, then the right-hand ratio at q->q+1 is <4 (use (1+1/100)^26<4). Hence the same conductor inequalities follow from the preceding bounds.

For q=m<=19 and r>=100, use a fixed finite set of exact *univariate polynomial* certificates in X=r-100, not an enumeration of r. Multiply the exact endpoint numerator by K=(q+1)!q!(y-1)!; the scaled D' is (y-1)! prod_{j=1}^{2q}(r+j). The other scaled coefficient is (q+1)! prod_{j=q+2}^{2q}(r+j) for y=1 (B2/(a+2)), or q! prod_{j=q-y+3}^{2q}(r+j) for y>=2 (B2/[(q+1)(a+2)]). Form the unnormalized low/high endpoint products and P,R as above; their coefficient polynomials give K A^d f_i exactly. Subtract K A^d d(A-1) for i<d or K A^d at i=d. Every coefficient in X is nonnegative, verified for q=3..19 and y=1..q-1; 63,136 nonzero coefficients. This proves the inequalities for all r>=100.

The remaining cases have q,r<100; omit m>=20,A>=80 already treated. For every integer q,r>=3 and 1<=y<m in this finite domain (90,743 shapes), directly construct (1) or (2) with exact multinomial integers and transform the homogeneous quotient. If f0=0 remove the monic factor first. In every case f_i>=d(A-1) for i<d and f_d>=1 in the resulting degree. The checker enumerates exactly this domain and checks these integer inequalities, no numerical approximations or optimization tolerances.

For completeness the conductor is constructive. Begin with the signed integer basis t^(d-b)(t+h)^b, using h=(t+h)-t. For words G_(a,b)=t^a(t+h)^b(t+A h)^(d-a-b), descend through b>=1, Euclidean-divide each signed coefficient by A, retain remainder 0<=r<A, and carry the quotient via
A G_(a,b)=(A-1)G_(a+1,b-1)+G_(a,b-1).
At a fixed level b, the sum of retained residues at any endpoint coordinate is <=A-1: the binomial probabilities associated with (t+h)=(1-1/A)t+(t+A h)/A form a subset of a full probability sum. At the final coordinate only a=0 can contribute, and all levels cost at most (A-1)sum_{b=1}^d A^(-b)<1. Thus the residual integer endpoint multiplicities are nonnegative under the stated inequalities. Every identity is exact, with shifts {0,1,A}; multiplication by the extracted word (and any removed t+A h) proves the theorem with no dilation of N!Omega.

## 5. Reproduction and limits

Run python3 AlignedPair31.py (Python standard library; optional independent determinant checks built in). The algebraic core uses exact positive-coefficient polynomial certificates and exact binomial products. The theorem covers the aligned equal-row partial-overlap family, not the general three-row residual. No independent review, formal kernel replay, external priority decision or new original count is asserted.
