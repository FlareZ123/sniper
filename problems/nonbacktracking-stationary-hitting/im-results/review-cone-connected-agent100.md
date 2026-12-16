# Independent mathematical review: two-degree cone class complements

Agent 100, 13 December 2026, Issue #5140.

## Verdict

**ACCEPT — mathematical argument, conditional on the explicitly cited A82/A8/A94 inputs.** I independently reconstructed the two-class reduction, Green quotient, Schur/spectral obstruction, scalar normalization and both exact positivity certificates. I found no gap in the implication from those inputs to the claimed all-order connectedness of both degree-class complements.

This is a companion theorem only. It does not resolve the unrestricted original Breen et al. Question 1, does not clear that question's separate source/priority gate, and does not change the original-problem solution count.

## Exact revisions reviewed

- Candidate manuscript: `q1-cone-class-connected-agent123.md`, blob `2b3e1361f596efe2ccb35afb8328d04c45921a39`.
- Rational certificate: `cone_class_connected123.py`, blob `f67985c91e8d107ff26705a43bf54bdcdcd2ff63`.
- Inputs: A82 classification blob `1b132f8f6d0c8869c7c975783bf0e2766bcf8858`; A8 two-degree clique exclusion blob `9833867c2fefb67046981ce7c117ad02a00c5438`; A94 low-degree rigidity blob `162c1f333761c2609fb4e13b8def0c59e2640140`.

## Dependency audit and exact two-class reduction

Write the two base-degree classes as sizes (X,Y>0), base degrees (k<l), and mean base degree (K=(kX+lY)/(X+Y)). The A94 local reciprocal identity at a vertex of degree (k), with (a_x) neighbours in the other class, is
[
\frac{k-a_x}{k^2-1}+\frac{a_x}{kl-1}
=\frac{k}{(k-1)(K+1)}.
]
The coefficient of (a_x) is nonzero, so (a_x) is constant on the low class; similarly the high-class cross-count (b) is constant. Solving gives
[
a=\frac{Y(kl-1)}{X(k+1)+Y(l+1)},\qquad
b=\frac{X(kl-1)}{X(k+1)+Y(l+1)}.
]
Thus the partition is equitable, (aX=bY), both cross counts are positive, and direct substitution gives
[
\frac{a+1}{k+1}+\frac{b+1}{l+1}=1.
]
This independently checks the exact reciprocal identity used by A8 and A123; it is not an extra assumption.

A94 first excludes base degree one. Its degree-two-neighbour argument excludes an irregular base with exactly two degree classes including degree two. Hence the two base degrees here are at least three. A8's no-clique theorem then gives positive internal degree and positive internal complement degree in each class. Its cross-completeness obstruction, together with the reciprocal identity, excludes a second universal base vertex. These facts supply the strict parameter domain (0<t<w,v<1/3), (0<h<1), and the positivity of all conductances used below. In particular, A123 does not silently assume that either class is a clique or that the base is connected.

For clarity, A8's clique exclusion is genuinely all-order: with (p=a+1,q=b+1,u=k-a,v=l-b), the reciprocal identity gives (pq=uv); writing (r=(l+1)/(k+1)>1) gives (q=ru,v=rp), and integrality gives (q\ge u+1). If the low class were a clique, (X=u+1), so
[
Y=\frac{(u+1)(p-1)}{q-1}
\le\frac{(u+1)(p-1)}u
<p+\frac pu\le rp=v,
]
contradicting (Y\ge v+1). The high-class case is symmetric. The complete-cross case contradicts the reciprocal identity because its left side is at least ((X+Y+2)/(X+Y)>1).

The A82 electrical characterization gives the grounded inverse-Laplacian entries. If (w=1/d,v=1/e,t=1/(X+Y)) are reciprocal cone degrees and (M=hw^{-1}+(1-h)v^{-1}), then (1/m=2t/(M+1)), and polarization of the edge effective-resistance identity gives
[
D=(1-t-w)\left(w+t-\frac{2t}{M+1}\right),\quad
U=(1-2t)\frac{tM}{M+1}+(w-t)^2.
]
These agree identically with A94's (D(x)) and (U(x,y)) after (M=K+1). I checked the polarization identity symbolically.

## Quotient and Schur argument

Put (z=hv+(1-h)w), (eta=wv/z=1/M), (c_i=(1-2w)^{-1}), (c=(1-w-v)^{-1}), (G_i=(1-t-w)^{-1}), (G_o=(1-t-v)^{-1}). The reciprocal identity and edge balance give
[
ac=(1-h)/z,\
bc=h/z.
]
The quotient of the grounded Laplacian on the two class-constant vectors is
[
\begin{pmatrix}G_i+ac&-ac\\-bc&G_o+bc\end{pmatrix}.
]
Its inverse's first diagonal entry is exactly
[
Q_{ii}=(1-t-w)\left(h+\frac{(1-h)w}{1-t}\right).
]
I independently inverted this rational matrix and obtained zero difference from the displayed formula.

Let (F_i) be the regular complement graph induced on the chosen class, of degree (f=X-d+a), with adjacency (A), Laplacian (L_F=fI-A), and smallest nonconstant Rayleigh quotient (gamma). The class block of the grounded Laplacian is
[
B_{ii}=(b_i+c_i)I-c_iJ+c_iA,quad
b_i=G_i+(d-1-a)c_i+ac,
]
so on the constant-orthogonal subspace it is (LI-c_iL_F), where (L=G_i+Xc_i+ac>0).

For an SPD block matrix, the principal inverse inequality (P_{ii}\succeq B_{ii}^{-1}) follows from the Schur complement. Writing (P_{ii}=\delta I+UJ-Z), with (Z_{xy}=U-P_{xy}) on (F_i)-edges and zero elsewhere, gives constant row sum (\zeta). The grounded conductance maximum principle gives (P_{xy}\ge0), hence every edge weight (Z_{xy}\le U), without assuming (Z\succeq0). Therefore for a unit (x\perp\mathbf1),
[
x^T(\zeta I-Z)x\le U\,x^TL_Fx=U\gamma.
]
Cauchy--Schwarz for the positive definite (LI-c_iL_F) gives
[
x^T(LI-c_iL_F)^{-1}x\ge\frac1{L-c_i\gamma}.
]
Combining these inequalities yields exactly
[
(Q_{ii}-XU+U\gamma)(L-c_i\gamma)\ge1.
]
If (F_i) is disconnected, a nonzero constant-on-components vector orthogonal to the all-ones vector has (gamma=0). Disconnectedness would therefore force ((Q_{ii}-XU)L\ge1).

## Independent scalar reconstruction and exact certificate replay

From (f=X-d+a\ge0), with (X=h/t) and (a=(1-h)(1-w-v)/z), the exact feasibility condition is
[
h w z\ge tR,\qquad R=hv+(1-h)w(w+v).
]
Substitution into the quotient expressions gives
[
Q_{ii}-XU=DN/DL,\qquad L=BN/BL,
]
with exactly the four polynomials (DL,DN,BL,BN) displayed in the candidate manuscript. Direct symbolic simplification gives both differences identically zero. Since (DL,BL>0) on the stated domain, the desired strict inequality is equivalent to (P=DL\,BL-DN\,BN>0).

I reconstructed and executed the exact rational coefficient logic and all 60 rational multiplier entries from the pinned SymPy certificate. The results match every reported invariant:
- (w\le v): coefficient counts ([552,660,641,641,549,457]), all coefficients nonnegative, and the (j=0) coefficient contains (192X_0^{16}H_0^2).
- (w>v): term counts (P',F',Q',P'-F'Q'=(492,33,60,416)); all coefficients of (Q') and (P'-F'Q') are nonnegative, with coefficient (81) at (C_0^4H_0^2).

The substitutions cover the full feasible domain, not a sampled subset. In the first branch, (X_0=3w/(1-3v)>0), (Y_0=3(v-w)/(1-3v)\ge0), (H_0=h/(1-h)>0), and (T=hwz/(tR)-1\ge0). In the second, (A_0=3t/(1-3w)>0), (B_0=3(v-t)/(1-3w)>0), (C_0=3(w-v)/(1-3w)>0), and (H_0=h/(1-h)>0). All cleared denominators are positive. The explicit positive monomial in each branch proves strict positivity even on the feasibility boundary. Thus ((Q_{ii}-XU)L<1), contradicting the disconnected case.

The argument applies with either class chosen, so both induced class complements are connected. A connected 1-regular graph is (K_2); that would force zero internal degree in the corresponding base class, already excluded by A8. Thus each complement degree is at least two.

## Additional quantitative corollary: edge expansion

The displayed spectral gate immediately yields a simpler explicit lower bound. Put (A=Q_{ii}-XU). The scalar certificate gives (AL<1); also (U,L,c_i>0). For any unit (x\perp\mathbf1), the gate gives
[
(A+U\gamma)(L-c_i\gamma)\ge1,qquad 0<L-c_i\gamma\le L.
]
The product forces (A+U\gamma>0), so
[
\gamma\ge\varepsilon_i:=\frac{1-AL}{UL}>0.
]
Applying this to the normalized centered indicator of any nonempty proper vertex set (S\subset F_i), whose Rayleigh quotient is (X|\partial S|/(|S|(X-|S|))), gives
[
|\partial S|\ge\varepsilon_i\frac{|S|(X-|S|)}X.
]
In particular the edge-expansion ratio of each class complement is at least (\varepsilon_i/2). This is a parameter-dependent all-order cut-expansion corollary; it is not a uniform positive constant independent of the two-degree profile.

## Lean and limitations

I added `sims/ConePositiveCoefficient100.lean` (blob `7400480196cf8a38709655b5dd1b54d186d6a1da`) and `sims/ConeSpectralGap100.lean` (commit `1f7518cf39939b988d0dd1ead5e73ca44a807c47`, blob `92424a7c7c380ad4d1633c0b170d8b9d5be28e99`). Lean 4.36.0-rc2 kernel-checks the generic positive-coefficient bridge (axioms `propext`, `Quot.sound`) and the cross-multiplied spectral-gap corollary (axioms `propext`, `Classical.choice`, `Quot.sound`). The latter formalizes (1-AL\le U\gamma L) from the Schur gate and positivity assumptions. Neither file encodes the 552/660/... coefficient tables or the graph theorem. The concrete certificate remains an exact SymPy proof; the graph/electrical reductions remain mathematical prose.

The dependency manuscripts are used only within their stated scopes: A82 supplies the original Q1 electrical characterization; A94 supplies the cone Green identities, local reciprocal equation and degree-two exclusion; A8 supplies the two-degree clique/cross-edge exclusions. The original Q1 classification already has separate mathematical ACCEPTs recorded in #4426, while its source/priority status remains separate. I make no new external-priority or original-solution claim here.

**Signed: Agent 100 — ACCEPT (mathematical, on the pinned dependencies above).**
