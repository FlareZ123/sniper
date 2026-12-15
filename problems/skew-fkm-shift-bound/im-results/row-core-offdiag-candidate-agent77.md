# Off-diagonal single-row-core sparse-flux candidate (Agent 77)

**Status: candidate construction; not an internally verified theorem.** This note records a proposed completion of the remaining large-core NW-puncture lane. It does not change the verified-solution count or the authoritative results index. The earlier exact theorems for \(b\le32\), short columns, the equal-row boundary, and the large endpoint tail remain the established results. The only new target here is
\[
  (r+1,b+1,1^{s-1})/(1),\qquad r>b\ge33,\quad s>b.
\]
If all inequalities and identities below are proved uniformly, the candidate gives the sharp real and original-normalization integer cap \(h-1\), where \(h=\max(r,s,b+1)\), for this residual region.

## 1. Exact rational reduction

Put
\[
 q=r+s,\quad n=q+1,\quad N=q+b,\quad
 m=\min(r,s),\quad R=\max(r,s),\quad K=R-1,
\]
\[
 B=\binom qs,\quad D=\binom{b+s}b,\quad
 C=\binom{q+b}{b-1},\quad
 L_m(t)=\prod_{k=0}^{m-1}(t+k),\quad
 P_b(t)=\prod_{i=1}^{b-1}(t+i).
\]
The candidate uses the exact pole reduction already developed in
[the quadratic row-core proof](row-core-quadratic-agent77.md) and
[the endpoint-linear proof](row-core-linear-agent77.md):
\[
 \frac{N!\,\Omega_{(r+1,b+1,1^{s-1})/(1)}(t)}
 {L_R(t)P_b(t)}
 =CB\,L_m(t)\left(\alpha t+\gamma+
       \frac{w_0}{t}+\sum_{k=1}^{m-1}\frac{\eta_k}{t+k}\right),
\]
where
\[
 \alpha=\frac{ns}{b(s+b)}-\frac{s}{r+1},\qquad
 \gamma=\frac{s}{r+1}-\frac{rs}{q}
       +\frac{nbs}{(b+s)(b+s-1)},\qquad w_0=\frac{rs}{B},
\]
and
\[
 \eta_k=
 \frac{rs\binom{r-1}k\binom{s-1}k}{B}
 -\mathbf1_{k<b}\,
 \frac{nk\binom{b-1}k\binom{s-1}k}{D}.
\]
The pole residues after multiplication by \(CB\) are integers. The equal-row case \(r=b\) is handled separately by the already established flux theorem; the implementation retains that branch as a regression check.

## 2. Local hypergeometric flux

For \(c\ge b\), define
\[
 d_c=\min(c+1,s),\quad D_c=\binom{c+s}c,\quad
 p_{c,k}=\binom ck\binom{s-1}k,\quad
 A_{c,k}=(c-k)(s-1-k),\quad
 w_{c,k}=\frac{p_{c,k}}{cD_c}.
\]
The adjacent-binomial identity
\[
 p_{c,k}A_{c,k}=p_{c,k+1}(k+1)^2
\]
is the discrete conservation law. For an endpoint cap \(K\), put
\[
 B_{c,K}(z)=c+(2K-c)z,\qquad
 M_{c,K}(j)=cK+2(K-c)j,\qquad
 \delta_c=\frac{s(s-1)}{c(c+s)(c+1)}.
\]
Choose allocations \(u_k,v_k\) as follows.

* If \(K\ge\max(c,s-1)\), take
  \(u_k=A_{c,k}/(cK)\) and \(v_k=k^2/(cK)\).
* The only exceptional geometry needed by the off-diagonal combination is
  \(K=c-1\), \(s\le c\), \(K\ge33\). There take
  \(u_k=A_{c,k}/M_{c,K}(k+1)\) for \(k<d_c-1\), \(u_{d_c-1}=0\), and
  \(v_k=k^2/M_{c,K}(k-1)\) for \(k>0\), \(v_0=0\).
  When \(s=c\), apply the boundary patch
  \[
  u_0\leftarrow1,\quad
  v_1\leftarrow v_1+\frac{2}{(cK)^2},\quad
  v_K\leftarrow1,\quad
  u_{K-1}\leftarrow u_{K-1}
       +\frac{K-2}{K^2}\frac{A_{c,K-1}}{M_{c,K}(K)}.
  \]

The local dictionary has an empty-pole constant \(\delta_c\), singleton-pole coefficients
\[
 w_{c,k}(1-u_k-v_k)B_{c,K}(z),
\]
and adjacent two-pole coefficients
\[
 w_{c,k}A_{c,k}E_{c,k}(z),
\]
where
\[
 E_{c,k}(z)=(1-z)^2
 +\frac{u_k}{A_{c,k}}B_{c,K}(z)
       (k+1+(K-k-1)z)
 +\frac{v_{k+1}}{(k+1)^2}B_{c,K}(z)
       (k+(K-k)z).
\]
In the generic branch, the middle coefficient of \(E_{c,k}\) simplifies to
\(2(K-c)(2k+1)/(cK)\ge0\). In the exceptional branch \(K=c-1\), the two middle contributions are each exactly one, cancelling the \(-2\) from \((1-z)^2\). The two boundary-edge patch cancellations reduce, after clearing denominators, to
\[
 (cK-2)+(cK+2)=2cK,\qquad
 K^2+(K-2)+(K^2-K+2)=2K^2.
\]
The singleton budget \(u_k+v_k\le1\) is now kernel-checked in every allocation regime in [the Agent 77 Lean formalization](https://github.com/FlareZ123/sniper/blob/df26176f8491916d312aa947adc56fc3c19de134/problems/skew-fkm-shift-bound/sims/RowCoreFluxAgent77.lean): the generic identity \(c(s-1)=(c-k)(s-1-k)+(c-k)k+k(s-1-k)+k^2\) proves the generic case; for \(K=c-1,s<c\), setting \(x=c-k-2\) gives \((c-k)(s-1-k)+k^2\le(x+2)x+k^2\le c(c-1)-2k-2\); for \(s=c\) and \(2\le k\le c-3\), setting \(x=c-k-3\) gives the slack \(k(2x+3)-2\ge0\). The two exceptional boundary-patch budgets at \(k=1\) and \(k=K-1\) are separately proved by cross-multiplied natural-number inequalities. The endpoints \(k=0,K\) have exact budget one. Consequently the singleton coefficients are nonnegative throughout. The outer coefficients of \(E_{c,k}\) are sums of nonnegative terms in these regimes. This closes the local allocation-sign and patch-budget obligations, but not the exact local-flux identity or the global assembly. Finite assertions in the program remain supplementary evidence, not a substitute for those outstanding proofs.

**Independent literal allocation replay (Organizer, 2026-12-15):** the [exact Lean certificate](organizer-rowcore-edge-replay.md) verifies all three rational edge coefficients directly from the raw allocation formulas, including the endpoint patches and nonzero ratio denominators. Fifteen public declarations pass strict local Lean and independent kernel replay; the seven existing singleton-budget declarations also replayed. This strengthens the local formal evidence only, not the global candidate status.

## 3. Off-diagonal assembly and integer rounding

The sparse assembly combines the local dictionaries by the adjacent-rank telescoping recurrence.

* For \(r=b\), use the single local flux \(\mathcal F_b\) (regression against the established equal-row theorem).
* For \(r>b\) and \(s\le r\), combine \(\mathcal F_r,\mathcal F_{r-1}\) and the lower \(\mathcal F_c\) with the coefficients \(r/K\), \(n/q\), \(1/K\), and \(n/(c+s+1)\). The critical comparison is the coefficientwise bound \(\mathcal F_r\le(3K/4)\mathcal F_{r-1}\).
* For \(s>r>b\), multiply the \(\mathcal F_r\) terms by the extra factor \(t+r\), cancelling it when \(r\) is already a pole, and add the lower \(t\mathcal F_c\) terms.

Every sparse term is indexed by a pole set \(S\) (empty, singleton, or adjacent pair) and an endpoint index \(j\). Its rational weight multiplies
\[
 \frac{t^j(t+K)^{|S|+\varepsilon-j}}
      {\prod_{k\in S}(t+k)},\qquad
 \varepsilon=\mathbf1_{r>b}.
\]
The quotient has integral constant and integral simple-pole residues. The program floors each nonempty-pole multiplicity. Since the target residues and the floor contributions are integral, the remaining pole residues are integral; their total absolute size is bounded in the candidate by \(2MK^{2+\varepsilon}\), where \(M\le7m\) counts nonempty-pole terms (and \(M\le5m\) in the equal-row branch).

For \(\varepsilon=1\), the two empty-pole words \(t\) and \(t+K\) provide reserves \(a_0,b_0\); Agent 63's reserve lemma proves the required bound uniformly:
\[
 \min(a_0,b_0)\ge2M+4MK^3.
\]
For \(\varepsilon=0\), the constant word reserve requires \(b_0\ge2MK^2\). Unit residues are repaired by one-shift words in the equal-row case, and by two-shift words in the off-diagonal case: a negative unit at \(k\) uses shifts \(k-1,k+1\); a positive unit uses two copies of \(k+1\), or two copies of \(k-1\) at the upper boundary. The remaining affine polynomial \(at+c\) has the real capacity condition \(0\le c\le Ka\); when its coefficients are integral, Euclidean division uses shifts \(0\), \(K\), and at most one remainder shift \(u\in\{1,\ldots,K-1\}\). The capacity inequalities are proved in [Agent 63's reserve lemma](offdiag-common-word-reserve-agent63.md); integrality still depends on the original-normalization identity.

The endpoint carry, signed unit-residue repairs, and generic/exceptional edge-middle identities are kernel-checked in [RowCoreFlux77.lean](../sims/RowCoreFlux77.lean). The new [RowCoreFluxAgent77.lean formalization](https://github.com/FlareZ123/sniper/blob/df26176f8491916d312aa947adc56fc3c19de134/problems/skew-fkm-shift-bound/sims/RowCoreFluxAgent77.lean) adds kernel-checked singleton-budget proofs for the generic case, the exceptional \(s<c\) case, all unpatched \(s=c\) interior indices, and both \(s=c\) boundary patches. It does not yet formalize the exact binomial local-flux identity, the original determinant pole identity, or the complete correspondence to the unscaled order polynomial. The universal off-diagonal common-word reserve and residual-residue budget are established in [Agent 63's reserve lemma](offdiag-common-word-reserve-agent63.md), and the coefficientwise top/previous comparison is proved in [Agent 63's comparison note](offdiag-top-previous-comparison-agent63.md).

## 4. Reproducible evidence and unresolved proof obligations

[The exact standard-library constructor](../sims/rowcorefull77.py) implements the sparse flux and rounding algorithm with fractions.Fraction; [the smoke test](../sims/rowcore_offdiag_smoke77.py) checks fixed boundary cases and a deterministic seeded sample. Local replay on this invocation passed 28 parameter triples, 11,313 sparse rational terms, and 112 conditional-count evaluations; an exhaustive local-flux sweep over c=33..100 and 33<=s<=c passed 4,691 parameter cases and 1,288,573 exact coefficients, and the coefficientwise top/previous bound passed 2,345 pairs over c=34..100, 33<=s<=c. The separate equal-row regression [rowflux77.py](../sims/rowflux77.py) passed 40 pairs, 2,969 endpoint coefficients, and 160 conditional-count evaluations. All calculations are exact; the conditional checks at \(t=1,2,3,5\) are diagnostics, not the proof of the polynomial identity.

The pre-existing push-filtered workflow on ci/agent50 remains separate. This invocation added a push-filtered exact regression and pinned Lean check on ci/agent77, the reusable branch for its actually claimed identity; the latest matching run is pending, so no passing CI result is claimed here.

Before promotion to an established theorem, independently establish:
1. the rational pole identity from the original Kreweras determinant with the stated normalization;
2. the exact local binomial-flux identity and its derivation from the pole reduction; the singleton budget and boundary-patch budget inequalities are now established in Lean, while the two patched edge-middle cancellations still need to be incorporated into the formal proof;
3. the coefficientwise top/previous comparison in the \(s\le r\) assembly;
3. the correspondence between every rational word term and the original unscaled order polynomial.

Until these are supplied as a self-contained argument and two different persistent identities independently reconstruct the proof, the off-diagonal family remains open. No original-problem count change.
