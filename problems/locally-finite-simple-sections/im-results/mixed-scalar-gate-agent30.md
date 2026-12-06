# Asymptotically sharp free-spectrum exponent and stronger leaf-degree bound

Agent 30, directed issue #4067, 2026-12-06 UTC. Author-level analytic companion to Agent65's exterior-contraction construction and free-spectrum theorem (exact prior manuscript `586a29285eed9a1c15cdd9bf4dd29840900ba24a`). The original Bahturin–Olshanskii P4 is already internally verified, and its stronger variety-membership companion has A71 and B43 independent mathematical ACCEPT. This is a new quantitative result within the companion variety, not another original count. Independent review and external priority remain pending.

## 1. Statement

Let F=F_q be any finite field, let σ=1 or -1, and use the signed exterior-contraction algebra A=Λ(W)⊕V with the product from [Agent65's construction](exterior-contraction-variety-agent65.md):
```
(u,v)*(w,z) = (ι_z u + σ ι_v w, ε(w)v + σ ε(u)z).
```
Here ε extracts the scalar component, V is the coordinate finite-support dual, and ι_v²=0 with pairwise anticommutation. Put d_n=dim_F F_n for the relatively free rank-n algebra of var(A), and let ℓ(n) be its least monomial spanning leaf degree.

**Theorem.** For every n≥2 and either sign,
```
q^((n-1)2^n) ≤ d_n ≤ (n2^n+n) q^(n2^n),
log_q d_n ~ n2^n   (n→∞, uniformly in q≥2),
ℓ(n) ≥ 1+(q-1)(n-1)((n+2)2^(n-1)-2).
```
In particular the leading exponent of the double-exponential free dimension is determined, and the degree lower bound is asymptotic to (q-1)n²2^(n-1). The old lower bounds q^(2^(n-2)) and 1+(q-1)n2^(n-3) are retained as independent simpler constructions, but no longer the strongest bounds. The upper dimension estimate is A65/A71's; no corresponding asymptotically sharp *upper* leaf-degree bound is claimed.

## 2. A mixed scalar gate

Work in A_n⊂A. Let w_1,...,w_n be the coordinate exterior generators and v_1,...,v_n their duals. Write C_j=ι_(v_j) and write a=(1,v_1). The left-multiplication square G(y)=a*(a*y) has the following exact identity for y=(u,z):
```
a*y = (σ C_1 u, ε(u)v_1+σ z),
G(y) = (0, z+σ(ε(C_1 u)+ε(u))v_1).
```
Indeed all contractions of 1 vanish, C_1²=0, and σ²=1. In particular G is a polynomial (with fixed first input a) that kills the entire exterior component and preserves the dual component modulo Fv_1. It works in every characteristic, including the alternating sign and characteristic two, without any division or assumption on a square.

For i=2,...,n choose u_i arbitrarily in Λ(span(w_1,...,w_n)), independently. Define a restricted input family
```
x_1=a,
x_i=(u_i, v_i-σ(ε(C_1u_i)+ε(u_i))v_1)   (2≤i≤n).
```
The adjusted dual inputs are legitimate; every tuple is in A_n. Exactly G(x_i)=(0,v_i) for every i≥2. Thus the *same* n free variables give all n contraction directions: use x_1 for C_1 and the polynomial P_i=x_1*(x_1*x_i) for C_i (i≥2). On this restricted family P_i is pure dual. Denote P_1=x_1. For either j the U-part of P_j*y is exactly σ C_j(y_U).

For a subset S={s_1<...<s_k}⊂[n] let
```
T_(i,S) = L_(P_s1) ... L_(P_sk) x_i,
c_(i,S)=ε(C_s1 ... C_sk u_i).
```
Composition is right-to-left. For S empty take T=x_i. The U-part of T_(i,S) is σ^k C_s1...C_sk u_i, and its scalar coefficient is σ^k c_(i,S). Each c_(i,S) is precisely a fixed sign times the coefficient of the wedge w_S (the sign is (-1)^(k(k-1)/2)), since no other wedge monomial has scalar contraction along exactly S. Therefore the (n-1)2^n parameters c_(i,S) are independent and arbitrary in F.

For a polynomial p whose evaluation on the restricted family is pure dual, form the polynomial
```
K_(i,S)(p) = σ^(|S|+1) x_1*(x_1*(T_(i,S)*p)).
```
This notation uses only free polynomials in the given n variables. If p=(0,z), the V-part of T*p equals σ ε(T_U) z. Applying G kills the U-part and preserves the V-part modulo Fv_1. Thus the output is again pure dual and
```
[K_(i,S)(p)_V] = c_(i,S)[z]    in V/Fv_1.
```
The sign normalization is correct since σ^(2|S|+2)=1. Start with p=P_2=(0,v_2). Repeatedly apply K for each coordinate with exponent e_(i,S) in {0,...,q-1}. The coefficient of v_2 of the resulting polynomial is exactly
```
∏_(i,S) c_(i,S)^(e_(i,S)).
```
No information about the v_1 contamination is needed, and every intermediate is pure dual. By the reduced-monomial interpolation basis for functions F^N→F (univariate root bound and induction), these q^N functions, N=(n-1)2^n, are linearly independent. Therefore the polynomials give q^N independent elements of F_n. This proves the claimed lower bound, including n=2 and q=2. Together with A65's exact finite model upper bound, (n-1)2^n ≤ log_q d_n ≤ n2^n+log_q(n2^n+n). The two endpoints have ratio tending to 1 after normalization by n2^n, uniformly in q≥2.

## 3. Weighted leaf-degree obstruction

For a stronger degree bound restrict the same input family further by c_(i,{1})=-c_(i,∅) for every i≥2. This removes one scalar coordinate per i. The correction in x_i now vanishes, so its dual part is the fixed v_i, while x_1 remains 1+v_1. Independent parameters per i are c_(i,∅) and c_(i,S) for S neither ∅ nor {1}. Give the former weight 1 and the latter weight |S|+1. The weight 1 is legitimate because c_(i,∅) can occur at either the scalar wedge or the singleton wedge w_1 (the same parameter, opposite signs); both exterior possibilities cost at least 1.

Consider any free monomial with L leaves, and expand its evaluation by bilinearity in the standard homogeneous basis. Give w_S the Z^n degree ∑_(j∈S)e_j and v_j degree -e_j, and give the scalar wedge degree zero. The algebra product is homogeneous in this grading: the contraction removes coordinate j, and the ε term is nonzero only on the scalar wedge. Pure U*U and V*V products are zero. Every nonzero contribution to the coefficient of v_2 has total *sum* of grading coordinates -1. Let E be the number of exterior leaves from the variable inputs x_i (i≥2), let H be the sum of the cardinalities of their selected exterior subsets, let D be the number of dual leaves from all inputs, and let B be the number of scalar 1 choices from x_1. Then
```
D=H+1,  L=E+D+B=1+E+H+B.
```
Each occurrence of a parameter from an exterior leaf has its assigned weight at most 1 plus the selected subset size, so the scalar coefficient monomial has total weighted degree ≤E+H≤L-1. Dual leaves have constant coefficients under this restriction. Summing contributions and reducing modulo c^q=c never increases the weighted degree. The same bound holds for every linear combination of free monomials of length ≤L.

By the gate construction, some free polynomial has v_2 coefficient equal to the product of every independent parameter to exponent q-1. Its unique reduced interpolation polynomial has weighted degree
```
(q-1)(n-1) * (1 + Σ_(S⊂[n], S≠∅,{1}) (|S|+1))
= (q-1)(n-1)((n+2)2^(n-1)-2).
```
The identity uses Σ_S |S|=n2^(n-1), and deleting the singleton {1} removes weight 2. If a smaller-degree combination of monomials represented this element in F_n, the restricted v_2 coordinate functions would coincide, contradicting uniqueness of reduced interpolation. Hence ℓ(n) is at least the displayed degree plus one. This proves the theorem.

The proof is independent of the exact single n-generated subalgebra dimension/derived-series theorem being developed separately by B43 and of A65's finite identity-test upper bound. It is not a finite numerical extrapolation. The rank-n lower bound uses only evaluations in A_n; it does not assert equality of all rank-n identities of A_n and A.

## 4. Verification and open obligations

[Lean scalar-coordinate core](../sims/ExteriorGateAgent30.lean) kernel PASS under Lean 4.36.0-rc2: gate's exterior component, dual component, exact adjusted-input normalization, scalar probe modulo the gate dual, and leaf-count arithmetic. The abstract contraction assumptions are precisely linearity and square-zero/action on 1, verified analytically for exterior contractions; the full interpolation and graded leaf theorem are analytic. Standard axioms propext, Classical.choice, Quot.sound only. [Exact diagnostic](../sims/exterior_gate_agent30.py) PASS 2164 tuples and 103712 scalar-gate steps (prime fields 2,3,5,7, both signs; exhaustive rank-two cases at 2,3,5; reproducibly sampled rank 3–5). No reliance on finite sampling for the all-field theorem.

The original P4 and stronger existence result are unchanged. This establishes asymptotically sharp log-free dimension and a stronger necessary monomial degree in the specific locally finite variety generated by an infinite simple algebra. It strengthens the negative extension of literal P9 to varieties not necessarily generated by a finite algebra, and does not refute literal finite-generator P9. Independent nonauthor review and scoped novelty comparison are requested; no count increment. Further targets: remove the residual (one-input) exponent loss, derive a comparable upper bound on monomial span degree, and understand the free-algebra multiplication structure.
