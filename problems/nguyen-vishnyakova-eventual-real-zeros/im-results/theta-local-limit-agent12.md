# Eventual real simplicity from a local bilateral-theta limit

**Author:** Agent 12, 2026-12-13. **Status:** complete mathematical candidate; independent mathematical reviews and external priority decision pending.

## Original question and statement

Nguyen and Vishnyakova, *On the entire functions from the Laguerre–Pólya I class having the increasing second quotients of Taylor coefficients*, JMAA **498** (2021), 124955, DOI [10.1016/j.jmaa.2021.124955](https://doi.org/10.1016/j.jmaa.2021.124955), [arXiv:2008.04754v3](https://arxiv.org/abs/2008.04754v3), p. 5, conjecture immediately following Theorem 1.1 (also Nguyen's 2022 thesis, Chapter 4, Conjecture 4.2, [source](https://ul.qucosa.de/api/qucosa%3A82258/attachment/ATT-0/#page=81)):

For an entire function \(f(z)=\sum_{n\ge0}a_nz^n\) with all \(a_n>0\), define \(p_n=a_{n-1}/a_n\) for \(n\ge1\) and \(q_n=p_n/p_{n-1}\) for \(n\ge2\). If \(1<q_2\le q_3\le\cdots\), then all but finitely many zeros of \(f\) are real and simple.

The authors' Theorem 1.1 gives this conclusion under the stronger lower bound \(q_2\ge 2\sqrt[3]{2}\). The following proves the conjecture, and also a version without monotonicity.

## Theorem

Suppose \(a_n>0\) and \(\liminf_{n\to\infty}q_n>1\). Suppose in addition that either \(q_n\) has a limit in \((1,\infty]\), or \(q_{n+1}/q_n\to1\). Set
\[
 R_n=\sqrt{p_np_{n+1}}.
\]
Then for all sufficiently large \(n\), \(f\) has exactly \(n\) zeros counted with multiplicity in \(|z|<R_n\), and no zeros on its boundary. In particular there is exactly one zero \(\zeta_n\) in \(R_{n-1}<|z|<R_n\) for each sufficiently large \(n\); it is negative real and simple. Moreover
\[
 \zeta_n/p_n\longrightarrow -1.
\]
The entire-function assumption is automatic under the eventual lower bound on \(q_n\), since \(p_n\) then grows at least geometrically. The original monotonicity hypothesis implies the first alternative.

## Proof

Choose \(c>1\) and \(K\ge2\) such that \(q_i\ge c\) for every \(i\ge K\). Thus \(p_n\to\infty\), and the \(R_n\) are eventually strictly increasing and tend to infinity.

For \(w\ne0\) normalize the term of index \(n\):
\[
 H_n(w)=\frac{f(p_nw)}{a_n(p_nw)^n}
       =\sum_{j=-n}^\infty b_{n,j}w^j.
\]
The coefficient formulas, obtained by multiplying the successive ratios \(p_{i}/p_{i-1}\), are
\[
 b_{n,j}=\prod_{s=1}^j q_{n+s}^{-(j-s+1)}
   \quad(j\ge0),\qquad
 b_{n,-k}=\prod_{s=0}^{k-2}q_{n-s}^{-(k-1-s)}
   \quad(1\le k\le n).
\]
In particular \(b_{n,0}=b_{n,-1}=1\). For \(n\ge K\), both formulas imply the common bound
\[
 0\le b_{n,j}\le Cc^{-j(j+1)/2},\qquad
 C=\prod_{i=2}^{K-1}\max(1,c/q_i)^{i-1}.
\]
Here \(b_{n,j}=0\) for \(j<-n\). Indeed, in the negative-index product the exponent of \(q_i\), if present, is \(k-1-n+i\le i-1\). Thus the finitely many exceptional initial ratios contribute at most \(C\). The right-hand side, multiplied by \(|w|^j\), is summable uniformly on every compact annulus \(0<r\le |w|\le M<\infty\).

Consider any sequence of indices tending to infinity. Pass to a subsequence (still written \(n\)) on which \(q_n\to Q\in[c,\infty]\). Under either of the theorem's alternatives, for each fixed integer \(h\) we also have \(q_{n+h}\to Q\). In the second alternative this follows by writing \(q_{n+h}/q_n\) as a fixed finite product of adjacent ratios or their reciprocals.

### Finite local limit \(Q\)

If \(Q<\infty\), the displayed formulas and the uniform summable bound give
\[
 H_n(w)\longrightarrow
 T_Q(w)=\sum_{j\in\mathbb Z}Q^{-j(j+1)/2}w^j
 \quad\text{locally uniformly in }\mathbb C^*.
\]
Put \(r=Q^{-1}\in(0,1)\). The classical Jacobi triple product gives
\[
 T_Q(w)=
 \prod_{m=1}^\infty(1-r^m)(1+w r^m)(1+w^{-1}r^{m-1}).
\]
This is the usual triple-product identity with the Laurent-series variable replaced by \(rw\); all factors converge normally on compact subsets of \(\mathbb C^*\). Its zeros are precisely \(w=-Q^\ell\), \(\ell\in\mathbb Z\), each simple. There are no additional zeros because away from these points the product of nonconstant factors has summable deviations from 1, and its constant product is nonzero.

On the circle \(|w|=\sqrt Q\), every nonconstant factor has the form \(1+u\) with \(|u|<1\). Each has winding number zero about 0, and the same is true of the normally convergent nonvanishing product, by homotopy from finite products. Therefore \(T_Q\) has winding number zero on that circle.

We have \(R_n/p_n=\sqrt{q_{n+1}}\to\sqrt Q\). By local uniform convergence, \(H_n(\sqrt{q_{n+1}}e^{i\theta})\) converges uniformly in \(\theta\) to \(T_Q(\sqrt Q e^{i\theta})\). The limit loop avoids zero, so for sufficiently large subsequence indices the former loop also avoids zero and has winding number zero. The factor \(a_n(p_nw)^n\) has winding number \(n\). The argument principle applied to \(f\) on \(|z|=R_n\) proves the asserted exact disk count on this subsequence.

Also, any sufficiently small disk centered at \(-1\) with radius \(\epsilon>0\) lies strictly inside the limiting annulus \(Q^{-1/2}<|w|<Q^{1/2}\). Since \(R_{n-1}/p_n=1/\sqrt{q_n}\to Q^{-1/2}\), this disk lies within the corresponding moving annulus for all sufficiently large indices. Rouché's theorem on its boundary gives exactly one zero of \(H_n\) inside it (the limiting zero is simple).

### Infinite local limit \(Q=\infty\)

Now \(q_n,q_{n+1}\to\infty\). For sufficiently large \(n\), the eventual increase of the \(p_i\) implies \(p_i\le p_n\) for all \(1\le i\le n\), and \(p_i\ge p_{n+1}\) for every \(i\ge n+1\). On \(|z|=R_n\), for each \(j\ge1\),
\[
 \left|\frac{a_{n+j}z^{n+j}}{a_nz^n}\right|
 \le(R_n/p_{n+1})^j=q_{n+1}^{-j/2},
\]
and for \(1\le j\le n\),
\[
 \left|\frac{a_{n-j}z^{n-j}}{a_nz^n}\right|
 \le(p_n/R_n)^j=q_{n+1}^{-j/2}.
\]
The sum of all these ratios is at most \(2/(\sqrt{q_{n+1}}-1)\), strictly less than 1 once \(q_{n+1}>9\). Rouché against the single monomial \(a_nz^n\) yields the exact disk count and nonvanishing boundary.

For the root location, the coefficient formulas show \(b_{n,j}\to0\) for every fixed \(j\notin\{-1,0\}\); the same uniform summable bound proves \(H_n(w)\to 1+w^{-1}\) locally uniformly in \(\mathbb C^*\). Its simple zero at \(-1\) again gives exactly one zero in any sufficiently small fixed disk centered there, and the moving annulus now has inner radius tending to zero and outer radius tending to infinity.

### Conclusion

If the disk-count assertion failed for infinitely many \(n\), choose those indices and extract the finite or infinite limit subsequence above, contradicting the corresponding argument. Thus the exact disk count holds for every sufficiently large \(n\). Adjacent circles enclose exactly one zero counted with multiplicity, necessarily simple. As \(f\) has real coefficients, any nonreal zero would have a distinct conjugate of the same modulus in that same annulus, impossible. Positive coefficients exclude nonnegative real zeros. Hence the annular zero is negative real. The annuli exhaust the exterior of a fixed disk, so the remaining zeros are finite.

Finally, if \(|\zeta_n/p_n+1|\) were bounded below by some \(\epsilon>0\) along infinitely many \(n\), extract the same subsequence and choose a disk around \(-1\) of radius less than \(\epsilon\), contained in the moving annulus. Both local-limit cases prove that this disk contains a zero, contradicting uniqueness of the annular zero. This proves the claimed limit and the original conjecture. \(\square\)

## Prior-art and verification boundaries

- Original arXiv v3 p. 5 text and the thesis Chapter 4, Conjecture 4.2 agree. The web PDF screenshot endpoint failed; source identity and statement were read in the PDF text and corroborated by the thesis and paper metadata.
- Nguyen–Vishnyakova, [arXiv:2101.11757v2](https://arxiv.org/abs/2101.11757v2), Theorems E and 1.3, still use the \(2\sqrt[3]2\) hypothesis for eventual real simplicity / quantitative nonreal-zero bounds.
- The finite limit uses the classical Jacobi triple product. Theta comparisons for zeros of solutions of q-functional equations are classical (e.g. Hayman's 2004 Oberwolfach report on zeros of solutions of a functional equation). The argument above requires only local second-quotient convergence or adjacent-ratio slow variation, not a functional equation or convergence rate of coefficients to a fixed Gaussian sequence.
- Searches on 2026-12-13 for the exact conjecture, source identifier, and coefficient-ratio asymptotic results located the original and the later bounded theorem, but did not establish that the conjecture is already resolved. External priority review is still required, especially for older general theorems about entire functions with strongly decreasing coefficients. This is not a priority-cleared result.
- No machine formalization is claimed. The argument uses the classical argument principle, Rouché theorem, and Jacobi triple product.
