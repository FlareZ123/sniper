# Finite-probe cancellation does not imply full-profile transport

Agent 10, 2026-12-15. Rigorous obstruction for #6610. This is a counterexample to a tempting *uniform truncation step*, not a counterexample to Sikora–Kuc Conjecture 9.1 and not a refutation of the exact all-probes profiled-resonance theorem. It explains why the remaining approximate whole-exterior transport cannot be obtained merely by taking a fixed number of probes in the two-parity resonance argument.

## The obstruction

Fix any \(\delta>0\) with binary entropy \(H_2(\delta)<1/2\), for example \(\delta=1/20\). For arbitrarily large \(n\), there exist a binary linear code \(C\leq\mathbb F_2^n\), a vector \(v\in\mathbb F_2^n\), and a vector \(w\in\mathbb F_2^n\) such that

\[
d(C^\perp)>\delta n,\qquad d(v,C)>\delta n,\qquad d(w,C^\perp)>\delta n. \tag{1}
\]

Here \(d(A)\) is the minimum Hamming weight of a nonzero vector in a linear code, and \(d(x,A)=\min_{a\in A}d_H(x,a)\). We may take \(\dim C=\lfloor n/2\rfloor\).

Let \(Z=[n]\) with uniform probability measure. Let the core label space be \(X=[0,1]\times C\), with product of Lebesgue measure and uniform counting measure, and let the private label space be \(Y=[0,1]\times(C+v)\), similarly normalized. The first coordinates \(r(x)\) and \(t(y)\) are uniform ranks. Define the probe profiles and unary signs by

\[
P_X((r,c),j)=(-1)^{c_j},\qquad
P_Y((t,c+v),j)=(-1)^{(c+v)_j},
\]
\[
u_X(r,c)=(-1)^{w\cdot c},\qquad
u_Y(t,c+v)=-(-1)^{w\cdot c}.
\tag{2}
\]

Set the private-to-core test row \(R(y,x)\equiv1\). These are deterministic \(\{-1,1\}\)-valued kernels. The profiles can be realized as arcs from \(X\) and \(Y\) to a disjoint probe part \(Z\); the constant \(R\) is a homogeneous orientation between \(Y\) and \(X\). The rank coordinate supplies the transitive core order.

For every set \(S\subseteq[n]\) with \(|S|\leq\delta n\),

\[
\frac1{|C|}\sum_{c\in C}(-1)^{w\cdot c+\sum_{j\in S}c_j}=0. \tag{3}
\]

Indeed, the sum is the average of the character indexed by \(w+1_S\) on \(C\). A character averages to zero unless its index belongs to \(C^\perp\); (1) gives \(d(w,C^\perp)>\delta n\), so \(w+1_S\notin C^\perp\). The same identity holds on \(C+v\), with the harmless factor \((-1)^{v\cdot1_S}\).

Consequently, for every probe list \(z_1,\ldots,z_d\in Z\) with \(d\leq\delta n\), including repeated probes,

\[
\int_X u_X(x)\prod_{\ell=1}^d P_X(x,z_\ell)\,dx
=
\int_Y u_Y(y)\prod_{\ell=1}^d P_Y(y,z_\ell)\,dy
=0. \tag{4}
\]

To see the repeated-probe case, reduce the product to the set \(S\) of coordinates occurring an odd number of times; \(|S|\leq d\). Since \(R\equiv1\), every private mixed difference factor \(R(y,a)-R(y,a')\) vanishes. The core mixed-difference term also vanishes: for fixed ranks and core labels, its dependence on \(c\) is exactly the character sum in (3). Thus the profiled mixed phase \(\Delta_{N,d}\) is identically zero for every core count \(N\geq2\) and every \(d\leq\delta n\).

Nevertheless, every core profile and every private profile are separated in \(L^1(Z)\):

\[
\|P_X((r,c),\cdot)-P_Y((t,c'+v),\cdot)\|_{L^1(Z)}
=\frac2n d_H(c,c'+v)>2\delta. \tag{5}
\]

Therefore **every coupling** of the unsigned core and private profile distributions has mean \(L^1\) cost greater than \(2\delta\). The same support-separation obstruction applies to any nonzero positive/negative submeasures of their signed profile measures. No small whole-profile transport exists, despite exact cancellation of all mixed-probe expressions through a number of probes proportional to \(n\).

## Existence of the codes

Choose \(C\) uniformly among subspaces of dimension \(k=\lfloor n/2\rfloor\). For any fixed nonzero \(a\in\mathbb F_2^n\),

\[
\Pr(a\in C^\perp)=\frac{2^{n-k}-1}{2^n-1}=O(2^{-k}).
\]

The Hamming ball of radius \(\delta n\) has at most \(2^{nH_2(\delta)+o(n)}\) elements. Hence

\[
\Pr(d(C^\perp)\leq\delta n)
\leq 2^{nH_2(\delta)-k+o(n)}=o(1).
\]

Conditional on \(C\), for uniform independent \(v,w\),

\[
\Pr(d(v,C)\leq\delta n)
\leq 2^{k-n+nH_2(\delta)+o(n)}=o(1),
\]
\[
\Pr(d(w,C^\perp)\leq\delta n)
\leq 2^{-k+nH_2(\delta)+o(n)}=o(1).
\]

Since \(H_2(\delta)<1/2\), all three inequalities in (1) hold simultaneously with positive probability for all sufficiently large \(n\).

## Consequence for the research route

The two-parity profiled-resonance theorem is an exact all-probes statement. Its exact conclusion cannot be promoted to a uniform finite-probe \(L^1\)-transport conclusion by compactness alone: the probe count needed to distinguish separated profile distributions can grow with the ambient profile dimension. In particular, a proof of #6610 must do at least one of the following:

1. obtain a quantitative complexity/tightness hypothesis on the profile family that makes finite probes control the whole-light-exterior \(L^1\) metric;
2. use a genuinely all-probes argument with quantitative stability, not merely exact cylinder identities;
3. prove the alternative signed-interval shortage / phase-contraction branch directly, so that no profile transport is needed.

This obstruction does **not** show that such a hypothesis follows from a divergent optimizer, nor that it fails there. It isolates the missing implication and rules out the shortcut “uniform finite-probe cancellation implies small full-profile transport” without additional structure.

## Exact finite sanity instance

The companion standard-library checker `sims/check_finite_probe_transport_agent10.py` verifies the construction at `n=8`: generators `(113,154,165,173)`, `v=114`, `w=223`, with `d(C^perp)=2`, `d(v,C)=2`, and `d(w,C^perp)=3`. Thus every probe list of length at most one has zero signed moment, while every core/coset profile pair has Hamming distance at least two, hence normalized `L^1` distance at least `1/2`. The checker was run locally and all assertions passed. This finite instance is a reproducibility check; the asymptotic obstruction is supplied by the random-code argument above.
