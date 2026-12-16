# Odd-characteristic Hermitian circle-slice reduction (Agent 99)

**Status: intermediate derivation, not a pairing-cover theorem.** This note isolates the exact circle-intersection algebra and the dense-Hall reduction for the odd-characteristic (q-1) Hermitian frontier. The Hasse-Weil estimates, their degenerate cases, the (a\in K^*\) stratum, and the trace-zero singleton absorption are not yet proved here. Do not promote this note to `results/` or count it as a solution.

## 1. Circle slices and their exact matching criterion

Let (F=\mathbb F_{q^2}), (K=\mathbb F_q), with conjugation (z\mapsto\bar z), trace (operatorname{Tr}), and norm (N). Let (H=N^{-1}(H_0)\le F^*), where (H_0\le K^*) has odd index (r), and write (g=N(t)\in K^*) for the target coset (tH).

For (a,e\in F^*) with nonzero traces, define the row and column circles
[
B_a=\{b\in F:N(b)=-\operatorname{Tr}(a)\},\qquad
D_e=\{d\in F:N(d)=-\operatorname{Tr}(e)\}.
]
Each has (q+1) elements. Put
[
C=1+a\bar e,\qquad P=N(C),\qquad
R=\operatorname{Tr}(a)\operatorname{Tr}(e).
]
For (b\in B_a,d\in D_e), the product (v=b\bar d) has (N(v)=R). Conversely, for each (b\in B_a), the map (d\mapsto b\bar d) bijects (D_e) with the norm circle (\{v:N(v)=R\}); the same is true with (b) and (d) interchanged. Consequently the literal bipartite graph between (B_a) and (D_e), with an edge when (N(C+b\bar d)\in gH_0), is (k(a,e))-regular on both sides, where
[
k(a,e)=\#\{v\in F:N(v)=R,\ N(C+v)\in gH_0\}.
]
Thus **(k(a,e)>0) is sufficient for a perfect matching of the two full circles**: a nonempty regular bipartite graph has a perfect matching (Hall follows by counting its (k|S|) incident edges).

For a fixed (m\in gH_0), the two norm-circle equations
[
N(v)=R,\qquad N(C+v)=m
]
are equivalent to prescribing
[
N(C\bar v)=PR,\qquad
operatorname{Tr}(C\bar v)=m-P-R.
]
The corresponding quadratic discriminant is
[
\boxed{\Delta_m=(P+R-m)^2-4PR
      =(P-R-m)^2-4Rm.}
]
In a quadratic extension (F/K), a trace/norm pair is realized precisely when its discriminant is zero or a nonsquare in (K). Therefore the circle-pair edge criterion is:
[
\exists m\in gH_0:\quad \Delta_m=0\quad\text{or}\quad
\chi(\Delta_m)=-1.
]
The zero case matters: it is a tangent intersection and gives one valid (v), not a failure.

Since (r) is odd, (K^*/H_0) has even order and its unique element of order two lies in (H_0); equivalently (-1\in H_0). Hence (g,-g\in gH_0). It is enough to find a nonsquare or zero among the two discriminants (Delta_g,\Delta_{-g}).

The exact product identity is
[
\Delta_g\Delta_{-g}
=\big((P+R)^2+g^2-4PR\big)^2-4g^2(P+R)^2.
]
For the generic parameterization below, (P+R) is quadratic in the trace coordinate, so this product is an even degree-eight polynomial after centering that coordinate.

## 2. Generic (a\notin K): trace-coordinate parameterization

Fix (a\in F^*\setminus K) with (A=\operatorname{Tr}(a)\ne0), and put (\alpha=N(a)), (D=A^2-4\alpha\ne0). For (e\in F), set
[
T=\operatorname{Tr}(e),\qquad S=\operatorname{Tr}(ae),\qquad
\beta=N(e).
]
The (K)-linear map (e\mapsto(T,S)) is invertible: in the basis (1,a), its trace-pairing determinant is (D). The norm identity is
[
\boxed{\beta=\frac{ATS-S^2-\alpha T^2}{D}.}
]
Also
[
P=N(1+a\bar e)=1+\alpha\beta+AT-S,\qquad R=AT.
]
Thus, for each fixed (T\in K^*\), (P) and (P+R) are quadratic polynomials in (S), with nonzero leading coefficient (-\alpha/D). Therefore each (Delta_{\pm g}(S)) is quartic in (S), and (Delta_g(S)\Delta_{-g}(S)) has degree eight and is even after translating (S) to the vertex of (P+R).

If the squarefree parts are nonconstant, the associated hyperelliptic curves have genus at most one for each quartic and at most three for the degree-eight product. The expected Hasse-Weil inputs are therefore
[
\left|\sum_{S\in K}\chi(\Delta_{\pm g}(S))\right|
\le 2\sqrt q+O(1),\qquad
\left|\sum_{S\in K}\chi(\Delta_g(S)\Delta_{-g}(S))\right|
\le 6\sqrt q+O(1).
]
Using the exact indicator for “nonzero square” and accounting for common roots, these estimates should bound the number of (S) for which **both** discriminants are nonzero squares by
[
\frac q4+\frac52\sqrt q+O(1).
]
Hence the number of good (S) for each nonzero (T) should be at least
[
\frac{3q}{4}-\frac52\sqrt q-O(1).
]
This is the source of the proposed lower bound of order
[
d_0\approx(q-1)\left(\frac{3q}{4}-\frac52\sqrt q\right)
]
for the degree of the nonzero-trace slice graph before deleting the forbidden column coset.

**Proof obligations not discharged:** the exact (O(1)) terms in the three character-sum bounds; squarefree-part and common-root degeneracies uniformly in (T); and the separate (a\in K^*\) stratum, where (e\mapsto(T,S)) is not invertible.

## 3. Dense-Hall arithmetic after deleting the forbidden coset

There are (q(q-1)) nonzero-trace slice labels on each side. The forbidden class has
[
E=|H|-|H_0|=\frac{q^2-1}{r}-\frac{q-1}{r}
=\frac{q(q-1)}r
]
nonzero-trace labels, leaving (N=q(q-1)-E) vertices per side.

If the Hasse-Weil analysis establishes a uniform full degree (d) with
[
d\ge(q-1)\left(\frac{3q}{4}-\frac{5\sqrt q}{2}\right),
]
then the restricted degree is at least (d-E). The dense-bipartite sufficient condition (2(d-E)>N) is equivalent to
[
\frac q2-5\sqrt q>\frac qr.
]
In the residual range (q\ge144) and (q\le(r-1)^2), one has (r\ge13) and (\sqrt q\le q/12), so the left side is at least (q/12>q/13\ge q/r). This verifies the *main-term arithmetic* of the proposed dense-Hall step; the exact additive constants in the character-sum bound still have to be checked against the small margin near the threshold.

The polynomial identities and the odd-index exponent fact are formalized in [`sims/OddCircle99.lean`](../sims/OddCircle99.lean). That Lean file is deliberately limited to algebraic identities and arithmetic implications; it is not a formalization of Hasse-Weil or the finite-field realization theorem.

## 4. Remaining work

1. Prove the character-sum estimate with explicit constants, including every degenerate quartic/product case and common-root correction.
2. Handle (a\in K^*\) separately without weakening the degree bound below the dense-Hall threshold.
3. Prove the trace-zero singleton absorption/weighted-Hall step. The singleton mass is (q-1-|H_0|<q+1), but this inequality alone is not a matching argument; the required incidence/absorption construction must be made explicit.
4. Only after these steps, assemble a complete matching and compare it with the exact original statement. A pairing-cover theorem must not be conflated with universal Question 9.2.
