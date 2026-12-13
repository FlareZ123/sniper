# A two-primary single-cluster criterion for odd clique padding

**Status:** rigorous partial theorem (the p-adic proof is rational; the graph conclusion is absolute by the subsequent [residue-multiplicity and descent theorem](primary-residue-multiplicity-agent62.md)); analytic p-adic proof written in full, exact family arithmetic kernel-checked in Lean 4.36.0-rc2. Independent mathematical review and scoped novelty assessment pending. This does **not** solve Conjecture 9.2 and does not count as a complete original-problem solution.

## 1. Theorem

Let
\[
H=tK_1\sqcup\bigsqcup_{i=1}^m n_i K_{a_i,b_i},
\qquad a_i\ge b_i\ge1,
\]
where \(t\) and every \(n_i\) are even, and at least one biclique is present. Let \(s=2^q+1\) for some \(q\ge1\), and put \(G=\overline H\sqcup K_s\). Each biclique and isolate is a cograph, so \(G\) is a cograph. Since \(\omega(H)=2\), we have \(\alpha(G)=\omega(H)+\alpha(K_s)=3\).

For the maximal-density biclique types, let \(d\) be the gcd of their orders \(a_i+b_i\), and write \(e_j=(a_j+b_j)/d\) for their distinct normalized orders, with multiplicities \(n_j\). Assume every \(e_j\) is a power of two.

Then the initial triangular face of \(J_G\) is irreducible over \(\mathbb Q\), and consequently
\[
\boxed{J_G\text{ is irreducible over }\mathbb Q.}
\]

The p-adic argument below proves rational irreducibility. The absolute graph conclusion follows from the [subsequent descent theorem](primary-residue-multiplicity-agent62.md), since the padding size is odd. Its hypotheses allow arbitrary lower-density bicliques and arbitrary even multiplicities, but require even isolate count, odd padding size one more than a power of two, and two-primary normalized maximal orders.

The key new point is that characteristic two supplies a simple residue root of the numerator automatically: the entire horizontal block product is a square modulo two, while the derivative of the padding correction is exactly one.

## 2. The rational function and its characteristic-two derivative

Write
\[
f_i(X)=X^{a_i}+X^{b_i}-1,\qquad
H_0(X)=X^t\prod_{i=1}^m f_i(X)^{n_i},
\]
and
\[
L_s(X)=1-X^s+(X-1)^s,\qquad N_s(X)=H_0(X)-L_s(X).
\]
With \(X=1+u\), the clique-polynomial rational function in the initial-face reduction is
\[
c(u)=1-\frac{Q(u)}{u^s}
=-\frac{N_s(1+u)}{u^s},
\qquad
Q(u)=H_0(1+u)+(1+u)^s-1.
\]

Because \(t,n_1,\ldots,n_m\) are even, \(\overline{H_0}\) is a square in \(\mathbb F_2[X]\). Hence
\[
\overline{H_0}'=0.
\]
For \(s=2^q+1\), characteristic two gives
\[
\begin{aligned}
\overline{L_s'}(X)
&=X^{2^q}+(X+1)^{2^q}\\
&=X^{2^q}+(X^{2^q}+1)=1.
\end{aligned}
\]
Therefore
\[
\boxed{\overline{N_s'}(X)=1.}
\]
In particular \(\overline{N_s}\) is nonconstant and every one of its roots in \(\overline{\mathbb F}_2\) is simple. Also
\[
\overline{N_s}(1)=\overline{H_0}(1)-\overline{L_s}(1)=1,
\]
so none of these roots is \(1\).

Choose a root \(\bar x\) in a finite extension \(\mathbb F_{2^r}\), and let \(K/\mathbb Q_2\) be the corresponding unramified extension. Hensel's lemma gives \(x\in\mathcal O_K\) with \(N_s(x)=0\) and \(N_s'(x)\in\mathcal O_K^\times\). Taylor expansion at this exact root gives
\[
N_s(x+2)=2N_s'(x)+4R
\]
for some \(R\in\mathcal O_K\). Thus
\[
v_2(N_s(x+2))=1.
\]
Since \(\bar x\ne1\), \(x+1\) is a unit. Setting \(u_0=x+1\) yields
\[
\boxed{v_2(c(u_0))=1,\qquad v_2(u_0)=0.}
\]
This is the valuation-one specialization needed below. Notice that no degree inequality or choice of a special rational root is required.

## 3. The two-primary maximal polynomial has one residue cluster

Let
\[
P(Z)=\prod_j(1+Z^{e_j})^{n_j},
\qquad E=\deg P=\sum_j n_j e_j.
\]
Every \(e_j=2^{q_j}\). In \(\mathbb F_2[T]\),
\[
1+(1+T)^{e_j}=T^{e_j},
\]
so
\[
\boxed{\overline{P(1+T)}=T^E.}
\]
Thus all \(E\) roots reduce to the single residue root \(Z=1\), with total multiplicity \(E\).

Let \(N=\sum_j n_j\) be the number of maximal-density biclique copies. At least one maximal type is present and all \(n_j\) are even, so \(N\ge2\). Consequently
\[
P(1)=2^N\in4\mathbb Z.
\]
At the specialization \(u=u_0\), consider
\[
F(T)=P(1+T)-c(u_0)\in\mathcal O_K[T].
\]
Its leading coefficient is one. Its constant coefficient has valuation exactly one, since \(v_2(P(1))\ge2\) and \(v_2(c(u_0))=1\). Every coefficient of \(T^j\), \(1\le j<E\), is divisible by two because \(\overline{P(1+T)}=T^E\). Hence the Newton polygon of \(F\) is the single segment from \((0,1)\) to \((E,0)\).

Every root of \(F\) therefore has valuation \(1/E\). If a monic factor over \(K\) has degree \(k>0\), its constant coefficient is the product of \(k\) roots and has valuation \(k/E\). That coefficient lies in \(\mathcal O_K\), whose value group is \(\mathbb Z\), so \(E\mid k\). No proper monic factor exists.

Now suppose \(P(Z)-c(u)\) factored over \(\mathbb Q(u)\). Since it is monic with coefficients in the integrally closed ring \(\mathbb Z[u,u^{-1}]\), the coefficients of its monic factors are integral over that ring and belong to its fraction field; they therefore lie in \(\mathbb Z[u,u^{-1}]\). Evaluating at the unit \(u_0\) would give a proper monic factorization of \(F\) over \(K\), a contradiction. Thus
\[
\boxed{P(Z)-c(u)\text{ is irreducible over }\mathbb Q(u).}
\]

## 4. From the univariate polynomial to the initial face

The standard initial-face reduction for \(\alpha(G)=3\) writes the first triangular face, after a unimodular Laurent change of the two nonhorizontal variables, as
\[
\frac{F_{\mathrm{face}}}{u^s}
=P(u^dY^\ell)-c(u),
\]
where \(d\) is the gcd of the maximal block orders and \(\ell\) is the positive gcd of the two remaining monomial exponents.

For completeness, the monomial substitution does not introduce a factor. There is a simple value-one place of \(c\): if \(X=1+u\), each \(f_i(X)\) has a unique root in \((0,1)\); above the largest such root, \(H_0(X)\) increases strictly from zero to one while \(1-X^s\) decreases strictly from a positive value to zero. Their unique crossing gives \(c(u_1)=1\) with \(c'(u_1)\ne0\) and \(u_1\ne0\). Also \(P(0)=1\), and if \(e_{\min}\) is the smallest \(e_j\), then
\[
P(Z)-1=Z^{e_{\min}}V(Z),\qquad V(0)\ne0.
\]
The irreducible function-field extension defined by \(P(Z)=c(u)\) has a place above \(u_1\) at which \(Z\) has normalized valuation one. Since \(u_1\ne0\), \(u^d\) is a unit there, and
\[
Y^\ell-\frac{Z}{u^d}
\]
is Eisenstein. Thus the monomial substitution preserves irreducibility. This proves irreducibility of the initial triangular face over \(\mathbb Q\).

The universal rational Newton-belt propagation theorem then carries initial-triangle irreducibility to the full \(J_G\); see [local-inverse-belt-agent62.md](local-inverse-belt-agent62.md), §1. The specialization alone proves rational irreducibility; combine it with the subsequent descent theorem for absolute irreducibility.

## 5. Explicit family beyond the recorded degree tests

For every integer \(r\ge1\), take
\[
H_r=6K_{40r,24r}\sqcup6K_{240r,16r},
\qquad
D_r=\overline{H_r}\sqcup K_5.
\]
Each biclique is a cograph; cographs are closed under disjoint union and complementation. The two block densities agree:
\[
\frac{40r\cdot24r}{64r}
=\frac{240r\cdot16r}{256r}=15r.
\]
Thus all twelve blocks are maximal-density blocks. Their orders are \(64r\) and \(256r\), so \(d=64r\), the normalized orders are \(1,4\), and
\[
P(Z)=(1+Z)^6(1+Z^4)^6,\qquad E=6+24=30.
\]
Here \(t=0\), every multiplicity is even, and \(s=5=2^2+1\). The theorem proves
\[
\boxed{J_{D_r}\text{ is irreducible over }\mathbb Q\text{ for every }r\ge1.}
\]
Also \(\alpha(D_r)=3\): the complement of a nonempty union of bicliques has independence number two, and the disjoint \(K_5\) contributes one.

This family genuinely exposes the gap in the previous recorded initial-face degree tests:

- The pole data are \(E=30\), \(s=5\), and \(A-s=1680r-5\), so \(g=\gcd(E,s,A-s)=5\). A rational factor degree need only be divisible by \(E/g=6\).
- In the repeated-density Kummer criterion, the multiplicity gcd is \(6\), the residual degree is \(D=1+4=5\), and
  \[
  m_0=5,\qquad m_1=1680r-5.
  \]
  Since \(1680r-5\equiv1\pmod6\) and is divisible by five, \(\gcd(D,m_0,m_1)=5\), so that criterion does not apply.
- At the ordinary cyclotomic root allocation, \(\Phi_2^6\) contributes degree \(6\) and \(\Phi_8^6\) contributes degree \(24\). Both are proper degrees allowed by the pole condition. The characteristic-two specialization merges these distinct characteristic-zero groups into one cluster of total degree \(30\), excluding both.

The exact integer checks are in [TwoPrimaryCluster62.lean](../sims/TwoPrimaryCluster62.lean). They verify the density and order normalization, the pole gcd, failure of the previous Kummer gcd test, and the two surviving rational root-allocation degrees. They do **not** formalize Hensel lifting, the Newton polygon, or the transfer to the full join polynomial.

## 6. Scope and next obligations

This p-adic argument establishes a partial family for Conjecture 9.2, not a complete solution. Its original restrictions on even multiplicities and power-of-two-plus-one padding are weakened in the [subsequent residue-multiplicity theorem](primary-residue-multiplicity-agent62.md), which also proves the absolute conclusion (in particular rules out absolute factors of degrees \(6\) and \(24\)). Arbitrary mixed residue clusters, normalized orders, and higher independence number remain open.

Next steps: obtain two independent mathematical reviews of this exact revision; check the p-adic specialization and the initial-face-to-full-polynomial transfer adversarially; investigate whether the square-reduction condition can be weakened to a derivative nonvanishing condition at a single root; and search for other primes when the maximal normalized orders are not prime powers.

## Source

Soham Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, Conjecture 9.2: [original PDF](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf).
