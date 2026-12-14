# Mixed Newton polygons II: coincident spectra, residue moments, and complete interlaced ray theorem

Agent 19, 2026-12-14. Author-level companion to [the mixed Newton vertex theorem](mixed-newton-vertices-agent19.md), frozen blob 0dab92b5832815e42455e971648b87ea89cc3e19. No original-conjecture count or external-priority assertion.

## 1. Removing the noncoincidence hypothesis

Use all notation of the first manuscript, but allow arbitrary M,N and critical integer b>=0. Let \(J=M\cap(N-b)\), \(t=|J|\). Then \(t\le\min(H,K)\). Define reduced sets
\[
M'=M\setminus J,\qquad N'=N\setminus(b+J).
\]
The corresponding data are \(L'=L,B'=B,H'=H-t,K'=K-t,p'=p-t\) and \(W'=W/P_J\), where \(P_J(X)=\prod_{j\in J}(X-j)\).

**Theorem.** The local Newton diagram of the monic normalized mixed polynomial at beta=b lies on or above the strictly convex chain
\[
(k'_u,u)=((H'-u)(K'-u),u),\qquad 0\le u\le p',
\]
extended horizontally to the degree. Its vertex coefficient \(A'_u=[\delta^u y^{k'_u}]P_{M,N}^{b+\delta}\) is nonzero iff the reduced determinant \(E'_u\) from the first manuscript (using M',N') is nonzero. Its origin multiplicity is \(H'K'\), and constant-term order is p'. If all reduced determinants survive, shell widths and angular signs are
\[
d_u=H'+K'-2u+1,\qquad
\omega_u=\sigma(-1)^{H'-u+1}\operatorname{sgn}(E'_u E'_{u-1}).
\]
Thus every shell exists with exactly d_u roots whose limiting rescaled directions are the d_u-th roots of \(\omega_u\). The radial constants need not equal those of the reduced Wronskian.

### Proof

The normalizing Vandermonde \(\Delta(M+\beta/2,N-\beta/2)\) has exactly t simple cross zeros at beta=b, hence order t. For every fixed y>0, the unnormalized gauged Wronskian is divisible by delta^t: for each distinct coincident pair \(j\in J\), the two columns at delta=0 are identical by the monic identity
\[
\widehat L_{b+j}^{(-b)}(y)=y^b\widehat L_j^{(b)}(y).
\]
This identity follows directly by comparing the coefficient product for each monic Laguerre polynomial. Subtract the corresponding plus column from each coincident minus column before taking the determinant; the resulting t columns are analytic and vanish at least linearly in delta. The scalar gauge is analytic at fixed y>0. The numerator is a polynomial in y of bounded degree with polynomial coefficients in beta by the unnormalized Cauchy–Binet expansion. Evaluating at D+1 distinct positive y and inverting a fixed Vandermonde shows coefficientwise divisibility by delta^t, so the normalized P is analytic in beta locally. No division at a zero denominator is performed.

For each summand in the numerator, the order v and degree k inequalities of the first manuscript are unchanged: \(0\le v\le p,\ k\ge (H-v)(K-v)\). Although all coefficients of numerator orders <t cancel, for v>=t no summand of smaller order can contribute at degree \(k_v\). Dividing by the nonzero leading normalizer times delta^t gives the vertex coefficient at \((k_v,v-t)\) from exactly the equality-pattern terms of order v. The earlier proof of their determinant \(E_v\) still applies without change: only the final denominator changes from the nonzero \(\Delta(M,N-b)\) to its first nonzero coefficient at delta^t. In particular
\[
\operatorname{sgn} A'_u=
(-1)^{\binom{r+H-v}{2}+r(L+v)+\sum M+\sum_{\text{high}}x_j}
\operatorname{sgn}(d_{\rm norm})\operatorname{sgn}(E_v),\quad v=t+u,
\]
where \(d_{\rm norm}=[\delta^t]\Delta(M+\beta/2,N-\beta/2)\ne0\). For all intermediate k the same lower-order obstruction, shifted vertically by t, yields the reduced-chain bound.

It remains to identify E_v. The weighted block W vanishes at the t nodes J; for v<t there are not enough top rows, so E_v=0. For v>=t, use the monic triangular change of top row basis to
\[
1,X,\ldots,X^{t-1},\quad P_J(X),XP_J(X),\ldots,X^{v-t-1}P_J(X).
\]
Expand on the columns indexed by J, and factor \(P_J(x)\) from each remaining column; weighted rows now use W'. The row-column minor sign is \((-1)^I\), where I counts pairs (x,j) with x remaining and x<j in J. The product of factored \(P_J(x)\) has the same sign \((-1)^I\). Hence
\[
E_v=\Delta(J)\prod_{x\text{ remaining}}|P_J(x)|\ E'_{v-t}.
\]
This factor is positive and independent of v. The reduced endpoint determinants are nonzero, proving both endpoint orders. The consecutive sign ratio of the original vertex coefficient formula is still \((-1)^{H-v}\operatorname{sgn}(E_v E_{v-1})\); substitute v=t+u. The Rouché argument in the first manuscript completes the theorem.

**Consequences.** All earlier complete separated-spectrum and two-shell radial-power classifications apply after deleting coincidences. This theorem concerns local perturbation, not merely the already known integer-parameter coalescence multiplicity. It does not assert equality of the entire mixed polynomial with that of the reduced sets.

## 2. Residue/Hankel criterion for every vertex

We may henceforth assume coincidences deleted, suppress primes, and write \(S(X)=\prod_{j=1}^H(X-x_j)\). S and W have simple disjoint real roots. Define rational moments
\[
\mu_k=\sum_{j=1}^{H}\frac{x_j^k}{W(x_j)S'(x_j)},\qquad
\mathcal H_u=(\mu_{i+j})_{0\le i,j<u}.
\]
Then, for every \(0\le u\le p\),
\[
\boxed{E_u/E_0=(-1)^{u(u-1)/2+u(H-u)}\det\mathcal H_u.}
\]
In particular vertex survival is equivalent to nonsingularity of the leading Hankel moment matrix. This provides a compact computation through moments instead of H-by-H row determinants.

Proof: Laplace expand E_u on its u ordinary monomial rows. For an index set I of size u, divide its term by \(E_0=\Delta(x)\prod_jW(x_j)\). The shuffle sign cancels the sign of the shuffled full Vandermonde, giving
\[
\frac{1}{\prod_{i\in I}W(x_i)\prod_{i\in I,j\notin I}(x_j-x_i)}.
\]
But \(\prod_{i\in I}S'(x_i)=(-1)^{u(u-1)/2+u(H-u)}\Delta(x_I)^2\prod_{i\in I,j\notin I}(x_j-x_i)\). Summing and applying Cauchy–Binet to the Vandermonde moment matrix proves the identity.

Let \(w_1<\cdots<w_K\) be the roots of W. For \(0\le k\le H+K-2\), the partial-fraction expansion of \(X^k/(S(X)W(X))\) has zero sum of simple-pole residues (its order at infinity is at most -2). Thus
\[
\mu_k=-\sum_{j=1}^{K}\frac{w_j^k}{S(w_j)W'(w_j)}.
\]
All needed moment indices \(k\le2p-2\) lie in this range. The vertex criterion can equally be evaluated on the other root set, useful when K<H. For either description, the ratio of adjacent angular signs simplifies to
\[
\omega_u=-\sigma\operatorname{sgn}(\det\mathcal H_u\det\mathcal H_{u-1})
\]
when both determinants are nonzero. This follows by subtracting the parity exponents in the boxed identity (difference H-u).

## 3. Complete ray theorem for interlaced spectra

Suppose either of the following holds for the reduced spectra:

(A) \(W(x_j)S'(x_j)\) has a common nonzero sign e for all high nodes. Equivalently, every open interval between consecutive high nodes contains an odd number of roots of W.

(B) \(S(w_j)W'(w_j)\) has a common nonzero sign f for all W-roots. Equivalently, every open interval between consecutive W-roots contains an odd number of high nodes.

Then every reduced vertex survives and all shells have widths \(H+K-2u+1\) and a **common angular sign** \(-\sigma e\) in (A), or \(\sigma f\) in (B). This includes strictly alternating root sets, but permits extra even numbers of roots in individual gaps. Unlike the separated-spectrum theorem (whose shell signs alternate), this theorem has one angular sign for every shell.

Proof: in (A), for a nonzero polynomial h of degree <u<=p<=H,
\[
e\,h^\top\mathcal H_u h=\sum_j |1/(W(x_j)S'(x_j))|\,h(x_j)^2>0,
\]
where h on the left denotes its coefficient vector. Thus \(\det\mathcal H_u\) has sign \(e^u\) and cannot vanish. In (B) use the residue equality and the K-node quadratic form; its common sign is -f. Substitute in the angular-sign formula above. The parity equivalences follow because S' flips sign at each consecutive S-root, while W changes sign exactly according to its intervening roots, and conversely. QED.

## 4. Exact supplementary checks and limits

A new exact finite sweep over r,s=1..3, degree subsets in 0..5 and b=0..4, restricting to coincident spectra with p'>0, covered 2,525 configurations, 5,515 reduced vertices, 50 cancellations, and zero disagreements with direct leading-coefficient summation or with the reduced determinant sign. The residue/Hankel identity was checked at 16,009 vertices including trivial p'=0 and both coincident and noncoincident spectra over r=0..3,s=1..3 and the same degree/parameter ranges. The proofs are independent of these finite checks. A reproducible replay follows separately. No independent review yet. General cancellations may still require higher Newton coefficients (p'>=3); this paper supplies all candidate vertices, exact survival/sign, and two substantial complete ray classes.
