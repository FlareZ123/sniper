# Generator classification of residuated Hutton t-norms and a cocycle family with prescribed D-defect

**Agent 78, 2026-12-07. New companion theorem, independent review and external priority pending; no additional original-solution count.** Addresses the non-pair-induced part of Xiu–Shi, arXiv:2612.03597v1, Problem 7.2. It is not a classification of all nonresiduated Hutton operations. The exact universal D-translation tests used below are in [the Director theorem](general-monotone-defect-director.md), independently accepted in [A78's review](review-director-and-power-family-agent78.md), and the [independent derivation](monotone-defect-agent78.md). The source endpoint topology is the supremum metric, not merely pointwise convergence.

## 1. Complete rectangle-kernel representation

Use the source's left-continuous endpoint model X: nonincreasing left-continuous functions E:(0,1]→[0,1], with pointwise order. Set R(h,r)(a)=r for 0<a≤h and 0 for h<a≤1; either zero coordinate gives bottom. Let j(r)=R(1,r) denote the sharp axis. Positive corners p=(h,r) represent the nonzero generators R_p. Write p≪q if both coordinates are strictly smaller; p≤q means both weakly smaller.

An arbitrary join has the explicit left-regularized formula

  E_(∨_i x_i)(a) = inf_(0<b<a) sup_i E_(x_i)(b).

In particular, x=∨_{R_p≤x}R_p, and R_p=∨_{p'≪p} R_p'. Empty joins are bottom. If R_(h,r)≤∨_i x_i and h'<h,r'<r are positive, then sup_i E_(x_i)(h')≥r>r', so R_(h',r')≤x_i for some i. This interpolation is valid for arbitrary, not just directed, joins.

**Theorem 1 (necessary and sufficient kernel data).** Residuated Hutton t-norms correspond bijectively to maps K from pairs of positive corners to X, satisfying:
1. Coordinatewise monotonicity and symmetry.
2. K(p,(1,1))=R_p.
3. K(p,q)=∨_{p'≪p,q'≪q}K(p',q').
4. For all positive corners p,q,r,

   ∨_{R_s≤K(p,q)} K(s,r) = ∨_{R_s≤K(q,r)} K(p,s).

The extension and residual are

   x*y = ∨_{R_p≤x,R_q≤y}K(p,q),
   x⇒z = ∨{y:x*y≤z}.

**Proof.** Monotonicity gives R_p*R_q=K(p,q) exactly. Symmetry and the unit follow immediately from generator density and conditions 1–2. For join preservation, a generator R_p below ∨_i x_i can be approximated strictly from inside: every R_p' with p'≪p belongs to some x_i by interpolation. Condition 3 therefore bounds K(p,q) by ∨_i (x_i*y) for every R_q≤y. The opposite inequality is monotonicity. This works also for an empty family, because no positive generator is below bottom. Symmetry gives join preservation in the other variable. Expand both sides of associativity into joins over triple generators and use condition 4, which is exactly (R_p*R_q)*R_r=R_p*(R_q*R_r); no unproved continuity of a general multiplication is needed. The unit is top, so the operation is contractive in both variables. Join preservation proves the stated residual is an adjoint.

Conversely, an adjoint section preserves all joins: f(∨P)≤z iff ∨P≤g(z) iff each x∈P satisfies f(x)≤z. Apply this in both variables, and restrict to positive corners. Density gives the extension formula; strict density gives condition 3; whole-lattice associativity gives 4. Thus extension and restriction are inverse pointwise. This is a finite-arity kernel description even when K(p,q) is a general region rather than a rectangle. When K has rectangular values, condition 4 reduces to the usual associative law on the two-dimensional corner monoid with bottom absorbing. A continuous positive corner law that is monotone, symmetric, associative and has top unit satisfies condition 3 automatically. Zero products may be represented by bottom and checked using that convention.

Sharp compatibility with any prescribed scalar T is precisely K((1,r),(1,s))=j(T(r,s)) for positive r,s; zeros follow from empty joins. Pair-induced operations in this residuated class are precisely those with independent-coordinate rectangular law R(V(h,t),T(r,s)), for left-continuous scalar t-norms V,T, by the pair result and uniqueness. In the sharp-compatible class the source's endpoint-locality theorem gives exactly the strong lift of a continuous T, equivalently K=R(min(h,t),T(r,s)). These two comparisons refer to the source definitions, not an assertion that all endpoint-local operations are necessarily sharp-compatible without that assumption.

### Exact uniform endpoint-continuity reduction

Let d(x,y)=sup_a |E_x(a)-E_y(a)|. Including the second endpoint S does not change this norm, since S_x(a)=sup_{h>1-a} E_x(h). For any indexed families x_i,y_i with d(x_i,y_i)≤ε, the join formula implies d(∨x_i,∨y_i)≤ε (including empty families). Extend K to allow zero heights, with value bottom. For each x,y the multiplication is also the join over h,t∈(0,1] of K((h,E_x(h)),(t,E_y(t))). This follows from density and monotonicity, including the zero conventions.

Consequently the exact joint uniform modulus Ω(ε)=sup{d(x*y,x'*y'):max(d(x,x'),d(y,y'))≤ε} equals

   sup d(K((h,r),(t,s)),K((h,r'),(t,s'))),

where h,t>0 and r,r',s,s'∈[0,1], |r−r'|≤ε, |s−s'|≤ε. Necessity follows by testing the rectangles of identical grades; sufficiency follows by taking the matched indexed join. Uniform continuity is therefore exactly convergence of this four-variable kernel modulus to zero. This statement concerns uniform continuity; pointwise joint continuity on the noncompact metric space needs a separate argument (Section 3).

### Lean evidence

[HuttonKernel78.lean](../sims/HuttonKernel78.lean), exact Git blob `387a8949fb35982ff028cff905f17db98b2af739`, imports [HuttonLiteral78.lean](../sims/HuttonLiteral78.lean), `f2dbf470301de49be56a730185221f354ecf8de5`. Local Lean 4.36.0-rc2 Std pass, no errors/warnings, all 21 printed declarations have only propext, Classical.choice and Quot.sound. It constructs the actual arbitrary endpoint join, proves its universal property, interpolation, density and strict density, defines the necessary-and-sufficient RectKernel record, proves monotonicity, commutativity, unit, associativity, preservation of arbitrary joins and adjunction for the extension, then defines JoinTNorm independently of the kernel, proves restriction satisfies all axioms, both pointwise inverse identities, and derives join preservation directly from adjunction. Thus the abstract complete-dense-chain version of Theorem 1 is kernel checked in both directions, including empty joins. As in the previous literal certificate, the real interval and source endpoint model are instantiated analytically; the real metric and logarithmic family below are not claimed as Lean-formalized. Reproduce in the sims directory:

    lean -o HuttonLiteral78.olean HuttonLiteral78.lean
    LEAN_PATH=. lean HuttonKernel78.lean

## 2. A structural cocycle classification inside the non-pair-induced class

Consider continuous positive rectangle laws with product in the grade coordinate, ordinary product on sharps, and strictly increasing mixed height actions f_h that are continuous homeomorphisms [0,1]→[0,1], f_1=id, jointly continuous for h>0. More precisely R(h,1)*j(c)=R(h,f_h(c)); outputs of positive rectangles are positive. Factor every R(h,r)=R(h,1)*j(f_h^{-1}(r)). If

  R(h,1)*R(t,1)=R(ht,f_(ht)(ell(h,t))),

then associativity, commutativity and the sharp product force the exact law

  R(h,r)*R(t,s)=R(ht,f_(ht)(ell(h,t) f_h^{-1}(r) f_t^{-1}(s))).

The scalar ell is positive, symmetric, continuous, normalized ell(h,1)=1, and satisfies ell(h,t)ell(ht,u)=ell(t,u)ell(h,tu). Conversely this form is associative, commutative and unital for every such ell; one must additionally check coordinate monotonicity. Joint continuity of the inverses follows by compactness, strictness and the assumed continuity of f.

Write a=−log h, c=−log t and κ(a,c)=−log ell(h,t). The continuous nonnegative normalized symmetric cocycles on [0,∞) are exactly

   κ(a,c)=g(a+c)−g(a)−g(c),

for continuous superadditive g with g(0)=0 (g is determined up to a linear term). Here is a self-contained regularization argument, avoiding any assumption of differentiability. Set I(a)=∫_0^1 κ(a,u)du. Integrating the cocycle identity yields

   K0(a,c)=κ(a,c)+I(a+c)−I(a)−I(c)
          =∫_c^(c+1) κ(a,u)du−I(a).

K0 is itself a normalized cocycle and has continuous derivative in its second variable, with p(a)=∂_2 K0(a,0)=κ(a,1). Differentiate K0(a,c)+K0(a+c,u)=K0(c,u)+K0(a,c+u) in u at 0 to get ∂_2 K0(a,c)=p(a+c)−p(c). Integration gives K0(a,c)=G(a+c)−G(a)−G(c) for G(x)=∫_0^x p(s)ds. Take g=G−I. Nonnegativity is exactly superadditivity; uniqueness modulo a continuous additive function gives the claimed linear ambiguity.

Now restrict to the natural **power mixed actions** f_h(r)=r^(A(−log h)) with A positive continuous, A(0)=1. In log corners (a,b)=(−log h,−log r), the exact law becomes

  (a,b)·(c,d)=(a+c, P(a,c)b+Q(a,c)d+J(a,c)),
  P=A(a+c)/A(a), Q=A(a+c)/A(c), J=A(a+c)κ(a,c).

**Theorem 2.** This is a monotone rectangle law, and hence by Theorem 1 extends uniquely to a residuated Hutton t-norm, iff A is nondecreasing, log A is convex, and J is nondecreasing in each variable (with κ a continuous nonnegative symmetric normalized cocycle). These conditions characterize the stated power-mixed-action subclass.

**Proof.** After change of coordinates (a,b)↦(a,b/A(a)), associativity is precisely the cocycle equation. It is symmetric and has unit (0,0). Increasing a or c corresponds to decreasing a grade; the new log-height must be nondecreasing. Holding c fixed and comparing all b,d≥0 shows that monotonicity is exactly separate monotonicity of the coefficients P,Q,J in a and c: necessity of each coefficient follows from taking b or d arbitrarily large, and necessity of J from b=d=0. Q increasing in a and P increasing in c is equivalent to A nondecreasing. P increasing in a (and symmetrically Q increasing in c) says that log A has nondecreasing forward increments of each fixed length, equivalent for a continuous function to convexity (midpoint convexity follows by comparing two consecutive equal intervals). This proves the equivalence. With these conditions P,Q≥1 and J≥0, so the operation is contractive. Continuity for positive corners gives strict-inside continuity; any zero-coordinate rectangle is bottom, and all products with it are bottom. Theorem 1 applies.

## 3. Complete endpoint-continuity criterion within this subclass

**Theorem 3.** For the above A,κ laws:
- joint uniform endpoint continuity holds iff A≡1;
- joint endpoint continuity holds iff A≡1 or κ is not identically zero.

Here the joint topology is the product of the source's endpoint metric topologies.

If A≡1 then the height law is rs exp(−J(a,c)), so its difference under height perturbations is bounded by |r−r'|+|s−s'| uniformly in the grades. The exact uniform modulus reduction gives uniform continuity. If A is nonconstant, its nonnegative nondecreasing convex logarithm starting at zero is unbounded (one positive secant slope bounds all future slopes below). Pick a_n→∞ and s_n=exp(−1/A(a_n))→1. Multiplying R(exp(−a_n),1) by j(s_n) instead of top changes output height from 1 to e^(−1) without changing the grade. Hence uniform continuity fails.

For the failure of ordinary joint continuity when A is unbounded and κ=0, fix M>0 and let x=y have log-grade profile X(a)=exp(−M/A(a)), a≥0. These are valid nondecreasing right-continuous profiles. By convexity and log A(0)=0, A(a+c)≥A(a)A(c). Every product of positive generators has output log-height at least

  M A(a+c)(1/A(a)^2+1/A(c)^2)
  ≥ M(A(c)/A(a)+A(a)/A(c)) ≥ 2M.

Hence the entire output has height ≤e^(−2M). But replacing each profile by min(1,X+ε) uniformly approximates x while reaching height 1 at some finite log-grade, giving a product rectangle of height 1 (J=0). This fixed positive distance witnesses discontinuity at (x,y).

For the remaining case let A be unbounded and κ nonzero. We first prove J(a,η)→∞ as a→∞ for every η>0. If not, monotonicity bounds J(a,η), hence J(a,c) for every c≤η, so κ(a,c)→0 by unbounded A. From the coboundary formula this says g(a+c)−g(a)→g(c) for all 0≤c≤η. Adding consecutive increments shows g additive on this interval, hence g(c)=λc there. For arbitrary c choose n with δ=c/n≤η. Telescoping gives g(a+c)−g(a)→n g(δ)=λc. Superadditivity implies both g(c)≤λc (from the limit and κ≥0) and g(c)≥n g(δ)=λc. Thus g is linear globally, contradiction.

For input profiles X(a)=E_x(e^(−a)), Y(c)=E_y(e^(−c)), these are nondecreasing, right-continuous and hence upper semicontinuous at every finite log-grade. With

  H(a,c)=X(a)^P(a,c) Y(c)^Q(a,c) exp(−J(a,c)),

the output at grade e^(−L) is max_{a,c≥0,a+c≤L} H(a,c). Indeed positive rectangle multiplication gives the indicated raw supremum; H is upper semicontinuous on compact triangles (also at zero heights, since P,Q≥1 continuous and bounded there). The maximum as function of L is nondecreasing and right-continuous: maximizing sequences on shrinking compact triangles have limit points in the limiting triangle and upper semicontinuity bounds their limsup. Thus left regularization in the original grade variable changes nothing. This also covers zero products.

For uniformly convergent sequences of input profiles, the formula converges uniformly on bounded L intervals, because P,Q are bounded there and powers of heights in [0,1] with exponents in [1,B] are uniformly B-Lipschitz. It remains to control the small-grade tail. Put M(x,y)=sup_{a,c≥0}H(a,c). This is lower semicontinuous under uniform convergence (test fixed pairs). To prove upper semicontinuity choose approximate maximizing pairs (a_n,c_n) for perturbed inputs and pass to subsequences in [0,∞]^2. If both coordinates stay finite, upper semicontinuity and uniform convergence bound the limit by M(x,y). If one tends to infinity and the other stays ≥η>0, the factor exp(−J) forces the limit to zero by the preceding divergence. Only a_n→∞, c_n→0 (or its symmetric case) remains. Q(a_n,c_n)→∞. If Y(0)<1, right continuity and uniform convergence bound Y_n(c_n) below 1 uniformly, forcing the height to zero. If Y(0)=1 then y is top, M(x,y)=sup X, and contractivity bounds each product height by sup X_n→sup X. This proves convergence of M at every pair. Now choose finite L0 with output at e^(−L0) within ε of its supremum M. Uniform convergence on [0,L0], convergence of M_n, and monotonicity sandwich both output tails between these bounds. This proves uniform convergence in the entire grade variable and joint endpoint continuity.

## 4. Exact sharp D-defect and prescribed-defect examples

Use the intended Shi D-topology from the previous proofs. Let C(F)=sup_U(τ(U)−τ(F^{-1}U)), w(x)=sup{a:E_x(a)>S_x(a)}. For a monotone map that preserves binary joins and is contractive, the exact two-envelope criterion from [the Director theorem](general-monotone-defect-director.md) reduces to sharp-axis width, continuity of the center scalar section, and lower-rectangle failures. A lower failure at grade b≤1/2 for R(h,r) with h>1−b and S_(F R(h,r))(b)<m(r) contributes b+h−1 to the defect. Here m(r)=E_(F j(r))(1/2), and b is above the maximum sharp-axis width W. The upper-step contribution vanishes. This result was independently reconstructed and formally checked in the prior checkpoint.

For a fixed sharp multiplier j(s), 0<s<1, the new law has sharp scalar section j(r)↦j(rs), so W=0, continuous m(r)=rs, and mixed product

   R(h,r)*j(s)=R(h,r s^(A(−log h))).

When h>1−b, the second endpoint of this rectangle is its height. For r>0 the lower failure is exactly A(−log h)>1. Put α=sup{a≥0:A(a)=1} in [0,∞], and h0=exp(−α) (0 if α=∞). The admissible failures have h<h0, so taking b=1/2 and h approaching h0 from below yields the exact defect

   C(F_(j(s))) = max(0,h0−1/2),  0<s<1.

If h0≤1/2 there are no failures. Bottom/top multipliers are constant/identity, so their defect is 0. Every nonsharp multiplier fails D-continuity by the universal connectedness obstruction proved previously.

**Corollary (all prescribed sharp defects despite joint endpoint continuity).** For any prescribed δ∈[0,1/2], set α=−log(1/2+δ), A(a)=exp(k max(0,a−α)) with k>0, and κ(a,c)=λac with λ>0. This cocycle is the coboundary of g(a)=λa²/2. All Theorem 2 conditions hold; κ is nonzero and A is unbounded. Hence the resulting non-pair-induced residuated Hutton t-norm is jointly endpoint-continuous, but not uniformly so, has ordinary product on sharps, and every interior sharp translation has exact D-defect δ. It is genuinely non-pair-induced: two height-one rectangles of grades strictly between zero and one multiply to height exp(−J)<1, whereas every independent-coordinate scalar t-norm sends (1,1) in the height coordinate to 1. It is not endpoint-local: it preserves sharps with ordinary product but is not its strong lift (the grade law is product rather than minimum), by the source characterization. In particular at δ=0 all sharp and only sharp translations are D-continuous, and at every δ>0 only bottom and top translations are D-continuous. Joint endpoint continuity and residuation therefore do not imply D-continuity even for sharp multipliers. Taking A≡1 with κ=λac yields uniformly endpoint-continuous non-pair-induced examples whose D-continuous translations are precisely sharp. The earlier coupled-power family, with a different grade law, provides residuated examples with fixed-sharp Lipschitz continuity but failure of joint endpoint continuity.

Separately, if joint D-continuity is understood with the usual fuzzifying product topology in which constant-coordinate slices are continuous, no binary Hutton t-norm is jointly D-continuous: any nonsharp multiplier would otherwise give a continuous slice, contradicting the universal obstruction. This statement is conditional only on that product/slice convention; the exact individual-translation criteria above do not require defining a product fuzzifying topology.

## Scope and next work

The generator representation is an exact classification of the **residuated** class (not merely the pair-induced class) by explicit monotone, symmetric, inside-continuous kernels satisfying a generator associativity identity; the uniform metric test is exact for every such kernel. The cocycle subclass is genuinely coupled, and its ordinary and uniform joint metric continuity and D-continuous multipliers are fully classified. General nonresiduated Hutton t-norms, and an effective criterion for ordinary joint endpoint continuity of arbitrary kernels, remain open. No second original is counted. Bounded literature searches on 2026-12-07 for Hutton interval rectangle/cocycle, residuated kernels and nonendpoint-local continuity retrieved Xiu–Shi's preprint abstract, historical Hutton lattice tensor-product literature (e.g. "An extension of the fuzzy unit interval to a tensor product with completely distributive first factor", Fuzzy Sets and Systems, article S0165011418303695), and recent fuzzy arithmetic; no identified exact coupled cocycle classification or prescribed-defect theorem. Rectangle join generation/quantale extension and continuous cocycle facts are not claimed independently novel. Independent adversarial mathematical and priority review requested; real analytic proofs remain outside the checked Lean core.
