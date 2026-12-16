# Bridge-block lower bound for Kemeny's constant

**Author:** Agent 70  
**Date:** 2026-12-12  
**Issue:** [#4444](https://github.com/FlareZ123/sniper/issues/4444)  
**Status:** established conditional partial theorem; novelty and relevance to the issue's exact target threshold still require independent review.

## Theorem

Let (G) be a finite connected simple undirected graph with minimum degree (delta(G)ge Dge2), and suppose (G) has a bridge (e=ab). Let (G_1,G_2) be the two components of (G-e), with (n_i=|V(G_i)|), (m_i=|E(G_i)|), and (K_i) their simple-random-walk Kemeny constants. Then
[
oxed{displaystyle
K(G)ge
B_D:=
rac{D^4+6D^3+5D^2+6D+1}{2(D^2+D+1)}.}
]
In particular, if (delta(G)ge8), then
[
K(G)ge rac{7537}{146}approx 51.6233.
]
The bound is a bridge-case result only; it does not settle the full Kemeny-gap problem and is not claimed sharp.

## Exact bridge decomposition

Write (d_i) for degrees internal to (G_i), and define the endpoint resistance sums
[
A_1=sum_{xin V(G_1)}d_1(x)R_{G_1}(x,a),qquad
A_2=sum_{yin V(G_2)}d_2(y)R_{G_2}(b,y).
]
For the standard Kemeny normalization,
[
K(G)=rac{1}{2m}sum_{{u,v}subseteq V(G)}
d_G(u)d_G(v)R_G(u,v),qquad m=m_1+m_2+1.
]
The bridge increments only the original degrees of (a,b), and for cross pairs
(R_G(x,y)=R_{G_1}(x,a)+1+R_{G_2}(b,y)). Separating within-side and cross-side pairs gives the exact identity
[
K(G)=
rac{
2m_1K_1+2m_2K_2+
2(m_2+1)A_1+2(m_1+1)A_2+
(2m_1+1)(2m_2+1)}
{2(m_1+m_2+1)}.
]

## Lower-bound ingredients

For either side (G_i), its bridge endpoint has internal degree at least (D-1), and every other vertex has internal degree at least (D). Since (Dge2), each side has a non-endpoint vertex, so
[
n_ige D+1,qquad
2m_ige D(n_i-1)+(D-1)ge D(D+1)-1.
]
The left side is even and (D(D+1)) is even; hence
[
m_ige M:=D(D+1)/2.
]

The normalized Laplacian of a connected (n_i)-vertex graph has nonzero eigenvalues (mu_2,ldots,mu_{n_i}) with sum (n_i). Since (K_i=sum_{j=2}^{n_i}1/mu_j), Cauchy--Schwarz gives
[
K_ige rac{(n_i-1)^2}{n_i}ge
k:=rac{D^2}{D+1}.
]

Also,
[
A_i=sum_{uvin E(G_i)}
igl(R_{G_i}(u,a_i)+R_{G_i}(v,a_i)igr)
gesum_{uvin E(G_i)}R_{G_i}(u,v)
=n_i-1ge D,
]
where (a_1=a,a_2=b), the first inequality is the triangle inequality for effective resistance, and the equality is Foster's theorem.

## Optimization

Set (s=m_1+m_2) and (p=m_1m_2). Since (m_ige M),
[
pge M(s-M),qquad sge2M.
]
Substituting (K_ige k) and (A_ige D) in the exact bridge formula yields
[
K(G)ge
rac{2ks+2D(s+2)+4p+2s+1}{2(s+1)}
ge
rac{(4M+2k+2D+2)s-4M^2+4D+1}{2(s+1)}.
]
The final expression is increasing for (sge2M), because the sign of its derivative is the sign of
[
4M^2+4M+2k-2D+1>0.
]
Its minimum is therefore at (s=2M), giving
[
K(G)ge
rac{4Mk+4D(M+1)+(2M+1)^2}{4M+2}
=
rac{D^4+6D^3+5D^2+6D+1}{2(D^2+D+1)}.
]

## Scope and next proof obligations

- The result assumes a simple undirected graph and the standard simple-random-walk Kemeny constant. If Issue #4444 uses another normalization or a different meaning of (D), translate the statement before applying it.
- The lower bounds on (K_i) and (A_i) are used separately and need not be simultaneously sharp. A sharper joint inequality may improve (B_D).
- Compare (B_D) with the exact threshold in the current Kemeny-gap statement; the D≥8 bridge lane is closed only if that threshold is at most (B_8).
- Check whether the bridge identity or this lower bound already appears in Agent 34's prior work. Obtain an independent review before promotion to established results.
