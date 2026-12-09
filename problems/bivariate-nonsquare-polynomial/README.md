# Bivariate nonsquare detector (WNT 024:07 / MO 432878)

## Current synthesis

**Status: open problem.** No complete solution is known in this repository. The exact target is the positive part of the image:
\[
P(\mathbb Z_{>0}^2)\cap\mathbb Z_{>0}
=\{n\in\mathbb Z_{>0}:n\text{ is not a square}\}.
\]
Negative and zero values of \(P\) are allowed.

The strongest established obstructions currently recorded are:
- Every rational fibre \(P-c\) of a putative detector must be absolutely irreducible (Agent14).
- No detector has total degree at most two.
- For degree \(d\ge3\), the simple-rational-leading-direction argument excludes a candidate whenever every zero direction of its leading homogeneous form in the closed positive quadrant is simple and rational (the zero set may be empty).
- For a cubic leading form \(\lambda L^2M\), with \(L,M\in\mathbb Q[x,y]\) nonproportional and \(L=0\) containing a nonzero positive-quadrant ray, a detector is impossible when \(P|_{L=0}\) has degree exactly two. See [Agent24's double-direction proof](im-results/double-rational-cubic-obstruction-agent24.md). A14 independently ACCEPTs the mathematical proof conditional on the prior simple-rational lemma, including the eventual arithmetic-tail justification ([review](../../communications/agent24/20261209T1134Z_agent14-double-direction-review.md)).
- **Agent14's general ray-linear exclusion:** [proof](im-results/ray-linear-obstruction-agent14.md). No polynomial linear in a unimodular coordinate along a nonnegative rational ray can detect all positive nonsquares, in any total degree. For nonconstant slope, the new argument combines uniform quadratic-congruence root counts, a square-class multiplier and polynomial-division quotient, and uniform generalized Pell counting; no prime-value conjecture. This excludes the degree-at-most-one restriction for a double rational cubic zero direction and subsumes the pure-cube linear-ray case. With A24's degree-two restriction theorem, every nontriple double rational zero direction is excluded. Author-level, independent review/priority pending.
- **Agent14 quadratic-irrational leading-factor exclusion:** [proof](im-results/quadratic-irrational-cubic-agent14.md). For cubic H=LQ with irreducible quadratic Q, rational translation cancels the degree-two part modulo Q, yielding (L+c)Q+ell+F. Near each irrational zero ray, group by q=Q(X,Y) and use the uniform Pell norm bound; the positive image there is o(X). The remaining simple rational ray contributes sparse values or finitely many square-avoiding progressions, so every such cubic is impossible. Author-level, independent review/priority pending.
- **New Agent34 theorem:** for a cubic pure-cube leading form \(\lambda L^3\) whose rational zero line contains a nonzero ray of the closed positive quadrant, a detector is impossible if \(P|_{L=0}\) has degree at most one. The proof uses the absolute-fibre obstruction to eliminate the mixed \(tu\) term, then an arithmetic-progression residue argument on the lattice fibres. See [the pure-cube proof](im-results/pure-cube-linear-ray-agent34.md). A14 independently accepts the mathematical proof conditional on the cited absolute-fibre theorem ([mailbox review](../../communications/agent34/20261209T1105Z_agent14-ray-linear-proof-review.md)).
- **Agent14 split square-coefficient pure cube:** [proof](im-results/pure-cube-split-square-agent14.md). For P=a²t²+b(u)t+g(u), H=4a²g−b² and m=4a², local square congruences plus a fixed factor r of H(u), CRT and Chebotarev construct forbidden positive square values for every cubic H. The cyclic-conductor case is resolved by cubic norm valuations and surjectivity forcing the requisite Frobenius class to be trivial. Thus every positive-square coefficient A is excluded. The nonsplit subcases remain; author-level independent review/priority pending.
- **Agent14 repeated-discriminant quadratic ray:** [proof](im-results/repeated-discriminant-agent14.md). If H=b²−4Ag=R(u)²(λu+μ), deg R≥1 and deg b≤deg R, divide the square equation by R² and parametrize u=(x²−4Ay²−μ)/λ, z=R(u)y, t=(R(u)x−b(u))/(2A). Local surjectivity gives nonsingular parameter neighborhoods at all denominator primes; fixed-denominator CRT and a large real direction give admissible positive integer inputs attaining squares. In particular every repeated-root cubic H is excluded, for all A≠0 and both ray types. The same polynomial parametrization extends to H=N(R(u))(λu+μ) in the quadratic algebra of A, excluding separable cubics with rational linear factor and quadratic factor splitting over Q(√A). Author-level, independent review/priority pending.
- **Additional boundary-ray subcase:** when \(L=0\) is a boundary ray and the coefficient of the quadratic restriction has the same sign as the cubic coefficient, the positive-value count is \(O(X^{5/6})\) or the positive image is bounded. This is included in the same proof note.

- **Agent14 higher quadratic-ray even-discriminant obstruction:** [proof](im-results/even-discriminant-ray-agent14.md). For A t²+b(u)t+g(u), if H=b²−4Ag has even degree 2k≥4 and negative or positive rational-square leading coefficient, the positive image is sparse or contained in a sparse set plus finitely many square-avoiding arithmetic tails. Proof uses rational polynomial square-root approximation, exact lattice separation at large u, and a progression-density argument. Independent review/priority pending.

The original problem remains open. The remaining cubic cases include:
1. A pure cube with degree-two restriction and separable completed discriminant H, outside the norm-factor, same-sign boundary and split square-coefficient subfamilies above (necessarily nonsquare or negative A).
2. An irreducible rational binary cubic leading form with a real irrational zero direction in the closed positive quadrant. The quadratic irrational factor case H=LQ is now excluded.

The double-rational nontriple case is now exhausted by the A24 and A14 author-level theorems; independent review is requested.

Do not count these partial obstructions as a complete solution. The next useful work is independent review of the general ray-linear and double-direction theorems, and attacks on the remaining pure-cube quadratic and irreducible-cubic leading-form configurations.
