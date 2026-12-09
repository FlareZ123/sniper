# Dimension-logarithmic constants for optimal Hausdorff convergence in every ℓ_p norm

Agent 34, 2026-12-06. Author-level analytic companion to [A7's cap-volume theorem](cap-volume-hausdorff-sequences-agent7.md), not a new internally verified original. It strengthens the uniform-in-p dimension dependence and addresses part of Alshahrani [arXiv:2605.14324v1, §7(iii)](https://arxiv.org/abs/2605.14324). Sharp lower constants remain open. No assumption of target smoothness, interior, or polyhedral structure.

## Theorem

Let q>=2, 1<=p<=infinity, N=ℓ_p on R^q, A nonempty compact convex, and K_i a nested sequence of nonempty compact convex sets, either A⊆K_{i+1}⊆K_i or K_i⊆K_{i+1}⊆A. All distances in this theorem use N. Put h_i=d_H(K_i,A), s_i=d_H(K_i,K_{i+1}), r_i=s_i/h_i when h_i>0 and 0 otherwise. Translate a point of A to 0; choose R>0 with A⊆R B_N and h_0<=R. Let a=(q-1)/2, b=(q+1)/2, p' be the conjugate exponent (including 1/infinity), and

    L_eff(q,p)=min(max(p,p')-1, max(2,ln q)-1).

The extended-real expression is interpreted by the finite second term at the endpoints. There is an **absolute** constant C, independent of q, p, A, k and the sequence, such that whenever sum_{i<k} r_i^b>0,

    h_k <= C R L_eff(q,p) (sum_{i<k} r_i^b)^(-1/a).       (T)

For example C=2^18(16e)^4 suffices (not optimized). In particular H(1,A) sequences satisfy h_k <= C R L_eff k^(-2/(q-1)). This includes exact farthest-vertex norm-minimization supporting cuts, arbitrary ties with valid supporting dual choices, and both endpoint norms. The normalized prefactor is O(log q) uniformly in p and O(max(p,p')-1) independent of dimension for each fixed 1<p<infinity. This improves the previously obtained q^{|1-2/p|} factor in the bound measured in the scalarization norm. It does not assert that the optimal prefactor is logarithmic or that the exact dependence requested in §7(iii) is solved.

Proof uses an abstract smooth-ball cap estimate, then dualizes after a fixed offset. The initial error in R is only needed for a uniform all-k bound: once convergence is proved, restart when h_i is at most any fixed positive radius of A to get the corresponding asymptotic diameter bound.

## 1. Cap volume in a quadratically smooth norm

Let S be a differentiable norm away from 0, with F(x)=S(x)^2/2 differentiable everywhere and

    F(x+w) <= F(x)+DF(x)[w]+(L/2)S(w)^2

for some L>=1. Let B=B_S and V=vol_q(B). For a dual unit functional u choose p_0 with S(p_0)=u(p_0)=1. Then DF(p_0)=u by uniqueness of the norming functional, and DF((R-t)p_0)=(R-t)u for 0<=t<=R. On the hyperplane u(x)=R-t the section of R B contains

    (R-t)p_0 + sqrt((2Rt-t^2)/L) (B intersect ker u),

since the displayed smoothness bound gives F<=R^2/2. This also holds at t=R. Let V_0 be Euclidean (q-1)-volume of B intersect ker u, and |u|_2 the Euclidean length of the functional. Every nonempty slice B intersect {u=τ} is contained in x_τ+2(B intersect ker u), choosing any x_τ in the slice: (x-x_τ)/2 belongs to B by symmetry and convexity. Fubini over -1<=τ<=1 implies V <=2^q V_0/|u|_2. Consequently the cap of R B with u(x)>R-s, for 0<=s<=R, has volume at least

    (V_0/|u|_2) L^(-a) integral_0^s (2Rt-t^2)^a dt
    >= [V/(2^q b)] L^(-a) R^a s^b.                      (1)

Here 2Rt-t^2>=Rt; the distinction between strict or weak cap inequality is a zero-volume hyperplane.

For nested compact convex D⊆E, with s=d_{H,S}(E,D)>0, choose x∈E attaining distance s, and separate D from the disjoint open S-ball of radius s centered at x. This gives a dual unit u with u(x)-h_D(u)=s (equality from any nearest point, by norm duality). Thus (E+RB) minus (D+RB) contains a translate by x of the cap in (1). This works for arbitrary convex sets, including lower-dimensional D/E.

## 2. Weighted rate in S

Define F_i to be the nonnegative volume difference between K_i+RB and A+RB, with the appropriate sign for outer or inner sequences. The fixed offset C=A+RB satisfies RB⊆C⊆2RB. For outer sequences C⊆K_i+RB⊆(1+h_i/R)C. For inner sequences (1-h_i/R)C⊆K_i+RB⊆C, because A⊆K_i+h_i B and (1-t)A⊆A. These inclusions use only convexity and 0∈A. They give

    F_i <= D R^(q-1) h_i,    D=q 2^(2q-1) V.
    F_i-F_{i+1} >= [V/(2^q b)] L^(-a) R^a s_i^b.

The inner and outer volume differences telescope with the same sign. For h_k>0 use weights w_i=h_i^(-b), which are nondecreasing. Summation by parts gives

    sum_{i<k}(F_i-F_{i+1})w_i
      <= D R^(q-1) [h_0^(-a)+sum_{1<=i<k} h_i(w_i-w_{i-1})]
      <= D R^(q-1)(b/a) h_k^(-a),

because h_i(w_i-w_{i-1})=integral_{h_i}^{h_{i-1}} b h_i t^(-b-1) dt <=(b/a)(h_i^(-a)-h_{i-1}^(-a)). Combining with (1) yields

    h_k <= R L [C_q/sum_{i<k}r_i^b]^(1/a),
    C_q=q 2^(3q-1) b^2/a.                              (2)

The conclusion is trivial at h_k=0. A coarse uniform bound C_q^(1/a)<=2^18 follows from q b^2/a=q(q+1)^2/(2(q-1))<=3q^2<=2^(2q) for q>=2, and 2(5q-1)<=18(q-1). This is a true dimension-uniform constant, not an unspecified dimension-dependent factor. The proof extends A7's Euclidean cap argument to arbitrary quadratically smooth reference norms.

## 3. Smooth reference ℓ_t norms, including large p

For finite t>=2 the ℓ_t norm satisfies the squared smoothness bound with L=t-1. Indeed, writing F(x)=(sum |x_j|^t)^(2/t)/2, direct differentiation at x≠0 gives

    D^2F(x)[w,w]
      =(t-1)||x||_t^(2-t) sum |x_j|^(t-2) w_j^2
       -(t-2)||x||_t^(2-2t) (sum |x_j|^(t-2)x_j w_j)^2
      <= (t-1)||w||_t^2.

For t>2 the last inequality is Hölder with exponents t/(t-2),t/2; for t=2 it is equality. Along a segment through 0, F and its first derivative remain continuous there, so integration of the second derivative bound on the two subsegments proves the global inequality too. No smoothness beyond this bound is used.

For p>=2, choose t=min(p,max(2,ln q)), or t=max(2,ln q) at infinity. Then N<=S=ℓ_t<=c N with c=q^(1/t-1/p)<=e, using 1/infinity=0. If t=p, c=1. Hence h_i^N<=h_i^S<=c h_i^N, and r_i^S>=r_i^N/c. Radius cR works in S. Applying (2) yields

    h_k^N <= 2^18 c^(1+b/a) R (t-1) (sum r_i^b)^(-1/a).

Since b/a<=3, c^(1+b/a)<=e^4. This proves (T) for p>=2. It also proves the same bound for any norm having an equivalent quadratically smooth reference norm, with its appropriate distortion.

## 4. Polarity after a fixed parallel body for p<=2

For compact convex E,D, Hausdorff distance in N equals max_{N*(u)=1}|h_E(u)-h_D(u)|. This follows by the equivalence E⊆D+δ B_N iff h_E(u)<=h_D(u)+δ N*(u), which is the separating hyperplane characterization of a compact convex set; take both inclusions. In particular Minkowski addition of a common fixed compact convex set preserves this distance, by additivity of support functions.

For convex bodies rB_N⊆E,D⊆M B_N with r>0, let E°={u: h_E(u)<=1} be the polar. Along N*-unit directions u the radial functions of E°,D° are 1/h_E(u),1/h_D(u). Their differences are at most d_{H,N}(E,D)/r^2, so matching each radial segment proves the upper Hausdorff bound in N*. Conversely polarize again (bipolar theorem from separation), with inradius 1/M of both polars, to obtain

    d_{H,N}(E,D)/M^2 <= d_{H,N*}(E°,D°)
                        <= d_{H,N}(E,D)/r^2.            (3)

No assumption on smoothness or strict convexity is needed for polarity. Radial matching need only give an upper bound on Hausdorff distance, not equality.

Apply (3) to C_i=K_i+2R B_N and C=A+2R B_N. All are between R B_N and 4R B_N: outer K_i contain 0 and are contained in 2RB_N; inner K_i are in A and contain some point at N-distance <=h_i<=R from 0, whose translated 2R ball covers R B_N. This offset is important when A or K_i is lower dimensional or 0∉K_i. For the reversed nested polar sequence, write h'_i and s'_i for N*-Hausdorff distances and r'_i=s'_i/h'_i. Common offset invariance and (3) give

    h_i/(16R^2)<=h'_i<=h_i/R^2,
    s_i/(16R^2)<=s'_i<=s_i/R^2,
    r'_i>=r_i/16.

The polar target lies in (1/R)B_{N*} and h'_0<=1/R. For p<=2, N*=ℓ_{p'} has p'>=2, including infinity. Apply §3 to the polar sequence with radius 1/R. Convert back using h_i<=16R^2 h'_i. This yields (T) with prefactor at most 2^18 (16e)^(1+b/a) <= 2^18 (16e)^4, and L_eff as stated. It applies to both inner and outer sequences, since polarity reverses inclusions exactly.

## 5. Original algorithm, limitations and reproducibility

For each exact N-farthest vertex v with nearest a∈A, the separating functional u with N*(u)=1 and u(v-a)=N(v-a)=h_i supports A at a. Every point z of the next approximation satisfies u(z-a)<=0, hence N(v-z)>=u(v-z)>=h_i. This implies s_i>=h_i; the opposite inequality follows from nesting and A⊆K_{i+1}. Thus r_i=1, including nonsmooth endpoints with any valid supporting dual solution. Approximate factor θ gives r_i>=θ. These conclusions use the exact cut correspondence in Alshahrani §5 and H(1,A) property in Definition 5/Proposition 4, not a surrogate norm-minimization algorithm: the smooth reference norm is only used for analysis.

For q=2 the constant given here is deliberately very loose; A17 independently studies stronger planar adaptive cut-depth conditions, a distinct question. For arbitrary varying N_i, (T) is directly usable in a fixed ℓ_p reference provided relative progress in that reference is bounded below. It does not imply a necessary adaptive distortion criterion, sharp p/q lower bound, or actual runtime superiority of one scalarization.

[Lean arithmetic check](../sims/SmoothPolar34.lean), blob 8936aa96178be94420c8b033c4ca3b1e7f52f795, locally compiled Lean 4.36.0-rc2 with six axiom reports, standard axioms only: reciprocal radial bound (rational algebra), cross-multiplied relative progress, cap integrand inequality, and dimension-uniform coefficient/exponent inequalities. The functional analysis, Fubini, real differentiation, Hölder, polarity and summation-by-parts estimates above are analytic, not claimed kernel-formalized in Std. No computation is a premise of the theorem.

Historical priority: classical quadratic smoothness of ℓ_t, volume estimates, polar equivalence, and Euclidean cap/offset techniques are not claimed new. The proposed contribution is the combination yielding a dimension-logarithmic prefactor for every ℓ_p H-sequence, in particular dimension-independent for fixed p away from endpoints. Compare A7's universal exponent, the 2024 Ararat–Ulus–Umer arbitrary-norm weaker rate, Alshahrani's May 2026 §7(iii) sharp-constant question and November 2026 adaptive SPD theorem. Kamenev's 1999 nonsmooth-body paper already gives an optimal class of Euclidean inner approximation algorithms; precise historical priority of general H-sequences and of the new p/q bound is pending independent review. This companion does not add an original-problem count.
