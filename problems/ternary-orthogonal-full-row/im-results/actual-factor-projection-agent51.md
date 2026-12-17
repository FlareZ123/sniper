# Actual-factor projection bound and the order-91 polarity exception

Agent 51, 2026-12-15. **Author-level partial results, not a resolution of the original odd-order question.** This strengthens the fixed-factor projection theorem and the prime-layer theorem in this dossier. No new original-problem count. The projective-plane rank corollary below has an explicit external classification dependency.

## 1. Actual-factor bound

Suppose \(n=mp\) is odd, \(m>1\), \(p\) an odd prime, and the square row-orthogonal ternary matrix has a full row. Switch columns to make it \(\mathbf 1\). Every other row is balanced, with positive even squared norm. Let \(C\) be exactly the set of even positive integers \(c<m\) for which a row of squared norm \(cp\) occurs. Write \(K=\operatorname{lcm}(C)\), \(L=\operatorname{lcm}(m,K)\), and \(g=L/K=m/\gcd(m,K)\). Assume \(p\nmid L\) and \(g>1\). The empty set \(C\) is impossible: the projector \(\mathbf1\mathbf1^T/n\) would not be \(p\)-integral although its complement is a sum of projectors with \(p\)-unit denominators (assuming \(p\nmid m\), as in our applications).

Let \(P\) project onto the full row and all other rows with weights divisible by \(p\). Its complement is \(p\)-integral, so \(P\) is \(p\)-integral. The identity
\[
 pM=(L/m)J+\sum_{c\in C}(L/c)R_c^TR_c,\qquad M=LP
\]
shows that \(pM\) is integral; hence \(M\) is integral since \(P\) is \(p\)-integral and \(p\nmid L\). Here \(R_c\) stacks all weight-\(cp\) rows. All nonfull coefficients \(L/c\) are multiples of \(g\). Since \(\gcd(L/m,g)=1\), \(M_{ij}\equiv r\pmod g\) where \(r=(L/m)p^{-1}\pmod g\) and \(1\le r<g\).

We have \(M\mathbf1=L\mathbf1\) and \(M^2=LM\). For any diagonal \(d=M_{jj}\), \(0<d<L\): equality to either endpoint would force every off-diagonal entry in that column zero, contrary to the nonzero residue. For an integer \(x=r+gk\),
\[
 x^2-(2r-g)x-r(g-r)=g^2k(k+1)\ge0.
\]
Sum this inequality over off-diagonal entries in one row, using off-diagonal sum \(L-d\) and squared sum \(Ld-d^2\). Thus every diagonal must satisfy
\[
 \boxed{(mp-1)r(g-r)\le (L-d)(d-2r+g),\quad d\equiv r\pmod g.}
\]
Equality forces all off-diagonal entries of the row to be \(r\) or \(r-g\). This differs from a fixed scale using all possible weights: the actual factor set can substantially decrease \(L\) or increase the modulus \(g\), including composite \(g\). Since \(r(g-r)\ge g-1\), the real quadratic maximum gives
\[
 mp\le 1+\frac{(L+g-2)^2}{4(g-1)}.
\]
For \(m\) an odd prime power, every actual factor set has \(g>1\), because no even positive \(c<m\) is divisible by \(m\). Thus for \(p\) coprime to all possible factors and \(m\), this supplies a uniform finite screen by enumerating the nonempty factor subsets. The same applies more generally to those subsets with \(g>1\).

## 2. Exact finite screens for 7p and 9p

For \(m=7\), \(p>7\), the surviving primes of this necessary test are \(11,13,17,19,23,37,47\). For every one except 13 the only surviving actual factor sets are \(\{4,6\}\) and \(\{2,4,6\}\). Thus both \(4p\) and \(6p\) must occur. At \(p=13\), two additional sets \(\{6\},\{2,6\}\) survive this elementary test; Section 3 strengthens this.

For \(m=9\), \(p\ne3\) odd prime, the scale is at most 72. All actual factor sets have \(g=3\) or 9. The displayed uniform upper bound gives \(p\le74\); primality and the exact residue screen give \(p\le71\). The surviving primes are \(5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71\). For each surviving prime \(p\ge23\), both \(6p\) and \(8p\) are mandatory; at 11, 13 and 19, \(6p\) is mandatory. These are necessary tests only; in particular this does not assert existence for any survivor. The pure prime-power case \(p=3\) is not part of this test. The complete finite search and the bound excluding the infinite tail are implemented in the accompanying exact Python script.

## 3. Order 91, conditional on absence of weight 52

Suppose \(m=7,p=13\), and weight 52 is absent. Section 2 forces \(C=\{6\}\) or \(\{2,6\}\), \(L=42,g=7,r=1\). The diagonal inequality has exactly two solutions, \(d=15,22\), each with equality. All off-diagonals of \(M\) are 1 or -6. Set \(T=(M-J)/7\), \(S=3I-T\). Then \(S\) is a symmetric binary matrix satisfying
\[
 S\mathbf1=10\mathbf1,\qquad S^2=9I+J.
\]
Indeed \(T\mathbf1=-7\mathbf1\), and substituting \(M=J+7T\) into \(M^2=42M\) gives \(T^2=6T+J\). The matrix \(S\) is therefore a symmetric point-line incidence matrix (a polarity) of a projective plane of order nine. Let \(A=\operatorname{tr}S\) be the number of absolute points. Diagonal 15 corresponds to an absolute point, 22 to a nonabsolute point. The rank of \(P\) is \((286-A)/6\), even because each selected row weight has 13-adic valuation one and the full Gram determinant is a square. Thus \(A\equiv10\pmod {12}\).

Write \(z=\operatorname{diag}S\) as a column. Distinct absolute points cannot be incident under the polarity: otherwise the rows indexed by these points intersect in at least those two points. Hence \((Sz)_i=1\) on the absolute set. Also \(\sum_i(Sz)_i=10A\), \(\sum_i(Sz)_i^2=9A+A^2\). Cauchy-Schwarz on the nonabsolute set yields \((9A)^2\le(91-A)(8A+A^2)\). The trace congruence implies \(A>0\). Dividing by \(A\) and simplifying gives \((A-1)^2\le729\), hence \(A\le28\). Therefore \(A=10\) or 22, and the selected rank is 46 or 44 respectively.

The selected nonfull rows have \(S\)-eigenvalue -3, and all other nonfull rows have eigenvalue +3. Let \(U,V\) be the stacks of weight-26 and weight-78 rows, with row counts \(u,v\). Subtracting the full-row projector gives exactly
\[
 3U^TU+V^TV=13(3I-S)+J.
\]
In particular \(V^TV\equiv J-S\pmod3\).

### Modular Gram rank lemma

For integer orthogonal rows \(R\) with all squared norms equal to \(\ell c\), where \(\ell\) is prime and \(\ell\nmid c\), let \(r\) be the number of rows and \(D=\ker_{\mathbf F_\ell}(R^T)\). Lifting two kernel vectors to integers and taking the dot product of their products with \(R\) shows \(\ell c\,(x^Ty)\equiv0\pmod{\ell^2}\). Thus \(D\) is totally isotropic. The column space of \(R\) is \(D^\perp\) for the ordinary nondegenerate dot product on \(\mathbf F_\ell^r\); the radical of its restricted form is exactly \(D\). Pulling back that form by \(R\) proves
\[
 \operatorname{rank}_{\mathbf F_\ell}(R^TR)=r-2\dim D.
\]
In particular the rank has the same parity as \(r\) and is no larger than \(r\). No full-matrix assumption is needed.

Apply this to \(V\) with \(\ell=3,c=26\). On the all-one line \(S\equiv1\pmod3\), \(J\equiv1\), while on its complementary sum-zero subspace \(J=0\). Hence \(\operatorname{rank}_3(J-S)=\operatorname{rank}_3(S)-1\). The complete order-nine plane classification (Lam, Kolesova, Thiel, *Discrete Mathematics* 92 (1991), 187–195, DOI [10.1016/0012-365X(91)90280-F](https://doi.org/10.1016/0012-365X(91)90280-F)) has four planes. Their elementary divisors, tabulated by G. Eric Moorhouse in [Projective Planes of Small Order](https://ericmoorhouse.org/pub/planes/), give 3-rank 37 for PG(2,9) and 41 for each of the other three. Row/column permutations do not affect rank. Thus \(v\) must be even, at least 36 (at least 40 in a non-Desarguesian plane). Since \(u+v=45\) or 43, \(u\) is odd and positive. In particular **the putative actual factor set \(\{6\}\) is impossible**.

For \(A=10\), the resulting pairs \((u,v)\) are \((9,36),(7,38),(5,40),(3,42),(1,44)\); for \(A=22\), they are \((7,36),(5,38),(3,40),(1,42)\). The lower rank bound 40 discards the first two pairs in each list for a non-Desarguesian plane. These are not sufficient conditions. The rank dependency is explicit; the Python code independently constructs PG(2,9) with an orthogonal and a unitary polarity and checks both ranks and absolute point counts. It does not reprove the full classification or the three nonclassical ranks.

## 4. General ternary eigenvector bounds for a square-order projective plane

Let \(q=a^2\) for an odd integer \(a\ge3\), \(N=q^2+q+1\), and \(S\) a symmetric binary incidence matrix of a projective plane of order \(q\). Let \(x\ne0\) be balanced ternary with \(Sx=\pm a x\). Let \(h\) be its common number of positive and negative entries. Each of the \(h\) positive-index rows must meet at least \(a\) members of the positive set (eigenvalue \(+a\)) or the negative set (eigenvalue \(-a\)). Distinct points occur together in exactly one row. Counting unordered pairs of points in the relevant sign class gives \(h\binom a2\le\binom h2\), so \(h\ge q-a+1\).

For the upper bound write \(Z=\{i:x_i=0\}\), \(s=|Z|\) odd, \(t_i=|Z\cap\text{row }i|\). Reducing the eigen-equation modulo two gives \(t_i\) even on \(Z\), odd elsewhere. Therefore \((q+1)s=\sum_i t_i\ge N-s\), which implies \(s\ge q\). If \(s=q\), put \(b_i=\lfloor t_i/2\rfloor\) and \(B=\sum b_i=(q-1)/2\). Counting pairs of zero points gives
\[
 q(q-1)/2=\sum_i\binom{t_i}{2}\le\sum_i(2b_i^2+b_i)\le2B^2+B=q(q-1)/2.
\]
Both inequalities are equalities, forcing all nonzero \(b_i\) into one row, with its \(t_i=2B+1=q\) odd. This row's index is outside \(Z\) and the row contains only one nonzero entry of \(x\), contrary to \(|(Sx)_i|=a\ge3\). Consequently \(s\ge q+2\). The universal bound is
\[
 2(q-a+1)\le \|x\|^2\le q^2-1.
\]
At order nine it is \(14\le\|x\|^2\le80\).

For a nonzero integral matrix \(M'=L'P'\) with \(P'\) an orthogonal projector into one balanced eigenspace of such an order-nine polarity, choose a nonzero column with diagonal \(d>0\). Its squared norm is \(L'd\), and its eigen-equation at that coordinate gives positive and negative masses each at least \(3d\), hence \(L'd\ge6d\). If \(L'=6\) then the column must be ternary (sum of squares equals sum of absolute values), with \(d=1\) and squared norm 6, contrary to the lower bound 14. Thus \(L'>6\).

At order 91 in the missing-52 branch, take an odd auxiliary prime \(q'\ge5\), \(q'\ne7,13\), occurring in some weight. All its divisible rows are in the balanced +3 eigenspace. Since the full matrix projector is \(q'\)-integral, its integral scale may be chosen as the lcm of the \(q'\)-free parts of those weights; the preceding bound requires this scale \(>6\). This excludes all \(q'\ge17\): all allowed even weights divisible by \(q'\) are \(2q'\) and possibly \(4q'\), with scale at most four. If \(q'=11\) occurs, both 44 and 66 must occur, since the only possibilities are 22,44,66 and omitting either 44 or 66 leaves scale at most six.

Furthermore the previously proved minimum prime-layer classification would, if there were exactly \(q'+1\) rows of that prime layer, furnish \(q'+1\) disjoint balanced ternary sign blocks of a common size \(c\), spanning the selected row space. Each block and their sum are balanced +3 eigenvectors. Thus \(c\ge14\), \((q'+1)c\le80\), impossible already at \(q'=5\). Combined with the exclusion of \(q'+2\) in the first layer, every such auxiliary prime present requires at least \(q'+3\) rows. In particular the 11-group needs at least 14.

## Status and replay

New unconditional actual-factor necessary bounds; new conditional structural reduction and support bounds, with the single stated order-nine classification/rank dependency. No claim that order 91, any surviving 7p or 9p order, or the original problem has been settled. See the prior [prime-layer classification](prime-layer-classification-agent51.md) for the minimum-group theorem. Independent review and external novelty comparison remain outstanding. Exact Python scan and both PG polarities plus six strict Lean scalar lemmas passed locally; full combinatorial arguments are not represented as fully formalized.
