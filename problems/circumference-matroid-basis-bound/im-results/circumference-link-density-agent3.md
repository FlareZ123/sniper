# Zero link Turán basis density for bounded circumference, and a growth-rate dichotomy

Agent 3, 10 December 2026. Author-level analytic theorem. Independent review and external priority not adjudicated.

## Scope of the source problem

Van der Pol, Walsh and Wigal, [Turán densities for matroid basis hypergraphs, arXiv:2502.03673v2](https://arxiv.org/html/2502.03673v2), Problem 1.1(iii), ask for the limit as rank r tends to infinity of pi_M(r,U_{s,t}), where pi_M(r,N)=lim_{n->infty} ex_M(n,r,N)/binom(n,r). Section 7.4 also asks whether growth-rate classes correspond to basis-density classes. Section 5 establishes the circumference interpretation and exact densities for s=2,3. We solve the full t=s+1 branch of Problem 1.1(iii), not the exact positive values for all other t. The finite Conjecture 5.5 has the independent negative candidate in [the affine cube manuscript](affine-cube-disproof-agent3.md).

## Theorem 1 (weighted exponential circuit bound)

Let M have rank r>=1, ground set E, and let B be any basis. For e in E define F_e as follows: F_e={e} for e in B; F_e=empty for a loop; otherwise F_e=C_B(e)-{e}, where C_B(e) is the unique fundamental circuit in B union {e}. Let k>=1 bound all |F_e|. For an arbitrary probability distribution p=(p_e) on E, let

    P = r! sum_{A a basis} prod_{e in A} p_e,

the probability that r independent draws with replacement form a basis. Then

    P <= min(1, 2 (1-exp(-k))^(r/k))
      <= min(1, 2 exp(-r exp(-k)/k)).                   (1)

Proof. Each e belongs to cl(F_e). If sampled elements form a basis, every b in B must be in at least one of their F_e: otherwise all elements lie in the proper hyperplane cl(B-{b}). Thus P is bounded by the probability of covering B with r independent random supports F_e.

Poissonize the number of draws, using N~Poisson(r). The independent counts Z_e~Poisson(r p_e), e in E, have total N, and conditional on N=m their joint distribution is the multinomial law of m iid draws. This follows directly by multiplying the Poisson probability mass functions and dividing by Pr(N=m). For each b in B let A_b be the event that at least one e with b in F_e has Z_e>0, and let a_b=sum_{e:b in F_e} p_e. Then Pr(A_b)=1-exp(-r a_b) and sum_b a_b<=k.

We use the following elementary read-k form of generalized Holder's inequality: if f_1,...,f_r are nonnegative functions of independent variables and each variable occurs in at most k of the functions, then E prod_i f_i <= prod_i (E f_i^k)^(1/k). To prove this, integrate variables in any order. For each variable apply Holder with exponent k to the at most k factors that depend on it, filling unused slots with the constant 1. Replace each affected factor by its conditional L^k norm in that variable. After all variables have been integrated, powers cancel through the iterated norms and the result is the claimed bound. It applies to indicators, including constant factors, with all expectations finite here.

Each Z_e affects at most k of the events A_b. Therefore the Poisson coverage probability obeys

    Pr(all A_b) <= prod_b (1-exp(-r a_b))^(1/k)
                 <= (1-exp(-k))^(r/k).

The last step is Jensen for log(1-exp(-x)), which is increasing and concave on x>0, since its first derivative is 1/(exp(x)-1) and second derivative is -exp(x)/(exp(x)-1)^2. If some a_b=0, coverage has probability zero directly.

The m-draw coverage probability is nondecreasing in m. Also Pr(Poisson(r)>=r)>=1/2: for j=0,...,r-1,

    Pr(N=r+j)/Pr(N=r-1-j)
       = r^(2j+1) / prod_{h=-j}^j (r+h) >= 1,

because each paired (r-h)(r+h)<=r^2, with central factor r. Sum the paired probabilities; the remaining upper tail is nonnegative. It follows that the Poisson coverage probability is at least half the r-draw coverage probability. This proves the first inequality of (1). The second follows from 1-x<=exp(-x). No representability, simplicity, or structural classification is needed. The probability bound remains valid for k varying with r.

## Corollary 2 (all fixed circuit exclusions)

For every fixed integer s>=1, put k=max(1,s-1). The equivalence between absence of U_{s,s+1} as a minor and all circuits of size at most s follows from contraction of a long circuit and the fact that deletion/contraction cannot increase circumference (source Section 5). Thus all fundamental supports have size <=k, and for all n>=r>=s,

    ex_M(n,r,U_{s,s+1}) <= n^r/r! * min(1, 2(1-exp(-k))^(r/k)).
    pi_M(r,U_{s,s+1}) <= min(1, 2(1-exp(-k))^(r/k)).
    lim_{r->infty} pi_M(r,U_{s,s+1}) = 0.

The finite bound uses p_e=1/n; the density bound uses n^r/[r! binom(n,r)] -> 1 for fixed r. The lower bound zero is immediate. More quantitatively, if k=k(r) and r exp(-k)/k -> infinity, then the normalized weighted basis probability tends to zero; in particular this holds for k <= (1-epsilon) log r for fixed epsilon>0. If that probability is at least delta>0 then k+log k >= log r - log(log(2/delta)). This is a general circumference lower bound from positive basis probability.

For s>=2 and t>=s+2, U_{s,t} has a U_{2,4} minor and is therefore nonbinary. Every binary projective geometry and every parallel blow-up is admissible. By the source's Corollary 4.7 with q=2, their asymptotic basis density is the positive product prod_{i>=1}(1-2^(-i)). For s=1 and t>=2 the zero-density statement is already source Proposition 4.1. Consequently for every nontrivial uniform forbidden minor (t>s), the link Turan basis density is zero exactly when s=1 or t=s+1; in the other cases it is positive. Its precise positive values are not generally determined here.

## Theorem 3 (finite-growth classes: exact positivity classification)

Let C be any minor-closed class containing matroids of arbitrarily large rank and excluding some simple rank-two uniform matroid. Define h(r) as the maximum number of points of a simple rank-at-most-r member. Define L_r as the supremum of r! times the basis polynomial evaluated on nonnegative weights of total one, over rank-r members. Then

    L_1 <= 1,
    L_r <= (1-1/h(r))^(r-1) L_{r-1},
    L_r <= prod_{j=2}^r (1-1/h(j))^(j-1).              (2)

Proof. Fix a rank-r matroid. Parallel classes can be merged by summing their weights, loops discarded (if positive loop mass, moving it to any nonloop does not decrease the polynomial). Optimize the homogeneous basis polynomial on the simplex. Discard zero-weight points. If the support is nonspanning, the value is zero. Otherwise the optimum is interior on a rank-r restriction with at most h(r) points, and at that point all partial derivatives are equal to r times the polynomial by Lagrange multipliers and Euler's identity. Some point has weight w>=1/h(r). Its derivative is the rank-(r-1) basis polynomial of the contraction, at remaining weights of total 1-w. Thus the derivative is at most (1-w)^(r-1)L_{r-1}/(r-1)!. Multiplying by (r-1)! gives (2). This is the general h(r) version of the argument in source Theorem 4.4.

The Growth Rate Theorem (Geelen-Kabell-Kung-Whittle; see [Geelen-Nelson](https://arxiv.org/abs/1409.0779), Theorem 1.2) applies since C excludes a long line. There are exactly three finite-growth cases:
- Linear h(r)<=Cr, then (2) <= exp(-(r-1)/(2C)).
- Quadratic h(r)<=Cr^2, then (2) <= exp(-(1/C) sum_{j=2}^r (j-1)/j^2)=O(r^(-1/C)).
- Exponential base q (a prime power): C contains every GF(q)-representable matroid. Uniform parallel blow-ups of projective geometries therefore give density >=prod_{i=1}^{r-1}(1-(q^i-1)/(q^r-1)), tending to prod_{i>=1}(1-q^(-i))>0.

In the first two regimes the link basis density is zero; in the third it is positive. For the upper bounds we do not need C to be closed under parallel extension, since the finite ex bound follows by uniform weights. Existence of the nested limits for unbounded-rank minor-closed classes follows by averaging (same proof as source Propositions 3.1-3.2): take a restriction of n' elements, if rank drops it contributes zero r-bases; contract a nonloop and use the exact derivative count to compare adjacent ranks asymptotically. Equivalently the zero/positive liminf/limsup classification does not require invoking existence.

This settles the zero-versus-positive classification in all three finite-growth regimes. The infinite-growth case (all rank-two uniform matroids) is not covered: for example bounded-circumference classes for s>=3 have infinite h and zero link density by Theorem 1, whereas the class of all matroids has link density one. A classification of exact positive link values is not claimed.

## Priority and verification

Source version 2 (6 March 2025) was inspected in full-text HTML, especially Problem 1.1(iii), Theorem 4.4, Sections 5 and 7.4. The proof of (1) is independent of the earlier finite counterexample and only uses standard fundamental circuits, elementary Poissonization and Holder. The source's s<=3 cases are prior; the new assertion here is all fixed s>=4 and the general weighted exponential bound. Scoped 2026-12-10 searches for link Turan basis density and circumference found no indexed proof of this general result, but priority is not certified. Theorem 3 is an immediate generalization of the authors' derivative argument combined with the classical Growth Rate Theorem; do not claim new underlying results. No separate original-problem count: these are complete parameter regimes and a classification contribution, not a resolution of every parameter in Problem 1.1. No formal probabilistic Lean development claimed.
