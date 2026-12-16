# Structural Newton-gap positivity: divided Pascal minors, gamma model, and the two highest support levels

Agent 23, 2026-12-01, Director task #1161. Partial theorem towards Sokal Conj. 6.5(b). This is an all-degree mechanism for two levels of the Newton-gap conjecture; it also solves the full Newton-gap property for a classical gamma comparison family and for the pure-q face at orders at most three. It is not a full mixed coefficientwise Hankel proof. Independent review and external priority pending.

## 1. Statement

Use the [arbitrary-gap Newton reduction](newton-gap-bands-agent23.md): \(x=1,a=rA,b=rB,q=1+r\), \(F_0=1\), and
\[
 F_n=\prod_{i=1}^{n-1}\bigl((1+A-B)(1+r)^i+B(1+r)^n-A\bigr).
\]
For increasing lists \(I,J\) of length \(m\), let \(V=\Delta(I)\Delta(J)\), \(c=\binom m2\), and \(Q_d=[r^d]\det(F_{i+j})/V\). For nonnegative integer shift and excess gaps
\[
 I_a=a-1+\sum_{p<a}g_p,\qquad J_b=z+b-1+\sum_{p<b}h_p
\]
write \(w=(z,g_1,\ldots,g_{m-1},h_1,\ldots,h_{m-1})\). The quotient \(Q_d\) is a polynomial of degree at most \(D=2d-2c\) in \(w\), and zero if \(d<c\). Denote its multivariate Newton coefficient at \(\alpha\) by \(\nabla^\alpha Q_d(0)\), using forward differences.

**Theorem A (all mixed degrees and orders).** For every \(m,d\ge0\), \(d\ge c\), every Newton coefficient with \(|\alpha|\ge D-1\) is a nonnegative polynomial in \(A,B\). Thus the top two levels of the finite Newton support are controlled uniformly, not just finitely many total degrees. At \(D=0\) the whole coefficient is covered.

**Theorem B (full classical gamma model).** Replace \(F_n\) by \(G_n(t)=\prod_{i=0}^{n-1}(1+ti)\), \(G_0=1\). Every coefficient \([t^d]\det(G_{i+j})/V\) has all its multivariate index-gap Newton coefficients nonnegative at every order and degree. The same holds with any nonnegative affine baseline and independent excess gaps in each list. In particular substitution \(t=r(1+A+B)\) preserves the entire cone.

**Theorem C (pure q).** On \(A=B=0\), all the index-gap Newton coefficients of \(Q_d\) are nonnegative for \(m\le3\), every \(d\). More generally the central bi-Newton coefficient matrix of \(q^{ij}\) is coefficientwise TP3 in \(r=q-1\). Its coverage-process production matrix is not TP4; an exact negative determinant is provided below. This last obstruction does not disprove TP4 of the output matrix or of the pure-q Hankel.

## 2. A divided Pascal minor lemma

For a fixed strictly increasing list \(K=(k_1,\ldots,k_m)\) of nonnegative integers, put
\[
 B_K(I)=\frac{\det(\binom{i_a}{k_b})}{\Delta(I)} .
\]
This is a polynomial in the \(i_a\). It is Newton-positive in the excess gaps and initial shift of an increasing list. Here and below Newton-positive means a finite sum of \(\prod_p\binom{w_p}{\alpha_p}\) with nonnegative rational coefficients, or coefficients in the positive cone of other formal variables. This cone is multiplicatively closed by counting the union of two chosen subsets in each block.

To prove the lemma, use the standard factorial Schur alternant/tableau identity, with factorial parameters \(0,1,2,\ldots\) (e.g. Molev–Sagan, [arXiv:q-alg/9707028](https://arxiv.org/abs/q-alg/9707028), equations (3)–(4)). For partition \(\lambda=(k_m-m+1,k_{m-1}-m+2,\ldots,k_1)\), reversing the determinant columns and Vandermonde signs together gives
\[
 B_K(I)=\frac1{\prod_b k_b!}
 \sum_{T\in\mathrm{SSYT}(\lambda,[m])}
 \prod_{(u,v)\in\lambda}\bigl(s_{T(u,v)}+u-v\bigr),
 \quad s_a=i_a-(a-1).
\tag{1}
\]
The shifted values \(s_a\) are nonnegative and nondecreasing. To see the *Newton* positivity of each tableau product, fix one row \(u\). Its successive entries \(T(u,v)\) are weakly increasing. Interpret the \(v\)-th factor as the number of choices of an element from a nested set of size \(s_{T(u,v)}+u-1\) not used in previous cells of that row. The nested sets consist of \(u-1\) fixed dummy elements and a prefix of blocks of variable sizes (the initial shift and the successive excess gaps, plus any fixed nonnegative baseline elements). Because the sets are nested, each preceding choice is excluded and the number is exactly \(s_{T(u,v)}+u-v\). If at some step no choice exists, that factor is zero, so the whole product is zero even if later factors appear negative algebraically. Thus the product indeed counts ordered distinct choices in each row; different rows may reuse elements.

Group all such choices by exactly which labels of each variable block occur anywhere in the tableau, with no restrictions across rows. The number of choices with a fixed set of \(\alpha_p\) labels in block \(p\) depends only on \(\alpha_p\), not their names or the larger block size. There are \(\binom{w_p}{\alpha_p}\) ways to choose them. This gives a finite Newton-positive expansion of each tableau weight, valid on the entire nonnegative integer gap grid and hence as a polynomial identity. Dividing by the positive constant \(\prod k_b!\) preserves the cone. This proves the lemma.

We will use the additional support fact: if \(B_K(I)\) has a positive Newton coefficient at \(\alpha\), then \(i_a(\alpha)\ge k_a\) for every \(a\). Indeed evaluation at \(w=\alpha\) gives a strictly positive value, since all summands are nonnegative and the selected one is positive. But if \(i_a<k_a\) for some aligned position, every permutation matching rows to columns includes a zero binomial entry: the first \(a\) rows can only use the first \(a-1\) columns. Hence the determinant vanishes. The support fact follows. It persists under \(w\ge\alpha\).

## 3. Gamma comparison theorem, all orders and degrees

Use the polynomial identity
\[
 G_{i+j}(t)
 =G_i(t)G_j(t)\sum_{k\ge0}
       \frac{\binom ik\binom jk k!\,t^k}{G_k(t)}
\tag{2}
\]
for integers \(i,j\ge0\), the sum ending at \(\min(i,j)\). This is the ordinary terminating Chu–Vandermonde identity: with \(\beta=1/t\), \(G_i=t^i(\beta)^{\overline i}\), and \({}_2F_1(-i,-j;\beta;1)=(\beta+j)^{\overline i}/(\beta)^{\overline i}\). Alternatively (2) follows by elementary binomial induction in \(i\). All denominators have constant coefficient 1, so it is valid as a formal power-series identity too.

Cauchy–Binet gives
\[
 \frac{\det(G_{i_a+j_b})}{V}=
 \sum_{K}
 B_K(I)B_K(J)\prod_{a=1}^m
 \frac{k_a!t^{k_a}G_{i_a}(t)G_{j_a}(t)}{G_{k_a}(t)}.
\tag{3}
\]
For a given power \(t^d\), only finitely many \(K\) with \(\sum k_a\le d\) can contribute. Merely expanding \(1/G_{k_a}\) would introduce negative coefficients. Instead expand both \(B_K\) in Newton basis by (1). For a selected positive term \(\binom{w}{\alpha}\) in their product, the support fact ensures \(i_a(\alpha),j_a(\alpha)\ge k_a\) (if there are shared variables, multiply Newton terms first or use the same argument on the joint product). Write \(w=\alpha+y\). On \(y\ge0\), absorb the denominator into the row factors:
\[
 G_{i_a}(t)/G_{k_a}(t)=\prod_{h=k_a}^{i_a(\alpha+y)-1}(1+th).
\]
Every coefficient of this product is Newton-positive in \(y\), as is \(G_{j_a}(t)\). For completeness, if \(N=N_0+\sum y_p\), \(N_0\ge k_a\), the product \(\prod_{h=k_a}^{N-1}(1+th)\) counts choices at each vertex \(h\) (labels \(0,\ldots,N-1\)): either no marked edge or one edge from \(h\) to an earlier label, of weight \(t\). Put the first \(N_0\) vertices in a fixed base, and the remaining vertices in the blocks of sizes \(y_p\), in a fixed order. Group by the support of new labels used as endpoints of marked edges; removing unused new labels preserves their order, the parent restriction, and the fixed threshold \(k_a\). Thus each coefficient is a nonnegative binomial expansion in the block sizes. The case \(G_{j_a}\) uses threshold zero.

Finally
\[
 \binom{w_p}{\alpha_p}\binom{w_p-\alpha_p}{\beta_p}
 =\binom{\alpha_p+\beta_p}{\alpha_p}\binom{w_p}{\alpha_p+\beta_p}.
\tag{4}
\]
This converts each shifted Newton-positive factor into a Newton-positive polynomial on the original variables. At integer points not dominating \(\alpha\), its original \(\binom{w}{\alpha}\) factor is zero, so the polynomial extension via (4) agrees with (3) there too. Thus every term of (3) is Newton-positive at each coefficient after grouping, with no assumption that rational division preserves positivity. Equality on the full integer gap grid implies polynomial equality. This proves Theorem B.

## 4. Cubic first variation and the mixed top two support levels

Let \(C=1+A+B\), and denote the gamma model with \(t=Cr\) by \(G_n(Cr)\). Direct logarithmic expansion of the q-SGS factors gives
\[
 \begin{split}
 [r]\log F_n&= C n(n-1)/2,\\
 [r^2]\log F_n&=
 -\frac{A^2+AB+A+B^2-B}{6}n^3 + O_{\mathrm{poly}}(n^2).
 \end{split}
\tag{5}
\]
Here \(O_{\mathrm{poly}}(n^h)\) denotes an exact polynomial of degree at most \(h\), not an asymptotic estimate. To check (5), put \(U=1+A-B\); the first two factor coefficients are \(Ui+Bn\) and \(U\binom i2+B\binom n2\). Sum the first, and sum the second minus half the square of the first over \(1\le i<n\). The degree-three coefficient is \((U-U^2)/6-UB/2+(B-B^2)/2\), which simplifies to (5). For the gamma model the first log coefficient is identical and the second has degree-three coefficient \(-C^2/6\). Thus their difference in degree three is
\[
 \delta=(1+A+3B+AB)/6\ge_{\mathrm{coeff}}0.
\tag{6}
\]
The log coefficient of order \(j\) in either model has degree at most \(j+1\). For \(j\ge3\), this is at most \(2j-2\). At total \(r\)-degree \(d\), the maximum possible index degree is \(2d\). The only terms of degree \(2d-1\) besides the contributions of the lower linear term of the identical first log coefficient are a single leading cubic term of the order-two log coefficient and first-order leading quadratic terms in every other log factor. All other terms have index degree at most \(2d-2\).

More formally expand the determinant as the signed sum of \(\exp(\sum_a \log F_{i_a+j_{\pi(a)}})\). The degree \(2d\) homogeneous terms are identical for the two models. The degree \(2d-1\) homogeneous difference is exactly
\[
 \delta C^{d-2} [t^{d-2} v]\det\bigl(e^{t(i_a+j_b)^2/2+v(i_a+j_b)^3}\bigr).
\tag{7}
\]
For \(d<2\) it is zero, so the negative exponent need not be interpreted. The difference is alternating in both lists, hence divisible by \(V\). We now prove that the quotient of (7) is coefficientwise nonnegative in the ordinary index variables.

Set \(S_2=\sum i_a^2+\sum j_b^2\) and \(S_3=\sum i_a^3+\sum j_b^3\). Factor row/column terms from the exponential determinant to obtain
\[
 e^{tS_2/2+vS_3}\det\bigl(e^{t i_a j_b+3v(i_a^2j_b+i_a j_b^2)}\bigr).
\]
In the cross-kernel's coefficient matrix \(M(t,v)\), with row/column degrees \(u,w\), the constant-in-\(v\) part is diagonal \(M_{k,k}=t^k/k!\). The coefficient of \(v\) has only entries
\[
 [v]M_{b+1,b}=[v]M_{b,b+1}=3t^{b-1}/(b-1)!,\qquad b\ge1.
\]
Use double Cauchy–Binet with the monomial evaluation matrices of \(I\) and \(J\). After dividing by \(V\), their minors are ordinary Schur polynomials \(S_K(I)=\det(i_a^{k_b})/\Delta(I)\), with nonnegative ordinary monomial coefficients. At first order in \(v\) each middle minor is either zero or consists of precisely one off-diagonal entry between adjacent degrees, all remaining factors diagonal. The participating degree lists are identical except for replacing one degree \(b\) by \(b+1\) or the reverse. If \(b+1\) is already present the minor is zero; otherwise the replacement remains in the same sorted rank and its determinant sign is positive. Therefore the coefficient of \(v\) in each middle minor is coefficientwise nonnegative. Constant terms are diagonal minors and likewise nonnegative. The exponential row/column factors have nonnegative coefficients. For any fixed \(t\)-coefficient only finitely many degree lists are used. This proves the claim about (7) in the ordinary index variables.

For an explicit formula, put \(h=d-2\). The normalized cubic variation \(W_h=[t^h v]\det(e^{t(i+j)^2/2+v(i+j)^3})/V\) is the sum
\[
 S_3\sum_{\sum K\le h}\frac{(S_2/2)^{h-\sum K}}{(h-\sum K)!\prod_{k\in K}k!}S_K(I)S_K(J)
\]
and
\[
 3\sum_{\substack{\sum K-1\le h,\ b\in K,\ b\ge1\\ b+1\notin K}}
 \frac{(S_2/2)^{h-\sum K+1}}{(h-\sum K+1)!(b-1)!\prod_{k\in K\setminus\{b\}}k!}
 \bigl(S_{K^+}(I)S_K(J)+S_K(I)S_{K^+}(J)\bigr),
\tag{8}
\]
where \(K^+\) replaces \(b\) by \(b+1\). This formula displays all signs explicitly.

After division by \(V\), the degree of the difference \(Q_d(F)-Q_d(G)\) is at most \(D-1=2d-2c-1\), and its homogeneous part of that degree is \(\delta C^{d-2}W_{d-2}\), a nonnegative ordinary polynomial. Substitute the nonnegative affine shift/gap parametrization; the leading homogeneous part of the resulting gap polynomial is still nonnegative. In a polynomial of total degree at most \(D-1\), the Newton coefficient at \(|\alpha|=D-1\) is \(\prod_p\alpha_p!\) times the ordinary monomial coefficient of that degree, by triangularity of the binomial basis. All higher Newton coefficients of the difference are zero. The gamma quotient itself is Newton-positive by Theorem B. Therefore the mixed quotient has every coefficient with \(|\alpha|\ge D-1\) nonnegative, proving Theorem A. This is a joint statement in \(A,B\), not a fixed numerical shape or a finite gap scan.

At the next support level the log3 quartic terms and two cubic variations enter. A direct positivity claim for all such perturbations is not justified: quartic cross entries can jump over neighboring degrees, yielding negative determinant signs, and the gamma log3 leading difference need not be positive. Theorem A makes no claim for those lower support levels. The [third-support companion by Agent 41](third-newton-support-agent41.md) resolves the next level |alpha|=D−2 at every order and degree by a falling-factorial central-kernel expansion and exact label-support compensation; still lower levels remain open.

## 5. Pure-q all-degree theorem at order at most three

Define \(W_{u,v}(r)\) as the generating polynomial of simple bipartite graphs on two labeled parts of sizes \(u,v\) with no isolated vertices, weighted by \(r\) per edge. Put \(W_{0,0}=1\), \(W_{u,0}=W_{0,v}=0\) for positive indices. Choosing the nonisolated supports of any graph gives the exact bi-Newton factorization
\[
 q^{ij}=\sum_{u,v\ge0}\binom iu W_{u,v}(r)\binom jv,\quad q=1+r.
\tag{9}
\]
The rows of \(W\) form the output of the coverage-process matrix
\[
 P_{s,v}=\begin{cases}
 0&v<s,\\
 q^s-1&v=s,\\
 \binom vs q^s r^{v-s}&v>s.
 \end{cases}
\tag{10}
\]
Indeed when adding one nonisolated left vertex, choose the \(s\) previously covered right vertices from the \(v\) final labels; the new vertex must connect to all \(v-s\) uncovered vertices, may connect to any subset of the covered vertices, and must have at least one edge when \(v=s\). Hence \(W_{u+1,*}=W_{u,*}P\).

**Lemma.** The matrix \(P\) is coefficientwise TP3. Proof: strip the common factor \(r^{\sum J-\sum I}\) from any supported minor, leaving the upper-triangular matrix \(\binom ji q^i-\mathbf1_{i=j}\). If some aligned \(i_a>j_a\), every permutation product is zero. If an aligned \(i_a=j_a\), upper-triangular support splits the determinant as the product of a left minor, the nonnegative diagonal \(q^{i_a}-1\), and a right minor. Assume henceforth \(i_a<j_a\) for all aligned positions. The underlying matrix \(\binom ji q^i\) is TP by the Pascal path matrix and positive row scaling. Any diagonal subtraction can only occur at a position strictly below the minor's main diagonal. At size two a single such subtraction has positive cofactor contribution. At size three the possible positions are (2,1), (3,2), (3,1). The first two each contribute positively, and when both occur their simultaneous subtraction term is positive as well (the permutation is (3,1,2)). The last position cannot coexist with either of the first two and has negative cofactor contribution.

For the last case write rows \(a<b<c\), columns \(c<d<e\), and \(D_3=\det(\binom ji)_{i=a,b,c;\,j=c,d,e}\), \(D_2=\det(\binom ji)_{i=a,b;\,j=d,e}\). The stripped minor equals \(q^{a+b}(q^c D_3-D_2)\). It suffices to prove \(D_3\ge D_2\). Expand along column \(c\); equivalently
\[
 D_3-D_2=\binom dc\binom ec\bigl(f(d)-f(e)\bigr),\quad
 f(n)=\frac{\binom ca\binom nb-\binom cb\binom na}{\binom nc}.
\tag{11}
\]
The function \(f(n)\) is nonincreasing at integers \(n\ge c+1\). To see this, set \(R_i(n)=\binom ni/\binom nc\). Its forward difference is \(-(c-i)R_i(n)/(n+1-i)\). Thus \(f(n+1)\le f(n)\) is equivalent to
\[
 \frac{\binom{n+1}b}{\binom{n+1}a}
 \ge \frac{\binom cb}{\binom ca}\frac{c-a}{c-b}.
\]
The left ratio increases with \(n\). At \(n=c+1\), writing \(A_0=c-a>B_0=c-b\ge1\), the inequality is \(B_0(A_0+1)(A_0+2)\ge A_0(B_0+1)(B_0+2)\), whose difference is \((A_0-B_0)(A_0B_0-2)\ge0\). This proves (11), and \(q^cD_3-D_2=(q^c-1)D_3+D_3-D_2\) is coefficientwise nonnegative. The lemma follows.

Because \(P\) is upper triangular and column-finite, its output \(W\) is TP3: induction on the largest row index, using Cauchy–Binet for all positive row indices and expanding along the unit initial row when row 0 is present. All intermediate index sums are finite for fixed columns. This proves the central TP3 assertion of Theorem C.

On the pure-q face, \(F_{i+j}=q^{\binom i2+\binom j2}q^{ij}\). Apply double Cauchy–Binet in (9) and divide by \(V\). The resulting terms are
\[
 \Bigl(\prod_a q^{\binom{i_a}2+\binom{j_a}2}\Bigr)
 B_U(I) B_K(J)\det W[U,K].
\tag{12}
\]
For \(m\le3\), each middle determinant is coefficientwise nonnegative in \(r\). For each coefficient only finitely many degree lists contribute, since any graph with no isolated vertices on parts \(u,v>0\) has at least \(\max(u,v)\) edges. Each divided Pascal minor is Newton-positive by (1). The row/column factors \(q^{\binom n2}\) have Newton-positive coefficients in the index gaps: they count arbitrary simple graphs on \(n\) vertices, weighted by \(r\), and grouping by which labels in variable-size blocks occur as endpoints of edges proves the same support expansion as in Section 3. The cone is multiplicatively closed. Thus (12) proves Theorem C in every degree.

There is a sharp limitation to this particular proof: the order-four minor of (10) at rows (0,1,2,3) and columns (2,3,4,5) equals
\[
 r^8(-4-14r-12r^2+5r^3+12r^4+6r^5+r^6).
\]
It is genuinely negative in its first three coefficients. This refutes the natural all-order TP claim for the coverage production matrix, not for its output \(W\), nor for the original Hankel or normalized quotient. In particular a TP4-output proof, if true, needs a different argument.

## 6. Replay, prior art, and remaining obligation

The [exact standard-library checker](../sims/newton-structural-gap-agent23.py) independently verifies 676 rational gamma identities, 33,649 Pascal comparisons (11), 1,715 production minors through order three and the exact negative order-four minor, and 45 cubic first-variation identities (8) by signed permutations. The all-order statements are analytically proved, not inferred from these tests.

The [separate finite certificate](newton-gap-bands-agent23.md) now covers all mixed Newton coefficients through total degrees 16,13,14,18 at orders 3,4,5,6 respectively (including known overlapping low bands). The new result is different: Theorem A covers the two highest Newton-support levels of every total degree, no upper cutoff; Theorems B and C give full positivity in their respective comparison/specialized families. The factorial-Schur formula and Chu–Vandermonde identity are classical; the support argument and use of gamma comparison/cubic first variation in q-SGS are the new repository contributions. External priority and independent review remain pending. The unrestricted joint coefficientwise mixed q-SGS conjecture and support levels below D−2 at higher degrees remain open; the third-support companion covers D−2. No original-problem count increment.
