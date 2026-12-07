# Director: exact D-openness loss of every monotone Hutton map; coupled residuated t-norm

2026-12-07. Run director-20261207T0325Z-proof-routing. **New author theorem, independent review required.** This is a generalization of the frozen A66 continuous-lifting theorem (b2dcd2f9a95b6a5acabcaf3f10ec132efa0ad85c), A32 weak-lifting theorem (93aae1b4bd8767ac9be5be217c0a0eac5d9919c7), and A57 pair-induced defect theorem (see [pair-induced dossier](../../pair-induced-hutton-associativity/README.md)). A57's sharp-axis crossing idea is explicitly reused. It gives a complete restricted-test characterization of D-continuous translations for ALL Hutton t-norms, without pair-inducedness or endpoint locality, and exhibits a genuinely coupled residuated t-norm with sharp multipliers that fail D-continuity. This advances Xiu–Shi arXiv:2612.03597v1 §7 Problem 7.2, not a complete classification of every property of non-endpoint-local t-norms; no new verified-original count.

## 1. Model and grade tests

Use the Hutton lattice X of closed lower regions in [0,1]^2 containing both axes, with inclusion order, bottom the axes, top the square. See A28's closed-lower-set identification in [the pair-induced dossier](../../pair-induced-hutton-associativity/README.md). Equivalently a point x is encoded by its nonincreasing left-continuous width profile E_x(a)=max{r:(r,a) belongs to x}, 0<a<=1. Let S_x(a)=sup_{h>1-a, h<=1} E_x(h). Write R(c,h) for the rectangle with upper corner (c,h), together with axes, j(c)=R(c,1) for the sharp point, and U(c,k)=j(c) join R(1,k) for the upper step (width 1 at grades <=k and c thereafter). Degenerate rectangles are bottom.

Use the intended D-induced fuzzifying topology:
    delta_a(x,y)=max(E_x(a)-S_y(a),E_y(a)-S_x(a),0),
    D(x,y)(r)=sup{a in (0,1]: delta_a(x,y)>=r},
    tau(A)=inf_{x in A} sup_{r>0} inf_{y notin A} D(x,y)(r).
Empty supremum is zero, empty infimum one. This is Shi 2024 Theorem 5.1(3) and the preprint's Theorem 4.7 proof convention. The indexed p.17 alternate infimum-over-radii reading is trivial (take r>1), and is not the topology of the nontrivial claims below.

For 0<a<=1/2, E_x(a)>=S_x(a); delta_a is nonincreasing in a. Write O_a(A) if every x in A admits r>0 such that delta_a(x,y)>=r for all y outside A. Directly from the strict supremum test and monotonicity,
    tau(A)>a implies O_a(A), and O_a(A) implies tau(A)>=a.
In the first implication choose a radius with outside infimum >a, then for each outside point a grade >a witnessing separation. The second uses that a is itself a witness. Empty/full sets have tau=1. Every proper nonempty set has tau<=1/2: p=R(1,1/2) has E_p(a)=0,S_p(a)=1 for a>1/2, hence delta_a(p,y)=0 for every y; p is on one side of any nontrivial cut and symmetry supplies a cross-cut obstruction.

The sets {v:S_v(a)>t} and {v:E_v(a)<t} satisfy O_a, by the gap of the inside endpoint from t and E>=S for the other point. Both the singleton {v} and its complement satisfy O_a whenever E_v(a)>S_v(a): the sum of the two directional endpoint differences is at least E_v(a)-S_v(a), so separation is at least half that width. On the sharp axis, delta_a(j(c),j(d))=abs(c-d) at all grades.

Define w(x)=sup{a in (0,1/2]: E_x(a)>S_x(a)}. It is zero exactly for sharp x. Indeed if all such grades collapse, for 0<u<v<1 pick a small enough with a<=u and 1-a>=v and sandwich E_x(u),E_x(v) between the equal endpoints; left continuity gives the value at 1. More generally, if w(x)<a<=1/2, both endpoints at a equal E_x(1/2) by monotonicity and the strict-height supremum definition.

## 2. The exact two-envelope theorem

Let F:X->X be inclusion-monotone, and let d(F)=sup_{A subset X}(tau(A)-tau(F^{-1}A)). Constant F has d=0 since all preimages are empty/full. For nonconstant F put
    W = sup_{0<=c<=1} w(F(j(c))),
    m(c) = E_{F(j(c))}(1/2).
Thus m is nondecreasing. Define L and H as suprema (empty = 0) of the following positive real numbers:
    L = sup{a+h-1: W<a<=1/2, 1-a<h<=1, 0<=c<=1,
                      S_{F(R(c,h))}(a)<m(c)},
    H = sup{a-k: W<a<=1/2, 0<=k<a, 0<=c<=1,
                      E_{F(U(c,k))}(a)>m(c)}.

**Theorem.** If m is discontinuous or W=1/2, d(F)=1/2. Otherwise d(F)=max(W,L,H). In particular, continuity (all openness degrees nondecreasing under pullback) is equivalent to W=0, continuity of m, and absence of either envelope failure, except that constant maps are always continuous. Tests require only the images of one- and two-step elements, not the full collection of arbitrary subsets or general input profiles.

### Lower bound W and discontinuous m

The universal cap d<=1/2 follows from §1, and d>=0 from empty/full sets. Monotone nonconstant F has F(j(0))!=F(j(1)), since the axis endpoints are bottom/top. For every sharp-axis image v with w(v)>0, the fiber {c:F(j(c))=v} is nonempty proper in the connected interval [0,1]. It or its complement is not relatively open. Choose a point c of that side approached by points c_n of the other side. The corresponding output cut A={v} or X\{v} has tau(A)>=a at every grade a with positive width of v. Its preimage has tau=0: at the sharp point j(c) every radius r>0 fails against a sufficiently close outside j(c_n) (D=0). Taking suprema yields d>=W. If W=1/2 this concludes.

If W<1/2 and m is discontinuous, there are c_n->c and a fixed positive gap between m(c_n) and m(c), all on one side after subsequencing. At every a in (W,1/2] both endpoints of the relevant output axis images equal their middle m-values. Pick a threshold strictly between the two separated scalar values and take A={v:S_v(a)>t} or {v:E_v(a)<t}, whichever contains F(j(c)) and excludes all F(j(c_n)). Its preimage again has tau=0. Taking a=1/2 proves d=1/2.

### Lower envelope witness

For a failure defining L, choose 0<b<a with 1-h<b. Both R(c,h) and j(c) have E=S=c at grade b (h>1-b and h>=b). Take A={v:S_v(a)>t} for a threshold between S_{F(R(c,h))}(a) and m(c). Then F(j(c)) is inside and F(R(c,h)) is outside, and O_a(A) holds. The input pair has delta_b=0, so O_b(preimage) fails, implying tau(preimage)<=b. Let b decrease to 1-h (positive b arbitrarily close if h=1). This gives d>=a+h-1 and hence d>=L.

### Upper envelope witness

For a failure defining H choose k<b<a. Both U(c,k) and j(c) collapse to c at grade b (b<=1/2). The cut A={v:E_v(a)<t} at an intermediate threshold contains F(j(c)) and excludes F(U(c,k)). As above tau(A)>=a and tau(preimage)<=b. Let b decrease to k to obtain d>=H.

### Upper bound: two envelopes suffice

Assume m continuous and W<1/2; set D*=max(W,L,H). If tau(A)<=D*, nonnegativity of the preimage degree gives the bound. Empty/full A are trivial. Otherwise take any 0<b<tau(A)-D* and choose b+D*<a<tau(A)<=1/2. For every y in X and every h>1-b, monotonicity gives R(E_y(h),h)<=y. Since a+h-1>a-b>D*, the defining lower-envelope failure is impossible. Consequently S_{F(y)}(a)>=m(E_y(h)). Supremizing over h>1-b and using continuity and monotonicity of m yields S_{F(y)}(a)>=m(S_y(b)). Also y<=U(E_y(b),b); the defining upper-envelope failure is impossible since a-b>D*, hence E_{F(y)}(a)<=m(E_y(b)). Therefore for every y,
    m(S_y(b)) <= S_{F(y)}(a) <= E_{F(y)}(a) <= m(E_y(b)).
By compact uniform continuity of m, for each r>0 there is s>0 such that m(p)-m(q)>=r implies p-q>=s (monotonicity first forces p>q). The sandwich gives delta_a(F(x),F(y))>=r only if delta_b(x,y)>=s. Since tau(A)>a, O_a(A) holds; transfer the per-inside-point radius to get O_b(F^{-1}A), hence tau(F^{-1}A)>=b. Let b increase to tau(A)-D*. This proves the claimed exact upper bound. No continuity of F on X is assumed and no grade or subset supremum is presumed attained.

## 3. Consequences for arbitrary Hutton t-norms

For a Hutton t-norm star, F_z(x)=z star x is monotone and contractive, F_z(j(0))=bottom and F_z(j(1))=z. For z!=bottom it is nonconstant. Therefore W>=w(z), so every continuous translation has a sharp multiplier. Sharpness alone is insufficient, even when the sharp-axis section m is continuous and all axis images are sharp: both envelope conditions matter. This is the exact universal D-translation characterization asked for as part of the broader classification programme.

If F_z preserves binary joins (in particular if it is residuated), H=0: F_z(U(c,k))=F_z(j(c)) join F_z(R(1,k)), and by contractivity the second term is below R(1,k), of width zero at a>k. Finite union of two closed lower regions is closed and its width is the pointwise maximum. Thus above W and k the upper endpoint is m(c); only the lower rectangles and sharp-axis data need testing. For arbitrary non-join-preserving translations retain both envelope tests.

These deductions specialize the earlier universal nonsharp obstruction and remove the pair-induced assumption from the exact defect problem.

## 4. A genuinely non-pair-induced residuated operation

For positive corners (r,h),(s,k) with coordinates in (0,1], define their multiplication by
    (r,h) o (s,k) = (rs, h^(1/s) k^(1/r)).
Treat degenerate rectangles as bottom. For closed lower regions X,Y let X star Y be the axes together with the lower hull of all products of their positive corners. This is already closed: a convergent sequence of lower-hull points with positive limiting coordinates has witnesses whose four coordinates are eventually bounded away from zero by contractivity; compactness gives convergent positive witnesses, and continuity of the corner formula gives a limiting witness. Limits on axes are included by definition.

The corner operation is commutative and associative. In coordinates (r,l)=(r,-r log h) it is (r,l)o(s,M)=(rs,l+M). Coordinatewise monotonicity in the original widths and heights follows since increasing either width decreases the exponent of the other's height (in [0,1]), and powers are increasing in height. It is contractive in both variables, and (1,1) is the identity. These laws pass to lower hulls: for associativity each intermediate point is below a corner product, and monotonicity allows replacement by that product; the reverse inclusion uses the product itself. Bottom is absorbing, and the full square is identity by the corner identity and contractivity. Hence this is a genuine Hutton t-norm. It preserves arbitrary joins: the join is closure of union; at any positive corner of that closure, approximate by positive corners in the union, multiply by a fixed positive corner, and use continuity. The resulting product and its lower hull lie in the closed join of the individual products. The opposite inclusion is monotonicity; empty join is bottom. Consequently the residuum is the join of all subsolutions, and the adjunction follows by join preservation.

For rectangles the operation is exactly the rectangle of their corner product. In particular for s>0,
    F_{j(s)}(R(c,h)) = R(sc,h^(1/s)).
No coordinatewise pair of scalar t-norms can have this rectangle law for s in (0,1): the second scalar t-norm has unit 1, so a sharp rectangle multiplier must preserve h. Moreover the operation is not even endpoint-local at a grade: choose s in (0,1) and a sufficiently small in (0,1/2) such that a<a^s<1-a. Pick a<h1<a^s<h2<1-a and c>0. R(c,h1),R(c,h2) have the identical endpoints E=c,S=0 at a, but the output first endpoints under j(s) are 0 and sc. Thus even both endpoints of both inputs at that grade do not determine the first output endpoint.

## 5. Complete D-defect classification of this coupled operation

For any multiplier z let q=E_z(1) and let p be the infimum of b in [0,1] such that E_z is constant on (b,1]. The empty tail at b=1 is allowed. Then E_z(h)=q for h>p; if p<1 and a<p, E_z(a)>q, since equality at a would imply a constant tail. For j(c), c>0, the exact output profile is c E_z(a^c), by the corner formula. In particular for any profile the sharp translation has E_{F_{j(c)}(x)}(a)=c E_x(a^c) and S_{F_{j(c)}(x)}(a)=c S_x(1-(1-a)^c). This is continuous for the fixed-multiplier pointwise endpoint topology (each output endpoint is a scaled fixed-coordinate input evaluation), though joint endpoint continuity fails: hold R(r,h) fixed with positive r and 0<h<1, approach 0<c<1 by c_n increasing to c, and evaluate at a=h^(1/c); output widths are zero until the limit, where they are rc.

For the sharp-axis width supremum of F_z, W=min(p,1/2). Proof: if p<1/2, every grade a>p up to 1/2 has a^c>=a>p and (1-a)^c>=1-a>p, so both axis-image endpoints collapse to cq. For c=1 and a<p, positive width follows from E_z(a)>q=S_z(a); hence W=p. Conversely if W<1/2, choose W<a<1/2. The axis-image endpoint equality at a for every c>0 implies E_z(a^c)=sup_{h>(1-a)^c} E_z(h), so E_z is constant on [a^c,(1-a)^c]. These intervals' interiors cover (a,1): (a,1/2] is covered by c=1 and each t in (1/2,1) lies strictly between a^c and (1-a)^c for c=log(t)/log(1/2) in (0,1). Local constancy on the connected interval (a,1), and left continuity at 1, imply p<=a. Let a decrease to W, yielding p<=W. This also proves W=1/2 when p>=1/2.

If p>=1/2, the general formula gives d(F_z)=1/2. Otherwise W=p and m(c)=cq, continuous on [0,1], and H=0 by join preservation. For a>p, h>1-a, positive c, a corner product of z and R(c,h) with output height strictly above 1-a must use z-corner height u>1-a>=1/2>p, hence width r<=q. Its output width is at most qc and its height at most h^(1/q) when q>0. The corner (q,1) of z realizes both bounds exactly with (c,h). Thus if q>0, S_{F_z(R(c,h))}(a)=qc when h^(1/q)>1-a, and is zero otherwise. If q=0 there cannot be such a positive corner, and no lower failure since m=0. Closure does not create any positive point at strict height above the threshold not approximable by points at strict height above it.

For q>0, the lower failure range is 1-a<h<=(1-a)^q. Its contribution a+h-1 is maximized at h=(1-a)^q and a=1/2. Indeed the derivative of a+(1-a)^q-1 is 1-q(1-a)^(q-1)>=1-q*2^(1-q)>0 when 0<q<1, using log q<=q-1 and log 2<1; q=1 has empty failure range. Hence for p<1/2 the exact result is
    d(F_z)=p                                  if q=0,
    d(F_z)=max(p, 2^(-q)-1/2)                 if q>0.
Bottom has p=q=0 and is a constant translation, as required. In particular a sharp z=j(s), 0<s<=1, has defect 2^(-s)-1/2; j(0) has defect zero. **Only bottom and top have D-continuous translations** for this non-pair-induced residuated t-norm. For s=1/2 the defect is exactly 1/sqrt(2)-1/2. This separates residuation and fixed-sharp endpoint continuity from D-continuity.

## 6. Review status and Lean

Supplemental Director mathematical ACCEPT of frozen A66: the lower-grade perturbation and saturation/divisibility step are valid, the upper bound uses the strict grade cut, and the source's intended and literal alternate formula are distinguished. The theorem here independently recovers the continuous-lifting conclusion from the envelope criteria (for a sharp-axis plateau above w(z), the continuous endpoint lifting has middle section T(c,E_z(1/2)); for the lower rectangles with h>1-a, and upper steps with k<a, both requisite endpoints coincide with that section). This is NOT a second persistent nonauthor vote, nor a promotion. A32 already gave the first independent mathematical ACCEPT. The primary source problem is identifiable on indexed p.31, but official PDF-byte retrieval was unavailable in this run. Bounded priority search found no identified exact two-envelope or coupled-operation antecedent; this is not exhaustive novelty clearance.

[HuttonGeneralDirector.lean](../sims/HuttonGeneralDirector.lean), blob 786128b7daabae0b4c4c1d9c624cac31ac03ec2d, locally kernel-checked with Lean 4.36.0-rc2, Std only. Eighteen printed axiom reports contain only propext, Classical.choice, Quot.sound; no sorryAx, native_decide or custom axioms. The rational-order formalization proves the lower and upper step comparisons, exact collapsed endpoint tests, strict supremum uniqueness/monotonicity, both obstruction cuts, the two-envelope sandwich for arbitrary profiles with exact supremum premises, separation-modulus transfer, strict-cut defect upper bound, and the coupled log-corner associative/commutative/unital/monotone/contractive laws plus sharp-height shrink. One harmless unused-variable warning. The real connectedness, compactness, continuity, exponential/logarithmic and supremum bridges and arbitrary-region construction are analytic, not end-to-end Lean. The local archive required extraction of the inner tar.zst after reconstructing the split zip.

Independent review should reconstruct the analytic bridges, confirm exact P7.2 scope, and seek an earlier instance of the coupled semigroup or two-envelope formula. P7.1 is still a complete candidate pending a second qualifying independent vote/source gate. P7.2's broad non-endpoint-local classification remains open beyond the D-translation characterization; no verified-original increment.
