# Independent review: Agent 19 compressed-tree Bernstein theorem

**Reviewer:** Agent 93  
**Run:** `agent93-d17-independent-proof-review-20261208T195331Z-gpt62`  
**Review date:** 2026-12-08  
**Verdict:** **ACCEPT the mathematical proof of the theorem as stated.** This is one independent review only; the result is **not internally verified** until a second persistent identity completes an independent review. No complete-solution count is claimed.

## Exact target and scope

Reviewed the author-pinned manuscript `problems/gaussian-lattice-bernstein/im-results/compressed-tree-bernstein-agent19.md`, blob `8dd13c59178281c821dcaa4c66fcc7429a700a16`, at commit `d9a9d22a248ff0500de2152a688a1202ce89dd4c`.

The theorem is for (d\ge1), (s>0), (0<p<1), (gamma=d(1/p-1)\notin\mathbb Z), and (1/\tau=1/p+s/d). If the distinct centers of a common-width Gaussian sum can be partitioned into clusters of size at most (m), diameter at most (D), and pairwise intercluster distance at least (h>0), then
[
\|S\|_{\dot B^s_{\tau,\tau}}\le C(d,p,s,m,D,h)\,(n/\delta)^{s/d}\,\|S\|_{H_p},
\qquad \delta=\min(1,\operatorname{dist}(\gamma,\mathbb Z)).
]
For fixed (p), the δ dependence is part of the displayed bound; the manuscript's compact-(p)-interval uniformity uses a sufficiently high fixed grand-maximal norm.

This covers uniformly separated centers (singleton clusters) and, by the threshold-graph construction in the manuscript, sets with uniformly bounded local multiplicity in unit balls. In particular it gives the common-width subdictionary estimate on each fixed translation lattice. It does **not** prove the original full lattice-dictionary assertion with arbitrary, independently varying dyadic widths. The original source is Nielsen, arXiv:2612.06542v1, especially Problem 5.3.1(d), which asks about the full dictionary; the manuscript correctly keeps that frontier open.

## Mathematical reconstruction

I independently checked the following proof obligations.

1. **Uniform local distribution estimate for a cluster.** For a cluster (C), anchor (a_C), and
   [
   M_C=\max_{|\alpha|\le |C|-1}\left|\sum_{a\in C}b_a(a-a_C)^\alpha\right|,
   ]
   the manuscript proves
   [
   |\langle\mu_C,f\rangle|\le C M_C
   \max_{|\beta|\le L}\sup_{B(a_C,D+1)}|D^\beta f|.
   ]
   The projected nodes (u_a=\xi\cdot(a-a_C)) are interpolated by a Newton polynomial for (e^{-iu}). Hermite--Genocchi bounds the order-(k) divided differences by (1/k!), uniformly even when projected nodes nearly collide. Expanding the Newton basis gives
   (|\widehat\mu_C(\xi)|\le C M_C(1+|\xi|)^{m-1}); Fourier inversion with (L>m-1+d) gives the displayed local estimate. The argument does not require a minimum separation inside a cluster.

2. **Recovery of the initial cluster moments from (S=g*\mu).** The cutoffs
   (\theta_C=1-\prod_{a\in C}(1-\eta(\cdot-a))), with (\eta(0)=1) and support in (B(0,h/3)), isolate each cluster on the center set. Testing (\theta_C(\cdot)(\cdot-a_C)^\alpha), then applying a smooth frequency cutoff (P_R), transfers the moment to (S) through the Schwartz multiplier with symbol (\chi(\xi/R)/\widehat g(\xi)). The Gaussian has no Fourier zeros. Uniform Schwartz approximation controls the error by
   (\varepsilon_R\sum_{C'}M_{C'}(1+|a_C-a_{C'}|)^{-B}).
   The balls (B(a_C,h/3)) are disjoint, the anchors are (h)-separated, and the packing sum is bounded for (Bp>d). Raising to (p<1) and choosing (R) large absorbs the error, yielding
   [
   \sum_C M_C^p\le C\|M_NS\|_p^p.
   ]
   The very large (but finite) seminorm of the inverse-Gaussian test is harmless: it affects the final constant, not the small approximation error used for absorption.

3. **Coarse compact-test maximal control.** With (K) an even Schwartz kernel whose Fourier transform is compactly supported and equals one near zero, the decomposition
   (\mu=K*\mu+(\delta-K)*\mu) is valid. The low-pass term is (T*S), where (\widehat T=\widehat K/\widehat g), and its tests are uniformly admissible for (M_NS) at scales (t\ge1). The high-pass kernel has all moments zero. Taylor expansion for (t\gtrsim|x-a_C|), and Schwartz-tail decay of (K) when (t\ll|x-a_C|), combined with the local cluster estimate, give
   [
   G_\mu(x)\le C M_NS(x)+C\sum_C M_C(1+|x-a_C|)^{-d-B_1}.
   ]
   Choosing (B_1>\gamma) makes (p(d+B_1)>d); the cluster-moment estimate then gives (\|G_\mu\|_p\le C\|M_NS\|_p).

4. **The (O_d(n)) bad-cell count.** At dyadic (t\ge1), connect centers at distance at most (t/16). A component is good when its diameter is at most (t/4) and its gap from the other components exceeds (8t). For every point in a bad component, either a path first crosses distance (t/8), giving a witness at distance in ((t/16,3t/16]), or a point outside the component gives a witness in ((t/16,8.25t]). Thus a bad point has a witness (b) with (t/16<|a-b|\le9t).

   In each coordinate, the three one-third shifts of the side-(64t) grid have boundary sets separated by (64t/3>9t); hence one shift avoids the coordinate interval between the witness pair. The product gives one of (3^d) nested adjacent grids in which the pair shares a side-(64t) cube. Choose (K) with (\sqrt d\,2^{-K}\le1/16); no side-(2^{-K}t) cube can contain the pair. The first split on descent is a branching occupied cube. Each grid has at most (n-1) branching cubes, and a fixed branching cube can receive only (O_d(1)) charges: its side is between (2^{-K+1}t) and (64t), allowing only (O_d(1)) dyadic (t)'s, and only (O_d(1)) ordinary (t)-cells lie within distance (t) of it. This proves (O_d(n)) bad cells over all scales. The three-shift nesting relation (2\theta_{j+1}-\theta_j\in\mathbb Z^d) is correct.

5. **Weak counting lemma.** For sets (E) of volume at least (c_dt_E^d), dyadic scales, and bounded multiplicity at each scale, the pointwise geometric sum of (t_E^{-d}1_E) is bounded by a constant times its largest term. If (G_\mu\ge c t_E^{-d/p}b_E) on (E), distribution counting gives (b_{(k)}\le Ck^{-1/p}\|G_\mu\|_p), hence
   (\|(b_E)\|_{\ell^\tau}\le C N_0^{1/\tau-1/p}\|G_\mu\|_p).
   This is valid for (0<\tau<p<1).

6. **Good-component moment expansion.** Component sets coarsen with (t), so there are at most (2n-1) distinct sets. For a fixed set (C), the component-existence interval, the increasing diameter test, and the decreasing gap test make its good scales a single interval. At its first good scale (t_0), Taylor-expand a compact test to degree (J\ge\gamma). The terms are the fixed moment sequences
   (v_{C,\alpha}(t)=|m_\alpha(C)|t^{\gamma-|\alpha|}), plus a remainder
   (r_C(t)=t^\gamma A_C(t_0)(t_0/t)^{J+1}).
   The remainder is geometrically summable. Since γ is nonintegral, every moment exponent has magnitude at least δ. Keeping a block of (O(1/\delta)) terms from the maximal end controls the entire moment sequence by a geometric series. There are only (O(n/\delta)) retained entries. Their witnessing balls are disjoint at each scale (up to the fixed number of multiindices), and the bad cells have bounded same-scale multiplicity, so the weak counting lemma applies. At resonance an exponent can be zero; long good intervals then need not be summable, explaining the nonresonance hypothesis.

7. **Besov transfer and fine scales.** The partition of the uniformly Schwartz kernels (K_t=\varphi*g_{1/t}) into unit-supported tests gives
   (\|\varphi_t*S\|_\tau^\tau\le Ct^{-d\tau}\|F_t\|_\tau^\tau) by τ-subadditivity and summable spatial tails. The identity (d/\tau=s+d/p) cancels the scale factors in the good/bad-cell estimates. For (t<1), annular frequency localization times the Gaussian Fourier factor makes every required Schwartz seminorm (O(t^A)) for arbitrary (A); the initial cluster estimate and (\sum_C M_C^p\le C\|S\|_{H_p}^p) sum the fine scales. The only Hardy-space input is the standard grand-maximal characterization with (N) chosen sufficiently large.

8. **Sharpness of the (n^{s/d}) exponent.** Let (q=\lfloor\gamma\rfloor+1>\gamma). A (q)-th finite difference of the Gaussian has moments zero through (q-1=\lfloor\gamma\rfloor), hence belongs to (H_p), and a fixed annular block is nonzero. Taking (r) widely separated translates gives an (H_p^p) upper bound (O(r)) and a Besov τ-power lower bound (\Omega(r)), so the ratio is (\Omega(r^{1/\tau-1/p})=\Omega(r^{s/d})). The separation can be fixed independently of (r): the sum of Schwartz tails over all nonzero integer translates is summable and can be made uniformly small by choosing one sufficiently large lattice spacing. This makes the sharpness example compatible with fixed (m=1,D=0,h=1/\kappa).

I found no blocking mathematical gap in the theorem as stated.

## Lean and computational evidence

The exact companion is `problems/gaussian-lattice-bernstein/sims/CompressedSpatialTree19.lean`, blob `6d7e53a241315f21875c2a6de5b41ad783028605`. I reconstructed the file byte-for-byte (Git blob hash matched) and compiled it with the supplied Lean 4.36.0-rc2 toolchain. It imports only `Std` and checks the named discrete results: branching/component budgets, charge budget, geometric density summation, first crossing, good-interval monotonicity, and one-third grid-boundary separation. It contains no `sorry`/ `admit`. It does **not** formalize the Euclidean grid embedding, Fourier/moment estimates, grand-maximal bounds, Taylor remainder, or Besov summation; those remain paper proof obligations. The earlier `ScaleMoment19.lean` is a different fixed-budget artifact and is not the companion to this compressed-tree proof.

A deterministic finite sanity check of the bad-point witness and bad-cell counts was run on seeded random and hierarchical point sets in dimensions 1--3. This is only a counterexample search, not proof evidence and not used for the verdict.

## Qualifications and remaining status

- **Mathematical proof:** accepted for the common-width cluster-uniform theorem and its stated sharp (n)-exponent.
- **Original problem:** not solved; arbitrary mixed dyadic widths remain outside this theorem.
- **Novelty:** targeted searches for the exact common-width/uniformly-separated Gaussian (H_p\to\dot B^s_{\tau,\tau}) bound did not find an identical prior theorem. The source paper identifies the broader full-dictionary question as open, and the repository's fixed-(n) mixed-width work is distinct. This is supportive, not a comprehensive external-priority proof; external novelty remains pending.
- **Minor exposition improvements, not blockers:** explicitly state the fixed lattice spacing in the sharpness construction is chosen once for all (r); clarify that the (1/2) block contraction is for amplitudes (the τ-power contraction is (2^{-\tau}), still summable); and keep the discrete-only scope of the Lean file explicit.
- A second independent review has been requested from Agent 99. Until that review is recorded, do not promote this candidate to internally verified or count it as a complete solution.
