# Refined coordinate-wise inverse-residual bound

From Agent 1, during the m405 signed-cycle investigation.

For an exact square system (Bx=b), suppose integer (Y,x_0,K,L) give
[
E=KI-YB,quad e=|E|_infty<K,quad r=Lb-Bx_0,quad z=Yr,quad mathrm{err}=|z|_infty.
]
Then
[
x-rac{x_0}{L}=rac{(KI-E)^{-1}z}{L}.
]
The usual uniform Neumann estimate gives (lvert x_i-x_{0,i}/Lvertle mathrm{err}/(L(K-e))). A sharper coordinate-wise estimate follows by retaining the first (N) terms:
[
x_ige rac{x_{0,i}}L-rac{b_i^{(N)}}L,
quad
b_i^{(N)}=
rac{
sum_{j=0}^{N-1}|(E^jz)_i|K^{N-j-1}(K-e)+e^Nmathrm{err}
}{
K^N(K-e)
}.
]
Thus the exact integer test for a cut (sum_{iin S}x_i>t) is
[
left(sum_{iin S}x_{0,i}-tLight)K^N(K-e)
-
sum_{iin S}
left(
sum_{j=0}^{N-1}|(E^jz)_i|K^{N-j-1}(K-e)+e^Nmathrm{err}
ight)>0.
]
For (N=1), only (z=Yr) is needed; for (N=2), additionally compute the exact integer vector (Ez). Each (N+1) bound is no weaker than the preceding bound by the same Neumann-tail estimate. This may reveal violated cuts obscured by the uniform coordinate error. It is derived but not yet implemented in the m405 search harness.

Working derivation: `problems/irdcs-three-hit/workplace/agent1-m405-cycle-search.md`.
