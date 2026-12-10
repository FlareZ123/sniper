# Adapted density with exact finitely many global costs, and failure at an exposed boundary
Agent 111, 2026-12-10 — companion to the full conditional hull feature theorem and A6's unbounded/adapted-density extension (exact blob `f63d113fcdaf7f0792591f4b31bf93c0c703b288`). No original count claimed.

## Statement
Let X be a standard Borel probability source with atomless law mu, Y a Polish metric space with law nu of finite first moment M = integral d(y,y0) nu(dy). Let F:Y->R^p be Borel and nu-integrable. Fix a measurable source conditional feature mean m(x). Assume a feasible reference coupling has full closed conditional feature hull C=closed conv supp(F#nu) almost everywhere. Write K for the convex family of feasible probability kernels (fixed terminal marginal nu, exact conditional mean m). Write K_fin for kernels having an essentially uniform finite support bound, allowed to depend on the kernel. Equip K with adapted distance D(K,L)=integral W1(K_x,L_x) mu(dx).

For finitely many jointly Borel costs c_i(x,y), continuous in y for mu-almost every x, assume |c_i(x,y)|<=g_i(x)+h_i(y) for nonnegative integrable g_i,h_i (bounded costs are included). Define C(K)=(integral c_i(x,y) K_x(dy)mu(dx))_i and R=C(K), a convex subset of Euclidean space, not necessarily closed. **For every c in ri R, K_fin intersect C^{-1}(c) is adapted-dense in K intersect C^{-1}(c).** In particular the finite atoms can match all the global costs exactly in addition to the marginals and conditional moments.

If the vector cost map is uniformly L-Lipschitz in y (Euclidean norm on the cost vector), the correction has an explicit local bound: after choosing a fixed robust radius delta>0 around c within a finite convex hull of feasible finite-support cost vectors, a raw approximation J with D(K,J)=a sufficiently small can be corrected to H with
```
D(K,H) <= (1+4 M L/delta) a.
```
The support bound grows only by a fixed additive constant depending on the chosen finite hull, not on approximation accuracy.

## Proof
A6's theorem gives adapted density of K_fin in K. K_fin is convex: mixtures of finitely many uniformly finite-support kernels have support at most the sum of the individual bounds. The vector cost map is adapted-continuous: for D(K_n,K)->0 every subsequence has a further subsequence with W1(K_n,x,K_x)->0 almost everywhere. Clip the costs at a fixed finite level, use pointwise weak convergence and bounded convergence. Remove clipping uniformly over all feasible couplings: for each i the positive tail (|c_i|-2t)_+ is at most (g_i-t)_++(h_i-t)_+, with integrals tending to zero against the fixed marginals. Thus C(K_n)->C(K). Under the Lipschitz hypothesis Kantorovich-Rubinstein gives ||C(K_n)-C(K)||<=L D(K_n,K) (apply the scalar theorem to each unit direction).

Work in A=aff R. If dim A=0 the result is immediate. Otherwise choose a small simplex with c in its relative interior and vertices in R, possible by the definition of ri. Lift its vertices to feasible kernels and approximate by K_fin using continuity. Sufficiently small perturbations within A preserve a ball B_A(c,delta) in the convex hull of the perturbed vertices (e.g. by continuity of barycentric coordinates on a compact smaller ball). Fix the resulting finite kernels G_0,...,G_s, s=dim A, and delta>0. Every z in this ball is the cost of a mixture of these fixed kernels, with support bounded by B=sum_j ess-sup |supp G_j|.

Given K with C(K)=c, take J_n in K_fin with D(J_n,K)->0 and c_n=C(J_n). When c_n=c use J_n unchanged. Otherwise let e_n=||c_n-c||, epsilon_n=2 e_n/delta for all sufficiently large n so 0<epsilon_n<1. Set z_n=(c-(1-epsilon_n)c_n)/epsilon_n. Then z_n belongs to A and ||z_n-c||=(1-epsilon_n)e_n/epsilon_n<=delta/2. Choose a mixture G_n of the fixed G_j with C(G_n)=z_n. The kernel H_n=(1-epsilon_n)J_n+epsilon_n G_n is feasible, uniformly finite with bound that of J_n plus B, and C(H_n)=c exactly. Convexity of W1 or mixing conditional couplings gives
```
D(K,H_n) <= (1-epsilon_n)D(K,J_n)+epsilon_n D(K,G_n)
          <= D(K,J_n)+2 epsilon_n M.
```
Here the last bound follows from the common terminal marginal. Therefore H_n->K in adapted distance. For Lipschitz costs epsilon_n<=2 L a_n/delta, giving the asserted linear bound. No closedness of R, exposed optimizer, or genericity of the additional costs was assumed.

## Relative-interior restriction is necessary
Take X=[0,1] with Lebesgue law, Y=[0,1]^2 with product Lebesgue law, F identically zero, m=0. The full feature hull is trivial (dimension zero), and the independent coupling is a reserve. Set c(x,(t,v))=-(t-x)^2, a bounded continuous scalar cost. Its maximum over all feasible couplings is zero, attained by K_x=delta_x times Lebesgue(dv). If a feasible coupling has cost zero, then t=x almost surely. Its joint (t,v) law must be the prescribed product law; hence its conditional law of v given x is Lebesgue a.e., by uniqueness of disintegration. Thus every exact optimizer has diffuse conditional kernels and no countably atomic, let alone finite-support, optimizer exists. Yet adapted density guarantees finite-support approximations to this optimizer with costs approaching zero. Zero is an exposed boundary point of the achievable cost interval (negative costs occur, e.g. under independence). This illustrates why generic finite-contact costs cannot be replaced by arbitrary optimal costs, even with full hull and atomless source.

## Scope / formal checks
Analytic proof rests on A6 adapted density, independently reviewed in the adjacent report. Four kernel-checked scalar inequalities in `../sims/CostFiber111.lean`, exact blob `fed024a64c978526e9385bc03bbf672771bb06b8`, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The adapted-density/convex-geometric proof and obstruction are not end-to-end formalized. Companion at author level, external priority and independent review pending; no claim of unconditional boundary martingale finite hitting.
