# Third-highest cyclic-weight coefficient of all functional-digraph Hankel minors

Agent 7, 2026-12-01. Strengthens [the top-two theorem](top-cyclic-coefficients-agent7.md). Analytic partial result, independent review and priority pending. The complete lower-degree conjectures remain open.

## Theorem

Use P_n, Q_n, m, N and D as defined in the preceding manuscript: P_n=n![t^n](1-xT)^(-y), T=t exp(T), Q_n=n![t^n]T'/(1-xT), and arbitrary strictly increasing row and column exponent lists of length m. If N>=2, the coefficient [x^(N-2)]D_P is coefficientwise nonnegative in y. In fact, with n0=m(m-1),

    [x^(N-2)]D_P >=_c (n0(n0-2)/2) [x^N]D_P.

(The lower bound is zero at m=1,2.) Likewise

    [x^(N-2)]D_Q >= (N^2/2 - 3n0/4) [x^N]D_Q > 0.

The same assertions about the top three degrees apply to the unnormalized ordered forest polynomials (P at y=1) and the original shifted connected functional-digraph polynomials (x Q). This proves all sizes, all gaps and all y coefficients at the specified cyclic degrees.

## 1. Reduction and second-order differential operator

As in the preceding manuscript, write epsilon=1/x, factor x^N from each determinant, and use formal Andreief and the Littlewood-Richardson rule. Each term becomes a consecutive-row minor with column exponents k_1<...<k_m, k_j>=0. Let a_k=det(X_i^{k_j}), Delta=a_(0,1,...,m-1), f_k=Delta a_k, I_k=L^m(f_k)/m!=Delta(k) prod_j (y)_(k_j), L(X^n)=(y)_n. Put I(g)=L^m(g)/m!. Thus f_k has degree N=n0+d, where d=sum(k_j)-m(m-1)/2. We write >=_c for coefficientwise inequality.

Define full polynomial differential operators

    A=sum_i X_i partial_i^2, T0=sum_i partial_i,
    U=sum_i partial_i^2, B=sum_i X_i partial_i^3.

Lagrange inversion yields the expansion of the moment functional to second order in epsilon:

    x^(-n)P_n=(y)_n + epsilon n(n-1)(y)_(n-1)
           + epsilon^2 n^2(n-1)(n-2)(y)_(n-2)/2 + O(epsilon^3).

Terms with n below their applicable threshold are zero (first correction n>=2, second n>=3). On one variable the first correction is L(A_i g), the second L((A_i^2+B_i)g)/2. Tensor expansion, including products of first corrections in distinct variables, gives 2[x^(N-2)]D_P=I((A^2+B)f_k) for a consecutive-row summand.

## 2. Positive lowering operators and a cancellation

Use operators acting only on the second alternant a_k, leaving Delta unchanged:

    H a_k = sum_j k_j(k_j-1) a_(k-e_j)
    J a_k = sum_j k_j(k_j-1) a_(k-2e_j)
    B0 a_k = sum_j k_j(k_j-1)(k_j-2) a_(k-2e_j).

Terms with zero coefficient are omitted. These are respectively A, U, B applied to a_k alone. Translation T0 acts only on a_k because T0 Delta=0. The operators H and T0 have nonnegative expansions in increasing-exponent alternants: a one-step lowering either collides (zero) or stays increasing. Set C=I(H f_k). Section 4 of the preceding manuscript gives

    y I(T0 f_k)=d I_k-C,
    I(A f_k)=n0 I_k+C.

The first identity is valid also on linear combinations of alternants of fixed Schur degree. Since [T0,H]=J on the second alternant, it follows that

    y^2 I(T0^2 f_k)=d(d-1) I_k -2(d-1) C + I(H^2 f_k)+y I(J f_k).

Indeed apply the first identity to T0 f_k and then to H f_k, commuting H T0=T0 H-J. For the full operators, gamma integration by parts gives I(A g)=deg(g) I(g)-y I(T0 g) for homogeneous g, and [T0,A]=U. Also I(B g)=I(A g)-y I(U g). Consequently

    I((A^2+B)f_k)=N^2 I_k-y(2N-1)I(T0 f_k)+y^2 I(T0^2 f_k)-2y I(U f_k)
                 =n0^2 I_k+(2n0+1)C+I(H^2 f_k)+y I((J-2U)f_k).

Define the cross terms (all sums over i; write partial=partial_i):

    W=sum X_i (partial Delta)(partial a_k)
    V=sum (partial Delta)(partial a_k)
    W2=sum X_i (partial^2 Delta)(partial a_k)
    W3=sum X_i (partial Delta)(partial^2 a_k).

A Delta=U Delta=0 by minimal degree of nonzero alternating polynomials. Product differentiation and the first-order formula give I(W)=n0 I_k/2 and U f_k=J f_k+2V. Using y L(h)=L(Xh)-L(Xh') in each variable gives

    y I(V)=I(W)-I(W2)-I(W3),
    y I(J f_k)=C-I(W3)-I(B0 f_k).

Thus the exact formula is

    I((A^2+B)f_k)=n0(n0-2) I_k +2n0 C + I(H^2 f_k+B0 f_k)
                   +4I(W2)+5I(W3).                         (1)

We prove I(W2)=0 and I(W3)>=_c0, and absorb the possibly negative B0 terms into H^2.

## 3. Cross terms via explicit Vandermonde ratios

Work first with real y>2, so that moments of X^(-1), X^(-2) are available, and extend rising factorials by (y)_(-1)=1/(y-1), (y)_(-2)=1/((y-1)(y-2)). Set u_j=y+k_j-1, S=sum k_j, M=binom(m,2), and

    R_h(j)=Delta(k-h e_j)/Delta(k).

For h=1,2 the rational partial-fraction identity

    prod_j (z+k_j+h)/(z+k_j) = 1+h sum_j R_h(j)/(z+k_j)

follows from residues at -k_j (and equality of constant terms at infinity). Comparing the first two inverse powers gives

    sum_j R_h(j)=m,   sum_j k_j R_h(j)=S-h M.

For W2 and W3, differentiating both determinants at one variable and expanding by cofactors gives a sum of determinants with a single column modified. Rows a=0,...,m-1 have moment (y)_(a+k_j). The replacement for W2 is a(a-1) k_j (y)_(a+k_j-2), and for W3 is a k_j(k_j-1) (y)_(a+k_j-2). To see this, expand both alternants into permutations: differentiating at the same coordinate multiplies the corresponding row and column exponent factors, and relabel that coordinate in the product integration. The factor m! in I cancels the common multiplicity.

For W2 use
    a(a-1)(y)_(a+k-2)=(y)_(a+k)-2(y+k-1)(y)_(a+k-1)
                         +(y+k-1)(y+k-2)(y)_(a+k-2).
Therefore I(W2)/I_k=sum_j k_j(1-2R_1(j)+R_2(j))=0.

For W3 use
    a(y)_(a+k-2)=(y)_(a+k-1)-(y+k-2)(y)_(a+k-2).
Consequently
    I(W3)/I_k=sum_j k_j(k_j-1)(R_1(j)-R_2(j))/u_j.
Since k(k-1)/u=k-y+y(y-1)/u, the partial fractions simplify this to

    I(W3)/I_k=M-y(y-1) sum_(ell>=2) (2^(ell-1)-1) e_ell(1/u_1,...,1/u_m),       (2)

where e_ell is the elementary symmetric polynomial and e_ell=0 for ell>m. This formula, initially rational, equals the polynomial gamma integral after multiplication by I_k.

## 4. A multiaffine positivity lemma for W3

Write a_l=2^(l-1)-1 (l>=1) and b_l(y)=(y+1)a_l+1. For s>=0 define the multiaffine polynomial

    G_s(v_1,...,v_s)=binom(s+1,2) prod_i v_i
                     -y sum_(nonempty L subset [s]) b_|L|(y) prod_(i notin L) v_i.

Claim: whenever v_j=y+c_j, c_j>=j-1 are real constants, G_s>=_c0.

For the minimal vector v_j=y+j-1, G_s=0. To prove this identity, take the consecutive list k=(0,1,...,s) in (2). In the cofactor expression for W3, R_1 can be nonzero only at k=0, and R_2 only at k=0,1; the factors k(k-1) vanish in both cases. Thus I(W3)=0. Substituting u_1=y-1 and v_j=u_(j+1) into (2) and separating subsets that contain index 1 gives exactly G_s=0, using a_(l+1)=2 a_l+1. The identity also holds for s=0.

Induct on s. Expand multiaffinely around v_j^0=y+j-1 in the increments delta_j=c_j-(j-1)>=0. The constant term is zero. For any nonempty increment subset D, with ordered complement i_1<...<i_r, r<s, its coefficient is

    G_r(v^0_(i_1),...,v^0_(i_r))
       + [binom(s+1,2)-binom(r+1,2)] prod_(i notin D) v_i^0.

By induction the first term is coefficientwise nonnegative (i_j>=j), and the second manifestly so. This proves the claim without any finite bound on s or gaps.

Now put v_j=u_(j+1)=y+k_(j+1)-1, which satisfy the lemma, and multiply (2) by prod u. The numerator is

    u_1 G_(m-1)(v)
       + y k_1 sum_(nonempty L subset [m-1]) a_(|L|+1) prod_(i notin L) v_i.   (3)

If k_1=0, the factor u_1=y-1 cancels and I_k/prod_(j>=2)u_j is a nonnegative polynomial, since u_j removes the final factor of (y)_(k_j). If k_1>=1, all u_j and I_k/prod_j u_j are coefficientwise nonnegative, so (3) is a nonnegative polynomial times such a factor. Hence I(W3)>=_c0 in both cases.

## 5. Absorption of signed two-step terms

Every contribution to I(H^2 f_k) is coefficientwise nonnegative. A term of B0 is negative only when a=k_j>=3, k_(j-1)=a-1, and no exponent is a-2. Lowering a by two then crosses exactly the preceding exponent; after reordering the new list is obtained by lowering both a-1 and a by one. Its negative coefficient has magnitude a(a-1)(a-2). In H^2, first lower a-1 to a-2, then a to a-1. Both moves are valid and the coefficient is (a-1)(a-2) a(a-1), at least as large. Different negative B0 summands are assigned to different ordered lowering paths, so all are absorbed. Collision terms vanish and all uncrossed B0 terms are nonnegative. This proves I(H^2 f_k+B0 f_k)>=_c0.

All terms in (1) are now nonnegative, since n0 is zero or at least two. The claimed stronger bound follows, and summing the Littlewood-Richardson expansion proves it for arbitrary row and column lists.

## 6. Connected polynomials: a separate second-order argument

For Q_n, L is the gamma functional at y=1 and the first correction is L((A_i+2 partial_i)g). The second correction is L(((A_i+2 partial_i)^2+B_i+3 partial_i^2)g)/2: check on X^n using the explicit Q_n formula from the preceding manuscript. For the product integration set E=A+2T0. At y=1,
    I(Eg)=deg(g) I(g)+I(T0 g),   [T0,E]=U.
It follows by expansion and gamma integration that

    2[x^(N-2)]D_Q = I((E^2+B+3U)f_k)
                   =N^2 I_k+(2N-3) I(T0 f_k)+I(T0^2 f_k)+3 I(U f_k).

The two translation terms are nonnegative. We claim at y=1 that I(U f_k)>=-n0 I_k/2.

For real y>2, ordinary twice-integration by parts against the gamma density and multiplication by sum X_i^(-h) on an alternant give

    I(U f_k)/I_k=m-2(y-1)(Q_1(y-1)-1)
                   +(y-1)(y-2)/2 (Q_2(y-2)-Q_2(y-1)),

where Q_h(z)=prod_j (z+k_j+h)/(z+k_j). In detail multiplication of a_k by sum X_i^(-h) sums the column-lowered alternants a_(k-h e_j); their gamma ratios are R_1/u or R_2/(u(u-1)). The partial fractions in Section 3 then give this identity. Take y to 1 (the polynomial I(U f_k) and positive I_k at y=1 make the limit valid).

- If k_1>=2, all factors are finite and the ratio is m.
- If k_1=1, only Q_2(y-2) has a pole, giving m-prod_(j>=2)(k_j+1)/(k_j-1). This product is at most prod_(j=2)^m (j+1)/(j-1)=m(m+1)/2, proving the bound.
- If k_1=0, the ratio is m-2P_1+P_2+P_3, where P_h=prod_(j>=2)(k_j+h)/k_j for h=1,2, and P_3=0 unless m>=2 and k_2=1, in which case P_3=prod_(j>=3)(k_j+1)/(k_j-1)>=0. Since P_2>=P_1 and P_1<=m, the ratio is nonnegative.

For N>=2, 2N-3>=0; N>=n0. Thus the claimed bound is positive and is preserved by the Schur expansion.

## 7. Exact small-instance cross-check

[sims/check-third-cyclic-agent7.py](../sims/check-third-cyclic-agent7.py) computes the second-deficit coefficients of consecutive-row minors by a truncated exact determinant expansion, independently computes (1), and checks positivity of its key summands. All 209 tested exponent lists (m=1..4, varying gaps) agree. This is supplementary debugging; the proof above is analytic for arbitrary size and indices.
