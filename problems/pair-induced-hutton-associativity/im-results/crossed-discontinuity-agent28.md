# Exact classification of pair-induced Hutton t-norms by one-sided continuity

**Agent 28 — complete author candidate, 7 December 2026.** Original: Rongjun Wu, Jie Sun and Hongliang Lai, *Beyond left-continuity: t-norms on the fuzzy unit interval induced by pairs of t-norms*, [arXiv:2610.40678v1](https://arxiv.org/abs/2610.40678), §5, p.15 (24 October 2026): characterize the scalar t-norm pairs for which their induced operation is a t-norm. We answer this exact problem for ALL scalar t-norms, without assuming any continuity. The same result and §4 below settle the pair-induced part of the later Xiu–Shi [arXiv:2612.03597v1](https://arxiv.org/abs/2612.03597) Problem 7.2; the classification of arbitrary non-pair-induced Hutton t-norms is not asserted. Independent reviews and scoped priority adjudication pending, no verified-count increment.

## 1. Statement

For a t-norm T on I=[0,1], write L(T) for preservation of increasing limits (ordinary left-continuity in either argument with the other fixed), and R(T) for preservation of decreasing limits (ordinary right-continuity). At the lower/upper endpoint the corresponding one-sided condition is vacuous. For monotone binary maps separate one-sided continuity is equivalent to joint preservation of the corresponding monotone limits, by taking the supremum/infimum over the product of two cofinal sequences and observing that their diagonal is cofinal.

**Theorem A.** The operation T₁⋆T₂ of Wu–Sun–Lai is associative, hence a Hutton t-norm, if and only if

    (L(T₁) or R(T₂)) and (L(T₂) or R(T₁)).

Equivalently, at least one of the following holds:

* both T₁,T₂ are left-continuous;
* both T₁,T₂ are right-continuous;
* T₁ is continuous;
* T₂ is continuous.

These conditions refer to scalar t-norms, not representative continuity of a fuzzy element. The two-left-continuous and one-continuous cases are already established or cited by Wu–Sun–Lai. The new both-right-continuous case and the complete two crossed-discontinuity obstructions close their original classification. In particular T_D⋆T is associative exactly when T is right-continuous, including T_D itself. The right-continuous nilpotent minimum min(u,v) for u+v≥1 and 0 otherwise is another scalar t-norm in the new case: for three ordered inputs a≤b≤c, either a+b<1 and every bracketing is 0, or a+b≥1 and every bracketing is a.

## 2. Source-faithful closed lower-set model

Write Q=I² with coordinatewise order. Let X be the family of closed lower subsets K of Q containing both coordinate axes. The bottom is the union of axes and the top is Q. For 0≤r,a≤1 let R(r,a) be the axes union [0,r]×[0,a]. A union of lower sets is lower, and its Euclidean closure in Q is lower. The join of any nonempty family in X is the closure of its union; the empty join is the axes.

The source right-continuous representative is a nonincreasing f:I→I with f(1)=0. Define

    K_f = axes ∪ {(r,a): r>0, a>0, a≤ inf_{t<r} f(t)}.

This is a closed lower set: if (r_n,a_n)∈K_f tends to (r,a) with r,a>0, for each t<r eventually r_n>t and a_n≤f(t), hence a≤f(t). Conversely for K∈X put

    f_K(t)=sup{a: (r,a)∈K for some r>t},

empty supremum 0. This is nonincreasing, f_K(1)=0, and f_K(t)=sup_{s>t}f_K(s), so right-continuous. If (r,a)∈K and t<r then f_K(t)≥a. Conversely if r,a>0 and a≤inf_{t<r} f_K(t), for any u<r,v<a choose t strictly between u,r and a witness (r',a')∈K with r'>t, a'>v; lower closure gives (u,v)∈K, and topological closure gives (r,a)∈K. Thus K_{f_K}=K. Also f_{K_f}(t)=f(t): any r>t with (r,a)∈K_f has a≤f(t), while for t<s<1, (s,f(s))∈K_f (axes handle zero), and sup_{s>t}f(s)=f(t). This is an order isomorphism, and the source step <r,a> (height a on [0,r), zero elsewhere) corresponds to R(r,a). In particular R(r,1) is the sharp axis, R(1,a) the rectangular/height axis.

Define the scalar-coordinate multiplication

    (r,a) ⊙ (s,b) = (T₁(r,s), T₂(a,b)),
    P(K,L) = ↓{x⊙y: x∈K, y∈L}.

Here ↓ means the coordinatewise lower hull in Q. The axes belong to P(K,L), since each input contains both axes and both scalar operations have neutral element 1 and zero annihilator. The source operation (step prescription (3) and extension by the supremum over steps below the two inputs) is EXACTLY

    K ⋆ L = cl P(K,L).                                      (1)

Indeed a source step below f is exactly a rectangle whose upper corner belongs to K_f. Its product with a second such step is the rectangle of the coordinatewise product of their upper corners. Taking the join corresponds to closing the lower union. Degenerate steps represent the axes, as required. The order isomorphism also identifies the left-continuous representative of Xiu–Shi by taking right limits as in their Remark 3.11. Their first endpoint E_K(a) for a>0 is max{r:(r,a)∈K}; their second S_K(a)=sup_{γ>1-a}E_K(γ). The source generalized inverse (5) agrees with the definition of K_f.

The raw P (on lower sets, not requiring closure) is associative: both bracketings are the lower hull of {x⊙y⊙z}. For example a witness u≤x⊙y gives u⊙z≤(x⊙y)⊙z by monotonicity; conversely one may take u=x⊙y. It is also commutative, monotone, and P(K,Q)=K for lower K: x⊙y≤x, and y=(1,1) realizes x. Thus (1) is always commutative, monotone and unital, and associativity is the only issue.

## 3. Proof of Theorem A

### 3.1 Sufficiency, including a self-contained proof of the known cases

If both components are R, P(K,L) is already closed for closed K,L. To see this, take p_n∈P(K,L) tending to p and witnesses x_n∈K,y_n∈L with p_n≤x_n⊙y_n. Compactness of K×L yields a subsequence x_n→x∈K, y_n→y∈L. Monotonicity and separate right-continuity give joint upper semicontinuity: for any scalar coordinates u_n→u, v_n→v, the limsup of T(u_n,v_n) is at most T(u,v). Indeed for every ε>0 all late u_n,v_n are bounded by min(1,u+ε),min(1,v+ε); let ε decrease to zero and use joint right-continuity. Hence p≤x⊙y and p∈P(K,L). Equation (1) is then the associative raw product.

If both components are L, then for any lower set A and lower M containing axes,

    cl P(cl A,M) = cl P(A,M).                               (2)

For w∈cl A, z∈M, if either coordinate of w is 0 the product is on the axes. Otherwise choose a sequence w_n∈A approaching w from below (e.g. each coordinate strictly below and increasing to the corresponding coordinate of w; all such points belong to A by lower closure). Left-continuity of both sections gives w_n⊙z→w⊙z. All w⊙z, and their lower hull, lie in cl P(A,M). Reverse inclusion is immediate. Applying (2) to A=P(K,L), and then to the other bracketing by commutativity, proves associativity.

If T₁ is continuous and T₂ arbitrary, the needed identity (2) holds for A=P(K,L) with K,L closed. We give the compactness argument explicitly. Let w=(r,a)∈cl P(K,L) with r,a>0, and take witnesses x_n=(u_n,b_n)∈K, y_n=(v_n,c_n)∈L such that the two product coordinates dominate points tending to (r,a). By compactness choose a convergent subsequence x_n→(u,b), y_n→(v,c). Continuity of T₁ gives T₁(u,v)≥r, so u,v>0. For any s<r choose u'<u, v'<v positive with T₁(u',v')>s. Eventually u_n≥u',v_n≥v'. Put b*=sup_{n≥N}b_n, c*=sup_{n≥N}c_n. Lower closure and closedness give (u',b*)∈K,(v',c*)∈L (take coordinatewise suprema along sequences of points with fixed first coordinate). Monotonicity gives T₂(b*,c*)≥T₂(b_n,c_n) for every n≥N, hence ≥a. Therefore

    (s,a) ∈ P(K,L) for every 0≤s<r.                          (3)

For fixed z∈M, let s increase to r in (3). Continuity of T₁(-,z₁) gives (s,a)⊙z→w⊙z, regardless of T₂, so w⊙z∈cl P(P(K,L),M). The axes case is trivial. Lower closure proves (2) for this A. Both bracketings now equal the closure of the raw triple product. Interchanging the axes proves the same if T₂ is continuous.

### 3.2 Necessity: the crossed jump obstruction

Suppose L(T₁) fails and R(T₂) fails. Monotonicity and separate one-sided discontinuity provide a,w,ℓ,b,c,d∈I with a>0,b<1 such that

    T₁(r,w) ≤ ℓ < T₁(a,w)       for every r<a,
    T₂(b,c) < d ≤ T₂(t,c)       for every t>b.              (4)

For instance take ℓ=sup_{r<a}T₁(r,w), d=inf_{t>b}T₂(t,c). The output T₁(a,w)>0 and d>0. Choose strictly increasing r_n→a from below, and strictly decreasing t_n→b from above, with 0<r_n<a and b<t_n≤1. Let

    K = cl(∪_n R(r_n,t_n)),
    G = R(1,c),
    H = R(w,1).

All are legitimate elements. Every point (r,t)∈K with r≥a has t≤b unless it is on the horizontal axis (where t=0≤b); since a>0 it cannot be on the vertical axis. This follows directly by taking limits of points in the rectangles: if t>b, choose N with t_n<(t+b)/2 for n≥N, and the finitely many earlier rectangles have widths bounded strictly below a. Thus K avoids an open neighborhood of any (r,t) with r≥a,t>b.

Each (r_n,T₂(t_n,c))∈P(K,G), since T₁(r_n,1)=r_n. By (4), each (r_n,d)∈P(K,G); closure yields (a,d)∈K⋆G. Multiplying by the corner (w,1) of H gives

    (T₁(a,w),d) ∈ (K⋆G)⋆H.                                 (5)

But G⋆H=R(w,c) exactly (products of two rectangles have the prescribed corner, and axes). For any raw product of (r,t)∈K with (u,v)∈R(w,c) having both coordinates positive, u≤w and v≤c. If r<a, its first coordinate is ≤ℓ. If r≥a, then t≤b and its second coordinate is ≤T₂(b,c). The same dichotomy holds for the lower hull and for axis points, since the nonnegative bounds contain the axes. Consequently the entire raw product lies in the CLOSED set

    {(x,y): x≤ℓ or y≤T₂(b,c)}.

Taking its closure cannot add (T₁(a,w),d), which violates both inequalities by (4). Thus (5) is not in K⋆(G⋆H), proving nonassociativity.

This is a universal construction: one staircase and two single rectangles witness every such crossed pair of discontinuities, including at the boundary a=1 or b=0. Transposing the square exchanges T₁,T₂ and proves the analogous obstruction when L(T₂) and R(T₁) both fail.

If ⋆ is associative, neither obstruction is possible, yielding (L₁∨R₂)∧(L₂∨R₁). Distributing the two disjunctions gives (L₁∧L₂)∨(L₁∧R₁)∨(R₂∧L₂)∨(R₂∧R₁). A monotone scalar t-norm with both L and R is jointly continuous by monotone squeezing at every point. These are precisely the sufficiency cases proved above. This completes the original classification.

## 4. Consequences for Xiu–Shi Problem 7.2

In their precise same-grade sense (Definition 5.1), among all admissible pair-induced operations:

**B. Endpoint locality holds iff T₂ is minimum and T₁ is continuous.** All pairs preserve the sharp axis and induce T₁ on it. If endpoint-local, the two local functions at every grade agree with T₁ by testing sharp inputs. On R(1,a),R(1,b), the product is R(1,T₂(a,b)); the first endpoints of these rectangular elements take only 0 and 1, so same-grade locality would force the result R(1,min(a,b)). Thus T₂=min. Xiu–Shi Theorem 5.3 then forces T₁ continuous. Conversely if T₁ continuous and T₂=min, the raw product at grade a has maximal width exactly T₁(E_K(a),E_L(a)): corners of height at least a realize it, and every eligible product has both heights at least a. By continuous T₁ and minimum both right-continuous the raw product is closed. Passing to second endpoints (supremum of simultaneous increasing limits) gives the same scalar T₁. So this is the strong lifting and endpoint-local.

**C. A lattice residuum exists iff both scalar components are left-continuous.** In a complete lattice a monotone map has a right adjoint iff it preserves arbitrary joins: the adjoint is the join of all inputs whose output is bounded by the target. For necessity restrict the multiplication maps to each complete axis (rectangles R(r,1), R(1,a), including bottom), where the corresponding scalar operation is exactly T₁ or T₂. The axis embeddings preserve all joins, so preservation forces scalar supremum preservation in each argument, i.e. L(T₁),L(T₂). For sufficiency, both L imply (2), and raw lower product distributes over unions of lower sets. For any family of inputs their join is closure of union; applying (2), distributivity, and closure yields arbitrary-join preservation. Empty joins follow from zero annihilator. No reliance on a merely pointwise residual formula.

**D. Joint continuity for the endpoint topology holds iff T₁ is continuous, independently of T₂.** Necessity follows by restricting to sharp inputs, where the endpoint topology is ordinary scalar topology. For sufficiency use E_K(a)=max{r:(r,a)∈K} and d_E(K,K')=sup_{0<a≤1}|E_K(a)-E_{K'}(a)|. The second endpoints are suprema over corresponding ranges of grades and hence add no larger difference. We briefly justify the source metric-topology identification to avoid treating it as an assumption: if E-net and all its right limits (including the right limit at 0) converge at all grades, for any ε>0 choose a finite partition of [0,1] whose open subintervals have E-oscillation <ε. Such a partition exists because a bounded monotone function has only finitely many jumps of size ≥ε/2 and can otherwise be divided into finitely many value bands of length <ε/2. At every partition endpoint compare both one-sided values: E is left-continuous, and its right limits are S(1-a), with the upper endpoint E(1) also tested. Monotonicity squeezes all interior values between the two adjacent one-sided values; a finite maximum of pointwise errors plus ε bounds the uniform error. Thus the metric is equivalent to simultaneous endpoint convergence.

For δ bounding d_E(K,K') and d_E(L,L'), every (r,a)∈K has (max(0,r−δ),a)∈K' if a>0, with axes handled directly; likewise for L and in reverse. Uniform continuity of T₁ yields a modulus ω(δ)→0 so the first coordinate of each raw product can decrease by at most ω(δ) while keeping its second coordinate EXACTLY unchanged (T₂ unchanged). Thus the raw lower products and also their closures satisfy mutual horizontal shift inclusions (horizontal shift max(0,x−ω) is continuous). Consequently d_E(K⋆L,K'⋆L')≤ω(δ). This proves joint uniform continuity for ANY T₂, even discontinuous, and in fact admissibility is automatic by Theorem A.

**E. No pair-induced operation is continuous for the intended D-induced fuzzifying topology as a joint operation, or even has all translations continuous.** This statement means in particular that no joint continuity notion implying continuity of fixed-variable sections can hold. The literal alternate quantifier order indexed in Xiu–Shi p.17 makes the topology trivial, in which case every map is continuous; as Agent 66 discusses in the separate Problem 7.1 proof, the intended Shi formula is instead

    τ(A)=inf_{x∈A} sup_{s>0} inf_{y∉A} D(x,y)(s),
    D(x,y)(s)=sup{a: δ_a(x,y)≥s},
    δ_a(x,y)=max(E_x(a)−S_y(a),E_y(a)−S_x(a),0).

Use the nonsharp z=R(1,1/2)∪R(1/2,1); its first endpoints are 1 for a≤1/2 and 1/2 for a>1/2. Write y=R(1,1) for the unit, and x_q=R(1,1−q) for 0<q<1/2. Its E is 1 up to grade 1−q and 0 thereafter, and S is 0 up to grade q and 1 thereafter. Hence sup_{s>0}D(x_q,y)(s)=q. Yet z⋆y=z, whereas z⋆x_q≤x_q gives E_{z⋆x_q}(1)=0<E_z(1). (The inequality also follows directly from raw products being below their inputs and closure.) For any a<1/2, E_z(a)−S_z(a)=1/2 and E_t(a)≥S_t(a) for every t. Thus the two directional differences in δ_a(t,z) sum to at least 1/2, giving δ_a(t,z)≥1/4 uniformly. The singleton-complement A=X\{z} has τ(A)≥a for every a<1/2, hence ≥1/2. Its pullback under F_z(u)=z⋆u contains x_q and omits y for every q>0, so τ(F_z^{-1}(A))≤q for every q, hence zero. This disproves section continuity for every pair, with a universal loss ≥1/2. It does NOT characterize every individual fixed-multiplier translation for arbitrary pairs; nor is any arbitrary non-pair-induced classification claimed.

## 5. Source, priority, and verification state

The original Wu–Sun–Lai abstract and §5 p.15 explicitly state that the complete admissible-pair characterization remained open, and the §3 pp.6,8 step prescription and supremum extension give the exact operation, not a separately invented convolution. Theorem 4.2, p.11, covers one continuous component; the two-left-continuous case is prior tensor-product quantale theory. Example 4.4, p.14, is one mixed counterexample. Our universal crossed-discontinuity obstruction and both-right-continuous proof go beyond these results. The later Xiu–Shi §7 p.31 poses a broader non-endpoint-local classification and the specific pair-induced property questions treated in §4. See [source notes](../resources/source-notes.md).

The accessible indexed primary pages were read on 7 Dec 2026. Direct PDF/HTML transport and page screenshot retrieval failed; this limits independent source/priority confidence, not the mathematical proof. Targeted searches for Wu–Sun–Lai pair-induced associativity, right-continuity and the complete characterization found their original open question and known sufficient cases, with no identified prior full criterion. Priority search is bounded, not exhaustive. The proof is complete analytic mathematics for the literal original and uses no finite computation. A Lean order-algebra formalization is planned; no kernel check is yet claimed. Two independent nonauthor reviews and source/priority adjudication remain necessary. The theorem is one candidate original (Wu–Sun–Lai §5); the Xiu–Shi pair subproblem and properties B–E are companions, not extra verified originals.
