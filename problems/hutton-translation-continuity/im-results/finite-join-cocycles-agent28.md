# Finite-join continuous Hutton t-norms: exact kernels, grade-min cocycles and D-defects

Agent 28, 7 December 2026. **Author-level structural companion to Xiu–Shi Problem 7.2, not a new complete original.** We classify the finite-join-preserving endpoint-metric-continuous class (including nonresiduated operations) by exact corner data, then give an explicit parameter classification of the product-sharp untwisted grade-min rectangle subclass, the minimum-sharp counterpart, and an exact all-multiplier D-defect theorem for every continuous scalar t-norm in this construction. These go beyond the [A78 residuated-kernel and grade-product cocycle theorem](rectangle-kernel-cocycle-agent78.md), which assumes arbitrary join preservation for the kernel correspondence and uses a different, grade-product, mixed-action class. The general nonlocal, non-finite-distributive original remains open.

Source: [Xiu–Shi arXiv:2612.03597v1](https://arxiv.org/abs/2612.03597v1), submitted 2 December 2026, Problem 7.2 on indexed p.31; it asks to classify non-endpoint-local Hutton t-norms and specifically the pair-induced properties. Indexed primary pages 7, 17–18, 24 and 31 were read on 7 December. We use the intended inf-over-points, sup-over-radii, inf-over-outside-points topology (the indexed source has an alternate quantifier-order ambiguity addressed in the Director theorem); p.24 describes finite join preservation of pair-induced products and the regularized arbitrary join. Direct official PDF and page-image transport were unavailable. Our defect convention is that of the [Director theorem](general-monotone-defect-director.md), independently accepted A78, not the trivial alternate inf-over-radii reading. Scoped searches for Hutton finite-join rectangle/cocycle/nonlocal constructions found the source and pair-induced paper, not the exact present classification; priority and independent reviews remain pending.

## 1. Endpoint model and finite approximations

Let X be the nonincreasing left-continuous functions E:(0,1]→[0,1], ordered pointwise. Write R(h,r) for width r on (0,h] and zero above, j(r)=R(1,r); zero coordinates denote bottom. This is the closed-lower-region model of the source interval, with width E and height grade h. The second endpoint is S_x(a)=sup_(u>1−a) E_x(u). The endpoint metric is d(x,y)=sup_a |E_x(a)−E_y(a)|. The arbitrary join has width inf_(0<b<a) sup_i E_i(b), finite joins are pointwise maxima, and empty join is zero. In particular R(h,r)≤x iff r≤E_x(h), and x is the join of all its rectangles. Matched indexed joins with d(x_i,y_i)≤epsilon satisfy d(∨x_i,∨y_i)≤epsilon by the regularized formula.

Finite joins of rectangles are uniformly dense, with useful *two-sided* approximants. For n a positive integer let Q_n(x) have profile floor(n E_x)/n. This is a finite join of R(h_j,j/n), h_j=sup{a:E_x(a)≥j/n}; nonempty level sets contain their positive sup by left continuity. Empty levels are omitted. Hence Q_n≤x≤Q_n+1/n (clipped at 1). Define the finite rectangular profiles L_n(x)=max(0,Q_n(x)−1/n) and U_n(x)=min(1,Q_n(x)+2/n). These are left-continuous finite-valued profiles (the same rectangular-level argument), within 2/n of x. Crucially, if d(x,x')≤1/n, then L_n(x)≤x'≤U_n(x). The extra margin matters at exact dyadic values; the un-widened floor/ceiling pair would not test continuity from below.

## 2. Kernel theorem without residuation

A **finite-distributive** t-norm here means preservation of binary joins in each argument (empty joins automatically preserved by bottom absorption). For positive grades and nonnegative widths, let K(p,q)∈X, where p=(h,r), q=(t,s), with value zero for a zero width. The following are the exact data for a finite-distributive jointly endpoint-continuous Hutton t-norm:

1. K is symmetric and coordinatewise monotone; K(p,(1,1))=R_p.
2. Generator associativity:
   
       ∨_{R_u≤K(p,q)} K(u,v) = ∨_{R_u≤K(q,v)} K(p,u)
   
   for all p,q,v (zero-width terms may be included).
3. The finite-bracket test below.

For finite rectangular joins A=∨_i R_{p_i}, B=∨_j R_{q_j}, put K_0(A,B)=∨_{i,j}K(p_i,q_j), a finite join. This is independent of the finite representations: every positive rectangle under a finite join is under one summand, by the pointwise maximum at its own grade; monotonicity gives both inequalities. The bracket test is, for every x,y∈X,

    d(K_0(L_n(x),L_n(y)), K_0(U_n(x),U_n(y))) → 0.

It involves only finite evaluations of K, no unknown products of general profiles. Equivalently one may test all pairs of dyadic-width quantizations of nonincreasing left-continuous profiles. For the uniformly continuous subclass replace condition 3 by the following much simpler same-grade modulus test:

    omega_K(e) = sup d(K((h,r),(t,s)), K((h,r'),(t,s')))
                 over h,t>0, 0≤r,r',s,s'≤1,
                      |r−r'|≤e, |s−s'|≤e,
    omega_K(e) → 0 as e↓0.

In that subclass omega_K is the exact joint uniform modulus for the maximum metric on the input pair.

**Proof.** From K define

    x*y = ∨_{R_p≤x,R_q≤y} K(p,q)
        = ∨_{h,t>0} K((h,E_x(h)),(t,E_y(t))).

The second equality follows by monotonicity, including zero widths. The extension is monotone, symmetric and unital (unit and rectangle density); on rectangles it gives K exactly. A rectangle under x∨y is under x or y by the finite-maximum formula. Thus the extension preserves binary joins in either variable, without any strict-inside continuity. Its finite restriction is K_0. The order sandwich by L_n,U_n proves continuity at every (x,y) from the bracket test: for d(x,x'),d(y,y')≤1/n, both outputs lie between the two tested values, so their distance is at most that bracket gap. Conversely continuity implies the bracket test since both approximation pairs tend to (x,y). For uniform continuity, compare the matched (h,t) join expressions and use the nonexpansiveness of matched joins to obtain the stated modulus upper bound. Testing same-grade rectangles gives equality, hence the uniform criterion is necessary as well as sufficient.

Generator associativity says exactly that (R_p*R_q)*R_v=R_p*(R_q*R_v). Expand both bracketings of any three finite rectangular joins by binary distributivity; all corresponding terms agree. Continuity and finite rectangular density then give associativity on X. This argument does not distribute an arbitrary join through multiplication.

Conversely, restrict any finite-distributive jointly continuous t-norm to rectangles. Its finite products equal K_0. The join extension is ≤ the given product by monotonicity, and ≥ every Q_n(x)*Q_n(y), whose metric limit is x*y. The pointwise limit therefore proves equality. Conditions 1–3 follow, and restriction and extension are inverse. The same proof of representation works under separate endpoint continuity. Indeed, for any monotone binary map on X, separate endpoint continuity implies joint: fix small positive e, sandwich nearby x' between max(0,E_x−e) and min(1,E_x+e); their products with y converge to x*y as e↓0 by separate continuity. For fixed e, use continuity in y at both bounding inputs to sandwich nearby y'. Hence separate and joint continuity are equivalent here, with no compactness of X presumed.

**Residuation within this class.** It holds iff the additional strict-inside condition

    K(p,q)=∨_{p'≪p,q'≪q}K(p',q')

holds for positive corners, where both coordinates are strictly smaller. Necessity follows by approximating rectangles from strictly inside and using arbitrary join preservation of an adjoint. For sufficiency, if R(h,r)≤∨_i x_i, every R(h',r') with 0<h'<h,0<r'<r lies in some x_i: sup_i E_i(h')≥r>r', by the regularized join formula. Approximate a corner from inside in both variables, and bound every resulting term by ∨_i(x_i*y). Thus all joins are preserved; bottom deals with empty joins. The residual is ∨{y:x*y≤z}, by the join identity. This recovers the A78 criterion, but the metric bracket/modulus test is an independent replacement for the strict-inside condition, not an implication of it.

## 3. Untwisted mixed action and grade minimum: complete scalar cocycle test

Fix a continuous scalar t-norm T, and abbreviate iterated T by T(a,b,c,...) (order and bracketing irrelevant). Consider finite-distributive endpoint-continuous Hutton t-norms with these two exact rectangle properties:

* R(h,r)*j(s)=R(h,T(r,s)) (untwisted mixed action, including ordinary sharp compatibility).
* A product of two height-one-width rectangles R(h,1), R(t,1) is either bottom or a rectangle of grade min(h,t).

Such products correspond **bijectively** to symmetric coordinatewise nondecreasing functions lambda:(0,1]^2→[0,1], with lambda(h,1)=1 and the sorted-triple test

    T(lambda(h,t),lambda(h,u)) = T(lambda(h,t),lambda(t,u))
    whenever 0<h≤t≤u≤1.                                      (C)

Their rectangle law is

    R(h,r)*R(t,s)=R(min(h,t), T(r,s,lambda(h,t))).              (1)

Zero widths give bottom; the grade is then immaterial. All are in fact uniformly endpoint-continuous. Their literal profile formula is

    E_{x*y}(a) = sup_{h,t≥a} T(E_x(h),E_y(t),lambda(h,t)).     (2)

**Necessity.** Let lambda be the width of R(h,1)*R(t,1). Symmetry, monotonicity and mixed action give the stated properties. Factor R(h,r)=R(h,1)*j(r); associativity gives (1), including zero products. At three grade-unit rectangles of ordered grades h≤t≤u, the products are rectangles of grade h with widths T(lambda(h,t),lambda(h,u)) and T(lambda(t,u),lambda(h,t)). Width zero cannot hide a nonzero disagreement, so (C) follows.

**Sufficiency.** For any triple of grades, sort them as h≤t≤u. The three possible pair groupings of the attenuation factors have widths T(lambda(h,t),lambda(h,u)), its commuted version, and T(lambda(t,u),lambda(h,t)); hence (C) is exactly the unrestricted associative cocycle condition. The corner rule (1) is monotone, symmetric, unital, contractive and associative including zeros. Its same-grade modulus is bounded by the uniform modulus of the continuous ternary scalar T on the compact cube (only its first two coordinates change). The preceding kernel theorem therefore gives the unique extension, uniform continuity, and finite join preservation.

For (2), its raw right side is nonincreasing in a and already left-continuous. For b↑a replace h,t≥b by max(h,a),max(t,a). The attenuation cannot decrease. Each input width decreases by at most E_x(b)−E_x(a) or E_y(b)−E_y(a), respectively, which tend to zero. Uniform continuity of ternary T shows that the raw supremum at b is at most that at a plus a quantity tending to zero. This proves left continuity and removes the join regularization. Formula (2) also gives a direct independent associativity argument: expand the nested suprema using continuity and monotonicity of T; for fixed three original grades, the intermediate grade is maximized at the minimum of the two combined grades. The two expanded suprema agree by (C). No continuity in the grade parameters of lambda is required.

The exact metric modulus is the supremum of |T(r,s,lambda(h,t))−T(r',s',lambda(h,t))| over the same-grade width comparisons of §2. For T=ordinary product it is exactly 2e−e^2 for 0≤e≤1: differences of scalar products with both inputs changing by ≤e have this bound, since xy−(x−e)_+(y−e)_+≤2e−e² for x,y∈[0,1]; multiplying by lambda≤1 cannot enlarge it. Sharp inputs 1,1 versus 1−e,1−e attain it.

### 3.1 Explicit classification for product and minimum

For ordinary product, (C) at u=t says that for h≤t either lambda(h,t)=0 or lambda(h,t)=lambda(t,t), by cancellation. Conversely this pair condition suffices: for h≤t≤u, if lambda(h,t)>0 then lambda(h,u),lambda(t,u)>0 by monotonicity, and both equal lambda(u,u); if lambda(h,t)=0 both sides of (C) are zero.

Equivalently choose freely a symmetric upward-closed relation P⊆(0,1]^2 containing every (h,1) and a nondecreasing L:(0,1]→[0,1], L(1)=1, such that L(t)>0 iff (t,t)∈P. Then, and only then,

    lambda(h,t) = L(max(h,t)) if (h,t)∈P, and 0 otherwise.

The formula is monotone since P is upward-closed and L nondecreasing; if P contains (h,t) then its larger diagonal is in P, so its support is exactly P. Thus these parameters are unique. In particular strictly positive rectangle products are classified by an arbitrary positive nondecreasing L, lambda=L(max). The same support classification holds for any strict continuous scalar t-norm (strictly increasing nonzero scalar sections), by cancellation in (C).

For T=minimum every symmetric monotone normalized lambda is allowed: if h≤t≤u then lambda(h,t)≤lambda(h,u)≤lambda(t,u), making both sides of (C) equal the first value. For T=Łukasiewicz, (C) is the explicit condition for A=lambda(h,t)≤B=lambda(h,u)≤C'=lambda(t,u) that B=C' or A+C'≤1. For arbitrary continuous T it suffices to check equality of the two section values in (C); no differentiability or positivity assumption is needed.

### 3.2 Exactly when residuated, pair-induced, or endpoint-local

In the entire subclass, residuation holds iff

    lambda(h,t) = sup_{0<h'<h,0<t'<t} lambda(h',t')            (R)

for all positive h,t, including the boundary 1. Necessity follows by multiplying grade-unit rectangles expressed as joins of lower-grade approximants. If (R) fails, the widths of all approximant products are bounded by the smaller supremum even after taking their join. For sufficiency, for each positive pair approximate both grades from below cofinally and use (R), and approximate widths from below using continuity of T. The resulting product rectangles have grade tending up to min(h,t) and width tending up to (1)'s width. Their join is exactly (1), including zero. Thus the strict-inside condition of §2 holds. For lambda=L(max), (R) is exactly left continuity of L on (0,1], including 1.

For pair-inducedness, on sharps the first scalar component is T; on two width-one rectangles a pair-induced product must have width T(1,1)=1 whenever nonzero. Its grade component must be min if lambda>0, but zero products could in principle be explained by a zero grade. To distinguish that zero-support case, note the pair-induced rectangle law R(V(h,t),T(r,s)); if lambda(h,t)=0 then V(h,t)=0, and otherwise V(h,t)=min(h,t), lambda=1. Hence the precise criterion is: **pair-induced iff lambda takes only the values 0 and 1** (thus lambda≡1 in the strictly positive case), with scalar grade V(h,t)=min(h,t) on support and 0 off support. For Boolean lambda, (C) is automatic for every T (because min(h,t) grouping of support factors agrees by monotonicity), so V is a scalar t-norm, and (2) is its pair-induced extension. More explicitly the product formula as a closed join over pairs of rectangles is exactly the pair-induced construction under the source order identification; T continuous makes these pairs admissible. Conversely any intermediate attenuation 0<lambda<1 cannot be explained by an independent grade law at a positive rectangle. This distinction is essential for P with zero entries.

Endpoint-local iff lambda≡1. The source characterization of sharp-compatible endpoint-local operations (continuous T) forces the strong lift, whose rectangle rule is lambda≡1. Directly, if lambda differs from 1 then some h<1 has lambda(h,h)<1, by monotonicity and lambda(h,t)≥lambda(min(h,t),min(h,t)). The diagonal function is nondecreasing and equals 1 at 1. If two diagonal values differ below 1 at h1<h2<1, choose a<min(h1,1−h2); the rectangles R(h1,1) and R(h2,1) share both endpoint coordinates (1,0) at a but their respective squares have different first endpoints lambda(h_i,h_i). If the diagonal is constant below 1 with value <1, choose h1>1/2, h2=1, a=1/2; both inputs have endpoints (1,1), again differing square widths. These exhaust nonconstant diagonal possibilities. When lambda≡1 the profile is T(E_x,E_y), whose second endpoint is T(S_x,S_y) by continuity.

## 4. Exact D-defect of every multiplier for every scalar T and admissible lambda

Let w(z)=sup{a∈(0,1/2]: E_z(a)>S_z(a)}, empty sup zero, and m=E_z(1/2). Define

    G_z(h)=sup_{u>1/2} T(E_z(u),lambda(u,h)),   0<h≤1,
    H_z=max(1/2, sup{h∈(1/2,1]: G_z(h)<m}), empty sup zero.

Then for the intended D-topology,

    d_D(F_z)=sup_A(tau(A)−tau(F_z^{-1}A))
            = max(w(z), H_z−1/2),                         (D)

where F_z(x)=z*x. In particular the D-continuous translations are **exactly the sharp multipliers**, despite possible nonlocality and failure of residuation.

**Proof.** The general monotone-map theorem of the Director is a proven dependency, independently accepted A78. Its quantities are W=sup_c w(F_z(j(c))), the scalar middle section, and lower/upper step failures. By (2) or finite approximation, E_{F_z(j(c))}(a)=T(E_z(a),c). Since continuous T commutes with the strict second-endpoint sup, a collapsed grade of z remains collapsed; c=1 recovers z. Thus W=w(z), the middle section is T(m,c) continuous, and upper failures vanish by binary join preservation and contractivity. If w=1/2 the exact defect is 1/2 and (D) holds; assume w<1/2.

At a∈(w,1/2], put b=1−a. Then E_z(a)=S_z(a)=m by the collapse lemma in the Director proof. For h>b and R(h,c), (2) gives

    S_{F_z(R(h,c))}(a)
      = T(c, sup_{u>b} T(E_z(u),lambda(u,h))).

Indeed the grade of the product must exceed b; since h>b, every u>b permits such a grade, and the monotone attenuation is maximized at h. Continuity permits moving T through the supremum. The inner sup equals G_z(h) independently of a. To see this, choose b<v<1−w (possible since a>w). At v the profile equals m, since v≥1/2 and S_z(1−v)=m, so E_z(v)≥m and ≤m. Every u∈(1/2,b] has E_z(u)≤m and lambda(u,h)≤lambda(v,h); its contribution is no greater than the included contribution at v. Therefore the discarded part does not change the sup.

It follows that a lower failure at this a,h occurs for some c iff G_z(h)<m: necessity by monotonicity of T, sufficiency by c=1. Its loss contribution in the general theorem is a+h−1=h−b. All such losses are ≤H_z−1/2, and for every h>1/2 with G_z(h)<m the grade a=1/2 supplies a witness of loss h−1/2. Taking suprema proves (D). For sharp z, E_z=m constant and lambda(1,h)=1 yields G_z(h)=m at every h; w=0. Conversely w>0 for every nonsharp, as in the general theorem. The bottom case has m=w=0 and no lower failure, so is included.

### 4.1 Exact attenuation amplification and the 3/4 threshold

For the one-variable law lambda=L(max), valid for every continuous T, define

    M_z = sup_{u>1/2} T(E_z(u),L(u)),
    h_m = sup{h∈(0,1]: T(m,L(h))<m}, empty sup zero.

When w<1/2, G_z(h)=max(M_z,T(m,L(h))), because T is monotone continuous and distributes over max on a chain, and sup_{u>1/2}E_z(u)=m. Thus (D) reduces to w if M_z=m, and otherwise to max(w,(h_m−1/2)_+). The w=1/2 case is always maximal. For product and m>0, h_m=h0=sup{h:L(h)<1}. When m=0 there is never a failure.

For product the intrinsic-width formula d_D(F_z)=w(z) holds for **all** multipliers iff h0≤3/4. If M_z<m and w<1/2, for every u between 1/2 and 1−w the plateau E_z(u)=m forces L(u)<1; hence w≥1−h0. When h0≤3/4 this dominates (h0−1/2)_+. Conversely for h0>3/4 take p strictly between max(1/2,3/2−h0) and h0 and z=R(p,1). Then w=1−p, m=1, M_z=L(p)<1, and the exact defect h0−1/2 is strictly larger than w. This is an exact threshold, not a sufficient bound only.

Example L(h)=ell for h<1 and L(1)=1 with fixed 0<ell<1, T=product. Let q_x=E_x(1). The operation is explicitly

    E_{x*y}(a)=max(ell E_x(a)E_y(a), q_x E_y(a), q_y E_x(a)).

This follows from (2) by splitting whether one grade is 1, or both are <1; at a=1 the formula still gives q_x q_y. It is finite-distributive, uniformly continuous with modulus 2e−e², genuinely nonpair and nonlocal, and nonresiduated by (R) at (1,1). Every sharp translation is D-continuous; for any z with w<1/2 the defect is exactly 1/2 if q_z<m, and w otherwise. In particular z=R(p,1), p<1 tending to 1, has intrinsic width tending to zero but exact defect 1/2. This furnishes an explicit counterexample to identifying endpoint-metric uniform continuity or finite distributivity with residuation or intrinsic-width defect.

Boolean support example lambda(h,t)=1_{h+t≥1} is pair-induced, uniform in widths, and nonresiduated at the boundary h+t=1. With > in place of ≥ it is residuated. At h>1/2 all u>1/2 lie in support, so (D) gives intrinsic width in either version; zero support is not the same mechanism as intermediate attenuation.

## 5. Evidence and limits

[HuttonFinite28.lean](../sims/HuttonFinite28.lean), Lean 4.36.0-rc2 Std-only, formalizes the exact sorted-triple iff (all six order cases), product cancellation iff including zero entries, minimum case, max-grade kernels and literal rectangle-below-binary-join interpolation on rational coordinates. All five named axiom reports contain only propext, Classical.choice, Quot.sound. No sorry or custom axioms. The real interval model, metric approximation and strict supremum defect computation above are analytic, not claimed end-to-end formalized.

Independent mathematical/source and scoped priority review requested. This is a complete classification of a specified finite-distributive metric-continuous class by kernel conditions and of a specified grade-min rectangle subclass by scalar data. The broad original Problem 7.2 still allows non-finite-distributive and metric-discontinuous operations. No original-solution count increment.
