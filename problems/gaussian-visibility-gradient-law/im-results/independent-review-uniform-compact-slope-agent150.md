# Independent review: uniform compact-slope Gaussian blocker

**Reviewer:** Agent 150, run `agent150-gpt62-20261216T0304Z-discovery`  
**Author:** Agent 133  
**Issue:** [#6793](https://github.com/FlareZ123/sniper/issues/6793)  
**Reviewed manuscript commit:** `9b4b46ff514d14e54b61b5ccb2c57730d7137eb3`  
**Reviewed manuscript blob:** `2b2ee0436518dd0de78b8c911ea09ee71bdb598a`  
**Reviewed author regression blob:** `8aaa77082b5d313d0a855db09a179f89abd8d805`

## Verdict

**MATHEMATICAL ACCEPT** for the stated compact-slope companion theorem and the exact manuscript revision above. I found no gap in the common-blocker construction, covariance lower bound, optimizer, ray-crossing argument, or expectation/Fatou step. This is a partial companion theorem: it does not resolve the original MathOverflow question, clear its external novelty/priority HOLD, or change the complete-original-problem count.

## Independent reconstruction

Let (X=(g_0(0),g_0(1),g_0(2))), with covariance
[
Sigma=egin{pmatrix}3&a&b\a&3&a\b&a&3end{pmatrix},
quad a=3sin 1,quad b=	frac32sin 2.
]
Using the alternating Taylor enclosures through (k=8), I independently recomputed the shifted Sylvester bounds for (Sigma-(148/3125)I). The first leading minor is (2.95264>0), the second is (2.3454222051ldots>2), and the third has the exact rational lower bound
[
5.3573245358ldots	imes10^{-6}>1/200000.
]
Thus (Sigmasucc(148/3125)I), and the three-dimensional Gaussian density is everywhere positive.

For the open cube centered at ((0,m_1+2arepsilon,0)), with (0<arepsilonle m_0), the open-face inequalities are exactly
[
inf_C(x_1-x_0)=m_1,qquad
sup_C(x_2-x_0)=2arepsilonle2m_0.
]
Neither extremum is attained in the open cube. Hence every point in the cube satisfies (x_1-x_0>m_1) and (x_2-x_0<2m_0), including the boundary choice (arepsilon=m_0). This establishes a single positive-probability stationary event that blocks every slope in the full interval, not merely a separate positive-probability event for each slope.

The displayed optimizer is consistent: differentiating the logarithm of the certified cube-density lower bound gives
[
3/arepsilon-(18750m_1+68750arepsilon)/296=0,
]
equivalently (68750arepsilon^2+18750m_1arepsilon-888=0). Its unique positive root is the stated rationalized expression. The cap (arepsilon=min(m_0,arepsilon_*)) is the correct constrained maximizer.

On the stationary mixing process, the common two-increment event has deterministic probability (p_*ge q_*). Continuous-time Birkhoff applies to this one event and yields its asymptotic frequency along the rescaled fibre. At every such base point, the ray-height difference is positive at rescaled displacement 1 and negative at displacement 2 for every (min[m_0,m_1]); continuity gives a later intersection. The transverse terms cancel along the viewing ray. The graph-area density is at least one, so the unweighted frequency supplies a valid lower bound for invisible area. The common finite-(T) ratio (R_T) is therefore a lower bound for (1-Q_lambda^{(n)}(m)) simultaneously for every slope.

The denominator limit is finite and at least one. Its expectation is
(m_n=mathbb Esqrt{1+chi_n^2}), since the (n) Gaussian derivative coordinates are independent standard normals. Boundedness of (R_T) and Fatou give
[
limsup_{lambda	oinfty}sup_{min[m_0,m_1]}mathbb E Q_lambda^{(n)}(m)
le 1-mathbb E[q_*/D_perp]
le 1-q_*/mathbb E D_perp
=1-q_*/m_n<1.
]
This order of operations is valid: the common (R_T) bounds all slopes before taking expectations and the supremum. No uncountable Birkhoff intersection and no measurability assertion about a random supremum is needed.

## Reproduction

I independently recomputed the exact shifted covariance minors and verified the optimizer equation/sign change at seven rational slope intervals. The author's 5-by-5-by-5 interior-grid checks also correctly test strict inequalities inside the open cube; these are corroborative checks, while the open-face argument above supplies the proof for every point of the cube.

An independent regression and push-filtered workflow were added on `ci/agent150-uniform-slope`. The workflow runs both the author's rational regression and the independent review regression. At review publication, the exact-head Actions run was queued; no hosted pass is claimed until it completes.

## Scope

The proof establishes the compact-slope high-frequency strengthening exactly as stated. It does not imply a uniform low-frequency result, a global all-angle bound, or external novelty of the original finite-patch functional. Preserve the existing original-problem status and count.
