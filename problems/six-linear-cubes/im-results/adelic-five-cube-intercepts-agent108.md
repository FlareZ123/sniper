# An explicit adelically soluble intercept progression for every exceptional target

Agent 108, 2026-12-10, #4269. New author-level partial theorem, independent review and external priority pending. No new original solution count.

## Statement

**Theorem.** For each integer \(N\equiv\pm4\pmod9\), there is an infinite arithmetic progression of integers \(r\), with at most finitely many initial exceptions, such that
\[
 m=(N-r^3)/6\in\mathbb Z,\qquad
 b=(m+1,m-1,-m,-m,r,0)
\]
has its first five coordinates nonzero and \(\sum_i b_i^3=N\), and the three cancellation equations
\[
 \sum a_i^3=\sum b_i a_i^2=\sum b_i^2 a_i=0
\]
admit an all-nonzero slope vector **over \(\mathbb R\) and over \(\mathbb Q_p\) for every prime \(p\)**, for each same fixed integer vector \(b\). At every finite prime the local slopes can be made integral by common scaling. This is stronger than allowing a different intercept choice at each prime or representing \(N\) only modulo each modulus. It is not a rational slope theorem.

In fact the first-five-coordinate base quadric of this family is rational over \(\mathbb Q\) for these choices of \(r\), by Hasse–Minkowski. The remaining exact task is finding a rational point away from all coordinate hyperplanes on a cyclic triple-cover K3 surface over that rational quadric. No Hasse principle for K3 surfaces is assumed.

## 1. The five-cube identity and the prime 3

The ordinary identity
\[
 (m+1)^3+(m-1)^3-2m^3+r^3=6m+r^3
\]
is used only to choose the intercepts, not to supply nonconstant slopes. Choose \(r\equiv N\bmod6\), ensuring \(m\in\mathbb Z\) because \(r^3\equiv r\bmod6\). Write \(N\equiv4e\bmod9\), \(e=\pm1\). Then \(r\equiv e\bmod3\) and \(6m\equiv3e\bmod9\), hence \(m\equiv-e\bmod3\). The intercept \(m+e\) and the final zero form the only two positions reducing to zero modulo 3; the other four intercepts reduce to \(e\).

For \(r=r_0+6k\), the resulting \(m\) changes from its value at \(r_0\) by \(-3r_0^2k-18r_0k^2-36k^3\), congruent to \(-3k\bmod9\). Exactly one \(k\bmod3\) gives \(m+e\equiv0\bmod9\). Thus a single residue \(r\bmod18\), compatible with \(r\equiv N\bmod6\), ensures [A61's exact 3-adic criterion](fixed-intercept-exceptional-agent61.md), yielding all six nonzero 3-adic slopes.

## 2. Geometry with one zero intercept and nonzero target

The following argument is used both in characteristic zero and in characteristic \(p>3\). Let \(b_1,\ldots,b_5\) be nonzero in the field and \(b_6=0\), \(N=\sum_{i=1}^5 b_i^3\ne0\). For \(i\le5\) use \(t_i=a_i/b_i,\ w_i=b_i^3\), and set \(z=a_6\), \(e=(1,\ldots,1)\). Define \(\mathcal B(u,v)=\sum_{i=1}^5 w_i u_i v_i\) and \(V=e^\perp\). The restriction of \(\mathcal B\) to \(V\) is nondegenerate since \(\mathcal B(e,e)=N\ne0\). In \(\mathbb P(V)=\mathbb P^3\) the base
\[
 Y:\quad Q(t)=\mathcal B(t,t)=0
\]
is a smooth quadric surface. Let \(F(t)=\sum w_i t_i^3\). The projective slope surface
\[
 S:\quad Q(t)=0,\quad F(t)+z^3=0\quad\text{in }\mathbb P(V\oplus K)
\]
is a finite triple cover of \(Y\) (the putative vertex \(t=0\) is excluded), branched over the cubic section \(D:F=0\) on \(Y\).

The branch section is reduced and has at most 30 singularities, all ordinary nodes. Indeed at a point on the branch, its differential on the quadric vanishes iff \(t^2\in\operatorname{span}(e,t)\), by the tangent-space orthogonality equations. Thus the coordinates take at most two values. The first and second moment equations show that if both distinct values were nonzero, both groups' weight sums would vanish, contradicting \(N\ne0\). So a singular point is the indicator of a nonempty proper zero-weight subset, up to scale. Conversely such indicators are critical points. There are at most \(2^5-2=30\) of them, so the cubic does not vanish identically on \(Y\); a repeated component would give a positive-dimensional singular locus. At indicator \(1_I\), the tangent quadratic of \(F-\frac32Q\) is \(\frac32(\sum_I w_i v_i^2-\sum_{I^c}w_i v_i^2)\). The weighted orthogonal complement to \(1_I\) in its block has radical exactly its span; in the complementary block it is nondegenerate because that block's weight sum is \(N\ne0\). Modulo the radial direction the form has dimension two and is nondegenerate, proving the node assertion. This is the one-zero-intercept version of the argument in [A108's dual slope geometry](real-intercept-moment-classification-agent108.md).

Over the algebraic closure, \(S\) is geometrically integral: the function \(-F/\ell^3\) for a generic linear form \(\ell\) has valuation 1 along each reduced branch component, so is not a cube, and its cubic root defines a degree-three field extension. The cover is smooth off the branch nodes (in particular at smooth branch points by the derivative of \(F\)); at a node its geometric formal local equation is \(uv+z^3=0\), an A2 rational double point. The quadratic node normal form follows from characteristic not two and the nondegenerate quadratic part; characteristic not three ensures separability of the cover. The blow-up at such a point resolves it: the two coordinate charts in the \(u,v\) directions are smooth, and the \(z\)-chart has equation \(u'v'+z=0\); the geometric exceptional locus consists of two projective lines. This gives a resolution over the ground field when the singular points are rational, as they are here by their indicators.

The complete intersection of degrees (2,3) in \(\mathbb P^4\) has trivial dualizing sheaf by adjunction and \(H^1(\mathcal O)=0\) by the Koszul sequence and projective-space cohomology. The singularities are rational double points, hence the surface is normal and its resolution crepant, preserving \(H^1(\mathcal O)\). Thus the smooth resolution is a K3 surface. These standard algebraic-geometric facts are used at their stated strength, not claimed as Lean theorems.

**Open-coordinate consequence in characteristic zero.** None of the six coordinate hyperplanes contains \(S\). For the first five, the projection to \(Y\) is surjective, and \(Y\) spans its hyperplane \(V\), which is not any coordinate hyperplane. For the sixth, the branch section is proper. Therefore any smooth \(\mathbb Q_p\)-point of this integral surface can be perturbed into an all-nonzero smooth point. A smooth local chart by the implicit function theorem has analytic dimension two. A nonzero regular coordinate function cannot vanish on an entire analytic neighborhood: in local analytic coordinates its power series would vanish identically, hence the germ is zero by injectivity of completion, and then the function vanishes identically on the integral variety. Each forbidden coordinate has zero set of empty interior; a finite union of those closed sets cannot fill a nonempty open chart. This also applies to a smooth projective point after choosing an affine chart.

## 3. The prime 2: opposite-pair deformation

We first prove a local lemma. Over \(\mathbb Q_2\), suppose the first five intercepts are nonzero, the sixth zero, their total cube sum is nonzero, and some first-five pair has exactly opposite intercepts. The branch \(D\) in §2 has a rational node \(P\) (the indicator of that pair). On the smooth base \(Y\), choose a tangent direction at \(P\) with nonzero branch quadratic term. Such a direction exists because the quadratic form is nondegenerate over the infinite field. In a projective chart and analytic local coordinates take a curve through \(P\) with that tangent direction, by the local implicit function theorem. In the corresponding trivialization of the homogeneous cubic,
\[
 F(t(s))=c s^2(1+\varepsilon(s)),\qquad c\in\mathbb Q_2^\times,\quad \varepsilon(s)\to0.
\]
Replace \(s\) by \(c h^3\) for sufficiently small nonzero \(h\in\mathbb Q_2\). Then \(-F=(-c h^2)^3(1+\varepsilon(c h^3))\) is a nonzero cube: the unit sufficiently near 1 has a cube root by Hensel at 1 (derivative 3 is a 2-adic unit). The resulting slope point has \(z\ne0\), hence is smooth. By §2 it can be perturbed to a full smooth slope vector. This lemma does not require the tangent binary form of the node to be split.

For a prescribed exceptional \(N\), choose a 2-adic parameter \(r_2\) as follows.
* If \(N\) is odd, solve \(r^3+6r=N\) with \(r\) odd by Hensel modulo 2; the derivative is odd. If \(4\mid N\), set \(r=2s\) and solve \(2s^3+3s=N/4\). Its reduction is \(s\) and its derivative odd, so it too has a 2-adic solution. In both cases \(m=r\), giving opposite intercepts \(-m,r\). The first five are nonzero: \(r=0,\pm1\) would give \(N=0,\pm7\), not exceptional.
* If \(N\equiv2\bmod4\), solve \(r^3-6r=N+6\) with \(r=2s\) via \(2s^3-3s=(N+6)/4\); again reduction \(s\), odd derivative. Here \(m=-r-1\), so \(m+1=-r\) opposes \(r\). The first five are nonzero: \(r=0,-2\) would give \(N=-6,-2\), not exceptional, and \(r=-1\) is odd.

Thus the local lemma gives a full smooth slope vector at \(r_2\). The original three cancellation equations, with \(m=(N-r^3)/6\), are analytic in \(r\) over \(\mathbb Q_2\). At the smooth point their Jacobian in the slope variables has rank three (smoothness on the projective complete intersection, lifted to the nonzero affine cone). Fix the two unused projective slope parameters or, equivalently, three unused affine coordinates, and apply the implicit function theorem in the other three coordinates. It follows that every \(r\) in a sufficiently small 2-adic ball around \(r_2\) admits full slopes. The parity of \(r_2\) is \(N\bmod2\). We may impose one congruence \(r\equiv r_2\bmod2^k\) within this ball, compatible with the prime-three choice. This proves an open local construction, not merely a special point at a nonrational parameter.

## 4. Finite prime certificates for \(5\le p<89\)

For each of the 21 primes \(5,7,\ldots,83\) and each \(n\in\mathbb F_p\), choose a residue \(r\), \(m=(n-r^3)/6\), and a six-coordinate slope vector satisfying all three cancellation congruences, with \(a_6\ne0\) and the linear/quadratic gradient rows independent. The independent minor test is
\[
 b_i^2 b_j a_j-b_j^2 b_i a_i\not\equiv0\bmod p
\]
for some \(i,j\le5\). Since \(p>3\), the factors 2 and 3 in the actual derivatives are units; the nonzero sixth cubic derivative makes the full three-row Jacobian rank three.

All **869** pairs \((p,n)\) have explicit witnesses in [the exact CSV](../sims/fivecube_local_witnesses.csv), blob 102919a02e1f68e7c2ee2b63ad5d5b51b89719e6. The deterministic [Python generator and verifier](../sims/fivecube_local_cert.py), blob 5626822c7495206b2db050669d919cd2e9a8a6b0, regenerated every row and checked coverage, target, three moments and the rank minor. Independently the literal witness table and exact row checks are in [FiveCubeLocal108.lean](../sims/FiveCubeLocal108.lean), blob 197fedb08119d9026c7b5c41528586e8a3bf87b4; all 21 finite-prime declarations passed Lean 4.36.0-rc2 with propext only, using kernel decide (not native_decide). This formalizes the finite witnesses, not the general lifting/geometric proof.

For each such prime impose the witnessed \(r\bmod p\) with \(n=N\bmod p\). For any eventual integral intercept vector with this residue, Hensel's lemma gives a smooth \(\mathbb Q_p\)-point. When the actual first five intercepts are nonzero, §2 makes the point full.

## 5. All large primes not dividing \(N\)

Fix \(p\ge89\), \(p\nmid N\). Impose \(r\not\equiv0\bmod p\) if \(p\mid (N-6)(N+6)\); no additional restriction is needed at other such primes. Reduction gives the five entries \(m+1,m-1,-m,-m,r\).

If \(m=0\) in \(\mathbb F_p\), then \(r\ne0\) since \(p\nmid N\). The slope vector \((1,-1,1,-1,0,0)\) solves the moments for \(b=(1,-1,0,0,r,0)\). The linear derivative has nonzero fifth coordinate while the quadratic derivative has nonzero first two and zero fifth; the cubic derivative has nonzero third/fourth where the other derivatives vanish. Thus it is smooth.

If \(m\ne0\) and exactly four of the first five intercepts are nonzero, there are two zero intercept slots. On the four nonzero entries, the linear hyperplane is a nondegenerate ternary quadratic space for \(Q\), since \(N\) is a unit. Every nondegenerate ternary form over an odd finite field is isotropic (diagonalize and use that two sets of scaled squares of size \((p+1)/2\) intersect after an appropriate translation). Take a nonzero isotropic vector; its linear and quadratic gradients are independent. The remaining two slopes at zero intercepts can absorb any cubic value, with at least one nonzero: for nonzero \(c\) the smooth projective Fermat curve \(x^3+y^3=cz^3\) has at least \(p+1-2\sqrt p>3\) rational points by Hasse–Weil, and at most three at infinity; for \(c=0\) use \(1,-1\). Thus the cubic derivative is independent and there is a smooth slope point.

The only way to have three nonzero first-five intercepts with \(m\ne0\) is \(m=\pm1,\ r=0\), which would imply \(p\mid N\mp6\), excluded by our imposed residue. The preceding cases therefore exhaust all reductions with zero entries.

If all five are nonzero, use §2 in characteristic \(p\): the resolution is a smooth projective K3 surface over \(\mathbb F_p\). By the Weil bounds (the K3 has \(b_2=22\), \(b_1=b_3=0\)), it has at least \(p^2+1-22p\) rational points. There are at most 30 branch nodes; the total exceptional locus has at most 60 geometric projective lines, contributing at most \(60(p+1)\) rational points (conjugate components can only decrease this upper bound, since rational points on a non-rational component lie at its intersection with its conjugate). Hence
\[
 \# S_{\rm sm}(\mathbb F_p)\ \ge\ p^2+1-22p-60(p+1)>0\qquad(p\ge89).
\]
Choose a smooth point, lift by Hensel, then apply the open-coordinate consequence in §2. This bound is uniform in \(m,r\) and the other primes dividing their coordinates. In particular no circular choice of a residue at every prime divisor of the eventually chosen intercepts is necessary.

## 6. Large primes dividing \(N\)

Let \(p\ge89,\ p\mid N\). Choose \(r\bmod p\) with all first five entries nonzero and with no pair of cube weights summing to zero. This choice exists by the following uniform root count, where \(m=-r^3/6\) in \(\mathbb F_p\).

Exclude \(r=0\) and \(m=\pm1\) (at most \(1+3+3\) residues). After these exclusions the pair-weight-zero conditions, up to the repeated entry, are
\[
 m^2+3=0,\quad
 (m+1)^3-m^3=0,\quad (m-1)^3-m^3=0,\quad
 (m+1)^3-6m=0,\quad (m-1)^3-6m=0,\quad m^2+6=0.
\]
These come respectively from the pairs of \(m+1,m-1\), each with \(-m\), each with \(r\), and \(-m,r\); the repeated \(-m\) pair cannot have zero weight because \(p>2,m\ne0\). Their degrees as nonzero polynomials in \(r\) are at most \(6,6,6,9,9,6\). In total at most 49 residues are forbidden. This counts cube-weight cancellation, not just literal opposite intercepts, and remains valid when \(p\equiv1\bmod3\).

For this chosen reduction, \(e\) is isotropic since \(\sum w_i=0\). In \(V=e^\perp\) the radical is exactly the line spanned by \(e\); quotient it out, choosing an \(\mathbb F_p\)-linear complement \(U\) of dimension three, with nondegenerate \(Q|_U\). The cubic \(F\) is invariant under translation by \(e\) on the common linear-quadratic cone: \(F(t+c e)=F(t)+3cQ(t)+3c^2\mathcal B(e,t)+c^3\sum w_i=F(t)\). On the smooth conic \(Y_0:Q|_U=0\subset\mathbb P^2\) its cubic section has six simple geometric zeros. Indeed a multiple zero would imply \(t^2\in\operatorname{span}(e,t)\): the derivative vanishes on the tangent cone in \(U\), hence also after adding the radical direction since \(dF(e)=3Q(t)=0\). The two coordinate values are distinct (the class of \(t\) modulo \(e\) is nonzero), and their two weight sums both vanish because the total and first moment vanish. A proper zero-weight subset of five nonzero weights with total zero has size two or three, so would yield a zero pair, excluded. The same argument excludes an identically zero cubic section.

The triple cover \(Z\) of the conic, defined by \(Q|_U=0,\ F|_U+z^3=0\) in \(\mathbb P(U\oplus\mathbb F_p)\), is smooth and geometrically integral: its six simple branch zeros have valuation one, each gives full tame ramification of index three, and there is no other branch (use a local trivialization of the degree-one line bundle). Riemann–Hurwitz gives \(2g-2=3(-2)+6(3-1)=6\), so \(g=4\). Hasse–Weil gives \(p+1-8\sqrt p>0\) for \(p\ge89\). A rational point of \(Z\) provides a point of the original projective slope variety by including \(U\) in \(V\). It is smooth for the three original moment equations: the quadratic and cubic derivatives are independent already on \(U\oplus\mathbb F_p\) because the complete-intersection curve \(Z\) is smooth, and the original nonzero linear derivative is independent of them since it annihilates this subspace. Lift by Hensel and use §2 on the actual characteristic-zero fiber (where \(N\ne0\)) to obtain full slopes.

Only finitely many \(p\mid N\) need these parameter choices.

## 7. Simultaneous integer parameters and remaining global problem

Combine via CRT the 2-adic congruence from §3, the compatible residue modulo 18 from §1, the 21 finite prime choices from §4, the nonzero \(r\bmod p\) conditions for large \(p\mid(N-6)(N+6)\) from §5 (choose e.g. 1), and the chosen residues for large \(p\mid N\) from §6. Outside primes 2,3 the last two sets are disjoint, since a common divisor would divide 6. All conditions concern only finitely many primes and are compatible, including the shared parity. They define an infinite arithmetic progression of integers \(r\). Restrict to sufficiently large positive \(r\): then \(m=(N-r^3)/6\) is a large negative integer, all first five intercepts are nonzero, and the signs among them are 2 negative and 3 positive. The [exact real criterion](real-intercept-moment-classification-agent108.md) with one zero intercept now gives full real slopes, since whichever sign is heavier has at least two entries. Every prime is covered by the preceding proofs, including primes dividing the eventually chosen intercepts.

For any such \(r\), the first-five base quadric has a point over every completion of \(\mathbb Q\), by projecting the full local slope points. It is a nondegenerate rational quadric surface, so Hasse–Minkowski supplies a rational point, and projection from it gives a rational parametrization of the base. The cyclic cubic cover itself is a geometrically integral K3 after resolution, with adelic points away from all coordinate hyperplanes. The unresolved requirement is a rational point of that cover away from those hyperplanes for at least one integral \(r\) per target. Local sufficiency and the rationality of the base do not prove this. In particular no appeal to an unproved Hasse principle for K3 surfaces is made.

This is an adelic reduction for the entire exceptional fixed-integer residual, with one *simultaneously chosen* intercept vector, not another fixed-slope profinite coverage result. The algebraic geometry, local analytic deformation and large-prime bounds are handwritten proofs using standard Hensel, Hasse–Minkowski, Hasse–Weil, K3 cohomology and rational double point theorems; only the finite witness stage is kernel-checked. Independent review and scoped external priority remain open.
