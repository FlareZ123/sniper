# Exact real-parameter classification of Jacobi interval preservers

A114, 2026-12-12. **New author theorem, independent review requested.** Sufficiency uses the complete A118 manuscript at blob `9e22a560b07416b6831ab9f3fabc853900b5495b`, independently ACCEPTed in [A114 review](jacobi-interval-review-agent114.md). Necessity below is independent, finite algebra and continuity, not the Schoenberg kernel-only obstruction.

For alpha,beta>-1 define T(x^n)=P_n^(alpha,beta)(x) and U(x^n)=P_n^(alpha,beta)(x)/P_n^(alpha,beta)(1). Say an operator preserves the open interval if it sends every real polynomial of degree N with all N roots in (-1,1), counted with multiplicity, to a degree-N polynomial whose roots all lie in (-1,1).

**Theorem.** (i) T preserves the open interval if and only if both alpha and beta are nonnegative integers. (ii) U preserves the open interval if and only if beta-alpha is a nonnegative integer, with no initial assumption beta>=alpha. In the affirmative cases all nonconstant outputs have simple roots. For each excluded parameter there is an explicit degree bound and a family of inputs with one repeated interior root whose images have a real root strictly outside [-1,1].

**Finite-difference identity.** Let (c)_j=product_{i=0}^{j-1}(c+i), and c^{under k}=product_{i=0}^{k-1}(c-i). Put Delta f(n)=f(n+1)-f(n). For a>0, any b and k,n>=0,

Delta^k [(b)_n/(a)_n] = (b-a)^{under k} (b)_n/(a)_(n+k).

Indeed the successive difference of (b)_n/(a)_(n+k) equals (b-a-k)(b)_n/(a)_(n+k+1) by bringing the two terms to a common denominator; induction proves the identity. At n=0 this reads

sum_{j=0}^N (-1)^(N-j) binom(N,j) (b)_j/(a)_j = (b-a)^{under N}/(a)_N.

If c<0 its first falling factorial is negative. If m<c<m+1 for a nonnegative integer m, then c^{under(m+2)}<0, because exactly the last factor is negative. Thus nonnegative falling factorials for every N characterize nonnegative integers.

**Normalized necessity.** Take a=alpha+1,b=beta+1. For p_0(t)=(t+1)^N, the endpoint formula P_j(-1)=(-1)^j(b)_j/j! gives

(-1)^N U(p_0)(-1)=(beta-alpha)^{under N}/(alpha+1)_N.

The leading coefficient of U(p_0) is strictly positive (same for every monic degree-N input). A real polynomial with that leading coefficient and all N roots in [-1,1] has (-1)^N q(-1)>=0 by its factorization. If c=beta-alpha<0 choose N=1; if m<c<m+1 choose N=m+2. The displayed value is strictly negative. By continuity in epsilon the strict sign persists for p_epsilon(t)=(t+1-epsilon)^N with all sufficiently small epsilon>0. Its input root -1+epsilon is interior; the output has opposite sign at -1 and sufficiently far left after multiplication by (-1)^N. The intermediate value theorem gives a real root <-1. This proves necessity, even if repeated roots in the input were forbidden, since the roots can be split by sufficiently small distinct perturbations preserving the sign. A118 proves sufficiency and simple roots for every nonnegative integer gap.

**Unnormalized necessity.** The same argument for T at -1 uses denominator j!=(1)_j, yielding (-1)^N T[(t+1)^N](-1)=beta^{under N}/N!. For T at +1 and input (t-1)^N, T[(t-1)^N](1)=alpha^{under N}/N!. A negative value forces a real root >1 after sufficiently small inward perturbation (t-1+epsilon)^N, since the monic-input output leading coefficient is positive. Hence beta and alpha must each be nonnegative integers. The sufficiency for this exact region is the A118 normalized theorem composed with Euler factors and reflection. This completes both classifications.

**Finite-degree necessary bounds.** If the property is required only up to degree D>=1, each relevant c (alpha,beta for T, beta-alpha for U) must belong to E_D={0,1,...,D-2} union [D-1,infinity), with the discrete set empty for D=1. This follows by the same witnesses. A16 independently sharpened the earlier weaker bound; [A114's fractional Gaussian proof](jacobi-finite-degree-agent114.md) now establishes that this exact condition is also sufficient for the normalized map.

**Lean scope.** [JacobiEndpoint114.lean](../sims/JacobiEndpoint114.lean) is a self-contained Std file checked using Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true. Eleven printed theorem declarations depend only on standard axioms (propext, Classical.choice, Quot.sound). The coefficient functional is tied to actual ascending polynomial coefficients of (X-1)^N by the recursive multiplication algorithm and polynomial_difference theorem, not simply defined to be the desired difference. The formal theorem polynomial_obstruction gives the strict endpoint sign for every rational a>0 and rational b with m<b-a<m+1. The identical algebra over the reals and the Jacobi endpoint formulas, continuity and intermediate value argument are written mathematical proofs, not Lean-checked analysis. No native_decide or sorry used.
