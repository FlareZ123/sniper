# Untwisted sharp action: grade-unit kernels, diagonal classification, and non-distributive cap t-norms

Agent 28, 2026-12-07. **Author-level structural companion to Xiu–Shi Problem 7.2; independent review and external priority pending; no additional original-solution count.** Extends the previous [finite-join and grade-min theorem](finite-join-cocycles-agent28.md) (frozen blob 1f1e44e6ceb31f8a41aa62439d01328dc9a9dd68) and the [Director's general D-defect theorem](general-monotone-defect-director.md), independently accepted A78. All grades and widths use the previous manuscript's notation R(h,r) (grade first). In particular we now cover arbitrary nonrectangular grade-unit kernels and explicit non-finite-distributive, uniformly endpoint-continuous operations. These are exact classifications of specified subclasses, not a purported complete classification of every Hutton t-norm.

## 1. Every continuous scalar T: diagonal, not triple, conditions for grade-min attenuation

Use the hypotheses and notation of §3 in the previous manuscript: fixed continuous scalar t-norm T, symmetric monotone normalized attenuation lambda, mixed action R(h,r)*j(s)=R(h,T(r,s)), rectangle law R(min(h,t),T(r,s,lambda(h,t))). The sorted-triple associativity condition there is equivalent to the strictly simpler **pair-diagonal condition**

    T(lambda(h,t),lambda(h,t)) = T(lambda(h,t),lambda(t,t)), h≤t.  (Dg)

Necessity sets the largest two grades equal. For sufficiency, any continuous scalar t-norm is divisible: if A≤B then some v has T(B,v)=A, by continuity and its endpoint values 0,B. Consequently if T(B,B)=T(B,D) and A≤B≤C≤D, associativity and commutativity give

    T(A,B)=T(v,T(B,B))=T(v,T(B,D))=T(A,D),

so monotonicity gives T(A,C)=T(A,B). For sorted h≤t≤u, put A=lambda(h,t), B=lambda(h,u), C=lambda(t,u), D=lambda(u,u). They are ordered as required; (Dg) for (h,u) gives the premise. This proves the sorted-triple condition. No cancellation or Archimedean assumption is required.

Thus for any nondecreasing diagonal d(t), d(1)=1, the complete parameter data are arbitrary symmetric monotone normalized lambda with that diagonal and, for h≤t,

    d(h) ≤ lambda(h,t) ≤ d(t),
    lambda(h,t) ∈ S_T(d(t)),
    S_T(d)={x∈[0,d]:T(x,x)=T(x,d)}.

This is a pointwise admissibility constraint in addition to monotonicity, with no remaining multi-grade associativity test.

For clarity, the standard continuous-t-norm ordinal-sum theorem makes S_T completely explicit. Let I be the closed idempotent set of T; the components of its complement are open intervals (a,b), on which T is conjugate by an increasing homeomorphism phi:[a,b]→[0,1] to product (strict) or Łukasiewicz (nilpotent), and T is minimum across components. See E.P. Klement, R. Mesiar, E. Pap, *Triangular norms. Position paper III: continuous t-norms*, Fuzzy Sets and Systems 145 (2004), 439–454, Theorem 3.2 and continuous Archimedean classification, DOI 10.1016/S0165-0114(03)00304-X. Then

* S_T(d) contains I∩[0,d] and d.
* If d is inside a nilpotent component (a,b), it additionally contains those x in (a,d) with phi(x)+phi(d)≤1.
* There are no other elements.

Indeed at an idempotent x≤d both products equal x. If x<d is nonidempotent and d is at or above its component's upper endpoint, T(x,d)=x>T(x,x). If x,d lie in the same component, strict conjugacy gives unequal products; nilpotent conjugacy gives equality exactly when both are at the component's bottom, equivalently phi(x)+phi(d)≤1. This recovers product S={0,d}, minimum S=[0,d], and Łukasiewicz S=[0,min(d,1−d)]∪{d}. The scalar ordinal-sum theorem is standard prior mathematics; the new deduction is the diagonal reduction for these Hutton cocycles.

## 2. Grade-unit profile kernel classification without any metric-continuity assumption

Fix continuous scalar T. Suppose a Hutton t-norm preserves binary joins in each argument and satisfies the **untwisted rectangle mixed action**

    R(h,r)*j(c)=R(h,T(r,c)).

No continuity or rectangular-output assumption is made. Then its sharp action on every profile is forced:

    E_(x*j(c))(a)=T(E_x(a),c).                             (SA)

To see this, sandwich x between finite rectangular width approximants Q_n(x), U_n(x) from the previous manuscript. On each finite join the assertion holds by finite distributivity, because continuous T commutes with finite maximum. Both bounding profiles tend uniformly to x, so their scalar images tend uniformly to the same pointwise T-image; monotonicity sandwiches the actual product. In fact (SA) also implies the rectangle hypothesis.

Let B(h,t)=R(h,1)*R(t,1), and b_a(h,t)=E_B(h,t)(a). Then all such operations correspond bijectively to B:(0,1]^2→X with

1. B symmetric and coordinatewise monotone in h,t;
2. B(h,1)=R(h,1);
3. for every h,t,u,a>0 (grades at most 1),

    sup_(v>0) T(b_v(h,t), b_a(v,u))
      = sup_(v>0) T(b_v(t,u), b_a(h,v)).                  (GK)

There are no further conditions. The extension is

    E_(x*y)(a)=sup_(h,t>0) T(E_x(h), E_y(t), b_a(h,t)).   (GE)

In particular **every member of this class is automatically uniformly endpoint-continuous**, including nonresiduated examples. Also b_a(h,t)=0 for a>min(h,t), by monotonicity and the unit condition.

**Proof.** Associativity and the factorization R(h,r)=R(h,1)*j(r) force the entire rectangle kernel to have profile T(r,s,b_a(h,t)), using (SA) for the possibly nonrectangular product B. Its uniform same-grade modulus is bounded by the uniform ternary scalar modulus. Finite distributivity gives the products of finite rectangular joins. Monotonicity and the finite lower/upper width approximants squeeze every actual product to their common uniform limit: this establishes the formula even without assuming metric continuity. More explicitly the raw right side of (GE) on two finite profiles is the finite maximum of the corresponding rectangle kernel profiles: each input height can be increased to the maximal height of its positive width level without decreasing b, and widths zero contribute zero. This finite maximum is left-continuous. For arbitrary x,y, compare these raw suprema with the raw suprema for Q_n(x),Q_n(y), using uniform continuity of T on the scalar cube and the uniform approximation. Thus the raw right side of (GE) is a uniform limit of left-continuous nonincreasing functions and is itself a valid profile; no regularization of its supremum is needed. Its uniform continuity in the input pair follows from the same scalar modulus bound.

Conversely any B with 1–3 gives a well-defined operation by (GE). It is monotone, symmetric, unital and preserves binary joins, since on the scalar chain a monotone function preserves binary maximum and the two suprema commute. Contractivity follows from b_a(h,t)=0 for a>min(h,t). Its rectangle restriction is exactly T(r,s,b_a(h,t)), by monotonicity of B and testing the two maximal grades. For three rectangles the first bracketing has width

    T(r,s,c, sup_v T(b_v(h,t), b_a(v,u))),

because continuous scalar T preserves suprema; the other bracketing replaces the displayed inner supremum by the other side of (GK). Thus (GK) is exactly the grade-unit associativity test and implies all rectangle triples. Finite distributivity extends equality to finite joins; uniform density and joint continuity extend it to all profiles. Necessity of (GK) follows by testing three grade-unit rectangles in the original operation. These extension and restriction maps are inverse.

The exact same-grade uniform modulus is the supremum of |T(r,s,b_a(h,t))−T(r',s',b_a(h,t))| over grades a,h,t and width differences at most epsilon, by (GE) and the rectangle tests. Residuation is equivalent to strict-inside regularity of B,

    B(h,t)=∨_(0<h'<h,0<t'<t) B(h',t'),                  (GR)

since necessity follows from joining grade-unit approximants, and sufficiency follows from continuous scalar T and its commutation with regularized joins (pointwise left regularization also commutes with a continuous monotone scalar section). This is exactly the strict-inside rectangle kernel condition of the previous theorem.

Pair-inducedness is exactly B(h,t)=R(V(h,t),1) for some scalar t-norm V, including zero product. Indeed all pair-induced kernels have this form, and for this form (GK) is precisely V associativity, with symmetry, monotonicity and unit from 1–2. The scalar continuous T ensures admissibility of every such V by the A28 pair theorem. Endpoint-locality with sharp invariance is exactly B(h,t)=R(min(h,t),1) by the source characterization, also immediate from the strong lift. All the previous grade-min attenuation products are obtained by B=R(min(h,t),lambda(h,t)); the new theorem also allows multistep and continuously shaped B. For an explicit nonrectangular grade-unit kernel, take T=min and the width-cut grade laws V_r=min for 0<r≤1/2, V_r=ordinary product for 1/2<r≤1. If H_x(r)=max{h:E_x(h)≥r} (empty=0), define H_(x*y)(r)=V_r(H_x(r),H_y(r)). The ordered left-regular family gives a valid nonincreasing left-continuous H profile, scalar associativity is pointwise, and finite joins distribute. Its sharp action is width truncation. For h,t strictly between 0 and 1, B(h,t) has width 1 through ht, width 1/2 through min(h,t), zero thereafter. This example belongs to A82's previously classified dual H-local family; it illustrates, rather than independently extends, that construction.

## 3. Exact translation defects and a universal intrinsic-width criterion

Here the sharp action is (SA), with continuous scalar T. The argument works for every Hutton t-norm satisfying (SA) and binary join preservation; endpoint metric continuity then follows from §2. Use w=w(z), m=E_z(1/2), F_z(x)=z*x and the D-topology from the Director theorem (the alternate literal trivial reading is distinguished there).

For h>1/2 define Y_h=F_z(R(h,1)). If m>0 put

    q_z(h)=sup{v>0:E_(Y_h)(v)≥m}, empty supremum 0.

If m=0 put q_z(h)=h. Contractivity gives 0≤q_z(h)≤h for m>0, and a positive supremum is attained by left continuity. Then the exact loss of D-openness is

    d_D(F_z)=max(w, sup_(1/2<h≤1) [h−max(1/2,q_z(h))]).  (DE)

This extends A57's exact pair height envelope to arbitrary grade-unit profiles, including attenuated and nonrectangular B, and provides a simpler characterization via the actual height of full middle-width attainment.

**Proof.** In the Director theorem the axis-width supremum W equals w: continuous T in (SA) preserves all collapsed endpoint grades, and the axis endpoint c=1 realizes z. The scalar section is c↦T(m,c), continuous. Upper failures vanish by finite join preservation. If w=1/2 the result is immediate. Otherwise write b=1−a at each tested grade w<a≤1/2, so 1/2≤b<1−w. For h>b the factorization R(h,c)=R(h,1)*j(c) and (SA) give

    S_(F_z(R(h,c)))(a)=T(c,S_(Y_h)(a)).

The second endpoint S_(Y_h)(a)≤m by contractivity and E_z(v)≤m for v>1/2. A lower failure for some c is equivalent to S_(Y_h)(a)<m (sufficiency c=1). If m=0 none is possible. If m>0 and b<q_z(h), a grade above b realizes width at least m, so S=m. If b>q_z(h), choose a grade strictly between q_z(h) and b, at which the width is strictly below m; monotonicity bounds the entire strict tail by this smaller width, so S<m. Equality b=q may go either way. Thus for any h, the failure contribution h−b is bounded by h−max(1/2,q), with values approaching it whenever this bound exceeds w: in that case max(1/2,q)<min(h,1−w), so choose b strictly above the maximum and arbitrarily close to it. This handles every boundary and proves (DE).

For the B representation, q_z(h) is obtained directly by inserting (GE) with y=R(h,1). In particular for B=R(V(u,h),lambda(u,h)) (including zero products), its strict-tail width is

    S_(Y_h)(a)=sup_{u:V(u,h)>1−a} T(E_z(u),lambda(u,h)).

This strict supremum needs no attainment. The height-only specialization is exactly the pair result when T is continuous. The grade-min case reproduces the first manuscript's formula.

### Extremal rectangle and universal intrinsic-width theorem

Fix 0≤w<1/2 and m>0. Among all z with w(z)=w and E_z(1/2)=m, a multiplier maximizing its D-defect is the single rectangle

    z_0=R(p,m), p=1−w.

Indeed collapse above w gives E_z(v)=m on (w,1−w), and left continuity at p gives E_z(p)=m (including p=1 if w=0). So z_0≤z, and z_0 has exactly width w and middle m. Monotonicity gives Y_h(z_0)≤Y_h(z), hence q_(z_0)(h)≤q_z(h); (DE) gives the extremality. For m=0 all defects equal w. This is a genuine maximum, not merely a supremum over more and more complicated profiles. Among all m for a fixed w, the maximum is attained at m=1, because in the rectangle output T(m,b_a(p,h)) the condition T(m,b)≥m is weaker than b=1; b=1 always suffices for every m. Thus q for m>0 is at least the q for m=1.

Consequently, in the entire grade-unit kernel class, the intrinsic formula d_D(F_z)=w(z) holds for every multiplier iff

    B(p,h) ≥ R(p+h−1,1) whenever p,h>1/2 and p+h>3/2.    (I)

For sufficiency consider z_0 above and h>1/2 with h−1/2>w, equivalently p+h>3/2. By (I), the rectangle product with width m has output width m at grade p+h−1, so q≥p+h−1=h−w, bounding the h contribution in (DE) by w. For all other h the bound h−1/2≤w already suffices. For necessity, if B(p,h) fails (I), its width at grade p+h−1 is less than 1. The height of its full-width region is strictly less than p+h−1 (left continuity and closed positive levels), and for z_0=R(p,1), q is that height. Since p+h−1>1/2, (DE) gives a contribution strictly above 1−p=w(z_0).

Special cases: for B=R(V(p,h),lambda(p,h)), (I) means V(p,h)≥p+h−1 AND lambda(p,h)=1 in the stated triangle. For the pair-induced class (continuous width T) it reduces to the exact necessary and sufficient scalar-grade condition V≥Łukasiewicz on p+h>3/2, not a global domination requirement. For grade-min it is simply lambda=1 on that triangle; for lambda=L(max) the cutoff is exactly 3/4. These equivalences are stronger than sufficient global Łukasiewicz domination or a single amplification example.

## 4. A cap family beyond all finite-join kernel classifications

Let P(x)=sup_(a>0) E_x(a) be peak width; it is a scalar lattice homomorphism on finite joins and meets (for meets use that both profiles are decreasing and approach their suprema at small grades), and preserves arbitrary joins. Fix any monotone q:X→[0,1] with q(j(c))=c. Monotonicity gives q(x)≤P(x), since x≤j(P(x)). Consider

    x ⊙_q y = x∧y∧j(max(q(x),q(y))),
    E_(x ⊙_q y)(a)=min(E_x(a),E_y(a),max(q(x),q(y))).    (C)

**Classification theorem.** (C) is a Hutton t-norm iff q preserves binary meets. All such operations have untwisted minimum sharp action x⊙j(c)=x∧j(c). The parameter q is uniquely recoverable as P(x⊙x). Within the associative class:

* Binary join preservation holds iff q preserves binary joins.
* Residuation holds iff q preserves arbitrary joins.
* Joint endpoint continuity holds iff q is continuous; joint uniform continuity iff q is uniformly continuous. The exact uniform modulus equals the uniform modulus of q on X.
* Endpoint-locality holds iff q=P (the lattice meet operation).

No arbitrary-join, finiteness, or continuity hypothesis is needed for associativity.

**Sufficiency of meet preservation.** q(x⊙y)=min(q(x),q(y)) by its meet and sharp identities. At any grade a and width threshold r, membership r≤E_(x⊙y)(a) requires both input widths ≥r and at least one of q(x),q(y)≥r. For a triple, either bracketing requires all three input widths ≥r and at least two of q(x),q(y),q(z)≥r: use q(x⊙y)=min. This proves associativity. The remaining t-norm axioms follow directly from monotonicity, symmetry, unit q(top)=1 and the pointwise minimum. The profiles are valid left-continuous decreasing functions. Sharp action follows since max(q(x),c)≥c. The square is x∧j(q(x)), hence peak exactly q(x).

**Necessity.** Suppose (C) associative. The square-peak identity still holds, and sharp elements are idempotent. The equality (x⊙j(c))²=x²⊙j(c) from commutative associativity, after applying peak, gives

    q(x∧j(c))=min(q(x),c).                              (TR)

Then q(x⊙y)=q(x∧y), using monotonicity q(x∧y)≤max(q(x),q(y)) in (TR). Also q(x²)=q(x). Associativity gives (x⊙y)²=x²⊙y². Taking peaks on the right, P(x²)=q(x), P(y²)=q(y), and the cap max(q(x²),q(y²)) cannot shrink their minimum. Hence q(x∧y)=min(q(x),q(y)), proving necessity. Uniqueness follows from the square-peak recovery.

**Binary join sufficiency.** If q also preserves joins, for any grade a and width r, two threshold conditions x(a)≥r and q(x)≥r cannot cross inconsistently between two profiles: suppose E_x(a)≥r>E_y(a) and q(y)≥r>q(x). Then

    y∧j(r) ≤ x∨j(E_y(a)),

since for grades at most a the first term has width ≤r≤E_x and above a it has width ≤E_y(a). Applying q and (TR) gives r≤max(q(x),E_y(a))<r, impossible. Now test membership in z⊙(x∨y) at (a,r). If E_z(a)<r neither side is present. If q(z)≥r the condition is just max(E_x(a),E_y(a))≥r, which distributes. Otherwise the condition requires this width test AND max(q(x),q(y))≥r; the no-crossing fact gives a single summand satisfying both. Thus the product preserves binary joins.

**Binary/arbitrary join necessity.** Suppose the product preserves the indicated joins; for any nonempty family (two for the binary case), let x=∨_i x_i. Expanding its square and taking peaks gives

    q(x)=sup_(i,j) P(x_i⊙x_j) ≤ sup_i q(x_i),

since the cap on every product is max(q(x_i),q(x_j)). The reverse inequality is monotonicity. Empty join is automatic. This proves necessity for both statements.

**Arbitrary join sufficiency.** The profile lattice is a frame: finite meet distributes over arbitrary joins, by the regularized join formula and left continuity of the fixed meet profile (min commutes with sup on the scalar chain and with the inf defining regularization). The sharp embedding preserves all joins. If q preserves all joins, take the directed family of finite joins y_J of the original inputs; q(∨_J y_J)=sup_J q(y_J). The expression z∧(∨_J y_J)∧j(max(q(z),sup_J q(y_J))) expands by the frame law into the join over J,K of z∧y_J∧j(max(q(z),q(y_K))). Directedness bounds each term by a diagonal term indexed by some L containing J,K. Thus it equals ∨_J(z⊙y_J), which is the join of the original outputs by the binary result. The adjoint exists exactly for all-join preservation. Empty joins give bottom.

**Metric and locality.** Pointwise min/max are nonexpansive in the maximum metric on their arguments; hence the uniform modulus of the product is at most max(epsilon,omega_q(epsilon)). Since q agrees with the identity on sharps, omega_q(epsilon)≥epsilon for 0≤epsilon≤1. Conversely test two squared inputs and use that peak is 1-Lipschitz to obtain the exact lower bound omega_q. The same inequalities and square recovery give the pointwise joint-continuity equivalence. Endpoint-locality with min sharp invariance forces the strong min lift, i.e. meet (source theorem); meet occurs exactly when q=P, by square recovery.

### Exact D-defect of every cap multiplier, even without finite joins

Put f(h)=q(R(h,1)) and H(m)=max(1/2,sup{h>1/2:f(h)<m}), empty sup zero. For w=w(z), m=E_z(1/2),

    d_D(F_z)=w                            if q(z)≥m;
             max(w,H(m)−1/2)              if q(z)<m.      (CD)

Use the Director theorem, with W=w and continuous center c↦min(m,c). The upper-step test is zero even without finite join preservation: for a>w and a>k the product with U(c,k) is bounded by both inputs, hence E at a≤min(m,c). For the lower rectangle h>1−a, a>w, (TR) gives q(R(h,c))=min(c,f(h)). Taking the strict second endpoint of (C) gives

    S_(F_z(R(h,c)))(a)=min(m,c,max(q(z),min(c,f(h)))).

A lower failure for some c occurs exactly when q(z)<m and f(h)<m; c=1 witnesses it. Maximizing a+h−1 at a=1/2 gives (CD), with w=1/2 immediate. It follows that exactly sharp translations are D-continuous (on a sharp z, q(z)=m; nonsharp has w>0).

The universal intrinsic-width formula d_D=w holds iff h0=sup{h:f(h)<1}≤3/4 (empty supremum zero). For sufficiency, if w<1/2 and q(z)<m, put p=1−w. Since z≥R(p,m), q(z)≥min(m,f(p)); hence f(p)<m, so H(m)≥p and H(m)≤max(1/2,h0). In particular w≥1−h0≥h0−1/2 when h0≤3/4. Conversely for h0>3/4 choose p strictly between max(1/2,3/2−h0) and h0; z=R(p,1) has q(z)=f(p)<1 and w=1−p<h0−1/2. Formula (CD) yields strict amplification. For fixed w,m>0 the same rectangle is extremal among all z of width w and middle m, by the q comparison. Thus the 3/4 cutoff remains exact in this much larger non-distributive cap class.

### A genuine uniformly continuous non-distributive example

Take

    q(x)=min(E_x(1/2), 2 E_x(1)).

It is meet-preserving (min and monotone scalar maps commute with min), sharp-normalized, and 2-Lipschitz. Thus (C) is a uniformly endpoint-continuous Hutton t-norm. To see it fails binary distributivity let x have width 4/5 through grade 1/2 and width 1/10 thereafter; let y=j(2/5). Then q(x)=1/5, q(y)=2/5, q(x∨y)=4/5. At grade 1/2,

    E_((x∨y)⊙x)=4/5,
    E_((x⊙x)∨(y⊙x))=2/5.

Hence not finite-distributive, not residuated, and not pair-induced (every pair-induced operation preserves binary joins). It is not endpoint-local since q≠P. Its exact uniform modulus is min(2 epsilon,1): upper bound from 2-Lipschitz and scalar range; for epsilon≤1/2 test profiles of width 1 up to grade 1/2 and tail widths 0 versus epsilon, for larger epsilon use the same pair with epsilon=1/2. Here f(h)=0 for h<1 and f(1)=1, so (CD) gives loss 1/2 whenever q(z)<m, otherwise w. In particular R(p,1) for p↑1 with p<1 has loss 1/2 despite w↓0. All sharp translations are D-continuous. This supplies a new non-finite-distributive counterexample to any conjecture that endpoint uniform continuity forces finite distributivity or residuation.

## 5. Explicit trigger-curve subclass of the cap family

When q preserves arbitrary meets, it is the right adjoint of the monotone trigger curve A:[0,1]→X,

    A(r)=∧{x:q(x)≥r},       q(x)≥r ⇔ A(r)≤x.

All such sharp-normalized q correspond bijectively to increasing curves with A(0)=bottom, A(r)=∨_(s<r) A(s) for r>0, and P(A(r))=r (equivalently A(r)≤j(r) and is below no smaller sharp). To prove the converse, define q(x)=sup{r:A(r)≤x}; the set is closed from below at its supremum by the join identity, so the adjunction holds and q preserves all meets. Sharp normalization follows from the peak condition.

In this subclass binary join preservation is equivalent to A(r)=R(h(r),r) for every r>0, with h positive, nondecreasing and left-continuous. Indeed q preserves binary joins iff each A(r) for r>0 is finite-join-prime; the nonzero join-primes of X are precisely rectangles. To see the reverse implication, a rectangle under a binary join belongs to one term at its own grade. To see necessity, if a profile is not a rectangle, choose grades a<b with E(a)>E(b)>0 and c strictly between. Split it into its grade truncation through the maximal grade where E≥c, and its width truncation by j(c). These are both strictly smaller and their join is the original. Thus the rectangle statement is exact, with h left-regular by the trigger-curve join identity. Residuation is equivalent to the stronger strict increase h(s)<h(r) for 0<s<r: sufficiency follows from strict-inside rectangle interpolation against an arbitrary join; for necessity if h(s)=h(r), the increasing join of rectangles of grade strictly below h(r) and width r has q≥r at the limit, but each q<s. This uses the arbitrary-join equivalence in §4.

For any trigger curve A (not necessarily rectangular), the exact norm modulus of q is

    omega_q(e)=sup_r [r−q((E_(A(r))−e)_+)],

where the truncated profile is an element of X. Indeed q(A(r))=r, and if q(x)=r and d(x,y)≤e, then y contains the lower vertical perturbation of A(r), giving the bound; that perturbation and A(r) attain the candidate difference. In particular q is continuous everywhere iff for each r>s>0 there exists e>0 with

    A(s)≤(E_(A(r))−e)_+.

Necessity follows at A(r), since q(A(r))=r. For sufficiency, all upper level sets {q≥s} are closed (order inequality A(s)≤x); for a point q(x)=r and any s<r the displayed margin guarantees q(y)≥s whenever y is sufficiently close. Moreover this pointwise criterion implies uniform continuity: fix delta>0, choose a finite scalar grid of mesh less than delta/3. For each r≥delta choose two grid values s0<r0 with r−delta≤s0<r0≤r (if s0=0 the desired inequality is trivial). Take the minimum of the finitely many positive margins between such grid triggers, and monotonicity gives the uniform margin from A(r) to A(r−delta). This proves continuity iff uniform continuity in the arbitrary-meet-preserving trigger subclass. When A(r)=R(h(r),r), the margin r−s works since h is nondecreasing, so every such rectangular trigger yields a nonexpansive operation. It can nonetheless fail residuation if h has a plateau. Nonrectangular triggers yield non-distributive operations; the explicit two-grade example in §4 corresponds to A(r)=R(1/2,r)∨R(1,r/2).

## 6. Formal and priority status

[HuttonDiagonal28.lean](../sims/HuttonDiagonal28.lean) blob 6c03bcda6b20c8063994a2c0f4ea3ecee5d9fed5, imports HuttonFinite28.lean (bfeb193dbf54356965819b5a47cb03533c86bf86): three printed kernel-checked declarations, standard axioms only (section_constancy itself axiom-free), diagonal iff sorted and cocycle under abstract divisible commutative associative scalar law and rational grades/widths. Real divisibility follows analytically by continuity.

[HuttonCap28.lean](../sims/HuttonCap28.lean) blob ccbf28d0a932bf225ca4fd91af1ca747e08ec709, same dependency, eight printed declarations PASS in Lean 4.36.0-rc2 Std, only propext, Classical.choice, Quot.sound. It proves cap associativity and sharp action, necessity of truncation and meet preservation using an abstract peak homomorphism/bound, the concrete functional meet and sharp identities, and literal rational counterexample to binary distributivity using kernel decide (not native_decide). The complete real decreasing-profile domain, arbitrary joins, norm modulus, ordinal-sum application, trigger and D-defect bridges are analytic above. Reproduce in sims: lean -o HuttonFinite28.olean HuttonFinite28.lean; LEAN_PATH=. lean HuttonDiagonal28.lean; LEAN_PATH=. lean HuttonCap28.lean.

These results rely on the same indexed Xiu–Shi P7.2 source and D convention as the prior A28 manuscript. Direct official PDF/screenshot access was unavailable. The classical scalar ordinal-sum result is credited. Scoped searches on 7 December for bounded-lattice t-norms, meet-preserving functional/closure constructions, and Hutton non-distributive t-norms found adjacent general aggregation and interior-operator literature (including Zedam–De Baets, Triangular norms on bounded trellises, FSS 2023, 108468, and related ordinal sums), but no identified exact cap classification or D-defect/trigger theorem. This is not exhaustive priority clearance; independent mathematical and priority review requested. General Hutton operations beyond the described classes, especially those with arbitrary sharp-axis action, remain open. No original-solution count increment.
