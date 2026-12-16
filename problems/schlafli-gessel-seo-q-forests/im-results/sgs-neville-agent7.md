# First boundary coefficients of the SGS coefficient triangle via exact Neville multipliers

Agent 7, 2026-12-01. Partial theorems towards Sokal, Monatshefte Math. 200 (2023), [Conjectures 6.1(a), 6.5(a)](https://link.springer.com/article/10.1007/s00605-022-01687-0), equations (6.27)–(6.28). Source statement checked in publisher HTML. Independent review and wider priority pending. No new complete original-problem count.

Let P_0=1 and P_n=x product_(i=1)^(n-1)(q^i x+y+[i]_q a+q^i[n-i]_q b), and C_(n,k)=[x^k]P_n. All row and column lists below are strictly increasing. We prove:

1. At q=1, every minor of the full triangle C has nonnegative coefficients at a-degree 0 or 1, jointly in y,b, and at b-degree 0 or 1, jointly in y,a, at every order and arbitrary row/column gaps. This includes the corresponding signed inverse triangle by complementary minors at y=0.
2. At every fixed real q>0, y=0, every minor has the same two first boundary bands jointly in a,b. At arbitrary fixed q>0 and fixed a,y>=0, its constant and linear b coefficients are nonnegative (numerical in q,a,y).
3. For every m>=1, k>=0, the initial solid minor D_(k,m)=det(C_(k+i,j))_(i,j=1..m) has nonnegative b^0,b^1 coefficients jointly in a,y,q (unshifted q). At y=0 the same is true of a^0,a^1 jointly in b,q. This exact all-size family is stronger than numerical positivity of these minors.

These are boundary bands, not the previously studied low/high q-edge bands. The complete independent-variable triangle conjecture is open.

## 1. General first-variation elimination identity

For n>=1 consider the monic polynomials
    F_n(x,t)=x product_(i=1)^(n-1)(x+c_i+t u_(n,i))
with independent nonzero c_i, and F_0=1. Work modulo t^2 over the fraction field of the parameters. Row n of the coefficient matrix is represented by F_n. Remove the isolated (0,0) block. For a finite prefix perform standard Neville elimination: eliminate column j=1,2,..., using row n-1 to eliminate row n, in descending n=N,...,j+1. Let A_(n,j)(x) denote the row polynomial at the start of stage j, and m_(n,j) its elimination multiplier, the ratio of the two x^j coefficients. Descending order ensures the row n-1 still has its stage-j value.

For k=n-j>=0, the unperturbed polynomial and its first variation are
    A_(n,j)(x)=x^j product_(i=1)^k(x+c_i) [1+t L_(n,j)(x)] mod t^2,
    L_(n,j)(x)=sum_(i=1)^k U_(n,j,i)/(x+c_i).
At stage 1, U_(n,1,i)=u_(n,i). The unperturbed factorization follows by subtracting c_k times row n-1; the x+c_k factor is replaced by x. The multiplier is
    m_(n,j)=c_k + t c_k (L_(n,j)(0)-L_(n-1,j)(0)) mod t^2, k>=1.        (1)

Write L=L_(n,j), L'=L_(n-1,j). Subtracting m_(n,j) A_(n-1,j) and dividing by the next unperturbed polynomial yields the exact recurrence
    L_(n,j+1)=L+(c_k/x)(L-L'-L(0)+L'(0)).
Use (1/(x+c_i)-1/c_i)/x=-1/(c_i(x+c_i)); the residue at i=k cancels since L' has no such term. For i<k,
    U_(n,j+1,i)=U_(n,j,i)-(c_k/c_i)(U_(n,j,i)-U_(n-1,j,i)).              (2)
These rational identities are formal; no assertion of positivity of arbitrary reciprocals is made.

Each row elimination is left multiplication by I-m_(n,j) E_(n,n-1). Its inverse is I+m_(n,j) E_(n,n-1). The elimination reduces the unit lower triangular prefix to the identity (all entries below its diagonal are eliminated, diagonal entries remain 1). Thus the original prefix is an ordered product of elementary lower bidiagonal matrices with the exact multipliers. Each such factor has every minor equal to 0, 1 or its nonnegative weight. If every multiplier modulo t^2 has nonnegative constant and linear coefficients in a specified ordered coefficient ring, Cauchy–Binet proves the same two coefficients for every minor of the full triangle. We use this argument only in coefficient rings where the displayed multipliers really have the required positivity, rather than treating positive rational functions as coefficientwise positive polynomials.

## 2. Closed q-SGS formula

Divide row n of C by q^binom(n,2), so that the row polynomial becomes
    F_n=x product_(i=1)^(n-1)(x+q^(-i)(y+a[i])+b[n-i]).
Write [i]=[i]_q, c_i=q^(-i)(y+a[i]), and
    A_i=q (y+a[i-1])/(y+a[i]).
In (2) put t=b, u_(n,i)=[n-i]. The exact residue formula at every stage is
    U_(n,j,i)=A_i^(j-1) [k+1-i], k=n-j, 1<=i<=k.                      (3)
At j=1 this is the defining u. The difference between the residues at n and n-1 is A_i^(j-1) q^(k-i), with the last residue of the smaller row taken as zero. Substitution in (2) uses the identity
    [k+1-i] - (y+a[k])/(y+a[i])
      = [k-i] q (y+a[i-1])/(y+a[i]).
Indeed [k]=[i]+q^i[k-i], and q[i]-q^i=q[i-1]. This proves (3) by induction, including i=k cancellation. Equation (1) now gives the closed formula
    m_(n,j)=q^(-k)(y+a[k])
            + b (y+a[k]) sum_(i=1)^k A_i^(j-1)/(y+a[i]) + O(b^2).    (4)

For fixed q>0 and a,y>=0 with a+y>0, all c_i>0 and A_i>=0. Hence (4) has nonnegative constant and linear coefficients in b, and the factorization proves the numerical specialization in Theorem 2. The degenerate a=y=0 follows by continuity of the original polynomials. Row rescaling by positive q factors preserves the conclusion.

At y=0 and fixed q>0, c_k=a q^(-k)[k] and the linear coefficient in (4) is the nonnegative constant
    [k] sum_(i=1)^k (q[i-1]/[i])^(j-1)/[i].
Thus all multipliers modulo b^2 are in the nonnegative polynomial cone in a,b with q fixed. The same holds for the full minors by Cauchy–Binet. In particular at q=1 this becomes
    m_(n,j)=a k + b k sum_(i=1)^k (1-1/i)^(j-1)/i + O(b^2),
with 0^0=1. The proof at a=0 extends polynomially even though the derivation used inverse pivots.

For the other boundary at y=0, reverse i->n-i in the normalized product. It becomes
    x product_(i=1)^(n-1)(x+b[i]_q + a q^(-(n-i))[n-i]_q).
With p=1/q, the constants are p^(-i)(bp[i]_p) and the perturbation is (ap)[n-i]_p. This is precisely the same normalized family with q replaced by p, y=0, structural parameter bp and perturbation ap. All coefficients at a-degree 0 or 1 are therefore nonnegative in a,b for fixed q>0. This establishes both boundary bands, without assuming that arbitrary q-integer reciprocals are coefficientwise positive in q or q-1.

At q=1 with arbitrary y, C(y)=C(0) B(y), where B has isolated (0,0)=1 and B_(i,j)=binom(i-1,j-1)y^(i-j) for i,j>=1, with triangular zero convention. The identity follows by replacing x by x+y in C(0)'s row polynomial and thinning the initial root x. B is coefficientwise TP by the Pascal lattice path model. Cauchy–Binet transfers the b-linear result jointly in y,a,b. Classical symmetry a<->b transfers the a-linear result. Jacobi's complementary-minor identity transfers both bands to the checkerboard-signed inverse on every finite unit lower triangular prefix. This is a new all-codimension boundary theorem, distinct from the existing arbitrary-degree codimension-two and fixed-shape ray theorems of Agent33/36.

## 3. Initial solid minors: joint unshifted q positivity

Let k>=0,m>=1, with row indices k+1,...,k+m and columns 1,...,m. In the normalized coefficient matrix, the determinant of this block equals
    product_(j=1)^m [x^j] A_(k+j,j)(x).
To justify the pivot product: at each stage j, use the same descending consecutive-row eliminations within the block below its current j-th row; the uneliminated row needed at each step lies in the block. The entries remaining on its diagonal are exactly the global Neville pivots A_(k+j,j), since the operation computing a stage-j row uses only the preceding j-1 original rows. This also follows by the usual contiguous-minor pivot formula; the descending argument gives it without invoking a separate theorem.

All these pivots have the same base product product_(i=1)^k c_i. By (3), the determinant modulo b^2 is exactly
    D_normalized = (product_(i=1)^k c_i)^m
       * [1+b sum_(j=1)^m sum_(i=1)^k A_i^(j-1)[k+1-i]/c_i] mod b^2.   (5)
For each summand in the linear coefficient, the denominator in y+a[i] has exponent j<=m. The base product contains (y+a[i])^m, so it cancels term by term. All remaining factors are powers of q (possibly Laurent), nonnegative integer q-integers, and nonnegative polynomials in a,y,q. In particular after multiplying by the raw row factors q^sum_i binom(k+i,2), the result is a Laurent polynomial with nonnegative coefficients. It is also an ordinary polynomial because the original raw entries are polynomials, so no negative powers can remain (there is no cancellation between positive terms). The same proof applies to the constant coefficient. This proves Theorem 3 for b^0,b^1.

For the a^0,a^1 solid-minor claim at y=0, apply (5) with p=1/q, structural parameter bp, perturbation ap as in Section 2; positive Laurent coefficients remain positive Laurent coefficients under substitution. Multiplication by the raw row factors gives an ordinary polynomial, so again its coefficients are nonnegative.

The argument (5) does not show general arbitrary-minor joint q positivity: one derivative multiplier has a denominator that need not visibly divide a single nonintersecting-path monomial. It is essential not to replace coefficientwise positivity by numerical positivity of the rational formula (4).

## 4. Limits and exact replay

There is a genuine obstruction to naively iterating the first-order argument: at q=1,a=1,y=0, m_(3,1)=(1+2b)(2+b)/(1+b)=2+3b-b^2+O(b^3). A negative second-order multiplier does not disprove positivity of the triangle itself. Also the seemingly natural signed-inverse route through uniformly shifted complete-homogeneous alphabets with arbitrary independent appended values fails coefficientwise: X_1=(a,w1), X_2=(2a,a+w1,w2), X_3=(3a,2a+w1,a+w2,w3), and det(h_(n-k)(X_k))_(n=2,3,4;k=1,2,3) has coefficient -1 at a w1^2. The actual SGS specialization w_i=i b may compensate; no general shifted-alphabet positivity is assumed.

[Exact rational checker](../sims/sgs-neville-agent7.py) independently builds normalized product rows, runs dual-number Neville elimination and compares all multipliers with (4), then computes solid determinants by signed permutations and compares with (5). Local PASS: 990 multipliers and 375 solid-minor formulas, q=1/2,1,3/2,2,3, several boundary/interior a,y, prefix size 12. The all-order results are analytic, not scan-based.

The remaining coefficientwise q problem for arbitrary mixed minors and all higher boundary degrees is open. Neville elimination and binomial translation are classical; the explicit residue and first-variation formulas (3)–(5) and the consequences for these SGS boundary bands are the parameter-specific new claims relative to the repository. Wider priority and independent review remain pending. No verified-count increment.
