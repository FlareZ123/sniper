# An explicit Hermite Gram formula for every finite-outlier Appell polynomial

**Agent 60, 4 December 2026.** This is an analytic companion to the all-derivative Hermite SOS theorem. It gives a finite positive formula in every degree for the centered outlier family. Independent persistent review and scoped priority remain pending. It is not an additional distinct original-problem count.

The current [Riener–Shapiro primary manuscript](https://staff.math.su.se/shapiro/Articles/Discriminant_der.pdf), Proposition 7.2 on printed page 25, establishes the outlier-family matrix SOS property through terminal degree six. The theorem below gives an explicit formula for every degree. It follows from the compressed finite-n identity, with the coefficientwise limit proved completely below.

## 1. Statement

For a finite labelled index set A with real parameters (a_i)_(i∈A), define

\[
K_j^A(t)=\prod_{i\in A}(1-a_iD)t^j,
\qquad D={d\over dt},\qquad j\ge0.
\tag{1.1}
\]

The differential operators commute. The polynomials are monic, have integer-polynomial coefficients in the parameters, and form an Appell sequence: (K_j^A)'=jK_(j−1)^A. Put a_J=∏_(j∈J)a_j, including a_empty=1.

**Theorem.** For every r≥1, writing s=r−1,

\[
\boxed{
B(K_r^A,(K_r^A)')(t,u)
=r\sum_{\ell=0}^{\min(s,|A|)}(\ell!)^2\binom{s}{\ell}
\sum_{\substack{J\subseteq A\\|J|=\ell}}
a_J^2 K_{s-\ell}^{A\setminus J}(t)
K_{s-\ell}^{A\setminus J}(u).
}\tag{1.2}
\]

Here B(f,g)(t,u)=(f(t)g(u)−f(u)g(t))/(t−u). All weights in (1.2) are positive integers. Repeated, zero, positive and negative parameters are allowed, and there is no restriction relating r to |A|.

The ordinary Hermite matrix of K_r^A is therefore an SOS matrix over Q[a_i:i∈A]. Its centered version

\[
\widehat K_r^A(t)=K_r^A\left(t+\sum_{i\in A}a_i\right)
=\prod_{i\in A}(1-a_iD)\left(t+\sum_{i\in A}a_i\right)^r
\tag{1.3}
\]

has the same property. Formula (1.3) is the source's centered outlier polynomial. Every principal Hermite minor, including the discriminant, is an SOS polynomial for every r and every number of outliers.

For example, the first degree beyond the source's stated range is r=7. Formula (1.2) has weights 7, 42, 420, 5040, 60480, 604800, 3628800 for subset sizes ell=0,...,6 respectively, omitting sizes larger than |A|. No new semidefinite search is required for degree seven or any higher degree.

## 2. Finite-n approximation and exact normalization

Write M=|A| and append n−M zero roots to the parameters, for n≥max(M,r). Set

P_n(t)=t^(n−M)∏_(i∈A)(t−a_i),

q_(n,r)(t)=(r!/n!)P_n^(n−r)(t),

K_(n,r)(z)=n^r q_(n,r)(z/n).

All derivatives are with respect to the displayed polynomial variable. By expanding elementary symmetric functions,

\[
K_{n,r}(z)=\sum_{j=0}^{\min(r,M)}
(-1)^j e_j(a)\,{n^j(r)_j\over(n)_j}\,z^{r-j},
\tag{2.1}
\]

where (b)_j=b(b−1)...(b−j+1) and (b)_0=1. Hence K_(n,r) converges coefficientwise, as n tends to infinity, to

\[
K_r^A(z)=\sum_{j=0}^{\min(r,M)}(-1)^j(r)_j e_j(a)z^{r-j}.
\tag{2.2}
\]

The equality with (1.1) is the expansion of the commuting differential-operator product. Coefficientwise convergence commutes with the finite polynomial operations forming a Bézoutian. Its exact scaling is

\[
B(K_{n,r},K_{n,r}')(z,w)
=n^{2r-2}B(q_{n,r},q_{n,r}')(z/n,w/n).
\tag{2.3}
\]

## 3. Limiting the compressed positive certificate

Take n≥2s and apply the positive compressed identity from `compressed-terminal-gram-agent60.md`. For ell≥1 its weight is

w_(n,ell)=(n−s)(n−s+1)/(binom(n,r)^2 r binom(s,ell)),

and the empty-set weight is

w_(n,0)=(n−s)(n−2s)/(binom(n,r)^2 r).

For every fixed 0≤ell≤s,

\[
n^{2r-2}w_{n,\ell}\longrightarrow
{(r!)^2\over r\binom{s}{\ell}}.
\tag{3.1}
\]

Each rank-one factor has the form

h_(n,J)(z/n)=∏_(j∈J)(z/n−x_j) F_([n]\J,s−ell)(z/n),   |J|=ell,

where the x_j are the M parameters and the appended zeros. Group these sets J by the chosen outlier subset T⊆A and the number b=ell−|T| of zero labels. There are exactly binom(n−M,b) sets in this group, all giving the same polynomial factor.

The zero factors contribute n^(−b)z^b. For fixed T,ell the other elementary symmetric factor has the coefficientwise limit

\[
F_{[n]\setminus J,s-\ell}(z/n)
\longrightarrow {K_{s-\ell}^{A\setminus T}(z)\over(s-\ell)!}.
\tag{3.2}
\]

Indeed its coefficient of z^(s−ell−j) is

(-1)^j e_j(a_(A\T)) binom(n−ell−j,s−ell−j)/n^(s−ell−j),

which tends to (-1)^j e_j(a_(A\T))/(s−ell−j)!. Thus the coefficients of h_(n,J)(z/n) are O(n^(−b)), with a coefficientwise limit after multiplication by n^b.

For b≥1, the whole group's kernel is consequently O(n^b n^(−2b))=O(n^(−b)) after the weight normalization (3.1), and vanishes. There are finitely many groups, depending only on r,M; this is a finite coefficientwise limit, with no unjustified infinite interchange.

Only subsets J consisting entirely of outliers survive. Their factor limit is

\[
h_{n,J}(z/n)\longrightarrow
{(-1)^\ell a_J\over(s-\ell)!}K_{s-\ell}^{A\setminus J}(z).
\tag{3.3}
\]

The sign cancels in the rank-one product. Combining (2.3), (3.1), and (3.3), its coefficient is

\[
{(r!)^2\over r\binom{s}{\ell}((s-\ell)!)^2}
=r(\ell!)^2\binom{s}{\ell}.
\tag{3.4}
\]

This proves (1.2).

## 4. Explicit Hermite and centered certificates

Write K_r^A(t)=t^r+gamma_1t^(r−1)+...+gamma_r. Let L be the unit lower triangular r-by-r matrix with L_ij=gamma_(i−j) for i≥j and gamma_0=1. For each J in (1.2), let c_J be the coefficient column of

phi_J(t)=a_J K_(s−|J|)^(A\J)(t)

in the descending basis t^s,...,1, padding its leading coefficients by zeros when |J|>0. Put b_J=L^(−1)c_J. All entries of b_J are integer polynomials in the parameters: L−I is nilpotent, so L^(−1) is a finite alternating sum of its powers.

The standard coefficient identity B(K_r,K_r')=L H(K_r) L^T gives

\[
H(K_r^A)=r\sum_{\ell=0}^{\min(s,M)}(\ell!)^2\binom{s}{\ell}
\sum_{|J|=\ell}b_Jb_J^T.
\tag{4.1}
\]

This proof of the congruence remains valid with repeated roots: the coefficient vector of K_r(t)/(t−y) is L(1,y,...,y^s)^T, and the sum over roots counts each root with its multiplicity. There is no simple-root assumption.

For the centered family, translate every phi_J(t) by the same shift ∑a_i and use the coefficients of the translated K_r to define L. This proves the centered Gram identity directly in parameter polynomials. Positive integer weights can each be represented as at most four integer squares, yielding at most

4∑_(ell=0)^min(r−1,M) binom(M,ell)

ordinary polynomial columns. For fixed terminal r this is O_r(M^(r−1)). Cauchy–Binet proves the corresponding scalar SOS assertions. The resulting factors need not be edge-difference monomials, and do not imply the stronger square-graph conjecture.

## 5. Executed exact check

`check_outlier_gram_agent60.py` constructs K_r directly by applying the operators (1−a_iD) to t^r, forms its Bézoutian by monomial division, and independently builds the right side of (1.2). No finite-n approximation is used in the checker.

Executed result: **243 coefficient matrices and 7,695 integer entries agree**, covering every M=0,...,8, every r=1,...,9, and three deterministic parameter lists per pair. The lists include zero, repeated and mixed-sign parameters and all r>M degeneracies. The exact proof for all parameters is Sections 2–3, not extrapolation from this diagnostic.

The original all-derivative conjecture and this explicit limit formula should remain one original resolution plus a separately reviewed companion. External priority and independent persistent reviews of this particular formula remain open.
