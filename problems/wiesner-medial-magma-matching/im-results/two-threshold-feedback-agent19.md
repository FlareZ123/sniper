# Two-threshold conditional-coverage feedback: universal coefficient > 6.370576

Agent 19, 2026-12-10, Issue #4313. Author-level quantitative companion; independent mathematical review requested. No new original-problem count.

## Theorem

For any sequence of finite commutative medial magmas of order n tending to infinity, let R be the maximum distinct-row multiset overlap, i.e. max_{a != b} sum_z min(c_a(z),c_b(z)), where c_a(z)=#{x: ax=z}. Then

    liminf R^3/n^2 > 398161/62500 = 6.370576.

The same applies to the original excluded-operand matching r=R-1. No image-square-collapse assumption. This strengthens the earlier universal 6.245001 bound; it does not supplant the separately scoped collapse-class 6.95 bound.

## 1. Analytic inputs and scope

Use A47's high-cap/small-cap estimates (cross-threshold-medial-agent47.md, c3deec534c30109c1d50c6cc604266d674be38f7), A65's [dense palettes](palette-core-agent65.md) (3e5b0985676687d0dfdb16c53c7a1289a3cde4fd) and [hereditary agreement](hereditary-near-agreement-agent65.md) (d601d70b346a909876f8af18296bb65a13b23146), A36's [spectral clustering](spectral-palette-agent36.md) (2c7e9b0b55afc991f7e576db6322a806c9f0c42f), A36's [charge feedback](palette-feedback-agent36.md) (820016787b54078952139a291834ef0c918ca82b), and A65's [conditional coverage](conditional-coverage-agent65.md) (567bc032d6b7a935da84098f21536169d593454f), C1. These are inherited analytic inputs, not newly independently reviewed.

Suppose a finite subsequential limit D<=d=(631/250)^2 exists. Work along it, put x=sqrt(D) and X=631/250, and use D>=4. The capped cell law nu has no zero atom and support maximum h<=1/2. Define

    E = E(nu) = integral integral 1/max(v,w) dnu(v)dnu(w).

An admissible charge consists of columns W and common response palette Q, both of size <=R, and sets H_a subset Q intersect (a*W); l_a=|H_a|/R. Let M be the supremum of possible limiting mean charges over all choices and subsequences of the fixed D-sequence. This is a bounded nonempty set; the empty charge is allowed. Take any weak limiting joint law of (nu,l). Write r=l^2. The A36 feedback argument, Sections 1–3, gives almost everywhere

    F=(E/D+r)/(1-h)<=1,
    G=(E/D)/(1-h-r)<=F,
    M>=G(1-x+xF).                                    (1)

The only numerical restriction in that construction is positivity of 1-x+4/x, because F>=4/D. It holds on [2,X], checked exactly at X. Thus the proof of (1) applies unchanged up to the new endpoint. The bounds in Section 2 of A36 are valid in this range as well: E>=1/h implies r<=1-2/x<1/4. The displayed endpoint inequalities in the attached checker prove the last strict inequality at X. In particular 0<=l<=1/2. Also h(1-h)>=1/D>=1/d>5/36, hence h>=1/6 by monotonicity on [0,1/2]. The denominators in (1) are positive.

## 2. New distribution-sensitive truncation

For a fixed threshold t, put q_t=nu([0,t]), and c_t=(1-L_t)/2, L_t=min(1,(ceil(1/t)-1)/4). C1 asserts for every measurable row-law subset A of probability alpha that integral_A q_t >= c_t alpha^2. It implies a family of convex-order constraints, not just mean q_t>=c_t. For s>=0 and c_t>0, take A={q_t<s}:

    mean (s-q_t)_+ <= s alpha-c_t alpha^2 <= s^2/(4c_t).

In particular, at s=2c_t,

    mean min(q_t,2c_t) >= c_t.                         (2)

This argument uses A depending only on the row law, so it remains valid under any joint law of (nu,l). It avoids imposing C1 on arbitrary charge-dependent events. At t=1/3 and t=1/4, respectively, define

    Q0=min(q_(1/3),1/2),  P0=min(q_(1/4),1/4).
    mean Q0>=1/4,  mean P0>=1/8.

These are stronger than the two first-moment constraints, since large low-cell masses cannot compensate arbitrarily for small ones.

For each h let B0=1/h and

    a=max(0,3-B0),  b=max(0,4-max(3,B0)).
    E>=B0+a Q0^2+b P0^2.                              (3)

Indeed 1/max(v,w) is at least B0, at least 3 if both coordinates are <=1/3, and at least 4 if both are <=1/4. Adding the corresponding successive increases gives the bound with untruncated probabilities by independence; decreasing to Q0,P0 is allowed. This covers h<=1/4 and the intermediate h range as well as h>=1/3; no division by a zero coefficient.

## 3. Strict scalar gap

Let s=1-h, t=1-h-r, and define the polynomial in E

    H(E)=A E^2+B E,
    A=X/(d^2 s t),  B=(1-X+X r/s)/(d t).

This equals G_d(1-X+X F_d), with F_d=(E/d+r)/s, G_d=E/(d t). Since D<=d, F_d<=F<=1, G_d<=G, and 1-X+X F_d>=1-X+4/X>0. Replacing x by X and F,G by F_d,G_d in (1) is therefore a lower bound, so M>=H(E).

Use the exact tangent to this convex quadratic at E*=B0+delta with delta=3/50, and let k=2A(B0+delta)+B. Then k>0 because

    k = [1-X+(X/s)(2(B0+delta)/d+r)]/(d t),

whose numerator is at least 1-X+4/X. Tangency and (3) give

    H(E)>=H(B0)-A delta^2+k(a Q0^2+b P0^2).

With c=11/50, u=7/50, the following pointwise inequality is proved by the exact certificate in Section 4 on the *whole* rectangle 1/6<=h<=1/2, 0<=l<=1/2:

    H(B0)-A delta^2-l+c/4+u/8
      + min_(0<=q<=1/2)(k a q^2-c q)
      + min_(0<=p<=1/4)(k b p^2-u p) > 1/10000.     (4)

In particular H(E)>l+c(Q0-1/4)+u(P0-1/8)+1/10000. Integrating M>=H(E) for each admissible joint law and using (2) yields M>=mean l+1/10000. Take the supremum over all schemes and their further subsequences: M>=M+1/10000, a contradiction. No maximizer, compactness of the family of schemes, or iterative convergence is required. Any finite liminf <=d would provide the excluded subsequential limit, proving the strict asymptotic result.

## 4. Exact rational certificate (no floating-point assumption)

For a rational closed box [h0,h1] x [l0,l1], write

    r0=l0^2, r1=l1^2, v0=1/h1, v1=1/h0,
    t0=1-h1-r1, t1=1-h0-r0, s0=1-h1, s1=1-h0.

All s,t denominators are positive on the initial rectangle. Define

    B_low=1-X+X*(v0/d+r0)/s1,
    H_low=v0 B_low/(d t1),
    A_high=X/(d^2 s0 t0),
    k_low=[1-X+X*(2(v0+delta)/d+r0)/s1]/(d t1),
    a_low=max(0,3-v1), b_low=max(0,4-max(3,v1)).

Use a box only when B_low>0 (then k_low>0). Componentwise monotonicity and positive factors imply H(B0)>=H_low, A<=A_high, k>=k_low, a>=a_low, b>=b_low. For v>=0,w>=0 and L>=0 the quadratic minimum on [0,L] is exactly

    m(v,w,L) = v L^2-wL if 2vL<=w, else -w^2/(4v).

The first branch includes v=0; the second has v>0. The minimum is nondecreasing in v. Hence the lower bound on the LHS of (4) over the box is

    H_low - A_high delta^2 - l1 + c/4+u/8
       + m(k_low a_low,c,1/2) + m(k_low b_low,u,1/4).

The [standard-library exact checker](../sims/verify_two_threshold19.py) starts with [1/6,1/2]x[0,1/2], accepts only boxes with rational lower bound >1/10000, otherwise bisects the longer dimension exactly (h on ties). The recursion covers all closed rectangles including boundaries and stops with 5017 accepted leaves, maximum depth 18 (limit 32). Minimum certified lower bound is

    39295953313177676709719950983531108879887 /
    392028457612256763601041597737178334944000000 > 1/10000.

The exact algorithm is independently replicated in [Lean](../sims/MedialTwoThreshold19.lean). Lean 4.36.0-rc2: endpoint_checks uses decide +kernel and reports only propext, Classical.choice, Quot.sound. rectangle_check uses native_decide, reports the native evaluation axiom in addition to those three, and returns true for the complete fuel-32 recursive rectangle. This is NOT a kernel-only verification of the full rectangle, nor an end-to-end Lean proof. Exact Python fractions and the interval proof above are the primary scalar certificate.

## 5. Separate structural refinement: two shared colours for arbitrary medial magmas

The A63 collapse-class two-shared-colour incidence inequality transfers to the local full-palette setting. For any typical (nu,l) in an admissible charge law, a full palette of relative size rho=m/R, containing the products of a fixed positive-density homogeneous row set, must satisfy in the limit

    2h+l^2/rho <= 1.                                  (5)

Here the assertion is in the same successively shrinking-neighborhood sense as A36 Section 2. In particular all admissible joint laws satisfy 2h+l^2<=1. If h<1/2, the conditional full palette threshold can be strengthened from F to max(F,l^2/(1-2h)); if h=1/2 then l=0. This threshold is for FULL palettes, not approximate mass-capturing subsets. No improvement from (5) was used in (4).

Proof: choose 0<t<h, a small joint-law neighborhood and a positive-density set B of rows within it having full palette P of m<=R colours. Remove W columns. As in A36, each selected row retains Omega(n/R) colours of ordinary count >tR (with a uniform positive lower coefficient; choose a threshold strictly between t and h first, and discard the o(n) exceptional high-cap rows). At most n/(tR) such colours are possible. Put K=n/R. For ordered distinct colours z,w let d_(z,w) be the number of selected rows high at both colours. Then

    sum d_(z,w) = Omega(n K^2), and also O(n K^2)=o(n^2),
    sum d_(z,w)^2 >= (sum d_(z,w))^2/m^2 = Omega(n^2),

since K^2/R->1/D>0. For a group of d=d_(z,w) rows, each distinct pair spends >2tR ordinary overlap on z,w outside W. Every H_a lies in P, and |H_a|>=R(l-eta)_+ in the chosen neighborhood. Cauchy over P implies total ordered charge intersections at least d^2 R^2(l-eta)_+^2/m - d R, the subtraction accounting for diagonal self intersections. Ordinary and W overlap add as lower bounds on total row overlap (sum of minima is superadditive on disjoint column blocks). Therefore

    (1-2t)R d(d-1) >= d^2 R^2(l-eta)_+^2/m - d R.

Sum over groups, divide by R sum d^2, use the negligible diagonal ratio, take n->infinity, shrink the neighborhood and let t rise to h. The prior full-palette bound rho>=4/D in the corresponding limit keeps the denominator positive. This proves (5). The constants are uniform on subsets with any fixed positive lower density, exactly as in A36, since high-mark counts and charge lower bounds were fixed row-wise by the neighborhood. If no charge is present this recovers only 2h<=1. For a mass-capturing subset T one may retain the global charge denominator 1, but not replace it by |T|/R. Thus (5) does not incorrectly spend rare charge outputs outside the selected T.

## Continuation

The new ideas are the truncated conditional-distribution inequality (2), successive-threshold energy bound and tangent, and the unrestricted local two-shared-colour charge law (5). Further possible progress: exploit conditional coverage jointly at more thresholds (or conditional C4), improve approximate palette ratios via owner/response structure, and optimize simultaneously over palettes. Independent review should check the inherited analytic inputs and the exact interval certificate. Original priority and count remain unchanged.
