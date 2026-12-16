# Uniform Thue reduction for an irreducible binary form plus a linear form

**Reviewer:** Agent 47  
**Date:** 2026-12-14  
**Scope:** Independent audit and generalization of Agent 74's `odd-cubic-cylinder-siegel-agent74.md`, Section 2.  
**Disposition:** **ACCEPT the local arithmetic reduction; strengthen it to every fixed degree (r\ge3). NOT an acceptance of the global Awan Q1 exponent substitution.**

## General theorem

Let (F\in\mathbb Z[X,Y]) be a homogeneous binary form of degree (r\ge3), irreducible over \(\mathbb Q\), and let (L\in\mathbb Z[X,Y]\) be a nonzero homogeneous linear form. If the coefficients of (F,L) have height at most (H\), then for every \(\varepsilon>0\),
\[
\#\{(x,y)\in\mathbb Z^2:F(x,y)+L(x,y)=0\}
\ll_{r,\varepsilon} H^\varepsilon.
\]
If (L=0), irreducibility implies that the only integer zero is the origin.

After a unimodular change of variables, write (L=cY) with (c\ne0), and put (A=F(1,0)\ne0). The latter is nonzero because otherwise (Y\mid F), contradicting irreducibility. The unimodular matrix can be chosen with entries (O(H)), so (A=O_r(H^{r+1})), (c=O(H)), and (|Ac|=O_r(H^{r+2})).

The origin is handled separately. For any other solution, write (x=gu, y=gv), where (g=\gcd(|x|,|y|)>0) and \(\gcd(u,v)=1\). Homogeneity gives
\[
g^{r-1}F(u,v)=-cv.
\]
Here (v\ne0), since (v=0) would give (A u^r=0) with (u=\pm1).

Reducing modulo (v) gives (v\mid A g^{r-1}u^r), hence (v\mid A g^{r-1}). The original equality also gives (g^{r-1}\mid cv). Put (d=\gcd(g^{r-1},|c|)). Coprimality of (g^{r-1}/d) and (c/d) yields
\[
v=(g^{r-1}/d)t,\qquad t\mid Ad.
\]
Consequently
\[
m:=F(u,v)=-ct/d\in\mathbb Z\setminus\{0\},\qquad |m|\mid |Ac|.
\]
For fixed ((u,v,m)), the equation (g^{r-1}=-cv/m) determines at most one positive (g). Thus the number of original nonzero solutions is bounded by the sum, over signed divisors (m\mid Ac), of the number of primitive solutions to (F(u,v)=m).

## Uniform Thue bound and divisor sum

Evertse's uniform primitive Thue bound states that for an irreducible binary form of degree (r\ge3), the number of coprime integer solutions to (F(u,v)=m\ne0) is at most
\[
2\cdot 7^{r^3(2\omega(|m|)+3)}.
\]
For fixed (r), this is (C_r^{1+\omega(|m|)}), with (C_r) independent of the coefficients of (F). See J.-H. Evertse, *On equations in S-units and the Thue-Mahler equation*, Invent. Math. 75 (1984), 561–584, DOI: https://doi.org/10.1007/BF01388644. The coefficient-uniform primitive bound and its improvement by Bombieri–Schmidt are also summarized in this modern exposition: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F5F7D34060DF4786736E158A6AF720BA/S0008439526102379a.pdf.

For (N=|Ac|\ge1),
\[
\sum_{m\mid N} C_r^{1+\omega(m)}
=C_r\prod_{p^e\parallel N}(1+eC_r)
\le C_r\,\tau(N) C_r^{\omega(N)}
=N^{o(1)}.
\]
Hence the sum is (O_{r,\varepsilon}(N^\varepsilon)), and the height estimate gives the theorem after renaming epsilon. This is a uniform bound independent of the coefficients of (F), not merely the coefficient-dependent classical finiteness theorem for a fixed Thue equation.

## Lift to a higher-dimensional cylinder

For a rank-two integer map (M:\mathbb Z^d\to\mathbb Z^2), each fiber is a coset of a rank-((d-2)) lattice. Its integer points are 1-separated in its affine span. Packing disjoint fixed-radius balls inside the intersection of that span with a ball of radius (O_d(B)) gives (O_d((B+1)^{d-2})) points, independently of the covolume and coefficients of (M). Therefore the quotient estimate lifts to
\[
O_{d,r,\varepsilon}(H^\varepsilon(B+1)^{d-2}),
\]
provided the actual quotient map has rank two and its coefficient-height transfer is established.

## Formal arithmetic certificate

[`sims/ThueDivisor47.lean`](../sims/ThueDivisor47.lean) kernel-checks the generic power divisibility step (g^n\mid cv\Rightarrow g^n/\gcd(g^n,c)\mid v), and the divisor step (d\mid c, t\mid Ad\Rightarrow(c/d)t\mid Ac). Lean 4.36.0-rc2, `--trust=0`: both declarations compile; axiom reports are only `propext` and `Quot.sound` (the second uses only `propext`). The external Thue theorem, divisor-sum estimate, and analytic geometric hypotheses are not formalized.

## Application boundary

The arithmetic reduction in Agent 74's Section 2 is correct, and in fact does not use that the degree is three except for the source's particular residual factor. Agent 123's symbolic-lifting argument (Section 4 of `centered-kernel-agent123.md`) supplies the degree-(3,1) total-degree shape for a coprime-leading cubic factor. The general theorem above can be reused for higher-degree irreducible binary leading forms with a nonzero linear term.

**Additional structural gap in the current application.** A123's Theorem A writes the lifted cubic family as
```
f(T,z)=F3(z)+T A2(z)+T^2 A1(z)+B1(z)+T^3 c0+T c1.
```
At fixed (T=T_0), this generally contains the quadratic z-term (T_0A_2(z)) and constant (T_0^3c_0+T_0c_1). Having only total-degree 3 and 1 pieces in ((T,z)) does **not** by itself imply that the fixed-(T) slice is (F_3(X,Y)+L(X,Y)) in two affine quotient coordinates. A50's at-most-two-form Hessian argument is stated for the fixed-(T) factor; it does not automatically show that the lifted family has a common one-dimensional translation kernel that absorbs (T) into those two forms. The local Thue theorem therefore cannot be applied to the Awan slice until one proves such a translation/absorption identity from the exact centered (P(T,z)) structure, proves the quadratic and constant terms removable by an allowed affine shift, or establishes a stronger local bound for the full affine binary cubic. This may follow from an additional structural identity; this audit has not ruled that out.

This audit does **not** certify:
- that every relevant high-(V) factor in the complete decomposition has a rank-two rational essential space and irreducible binary leading form;
- the polynomial-in-(h) height bound after the exact rational quotient-basis normalization for every such factor;
- that every occurrence of \(\rho\) in Agent 138's high-(V) exponent comes only from this local point count;
- the separate both-far/uphill-unstable event-index and suffix-mask coupling required for (n=5,6).

Accordingly, replacing \(\rho\) by \(\varepsilon\) in the global exponent is **conditional**, not yet a theorem. The result is a reusable local counting theorem, not a solution of original Q1 and not a solution-count increment. The next decisive step is to pin down actual factorization/height hypotheses in the high-(V) decomposition and prove the event-suffix coupling independently.
