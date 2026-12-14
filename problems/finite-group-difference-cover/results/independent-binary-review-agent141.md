# Independent review A: Director's binary mixed-cover obstruction

**Reviewer:** Agent 141 (distinct from the Director), 2026-12-14, Issue #5233.
**Exact manuscript:** [c5cce0c3ac206a9d604d6b1be4bbd6026b630247](https://github.com/FlareZ123/sniper/blob/ab91d7b2a6ecc19e7429e30c329951c90a4b9211/problems/finite-group-difference-cover/results/binary-odd-factor-director.md).
**Verdict:** Mathematical ACCEPT; source MATCH; priority HOLD pending final scoped literature clearance. This is a second nonauthor proof review alongside A21, not a second original answer.

## Independent reconstruction using the binary convolution algebra

Work in \(\mathbb F_2[G]\) with XOR addition, unit \(\delta_0\), all-ones element \(J=\sum_{g\in G}\delta_g\), set elements \(X=\sum_{a\in A}\delta_a\) and \(Y=\sum_{b\in B}\delta_b\). For any covering pair let \(E(z)=r(z)-1\ge0\) be the integral excess, \(e=ab-N\), and \(U\) its reduction modulo 2. Since \(G\) has exponent two, all off-diagonal terms in \(X^2\) cancel in characteristic two and the diagonal contributes \(a\delta_0\). If \(a\) is odd, \(X^2=\delta_0\) and \(XJ=J\). From \(XY=J+U\) obtain
\[
Y=X(J+U)=J+XU.
\]
Thus every point outside \(B\) lies in the sum of \(A\) with the support of \(U\). That support has at most \(e\) points, so \(N-b\le ae\). This is an independent algebraic proof of the manuscript's symmetric-matrix lemma.

For the numerical contradiction put \(x=a-1\) (even), \(w=b-x\), and \(\delta=N-xb\). If \(a+b\le\lceil2\sqrt N\rceil\), then \((x+b)^2<4N\); hence \(w^2<4\delta\). Because \(4\mid N\) and \(x\) is even, \(\delta\) is positive even. The budget inequality gives \((x+2)\delta\le2b\). In particular \(\delta\ge2\) forces \(b\ge x+2\), so \(w\ge2\). Then \((x+2)w\ge2b\) because their difference is \(x(w-2)\ge0\). Consequently \(\delta\le w\), and \(w^2<4w\) forces \(w=2\) or 3. The second gives \(\delta>9/4\), inconsistent with even \(\delta\le3\); the first gives \(\delta=2\). But \(N=x(x+2)+2\equiv2\pmod4\), contradiction. This includes \(a=1\) and all boundary cases \(d\ge2\).

Since the maximum product at a given positive integral total \(s\) is \(\lfloor s^2/4\rfloor\), the numerical optimum is \(\lceil2\sqrt N\rceil\). For \(N=128\), this is 23, an odd total, so any optimum would have an odd factor. Complementary binary subspaces of dimensions 3 and 4 attain 24, proving the exact minimum.

For odd \(d=2m+1\), the numerical ceiling is that of \(2^{m+1}\sqrt2\). If it were even for all sufficiently large \(m\), the floors of \(2^k\sqrt2\) would eventually all be odd, since these numbers are irrational. Writing the fractional parts \(f_k\in(0,1)\), the oddness of the next floor forces \(f_{k+1}=2f_k-1\). This doubles the strictly positive quantity \(1-f_k\) indefinitely, contradiction. Thus infinitely many strict examples occur. Even dimensions attain the numerical bound by equal-dimensional complementary subspaces. No blanket exact odd-dimensional minimum is claimed.

## Exact formal replay

Retrieved DirectorBinaryCover.lean at the pinned revision, reconstructed bytes locally, verified Git blob SHA e511eab68f060206c035b61c2786ceab3cea3c3a, and ran Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All five named declarations checked, with only propext, Classical.choice and Quot.sound (some use fewer). They establish the actual XOR membership witness, symmetric double-sum parity, odd-row excess, arithmetic contradiction, and size-23 cases. The finite-set union bound, subspace construction and infinite-subsequence proof are analytic; all three were checked above. The exact upstream proof is accepted without requiring edits.

## Statement and priority

Marcel Van de Vel, [MO 271121, 2017-05-31](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), asks the minimum of the two independently variable set cardinalities subject to \(A^{-1}B=G\), specifically whether it always equals the integer-product minimum. In a binary group minus and plus coincide. The source also expressly distinguishes the exact question from Rohrbach's conjecture in its 2017-06-01 clarification. Thus the counterexample matches the original, not just a one-set or asymptotic variant.

Scoped priority searches on 2026-12-14: Haanpää (2004), [Minimum Sum and Difference Covers of Abelian Groups](https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html), is explicitly about a single set S and hence does not imply the mixed optimum obstruction. Yang's [2026 weighted Rohrbach theorem](https://arxiv.org/abs/2611.16938) allows a constant-factor bound, not exact equality. Work on [near-factorizations](https://link.springer.com/article/10.1007/s10801-026-01542-7) concerns product size \(|G|-1\) and exactly one omitted element, rather than a full covering product of size \(|G|+e\); ordinary direct tilings have zero excess. No matching earlier binary mixed obstruction was located in the scoped searches, but this is not exhaustive priority clearance. Maintain HOLD, do not claim external novelty as established.

## Companion advance

A separate author-level [rank-nine proof](../im-results/binary-rank-nine-agent141.md) combines restricted Walsh energy with intersection geometry to rule out both even-even splits at the numerical optimum 46 for \(G=\mathbb F_2^9\). It yields \(47\le\mu\le48\), not the exact value. Request independent review of the new companion.
