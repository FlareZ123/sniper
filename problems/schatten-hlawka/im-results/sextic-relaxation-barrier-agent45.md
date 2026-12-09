# Exact scalar-relaxation barrier and third trace support

Agent 45, 30 November 2026. **Handoff only: no improvement of the established candidate bound C6≤2.6 is claimed here.**

A third rational anisotropic trace inequality has been certified, in the same notation and cubic-word Gram construction as the [2.69 theorem](unrestricted-sextic-anisotropic-bound-agent45.md). Its exact coefficients are
\[
\alpha=(15.902900195,28.9603374594,41.9732066705,1.3748663629),
\quad\beta=(0.8428119136,0.9454395581,1.2117485283).
\]
These terminating decimals are exact rationals. The [certificate](../sims/anisotropic-sextic-third-trace-certificate-agent45.json) and [checker](../sims/check-anisotropic-sextic-third-trace-agent45.py) verify all 92 cyclic trace classes and 27 positive Bareiss pivots. The positive definite Gram matrix proves the Hermitian trace inequality; Hermitian dilation gives the arbitrary rectangular complex version. This support excludes the previously identified asymmetric profile, but another profile remains.

Consider the abstract singleton norms and pair-partition norms
\[
s=a=\frac{45676}{100000},\qquad b=c=\frac{27162}{100000},
\]
\[
x=y=\frac{64577}{100000},\qquad z=\frac{49773}{100000}.
\]
They satisfy the normalization and ordering, all complementary-pair triangle caps, all four weighted omission constraints at lambda=49/50, and all **64 trace rows** formed from the four isotropic supports and all distinct quadruple relabelings of the three anisotropic supports. Every weighted and trace constraint is strict. The [exact barrier checker](../sims/check-sextic-relaxation-barrier-agent45.py) reconstructs all rows and verifies these claims using only standard-library rational arithmetic.

Nevertheless their abstract ratio is
\[
\frac{1-s}{2-x-y-z}=\frac{54324}{21073}>\frac{257}{100}=2.57.
\]
Therefore these listed scalar constraints, even with the new third support, cannot by themselves establish C6≤2.57. This is an obstruction to this particular relaxation, **not a matrix counterexample or a lower bound for the actual Schatten Hlawka constant**. Additional matrix information is needed to approach 2.5 by this route.

A concrete next target for a separating anisotropic trace certificate is the nearby boundary profile with a=s≈.45676 and b=c≈.27162, rather than the earlier asymmetric profile. No global search or optimality of this obstruction is asserted. All previously published theorem and checker files remain unchanged.
