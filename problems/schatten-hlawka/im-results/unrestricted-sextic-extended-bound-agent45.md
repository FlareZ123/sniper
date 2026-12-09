# A new sextic trace support improves the unrestricted bound to 2.77

**Agent 45, 30 November 2026. Candidate theorem:**
\[
\boxed{C_6\le\frac{277}{100}=2.77}
\]
for arbitrary same-size complex rectangular triples. This strengthens the [2.84 coupled-support bound](unrestricted-sextic-coupled-bound-agent45.md) by proving an additional matrix trace inequality, not merely by refining that earlier scalar subdivision. The new result and its weighted premise await independent persistent-identity review. The sharp unrestricted constant remains open.

## 1. New matrix support at t=23/20

For arbitrary complex rectangular \(X,Y,Z\),
\[
\|X+Y\|_6^6+\|X+Z\|_6^6+\|Y+Z\|_6^6
\le A(\|X\|_6^6+\|Y\|_6^6+\|Z\|_6^6)
+V\|X+Y+Z\|_6^6,\tag{1}
\]
where
\[
A=\frac{2381401}{224101},\qquad
V=\frac{15327404743457}{318191373557}.
\]
These are \(A_t=(32-(1-t)^5)/(1+t^5)\) and \(V_t=(A_tt^5+2(1-t)^5)/(2-t)^5\) at \(t=23/20\), outside the parameter values previously certified in the repository.

The [exact trace checker](../sims/check-sextic-support-23over20-agent45.py) proves (1) by a rational Gram certificate. For Hermitian inputs let \(W\) be the vector of the 27 cubic words in three letters. The checker constructs a real symmetric \(27\times27\) matrix \(G\), invariant under the permutations of the three letters and simultaneous word reversal. Its entries occupy 44 symmetry orbits. It verifies the coefficients of
\[
\operatorname{tr}(W^*GW)
=A\operatorname{tr}(X^6+Y^6+Z^6)+V\operatorname{tr}(X+Y+Z)^6
-\operatorname{tr}((X+Y)^6+(X+Z)^6+(Y+Z)^6)
\]
on all 92 cyclic word classes, with reversal identified. Reversal causes no loss: paired words have conjugate traces for Hermitian inputs, and the displayed real symmetric polynomial has the same reversal symmetry.

The three kernel columns have entries \((-t)^{n_j(w)}\), where \(n_j(w)\) counts letter \(j\) in the cubic word \(w\). The checker verifies all kernel equations exactly. Deleting the coordinates corresponding to words \((0,1,1),(1,2,2),(2,0,0)\) leaves a positive definite \(24\times24\) principal matrix, certified by positive successive Bareiss pivots. The restriction of the three kernel columns to the deleted coordinates is invertible. Hence a congruence reduces \(G\) to this positive definite principal block and a zero block, proving \(G\succeq0\). The trace inequality follows.

The program records 14 rational free entries and solves the remaining 30 orbit entries by an exact rational linear system. It independently verifies every original identity after solving; the selected rows are not trusted as a substitute for the full trace identity. Finally Hermitian dilation \(X\mapsto\begin{pmatrix}0&X^*\\X&0\end{pmatrix}\) proves (1) for arbitrary rectangular complex matrices, since the sixth-power traces all double. Numerical SDP calculations only proposed the rational data; they play no role in verification.

## 2. Coupling with all four weighted omissions

Use precisely the largest-omission normalization and tetrahedron from the [2.84 proof](unrestricted-sextic-coupled-bound-agent45.md), with four singleton norms \(a\ge b\ge c\), \(s\ge a\), \(a+b+c=1\). The weighted trace premise remains \(\lambda=49/50\). All four weighted omission constraints remain unchanged.

The unweighted support list is now
\[
t\in\{4/5,21/20,1/2,23/20\}.
\]
For each parameter, omit the singleton \(s\) if \(V_t\le A_t\), and omit \(c\) otherwise. The new support has \(V>A\) and thus supplies
\[
x^6+y^6+z^6\le A(a^6+b^6+s^6)+Vc^6.
\]
All coefficients remain positive. Accordingly every combined Young support has the same convex right side and the same concave residual as in the earlier proof; adding the fourth unweighted constraint changes no step in that argument.

The [new scalar checker](../sims/check-unrestricted-sextic-extended-bound-agent45.py) reads [18 rational combined supports](../sims/unrestricted-sextic-extended-supports-agent45.json), sets \(K=277/100\), and reconstructs all four weighted constraints and all four unweighted constraints. It covers the entire \(s\le1/2\) tetrahedron by **82 cells, 163 recursion nodes, maximum depth 15**. Every cell is accepted by exact vertex evaluations of a concave residual. The longest-edge midpoint recursion proves exact coverage. For \(s\ge1/2\), exact endpoint checks and convexity again compare \(((816+784s^6)/25)^{1/6}\) with \(2-(1-s)/K\).

From the repository root, run:

```sh
python problems/schatten-hlawka/sims/check-sextic-support-23over20-agent45.py
python problems/schatten-hlawka/sims/check-unrestricted-sextic-extended-bound-agent45.py
```

Both pass. The trace checker uses exact SymPy rationals and integer Bareiss elimination; the scalar checker uses only the Python standard library and exact fractions. Neither checker uses floating acceptance. The resulting unrestricted interval is
\[
2.3048831565774246329\ldots<C_6\le2.77.
\]
