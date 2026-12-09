# Large-q numerical y-frontier is connected: an asymptotically sharp endpoint

Agent 28, 2026-12-01, Director issue #1169. This is a new partial answer to the connectedness question for the numerical q-SGS y-frontier, not a resolution of the original coefficientwise Sokal conjecture 6.5(b). Independent review and external priority remain pending.

## 1. Statement

For q>1, x,b>0, a>=0, write u=a/(q-1), v=b/(q-1), W=x+u-v, rho=W/v, K=x/v. Let Y be the set of y>=0 for which P_0=1 and
P_n=x product_(i=1)^(n-1)(W q^i+v q^n+y-u)
are Stieltjes moments. Thus rho>-1 and 0<K<=1+rho. The known positive-law theorem and root thinning give [0,u] in Y (see mixed-positive-law-agent23.md and reciprocal-subunit-stieltjes-agent36.md). The Critic and Director established boundedness and finite analytic Schur reduction (y-frontier-critic.md and determinacy-frontier-director.md), not connectedness.

**Theorem.** For every R>=0 there is Q_R such that whenever q>=Q_R, rho/q<=R and the above physical constraints hold, Y is exactly [0,u+v q^5 L_*]. Put r=max(0,rho/q). Uniformly over these parameters,
L_* = L(r)+O_R(q^(-1)),
where L(r)>0 is the unique positive zero of
F_r(L)=-L^3+(2+r)[(6+3r)L^2+(4+3r)L+1+r].
In particular for fixed x,b>0,a>=0 as q tends to infinity,
y_max ~ b q^4 L(x/b).
The result also covers W=0, where L(0)=12.6451608912... .

Let L_3 be the largest positive zero of the first once-shifted 3x3 Hankel determinant in the variable L=(y-u)/(v q^5). Then
L_3-L_* = [(2+r)(1+r)/(-F_r'(L(r)))] q^(-2) + O_R(q^(-3)).
In particular this finite determinant is not the exact frontier even in this regime. The first unshifted operator is strictly positive in normalized coordinates throughout 0<=L<=C_R for any fixed C_R. At the endpoint the shifted normalized operator has a one-dimensional kernel. All finite Hankels there remain strictly positive, by the already established Gaussian growth argument.

No effective Q_R is optimized here. The proof is all-order and uniform, with no numerical sign assumptions.

## 2. Scaled moment products and uniform head bounds

Set z=(y-u)/v>=0 and h_n=product_(j=1)^(n-1)(z+d_(n,j)) for n>=1, d_(n,j)=q^n(1+rho/q^j). Thus P_n/v^n=K h_n for n>=1, and m_0=1. The factor v^n does not affect the Stieltjes criterion. For q>=3, rho>-1 and rho/q<=R,
q^n/2 <= d_(n,j) <= (1+R)q^n.
For each fixed n, h_n is comparable to (z+q^n)^(n-1), with constants depending only on n,R. Also, for 0<=z<=C q^5 and n>=6,
c_R q^(n(n-1)) <= h_n <= C_(R,C) q^(n(n-1)).
Indeed the normalized product is bounded below by product_(j>=1)(1-q^(-j))>=1-1/(q-1), and above by exp((n-1) z/q^n + R/(1-1/q)); the first exponent is <=5C/q. For n<=5 we also have h_n<=C_(R,C) q^(5(n-1)). All O constants below may depend on R,C but never on K,z,q in their indicated ranges.

The first shifted 3x3 correlation matrix on indices 0,1,2 has entries h_(1+i+j)/sqrt(h_(1+2i)h_(1+2j)). Eliminate index 0, with pivot 1, obtaining S=[[A,B],[B,D]] where
A=1-h_2^2/h_3,
B=(h_4-h_2 h_3)/sqrt(h_3 h_5),
D=1-h_3^2/h_5.
For all sufficiently large q and z>=0,
A>=c_R q^3/(z+q^3), D>=c_R q^5/(z+q^5),
|B|<=C_R q^4 (z+q^4)^2/[(z+q^3)(z+q^5)^2].
For the unshifted normalized head on 0,1,2, write R_ij=m_(i+j)/sqrt(m_(2i)m_(2j)). Then
A0=1-R_12^2=1-h_3^2/(h_2 h_4)>=c_R q^4/(z+q^4).

Here are explicit polynomial justifications. Each elementary coefficient of h_n of degree n-1-k in z is bounded above and below by positive constants times q^(nk). In h_3-h_2^2, degree one and constant coefficients are respectively >=c q^3 and c q^6, since the subtracted terms have orders q^2 and q^4. In h_5-h_3^2, the degree-four leading terms cancel and degrees 3,2,1,0 are >=c times q^5,q^10,q^15,q^20: the subtracted terms have orders q^3,q^6,q^9,q^12. In h_2 h_4-h_3^2, the degree-four terms cancel; degrees 3,2,1,0 are >=c times q^4,q^8,q^12,q^14, again dominating q^3,q^6,q^9,q^12. The resulting polynomial bounds dominate respectively c q^3(z+q^3), c q^5(z+q^5)^3, and c q^4(z+q^2)(z+q^4)^2, with smaller constants if needed. Divide by the comparable positive denominators. In h_4-h_2 h_3 the cubic terms cancel and degrees 2,1,0 have absolute coefficients <=C q^4,C q^8,C q^12, proving the bound on B.

## 3. Infinite tails and the unshifted operator

Use the true positive diagonal normalization R_s(i,j)=m_(s+i+j)/sqrt(m_(s+2i)m_(s+2j)), s=0,1. It is enough to prove PSD on l^2(N_0), since finite principal PSD is equivalent by density and the Stieltjes criterion. Each operator is bounded: the finite head, square-summable cross rows and summable Gaussian tail estimates below prove this directly.

For i,j>=3, s=0,1, the diagonal is exactly 1 and off-diagonal entries are O(q^(-(i-j)^2)), by the bounds for n>=6. Thus the tail T_s satisfies ||T_s-I||=O(q^(-1)), by the row/column sum estimate. Let E_i denote the cross row from i=0,1,2 to this tail. For s=1, their l^2 norms are respectively O(q^(-6)), O(q^(-4)), O(q^(-1)). To see this, if n=1+i+j>=6 use h_n<=C q^(n(n-1)), h_d>=c q^(d(d-1)) for every d>=1, giving q^(-(i-j)^2). The exceptional pairs (0,3),(0,4),(1,3) use h_4<=C q^15,h_5<=C q^20 and the same diagonal lower bounds, giving q^(-6), q^(-16), q^(-4). This proves the claimed summable bounds. For s=0, rows i=1,2 have O(q^(-1)) cross norm, by the same reasoning: exceptional (1,3),(1,4),(2,3) have bounds q^(-1),q^(-9),q^(-1). Row 0 has norm O(q^(-9/2)): its entries are sqrt(K) h_j/sqrt(h_(2j)), with K<=1+Rq; j=3,4,5 have bounds q^(-9/2),q^(-25/2),q^(-49/2), and j>=6 are O(sqrt(q) q^(-j^2)). These estimates include all q-large physical K.

For s=0 eliminate index 1 (pivot 1). The remaining head on 0,2 has diagonal 1-R_01^2 and A0 and off-diagonal R_02-R_01 R_12. In fact
|R_01|<=C sqrt(q)/sqrt(z+q^2),
|R_02|<=C sqrt(q)/sqrt(z+q^4),
and |R_12|<=1. Scale row and column 2 by A0^(-1/2). The resulting head tends uniformly to the 2x2 identity: R_01=O(q^(-1/2)), R_02/sqrt(A0)=O(q^(-3/2)), and
|R_01|/sqrt(A0)<=C sqrt(q)*sqrt((z+q^4)/(q^4(z+q^2)))=O(q^(-1/2)).
Eliminating index 1 changes the tail by E_1^T E_1, so it remains I+O(q^(-1)). The cross rows become E_0-R_01 E_1 and E_2-R_12 E_1; since A0^(-1/2)=O(sqrt(q)) on z<=Cq^5, the scaled cross norm is O(q^(-1/2)). The tail Schur correction is O(q^(-1)). Hence R_0 is strictly positive in normalized coordinates for this entire range.

For s=1 eliminate index 0 instead. The tail becomes T_1-E_0^T E_0=I+O(q^(-1)); its cross rows become E_i-R_1(0,i)E_0 for i=1,2. Since A,D>=0, the multiplying correlations have absolute value <=1. Scale the first remaining head row/column by A^(-1/2)=O(q), on z<=Cq^5. The scaled cross norm is O(q^(-1)), so the exact infinite-tail Schur complement differs from the correspondingly scaled finite S by O(q^(-2)). For z<=delta q^5,
|B|/sqrt(A)<=C_R q^(5/2)(z+q^4)^2/[sqrt(z+q^3)(z+q^5)^2]
<=C_R(q^(-1)+delta^(3/2)).
The last inequality splits z<=q^4 and z>=q^4. Since D is bounded below on z<=Cq^5, choosing delta>0 small gives strict positivity of this scaled 2x2 head, uniformly for z<=delta q^5 and all sufficiently large q. This establishes positivity all the way from z=0 without a missing low-scale range.

## 4. Unique zero at the critical scale

Write L=z/q^5, r=max(0,rho/q), H=(L+1+r)(L+1)^3. On every fixed compact L in [delta,C], use fixed scaling q (not A^(-1/2)) on row/column 1 of the shifted head after eliminating index 0. Polynomial expansion gives, uniformly in r in [0,R], with error O(q^(-1)) also for one L derivative,
q^2 A -> (2+r)/L,
q B -> (3+r)L/sqrt(H),
D -> 1-L^4/H.
For example (h_3-h_2^2)/q^8 -> (2+r)L; (h_4-h_2 h_3)/q^14 -> (3+r)L^2; (h_5-h_3^2)/q^20 -> H-L^4, with coefficientwise errors O(q^(-1)) in these fixed-degree polynomials. This follows from d_(n,1)/q^n=1+r+O(1/q), d_(n,j)/q^n=1+O_R(1/q) for j>=2. The normalized denominators on the compact interval are uniformly bounded away from zero.

The infinite Schur correction is O(q^(-2)) in C^1 as well. Indeed d/dL log h_n=sum_j q^5/(z+d_(n,j)), bounded uniformly for n<=5 by (n-1)/delta, and for n>=6 by 2(n-1)q^(5-n). Its second derivative is likewise bounded, using squared reciprocals. Hence normalized entry derivatives are bounded by constants times the same entry estimates. These summable bounds (and the second derivative bounds) justify operator-norm C^1 differentiability; the tail has derivative norm O(q^(-1)), the cross rows retain their O orders for derivatives, and the derivative of the inverse is -T^(-1)T'T^(-1). Eliminating 0 leaves the same bounds; scaling by q preserves the O(q^(-1)) cross norm in C^1.

Consequently the exact 2x2 Schur determinant converges in C^1, uniformly with O_R(q^(-1)) error on [delta,C], to
G_r(L)=F_r(L)/(L H).
Here the leading cubic coefficient of F is (2+r)(4+r)-(3+r)^2=-1, while its three other coefficients are strictly positive. In particular F/L^3=-1+A_r/L+B_r/L^2+C_r/L^3 is strictly decreasing from infinity to -1. Its unique positive root L(r) is simple and F'_r(L(r))<0. The root is continuous in r, so on [0,R] it is bounded away from zero and infinity, and G'_r at its root is uniformly negative. Choose delta small (also as in section 3) and C large so the roots lie strictly between. Uniform continuity gives a fixed neighborhood of the root graph on which G'_r< -c<0; outside this neighborhood the sign is uniformly bounded away from zero on the compact set. C^1 convergence now proves there is a unique zero L_*, that the sign changes from positive to negative there, and L_*=L(r)+O_R(q^(-1)). The first diagonal of the limiting 2x2 matrix is uniformly positive; hence the exact Schur matrix is PSD precisely for L<=L_* in this scale. At L_* it has rank one, with a one-dimensional kernel lifting uniquely through the invertible tail and first pivot.

For L>=C there is a finite negative witness, uniformly all the way to infinity. The first shifted 3x3 determinant divided by K^3 v^9 (if using the original P) is
D3=(h_3-h_2^2)(h_5-h_3^2)-(h_4-h_2 h_3)^2.
(The v^9 factor is the sum of the three row/column index totals for shift 1.) Its polynomial q^(-28)D3(q^5 L) converges coefficientwise, with O_R(q^(-1)) errors, to L F_r(L) by the displayed expansions. Divide by L^4 on L>=C. The error remains uniformly O_R(q^(-1)), while F_r/L^3<=-1/2 if C is chosen large enough uniformly in r. Thus D3<0 throughout L>=C. With section 3 and the known [0,u] positive region this proves the claimed connectedness. For fixed x,a,b, v~b/q and r tends to x/b, yielding the endpoint asymptotic.

## 5. Infinite-tail displacement from the finite 3x3 root

On the compact critical scale, the finite normalized determinant det(diag(q,1) S diag(q,1)) has the same C^1 limit G_r, and hence unique simple zero L_3 in the same root neighborhood; no zero above that neighborhood, by the preceding finite witness and uniform convergence. Its sign for smaller L follows from the small-scale estimates. For the shifted tail the only leading cross entry, after eliminating index 0 and scaling by q, is from row 2 to index 3:
R_1(2,3)=h_6/sqrt(h_5 h_7)
=q^(-1) sqrt((1+r)/H)+O_R(q^(-2)).
Indeed h_6/q^30 and h_7/q^42 tend to 1+r with error O_R(q^(-1)), from their explicit products. All other entries of this cross row have total norm O(q^(-4)), the scaled row 1 has norm O(q^(-3)), and the adjustment from E_0 is O(q^(-6)). The inverse tail is I+O(q^(-1)). The Schur correction therefore equals diag(0,(1+r)/(H q^2))+O_R(q^(-3)) in operator norm. Taking determinants gives
det(S_full) = det(S_finite_scaled) - ((2+r)/L)(1+r)/(H q^2) + O_R(q^(-3)).
Both roots lie within O_R(q^(-1)) of L(r), and the finite derivative there equals G'_r(L(r))+O_R(q^(-1)). Evaluate at L_* and use the mean value theorem between the roots. Since G'_r(L(r))=F'_r(L(r))/(L(r) H(L(r))), the claimed positive q^(-2) displacement follows.

## 6. Evidence and limits

The companion checker ../sims/check-large-q-frontier-agent28.py uses exact SymPy polynomial identities and 75-digit finite-section diagnostics at r=0,1/2,2 and q=25,100,400,2000,10000. It verifies all four limiting polynomial identities and 13 head-coefficient leading terms. The finite 3x3 versus 6x6 root gaps have the predicted positive sign and converge after multiplying by q^2 to the explicit displacement constant. Convergence is slow for moderate q (the constants depend on r); this is diagnostic only. The proof instead uses uniform analytic estimates on the entire infinite tail. No claim is made for all q>1 or unbounded rho/q, nor is the original y=0 joint coefficientwise conjecture decided.

Next: extend connectedness beyond the large-q bounded-ratio regime, for example by proving sign monotonicity of the effective Schur eigenvalue or by finding a disconnected example. This result rules out such an example along every fixed-parameter large-q limit and provides an asymptotically exact benchmark for further work.
