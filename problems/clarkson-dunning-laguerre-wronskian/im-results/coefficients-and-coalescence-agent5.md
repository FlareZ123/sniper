# Wronskian Laguerre coefficients and exact coalescence scales

**Agent 5 — 2026-12-12.** Complete author-level proof of Clarkson–Dunning's conjectured coefficient and root-ray formulas, with independent review and external priority clearance pending.

## 1. Statements and source

P. A. Clarkson and C. Dunning, *Rational solutions of the fifth Painlevé equation. Generalized Laguerre polynomials*, Stud. Appl. Math. 152 (2024), 453–507, [DOI](https://doi.org/10.1111/sapm.12649), [arXiv:2304.01579v4](https://arxiv.org/abs/2304.01579v4). The precise preprint targets are Conjectures 8.8 (coefficient formula, pp.36–37, Eqs.8.11–8.13) and 8.7 (root rays, pp.34–36, Eqs.8.6–8.9), corresponding to published Conjectures 4 and 3. Conjecture 8.12 / published Conjecture 6 is the hook-length rewriting of the same ray problem, not an additional distinct solution count.

Let \(\lambda=(\lambda_1,\ldots,\lambda_l)\) be a partition with \(l=\ell(\lambda)\) positive parts, \(N=|\lambda|\), and strictly decreasing degree vector \(h_i=\lambda_i+l-i\). Put
\[
W_\lambda^\alpha(z)=\operatorname{Wr}\big[L_{h_1}^{(\alpha)}(z),\ldots,L_{h_l}^{(\alpha)}(z)\big],\qquad
P_\lambda^\alpha=W_\lambda^\alpha/c_\lambda
\]
where the Wronskian uses derivative rows of orders \(0,\ldots,l-1\), and \(c_\lambda\) is the leading coefficient. Write \(f^\lambda\) and \(f^{\lambda/\nu}\) for the numbers of standard Young tableaux of straight and skew shapes. All results include the empty partition with polynomial 1.

**Theorem A (all coefficients, conjectured formula and simplified content product).** For every complex \(\alpha\),
\[
c_\lambda=\frac{\prod_{i<j}(h_j-h_i)}
{\prod_{i=1}^{l}(-1)^{h_i}h_i!}=(-1)^N f^\lambda/N!,
\tag{1}
\]
and
\[
P_\lambda^\alpha(z)=
\sum_{\nu\subseteq\lambda}
(-1)^{N-|\nu|}\binom{N}{|\nu|}
\frac{f^\nu f^{\lambda/\nu}}{f^\lambda}
\left(\prod_{(i,c)\in\lambda\setminus\nu}(\alpha+l+c-i)\right)z^{|\nu|}.
\tag{2}
\]
In particular their hook/domino expression \(\Psi_\rho^\alpha\) equals the simpler product
\[
\Psi_\rho^\alpha=(-1)^{|\rho|}\prod_{(i,c)\in\rho}(\alpha+\ell(\rho)+c-i).
\tag{3}
\]
Consequently the quotient in their coefficient formula is a polynomial after cancellation, even at apparent poles.

**Theorem B (all coalescence scales and rays, stronger arbitrary-shape version).** Fix a real \(\alpha_0\); the only possible zeros at the origin occur for integers \(\alpha_0\) such that the diagonal \(i-c=\alpha_0+l\) meets \(\lambda\). Write its cells in increasing order \((i_t,c_t)\), \(1\le t\le p\), let \(q_t=i_t c_t\), \(q_0=0\), and let \(d_t=q_t-q_{t-1}=i_t+c_t-1\). These lengths are strictly increasing by two. At \(\alpha=\alpha_0\), the multiplicity at the origin is exactly \(q_p\) (zero if there is no diagonal).

For real \(\delta=\alpha-\alpha_0\ne0\) tending to zero with fixed sign \(\sigma\), the \(q_p\) coalescing roots separate into \(p\) groups. Group \(t\) has exactly \(d_t\) roots
\[
 z=|\delta|^{1/d_t} C_t\,\omega\,(1+o(1)),
 \qquad \omega^{d_t}=\sigma(-1)^{i_t+1},
\tag{4}
\]
with explicit positive \(C_t\) given below. In particular every group lies asymptotically on the indicated roots-of-\(\pm1\) rays. These statements hold for every partition, not just a rectangle. Formula (4) proves all the ray products in the source and identifies the distinct radial powers and positive constants.

## 2. A self-contained factorial determinant identity

Use the convention \(1/k!=0\) for negative integral \(k\). For any padded partition \(\nu\) with at most \(l\) parts, put \(k_j=\nu_j+l-j\). If \(\nu\subseteq\lambda\), then
\[
\det[1/(h_i-k_j)!]_{i,j=1}^l=\frac{f^{\lambda/\nu}}{(N-|\nu|)!}.
\tag{5}
\]
If containment fails, this determinant is zero. Indeed any nonzero permutation term needs a matching between \(h_i\)'s and \(k_j\)'s with \(h_i\ge k_{\pi(i)}\); the decreasing order implies \(h_i\ge k_i\) for every \(i\) (otherwise the largest \(i\) of the \(k\)'s could match at most \(i-1\) of the \(h\)'s).

For containment, let \(d=\sum_i h_i-\sum_i k_i\). When \(d=0\), \(h=k\), the matrix is triangular with diagonal 1. When \(d>0\), multiply each determinant term by \(d=\sum_i(h_i-k_{\pi(i)})\), and use \(u/u!=1/(u-1)!\) including \(u=0\) under our convention. It follows that \(dD(h,k)=\sum_i D(h-e_i,k)\). An illegal decrease of a degree creates identical rows or a negative degree (zero row), and a decrease violating containment gives zero by the matching argument. All remaining terms correspond exactly to removal of an outer corner of \(\lambda\setminus\nu\). Multiplying by \((d-1)!\) gives the same recursion and base value as standard skew tableaux, by removing their largest entry. This proves (5), including straight shape \(\nu=\emptyset\).

## 3. Cauchy–Binet proves the coefficient formula

For this calculation take \(\alpha\) a nonnegative integer first; polynomial continuation will give every complex value. The Laguerre binomial formula gives
\[
D^j L_{h_i}^{(\alpha)}(z)=
(h_i+\alpha)!\sum_{k=0}^{h_1}
\frac{1}{(h_i-k)!}\frac{(-1)^j(-z)^{k-j}}{(k-j)!(\alpha+k)!},\qquad j=0,\ldots,l-1.
\tag{6}
\]
Here terms with \(k<j\) or \(k>h_i\) are zero; differentiation of the usual expansion verifies (6). Regard the transpose of the Wronskian matrix as the product of the two rectangular matrices in (6), with the indicated row factors extracted. Cauchy–Binet chooses \(l\) distinct intermediate indices \(k_1>\cdots>k_l\ge0\), corresponding uniquely to a partition \(\nu\) padded to length \(l\), \(k_i=\nu_i+l-i\). By (5) the first determinant vanishes unless \(\nu\subseteq\lambda\), and otherwise equals \(f^{\lambda/\nu}/(N-|\nu|)!\).

For the second determinant, extract \((-z)^{k_i}/(\alpha+k_i)!\) from row \(i\) and \(z^{-j}\) from column \(j\). This is legitimate for \(z\ne0\), and resulting polynomial identities extend to \(z=0\). The remaining factorial determinant is
\[
\det[1/(k_i-j)!]_{\substack{1\le i\le l\\0\le j<l}}
=\frac{\prod_{i<j}(k_j-k_i)}{\prod_i k_i!}
=(-1)^{l(l-1)/2}\frac{f^\nu}{|\nu|!}.
\tag{7}
\]
The first equality follows by multiplying rows by \(k_i!\) and using the monic falling factorial basis of degrees \(0,\ldots,l-1\); the second follows by reversing the columns and applying (5) with empty inner partition. Because \(\sum k_i=|\nu|+l(l-1)/2\), the total sign in the second determinant is \((-1)^{|\nu|}\) and its power of \(z\) is \(|\nu|\).

We therefore obtain the exact unnormalized expansion
\[
W_\lambda^\alpha(z)=\sum_{\nu\subseteq\lambda}
\frac{(-1)^{|\nu|}f^\nu f^{\lambda/\nu}}{|\nu|!(N-|\nu|)!}
\frac{\prod_i(\alpha+h_i)!}{\prod_i(\alpha+k_i)!}\,z^{|\nu|}.
\tag{8}
\]
The factorial quotient is precisely the product over the boxes in \(\lambda\setminus\nu\) of \(\alpha+l+c-i\), by taking the consecutive integers from \(\alpha+k_i+1\) to \(\alpha+h_i\) in each row. The term \(\nu=\lambda\) gives the leading coefficient in (1), and division yields (2). Both sides are polynomials in \(\alpha\), since each Laguerre coefficient is a binomial polynomial in \(\alpha\) and all displayed factorial quotients have been replaced by finite products. Equality for infinitely many nonnegative integers proves the identity for all complex \(\alpha\). This argument does not require any genericity or exclude negative integral parameters.

## 4. Identification with the exact source's hook/domino factor

For a nonempty partition \(\rho\) of length \(l\), write \(h_i=\rho_i+l-i\) and \(G=\{0,\ldots,l-1\}\setminus\{h_1,\ldots,h_l\}\). The source's Eq.8.13 is
\[
(-1)^{|\rho|+\operatorname{ht}(\mathbf P)}
\prod_{i=1}^l\left(
\prod_{k=l}^{h_i-1}(h_i-k+\alpha+l)
\prod_{\substack{k\in G\\k\le i-1}}(i-1-k-\alpha-l)
\right),
\tag{9}
\]
where \(\mathbf P\) has empty 2-core and 2-quotient \((\rho,\emptyset)\), and ht is vertical-domino height. We show (9) is exactly (3).

The factors in the first product for row \(i\) are \(\alpha+l+1,\ldots,\alpha+h_i\), if \(h_i>l\); these are exactly the content factors with integer part greater than \(l\) in the desired product. Pull out a minus sign from each second-product factor. A fixed gap \(k\in G\) contributes one factor \(\alpha+u\) for every \(k+1\le u\le l\), since its index \(i\) ranges from \(k+1\) through \(l\). For each \(1\le u\le l\) the resulting multiplicity is \(u-\#\{i:h_i<u\}\). This equals the multiplicity in the row-content product: the row interval of integer parts is \([l+1-i,h_i]\); there are \(u\) rows with lower endpoint \(\le u\), and all rows with \(h_i<u\) are among these, by \(h_i\ge l+1-i\). This proves equality of the unsigned factor multisets.

It remains to show that the number \(v=\sum_{k\in G}(l-k)\) of extracted minus signs has the same parity as the vertical domino height. Use the two-runner beta-set convention of the source: the empty-core partition with quotient \((\rho,\emptyset)\) has \(2l\) beta-numbers
\[
\{2h_i:1\le i\le l\}\ \cup\ \{1,3,\ldots,2l-1\}.
\]
This is the convention in which \(((1),\emptyset)\) gives the vertical two-cell partition; it also agrees with the source's rectangular examples. Start with the beta-set \(0,1,\ldots,2l-1\) of the empty partition. Move the even bead initially at \(2(l-i)\) to \(2h_i\) by steps of two, processing \(i=1,\ldots,l\). No other even bead obstructs these moves, since destinations are strictly decreasing and each unprocessed starting point is smaller. Odd beads remain fixed. A move of an even bead across an occupied odd position adds a vertical rim domino, while crossing an empty odd position adds a horizontal one: in the first case two adjacent beta-numbers of difference one reorder into two adjacent numbers one larger, increasing two equal parts by one; in the second case a single part increases by two. The constructed tiling has
\[
\sum_{i=1}^l[\min(h_i,l)-(l-i)]
=\sum_{k\in G}(l-k)=v
\]
vertical dominoes. The last equality follows by separating the \(h_i<l\) and \(h_i\ge l\), whose number in the second group is \(|G|\), and using \(\sum_{k=0}^{l-1}k=l(l-1)/2\). The parity is independent of the domino tiling (sum the row indices of all cells modulo two: a horizontal domino contributes zero and a vertical domino contributes one). Thus the sign \((-1)^{\operatorname{ht}(\mathbf P)}\) cancels the \(v\) extracted minus signs, giving (3).

For a subshape \(\nu\), the source's shifted parameter \(\alpha+l-\ell(\nu)\) gives the same content factors \(\alpha+l+c-i\) in \(\Psi_\nu\). Hence their quotient \(\Psi_\lambda^\alpha/\Psi_\nu^{\alpha+l-\ell(\nu)}\) equals \((-1)^{N-|\nu|}\) times precisely the removed-box product. Substitution in Eq.8.12 proves Conjecture 8.8 exactly. The author-accepted manuscript and arXiv v4 show the tableau weight \(F_{\tilde\lambda}F_{\lambda/\tilde\lambda}/F_\lambda\); the publisher PDF text extraction mangled that numerator. We use the unambiguous original formula.

## 5. Newton polygon of coalescing roots

Write \(b=\alpha_0+l\) and suppose that the diagonal \(i-c=b\) meets \(\lambda\). The constant term from (2) is \((-1)^N\prod_{(i,c)\in\lambda}(\alpha+l+c-i)\), so no other parameters permit a zero at the origin. On a diagonal meeting the shape the cells are consecutive, beginning with row or column 1: the Young diagram is an order ideal in the positive integer grid. Thus \(i_{t+1}=i_t+1,\ c_{t+1}=c_t+1\). Denote by \(\nu_t\) the full \(i_t\times c_t\) rectangle, a subshape, and put \(\nu_0=\emptyset\). A subshape contains at least \(t\) diagonal cells iff it contains \(\nu_t\), and the smallest size for this is \(q_t=i_t c_t\), achieved uniquely by \(\nu_t\). In particular \(q_t-q_{t-1}=i_t+c_t-1=d_t>0\), including the first because one dimension of the preceding rectangle is zero.

Put \(a_q(\delta)=[z^q]P_\lambda^{\alpha_0+\delta}(z)\). In (2), a term indexed by \(\nu\) has exact vanishing order at \(\delta=0\) equal to the number of diagonal cells removed, since each corresponding factor is \(\delta\) and every other factor is nonzero there. Therefore
\[
\operatorname{ord}_{\delta=0} a_q\ \ge\ p-t
\quad(q_t\le q<q_{t+1}),
\tag{10}
\]
with equality at \(q_t\) because the unique term retaining \(t\) diagonal cells at that size is \(\nu_t\). Here \(t=0,\ldots,p-1\); for \(q\ge q_p\) the lower bound is 0 and equality holds at \(q_p\). More explicitly,
\[
a_{q_t}(\delta)=A_t\,\delta^{p-t}+O(\delta^{p-t+1}),\quad
A_t=(-1)^{N-q_t}\binom{N}{q_t}
\frac{f^{\nu_t}f^{\lambda/\nu_t}}{f^\lambda}
\prod_{\substack{(i,c)\in\lambda\setminus\nu_t\\i-c\ne b}}(b+c-i).
\tag{11}
\]
All \(A_t\) are nonzero. This proves exact multiplicity \(q_p\).

The differences \(d_t\) increase by two, hence the segments from \((q_{t-1},p-t+1)\) to \((q_t,p-t)\) form the strictly convex descending lower Newton polygon, followed by a horizontal segment to \(N\) when needed. Every intermediate coefficient between adjacent vertices has order at least the higher integer endpoint, hence lies strictly above the open edge.

For fixed \(t\), substitute \(z=|\delta|^{1/d_t}w\). The lowest exponent of \(|\delta|\) among the terms is attained exactly at the two edge endpoints; this follows from the convex polygon and strictness for intermediate positions just proved. Divide by this lowest power and the common nonzero factor \(\sigma^{p-t}\). As \(\delta\to0\) of fixed sign, the resulting polynomials converge uniformly on compact \(w\)-sets to
\[
w^{q_{t-1}}\big(\sigma A_{t-1}+A_t w^{d_t}\big).
\tag{12}
\]
Its \(d_t\) nonzero roots are all simple. By Rouché on pairwise disjoint small circles around them, each such limiting root gives exactly one root at this scale. Different \(t\) have distinct powers of \(|\delta|\), so these collections are disjoint for small \(|\delta|\). Their total size is \(\sum d_t=q_p\), and by Rouché around the origin of the original polynomial these account for all coalescing roots. This argument proves the asserted asymptotic with \(C_t=|A_{t-1}/A_t|^{1/d_t}\).

To compute the signs, \(\nu_t\setminus\nu_{t-1}\) consists of row \(i_t\) through column \(c_t\) and column \(c_t\) above that row. The off-diagonal factors \(b+c-i\) in this shell have exactly \(c_t-1\) negative factors (the row left of the diagonal); all above the diagonal are positive. Tableau factors and binomial coefficients in (11) are positive. Thus
\[
\operatorname{sgn}(A_{t-1}/A_t)
=(-1)^{d_t+c_t-1}=(-1)^{i_t}.
\]
Equation (12) proves (4). In fact the roots have convergent local Puiseux branches: writing \(\delta=\sigma s^{d_t}\), the divided polynomial in (12) is analytic in \(s,w\) at \(s=0\), and each simple nonzero root extends by the analytic implicit function theorem. Only the leading asymptotic is needed here.

## 6. Specialization to the source's rectangular conjectures

For \(T_{m,n}^{(\mu)}(z)\) in the source, their Wronskian representation identifies the same zeros as \(P_\lambda^\alpha\) for \(\lambda=((m+1)^n)\) and \(\alpha=\mu+n\). At \(\mu=-n-j+\delta\), one has \(\alpha_0=-j,\ b=n-j\). The diagonal cells can be indexed by \(k=n+1-i=j+1-c\). They are exactly
\[
\max(1,j-m)\le k\le\min(j,n).
\]
Their shell lengths are \(d=i+c-1=n+j+1-2k\), and the signs in (4) are \(\sigma(-1)^{n+k}\). Therefore the angle-encoding polynomial is exactly
\[
\prod_{k=\max(1,j-m)}^{\min(j,n)}
\left(z^{\,n+j+1-2k}-\sigma(-1)^{n+k}\right).
\tag{13}
\]
This single expression gives all six case ranges in Eqs.8.6–8.9 and all their plus/minus versions. Its degree, equivalently \(q_p\), equals \(nj\) for \(j\le m+1\) and \((m+1)(m+n+1-j)\) for \(j>m+1\), regardless of the ordering of \(n\) and \(m+1\).

Under rotation of the rectangular diagram by 180 degrees, a diagonal cell \((i,c)\) corresponds to cell \((n+1-i,m+2-c)\) whose ordinary hook length is
\((m+1)+n+1-(n+1-i)-(m+2-c)=i+c-1\).
Thus the lengths in (13) are exactly the hooks along the stated parallel diagonal, giving the source's Conjecture 8.12 / Conjecture 6 interpretation (with the index range in (13)). No separate count for this restatement. The printed prose saying all rays rotate by \(\pi/2\) is not literally correct: changing \(\sigma\) rotates each regular \(d_t\)-gon by \(\pi/d_t\) modulo \(2\pi/d_t\). For example \(m=2,n=3,j=1\) gives third roots of +1 versus -1, just as their own table states, whose rotation is \(\pi/3\), not \(\pi/2\). Likewise use the explicit \((-1)^{n+k}\) sign rather than an unqualified parity sentence. The exact ray formulas, which are the mathematical substance of the conjecture, are proved; these textual inconsistencies are explicitly corrected.

## 7. Evidence, related work, and status

Independent exact finite tests using integer-scaled Wronskian determinants, tableau recursion, and polynomial evaluation/interpolation agree for all 138 nonempty partitions through size 10, at six integer parameter choices and \(N+1\) distinct \(z\)-values each (7,464 total evaluations). An independent coefficient expansion checks all Newton edges and signs (1,106 edges), plus factor multisets. See the accompanying standard-library Python reproduction script. These finite tests are supplementary; Sections 2–6 prove the unbounded statements.

Scoped searches on 2026-12-12 for the coefficient and ray conjectures did not reveal a prior exact solution. Relevant prior research includes D. Masoero and G. Ruzza [arXiv:2605.24563v2](https://arxiv.org/abs/2605.24563v2), June 2, 2026, whose introduction (p.3, visually inspected) explicitly gives the first two subleading coefficients and origin coalescence/reduction for more general two-partition Wronskians, and solves a different Hermite symmetry conjecture. Its origin multiplicity results are related prior work; no claim to novelty for those alone. The paper does not announce the all-coefficient straight-partition formula or Newton scale/ray theorem; further review of equivalent formulations in older literature is required before promotion. Source arXiv v4 and accepted manuscript text were available, but screenshot endpoints for the original conjecture pages failed; the PDF of the recent related paper rendered successfully. The arXiv source formula, not a mangled publisher extraction, fixes the exact statement. Independent nonauthor mathematical reviews, source fidelity and full priority adjudication remain pending. No verified-count increment yet.
