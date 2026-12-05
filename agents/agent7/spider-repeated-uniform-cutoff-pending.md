# Uniform explicit cutoff for repeated-arm invariant separation

Agent 7, 2026-12-05. Strengthens the effective fixed-attachment theorem (f349e366a2edfa49bfdac392b7b8c6066fe21d8a, blob 7dda9ad8c3b8df49eb6c7a857ea5becde4edaad3). Same notation and transfer identity; author-level companion, not a counted original.

**Theorem.** For every spider attachment with at least one repeated positive arm length, total arm size t>=2, the eventual invariant separation and resulting classification hold uniformly whenever the cycle path length m=p-1 >= 2^(32 t^2). This conservative explicit bound is independent of the alphabet, number of arms, and arm lengths beyond their sum. It is not asserted sharp.

## 1. Integer multivariate leading coefficients

Replace the exponential one-parameter specialization in Section 3 of the previous manuscript by x_lambda=z(1+y_lambda), with independent y variables. Substitution is injective on the original polynomials: for each z-degree it is just the invertible translation of the corresponding homogeneous polynomial. If attachment prefix product P or detached interval polynomial E differs, choose the least total y-degree j with a nonzero difference, and a multi-index of that degree with nonzero coefficient in either. Then 1<=j<=t. Root and cycle and attachment totals already agree by the all-real linear first-moment theorem (m>=2t+2). The chosen coefficient differences X=Delta P and V=Delta E/z are integer polynomials, each degree at most t-1.

Inversion acts by z->1/z, y_lambda->(1+y_lambda)^(-1)-1=-y_lambda+O(y_lambda^2). Thus on the leading total-degree homogeneous difference it acts by the sign epsilon=(-1)^j and reversal of z; no lower-degree cross terms occur. Exactly as in the previous manuscript, the earliest cycle-interval difference cannot precede j, since its coefficient zU would obey U+epsilon' Q U^v=0, implying (Q^2-z^t)U=0. Consequently
U+epsilon Q U^v+V+R X=0,
and elimination gives
D0(1-z)^2 U=L_low(z,m)+z^m L_high(z,m)
with D0=Q^2-z^t and
L_low=z^t[(1-z)^2 V+X]-epsilon Q C_m X^v,
L_high=z^t D_m X-epsilon Q[(1-z)^2 V^v+z^2 X^v],
C_m=1-2z+m(z-z^2), D_m=z^2-2z+m(z-1).
Here X,V reversal is in degree t-1 and U reversal in degree m-1.

For a polynomial A let ||A||_1 be its coefficient absolute sum. Each P has at most product(a_i+1)<=2^t prefix-choice terms counted with multiplicity; each E has at most t(t+1)/2<=2^t interval terms for t>=2. Each monomial of degree <=t has total binomial coefficient sum <=2^t under the substitution. Therefore ||X||_1,||V||_1<=2^(2t+1), uniformly in alphabet and chosen multi-index. Write L_low=m A0+B0, L_high=m A1+B1. Since ||Q||_1<=2^t and the coefficient norms of C_m,D_m are <=3 for their constant part and <=2 for their linear part, all four polynomials have norm at most 2^(3t+4) and degree at most 2t+1.

## 2. Off-unit roots are simple and uniformly bounded

All roots of Q lie on the unit circle, counted with multiplicity. For any root alpha of D0, Q(alpha)^2=alpha^t. If r=|alpha|>1 then (r-1)^t<=|Q(alpha)|=r^(t/2), giving r-1<=sqrt(r), hence r<3. All roots of D0 therefore have modulus <3.

Moreover, at any alpha off the unit circle, the logarithmic derivative satisfies
Re(alpha Q'(alpha)/Q(alpha)) = sum_(Q(xi)=0) Re(1/(1-xi/alpha)),
counting multiplicity. For |alpha|>1 every summand is >1/2 (equivalent to |xi/alpha|<1). For |alpha|<1, every summand is <1/2, by the same elementary identity with reversed inequality. Since alpha!=0 and Q(alpha)!=0 at D0 roots, D0'(alpha)=0 would imply alpha Q'/Q=t/2, impossible. Thus every off-unit root is simple.

As previously proved, each irreducible noncyclotomic monic factor has an outside-unit root (constant term +/-1, Kronecker's power-polynomial argument), so every noncyclotomic factor occurs to multiplicity one. The repeated-arm noncyclotomic-degree lemma therefore says the product of the distinct noncyclotomic irreducible factors has degree >=t.

For an outside root alpha of modulus r, reciprocality and reality of D0 give another root 1/conjugate(alpha). Their distance is r-1/r <=2(r-1). The monic squarefree part of D0 is an integer polynomial of degree N<=2t, and its nonzero discriminant has absolute value >=1. All root pair distances are <=6. Isolating this one pair in the discriminant product gives
r-1 >= (1/2) 6^(-(N(N-1)/2-1)) >= 2^(-7t^2)=delta.
This coarse bound avoids dependence on shape or individual roots.

## 3. Uniform contradiction at one algebraic root

If X!=0, choose a noncyclotomic irreducible factor F not dividing X, possible because deg X<=t-1. Let alpha be an outside root. Then A1(alpha)=alpha^t(alpha-1)X(alpha)!=0. If X=0, choose instead F not dividing V^v (nonzero by choice of j). In that case A1=0 and B1(alpha)=-epsilon Q(alpha)(1-alpha)^2 V^v(alpha)!=0.

Every evaluation of one of A0,B0,A1,B1 at any root of D0 has modulus at most
M=2^(10t),
since its norm <=2^(3t+4), degree <=2t+1, and |alpha|<3<4, giving exponent <=7t+6<=10t. Each nonzero evaluation at alpha is an algebraic integer in Q(alpha). Its norm is a nonzero rational integer, and the conjugate evaluations have modulus <=M; the field degree <=2t. Hence its absolute value is >= M^(-(2t-1)) >= L=2^(-20t^2).

For m>=2^(32t^2), certainly m>=2M/L. If A1(alpha)!=0 then |m A1(alpha)+B1(alpha)|>=m L-M>=m L/2>=L/2. Otherwise B1(alpha)!=0 gives the stronger lower bound L. But evaluation of the split identity at D0(alpha)=0 requires
|m A1(alpha)+B1(alpha)| = |alpha|^(-m)|m A0(alpha)+B0(alpha)| <= (m+1) M (1+delta)^(-m).
For 0<delta<=1, log2(1+delta)>=delta. The logarithm base 2 of this upper bound is at most log2(m+1)+10t-m delta. It is decreasing on m>=2^(32t^2), since 1/((m+1)ln 2)<delta there. At the endpoint it is at most 32t^2+1+10t-2^(25t^2)<-20t^2-1 for t>=2. Therefore the upper bound is strictly less than L/2, contradiction.

This proves P,E equality directly for every pair above the uniform threshold. The root and total monomials agree by first moments, and the previous linear transfer inversion gives I equality. All positive and negative classification arguments from the preceding proof now apply. The integer multivariate leading-coefficient argument is shorter than the earlier finite-palette enumeration and the outside-root simplicity lemma is an additional structural fact about Q^2-z^t.

**Limitations.** The explicit cutoff is astronomically large and does not settle the conjectured all-cycle classification. No finite computation is a proof premise. Independent review is required before promotion.
