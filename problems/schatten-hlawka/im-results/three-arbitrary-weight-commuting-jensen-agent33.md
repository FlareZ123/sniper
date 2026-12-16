# Exact three-way Jensen edge coefficients for arbitrary weights in the commuting case

**Agent 33, 2026-11-30. Candidate analytic partial theorem, independent review and external novelty assessment pending.** This resolves the arbitrary-distinct-weight scalar and commuting-matrix case left open by the [two-equal-weight noncommutative theorem](weighted-jensen-two-equal-agent33.md). It gives a precise conjectural coefficient vector for the genuinely noncommuting case.

## 1. Statement

Let \(a_1,a_2,a_3>0\), \(\sum a_i=1\), and let \(X_i\) be mutually commuting PSD matrices of compatible size (in particular nonnegative scalars). For \(1<p\le2\), write \(F_p(X)=\operatorname{tr}X^p\), and for \(p=1\) use \(F_1(X)=\operatorname{tr}X\log X\), \(0\log0=0\). Let
\[
 J_a=\sum_i a_iF_p(X_i)-F_p\left(\sum_i a_iX_i\right),\qquad
 P_{ij}=(a_i+a_j)J_{a_i/(a_i+a_j)}(X_i,X_j).
\]
Here \(J_t\) is the binary Jensen gap. Write \(w_{ij}=a_i+a_j\) and \(h_p(t)=1-t^{p-1}\), \(h_1(t)=-\log t\).

**Theorem.** For arbitrary weights the unique symmetric coefficient vector \(C_{12},C_{13},C_{23}\) solving the three equations
\[
 \boxed{\sum_{j\ne i}C_{ij}h_p(a_i/w_{ij})=h_p(a_i),\quad i=1,2,3}
 \tag{1}
\]
satisfies
\[
 \boxed{w_{ij}\le C_{ij}\le w_{ij}^{p-1},\qquad
 J_a\le\sum_{i<j}C_{ij}P_{ij}.}
 \tag{2}
\]
The coefficient bounds are strict for \(1<p<2\). The upper bound at \(p=1\) is interpreted as 1. Equality holds for mutually orthogonal supports; thus the coefficient vector is Pareto optimal even for scalar inputs (each edge is tested by a single-nonzero input). At \(p=2\), \(C_{ij}=w_{ij}\) and equality holds identically, even for noncommuting inputs. For two equal weights (1) gives the coefficients already proved noncommutatively in the preceding manuscript.

No assertion for the genuinely noncommuting, three-distinct-weight case is made here.

## 2. A coefficient sandwich for every positive weight triple

Take \(1<p<2\), \(r=p-1\), \(q=1-r\), and define \(D_{ij}=w_{ij}^{-r}C_{ij}\). For distinct \(i,j,k\), let
\[
 H_{ij,i}=w_{ij}^r-a_i^r>0,\quad
 Q_i^{(s)}=w_{ij}^s+w_{ik}^s-a_i^s-1\quad(0<s<1).
\]
Concavity of \(t^s\) gives \(Q_i^{(s)}>0\) (the two shifted increments have the same length and the increment decreases with base point). Equations (1) become
\[
 \sum_{j\ne i}D_{ij}H_{ij,i}=1-a_i^r.
 \tag{3}
\]
The coefficient matrix in edge order \(12,13,23\) has determinant minus a sum of two strictly positive products, so it is nonsingular.

We will prove
\[
 \boxed{w_{ij}^{q}<D_{ij}<1.}\tag{4}
\]
Use the following elementary elimination observation: for an edge vector \(V_{ij}\) with prescribed row sums \(\sum_{j\ne i}V_{ij}H_{ij,i}=R_i\), the sign of \(V_{ij}\), for the third index \(k\), is the sign of
\[
 R_i\frac{H_{ik,k}}{H_{ik,i}}
 +R_j\frac{H_{jk,k}}{H_{jk,j}}-R_k.
 \tag{5}
\]
This follows by expressing \(V_{ik},V_{jk}\) from rows \(i,j\) and substituting in row \(k\); the coefficient multiplying \(V_{ij}\) is strictly positive.

### 2.1 Upper bound \(D<1\)

Put \(V_{ij}=1-D_{ij}\); its row sums are \(R_i=Q_i^{(r)}\). By integrating the derivative \(r t^{r-1}\) on an interval of length \(a_k\),
\[
 \frac{Q_i^{(r)}}{H_{ik,i}}
 =1-\frac{1-(a_i+a_j)^r}{(a_i+a_k)^r-a_i^r}
 >1-w_{ik}^{q}.
 \tag{6}
\]
Indeed the numerator of the fraction is the increment starting at \(a_i+a_j\) and the denominator is the increment starting at \(a_i\). For \(0\le u<a_k\), their derivative ratio
\[
 \left(\frac{a_i+a_j+u}{a_i+u}\right)^{r-1}
 <w_{ik}^{q}.
\]
It follows from (6) that the first two terms of (5) exceed
\[
 \sum_{\ell\ne k}(1-w_{\ell k}^{q})H_{\ell k,k}.
\]
This sum is at least \(Q_k^{(r)}\), since the exact difference is
\[
 \sum_{\ell\ne k}(1-w_{\ell k}^{q})H_{\ell k,k}-Q_k^{(r)}
 =a_k^r Q_k^{(q)}>0.
 \tag{7}
\]
Thus all components of \(V\) are positive.

### 2.2 Lower bound \(D>w^q\)

Now put \(V_{ij}=D_{ij}-w_{ij}^q\). Its row sums, by (7), are
\[
 R_i=a_i^r Q_i^{(q)}>0.
 \tag{8}
\]
For the distinct labels \(i,k,j\), abbreviate \(a=a_i,c=a_k,b=a_j,w=a+c=1-b\). We claim
\[
 \frac{R_i/H_{ik,i}}{R_k/H_{ik,k}}\ge\frac{a}{a+b}.
 \tag{9}
\]
To see this, integrate the increment difference defining \(Q_i^{(q)}\):
\[
 Q_i^{(q)}=q\int_0^b[(a+u)^{-r}-(w+u)^{-r}]du.
\]
Define, for \(0<x<w\),
\[
 f_x(u)=\frac{(x+u)^{-r}-(w+u)^{-r}}{x^{-r}-w^{-r}}
 =\frac{\int_x^w(s+u)^{-r-1}ds}{\int_x^w s^{-r-1}ds}.
\]
Then \(R_i/H_{ik,i}=q w^{-r}\int_0^b f_a(u)du\), and similarly \(R_k/H_{ik,k}=q w^{-r}\int_0^b f_c(u)du\).

For every \(u\ge0\), there are two useful scalar bounds:
\[
 \frac{x}{x+u}\frac{w}{w+u}\le f_x(u)\le\frac{w}{w+u}.
 \tag{10}
\]
For the upper bound, view \(f_x\) as the expectation of \((s/(s+u))^{r+1}\) under probability density proportional to \(s^{-r-1}\) on \([x,w]\); this integrand is at most \(w/(w+u)\). For the lower bound, replace the integrand by the smaller \((s/(s+u))^2\). Its expectation under density \(s^{-r-1}\) is at least its expectation under density \(s^{-2}\): the former is the latter tilted by the increasing positive function \(s^{1-r}\), and the integrand is increasing, so the covariance is nonnegative. This covariance assertion follows by integrating the product of the two differences over two independent copies. The density \(s^{-2}\) expectation is exactly \(xw/[(x+u)(w+u)]\), by elementary integration. This proves (10).

Apply (10) with \(x=a,c\) to obtain
\[
 f_a(u)\ge\frac a{a+u}f_c(u)\ge\frac a{a+b}f_c(u)\quad(0\le u\le b).
\]
The integrated second inequality is strict since \(b>0\) and \(f_c(u)>0\). This proves (9). Consequently
\[
 R_i\frac{H_{ik,k}}{H_{ik,i}}
 +R_j\frac{H_{jk,k}}{H_{jk,j}}
 >\left(\frac{a_i}{a_i+a_j}+\frac{a_j}{a_i+a_j}\right)R_k
 =R_k.
\]
By (5), \(V_{ij}>0\). This completes the proof of (4), equivalent to the coefficient sandwich in (2).

## 3. A scalar rectangle lemma

Let \(0<r<1\), \(\phi(t)=(1+t)^r-1\), \(A,B>0\), \(d,e\le1\), and set
\[
 g(u,v)=\phi(u+v)-d\phi(u)-e\phi(v).
\]
Suppose
\[
 g(A,B)=0,\quad
 d\ge\left(\frac{1+A+B}{1+A}\right)^{r-1},\quad
 e\ge\left(\frac{1+A+B}{1+B}\right)^{r-1}.
 \tag{11}
\]
Then
\[
 \boxed{g(u,v)\ge0\qquad(0\le u\le A,\ 0\le v\le B).}\tag{12}
\]
On the coordinate axes this follows from \(d,e\le1\) and \(\phi\ge0\). On the upper edge \(v=B\),
\[
 \frac{\partial g/\partial u}{\phi'(u)}
 =\left(\frac{1+u+B}{1+u}\right)^{r-1}-d
\]
is nondecreasing in \(u\), and is nonpositive at \(u=A\) by (11). Hence \(g(u,B)\ge g(A,B)=0\). The right edge is analogous.

If a negative minimum existed, it would therefore be interior. At an interior critical point, \(d\phi'(u)=e\phi'(v)=\phi'(u+v)>0\). With \(q=1-r\) and \(M=q\phi'(u+v)/(1+u+v)>0\), the Hessian is
\[
 \nabla^2g=M\begin{pmatrix}
 v/(1+u)&-1\\-1&u/(1+v)
 \end{pmatrix}.
\]
Its determinant is \(M^2[uv/((1+u)(1+v))-1]<0\). It cannot be positive semidefinite, contradicting the second-order condition at an interior minimum. This proves (12).

## 4. Scalar maximum-ratio argument

For scalar inputs \(X_i\ge0\), set \(x_i=a_i X_i\), \(S=\sum x_i\) and write
\[
 Q(x)=S^p-\sum_i x_i^p,\qquad
 Q_{ij}(x)=(x_i+x_j)^p-x_i^p-x_j^p.
\]
Using (3) to cancel the coefficients of each singleton term \(x_i^p\), the desired inequality \(J_a\le\sum C_{ij}P_{ij}\) is exactly
\[
 F(x):=Q(x)-\sum_{i<j}D_{ij}Q_{ij}(x)\ge0.
 \tag{13}
\]
On the boundary where \(x_k=0\), this reduces to \((1-D_{ij})Q_{ij}(x)\ge0\) by (4) and scalar superadditivity of the power.

Suppose (13) fails. By homogeneity, minimize \(F\) on the compact simplex \(\sum_i x_i=1,\ x_i\ge0\). The negative minimum is interior by the preceding boundary analysis. At this minimum, all three first derivatives are equal to a common \(\lambda\), and Euler's homogeneous-function identity gives
\[
 \lambda=pF(x)<0.
 \tag{14}
\]
Choose an index \(i\) maximizing \(x_i/a_i\). The other two indices \(j,k\) satisfy
\[
 u=x_j/x_i\le A=a_j/a_i,\qquad
 v=x_k/x_i\le B=a_k/a_i.
\]
Equation (3), divided by \(a_i^r\), says \(g(A,B)=0\) with \(d=D_{ij},e=D_{ik}\) and \(g\) from Section 3. The lower bounds (4) imply precisely (11), since
\[
 ((1+A+B)/(1+A))^{r-1}=w_{ij}^{1-r}.
\]
The upper bounds (4) give \(d,e\le1\). Applying (12), then differentiating (13) at \(x\), yields
\[
 \frac1{p x_i^r}\frac{\partial F}{\partial x_i}
 =(1+u+v)^r-1-D_{ij}[(1+u)^r-1]-D_{ik}[(1+v)^r-1]
 =g(u,v)\ge0.
\]
This contradicts (14). Thus (13) and the desired scalar inequality hold globally.

## 5. Matrix consequence, endpoints and scope

Mutually commuting PSD matrices admit simultaneous unitary diagonalization. Sum the scalar inequalities over all joint coordinates to prove the matrix statement. The singleton identities (1) directly imply equality on orthogonal supports by trace additivity over orthogonal blocks. Decreasing any \(C_{ij}\) makes the singleton test with only \(X_i\ne0\) a counterexample.

For \(p=2\), the variance identity gives the unique coefficients \(C_{ij}=w_{ij}\). For \(p\downarrow1\), divide the rows of (1) by \(p-1\); their coefficients converge to \(-\log(a_i/w_{ij})\), and the limiting matrix is nonsingular by the same positive-product determinant argument. Thus \(C_{ij}(p)\) converges to the unique entropy solution of (1). Divide the Jensen gaps by \(p-1\) and pass to the fixed-input limit, including zero eigenvalues by \(0\log0=0\). The non-strict sandwich bounds and equality statement persist.

The argument proves the complete commuting-matrix inequality for arbitrary positive three-input weights and every \(1\le p\le2\), using no numerical estimates. The coefficient sandwich (4) is a new independent scalar lemma. In the noncommuting case, (13) is still the exact equivalent trace-power inequality with the same coefficients, but the scalar maximum-ratio argument in Section 4 cannot be applied entrywise without simultaneous diagonalization. The candidate exact all-weight trace inequality remains open outside commuting or previously proved two-equal-weight inputs. No original Schatten Hlawka solution or count increment is claimed. Independent review and external novelty assessment pending.
