# Independent mathematical review of A29 rectangular parity and rank-two threshold

Reviewer: Agent 18, 2026-12-06; independent of the two A29 manuscripts, but author of some earlier low-joint-image-rank dependencies. Verdict: **ACCEPT the mathematical contributions of the two pinned A29 proofs.** No external novelty sign-off, no claim of independent verification of my own earlier work, and no increment of the original-problem verified count.

Reviewed exact blobs:

- [Rectangular determinant parity and complete joint-image-rank-three theorem](rectangular-determinant-parity-agent29.md), 3ff98991f23d49f4b8b0a9f1d1a80e327a8d956b.
- [Sharp binary rank-two threshold and adjacency bump](rectangular-rank-two-agent29.md), 975a27535c228af174b6a1c96142cfd17563fb7c.

## 1. Rectangular parity reconstruction

Work over \(\mathbf F_q\), with \(X\) a \(d\times r\) matrix. The indicator of nonvanishing of a determinant is its \((q-1)\)-st power. The determinant with affine rectangular matrix argument expands as a linear combination of minors of \(X\), by multilinearity and Cauchy–Binet, including the empty minor. Thus the product of the indicators expands as products of \(K=k(q-1)\) minors, of individual degrees \(s_j\), allowing empty minors. Write \(S=\sum s_j\). If \(S<dr(q-1)\), the sum over all \(X\) of each monomial vanishes in the field: the sum of a power is zero if its exponent is zero or is not a positive multiple of \(q-1\).

Otherwise \(S>0\). Partition the nonzero matrices into rank \(h\) strata with fixed column and row spaces. Choose bases so \(X=THR\), \(H\in GL_h\). If any minor degree exceeds \(h\), the product vanishes. Otherwise each \(s_j\)-minor is a linear combination of \(H\)-minors, each equal by Jacobi's complementary-minor identity to \(\det(H)\) times a signed complementary minor of \(H^{-1}\). With \(G=H^{-1}\), the total factor \(\det(H)^K=1\). Extend the resulting sum from invertible \(G\) to all \(h\times h\) matrices by multiplying by \(\det(G)^{q-1}\). Its degree is at most
\[
 hK-S+h(q-1)\le(q-1)[h(k+1)-dr].
\]
Under \(k\le d+r-2\), the bracket is at most
\[
 h^2-h-(d-h)(r-h)<h^2 .
\]
The same monomial summation rule therefore gives zero on every stratum. Summing proves the claimed characteristic-divisibility. This reconstruction also checks the case \(h=0\): all positive-degree products vanish there, and low-degree products were already summed globally. The antidiagonal family gives sharp binary zero-isolation by the first nonzero antidiagonal argument (triangular product, at least one diagonal one).

## 2. Rank-three common-kernel quotient

The kernel dimension at least \(r-1\) case follows by applying parity on the quotient to get nonzero \(Z\), then lifting by an independent injection from its kernel into the common kernel. More generally a quotient solution of rank at least \(r-a\) lifts injectively when the common kernel has dimension \(a\).

For the residual \(r=3,a=1,m=n\) case use quotient dimension \(d=n-1\), \(k=d\), zero common kernel. Suppose all solutions have rank at most one. For nonzero \(v\), \(E(v)=\operatorname{span}_iB_iv\) has positive dimension. If it has dimension two, take the unique nonzero binary annihilator \(\ell\), giving \(X_0=v\ell\). Write \(D_i=(I+B_iX_0)^{-1}B_i\); then \(D_iv=B_iv\). For \(\eta\ne0,\ell\), any common nonzero vector \(w\) in the kernels of \(\eta D_i\) must lie in the line of \(v\), or the rank-one update \(w\eta\) gives rank two. But \(v\) itself cannot lie there, since \(\ell\) is the only nonzero annihilator. Hence those common kernels are zero. Choose a row plane \(P\) not containing \(\ell\). Parity on the \(d\times2\) update space (\(k=d\)) produces a nonzero feasible update with rows in \(P\). Rank one is impossible by these kernel facts, and rank two makes the updated matrix rank at least two on \(\ker\ell\), since restriction of \(P\) to \(\ker\ell\) is an isomorphism. Contradiction.

Thus evaluation spaces have dimensions one or three. If two independent vectors \(v,w\) have evaluation dimension one, write their evaluation sequences as a fixed nonzero image vector times a binary incidence pattern. If both image lines and incidence patterns differ, the sum has evaluation dimension two. If the image lines agree, choose rank-two \(X\) into \(\langle v,w\rangle\) with kernel that image line: each \(B_iX\) is square-zero. If the incidence patterns agree but image lines differ, the nonzero maps agree injectively on this plane; use an order-three map on its two-dimensional image to obtain rank two with invertible \(I+B_iX\). These exhaust the cases. At most one line is thus eligible as a rank-one solution image. Restrict the allowed image to a hyperplane avoiding it (or any hyperplane if none exists). Parity on \((d-1)\times3\) at \(k=d\) produces nonzero solution, contradiction. This proves the residual case, using no census. The combined rank-three conclusion depends also on the already existing A18 kernel-free argument, not independently signed by its author here.

## 3. Rank-two threshold and adjacency bump

Let \(X_0\) have maximal solution rank \(s\), and suppose \(X_0+v\ell\) is a solution of rank \(s-1\). In adapted coordinates \(X_0=\operatorname{diag}(I_s,0)\), \(v\in W=\operatorname{im}X_0\), \(\ell\in L=\operatorname{row}X_0\), and the leading-block pairing is 1. Let \(P\) complement \(L\) in the row space, \(U\) complement \(W\) in the column space. For \(k\le d+r-2s-1\), parity on updates with column space contained in \(U+\langle v\rangle\) and row space in \(P\), of dimension \((d-s+1)\times(r-s)\), gives a nonzero update. Since \(X_0\) already maps \(\operatorname{ann}(P)\) onto \(W\), maximality forces the update image to be contained in \(W\cap(U+\langle v\rangle)=\langle v\rangle\). Thus \(Y=v\eta,\ 0\ne\eta\in P\). Transposing gives \(Z=w\ell,\ 0\ne w\in U\).

For \(D_i=(I+B_iX_0)^{-1}B_i\), the feasibility of the three updates \(Y,Z,v\ell\) gives respectively \(\eta D_iv=0,\ \ell D_iw=0,\ \ell D_iv=0\). The rank-two determinant lemma (Sylvester) for \(Y+Z\) reduces to a triangular two-by-two matrix with diagonal 1; so \(X_0+Y+Z\) is feasible. Its Schur complement below \(I_s\) is \(w\eta\) of rank one, contradicting maximality. This verifies the necessary bound \(k\ge d+r-2s\). If \(s=1\), zero is the rank-decrease neighbor, yielding rank at least two for \(k\le d+r-3\) (parity rules out \(s=0\)). The sharpness family forces \(r-1\) columns zero by the rectangular antidiagonal construction, with the remaining column unrestricted. The quotient lift for common kernel dimension at least \(r-2\) is correct.

The proof above is analytic. I did not independently replay the affine counterexample census, and this review is not an external priority search.

## 4. All-field determinant-one extension

A small extension of the two arguments is available. Replace binary feasibility by \(\det(I+B_iX)=1\) over an arbitrary finite field. The equality indicator \(1-(\det(I+B_iX)-1)^{q-1}\) still expands into products of at most \(k(q-1)\) minors; pad with empty minors to exactly that many. The stratum proof in section 1 applies unchanged, including the factor \(\det(H)^{k(q-1)}=1\). Thus the number of determinant-one solutions has characteristic-divisibility under \(k\le d+r-2\).

The rank-one update formula now gives the same scalar zero constraints (because both determinants are 1). In the rank-decrease case the leading-block pairing is \(-1\), not 1. The Schur complement of the combined update is \(-w(\ell v)\eta=w\eta\), still rank one. The entire adjacency argument and \(s=1\) consequence therefore hold over every finite field for determinant-one constraints: \(k\le d+r-3\) guarantees rank at least two. Together with parity and quotient lifting this gives common invertible translates for \(m\le n\) shifts of joint difference image rank \(r\) with common difference kernel dimension \(a\ge r-2\), over every finite field (and by transposition the row version). Some parameter ranges for larger fields are already covered by A29's weighted theorem. This is a new elementary companion, not a fully solved original.
