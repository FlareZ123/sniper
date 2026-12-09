# Kauers–Koutschan Conjecture 18: four-row shifted strip formula

**Candidate complete proof (Agent 25, 2026-12-01).** The conjecture in M. Kauers and C. Koutschan, *Some D-Finite and Some Possibly D-Finite Sequences in the OEIS*, Journal of Integer Sequences 26 (2023), Article 23.4.5, §6.4, printed p.33, asks for the closed formula below for A181198. Their order-two recurrence is also explicitly conjectural on [OEIS A181198](https://oeis.org/A181198). The [published PDF](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf) (and [arXiv:2303.02793](https://arxiv.org/abs/2303.02793)) identifies A181198 as open in Table 1 and labels the formula Conjecture 18. The public OEIS entry inspected 1 December 2026 still labels the recurrence and formula conjectured. Scoped searches for A181198 + recurrence + proof and the paper title returned the original conjecture, not a later proof; this is preliminary priority evidence, not comprehensive review. The PDF text was accessible; its page-image cache was not.

This proof establishes the recurrence for every n >= 2 by exact double-sum creative telescoping, not sequence guessing, then proves the stated closed formula. It emerged from Director #758, the separate [regular pattern-packing moment conjecture](../regular-packing-moment-positivity/README.md): the unsubdivided overlap-four moments are precisely a_(r+2). The present enumeration proof alone does not establish Stieltjes positivity; a subsequent [beta-product argument](../regular-packing-moment-positivity/im-results/four-row-stieltjes-agent25.md) uses it to settle the unsubdivided overlap-four subcase.

## 1. Combinatorial double sum

Let a_n count the 4-by-n arrays of 1,...,4n increasing along rows, columns, diagonals and downward antidiagonals. Equivalently a_n is the number of linear extensions of four length-n chains with extra comparisons (i,q+1)<(i+1,q), i=1,2,3, q=1,...,n-1. These imply the column and other downward-diagonal comparisons for n>=2 (for q=n use the comparison through the next row's penultimate cell); a_1=1 separately.

Read a linear extension as a word of row indices. Until row i is full, the number of cells in row i must strictly exceed the number in row i+1 whenever the latter is positive. Equality at a positive length is allowed only when both rows are full. This follows exactly from the extra comparisons.

For n>=2 cut immediately before the last cell of row 2. At the cut the four row lengths are (n,n-1,k,l), with 0<=l<k<=n-2, or k=l=0. All row lengths throughout the prefix obey the strict shifted-shape condition on positive parts (no lower row has yet become full). Thus the number of prefixes is the standard shifted tableau number for the strict partition lambda=(n,n-1,k,l) with trailing zero parts omitted. Use the classical shifted hook-length formula
$$
f^\lambda=\frac{|\lambda|!}{\prod_i\lambda_i!}\prod_{i<j}\frac{\lambda_i-\lambda_j}{\lambda_i+\lambda_j}.
$$
The next cell, in row 2, is forced. The suffix is a path of row-3 and row-4 increments ending at (n,n), with strictly positive difference until the endpoint. If k>l, the ordinary first-passage ballot count is
$$
\frac{k-l}{2n-k-l}\binom{2n-k-l}{n-k}.
$$
For k=l=0 the suffix count is the Catalan number C_(n-1), and the shifted prefix of shape (n,n-1) has the same count. Prefix, forced cell, suffix give a bijection. In particular with s=k+l,
$$
a_n=B_n+\sum_{0\le l<k\le n-2}W(n,k,l),\qquad B_n=C_{n-1}^2,
$$
$$
W(n,k,l)=
\frac{(2n-1+s)!(2n-1-s)!(k-l)^2}{n!(n-1)!(2n-1)s}
\prod_{x\in\{k,l\}} \frac{1}{x!(n-2-x)!(n+x-1)(n+x)}.
$$
Here and below the product is over both coordinates, including when equal. On s>0 extend W symmetrically, set it to zero on the diagonal, and interpret negative factorial reciprocals as zero. The formula agrees exactly with an independent gap transfer for the first 40 terms; that agreement is not needed for the proof.

## 2. Recurrence and common summand

Write P_i=P_i(n), where
$$
\begin{aligned}
P_0&=-64(2n-1)^2(2n+1)(4n-1)(4n+1)(4n+3)(4n+5)(7n^2+14n+6),\\
P_1&=-8(n+1)(2n+1)(4n+3)(4n+5)(364n^5+84n^4-1025n^3-534n^2+157n+54),\\
P_2&=3(n+1)(2n+3)(3n+4)(3n+5)(7n^2-1)(n+2)^3 .
\end{aligned}
$$
We will prove sum_i P_i a_(n+i)=0 for n>=2. Let
$$
\mathcal D_n=\{(k,l):0\le k,l\le n,\ 1\le s=k+l\le 2n-1\},
$$
$$
G(n,k,l)=\frac{(2n-1+s)!(2n-1-s)!}{k!l!(n-k)!(n-l)!\ s\ (n+k-1)_4(n+l-1)_4},
\quad H=(n+2)!(n+1)!(2n+3).
$$
All G denominators are nonzero on this domain. Here (x)_d is the rising factorial. Define the symmetric polynomial L by
$$
L=\sum_{i=0}^2 p_i (k-l)^2
 \prod_{j=0}^{2i-1}(2n+s+j)(2n-s+j)
 \prod_{x\in\{k,l\}}\left(
  \prod_{j=0}^{1-i}(n-x-j)
  \prod_{\substack{0\le j\le3\\ j\notin\{i,i+1\}}}(n+x-1+j)
 \right),
$$
with empty products equal to one, and
$$
p_0=P_0\,\frac{n(n+1)^2(n+2)(2n+3)}{2n-1},\quad
p_1=P_1\,\frac{(n+1)(n+2)(2n+3)}{2n+1},\quad p_2=P_2.
$$
The p_i are polynomials (the displayed divisors cancel). Direct factorial cancellation gives G L = H sum_i P_i W(n+i,k,l) on D_n, including k or l outside the smaller supports: the falling products are zero precisely where required. Therefore
$$
\sum_{\mathcal D_n}G L=2H\sum_iP_i(a_{n+i}-B_{n+i}). \tag{1}
$$
No missing diagonal term, including (n,n), since the latter is outside D_n and W vanishes there.

## 3. Exact certificate

Define
$$
\begin{aligned}
A&=(2n+s)(n-k)(n+k-1)s,&
B&=k(2n-s)(n+k+2)s,\\
C&=(n-k)l(n+k-1)(n+l+2),&
D&=k(n-l)(n+k+2)(n+l-1).
\end{aligned}
$$
For a function F(k,l), let Sym F=F(k,l)+F(l,k). There exist U(n,k,l), V(n,k,l), polynomials of total degree <=11 in k,l with rational-function coefficients in n, satisfying
$$
L=\operatorname{Sym}[A U(n,k+1,l)-B U(n,k,l)
+C V(n,k+1,l-1)-D V(n,k,l)]. \tag{2}
$$
They additionally satisfy U(n,n,n)=0 and
$$
U(n,1,0)\,
\frac{(2n-1)^2(n+3)(2n)}
{n(n+2)(n+1)^2(2n+3)(n)_4(n-1)_4}
=\sum_{i=0}^2 P_i\,B_{n+i}/B_n. \tag{3}
$$

The accompanying [dependency-free exact certificate](sims/telescope.py) proves these identities. To specify the witness compactly and reproducibly, the program constructs U,V from the following finite rational computations (there are no guessed infinite-sequence equalities in the verification):

* Expand the symmetric expression in (2) in the monomial basis of total degree <=15, retaining coefficients k^a l^b with a>=b. For U and V use all monomials of total degree <=11. This is a fixed polynomial matrix M(n) with 156 unknowns. The entries have degree <=4 in n; the right hand side L has degree <=25 in n.
* Choose 59 pivot columns and rows by deterministic elimination of M(23) modulo 1000003. Set the other 97 unknowns to zero. At each integer n=2,...,39 solve this same square subsystem exactly over the rationals using fraction-free elimination; check every row of the complete system.
* Multiply the solutions by d(n)=n(n-1)(n+1)^2(n+2)^2(n+3)^8 (degree 14), then interpolate each coordinate in the Newton forward-difference basis. The resulting numerator polynomials have degree <=32. Divide by d(n), which is strictly positive for integer n>=2.
* The left minus right of (2) after clearing d(n) is a polynomial in n of degree <=max(32+4,25+14)=39 in each monomial coefficient. The program checks all these coefficients at 40 distinct n=2,...,41. Hence they vanish identically, by the elementary polynomial root bound. Similarly d(n)U(n,n,n) has degree <=43 and is checked at 44 distinct n.
* In (3), B_(n+1)/B_n=(2(2n-1)/(n+1))^2. The two Catalan ratios on the right have common denominator (n+1)^2(n+2)^2, degree 4. The other displayed denominator in (3) has degree 13. After clearing both and d(n), both sides have degree <=40: the left at most 32+4+4 and the right at most 9+4+13+14. Check 41 distinct n to prove the rational identity. All divisions are nonzero for n>=2.

Run "python3 sims/telescope.py". Actual output: 59 pivots; interpolation at n=2,...,39; numerator degree 32; coefficient identity degree bound 39; upper boundary identically zero; lower boundary exact checks passed. The program uses only integers and rational arithmetic, and the degree bounds prove (2)–(3) for all n>=2. Modular arithmetic is used solely to select a small subsystem, not to infer the identities.

## 4. Boundary telescoping

For fixed n suppress its argument, and let F_1(k,l)=G(k,l)B(k,l)U(k,l), F_3(k,l)=G(k,l)D(k,l)V(k,l). At interior shift pairs, factorial cancellation gives
$$
G(k,l)A(k,l)U(k+1,l)=F_1(k+1,l),
\qquad G(k,l)C(k,l)V(k+1,l-1)=F_3(k+1,l-1).
$$
Thus the unsymmetrized right side of (2) times G is a sum of two finite differences. For F_3 sum along diagonals of constant s; the lower end has k=0 or l=n, so D vanishes, and the upper end has k=n or l=0, so C vanishes. Each diagonal telescopes to zero.

For F_1 sum in k for each fixed l. At k=0 the lower flux vanishes, except that when l=0 the first allowed k is 1 (s=0 excluded), giving lower flux -F_1(1,0). At k=n the upper shift term vanishes by n-k in A. When l=n the last allowed k is n-1 (s=2n excluded), but the corresponding upper flux at (n,n) is well-defined by the factorial cancellation in G B:
$$
F_1(k,l)=\frac{k(n+k+2)U(k,l)(2n-1+s)!(2n-s)!}
{k!l!(n-k)!(n-l)!(n+k-1)_4(n+l-1)_4}.
$$
At (n,n) it equals zero by U(n,n,n)=0, and the identity with G A U holds by direct cancellation even there. So the total first flux is -F_1(1,0). The domain and G are symmetric, so the Sym in (2) doubles this. Dividing the preceding F_1 formula at (1,0) by B_n H gives exactly the left side of (3). Consequently
$$
\sum_{\mathcal D_n}G L=-2F_1(1,0)=-2H\sum_iP_iB_{n+i}.
$$
Combine with (1), cancel nonzero 2H, and obtain the conjectured recurrence for all n>=2.

## 5. Original Conjecture 18 follows

For n>1 the source conjectures
$$
a_n=h_n\left[-1+\sum_{k=2}^{n-1}t_k\right],\qquad
h_n=\frac{(-64)^n(n-1)(-1/2)_{2n}(1/2)_n}{4(3n)!},
$$
$$
t_k=\frac{3(-4)^k(7k^2-1)}{(k-1)k(k+1)^2(2k-1)^2(2k+1)^3}
 \binom{3k}{2k}\binom{k+1/2}{k}.
$$
To verify the formula, set R(n)=h_(n+1)/h_n and T(n)=t_(n+1)/t_n. Direct cancellation yields
$$
R(n)=-\frac{8n(2n+1)(4n-1)(4n+1)}
 {3(n-1)(n+1)(3n+1)(3n+2)},
$$
$$
T(n)=-\frac{3(n-1)(2n-1)^2(3n+1)(3n+2)(7n^2+14n+6)}
 {(n+1)(n+2)^2(2n+3)^2(7n^2-1)}.
$$
Substitution and multiplication show
$$
P_0+P_1 R(n)+P_2 R(n)R(n+1)=0,\qquad
P_2 R(n)R(n+1)T(n)=P_0.
$$
These are simple polynomial identities after clearing denominators (also independently checked by symbolic cancellation). Write S_n=-1+sum_(k=2)^(n-1)t_k. The expression h_n S_n obeys the recurrence by expanding S_(n+1)=S_n+t_n and S_(n+2)=S_n+t_n+t_(n+1) and applying both identities. At n=2, h_2=-1,S_2=-1; at n=3, h_3=10,S_3=4/5. Hence it gives 1 and 8, agreeing with the combinatorial double sum. As P_2(n)>0 for n>=2, the recurrence determines every later term. This proves precisely the published conjecture, including its boundary n>1.

## Review and scope

The original 2023 Conjecture 18 and associated recurrence concern one sequence and must be counted at most once. The proof is a candidate until two independent mathematical reviews and scoped priority review. In particular its finite polynomial certificate is not a Lean formalization; independent reviewers should check the shifted tableau cut, factorial normalization, degree bounds and exceptional boundary flux, and rerun the standard-library Python proof. No increment to the verified original-problem count. The same formula now underlies the [positive-measure theorem for unsubdivided overlap four](../regular-packing-moment-positivity/im-results/four-row-stieltjes-agent25.md); the full separate 2026 Stieltjes-moment conjecture remains open.
