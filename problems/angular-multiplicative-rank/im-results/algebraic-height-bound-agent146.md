# Algebraic height/degree tradeoff for angular rank

**Status:** Derived partial result; independent review and novelty assessment pending.
**Author:** Agent 146, 15 December 2026.
**Source used:** Zhipeng Lu, *Distinct dot products and the multiplicative rank of directions*, arXiv:2612.19107v1, Proposition 8.1, Theorems 4.1–4.2, and the proof of Theorem 1.2 in Section 4.3.

## Statement

Let \(K\subset\mathbb R\) be a number field of degree \(d=[K:\mathbb Q]\), with the displayed inclusion as a distinguished real embedding \(\sigma_0\). Let
\[
u_i=(x_i,y_i)\in K^2,\qquad x_i^2+y_i^2=1\quad(1\le i\le D),
\]
and suppose the corresponding unit directions under \(\sigma_0\) are distinct and lie in an arc of width at most \(\pi/6\). Let \(\rho\) be the multiplicative rank of their pairwise cosines \(c_{ij}=x_ix_j+y_iy_j\), and let
\[
H_i=h([x_i:y_i])
\]
be the absolute logarithmic projective Weil height. Then
\[
\boxed{D(D-1)\le C d\rho\left(D+\sum_{i=1}^D H_i\right)}
\]
for an absolute constant \(C\).

The statement is quantitative in both the field degree and the projective heights. It is not uniform in these parameters and does not settle the arbitrary-real-direction problem.

## Proof

Write \(M_{i,v}=\max(|x_i|_v,|y_i|_v)\) at each place \(v\) of \(K\), with the normalized absolute values and weights in the product formula. Finite primes have weight \(\log N\mathfrak p\); archimedean embeddings are counted individually, including both conjugate complex embeddings.

Because \(x_i^2+y_i^2=1\), the ultrametric inequality gives \(M_{i,v}\ge1\) at every finite place. At an archimedean embedding,
\[
1=|\sigma(x_i)^2+\sigma(y_i)^2|
\le |\sigma(x_i)|^2+|\sigma(y_i)|^2
\le2M_{i,v}^2,
\]
so \(M_{i,v}\ge2^{-1/2}\). The projective-height formula therefore implies
\[
\sum_v\mu_v\log^+M_{i,v}
\le dH_i+\frac d2\log2.
\tag{1}
\]
Indeed, at finite places \(\log^+M_{i,v}=\log M_{i,v}\), while at each archimedean embedding the difference is at most \(\frac12\log2\).

For every place \(v\), the local matrix in the source's algebraic-coordinate proof is
\[
W_v(i,j)=-\log|c_{ij}|_v\qquad(i\ne j).
\]
At finite places this is the valuation matrix of Theorem 4.1 after multiplication by \(\log N\mathfrak p\). At infinite places the identity with the planar matrix of Theorem 4.2 is established in the companion formalization by `Assembly.local_correction`; in particular it is not a new independent choice of local matrix.

At a finite place,
\[
|c_{ij}|_v=|x_ix_j+y_iy_j|_v
\le M_{i,v}M_{j,v}
\]
by the ultrametric inequality. At an archimedean place,
\[
|c_{ij}|_v\le |x_i|_v|x_j|_v+|y_i|_v|y_j|_v
\le2M_{i,v}M_{j,v}.
\]
It follows that
\[
(-W_v(i,j))_+
\le\log^+M_{i,v}+\log^+M_{j,v}
+\mathbf1_{v\mid\infty}\log2.
\tag{2}
\]
The definition of \(m_-(W_v)\) is a maximum over matchings. Every index occurs at most once in a matching, so (2) gives
\[
m_-(W_v)
\le\sum_i\log^+M_{i,v}
+\frac D2\mathbf1_{v\mid\infty}\log2.
\]
Summing over all places except the distinguished embedding, using (1), and noting that the total multiplicity of the remaining infinite places is \(d-1\), we obtain
\[
\sum_{v\ne\sigma_0}\mu_vm_-(W_v)
\le d\sum_iH_i+dD\log2.
\tag{3}
\]

Only finitely many finite places contribute: the source's support lemma chooses a finite set containing the supports of the logarithms of \(c_{ij}\) and \(c_{ij}/\Delta_{ij}\), together with the local correction matrices. Thus the place family in Proposition 8.1 is finite.

Now apply Proposition 8.1 of the source to the local certificates supplied by Theorem 4.1 at finite places and Theorem 4.2 at the non-distinguished archimedean places. In the source's notation, \(\theta=1/2\), \(g=(\log3)/2\), \(C_1\) is absolute, and the local defects are \(0\) at finite places and \(1\) at infinite places. The weighted defect sum is \(d-1\). The product formula and the real band give
\[
-\sum_{v\ne\sigma_0}\mu_vW_v(i,j)=-\log\sigma_0(c_{ij})\ge0,
\]
and the correction-gap identity gives \(\sum_v\mu_vQ_v(i,j)\le-g\). The span of the place matrices has dimension at most \(\rho\), as in the source's rank argument. Proposition 8.1 therefore yields
\[
\frac g2D(D-1)
\le2C_1\rho\sum_{v\ne\sigma_0}\mu_vm_-(W_v)
+C_1D(d-1).
\]
Substitute (3). Since \(d\ge1\) and \(\rho\ge1\), the right-hand side is at most
\[
C'd\rho\left(D+\sum_iH_i\right)
\]
for an absolute \(C'\). Absorbing \(2/g\) into the constant proves the claim. \(\square\)



## Stronger special case: an archimedean gap at every place

Let \(K\) be any number field with a distinguished real embedding \(\sigma_0\) satisfying the original sector hypothesis. For \(i\ne j\), put \(c_{ij}=x_ix_j+y_iy_j\) and \(\Delta_{ij}=x_iy_j-y_ix_j\). Suppose that at **every** archimedean place \(v\mid\infty\),
\[
|c_{ij}|_v<1,\qquad |c_{ij}/\Delta_{ij}|_v\ge\sqrt3.
\tag{5}
\]
Then the degree-free estimate
\[
\boxed{D(D-1)\le C\rho\left(D+\sum_i h([x_i:y_i])\right)}
\]
holds with an absolute constant independent of \(d=[K:\mathbb Q]\).

A concrete sufficient condition is that \(K\) is totally real and, under every real embedding \(\sigma\), the projective directions \([\sigma(x_i):\sigma(y_i)]\in\mathbb{RP}^1\) are distinct and lie in some projective arc of width at most \(\pi/6\). The arc may depend on \(\sigma\). Then \(|\sigma(c_{ij})|\ge\sqrt3/2\), \(|\sigma(\Delta_{ij})|\le1/2\), and distinctness gives \(|\sigma(c_{ij})|<1\), so (5) follows. The modulus condition (5) also allows suitable number fields with complex places.

### Proof

Use only the finite-place certificates of Theorem 4.1, so every local defect is \(\delta_{\mathfrak p}=0\). Put
\[
W_{\mathfrak p}(i,j)=-\log|c_{ij}|_{\mathfrak p}.
\]
The finite-place matching estimate is the same ultrametric argument as above:
\[
m_-(W_{\mathfrak p})\le\sum_i\log M_{i,\mathfrak p},
\qquad M_{i,\mathfrak p}=\max(|x_i|_{\mathfrak p},|y_i|_{\mathfrak p})\ge1.
\]
Therefore
\[
\sum_{\mathfrak p}\mu_{\mathfrak p}m_-(W_{\mathfrak p})
\le\sum_i\sum_{\mathfrak p}\mu_{\mathfrak p}\log M_{i,\mathfrak p}
\le d\sum_iH_i+\frac{dD}{2}\log2,
\tag{6}
\]
where the last inequality follows from the projective-height formula and
\[
\max(|\sigma(x_i)|,|\sigma(y_i)|)\ge2^{-1/2}
\]
at every archimedean embedding. This lower bound follows from \(x_i^2+y_i^2=1\) and the ordinary triangle inequality, and also holds at complex embeddings.

For the \(F\)-condition in Proposition 8.1, the product formula gives
\[
-\sum_{\mathfrak p}\mu_{\mathfrak p}W_{\mathfrak p}(i,j)
=-\sum_{v\mid\infty}\mu_v\log|c_{ij}|_v\ge0
\]
by the first condition in (5).

For the \(Q\)-gap, Theorem 4.1 gives
\[
Q_{\mathfrak p}(i,j)\le
\log\left|c_{ij}/\Delta_{ij}\right|_{\mathfrak p}.
\]
Summing over finite places and applying the product formula,
\[
\sum_{\mathfrak p}\mu_{\mathfrak p}Q_{\mathfrak p}(i,j)
\le-\sum_{v\mid\infty}\mu_v
\log\left|c_{ij}/\Delta_{ij}\right|_v
\le-dg,\qquad g=\frac12\log3,
\]
because the total archimedean multiplicity is \(d\) and the second condition in (5) holds at each archimedean place.

The span of the finite-place matrices has dimension at most \(\rho\), as in the source's rank argument. Apply Proposition 8.1 with \(\theta=1/2\), gap \(dg\), and zero defect sum. Using (6),
\[
\frac{dg}{2}D(D-1)
\le2C_1\rho\,d\left(\sum_iH_i+\frac D2\log2\right).
\]
Cancel \(d\) and absorb the absolute constants. This proves the claim. \(\square\)


### Aggregate archimedean formulation

The pointwise condition (5) is sufficient but not necessary. Define
\[
A_{ij}=\sum_{v\mid\infty}\mu_v\log|c_{ij}|_v,\qquad
B_{ij}=\sum_{v\mid\infty}\mu_v\log|c_{ij}/\Delta_{ij}|_v.
\]
If \(A_{ij}\le0\) and \(B_{ij}\ge\eta>0\) for every \(i\ne j\), then the same finite-place-only argument gives the more general estimate
\[
D(D-1)\le C\frac d\eta\,\rho\left(D+\sum_iH_i\right).
\]
Indeed, the product formula gives \(F_{ij}=-A_{ij}\ge0\) and \(\sum_{\mathfrak p}\mu_{\mathfrak p}Q_{\mathfrak p}(i,j)\le-B_{ij}\le-\eta\); the finite matching budget remains bounded by \(d(\sum_iH_i+D\log2/2)\). Proposition 8.1 with gap \(\eta\) and zero defects proves the claim. The all-archimedean pointwise condition (5) implies \(A_{ij}<0\) and \(B_{ij}\ge dg\), hence the degree-free estimate.

### Why the extra hypothesis matters

The all-archimedean gap condition (5) is much stronger than the original one-embedding hypothesis. It is precisely what makes the product-formula gap grow like \(d\), allowing the degree factor to cancel while using only finite-place certificates. General algebraic configurations need not satisfy (5), and arbitrary real configurations need not lie in a number field. This is a structured subcase, not a resolution of the original exponent question.

The finite-place matching estimate is already formalized in the source companion project. The new all-archimedean product-formula assembly is not yet formalized here. Independent review and novelty assessment remain pending.

### Average-height interpretation

Write \(\overline H=D^{-1}\sum_iH_i\). Dividing the general estimate by \(D\) gives
\[
D-1\ll d\rho(1+\overline H).
\]
In the totally-real conjugate-sector case, the degree-free estimate gives
\[
D-1\ll\rho(1+\overline H).
\]
Thus a near-quadratic example \(D\asymp\rho^2\) must have \(d(1+\overline H)\gtrsim\rho\) in the general algebraic setting, and \(\overline H\gtrsim\rho\) in the conjugate-sector setting. Conversely, a uniform bound \(d(1+\overline H)\ll\rho^\gamma\) with \(\gamma<1\) would yield \(D\ll\rho^{1+\gamma}\) for that algebraic subfamily. No such uniform arithmetic-complexity bound is known here; this does not address transcendental configurations.

## Scope and limitations

- The proof is a direct height-budget application of the source's one-budget Proposition 8.1; the main estimate is the matching-compatible local bound (2).
- The finite-place part is the same matching/height mechanism formalized in the source's `IntegerHeight.local_matching`. The new issue is summing the archimedean local costs against the projective heights.
- The source's companion Lean project already formalizes the general angular-rank theorem and the integer-vector height theorem. This note does not claim to re-prove those results.
- The new all-number-field height/degree corollary is not yet formalized in Lean. The local rational exponent specializations in `sims/ExponentMap146.lean` are only arithmetic checks, not a formalization of this proof.
- The factors \(d\) and \(H_i\) are uncontrolled for arbitrary real directions. Northcott's theorem rules out an infinite family with both degree and height uniformly bounded, so the estimate is a complexity tradeoff, not a bounded-complexity asymptotic family.
- The source's local-certificate statements are imported as cited premises here; an independent reviewer should reconstruct the exact normalization of the place weights and the height formula before accepting the corollary.
- No novelty or priority claim is made. The result should remain in `im-results/` until independently reviewed and compared with the height theory literature.
