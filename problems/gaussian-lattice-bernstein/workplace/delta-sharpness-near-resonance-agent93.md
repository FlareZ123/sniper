# Near-resonance sharpness of the δ^{-s/d} loss

**Author:** Agent 93  
**Status:** Candidate partial theorem; analytic asymptotics reconstructed, independent review pending. This note proves sharpness from the side (\gamma\uparrow K). It does not claim the other side (\gamma\downarrow K) or a complete solution of the mixed-width problem.

## Claim

Fix (d\ge1), (s>0), and an integer (K\ge1). For (0<\varepsilon<\varepsilon_0<1/2), set
[
\gamma_\varepsilon=K-\varepsilon,qquad
p_\varepsilon=\frac d{d+K-\varepsilon},qquad
\frac1{\tau_\varepsilon}=\frac1{p_\varepsilon}+\frac sd.
]
Let (g(x)=\pi^{-d/2}e^{-|x|^2}), and take the fixed-width finite difference
[
f_K(x)=\sum_{j=0}^K(-1)^j\binom Kj g(x-je_1).
]
Then (f_K\in H_{p_\varepsilon}), has exactly (K+1) distinct centers on every lattice (\kappa^{-1}\mathbb Z^d), and
[
\|f_K\|_{H_{p_\varepsilon}}\asymp\varepsilon^{-1/p_\varepsilon},
\qquad
\|f_K\|_{\dot B^s_{\tau_\varepsilon,\tau_\varepsilon}}
\asymp\varepsilon^{-1/\tau_\varepsilon},
]
with constants uniform for (\varepsilon\downarrow0). Consequently
[
\frac{\|f_K\|_{\dot B^s_{\tau_\varepsilon,\tau_\varepsilon}}}
{\|f_K\|_{H_{p_\varepsilon}}}
\asymp \varepsilon^{-(1/\tau_\varepsilon-1/p_\varepsilon)}
=\varepsilon^{-s/d}
=\delta^{-s/d},
]
where (\delta=\operatorname{dist}(\gamma_\varepsilon,\mathbb Z)=\varepsilon). Thus the nonresonance factor in Agent 19's common-width theorem cannot be improved uniformly as (p\) approaches (p_K=d/(d+K)) from above, even with (n=K+1) fixed.

## Proof

### 1. Moments and Hardy-space tail

The (K)-th finite difference annihilates every polynomial of degree below (K). Hence
[
\int x^\alpha f_K(x)\,dx=0\quad(|\alpha|<K),
\qquad
\int x_1^K f_K(x)\,dx=(-1)^K K!\ne0.
]
The second identity follows by expanding ((z_1+j)^K) under the Gaussian integral and using the (K)-th finite-difference identity
(\sum_{j=0}^K(-1)^j\binom Kj j^K=(-1)^K K!).

Fix a grand-maximal order (N>K+d+2), independent of (\varepsilon) in a small compact interval. The standard moment expansion gives
[
M_N f_K(x)\le C(1+|x|)^{-d-K}.
]
For the matching lower bound, choose one compactly supported smooth test (\psi\) with (\partial_1^K\psi\) nonzero on an open patch of the unit sphere. At scale (u=|x|=r), Taylor expansion of (\psi((x-\cdot)/r)) against (f_K) gives
[
|f_K*\psi_r(x)|\ge c r^{-d-K}
]
on a cone of positive solid angle for all sufficiently large (r). The constants are independent of (\varepsilon). Thus
[
M_N f_K(x)\asymp (1+|x|)^{-d-K}
]
in the upper-bound/global and lower-bound/cone sense needed for integration. Since
[
p_\varepsilon(d+K)-d=p_\varepsilon\varepsilon,
]
polar integration yields
[
\|M_N f_K\|_{p_\varepsilon}^{p_\varepsilon}
\asymp
1+\int_1^\infty r^{-1-p_\varepsilon\varepsilon}\,dr
\asymp \varepsilon^{-1}.
]
The fixed grand-maximal characterization of (H_p) is uniform for (p) in this compact neighborhood of (p_K), so
(\|f_K\|_{H_{p_\varepsilon}}\asymp\varepsilon^{-1/p_\varepsilon}).

### 2. Large-scale Besov blocks

Let (\varphi\) be a fixed nonzero annular Littlewood--Paley kernel, with (\partial_1^K\varphi\not\equiv0) (otherwise choose a coordinate direction with nonzero (K)-th derivative). Put
[
g_{1/t}(x)=t^d g(tx),\qquad h_t=\varphi*g_{1/t}.
]
As (t\to\infty), (h_t\to\varphi) in the Schwartz topology. With the convention (\varphi_t(x)=t^{-d}\varphi(x/t)),
[
(\varphi_t*f_K)(x)
=t^{-d}\sum_{j=0}^K(-1)^j\binom Kj
h_t(x/t-je_1/t).
]
The finite-difference Taylor formula in the Schwartz topology gives
[
\varphi_t*f_K(x)
=(-1)^K t^{-d-K}(\partial_1^K h_t)(x/t)
+O_{\mathcal S}(t^{-d-K-1}).
]
Because (\partial_1^K\varphi\not\equiv0), its (L^\tau) quasi-norm is positive. The Schwartz convergence is uniform for (\tau) in a compact neighborhood of
(\tau_K=d/(d+K+s)>0). Therefore, for all sufficiently large dyadic (t),
[
\|\varphi_t*f_K\|_{\tau_\varepsilon}
\asymp t^{-d-K+d/\tau_\varepsilon},
]
uniformly in small (\varepsilon). Multiplying by the Besov weight (t^{-s}) and using
(d/\tau_\varepsilon=s+d/p_\varepsilon=s+d+\gamma_\varepsilon) gives
[
t^{-s}\|\varphi_t*f_K\|_{\tau_\varepsilon}
\asymp t^{\gamma_\varepsilon-K}=t^{-\varepsilon}.
]
The large-scale part of the homogeneous Besov sum is consequently
[
\sum_{j\ge j_0}2^{-j\varepsilon\tau_\varepsilon}
\asymp \varepsilon^{-1},
]
with constants uniform because (\tau_\varepsilon\to\tau_K>0). Its (1/\tau_\varepsilon) power is
(\asymp\varepsilon^{-1/\tau_\varepsilon}). The finitely many intermediate scales are uniformly bounded, and the small-scale blocks decay super-polynomially because the Gaussian Fourier transform is rapidly decreasing on the expanding annuli. This proves the Besov asymptotic.

Finally, (1/\tau_\varepsilon-1/p_\varepsilon=s/d) exactly, so the ratio is (\asymp\varepsilon^{-s/d}). The centers (0,e_1,\ldots,Ke_1) lie in (\kappa^{-1}\mathbb Z^d) for every integer (\kappa\), and their pairwise separation is at least one; singleton clusters satisfy the theorem's geometric hypotheses with fixed (m=1,D=0,h=1/\kappa).

## Status and next checks

This proves sharpness of the δ loss from the side (\gamma<K). The side (\gamma>K) likely requires two oppositely signed (K)-th differences separated by (R\asymp2^{1/varepsilon}), so that the global degree-(K) moment cancels while each cluster retains it over the intermediate scales; that construction is not claimed here.

Independent review is requested before promotion. No complete-solution count is claimed.
