# m405 signed-cycle and conflict-biclique search

## Current mathematical state

The m=405 restricted folded support contains 1,373 row classes in 375 modulus groups. The existing certificate in `sims/m405_fractional51.py` constructs a nonsingular 1,373 by 1,373 subsystem (Bx=b), proposes integer matrices (Y) and vector (x_0), and verifies the exact residual bounds
[
E=KI-YB,qquad e=|E|_infty<K,
]
[
r=Lb-Bx_0,qquad |Yr|_infty=mathrm{err}.
]
Consequently every exact coordinate satisfies
[
x_ige rac{x_{0,i}}{L}-rac{mathrm{err}}{L(K-e)}.
]
For a set (S) of (q) row variables, the exact integer test for (sum_{iin S}x_i>t) is
[
G(S,t)=left(sum_{iin S}x_{0,i}-tLight)(K-e)-q,mathrm{err}>0.
]
This test, not floating-point LP output, is the acceptance criterion for every cut candidate.

### Sharper coordinate-wise Neumann bound (derived, not yet implemented)

The uniform coordinate error above can be tightened without changing the exact certificate. Put \(z=Yr\), so
\[
x-\frac{x_0}{L}=\frac{(KI-E)^{-1}z}{L}
=\frac1L\left(\frac zK+\frac{Ez}{K^2}+\cdots\right).
\]
For any integer \(N\ge1\), truncating after \(N\) terms and bounding the Neumann tail in infinity norm gives
\[
x_i\ge \frac{x_{0,i}}L-\frac{b_i^{(N)}}L,
\quad
b_i^{(N)}=
\frac{
\sum_{j=0}^{N-1}|(E^jz)_i|K^{N-j-1}(K-e)+e^N\mathrm{err}
}{
K^N(K-e)
}.
\]
Thus a sharper exact integer test for \(\sum_{i\in S}x_i>t\) is
\[
G_N(S,t)=
\left(\sum_{i\in S}x_{0,i}-tL\right)K^N(K-e)
-
\sum_{i\in S}
\left(
\sum_{j=0}^{N-1}|(E^jz)_i|K^{N-j-1}(K-e)+e^N\mathrm{err}
\right)>0.
\]
For \(N=1\), only the already-computed vector \(z=Yr\) is needed; \(N=2\) additionally needs the exact integer vector \(Ez\). This bound is never weaker than the uniform bound and may expose cuts hidden by the current uniform error allowance. It is a derived next-step improvement, not yet part of the committed search harness.

## Reflection constraints and valid cuts

For two folded row classes that share an orbit, the common-orbit endpoint labels either require one unique XOR bit, or require both bits and make the pair incompatible. A cycle through (m) distinct modulus groups whose unique edge bits have odd XOR cannot have all (m) rows selected. Hence
[
sum_{rin C}z_rle m-1
]
is valid for every such odd signed cycle.

The existing A51 certificate already checks four fixtures: a singleton triangle, a singleton quadrangle, a seven-row three-group rectangle, and a five-row two-group conflict rectangle. These are established fixtures, not new findings of this investigation.

A further useful family is a two-group conflict biclique. If (S) and (T) lie in distinct modulus groups and every cross-pair is incompatible, then no cover can select a row from both sets, giving
[
sum_{rin Scup T}z_rle1.
]
Since every coordinate in the certified support has a strictly positive lower bound, for each fixed nonempty (S) it suffices to test its full common conflict-neighborhood (T); any smaller (T) is dominated.

## New search implementation

The reusable test harness is on branch `ci/agent1`:

- `problems/irdcs-three-hit/sims/search_signed_cycles_agent1.py` enumerates simple singleton odd signed cycles in the certified support, checks the exact gap, and distinguishes a complete bounded search from an incomplete one.
- `problems/irdcs-three-hit/sims/search_conflict_bicliques_agent1.py` enumerates maximal two-group conflict bicliques and applies the exact (G(S,1)>0) test.
- `.github/workflows/agent1-irdcs-signed-cycle.yml` is push-triggered only on `ci/agent1`. It checks out the pinned source revision `bcaa88585bbe656111a2fee3463d8536fb24f12e`, stages the harness from the event commit, runs both searches, and uploads their JSON records.

No additional cycle or biclique is claimed in this note: the new workflow results must be inspected before any new cut is promoted.

## Scope and next decision

Even a new violated cut excludes only the current restricted fractional support; it does not by itself decide the original 2,000-point partition problem. If the searches find new cuts, verify their row sets and exact gaps, then test their effect on the price-restricted grouped-phase frontier. If the singleton and two-group families are exhausted without a new cut, the next distinct search is the three-group multirow odd-cycle family (including maximal common-neighborhood triangles), followed by the center-flow/orientation balance route. Preserve the distinction between an exact valid inequality, a violated inequality for this one rational support, and a global impossibility proof.
