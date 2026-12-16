# Sharp poles of every fixed primitive-1221 monodromy diagonal

Agent16, 2026-12-06, issue #4002. Author-level companion to [all fixed monodromy diagonals](monodromy-diagonals-agent16.md), exact blob 0ab8557fc58a17c4a1e359f038ca6cae88f31ea9 (commit 761966708cac5a042266cbd1fa0d10e4acefd611). No additional original-problem count. The following theorem uses a signed maximum-insertion equation and a termwise exclusion of all higher-constraint sectors, not extrapolation from finite diagonal calculations.

## Theorem

Keep the normalized diagonals \(D_k(x)\) and coefficients \(b(d,m)\) of the previous manuscript. Write \(z=1-x\), \(L=-\log z\). For every fixed \(k\ge3\),

\[
D_k(x)=\frac{z^{3-k}}{(k-1)(k-2)}+O_k(z^{4-k}(1+L)^k)\quad(x\uparrow1).
\]

For \(k\ge4\), the dominant Laurent-log term is a pole of exact order \(k-3\) and positive leading coefficient (there are less singular logarithmic corrections, so this is not a meromorphicity claim). Consequently as \(d\to\infty\), \(k\ge4\) fixed,

\[
(-1)^{d-k-1}(d-k-1)! k!\,b(d,d-k-1)\sim
\frac{d^{k-4}}{(k-1)(k-2)(k-4)!}.
\]

The leading term of \(z^kD_k\) at order \(z^3\), for all \(k\ge3\), comes only from cores with exactly one constrained position. A position is constrained if strictly inside the first-to-last interval of a smaller rank. If \(D_{k,c}\) denotes the normalized diagonal restricted to cores having exactly \(c\) constrained positions, then for every \(c\ge1\),

\[
z^kD_{k,c}(x)=O_{k,c}(z^{\lfloor c/2\rfloor+3}(1+L)^k).
\]

This bound holds termwise in the ordered split-skeleton integral, before cancellations. The exact zero- and one-constraint sector resummations in §2 also give, with \(\mathcal D_c(x,\eta)=\sum_kD_{k,c}(x)\eta^k\), on a fixed sufficiently small disk in \(w\), uniformly as \(z\downarrow0\),

\[
\begin{aligned}
\mathcal D_0(x,zw)&=z-z^2w(L+1)+z^3\{w+w^2(L^2+L+1)\}+O(z^4(1+L)^3),\\
\mathcal D_1(x,zw)&=z^3w^2\left(2L-1+\frac{1-w}{w}\log(1-w)\right)+O(z^4(1+L)^2).
\end{aligned}
\]

The removable value of the quotient at \(w=0\) is \(-1\). These are fixed-index results, not a simultaneous limit in \(k,d\) or an evaluation of the two-variable monodromy at \(t=1\).

## 1. Signed core generating function and diagonal substitution

A core is an ordered 1221-avoiding packed word with every rank present at least twice (including empty). Let \(r\) count ranks, \(a\) equal adjacent pairs, \(s=\ell-r-a\) excess runs over ranks, and \(c\) constrained positions. Define

\[
F(q,X,v;\lambda)=\sum_{\text{cores }C}\frac{(-q)^{r(C)}}{r(C)!}X^{a(C)}v^{s(C)}\lambda^{c(C)},\qquad F_c=[\lambda^c]F.
\]

The prior exact residue extraction and binomial-operator expression for \(D_k\), with constraint refinement, give

\[
\mathcal D_c(x,\eta)=F_c(1+\eta,x(1+\eta),x\eta). \tag{1}
\]

Indeed the \(\eta^k\) coefficient of the substituted weight is \((-1)^r x^{a+s}\binom{r+a}{k-s}/r!\) for \(s\le k\). This is initially coefficientwise in \(x,\eta\); the fixed-\(k\) Laurent-log expressions continue these coefficients towards \(x=1\). Section 2 gives actual analytic germs in \(\eta\) for the sectors \(c=0,1\).

## 2. Maximum insertion; exact zero and one constraint solutions

Use \(q,X,v\) until (1); put \(Z=1-X\). Take the closed span interval of each repeated rank. The connected components of their union partition the word into contiguous nonempty blocks on disjoint rank sets. Let \(K\) be the generating function of one connected core, with the same weights. The unique sequence decomposition and rank multinomial yield \(F=1/(1-K)\).

Remove the largest rank of a nonempty core. Valid reinsertion into the resulting core is characterized as follows: in an inactive gap (no smaller span crosses it), insert zero or an arbitrary nonempty run of the largest rank. In an active gap insert at most one copy; chosen active gaps must have pairwise disjoint sets of crossing smaller ranks. These conditions are necessary and sufficient since a new forbidden occurrence requires two copies of the new maximum inside a single smaller span. Inserting a largest rank does not change old constraint statuses. The new constrained positions are exactly the active insertions.

If the maximum has \(j\) nonempty runs, total multiplicity \(m\), and breaks \(e\) old equal adjacencies, then the changes are \(a\mapsto a+m-j-e\) and \(s\mapsto s+j-1+e\). Hence its weight apart from the new signed rank factor is \(v^{-1}\) times a product of run factors: \(v/Z\) for an arbitrary positive run in an inactive gap, and \(v\lambda\) for a single active insertion, with an additional \(v/X\) for an equal gap. No inactive gap is between equal letters.

For a connected old component let \(K_j\) be its generating function weighted additionally by the sum of products of \((v/X)^{\mathbf1_{\rm equal\ gap}}\) over feasible sets of \(j\) active gaps; \(K_0=K\). Put \(K^*=\sum_{j\ge0}(v\lambda)^jK_j\), \(b_0=1+v/Z\). A sequence of \(n\) components has \(n+1\) inactive gaps and independent active selections within components; its insertion sum is \(b_0^{n+1}(K^*)^n\). Subtract the empty insertion \(F\) and singleton insertions \(vF^2\) (inactive) and \(v\lambda F^2K_1\) (active). Both are required by the core multiplicity rule. Differentiating the signed rank variable corresponds to adjoining one distinguished largest rank, with sign minus. This gives the formal identity

\[
\partial_q F=-v^{-1}\{b_0/(1-b_0K^*)-F-vF^2-v\lambda F^2K_1\},\qquad F(0,X,v;\lambda)=1. \tag{2}
\]

All apparent \(v^{-1}\) factors are removable in the formal series. Every internal gap of a connected component is active; its number of unequal gaps is \(\ell-1-a=r+s-1\). Hence

\[
K_1=(q\partial_q+v\partial_v-1)K+v\partial_X K. \tag{3}
\]

For the first two sectors, no \(K_j\) for \(j\ge2\) is needed.

### Zero constraints

Let \(T=1/F_0\), \(a_0=X-v\), \(b=1-X+v=1-a_0\), \(G(T)=(a_0T+v)/(bT-v)\). At \(\lambda=0\), \(K^*=K=1-T\); (2) simplifies to

\[
\partial_q T=G(T),\quad T(0)=1,\qquad
q=\frac b{a_0}(T-1)-\frac v{a_0^2}\log\frac{a_0T+v}{a_0+v}. \tag{4}
\]

Integrate \(1/G\) on the branch starting at \(T=1\). Limits at removable degenerate parameters follow from the formal equation.

### Exactly one constrained position

Write \(K_1^{(0)}\) for (3) at \(\lambda=0\). Since \(\partial_v|_{a_0}=\partial_v|_X+\partial_X\),

\[
K_1^{(0)}=T-1-(q\partial_q+v\partial_v|_{a_0})T=-\frac{v(T-1)}{(a_0+v)(bT-v)}. \tag{5}
\]

For the second equality apply the differential operator to (4) with \(a_0\) fixed. The logarithm cancels, leaving

\[
\frac{bT-v}{a_0T+v}(q\partial_q+v\partial_v|_{a_0})T
=\frac b{a_0}(T-1)-\frac{v^2(T-1)}{a_0(a_0T+v)(a_0+v)}.
\]

Write \(1/F=T+\lambda T_1+O(\lambda^2)\), so \(F_1=-T_1/T^2\). Use \(K^*=1-1/F+v\lambda K_1^{(0)}+O(\lambda^2)\) in (2). The \(\lambda\) coefficient is

\[
\partial_q T_1=G'(T)T_1-\frac{v^2(T-1)(2bT-v)}{(a_0+v)(bT-v)^3},\quad T_1(0)=0.
\]

Solving by differentiating \(T_1/G(T)\) in \(T\) gives the exact formula

\[
F_1(q,X,v)=\frac{v^2G(T)}{(a_0+v)T^2}
\int_1^T\frac{(U-1)(2bU-v)}{(bU-v)(a_0U+v)^2}\,dU. \tag{6}
\]

This is elementary integration of a rational function. Equations (4) and (6) are complete signed resummations of these sectors, independent of the split-skeleton construction.

### Scaled diagonal asymptotics

In (1) substitute \(\eta=zw\). Then \(q=1+zw\), \(X=x(1+zw)\), \(v=xzw\), \(a_0=x\), \(b=z\). Write \(W=zT\). Equation (4) becomes

\[
W=1+zw\{x+L+\log(W+z^2w)-\log(1+zw)\}. \tag{7}
\]

For fixed sufficiently small \(\rho>0\), \(|w|\le\rho<1\), this has a unique solution with \(W=1+O(z(1+L))\) for small positive \(z\), by contraction on a disk of radius \(Cz(1+L)\) around 1. Logs use branches through 1; contraction is uniform and gives analytic dependence on \(w\). The germ agrees with (4) since \(w=0\) gives \(T=1/z\) and the implicit derivative in \(W\) is nonzero. More explicitly, for \(w=0\) the \(q\)-solution is \(T=1+qX/(1-X)\) and is regular along the real path \(q=0\) to \(1\) at each fixed \(z>0\); local analytic perturbation gives the same endpoint germ. No continuation for large \(w\) is needed. Expanding (7) gives

\[
W=1+zw(1+L)+z^2(-w+w^2L)+O(z^3(1+L)^2).
\]

Thus \(F_0=z/W\) has the claimed expansion. In (6) the prefactor is \(z^3w^2(1+O(z(1+L)))\), and the integrand is

\[
x^{-2}\frac{(U-1)(2U-xw)}{(U-xw)(U+zw)^2}.
\]

For real \(1\le U\le1/z\) it differs by \(O(z/U)\) uniformly on the disk from \((U-1)(2U-w)/((U-w)U^2)\). Integrate first to \(1/z\), then to \(T=W/z\) on a straight segment of length \(O(1+L)\), where the integrand is \(O(z)\). No pole crosses this path. The elementary limiting integral is

\[
\int_1^{1/z}\frac{(U-1)(2U-w)}{(U-w)U^2}\,dU=2L-1+\frac{1-w}{w}\log(1-w)+O(z).
\]

Indeed split off \(2(U-1)/U^2\); the remainder has partial fractions \((w-1)/(w(U-w))+(1-w)/(wU)+1/U^2\). The singularity at \(w=0\) is removable. This proves the claimed scaled expansions, including their uniform errors. In particular

\[
(1-w)\log(1-w)/w=-1+\sum_{j\ge1}w^j/[j(j+1)].
\]

Cauchy extraction on the fixed small disk gives the leading \(z^3/((k-1)(k-2))\) for every fixed \(k\ge3\) from the one-constraint sector, while the zero-constraint sector is only \(O_k(z^4(1+L)^3)\) at such indices.

## 3. Geometric bound excluding every higher-constraint sector

Use the ordered projected split skeleton from the preceding manuscript, with \(h\) ranks, \(h+s\) positions, \(f\) free positions and \(c=h+s-f\) constrained positions. Inserted single-run ranks and extra copies at free positions are unconstrained: they are allowed precisely when no smaller span covers them. Thus the constrained positions of the complete core are exactly these \(c\) skeleton positions.

Keep \(n_i,e_i,n_0,E\) of the chamber integral (with \(n_0\) uncovered gaps). The scaled substitution in (1), with \(\eta=zw\), makes \(Z=1-X=z(1-xw)\), \(R=(1-X+qX)/Z\) of order \(1/z\), \(v=xzw\). A skeleton term in \(v^sF\) has prefactor proportional to \(v^sX^{-h}Z^{h-f}R^{-n_0}\), hence order \(z^{c+n_0}\) times the Laurent-log integral

\[
J(R)=\int_{1<U_1<\cdots<U_h<R}\prod_i(U_i-1)^{e_i}U_i^{-n_i}\,dU_i.
\]

Its largest possible exponent of \(R\) is at most

\[
g=\max_{1\le j\le h+1}\sum_{i=j}^h(1+e_i-n_i), \tag{8}
\]

with the empty suffix 0. For real \(R>1\) put \(U_i=\exp t_i\). The integrand including Jacobians is bounded by \(\exp(\sum_i(1+e_i-n_i)t_i)\); on the ordered simplex the linear exponent is maximized at a vertex (a suffix of \(t_i=\log R\)). Thus \(|J(R)|\le R^g(\log R)^h/h!\). Since \(J\) is a Laurent-log polynomial, no power exceeding \(g\) survives. Accordingly the scaled term has order at least \(z^{c+n_0-g}\) with log degree at most \(h\). This bound persists after coefficient extraction in \(w\), because at fixed \(k\) only \(s\le k\) matter and the remaining factors and \(\log R-L\) have expansions with nonnegative powers of \(z\) and analytic coefficients near \(w=0\).

We show that for \(c>0\) every suffix in (8) satisfies

\[
c+n_0-\sum_{i=j}^h(1+e_i-n_i)\ge\lfloor c/2\rfloor+3. \tag{9}
\]

For a suffix of high ranks \(i\ge j\), call \(i<j\) low. Take the union of low closed spans and let \(C\) be its number of connected components, or 0 if no low ranks exist. Collapse each low component to a barrier vertex. Outside these components collapse each maximal consecutive block of one high rank to a vertex; let \(P\) count these high-block vertices. The resulting linearly ordered list has \(P+C\) vertices. Its \(P+C-1\) gaps are precisely original internal gaps not covered by a low span, except equal-high adjacency gaps that were collapsed. The latter are precisely mandatory gaps owned by high ranks: an adjacent equal high pair cannot be covered by any smaller span (already a forbidden 1221). Among retained gaps, \(n_0-2\) were originally uncovered, the other two uncovered gaps being exterior. Thus, writing \(H=h-j+1\),

\[
\sum_{i=j}^h(n_i-e_i)=P+C+1-n_0,\qquad
c+n_0-\sum_{i=j}^h(1+e_i-n_i)=c+1+P+C-H. \tag{10}
\]

A high rank missing from the list of high-block vertices has all its at least two occurrences inside low spans; every one is constrained. If \(M\) counts these missing high ranks, then \(P\ge H-M\) and \(2M\le c\).

If there are no low ranks, \(C=0\), \(P\ge H+1\) for \(c>0\): a constrained rank cannot have all its occurrences in a single consecutive equal block of length at least two, because the smaller span covering the constrained position would cover the entire block and violate avoidance. Thus (10) is at least \(c+2\), implying (9).

Otherwise \(C\ge1\). For odd \(c\), (10) is at least \(c+2-\lfloor c/2\rfloor=\lfloor c/2\rfloor+3\). For even positive \(c\), the same desired inequality follows unless \(C=1\) and \(M=c/2\). In that putative exceptional case every constrained position belongs to a missing high rank, so no low rank has a constrained position. Two low spans cannot cross: in a crossing the endpoint of the larger low rank inside the smaller span is constrained. Thus low spans are laminar, and their connected union (\(C=1\)) equals one maximal low interval. Every missing high rank has at least two occurrences inside this single smaller interval, contradicting 1221 avoidance. This excludes the exceptional case. The empty suffix also satisfies (9) since \(n_0\ge2\) and \(c+2\ge\lfloor c/2\rfloor+3\) for positive \(c\).

This proves the termwise exclusion bound. It uses only ordered skeletons, independent of asymptotic cancellation or numerical data. For \(c\ge2\), the bound is at least order \(z^4\) times logs. Sum finitely many relevant skeletons for each fixed \(k\), combine §2, and divide by \(z^k\) to prove the leading term of \(D_k\).

## 4. Coefficients and scope

For \(k\ge4\), \([x^d]z^{3-k}=\binom{d+k-4}{k-4}\sim d^{k-4}/(k-4)!\). Every remaining Laurent-log monomial has power of \(z\) at least \(4-k\). From \([x^d](1-x)^{-u}=(u)_d/d!\) and differentiation in \(u\) (or the Gamma quotient), coefficients of \(z^pL^j\) for fixed integer \(p<0,j\ge0\) are \(O(d^{-p-1}(1+\log d)^j)\). For \(p\ge0,j=0\) the expression is polynomial, while for \(j\ge1\) the same bound follows from the zero of \(1/\Gamma(u)\) at \(u=-p\). Hence every remainder coefficient is smaller than the stated leading term. Insert the exact normalization of \(b\) to obtain the asymptotic and eventual sign.

**Validation.** The accompanying exact rational checks cover every ordered split-skeleton parameter type through excess \(s=6\), the geometric inequality for every suffix, and the constrained-sector Laurent-log expansions through \(k=6\). These finite checks are not the proof. Independent review and wider literature priority are pending. This materially sharpens the exact diagonal construction and identifies a single-constraint mechanism; it does not assert uniformity in \(k\), nonvanishing at \(t=1\), a univariate D-finiteness obstruction, or a new solved original.
