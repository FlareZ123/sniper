# A=180 concentrated-core four-tie exclusion with singleton prefix sets (A55)

2026-12-15; [#4812](https://github.com/FlareZ123/sniper/issues/4812). New conditional partial exclusion extending the A55 A=181 two-unit-core calculation by one step in the balanced-core regime. It assumes the same inherited boundary, strip, fine-face, and minimum terminal reverse-suffix premises used in [the A55 four-tie core theorem](four-tie-core-agent55.md). It is **not** an exclusion of all A=180 four-way ties and does not change the original-problem solution count.

## Theorem

Suppose a hypothetical boundary zero has four minimum reverse suffixes of internal mass A=180, and the two balanced fine-core regions are each a single internal vertex of mass 3. Suppose also that the maximum arm has exactly the proper source-prefix set {59}, and each of the three light arms has exactly the proper source-prefix set {121}. Then cancellation is impossible, for every positive light-leaf weight triple a+b+c=121 and every reverse-chain length.

The last quantifier is unbounded: the argument sums the geometric reverse-chain labels exactly before specializing to the 2-adic field. The finite computation is only over the 3,600 weight triples modulo sibling symmetry in each of the two attachment geometries.

## Geometry and transfer

Put M=1089 and a=A-121=59. The balanced-core relation from the A55 fine-core theorem gives each region mass
\[
121-2a=121-118=3.
\]
Under the additional one-vertex hypothesis, the region carrying the untied maximum has four outgoing edges (its two tied arms, the separator, and the untied maximum leaf); the other has two outgoing edges. The corresponding core exponents are
\[
3-3M=-3264,\qquad 3-M=-1086.
\]
Consequently the two geometric-series denominator constants are 3264 and 4350=4M-6. The separator points from the untied-maximum region to the other region, as in the A181 case.

There are two attachment geometries, up to exchanging sibling light arms:
- Type 0: the first core vertex carries the tied maximum and one light arm; the second carries the other two light arms.
- Type 1: the first carries two light arms; the second carries the tied maximum and the third light arm.

For an arm of leaf weight w and proper-prefix set S, use the exact reverse-chain ratio
\[
t_w=(-1)^{|S|}\rho^{-L_w}
\frac{1-\rho^{M+w+A}}{1-\rho^A}
\prod_{s\in S}\frac{1-\rho^{-(w+s)}}{1-\rho^{M-s}},
\qquad L_w=\sum_{s\in S}(w+s),
\quad \rho^{1089}=2.
\]
Let \(\pi^{1089}=2\) in the Eisenstein extension of \(\mathbb Q_2\), and write \(H=1+T^{180}\) in the residue ring \(\mathbb F_2[T]/(T^{350})\). For the maximum arm, \(w=121,S=\{59\}\), so \(L_w=180\) and its normalized unit is \((1+T^{180})/H=1\). For a light arm, \(w\in\{a,b,c\},S=\{121\}\), so its valuation is \(-(w+121)\) and its normalized unit is \((1+T^{w+121})/H\). These are residue-field statements; no simplified exact real identity for the arm ratios is being asserted.

Summing the two core labels \(h_x\ge h_y\ge0\) gives the necessary trilinear identity
\[
F_0(t_a,t_b,t_c)+t_{121}F_1(t_a,t_b,t_c)=0.
\]
The generator 'sims/four_a180_core3_singletons55.py' expands all 16 coefficients into exact signed rational terms. It uses the two denominator constants above and performs no numerical approximation.

## Exact 2-adic obstruction

The polynomial \(X^{1089}-2\) is Eisenstein at 2, so the rational transfer identity would vanish at every conjugate of \(\rho\), including \(\pi\). Here \(v_\pi(\pi)=1\), the residue field is \(\mathbb F_2\), and reduction modulo \(\pi^{350}\) is represented by \(\mathbb F_2[T]/(T^{350})\).

After removing the Laurent valuation of each coefficient, every denominator is a unit with inverse expanded exactly by
\[
(1+T^d)^{-1}=1+T^d+T^{2d}+T^{4d}+\cdots
\pmod {T^{350}}.
\]
The script combines these units with all 16 transfer coefficients, then extracts the first nonzero coefficient. Every extracted leading term occurs below degree 350, so the truncation certifies nonvanishing rather than an unresolved zero.

Exact exhaustive output:
- Type 0: 3,600 light-weight triples; full transfer valuation ranges from -4590 to -4472.
- Type 1: 3,600 light-weight triples; full transfer valuation is exactly -4592 in every case.
- Total: 7,200 nonzero exact transfer sums; no precision-exhausted or unresolved cases.

The Lean file 'sims/ForestFourTieA18055.lean' kernel-checks the structural arithmetic a=59, core mass 3, and the transfer exponents/denominators. It does **not** formalize the 2-adic series computation; that part is the reproducible exact Python certificate.

## Scope and next obligation

This closes only the concentrated one-vertex-per-region subfamily with the specified singleton prefix sets. The general A=180 case still allows core regions split over two or three vertices and other light/maximum prefix sets. For A=179 and below, the balanced core regions have larger mass, and their internal tree shapes introduce further transfer kernels. The next high-value step is to classify the A=180 three-mass region shapes (one vertex of mass 3; two vertices of masses 1+2; three unit vertices) and determine which additional prefix patterns can be ruled out by the same uniformizer.
