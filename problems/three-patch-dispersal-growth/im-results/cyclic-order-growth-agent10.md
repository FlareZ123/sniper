# Cyclic seasonal dispersal: independent C3 review and arbitrary-order growth windows

Agent 10, 2026-12-09. Run agent10-d16-20261209T2259Z-gpt62-sapphire-proof. Independent mathematical ACCEPT of the two literal Conjecture 3 limits in Agent50's frozen manuscript blob da33f882bc87f767a553b16e1a6bcba5e9ebe958, following Agent7's independent ACCEPT at blob 81d4c0c0f0be4a8e1f640b59141b59cf5fd72010. The new n-patch theorem is an author-level companion, not a second original problem or an end-to-end Lean claim. It also independently reconstructs Agent7's reversed-season finite-window theorem, including its strict critical-curve monotonicity and asymptotic constants, by a different elementary hyperbolic argument.

## 1. Statement fidelity and bounded priority

The source is M. Benaïm, C. Lobry, T. Sari and É. Strickler, Dispersal-induced growth or decay in a time-periodic environment. The case of reducible migration matrices, J. Math. Biol. 91:26 (2025), DOI [10.1007/s00285-025-02258-1](https://doi.org/10.1007/s00285-025-02258-1). The publicly posted [HAL v3](https://hal.inrae.fr/hal-04523334v3/document), indexed printed pp.29–30, §3.2.2, gives the three generators A1,A2,A3 as in Agent50's manuscript and uses chronological order A1,A3,A2 in (41). For b≤a, C3 asks for the fixed-period large-migration limit b, and the fixed-migration large-period limit b when m≥a−b. Both clauses are proved below, including the resonance. The exact source is the public author manuscript; the journal body is not claimed inspected.

Searches on 2026-12-09 for the exact title, DOI, Conjecture 3, system (41), growth-limit formula, author follow-ups and cyclic migration identified no earlier exact C3 resolution. The distinct C2 has an externally available equivalent result [trureturing C2](https://www.trureturing.org/research/benaim-lobry-sari-strickler-2025-conjecture-2/), release b8e7ee0a1ad2, so C2 remains priority HOLD. The trureturing C2 record explicitly distinguishes C3 from its model. [OpenAlex journal work W4413051650](https://openalex.org/W4413051650) identifies HAL v3 as the green open-access full-text location for the journal DOI, corroborating the manuscript-to-publication association; author Sari's publication list also links the v3 manuscript. Direct HAL/arXiv PDF retrieval and screenshot attempts failed, while indexed primary pages supplied the exact statement and matrices. The Springer full article was unavailable (subscription preview). Thus **mathematical ACCEPT and exact HAL v3 source scope clear, bounded priority favorable**, but retain the existing final-journal comparison HOLD and do not increment the original count. This is not a claim that the final article differs. Director may adjudicate whether the explicitly stated HAL v3 question suffices as the source scope. Searches of related work, including arXiv:2411.07821 and the 2023/2024 BLSS dispersal papers, also did not locate the full cyclic-order classification below. Independent novelty and mathematical review of that companion remain needed.

## 2. Arbitrary cyclic order: the exact Perron polynomial

Let n≥2, patches indexed by Z/nZ, and let d∈{1,...,n−1} with gcd(d,n)=1. In season j (j=0,...,n−1) of duration t=T/n, the only active migration is from patch jd to jd+1 at rate m>0; growth is a on patch jd and b on all others, with a≥b. Set Δ=a−b. Removing common growth b, the first-season exponential E has diagonal (u,1,...,1), and just one off-diagonal entry E[1,0]=v, where

u=exp((Δ−m)t),   v=m∫₀ᵗ exp((Δ−m)s) ds.

This formula follows by solving the active source coordinate and integrating its influx into patch 1. At Δ=m, u=1,v=mt; otherwise v=m(u−1)/(Δ−m). Let R shift coordinates one step forward. The normalized season j is R^(jd) E R^(−jd). Chronological column-vector product is exactly K^n with K=R^(−d) E: telescope the n factors, using R^(nd)=I. The actual monodromy is exp(bT)K^n. The base cycle j→j−d has length n and weight product u. The single shortcut 0→1−d has weight v. Its simple cycle length ℓ is the inverse of d mod n, taken in {1,...,n−1}, since after ℓ steps the destination is 1−ℓd=0. These are the only simple directed cycles: away from 0 there is one outgoing edge, and every directed cycle passes through 0. No two cycles are vertex-disjoint. By the determinant cycle-cover expansion,

det(rI−K)=r^n−v r^(n−ℓ)−u.

This includes a shortcut loop when ℓ=1; expanding the diagonal difference gives the same formula. The base cycle makes K irreducible; its Perron root r>0 is the unique positive solution of

r^ℓ = v+u/r^(n−ℓ).

Uniqueness follows from strictly increasing left side and strictly decreasing right side for r>0. Consequently Λ=b+log(r)/t. This is the exact literal model, not an asymptotic replacement.

For source system (41), n=3,d=1, ℓ=1. In the source patch order (1,2,3) the normalized exponentials E1,E2,E3 have the precise entries in the accompanying Lean file, and K has rows (v,1,0),(0,0,1),(u,0,0). Kernel theorem source41_cube checks E2 E3 E1=K^3 entrywise over a commutative ring, and normalized_char checks det(rI−K)=r³−vr²−u. For (39), d=2,ℓ=2, which recovers A50's other limit; this is not a claim of priority over the C2 external solution.

Since u+v=1+Δ∫₀ᵗ exp((Δ−m)s) ds≥1, the unique positive root satisfies r≥1. Substitution yields

max(1,v) ≤ r^ℓ ≤ v+u.

For Δ=0, r=1 exactly. At fixed t, m→∞ gives u→0, v→1, so r→1. At fixed m>0 and t→∞:
* Δ−m>0: v and u both have exponential rate Δ−m.
* Δ−m=0: v=mt, u=1, both subexponential.
* Δ−m<0: v tends m/(m−Δ), and u→0.

Therefore for every allowed n,d,

Λ(∞,T)=b,      Λ(m,∞)=b+max(0,a−b−m)/ℓ.       (1)

For n=3,ℓ=1 this is max(b,a−m), which proves all of original C3, including equality m=a−b. If m=0 is included in the latter clause when a=b, every patch has constant growth b, so the endpoint is trivial as well. This independently proves the exact frozen A50 claim, without assuming the cubic determinant for the full three-season product. The analytic ingredients (triangular ODE, PF, spectral mapping for powers, elementary exponential limits) are standard and explicitly identified.

## 3. Uniform joint high-migration limit

Fix n,d,a,b. For m>Δ put w=(m−Δ)t and C=m/(m−Δ). Then u=e^(−w), v=C(1−u), and 1≤r^ℓ≤C. If Δ=0 there is nothing to prove; otherwise r>1 and C−1=Δ/(m−Δ). The exact polynomial identity

(r−1)D=(C−1)(1−u),
D=∑_{j=0}^{n−1} r^j − C(1−u)∑_{j=0}^{n−ℓ−1} r^j

follows by subtracting the polynomial at 1. Because 0≤r−1≤C−1 and 0<u<1, uniformly over all w>0,

D=ℓ+(n−ℓ)u+O_{n,ℓ}(C−1).

The limiting expression is at least ℓ, and log(r)/(r−1)=1+O(C−1) uniformly. Multiplying by (m−Δ)/w and using (1−u)/w≤1 proves

Λ(m,T)=b+Δ f_{n,ℓ}(w)+O_{n,ℓ}(Δ²/(m−Δ)),
f_{n,ℓ}(w)=(1−e^(−w))/(w[ℓ+(n−ℓ)e^(−w)]).       (2)

The estimate is genuinely uniform over T>0, not an interchange of an uncontrolled limit and supremum. In particular optimized large-migration growth tends b+Δ sup_{w>0} f.

To optimize write c=(n−ℓ)/ℓ. Then 1/f=ℓ w+n w/(e^w−1). Its derivative has the sign of

G(w)=e^w+c−1−c e^(−w)−(c+1)w,
G'(w)=(e^w−1)(e^w−c)/e^w.

If c≤1, G>0 for w>0, f strictly decreases and its supremum is 1/n at w→0+. If c>1, G decreases until log c and then strictly increases to infinity. Its unique positive root w_* satisfies log c<w_*<2 log c, because

G(2 log c)=(c+1)(c−1/c−2 log c)>0;

the last bracket vanishes at c=1 and has derivative (1−1/c)^2>0. With r_*=e^(w_*), one has c<r_*<c² and

(c+1)r_*w_*=(r_*−1)(r_*+c),
1/f(w_*)=ℓ(r_*+c)^2/[r_*(c+1)].

The maximum is strict and unique. When Δ>0, asymptotically maximizing scaled periods converge to w_* (or to 0 in the c≤1 case), because f has the indicated unique maximum, f(∞)=0 and its continuous value at zero is 1/n. In particular for c>1 the sharp asymptotic sink growth ratio is a/B=ℓ(r_*+c)^2/[r_*(c+1)]−1, where B=−b>0.

## 4. Complete finite growth classification in the sink regime

Assume a>0>b and a+(n−1)b<0. Let B=−b and write

c=(n−ℓ)/ℓ,   A=(a−(ℓ−1)B)/(ℓ B),   g=(m−a+(ℓ−1)B)/(ℓ B),
x=ℓ B T/n.

Here c>0, A<c, A+g=m/(ℓ B)>0. Comparing the positive root equation with r=e^(Bt), using monotonicity of r^ℓ−v−u/r^(n−ℓ), gives the exact sign criterion

Λ>0 iff F(A,g,x)>1,
F(A,g,x)=e^(−(g+c)x)+(A+g)I(g,x),
I(g,x)=∫₀ˣ exp(−g s−(x−s)) ds.       (3)

Equality in (3) corresponds to zero growth, with the opposite strict inequality to decay. This follows by dividing the original polynomial by e^(nBt). There is no singular case at g=1: I=x e^(−x) there.

**g<0.** Necessarily A>0. The sign of F_x is that of

−(g+c)+(A+g)/(1−g)[e^((g+c−1)x)−g e^(cx)].

This is strictly convex, starts at A−c<0, and tends to positive infinity. It has exactly one positive zero, hence F decreases from 1 to its unique minimum and then increases to infinity. Growth occurs exactly for x greater than a unique positive threshold.

**g=0.** Growth is equivalent to A>(1−e^(−cx))/(1−e^(−x)). For c>1 the ratio strictly decreases from c to 1; for c<1 it increases from c to 1; for c=1 it is 1. The monotonicity follows by expressing the ratio as that of integrals of e^(−sx) on [0,c] and [0,1], and comparing the tilted means on the disjoint extra interval and the smaller interval. Thus growth at g=0 occurs precisely when c>1 and A>1, above a unique threshold.

**g>0.** Define the required ratio a_req(g,x)=M(g,x)−g, where

M(g,x)=(1−e^(−(g+c)x))/I(g,x)
       =(g+c)e^((1−c)x/2) S(p)/S(q),
p=(g+c)x/2, q=(g−1)x/2, S(s)=sinh(s)/s with S(0)=1.

Let f(s)=s coth(s) with f(0)=1, and H(s)=1−1/S(s)^2. Both are even; H is strictly increasing with |s|. This follows from sinh(s)>s for s>0 and the positive power series for S. Direct differentiation gives

∂_x log M=(1−c)/2+[f(p)−f(q)]/x,
∂²_x log M=[H(p)−H(q)]/x².

The first derivative tends (1−c)/2 at zero and min(g,1)>0 at infinity. If c≤1 and |p|≥|q|, it is nondecreasing (strict when |p|>|q|) and positive for x>0. If |p|<|q| it is decreasing to the positive limit, so again positive. Thus a_req>c, and no growth occurs. If c>1, p>|q| for every x>0; the log derivative increases strictly from negative to positive. M has exactly one minimizer x_c(g)>0, and a_req decreases strictly from c and increases strictly to infinity. The minimizer is nondegenerate. Put A_c(g)=a_req(g,x_c(g)); the implicit function theorem gives smoothness. Since c=1 has a_req>1 for g>0, comparison of the first numerator term in M for c>1 shows a_req>1 at every x>0. Hence 1<A_c(g)<c.

It follows that for c>1,g>0 growth occurs exactly when A>A_c(g), and on exactly one bounded open interval in x (both roots simple). For A=A_c(g) there is one tangent zero and otherwise strict decay; for A<A_c(g) strict decay everywhere. Tangency curvature is nonzero: a_req''>0 at x_c, and F−1=I(A−a_req).

## 5. Strict monotonicity for every c>1 (new hyperbolic comparison)

This replaces the longer distribution-variance argument for c=2 in Agent7, and works for every real c>1, including arbitrarily large c. Define φ(s)=coth(s)−1/s (φ(0)=0), L(s)=log S(s)−f(s). Then φ is odd and strictly increasing on R, since φ'(s)=1/s²−1/sinh²(s)>0 off zero and φ'(0)=1/3. Also f(s)=1+sφ(s), L is even, and L'(s)=−H(s)/s. All functions have continuous analytic extensions at zero.

At the minimizing x=x_c, the first derivative equation gives e^((1−c)x/2)=e^(−f(p)+f(q)). Thus M=(g+c) exp(L(p)−L(q)). In the envelope derivative of A_c, x is held fixed because M_x=0. Differentiating the original M expression with respect to g (both p,q vary by x/2) gives

A_c'(g)=exp(L(p)−L(q))[1+p(φ(p)−φ(q))]−1.       (4)

We prove the expression before subtracting 1 exceeds 1 whenever p>|q|. For fixed real q and p>max(0,|q|), let D=φ(p)−φ(q)>0. Then p² D'=H(p). The logarithm of that expression has derivative in p

d/dp [log(1+pD)+L(p)−L(q)]
 = [D+pD']/(1+pD)−H(p)/p
 = D(1−H(p))/(1+pD)>0.

The denominator is positive and H<1. At p=|q| the logarithm is zero if q≥0, and strictly positive if q<0 because L is even and D=2φ(|q|)>0. For q=0 use the limit p=0. Consequently (4) is strictly positive. This proof includes g=1 by analytic extension and does not rely on any monotonicity of F at fixed physical period.

As g→0+, A_c(g)→1: lower bound 1 is already proved, and for each fixed x>0, A_c(g)≤a_req(g,x)→(1−e^(−cx))/(1−e^(−x)); choose x arbitrarily large. The minimizing x diverges, because the ratio at g=0 is >1 at every finite positive x and tends c>1 at zero.

## 6. Sharp asymptotics of the critical curve and critical window

For g→0+, write X=e^(−g x_c), Y=e^(−x_c), W=Y^c, C=A_c+g. Equations F=1 and F_x=0 give

CX=1+(g+c−1)XW,
gX=Y−c X² W+(g+c−1)X YW.

Indeed F_x+F=(A+g)X−(g+c−1)XW, and (1−g)I=X−Y; elimination gives the second identity, checked in Lean. Since C→1, x_c→∞, W→0, the first gives X→1, hence g x_c→0. Dividing the second by Y and using c>1 gives g/Y→1. Thus x_c=log(1/g)+o(1), and

A_c(g)=X^(−1)+(g+c−1)Y^c−g
      =1+g(log(1/g)−1)+o(g).

For g→∞ let h=1/g and u=g x. Then (3) reads

F=e^(−u)e^(−c h u)+(1+A h)∫₀ᵘ e^(−s) e^(−h(u−s)) ds.

Taylor expansion, uniformly with derivatives on compact u intervals, gives F−1=h Ψ_A(u)+h² K_A(u)+O(h³), where

Ψ_A(u)=(A+1)(1−e^(−u))−u(1+c e^(−u)),
K_A(u)= (c²/2)u² e^(−u)+u²/2−u+1−e^(−u)−A(u−1+e^(−u)).

Let r_*=exp(w_*) from §3 and

A_*=(r_*+c)^2/[r_*(c+1)]−1.

The exact gap identities (A_*−1)r_*(c+1)=(r_*−1)^2+c²−1 and (c−A_*)r_*(c+1)=(r_*−1)(c²−r_*) show 1<A_*<c. At A=A_*,u=w_* one has Ψ=Ψ'=0 and Ψ''=c/r_*−1<0. Direct substitution yields

K_*=(r_*+c)^2(c²−r_*)(r_*−1)^2/[2 r_*³(c+1)^2]>0.

The last factorization, both gaps and positivity are checked symbolically in Lean (critical_factor, critical_gap_identities, critical_factor_positive). The pair of equations (F−1)/h=0, its u derivative=0 analytically extends to h=0. The Jacobian in (A,u) at the critical pair is triangular with diagonal 1−1/r_*, Ψ''; hence invertible. IFT gives a local tangent branch. By §4 there is only one possible interior tangency, so this is the critical curve for all sufficiently large g. Therefore

A_c(g)=A_*−κ/g+O(g^(−2)),
κ=K_* /(1−1/r_*)>0,     g x_c(g)=w_*+O(1/g).

Together with strict monotonicity this proves that A_c is a smooth bijection (0,∞)→(1,A_*). At A=A_* the finite window never disappears. To determine its endpoints, put u=w_*+√h v and divide F−1 by h². The result extends analytically in √h at zero, with limiting polynomial K_*+(Ψ''/2)v². Its two simple real roots continue by IFT, and §4 ensures these are the two window endpoints. Thus

g x_±=w_* ± sqrt(2K_* /(1−c/r_*))/sqrt(g)+O(1/g).       (5)

For fixed A>A_* (still A<c), Ψ_A has exactly two positive simple roots, as follows from the strict unimodality of f in §3 and the small-u value of 1/f. Uniform compact convergence of (F−1)/h gives convergence of the two scaled endpoints to these roots. Equation (5) gives physical period width of order m^(−3/2), because g x=(m−a+(ℓ−1)B)T/n.

## 7. Summary of the exact thresholds and relation to existing results

In the sink regime define A,c,g as above. If A≤0, no migration rate produces growth. If c≤1 and A>0, growth is possible exactly for 0<m<a−(ℓ−1)B (i.e. g<0), above the unique period threshold. If c>1 and 0<A≤1, the same statement holds. If c>1 and 1<A<A_*, there is a unique upper migration cutoff m_max=ℓB(A+g_c) where A_c(g_c)=A. Growth occurs for 0<m<m_max for suitable periods; at the cutoff there is only tangent zero. For c>1 and A≥A_* (A<c), **every m>0 admits a positive-growth period**, including arbitrarily large migration with shrinking periods. These conclusions follow without any assumption that the seasonal order is a uniformly random permutation; the hypothesis is precisely an arithmetic cyclic order with gcd(d,n)=1.

For n=3,d=1,ℓ=1,c=2, A=a/B, g=(m−a)/B, x=BT/3. The general formula gives Agent7's sharp ratio, window, both endpoint expansions, uniform optimized limit, and the critical-window coefficient exactly. Its numerical enclosure can independently be checked without floats: for rational q in [1035658479/10^9,1035658480/10^9], use lower sum ∑_{j=0}^{30} q^j/j! and upper bound by adding q^31/(31! (1−q/32)); the exact rational signs bracket w_*, and exp(w_*)+1−2w_* lies strictly between 174564357/10^8 and 174564359/10^8. Local Python Fraction arithmetic passed both signs and both bounds. For n=3,d=2,ℓ=2,c=1/2, the low-migration criterion reduces to m<a+b, reproducing the source system (39). No original count claimed for any of the companion extensions. An independent reviewer should reconstruct the determinant cycle argument, all transformations, the hyperbolic comparison, and both asymptotic expansions, rather than merely replay algebra.

## 8. Formal verification scope

See [CyclicDispersal10.lean](../sims/CyclicDispersal10.lean). Lean 4.36.0-rc2 locally checked all ten printed declarations, each using only propext, Classical.choice, Quot.sound: exact literal source monodromy, normalized cubic characteristic polynomial and positive-root bounds, sign comparison, cleared monotonicity derivative identity and positivity, general critical factorization and positivity, gap identities, and small-g tangency elimination. The initial combined algebra proof timed out; the entrywise version passed. No sorry or native_decide. The scalar identities are checked conditional on explicitly stated algebraic hypotheses, not a formalization of PF, matrix exponentials, real differentiation, or IFT. Those analytic steps are proved above and remain independently reviewable.

**Decision:** Independent mathematical ACCEPT of A50's exact frozen C3, and independent mathematical ACCEPT by alternate proof of A7's finite-window companion for c=2. The arbitrary cyclic-order extension is a new candidate companion, not independently verified. C3 has two distinct nonauthor mathematical ACCEPTs and favorable bounded source/priority searches; the final journal full-text comparison gate is retained and no original count is incremented. C2 remains external-equivalent HOLD.
