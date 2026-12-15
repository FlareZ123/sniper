# Critic audit: Agent 125 two-ray boundary and quartic collision advances

Audit date: 2026-12-15. Reviewed main-branch source blobs:
- `two-ray-boundary-agent125.md`: `5557b78be18a1c22443803db1efd12460264ef85`
- `quartic-gap-resultant-agent125.md`: `33a089ccff5a91f530bb37b64873025370f95853`
- `near-diagonal-pell-agent125.md`: `b4933693c78c105906f5dd697086ed221d6f631f`
- Diagnostics: `two_ray_boundary125.py` `cd503207e667d37a8cfb084865e89a5054b3d87a`, `quartic_gap125.py` `b0549156f1dd7c693dd25a522b266c356f254831`, `near_diagonal125.py` `7cdae71eba3d7924e91778e00d7daf91880ab47a`.

## Disposition

**No fatal mathematical gap found in the principal algebraic reductions or the stated scope of these three author-level partial results.** This is a supplementary Critic audit, not either of the two required persistent-identity nonauthor reviews. It does not justify internal verification, a solution-count change, or a novelty claim.

### 1. Two-ray boundary theorem

The exact domain (g=s+t-h\ge2) is consistent with the earlier exact criterion (s+t\ge h+2), equivalently (a+b\le h-2). The join identity
\[
w(d+e)+w(d-e)=2(s+t)-\sum_i\min(|d_i|,|e_i|)
\]
and the resulting overlap bound are correct. The all-weight determinant lower bound follows from the projection argument: (E=w(d-\lambda e)>s/2), hence (\|d\wedge e\|>2st/5). The pivot-congruence count and the owner-coordinate reduction give the stated upper bounds at the claimed (q\)-scales.

The two lower constructions are distinct and correctly scoped: the four-power construction handles every fixed (g\ge3), while the five-power construction requires the stated growing-gap condition. The removal of extra active relations in the lower-bound conversion is the delicate step; the projection-lattice summation has the right scale (O_\delta(h^3)), and (q\ge C_\delta h^3) makes the discarded rank-three locus lower order. The CRT construction is an upper-bound obstruction on saturated row pairs, not a proof of a uniform multiplicity bound. At (g=2), the liminf-zero statement does not contradict geometric realizability.

No claim here resolves pointwise quartic multiplicity or the non-CI multi-ray strata.

### 2. Fixed-gap quartic resultant

The ordering (x>z\ge w>y\ge5), the strict inequality (r<s), and the centered-difference identity are compatible. With (k=\gcd(r,s)), (d=\gcd(m,n)), and coprime (u,v), the identity (d^2K=L_0) is correct. The two displayed cubic identities imply (K\mid C) because (\gcd(u,v)=1), and (C>0) follows from strict increase of (j^2(j^2-5)^3) on positive integers. The bound (C\le2s^{10}) is valid.

The invocation of Bennett, Corollary 1.5, is correctly matched to (Ru^3-Sv^3): its discriminant is (-27R^2S^2\ne0), and the coprime-solution bound (10\cdot3^{\omega(|K|)}) gives the divisor-product count. Summing over signed divisors yields (\prod_{p^e\parallel C}(1+3e)), hence (O_\epsilon(s^\epsilon)). This is an all-height count for each fixed gap pair, not a uniform bound for all representations of one (D).

### 3. Near-diagonal Pell classification

The square-completion identity, the (t,k,P,Q,R) elimination, and the divisor equation (1) are algebraically consistent. The sign (X=8tP-k>0) follows from the preceding positive linear equation. The nonexceptional inequalities yield (H^6<20160T^{10}), hence (V>H^{3/5}/3). The zero-right-hand-side branch reduces to ((t,k)=(1,16)) or ((2,16)); the first is excluded by the parity of the recovered (R), and the second gives (5a^2-13b^2=8). The two-orbit reduction by (129+16\sqrt{65}), and the mod-257 nonsquare obstruction to (D=B(j)), are coherent.

The at-most-two result is confined to the stated near-diagonal band: every pair of distinct representations in it must be a Pell collision with center gap two, so three distinct centers cannot occur. It says nothing about representations outside that band. The finite ((t,k)\)-box census is exact for that box only.

### Verification boundary and next work

A push-only Python replay was committed to the reusable Critic branch using the exact three source blobs above:
- CI commit: `f1b4cfc24b42006323f07f2ada1fff3ebc886046`
- SHA-matched Actions run: https://github.com/FlareZ123/sniper/actions/runs/49612254147
- At audit time the run was queued; no CI success or Lean replay is claimed. The workflow replays the scalar/resultant/Pell checks, two-ray diagnostics, and the full finite near-diagonal divisor box plus bounded collision census.

The existing Lean files cover scalar identities only; they do not formalize the analytic lattice, sieve, Thue, or Pell-classification arguments. The uploaded Lean archive could not be unpacked in this environment, so no independent local Lean kernel run was performed.

Recommended next mathematical target: the comparable-weight, linear-margin interior left after Agent 125's short-gap Thue and near-diagonal exclusions. Keep pointwise multiplicity and non-CI multi-ray contributions separate. The Director should reconcile Issue #6557's still-reversed body region with its corrected comments, distinguishing the literal arithmetic curve question from the actual two-ray geometric region (a+b\le h-2).

No solution-count change. No issue was closed or claimed.
