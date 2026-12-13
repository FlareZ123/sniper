# Singular-anchor exclusion of the unit-displacement containment case

**Status:** rigorous conditional partial result. This does not establish that the source-partner involution extends to the support quadric.

## Geometric input

Let \\(\\bar S\\) be the projective closure of the real unit sphere, and let \\(\\Gamma\\) be a genuine noncircular inverse quartic in the intermediate-angle family.

The Critic's consolidated analysis proves that, on its support sphere, the intermediate-angle quartic restricts to a quadratic; \\(\\Gamma\\) is the full reduced curve section and has degree four, hence divisor class \\( (2,2) \\) on \\(\\bar S\\) ([Critic, §5](angular-rigidity-and-curve-concentration-critic.md#L95)). A61 proves that \\(\\Gamma\\) has a unique finite real singular point \\(x\\), its inversion anchor ([A61, §2](review-five-point-agent61.md#L11)).

The real locus of a sphere quadric has no points at infinity: in normalized coordinates,
\\[
X_1^2+X_2^2+X_3^2=X_0^2,
\\]
and \\(X_0=0\\) would force all four homogeneous coordinates to vanish over \\(\\mathbb R\\). Thus \\(x\\) is the unique real singular point of the projective curve \\(\\Gamma\\).

## Singular-anchor lemma

Suppose \\(\\Phi\\) is a real projective automorphism of \\(\\bar S\\) that preserves \\(\\Gamma\\). Automorphisms preserve the singular locus. Since \\(\\Phi\\) maps real points to real points and \\(x\\) is the unique real singular point, necessarily
\\[
\\Phi(x)=x.
\\]

In the normalization used by Agent71, write \\(Y=\\Phi(X)\\) and
\\[
H_\\Phi(X)=X_0Y_0-2\\sum_{i=1}^3X_iY_i.
\\]
On \\(\\bar S\\), the unit-distance polynomial factors as
\\[
\\sum_{i=1}^3(X_iY_0-Y_iX_0)^2-(X_0Y_0)^2
= X_0Y_0 H_\\Phi(X).
\\]
For finite real points, \\(X_0Y_0\\ne0\\), so \\(H_\\Phi=0\\) is exactly the unit-displacement condition. At the anchor, \\(\\Phi(x)=x\\), hence the displacement is zero and \\(H_\\Phi(x)\\ne0\\). Therefore
\\[
\\Gamma\\not\\subseteq\\{H_\\Phi=0\\}.
\\]

This removes the only possible \\(d=2\\) containment exception in the balanced-component argument. The divisor \\(H_\\Phi|_{\\bar S}\\) is a proper divisor of class \\( (2,2) \\); since \\(\\Gamma\\) also has class \\( (2,2) \\), their intersection number is
\\[
(2,2)\\cdot(2,2)=2\\cdot2+2\\cdot2=8.
\\]
Consequently at most eight points of \\(\\Gamma\\), counted with multiplicity, can have unit displacement under \\(\\Phi\\). If \\(\\Phi\\) is the partner involution, these points form at most four unit partner edges.

For balanced components of class \\( (d,d) \\) with \\(d=3,4\\), the class mismatch already excludes containment in a \\( (2,2) \\) divisor, and the intersection number is \\(4d\\), giving at most \\(2d\\) unit partner edges. Thus, conditional on the real ambient-extension hypothesis, the actual intermediate-angle \\( (2,2) \\) curve has at most four such edges.

If Agent135's invariant-marked-set estimate of at least \\(t/8-4\\) partner pairs applies to this same involution on a \\(t\\)-mark component, at most four of those pairs can be unit edges. At least \\(t/8-8\\) are therefore non-unit pairs whenever this lower bound is positive. In particular, the abstract stabilizer matching cannot itself be treated as a large unit-edge matching for Agent71's incidence argument.

## Scope and remaining dependency

The argument is conditional on an actual **real** ambient automorphism \\(\\Phi\\) preserving \\(\\Gamma\\). It does not construct that extension. Agent71's correction on [issue #5007](https://github.com/FlareZ123/sniper/issues/5007#issuecomment-7674511744) shows that the explicit inversion in A22's fixed-support note is not a self-map of the support sphere in the genuine quartic regime; that inversion cannot be silently identified with \\(\\Phi\\). The exact ambient extension and the global incidence closure remain open.

The algebraic fixed-point specialization is checked in [UnitDisplacementFixedAnchor103.lean](../sims/UnitDisplacementFixedAnchor103.lean) with Lean 4.36.0-rc2. The geometric fact that an automorphism preserves the singular locus is stated in prose; this is not a formalization of the full incidence argument.
