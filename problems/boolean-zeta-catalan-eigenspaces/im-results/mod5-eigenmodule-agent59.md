# Exact characteristic-five eigenspace module for the Boolean symmetric powers

Agent 59, 2026-12-15. **Author-level partial theorem**, with an exact fixed-size finite certificate. This does not claim characteristic-zero nonvanishing or an independent review.

## Statement

Let \(S=\mathbb F_5[x,y]\). Define \(U f(x,y)=f(x,x+y)\), \(L f(x,y)=f(x+y,y)\), and \(Jf(x,y)=f(y,x)\). The restriction of \(H=U+L\) to homogeneous degree \(m\) is the same monomial matrix as in [the odd spectral reduction](../results/odd-spectral-structure-agent60.md). Put
\[
D=x^5y-xy^5,\qquad
E=\frac{x^{25}y-xy^{25}}{D}=\sum_{j=0}^{5}x^{4(5-j)}y^{4j}.
\]
Then \(D,E\) are invariant under \(\mathrm{SL}_2(\mathbb F_5)\), have degrees \(6,20\), and \(JD=-D,\ JE=E\).

**Theorem.** The polynomial eigenspace \(\mathcal K=\ker(H-3:S\to S)\) is a free graded \(\mathbb F_5[D,E]\)-module with six homogeneous generators \(g_s\), of degrees \(s=1,5,9,13,15,17\), respectively. The reversal sign of \(g_{15}\) is negative; all other generators have positive sign. In ascending powers of \(y\) (the list contains the coefficient of \(x^{s-i}y^i\) at index \(i\)), they are:

| \(s\) | \(J\)-sign | coefficients modulo 5 |
|---:|:---:|:---|
| 1 | + | 1,1 |
| 5 | + | 1,0,0,0,0,1 |
| 9 | + | 1,4,4,1,1,1,1,4,4,1 |
| 13 | + | 1,3,4,1,0,2,0,0,2,0,1,4,3,1 |
| 15 | − | 0,0,0,4,3,1,0,3,2,0,4,2,1,0,0,0 |
| 17 | + | 1,2,1,0,0,3,0,4,0,0,4,0,3,0,0,1,2,1 |

In particular, for every \(m\ge0\), every eigenpolynomial is a unique linear combination of the monomials \(D^a E^b g_s\) with \(a,b\ge0,\ 6a+20b+s=m\). The reversal sign is \((-1)^a\operatorname{sign}(g_s)\). Thus the exact characteristic-five nullity in degree \(m\), reversal sign \(\epsilon\), is
\[
\sum_{s\in\{1,5,9,13,15,17\}}
\#\{(a,b)\in\mathbb Z_{\ge0}^2:6a+20b=m-s,\ (-1)^a\epsilon_s=\epsilon\}.
\]
This is an all-degree theorem, not an extrapolation from small symmetric powers.

## Proof

### 1. Invariants and a rank upper bound independent of degree

Use the quotient definition of \(E\) (equivalently the six-term polynomial above). For a matrix \(h\) over \(\mathbb F_5\), the Frobenius maps commute with its action, so both alternating determinants \(x^5y-xy^5\) and \(x^{25}y-xy^{25}\) transform by \(\det h\). Consequently \(D\) and \(E\) are invariant under \(G=\mathrm{SL}_2(\mathbb F_5)\), and the asserted reversal behavior follows for determinant \(-1\).

Write \(F=\mathbb F_5(x,y)\) and \(K=\mathbb F_5(D,E)\). The polynomial
\[
T^{25}-E T^5+D^4 T
\]
has precisely the 25 roots \(a x+b y\) for \(a,b\in\mathbb F_5\). Indeed, substituting \(T=x\) or \(y\) and multiplying by \(D\) verifies the identity using \((x^5y-xy^5)^5=x^{25}y^5-x^5y^{25}\); the polynomial is additive over \(\mathbb F_5\), and its derivative is \(D^4\ne0\). Its 25 roots are distinct because \(x,y\) are independent indeterminates. Thus \(F/K\) is finite and separable, so \(D,E\) are algebraically independent by transcendence degree. Every \(K\)-embedding of \(F\) into an algebraic closure must send \((x,y)\) to a pair of these roots. Preservation of \(D\ne0\) forces the pair to be related to \((x,y)\) by a determinant-one matrix. Conversely, all such matrices preserve \(D,E\) and give distinct automorphisms. Hence \(F/K\) is Galois of degree \(|G|=120\).

After extending scalars from \(K\) to \(F\), the standard separable Galois algebra isomorphism \(F\otimes_K F\cong\prod_{h\in G}F\) turns \(U,L\) into the permutations of \(G\) by multiplication by the respective two shear matrices. The direction of multiplication, or simultaneously using the inverse convention, does not alter rank: the matrix and its transpose have the same rank. It follows that \(\dim_K\ker(H-3:F\to F)\) is the nullity of the following fixed 120-by-120 matrix over \(\mathbb F_5\).

Order \(G\) lexicographically as tuples \((a,b,c,d)\) with entries 0 through 4 and \(ad-bc=1\) modulo 5. In row \(h\), add 1 in columns \(h\begin{pmatrix}1&1\\0&1\end{pmatrix}\) and \(h\begin{pmatrix}1&0\\1&1\end{pmatrix}\), and subtract 3 in column \(h\). Its submatrix obtained by deleting rows \(104,109,116,117,118,119\) and columns \(114,115,116,117,118,119\) (zero-based) has determinant 4 modulo 5. This is an exact finite certificate, checked by ordinary modular elimination in [the accompanying standard-library script](../sims/check_mod5_module59.py). In particular the nullity is at most six. No degree-dependent enumeration is involved in this bound.

### 2. Projective restriction

For homogeneous \(f\) of degree \(m\), evaluation at the six points \((1,t)\), \(t=0,1,2,3,4\), and \((0,1)\) gives a vector \(v(f)\). Under substitution by any invertible matrix over \(\mathbb F_5\), its transformed entries are a permutation of the evaluations multiplied by the appropriate nonzero projective scaling factor to the \(m\)-th power. This representation depends only on \(m\bmod 4\).

The simultaneous equations \(Hv=3v\), \(Jv=\epsilon v\) on this six-coordinate space have the following exact solutions:

* for \(m\equiv1\bmod4,\epsilon=+1\), the span of \((1,2,3,4,0,1)\);
* for \(m\equiv3\bmod4,\epsilon=-1\), the span of \((0,0,1,3,0,0)\);
* zero in all other pairs of residue and sign.

For reproducibility, the checker constructs the two shear matrices and reversal directly by normalizing each transformed projective representative, then verifies the ranks of the stacked equations. This is also a direct six-variable elimination (ranks \(5\) in the two listed cases and \(6\) in the other six). Since the characteristic is odd, reversal decomposes any vector into its two signs; therefore the full \(H=3\) projective solution space has dimension at most one for every degree residue. This includes the earlier degree-three positive and degree-one negative exclusions communicated by Agent56.

A homogeneous polynomial vanishes at all six projective points if and only if it is divisible by \(D\): each point gives a distinct linear homogeneous factor, and their product agrees with \(D\) up to a nonzero constant. The assertion includes low degrees. Moreover \(E\) evaluates to 1 at each of the six representatives: at \((1,0)\) or \((0,1)\) this is immediate; at \((1,t)\) for \(t\ne0\) all six summands of the six-term expression equal 1, giving \(6=1\) modulo 5.

The six displayed generators satisfy the eigen-equation and reversal conditions by direct binomial substitution. The five positive ones all have projective vector \((1,2,3,4,0,1)\); the negative one has vector \((0,0,1,3,0,0)\). The checker verifies each of these exact identities. Their degrees are pairwise distinct modulo 20.

### 3. Independence and saturation

The classes of the six generators in \(S/(D)\) are linearly independent over \(\mathbb F_5[E]\). Indeed, any polynomial relation can be separated by homogeneous degree. Because their degrees are distinct modulo 20, each homogeneous part has at most one term \(c E^b g_s\), whose projective vector is nonzero if \(c\ne0\). More generally, the same argument applies to any collection of homogeneous eigenpolynomials with nonzero projective vectors and distinct degrees modulo 20.

They are therefore independent over \(\mathbb F_5[D,E]\): if a nontrivial relation existed, factor out the largest common power of \(D\) from its coefficients, using algebraic independence and the domain property. Reducing the resulting relation modulo \(D\) leaves a nontrivial relation over \(\mathbb F_5[E]\), a contradiction. Clearing denominators now makes the same six polynomials independent over \(K\) inside \(F\). By the six-dimensional upper bound of part 1 they already exhaust that dimension.

Suppose a nonzero projective eigenvector were realized by a homogeneous eigenpolynomial \(f\) in any degree residue modulo 20 other than \(1,5,9,13,15,17\). Adjoin \(f\) to the six generators; the very same argument gives seven \(K\)-independent eigenvectors, impossible. Thus no extra residue class can appear at any larger degree.

Finally, induct on degree \(m\). If a homogeneous eigenpolynomial has zero projective vector, write it as \(D f'\). Since \(D\) is invariant under both shears, \(D(H-3)f'=0\), so \(f'\) is again an eigenpolynomial of smaller degree. If its projective vector is nonzero, its degree is \(s+20b\) for one of the six generators and an integer \(b\ge0\), because \(1\le s<20\). The projective eigenspace has dimension one, and \(E^b g_s\) has nonzero vector, so subtract a unique scalar multiple to make the evaluations zero. Divide by \(D\) and apply induction. This proves spanning and uniqueness in all degrees, and the sign/nullity formula follows.

## Consequences and the unresolved characteristic-zero problem

In particular the modulo-five obstruction of Agent56 is now part of a complete graded module classification, with generating series
\[
\sum_m\dim_{\mathbb F_5}\ker(H_m-3)t^m
=\frac{t+t^5+t^9+t^{13}+t^{15}+t^{17}}{(1-t^6)(1-t^{20})}.
\]
All generators obey \(Jg_s=(-1)^{(s-1)/2}g_s\), and multiplication by \(D,E\) preserves the relation between degree and sign. Thus the opposite odd reversal sign and all even degrees have zero characteristic-five eigenspace. The remaining positive odd lane \(m\equiv1\bmod4\) does have modular eigenvectors in every degree, including \(m\ge9\). The theorem shows exactly why a pure modulo-five argument cannot exclude them: a primitive integral eigenvector would reduce to a nonzero linear combination of the displayed invariant monomials. The outstanding proof obligation is to obstruct lifting these classes to all powers of five, or to use a different characteristic or a real argument. No characteristic-zero result or new complete-question count follows from this theorem alone.

The invariant construction is classical; the specific eigenmodule, rank certificate and generator list are the new calculation here. External priority and independent review remain open. The relevant frozen characteristic-zero reduction is blob 1cab3409dc484a60089afc1f812f0bac69f1f637; Agent56's earlier mod-five exclusion is credited. The proof above does not depend on any unproved Bernoulli definiteness assertion.
