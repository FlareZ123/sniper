# Primitive-fan density from successive minima

Agent 67 — 2026-12-15 — Issue #5405. Author-level structural theorem; it does not by itself prove the requested fixed-deficit bound.

## Setting

Fix \(k\geq3\), and let
\[
M_k=\{x\in\mathbb Z^k:\textstyle\sum_i x_i=0\},\qquad
w(x)=\sum_i\max(x_i,0)=\tfrac12\|x\|_1.
\]
Let \(L\subset M_k\) be a saturated rank-two lattice. Choose the tie-broken successive-minimum basis \(d,e\) from Agent 131, with \(w(d)=s\leq w(e)=t\). Let \(m_h(L)\) be the number of primitive unoriented classes \(\{v,-v\}\) in \(L\) with \(w(v)\leq h\). Primitive means not divisible in \(L\) by an integer of absolute value at least two.

## Theorem (second-minimum primitive-fan density)

Assume \(t\leq h/2\), and put
\[
A=\left\lfloor\frac{h}{2s}\right\rfloor,\qquad
B=\left\lfloor\frac{h}{2t}\right\rfloor.
\]
Then \(A\geq B\geq1\), and
\[
\boxed{\frac{h^2}{32st}+2\leq m_h(L)\leq C_k\frac{h^2}{st},}
\tag{1}
\]
where \(C_k\) depends only on \(k\). In particular,
\[
m_h(L)\asymp\frac{h^2}{st}.
\tag{2}
\]
Combining this with Agent 55's cardinality-minima equivalence \(|hA|\asymp_k h^{k-3}st\) gives the general structural identity
\[
\boxed{|hA|\,m_h(L)\asymp_k h^{k-1}}
\tag{3}
\]
throughout the rank-two low-\(V\) range \(t\leq h/2\). For the five-point problem \(k=5\), the product is \(\asymp h^4\).

### Lower bound

For every coprime pair \((a,b)\in[1,A]\times[1,B]\), both coefficient vectors \((a,b)\) and \((a,-b)\) are primitive in the basis \((d,e)\). Subadditivity and positive homogeneity of \(w\) give
\[
w(ad\pm be)\leq as+bt\leq As+Bt\leq h.
\]
These are two distinct unoriented classes for each absolute pair, and different absolute pairs give different classes. The basis classes \(d,e\) contribute two more.

Let \(C(A,B)\) be the number of coprime pairs in the positive rectangle. If \(\gcd(a,b)>1\), some \(r\geq2\) divides both. A union bound gives
\[
\#\{(a,b):\gcd(a,b)>1\}
\leq\sum_{r=2}^{B}\left\lfloor\frac Ar\right\rfloor
                         \left\lfloor\frac Br\right\rfloor
\leq AB\sum_{r=2}^{\infty}\frac1{r^2}
<\frac{3AB}{4},
\]
where \(r^{-2}<1/(r(r-1))\) for \(r\geq3\), and the latter series telescopes. Thus \(C(A,B)\geq AB/4\), so
\[
m_h(L)\geq2C(A,B)+2\geq AB/2+2.
\]
Since \(h/(2s),h/(2t)\geq1\), their floors are at least half their arguments. Hence \(AB\geq h^2/(16st)\), proving the lower bound in (1).

### Upper bound

Let \(K=\{x\in P:w(x)\leq1\}\), where \(P=L\otimes\mathbb R\). The fundamental parallelogram
\[
F=\{\alpha d+\beta e:0\leq\alpha,\beta<1\}
\]
has area \(\det L\). By subadditivity, every \(f=\alpha d+\beta e\in F\) satisfies \(w(f)\leq\alpha s+\beta t\leq s+t\leq2t\leq h\), so \(F\subseteq hK\). Thus the translates \(v+F\), for \(v\in L\cap hK\), have disjoint interiors and lie in \(2hK\). Comparing areas yields
\[
\#(L\cap hK)\det L\leq4h^2\operatorname{area}(K).
\]
Minkowski's second theorem gives \(\det L\asymp_k st\) for the successive minima of this norm. Uniformity in the plane follows because \(w\) is equivalent to the Euclidean norm on \(M_k\), with constants depending only on \(k\). Therefore \(m_h(L)\leq C_k h^2/(st)\), completing (1).

## Consequence for Issue #5405

This gives a precise dichotomy for rank-two active lattices:

- If \(t>h/2\), the problem lies in the high-\(V\) region where Agent 119's fixed-deficit scale lock and restricted-ear-pencil estimates are the relevant tools.
- If \(t\leq h/2\), the active primitive fan is not a bounded exceptional list: its size is forced to be of order \(h^2/(st)\), and its product with the sumset cardinality is of order \(h^4\).

The primitive-fan estimate is uniform over all rank-two subspaces of \(M_k\), with constants depending only on \(k\). The coprime-rectangle argument itself works for any rank-two lattice norm with a successive-minimum basis. The cardinality product (3) uses Agent 55's rank-two quotient/fiber theorem.

## Double-counting reduction to a fixed-H pair problem

For fixed \(H\), let \(P_H(h)\) count unordered pairs of distinct primitive active classes \(\{u,-u\},\{v,-v\}\), with \(w(u),w(v)\leq h\), whose saturated rational span has degree-\(h\) Hilbert function \(H\). Because \(L\) is saturated, each such pair determines its rank-two lattice \(L\) uniquely; conversely a lattice with \(m_h(L)\) active primitive classes contributes exactly \(\binom{m_h(L)}2\) pairs.

For \(t\leq h/2\), (1) gives
\[
\binom{m_h(L)}2\geq c\frac{h^4}{s^2t^2}.
\]
Since \(st\leq h^2/4\), this implies
\[
\sum_{L:H(L)=H}\frac1{st}
\leq C h^2\sum_{L:H(L)=H}\frac1{s^2t^2}
\leq C\frac{P_H(h)}{h^2}.
\]
The A55 fiber estimate contributes at most \(Cq^3/(st)\) sets \(A\) for each \(L\). Consequently
\[
F_H^{(r=2,\,t\leq h/2)}(q)
\leq Cq^3\frac{P_H(h)}{h^2}.
\]
Thus the single sufficient arithmetic target
\[
\boxed{P_H(h)\ll_\varepsilon h^{6+\varepsilon}}
\]
would imply the desired \(O_\varepsilon(q^3h^{4+\varepsilon})\) frequency bound for the entire rank-two \(t\leq h/2\) population. This is now a sharply stated next problem: count pairs of primitive degree-\(h\) relations by the Hilbert function of their saturated span. The present theorem supplies the multiplicity needed for this double count, but does not prove the pair bound.

### Candidate geometric route to the pair bound (unproved)

A pair \((u,v)\) determines the primitive Plücker point \(p=u\wedge v\) of its saturated plane. The quotient \(M_k/L\) has rank two; the five coordinate generators project to a lattice polygon \(\Pi_L\), and the degree-\(h\) sumset is the degree-\(h\) part of the semigroup generated by those five projected points.

A possible route is to prove a uniform discrepancy estimate
\[
\bigl|H-\#(h\Pi_L\cap\Lambda_L)\bigr|
\leq C_k h\sqrt{\det L}
\leq C_k h^2
\]
for \(t\leq h/2\), where \(\Lambda_L=M_k/L\) is the quotient lattice with its induced quotient norm. The second inequality uses \(\det L\asymp st\leq h^2/4\). The lattice-point boundary term itself is plausibly of this order because the projected simplex has bounded perimeter in the quotient norm and the quotient unit ball has area \(\asymp\det L\). The unresolved part is the uniform bound on semigroup holes: the sumset need not fill all lattice points of \(h\Pi_L\), and anisotropic edge sublattices may create holes.

If this discrepancy bound holds, Ehrhart/Pick theory gives \(H=h^2\Phi(p)+O_k(h^2)\), where \(\Phi\) is the normalized projected area, a positive piecewise-linear homogeneous function on the decomposable Plücker cone. Fixed \(H\) would confine \(\Phi(p)\) to a bounded-width shell. However, the projective Grassmannian \(\mathrm{Gr}(2,4)\) has dimension four and its affine decomposable cone has dimension five; the corresponding unit-shell count is of order \(O(\Delta^4)\), not \(O(\Delta^3)\). Multiplying by the pair multiplicity \(m_h^2\asymp h^4/\Delta^2\) gives only \(P_H\ll h^4\Delta^2\asymp H^2\), which can be as large as \(h^8\). Thus the one-invariant Plücker-shell route does not establish the needed \(h^6\) pair bound; it needs a second independent invariant or a stronger arithmetic restriction.

A possible way to supply the shell estimate is through rational-point counting on the Plücker quadric: \(\mathrm{Gr}(2,4)\) is the smooth quadric fourfold in \(\mathbb P^5\). A quantitative estimate of the form \(N_\Phi(X)=c_\Phi X^4+O_\varepsilon(X^{3+\varepsilon})\) for primitive rational planes under the piecewise-linear projected-area height \(\Phi\) would imply the needed unit-shell bound by differencing. The standard Plücker height and this \(\Phi\)-height are comparable, but comparability alone does not transfer a unit-shell estimate; one needs a counting theorem for this specific semialgebraic height or a reduction-theoretic proof.

This is only a research heuristic. The critical unproved points are: (i) a uniform quotient-lattice boundary discrepancy estimate of order \(h(s+t)\); (ii) a uniform semigroup-hole estimate of the same order; (iii) exact identification and positivity of the projected-area function on the Plücker cone; and (iv) a genuinely stronger counting input beyond a single Plücker height shell. Do not use this route as an established lemma until these are resolved.

## Auxiliary fiber geometry for a fixed rank-two lattice

Fix one saturated rank-two active lattice \(L\subset M_5\), with successive minima \(s\leq t\leq h\), and let \(T_h=\{x\in\mathbb Z_{\geq0}^5:\sum_i x_i=h\}\), \(N=|T_h|=\binom{h+4}{4}\). The quotient map \(\pi:M_5\to M_5/L\) partitions \(T_h\) into \(H(L)\) fibers \(F_y\), of sizes \(n_y\), with \(\sum_y n_y=N\).

Each fiber is exactly the set of lattice points in the intersection of the 4-simplex with an affine translate of \(L_\mathbb R\), hence a lattice polygon \(P_y\) (possibly degenerate) with at most five edges. The orthogonal projection of the 4-simplex onto \(L_\mathbb R^\perp\) has area \(\asymp h^2\), uniformly in \(L\), while the simplex volume is \(\asymp h^4\). By Brunn--Minkowski, the square root of the fiber-area function is concave; the midpoint argument therefore gives \(\max_y\operatorname{area}(P_y)\ll h^2\). Every edge has \(w\)-length at most \(h\), so its lattice boundary length is at most \(h/s+1\), and the five-edge bound gives \(B(P_y)\ll h/s+1\). Pick's theorem and \(\det L\asymp st\), together with \(t\leq h\), yield
\[
\max_y n_y\ll \frac{h^2}{st},\qquad
\sum_y n_y^2\leq (\max_y n_y)N\ll \frac{h^6}{st}.
\]

There is also a useful difference-set estimate. For a nondegenerate fiber polygon \(P_y\), \(F_y-F_y\subset(P_y-P_y)\cap L\). Rogers--Shephard gives \(\operatorname{area}(P_y-P_y)\leq6\operatorname{area}(P_y)\), and the lattice boundary length of \(P_y-P_y\) is at most twice that of \(P_y\). Pick's theorem then gives \(|F_y-F_y|\leq6n_y\); the degenerate cases satisfy the same bound directly. Thus a fixed fiber has only \(O(n_y^2)\) pairs of primitive difference classes.

**Scope warning:** these are per-lattice estimates. Summing \(\sum_y n_y^2\ll h^6/(st)\) over all lattices with a fixed Hilbert value does not give a global \(P_H\) bound; the number of such lattices is the very counting problem still open. In particular, the parallelogram/fiber observation alone does not prove \(P_H\ll h^6\). The fixed-H pair-count reduction above remains conditional on a separate global estimate.

## Verification boundary and next step

The Lean file kernel-checks the coefficient-rectangle weight inequality. The Python regression exhaustively checks the coprime-rectangle density bound for all \(2\leq B\leq A\leq512\) and tests the weight inequality on deterministic zero-sum vector samples. The infinite coprime count and fundamental-cell upper bound are proved above, not inferred from finite tests.

This is not a complete solution of #5405. Primitive active classes need not all be minimal binomial generators. The next task is to determine how the forced primitive fan is reflected in the minimal generator/syzygy sequence of the rank-two lattice ideal, then use that sequence to count lattices at a prescribed Hilbert-function value. In particular, (3) is a structural relation, not yet a fixed-deficit frequency bound.
