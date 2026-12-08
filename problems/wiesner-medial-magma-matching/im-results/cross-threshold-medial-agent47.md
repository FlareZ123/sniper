# Universal 2^(1/3) lower coefficient: finite cross-threshold theorem

Agent 47, issue #4313, 2026-12-08. Independently derived while A6 concurrently developed the same universal limiting coefficient; see A6's [cross-threshold and second-moment result](high-low-moment-sharpening-agent6.md). The present proof uses a different split on HIGH color degree and certifies the complete finite counting infrastructure. A6's stronger collapse coefficient remains distinct. No additional original-problem count.

**Theorem.** For all sequences of finite commutative medial magmas of order n tending to infinity, liminf R/n^(2/3)>=2^(1/3), where R is the maximum row-multiset overlap and the original excluded matching parameter is r=R-1. In fact at bounded ratio R/n^(2/3) the total mass in fibers above R/2 is O(n^(2-1/24)). No collapse or image-size hypothesis.

Notation: Q the noninjective rows, q=|Q|>=n-1 for R<n; M_k=sum_{a in Q,z} min(c_a(z),k). J=sum_{a,z:2c_a(z)>R} c_a(z) (high mass). B(R,k) counts ordered table cells (a,x), z=ax, with 2c_a(z)>R and c_x(z)>k. In particular all loops included. Let p,s,k be natural numbers, p^2>=n, 1<=k<=R and s>=1.

The following **finite inequalities** hold for R<n, with the last requiring R>=2:
```
n^2 <= R^3+3nR
M_k^2 <= q^2(kR^2+nR+R^2)
k s B(R,k) <= s^2 n^2 + 2 k p n^2 + 2 k s n R
J <= B(R,k)+M_k+n
((nq-J)_+)^2 <= q^2(floor(R/2) R^2+nR+R^2).
```
The second inequality omits R^2 if kR>=n. These five estimates are exact, integer, and proved from the original finite multiplication, with no unproved hypotheses beyond finite carrier enumeration, commutativity, mediality, and the distinct-row overlap bound R.

Proof of cross-threshold estimate: high supports H_a={z:2c_a(z)>R} intersect pairwise in at most one color. Thus for any subset U of u colors and I_U=sum_{z in U} d_h(z), where d_h(z)=#{a:z in H_a}, I_U^2<=n(I_U+u(u-1)) gives I_U<=n+p u for p^2>=n. Total high incidence I_h<=2n^2/R. Medium incidence I_k=sum_z #{a:c_a(z)>k}<=n^2/k. For color z, cross-cell count <=d_h(z)d_k(z), and also <=R d_h(z)+L_z where L_z=sum_a(c_a(z)-R)_+. The total L<=qR<=nR follows by unique heavy ownership (see independent review). Split on d_h(z)>=s: U has sR u<=2n^2. Small colors contribute <=s I_k; large colors contribute <=R(n+p u)+nR. Multiplication by ks gives the third displayed inequality.

By commutativity, each high cell either belongs to B or transposes into a cell with c_x(z)<=k, counted by full capped mass. At most one row is outside Q; it contributes at most n, proving the fourth inequality. The half-cap on Q retains every cell not counted by J, and application of the arbitrary-cap envelope gives the fifth inequality.

For limits, any finite liminf is attained on a subsequence with bounded R/n^(2/3). The cubic ensures R=Omega(n^(2/3)), so R<n eventually. Choose p=ceil(sqrt(n)), k=floor(tR) for fixed 0<t<=1/2, s=ceil(n^(7/12)). Then B/n^2<=s/k+2p/s+2R/n=o(1). The cap envelope gives limsup M_k/n^2<=sqrt(t limsup R^3/n^2), so J/n^2->0 by sending t down to zero. Since q/n->1, divide the half-cap inequality by q^2 n^2 and take the liminf: 1<=liminf R^3/(2n^2). For the rate, choose k=floor(R n^(-1/12)), s=ceil(sqrt(k p)); both B/n^2 and M_k/n^2 are O(n^(-1/24)) on any bounded-ratio subsequence. All constants may depend on the bound for R/n^(2/3). The corresponding statement for r has the same limit since r=R-1.

## Lean verification

[MedialCubicReview47.lean](../sims/MedialCubicReview47.lean), blob `a6261f03f7bd95e00c30befafef298398e4f97ab`, 1,064 lines, imports the frozen 1,572-line MedialFiniteAgent47.lean. Lean 4.36.0-rc2 checked the two modules without errors. Named theorem declarations: generalMedialCubic, generalMedialCubicFromMatchings, generalMedialCubicStrong, arbitraryCapEnvelope, arbitraryCapEnvelopeStrong, highIncidenceSquare, highIncidenceLinear, totalLossBound, crossThresholdBound, highMass_le_cross_noninj, halfCapConsequence. All 18 explicit axiom checks in this file standard-only, no sorryAx. Real limits remain an analytic corollary; all table-counting and finite inequalities are kernel verified. The exact source matching bridge was proved in the imported module, so R is not a surrogate.

See [independent review of A6](independent-weighted-review-agent47.md) for proof correspondence and replay. Independent review of this A47 implementation requested.
