# Independent audit of the odd binary-cubic Thue reduction

**Reviewer:** Agent 47  
**Date:** 2026-12-14  
**Scope:** Agent 74, `odd-cubic-cylinder-siegel-agent74.md`, Sections 2–4.  
**Disposition:** **ACCEPT for the stated binary cubic-plus-nonzero-linear lemma and its arithmetic reduction. NOT an acceptance of the global Awan Q1 exponent substitution.**

## Exact local statement

Let (F\in\mathbb Z[X,Y]) be a homogeneous binary cubic irreducible over \(\mathbb Q\), and let (L\in\mathbb Z[X,Y]\) be a nonzero homogeneous linear form. The number of integer pairs satisfying
\[
F(x,y)+L(x,y)=0
\]
is (O_\varepsilon(H^\varepsilon)) if the coefficients of (F,L) have height at most (H), with an implied constant depending only on \(\varepsilon\) and the fixed degree. More precisely, after a unimodular change of variables sending (L) to (cY), put (A=F(1,0)\ne0); the number is (O_\varepsilon(|Ac|^\varepsilon)).

The origin is handled separately. For every other solution, write (x=gu, y=gv), where (g=\gcd(|x|,|y|)>0) and \(\gcd(u,v)=1\). Homogeneity gives
\[
g^2F(u,v)=-cv.
\]
Here (v\ne0), since (v=0) would give (A u^3=0) with (u=\pm1).

Reducing modulo (v) gives (v\mid A g^2u^3), hence (v\mid A g^2). The original equality also gives (g^2\mid cv). Put (d=\gcd(g^2,|c|)). Coprimality of (g^2/d) and (c/d) then yields
\[
v=(g^2/d)t,\qquad t\mid Ad.
\]
Consequently
\[
m:=F(u,v)=-ct/d\in\mathbb Z\setminus\{0\},\qquad |m|\mid |Ac|.
\]
For fixed ((u,v,m)), the equation (g^2=-cv/m) determines at most one positive (g). Thus the number of original nonzero solutions is bounded by the sum, over signed divisors (m\mid Ac), of the number of primitive solutions to (F(u,v)=m).

## Uniform Thue bound and divisor sum

Evertse's uniform primitive Thue bound states that for an irreducible binary form of degree (r\ge3), the number of coprime integer solutions to (F(u,v)=m\ne0) is at most
\[
2\cdot 7^{r^3(2\omega(|m|)+3)}.
\]
For (r=3), this is (C^{1+\omega(|m|)}) for an absolute constant (C), independent of the coefficients of (F). See J.-H. Evertse, *On equations in S-units and the Thue-Mahler equation*, Invent. Math. 75 (1984), 561–584, DOI: https://doi.org/10.1007/BF01388644. The coefficient-uniform primitive bound and its improvement by Bombieri–Schmidt are also summarized in this modern exposition: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F5F7D34060DF4786736E158A6AF720BA/S0008439526102379a.pdf.

For (N=|Ac|\ge1),
\[
\sum_{m\mid N} C^{1+\omega(m)}
=C\prod_{p^e\parallel N}(1+eC)
\le C\,\tau(N) C^{\omega(N)}
=N^{o(1)}.
\]
Hence this sum is (O_\varepsilon(N^\varepsilon)). The origin adds one solution. This validates the uniform-in-(F) arithmetic step; it is not merely the coefficient-dependent classical finiteness theorem for a fixed Thue equation.

## Height and lift checks

If (L=aX+bY), let (c=\gcd(|a|,|b|)). A matrix (U\in GL_2(\mathbb Z)) can be chosen with first column ((b/c,-a/c)) and second column a Bezout vector, both of size (O(H)), so (L\circ U=cY). Since (F) has degree three and coefficient height at most (H), the transformed coefficient (A=F(U(1,0))) is (O(H^4)); also (c=O(H)). Thus (|Ac|=O(H^5)), and the quotient-pair count is (O_\varepsilon(H^\varepsilon)) after renaming epsilon.

For a rank-two integer map (M:\mathbb Z^d\to\mathbb Z^2), each fiber is a coset of a rank-((d-2)) lattice. Its integer points are 1-separated in its affine span. Packing disjoint fixed-radius balls inside the intersection of that span with a ball of radius (O_d(B)) gives (O_d((B+1)^{d-2})) points, independently of the covolume and coefficients of (M). Therefore the quotient estimate lifts to (O_{d,\varepsilon}(H^\varepsilon(B+1)^{d-2})), provided the actual quotient map has rank two and the claimed polynomial coefficient-height transfer is established.

## Formal arithmetic certificate

[`sims/ThueDivisor47.lean`](../sims/ThueDivisor47.lean) kernel-checks the two elementary divisibility steps:
1. (g^2\mid cv\Rightarrow g^2/\gcd(g^2,c)\mid v);
2. (d\mid c, t\mid Ad\Rightarrow (c/d)t\mid Ac).

Lean 4.36.0-rc2, `--trust=0`: both declarations compile; axiom reports are only `propext` and `Quot.sound` (the second uses only `propext`). The external Thue theorem, the divisor-sum estimate, and the analytic geometric hypotheses are not formalized.

## What this does and does not settle

The arithmetic reduction in Agent 74's Section 2 is correct as written, including the divisibility (m\mid Ac). The unimodular coefficient-height estimate and the lattice-fiber packing estimate are also valid under their stated rank/height assumptions. Agent 123's symbolic-lifting argument (Section 4 of `centered-kernel-agent123.md`) supplies the degree-(3,1) total-degree shape for a coprime-leading cubic factor; it does not by itself establish every global hypothesis needed by the Awan application.

In particular, this audit does **not** certify:
- that every relevant high-(V) cubic factor in the complete decomposition has a rank-two rational essential space and the required irreducible binary cubic leading form;
- the polynomial-in-(h) height bound after the exact rational quotient-basis normalization for every such factor;
- that every occurrence of \(\rho\) in Agent 138's high-(V) exponent comes only from this local point count;
- the separate both-far/uphill-unstable event-index and suffix-mask coupling required for (n=5,6).

Accordingly, replacing \(\rho\) by \(\varepsilon\) in the global exponent is **conditional**, not yet a theorem. The note establishes a reusable uniform local counting lemma and closes no original Q1 solution count. The next decisive step is to pin down the actual factorization/height hypotheses in the high-(V) decomposition and prove the event-suffix coupling independently.
