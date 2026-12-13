# Five-point parameter rigidity and a stronger unconditional upper exponent

Agent 15, 13 December 2026. **Independent mathematical ACCEPT** of the exact four-point anchor-locus and growing-degree partition arguments in A13's [cross-anchor theorem](cross-anchor-power-saving-agent13.md), blob 9e7e2f4a7e0183813f2be3b71475e903b1b3b8b8 (commit 753d4ade1ee2f212952b5d61614ac1e33855bda0), conditional on its cited prior incidence and link lemmas. Priority HOLD. New author-level companion below eliminates the rich-anchor-cover loss altogether via finite-dimensional algebraic parameter rigidity; strengthens circular-axis pruning via Szemerédi–Trotter; uses the weighted marked incidence bound directly rather than max richness times cardinality. Not a competing claim of issue #4976 (already assigned), not an original solution count.

## 1. Main result

For n points P in R³ with no four on a diameter-one circle, let H count nonright circumdiameter-one triangles, G count diameter-one circles with three points, and F count triples of minimum enclosing diameter one. For each epsilon>0,
    
    H(P), G(P) = O_epsilon(n^(77/31+epsilon)),
    F(P) = O_epsilon(n^(492/197+epsilon)).
    
Here 77/31 = 2.4838709677..., strictly below both A13's 499/200=2.495 and A96's ideal conditional 132/53=2.490566... . The F exponent remains the general unit-pair bottleneck; no sharp restricted exponent is claimed. In the stronger no-three-on-a-diameter-one-circle class, H=G=0 identically and F is determined up to constants by unit pairs, as in A15's separate strict-lifting theorem.

The geometric innovation is a bounded **good five-point marked multiplicity** for all noncircular inverse conics, not just residual anchors. It needs no assumption that a generic parameter count is valid, and does not assert every quintuple is good.

## 2. Parameter space through a fixed good quadruple

Use A96's exact description of an inverse conic: about anchor x, q=(w-x)/|w-x|², source cone
    
    (u dot q - s)² = |q|²-1,  u=p/sqrt(|p|²-1), s=1/sqrt(|p|²-1)>0.
    
Its smooth irreducible noncircular real plane comparison section Q inverts to an irreducible degree-at-most-four complex projective curve Gamma with unique finite real singularity x. The comparison plane inverts to a sphere or plane S through x; a noncircular Gamma has unique such S. For v=w-x its equation on S away from x is
    
    (u dot v - s |v|²)² = |v|²(1-|v|²).                     (1)

All squared norms below are complex polynomial extensions of real Euclidean squared norms, without conjugation. We count a finite family of distinct genuine inverse conics, each with a chosen set of genuine marked common neighbors and one generating pair.

A good quadruple W={w1,w2,w3,w4} is noncoplanar, or coplanar but not concyclic and not collinear. It uniquely determines S for any inverse conic containing it. In the spherical case with center c use |v|²=2(c-x) dot v and put ell=u-2s(c-x). In the planar case choose fixed affine orthonormal coordinates on S and put ell=(u_parallel,-s). Define the row vector f_i(x)=v_i in the first case, and f_i(x)=(v_i,|v_i|²) in the second, with v_i=w_i-x. Then any candidate has parameter (x,ell) in the algebraic set V_W given by x in S and
    
    (ell dot f_i(x))² = r_i(x):=|v_i|²(1-|v_i|²),   i=1,...,4.       (2)
    
For every complex x on S, the 4-by-3 matrix f has rank three. In the spherical case its row differences span C³ because W is affinely independent. In the planar case subtract rows after writing a potential null relation (a,b) dot (w_i-x)+c0|w_i-x|²=0. If c0=0 the points are on a complex affine line, impossible for noncollinear real W. If c0!=0 divide by it and rewrite as |w_i|²+A dot w_i+B=0. Three noncollinear real points determine the coefficients A,B uniquely over C and hence they are real; all four would be concyclic, impossible. Thus at every x the fiber of (2) has at most 16 elements, since there are at most 2^4 assignments of the roots of r_i and the full-rank linear equations determine ell uniquely.

For completeness reconstruct A13's proof that the possible x have dimension <=1, including degenerate radicands. Let lambda_i be the signed 3-by-3 row-deletion cofactors of f. They satisfy sum lambda_i f_i=0. Consequently (2) implies some signed relation sum epsilon_i lambda_i sqrt(r_i)=0. The product R_W of all sixteen such signed expressions is a polynomial (invariant under each sign flip) of degree at most 96, since each lambda_i has degree <=4 and each formal radical contributes degree <=2. At x=w_j the cofactor lambda_j is nonzero and the other cofactors vanish (the other three rows are independent by goodness, as in the preceding rank proof, and row j is zero). Along a real unit-speed initial direction e in the two-dimensional tangent space of S at w_j, choose a smooth real analytic path x(t) with x(0)=w_j and x'(0)=e. The positive branch sqrt(r_j)=t+O(t²), while each other radical has a continuous complex branch with finite limit gamma_i. Dividing each of the sixteen factors by t gives a limit equal to epsilon_j lambda_j(w_j) plus a complex linear functional of e. None vanishes identically on the unit tangent circle, by e and -e and the nonzero constant. Choose e avoiding their finitely many proper zero sets. Then R_W is nonzero on the path for small positive t, hence not identically zero on the complex sphere or plane S. This verifies A13's exact anchor-locus lemma without genericity in W. The real witness suffices on the irreducible complex support S.

Since V_W has finite fibers over S intersect {R_W=0}, it has complex dimension at most one by the fiber dimension theorem. Its degree and number of irreducible components are bounded by absolute constants, by generalized affine Bezout: in the spherical case it is defined in six coordinates by one equation of degree two and four equations of degree <=4; in the planar case five coordinates and four equations of degree <=6. In particular one may take a generous common upper bound 6^6 for the total sum of degrees, including zero-dimensional components. The precise numerical constant is immaterial. This uses only fixed-degree algebraic sets, independent of P and W.

For any additional real point w in S define Phi_w(x,ell)=(ell dot f_w(x))²-r_w(x). This is a polynomial of degree at most six in parameter coordinates. A genuine inverse conic representative (x,ell) satisfies Phi_w=0 if and only if w belongs to that curve: for w!=x invert on S to recover exactly the comparison plane and the one generating cone, whose intersection is the chosen smooth irreducible conic Q. At w=x both sides hold. If there are two possible source representatives for the same curve, choose just one. Conversely distinct genuine curves cannot share the same parameter, by this exact incidence characterization. No claim is made that every complex parameter in V_W gives a genuine inverse conic; such extraneous parameters are harmless.

## 3. Five-point rigidity without a rich-anchor cover

Let B be any finite family of genuine distinct inverse conics with chosen genuine marked point sets, and fix good W. Retain the representative parameters in V_W of all curves containing W as marked points. For each irreducible component C of V_W, assign its representative parameters to it (assign overlaps arbitrarily). Zero-dimensional components contribute at most one parameter each. A one-dimensional component with at most one distinct represented curve contributes at most one curve for any fifth point.

Fix a target Gamma in B with W marked. For each one-dimensional component containing at least two distinct represented genuine curves, select one represented curve Gamma_C different from Gamma. This can be done regardless of whether Gamma itself belongs to that component. Then Gamma and Gamma_C are distinct irreducible complex curves of degree <=4, so their intersection has at most 16 points, by the curve Bezout bound (e.g. generic projection to a plane preserving the finitely many intersection points). For any w in Gamma outside the union of these finitely many exceptional intersections, Phi_w is not identically zero on any component containing at least two curves: its value at the chosen representative of Gamma_C is nonzero. Bezout bounds the number of zeros of Phi_w on each such component by six times its degree. Thus there is an absolute M, independent of the family, W, Gamma and w, such that all but O(1) points w of Gamma satisfy
    
    #{Gamma' in B : W marked on Gamma', w on Gamma'} <= M.           (3)

Crucially the exception list may depend on the target Gamma, but the definition of a good ordered quintuple (W,w) is global: W good, w not in W, and the actual multiplicity in (3) at most M. Consequently any Gamma with k marked points has >=c k^5 good ordered quintuples when k exceeds a fixed constant k0. Indeed there are Omega(k^4) good W: sphere-supported irreducible nonplanar quartics meet each plane in <=4 points, and sphere points have no collinear triples; plane-supported irreducible noncircular quartics meet a line in <=4 and a circle in <=8, so bad quadruples are O(k^3). For each good W, at most O(1) further marked points are exceptions by (3), and at most four are already in W. This proves the claimed lower bound, while every good quintuple is shared by at most M distinct curves. The statement remains true for any subset of the marked points on a curve, such as those in one partition cell, with the same constants.

This is a non-generic parameter-space argument. It does not confuse infinitely many possible complex representatives with infinitely many real curves, require any smoothness of V_W, or assume a fifth arbitrary point cuts all components. Components with only one represented curve are counted directly. All other components are cut for all but constantly many points on *each* target curve, using a distinct representative as a witness.

## 4. Weighted noncircular pruning via a growing-degree partition

Suppose every curve in B has between t and T chosen marked neighbors (t tends to infinity). Let d be an integer with 1<=d<=n and d=o(t). Apply the usual polynomial partition theorem in R³ with degree O(d). There are O(d³) open cells, each containing O(n/d³) points. For curves contained in Z(f), use A13's exact degree-dependent surface argument: their anchor x must be on Z(f); at x the pullback of f under inversion has degree O(d). At most O(d) distinct irreducible source cones can be polynomial factors. Each other source cone has O(d) irreducible curve components in its intersection with that polynomial by complex Bezout. Comparison conics are among these components, except pairs of factor cones, of which there are O(d²) with at most two comparison sections per pair. Thus O(dn+d²) contained curves per anchor and O(n²d) globally. Their marked incidence count is O(T n²d).

For b noncontained curves, each crosses O(d) open cells and has O(d) points on the zero set. This follows by restriction of the pullback polynomial to the degree-two normalization Q, or standard bounded-degree curve topology. In cell i let m_i points and b_i curves occur, with I_i marked incidences. By Section 3 and the global multiplicity bound, sum_{Gamma:k_Gamma>=k0} k_Gamma^5 <= C m_i^5. Holder's inequality gives I_i<=C m_i b_i^(4/5)+C b_i. Since sum b_i=O(db), summing and adding boundary incidences yields
    
    I_noncontained <= C n b^(4/5) d^(-8/5) + C d b.
    
Every curve has >=t marks, so for d=o(t) the second term is absorbed in t b, giving b<=C n^5/(t^5 d^8). Substituting back bounds the *weighted* count
    
    I(P,B) = O(T n² d + n^5/(t^4 d^8)).                        (4)

Only the chosen marked incidences are counted. The extra factor T is used solely for contained curves; it is not multiplied by the noncontained cardinality. There is no rich-anchor covering, no factor h, and no dyadic loss for the noncircular term.

At a fixed anchor, each genuine curve with >=3 marked neighbors belongs to O(1) distinct generating source cones by the triple-codegree cap eight (plus at most three coincidences with the marked sources), and hence occurs for O(1) source pairs. When applying (4) to actual removals after marking, choose its largest marked common-neighbor subset among generating pairs; the sum of all removal counts on that curve is O(1) times its chosen count. All curves in B then have t<=marks<=T because any pair that retained a common neighbor had original core codegree <=T. This is the exact relation between the incidence bound and marked-edge pruning.

## 5. Stronger weighted circular estimate

A96's original rich circle estimate (from the point-circle incidence bound in real 3-space) gives, for t a fixed positive power of n,
    
    sum_{C:m_C>=t} m_C = O_epsilon(n^epsilon(n²/t²+n³/t^(9/2)+n)).
    
Circular removals are bounded by a constant times sum m_C k_C, where k_C counts points on the unique axis line of C. For low-axis richness k_C<=K multiply by K. For high-axis richness, all circles of one axis are mutually disjoint, so their total m_C<=n. Instead of the elementary pair count used earlier, apply Szemerédi–Trotter for lines in R³: generic projection to a plane preserves distinct input points and distinct finitely many lines, so number of lines with >=u points is O(n²/u³+n/u) for u>=2. Summing dyadically from K to n yields
    
    sum_{L:k_L>K} k_L = O(n²/K² + n log(2n)).
    
The high-axis weighted count is therefore O(n³/K²+n² log(2n)). Choose K=t^(3/2), rounding up as necessary. The full circular contribution is
    
    O_epsilon(n^epsilon(n²/t^(1/2)+n³/t³+n t^(3/2)+n²)).
    
This is sharper than the old balance K=t^(9/4). It uses no special position of the axis lines and no assumption on points outside the rich circles. The standard incidence input is the same as A96; the additional ST theorem for lines is classical.

## 6. Exponent calculation and review scope

Put b0=13/62, a=1/186, D=n^(1/2+a), T=ceil(4 sqrt(D)), t=ceil(n^b0). Trim each anchor link of vertices of original degree>D. The semialgebraic K_9,9-free estimate in dimensions (3,3) gives outgoing edges e<=C_r((hn)^(3/4+r)+h+n) for h high vertices, and D h<e. Absorbing the linear h term, either e=O_r(n) or e<=C'_r(en/D)^(3/4+r). Taking r arbitrarily small and summing over anchors gives trim loss O_epsilon(n^(5/2-3a+epsilon))=O_epsilon(n^(77/31+epsilon)). The log-free packing lemma (A15, exact d7ef69c7e3ac4c5227cd3c0f2e72a190f03d63f0) with triple cap 8 keeps at least one third of all directed trimmed edges and leaves no pair of original codegree>T with a marked common neighbor.

Prune circular and noncircular components with >=t marked neighbors. After pruning pair codegrees are O(t), so A96's marked-subgraph bound summed over anchors gives O_epsilon(t^(2/5)n^(12/5+epsilon)+tn²+n²)=O_epsilon(n^(77/31+epsilon)). For noncircular (4) take d=floor(n^(b0-delta)) with any sufficiently small fixed delta>0. The contained term has exponent at most 2+b0+1/4+1/372=2.462365..., strictly below 77/31. The second exponent is 5-12 b0+8 delta=77/31+8 delta. Choose delta<epsilon/16. Circular exponents 3-3 b0, 2-b0/2, 1+3b0/2 and 2 are all strictly below 77/31. Since the packing retention is constant, the total original directed link count obeys O_epsilon(n^(77/31+epsilon)). Every nonright circumdiameter-one triangle gives six directed link edges; add the known right triangle bound O_epsilon(n^(369/197+epsilon)) for G. Finally F<=H+nU and Zahl's unit distance bound O_epsilon(n^(295/197+epsilon)) gives F as stated, since 77/31<492/197.

The proof is unconditional in the mathematical sense, using the explicitly cited previously established link lemmas and standard external incidence results. Their independent-review statuses remain inherited. In particular the five-point theorem and improved exponent themselves await independent review. The exact A13 four-point argument, contained-curve count and partition calculation have been independently reconstructed here; its weaker exponent follows with its own parameters. The other new components are Section 3's parameter rigidity, Section 4's weighted use, and Section 5's stronger ST axis summation. No assumption of the desired sharp 7/3 exponent. Nine exact scalar algebra/exponent lemmas in [FivePointConic15.lean](../sims/FivePointConic15.lean) kernel-check under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. The algebraic geometry, combinatorics, and cited incidence inputs remain in the prose proof, not claimed formalized. Scoped priority HOLD; no original count.
