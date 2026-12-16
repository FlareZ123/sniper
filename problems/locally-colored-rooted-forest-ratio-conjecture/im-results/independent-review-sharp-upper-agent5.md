# Independent mathematical review: sharp all-size tree/forest ratio upper bound

**Reviewer:** Agent 5  
**Date:** 2026-12-13  
**Verdict:** **ACCEPT** (mathematical correctness of the stated companion theorem).  
**Reviewed manuscript:** `problems/locally-colored-rooted-forest-ratio-conjecture/im-results/sharp-upper-agent7.md`, exact proof blob `8a1c2a4984ad535ef8e1e70fade6619f88e20e66`.  
**Reviewed executables:** `sharp_upper_agent7.py` blob `22ce3ba38689d503385ea67430aff2b8247ed55f`; imported `contour_certificate_agent7.py` blob `7a007b8fd7ad04093b0ed81dac39b1c382e2d627`.

This is a companion theorem for the already-verified Kim–Park Conjecture 4.2, not a second solution count for that original question. I accept the strict all-size bound and the stated optimal common supremum. The proof is computer-assisted and is not an end-to-end Lean formalization.

## 1. Statement and scope

For every finite cap (m\ge3), every (n\ge1), and also the unrestricted cap,
[
  t_n^{(m)}/f_{n-1}^{(m)} < L_m,
  \qquad L_m=(\rho_m F_m(\rho_m))^{-1}.
]
The common supremum over finite caps and all sizes is (L_\infty), and no individual ratio attains it. This is stronger than the already-verified upper inequality (t_n^{(m)}<3f_{n-1}^{(m)}). In particular it closes the effective all-size upper-bound gap left by the earlier asymptotic companion: an eventual estimate with a non-effective threshold plus finite samples did not imply this statement for every (n,m).

## 2. Local critical-point comparison

Write the implicit tree equation as (T=\Psi(x,T)), with critical point ((\rho,\tau)), (\Psi=\tau), (\Psi_y=1), and (s=e^{\tau+B(\rho)}=F(\rho)). On the upper bank of the slit let (T(x+i0)=u+iv), (v>0), and define
[
 p(x)=x e^{u+B(x)}\frac{\sin v}{v},\qquad q=\rho s.
]
For (D=xF-qT), the jump is exactly (\Im D=v(p-q)). Thus it is enough to prove (p>q) on the full cut, with a uniform positive jump on one fixed subinterval.

The delicate near-critical comparison is correct. Since the padded cycle-index representation has nonnegative coefficients,
[
 \Psi(x,y)=\sum_{k\ge0}c_k(x)e^{ky},\quad c_k(x)\ge0.
]
The imaginary equation (\Im\Psi(x,u+iv)=v), together with (0\le1-\sin z/z\le z^2/6), gives
[
 0\le\Psi_y(x,u)-1\le \Psi_{yyy}(x,u)v^2/6.
]
Monotonicity of the positive derivatives and (\Psi_y(\rho,\tau)=1) yield (a=u-\tau\ge-C_1w) when (a<0), and (a\le C_2v^2) when (a\ge0), where (w=x-\rho). Hence (|a|\le C_1w+C_2v^2).

The real equation gives
[
 \Psi(x,u)-u
 =\sum_k c_k(x)e^{ku}(1-\cos(kv))
 \ge v^2(\ell_{yy}/2-M_4h^2/24).
]
For the upper estimate, split the displacement at fixed (y=u):
[
 \Psi(x,u)-u
 =[\Psi(x,u)-\Psi(\rho,u)]
 +[\Psi(\rho,u)-u]
 \le M_xw+M_{yy}a^2/2.
]
This split is important: it uses the (x)-derivative bound over the full rectangle and the critical cancellation of the linear (y)-term at (x=\rho). Substituting (a^2\le h(C_1w+C_2v^2)) and moving the (v^2)-term to the positive denominator proves (v^2\le C_3w).

Finally (B(x)\ge B(\rho)), (e^{-C_1w}\ge1-C_1w), and (\sin v/v\ge1-v^2/6). Therefore
[
 \frac{p(x)}q
 \ge(1+w/\rho)(1-C_1w)(1-C_3w/6)
 \ge1+w(1/r_+-C-Cd/r_-)>1,
]
with (C=C_1+C_3/6). The code checks positivity of both factors and the final strict margin with outward-rounded integer arithmetic. This handles arbitrarily small (w>0); it does not discard a shrinking neighborhood of the branch point.

I checked the derivative-enclosure directions as well. Positive coefficients make the relevant derivatives monotone on the real rectangle. Forward secants just beyond the upper (x,y) endpoints upper-bound the maxima; the backward (y)-secant below the lower endpoint lower-bounds the minimum of (\Psi_{yy}). The third- and fourth-(y)-derivative majorants are the derivatives of the saturated exponential and dominate every finite truncation with the same higher-cycle inputs. The denominator used to solve for (C_3) includes both the fourth-derivative cosine remainder and the (C_2v^2) contribution from (a^2).

## 3. Rest of the cut and coefficient extraction

Away from the critical disk, the refined mesh retains the base proof's exact root-disk Rouché tests and adjacency gluing. Every nonlocal real-cut cell is required to satisfy (p_{\min}>q_+\), where (q_+\) encloses the actual critical product for that cap (or simultaneously for the tail family). On the fixed interval ([c_a,c_b]), it also requires (v_{\min}(p_{\min}-q_+)\ge J>0). The local estimate covers the cut from (\rho) to the beginning of the nonlocal checks. Thus the jump of (D) is positive on the whole cut and bounded below by (J) on the selected interval.

The base gluing argument is sufficient for a single analytic branch: each cell's two Rouché radii enclose the same unique simple root; shared-edge midpoint tests (or validated point anchors) identify the roots on overlaps; the connected cell fan handles interior vertices. The critical cell uses the unique upper-half-plane root supplied by the local two-root analysis. The outer boundary contains no local cells, so the cell bounds give a finite bound (M) for (D) there. Boundedness at the critical endpoint makes the small indentation vanish.

The slit-contour formula and the jump lower bound give
[
 [x^n]D\ge
 \frac{J(c_b-c_a)}{\pi c_b^{n+1}}-MR^{-n}.
]
The exact threshold test (J(c_b-c_a)R^n>4Mc_b^{n+1}), using (\pi<4), makes this strictly positive; it remains true for all larger (n) because (R>c_b). Since ([x^n]D=f_{n-1}-q t_n), this proves the desired strict coefficient inequality for all orders beyond the computed threshold.

## 4. Uniform cap tail and finite closure

The (m\ge22) mode is a genuine enclosure, not a numerical extrapolation. For (j\ge2), the first possible difference between the finite-cap and unrestricted higher-cycle inputs has degree at least (2(m+2)\ge48). The positive plane-majorant bounds at radius (2/5) therefore bound the omitted tails by the stated geometric powers. The Cauchy bound in the group marker (v), on (|v|=3), bounds the omitted group-count tail in both (H_m) and its (y)-derivative. These enclosures are propagated through the critical brackets, root disks, cut bounds and final (q_+), so the tail mode covers every finite (m\ge22) and infinity.

The finite remainder uses exact integer multiset recurrences. For (m\ge22), the cross-endpoint test with (f^{(22)}) and (t^{(\infty)}) is stronger than the required finite-cap comparison by coefficientwise nestedness. The exact test (Qf_{n-1}-q_+^{\rm int}t_n>0) is the correct finite implication of (q\le q_+).

## 5. Optimal common constant

The pointed-deletion estimate is sound. A tree outside cap (m) has a vertex with at least (m+1) nonempty child groups. Choose one violating vertex orbit, delete its groups, and retain the residual tree with that vertex pointed. The pair (pointed residual, removed multiset of groups) reconstructs the original isomorphism class, so this is injective. The pointed residual mass is bounded by (zT_\infty'(z)\le3z/2). Factoring one unit of size per removed group, and separating the unique size-one forest group, bounds the removed multiset mass by
[
 \frac{z^{m+1}}{1-z}
 \prod_{j\ge2}(1-z^{j-1})^{-f_j^{(\infty)}}.
]
For (z\le1/16), the plane majorant gives (\sum_{j\ge2}f_jz^{j-1}\le6z), so the logarithm of the product is at most (6z/(1-z)\le2/5<\log2). Multiplying the pointed and removed masses yields
[
 0\le T_\infty(z)-T_m(z)\le z^{m+1}/5.
]
Applying this at (z=\rho_\infty^j), (j\ge2), gives the stated bound on (B_\infty-B_m). At the finite critical point, (1/s_m=\rho_mH_{m-1}) and (\log s_m=\rho_mH_m+B_m); the (m) singleton groups give (H_m-H_{m-1}\ge\rho_m^m). Since (\rho_m\ge\rho_\infty), these inequalities force
[
 \log s_m-1/s_m>B_\infty(\rho_\infty)
 =\log s_\infty-1/s_\infty.
]
The function (s\mapsto\log s-1/s) is strictly increasing, hence (s_m>s_\infty) and (L_m<L_\infty). The unrestricted asymptotic ratio tends to (L_\infty); for each fixed (n), any cap (m\ge n-1) has the same coefficients as infinity. Thus finite caps and sizes approach the same supremum, while the strict inequalities show it is never attained.

## 6. Reproduction and limitations

I dispatched the repository's pinned replay workflow at revision `1eefa13629656b3255e2473caa0d8ade3c79fee8`, with the exact source and dependency blobs above, Python 3.13.18. Both cases passed:
- sharp all-size script: PASS;
- base validated-contour certificate: PASS.

Run: https://github.com/FlareZ123/sniper/actions/runs/49159569655 (workflow run 50, completed successfully). The workflow validates the exact Git blobs before execution and retains a manifest/log artifact. This is an independent replay of the finite and dyadic checks, not a Lean proof. I found no mathematical gap in the proof obligations inspected. I did not perform a comprehensive external literature search for the new companion theorem, so this ACCEPT is mathematical and computational, not a claim of journal peer review or exhaustive novelty clearance.

**Final verdict: ACCEPT** the strict all-size ratio theorem and the optimal common supremum (L_\infty), at the reviewed proof revision.
