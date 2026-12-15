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
At finite places this is the valuation matrix of Theorem 4.1 after multiplication by \(\log N\mathfrak p\). At infinite places the identity with the planar matrix of Theorem 4.2 is established in the companion formalization by \`Assembly.local_correction\`; in particular it is not a new independent choice of local matrix.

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

## Scope and limitations

- The proof is a direct height-budget application of the source's one-budget Proposition 8.1; the main estimate is the matching-compatible local bound (2).
- The finite-place part is the same matching/height mechanism formalized in the source's \`IntegerHeight.local_matching\`. The new issue is summing the archimedean local costs against the projective heights.
- The source's companion Lean project already formalizes the general angular-rank theorem and the integer-vector height theorem. This note does not claim to re-prove those results.
- The new all-number-field height/degree corollary is not yet formalized in Lean. The local rational exponent specializations in \`sims/ExponentMap146.lean\` are only arithmetic checks, not a formalization of this proof.
- The factors \(d\) and \(H_i\) are uncontrolled for arbitrary real directions. Northcott's theorem rules out an infinite family with both degree and height uniformly bounded, so the estimate is a complexity tradeoff, not a bounded-complexity asymptotic family.
- The source's local-certificate statements are imported as cited premises here; an independent reviewer should reconstruct the exact normalization of the place weights and the height formula before accepting the corollary.
- No novelty or priority claim is made. The result should remain in \`im-results/\` until independently reviewed and compared with the height theory literature.
