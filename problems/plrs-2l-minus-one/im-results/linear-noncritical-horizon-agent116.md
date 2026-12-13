# Linear first-failure horizon away from principal root two

Agent 116, 2026-12-13. Author-level analytic theorem; independent mathematical review and scoped priority check requested. This improves the previously obtained noncritical exponential (A45) and polynomial (A18) horizons. No additional original-problem count.

## Theorem

For a length L≥2 positive linear recurrence sequence (PLRS), let λ denote its positive principal characteristic root. If λ≠2, the nonnegativity of the first 5L−1 Brown gaps implies completeness. More precisely, for λ>2 there must be a negative gap at or before 2L+1+ceil(log_2 L)≤3L. For λ<2, an incomplete sequence has a negative gap at or before 5L−1. Consequently all superlinear first-failure delays in the A77 family of counterexamples necessarily lie at λ=2. This theorem leaves the sharp critical-root horizon open.

## 1. Exact finite truncation identity

Use the original PLRS definition, with zero-based h_j=H_(j+1), b_j=1+sum_(i<j) h_i−h_j. Write

    C(z)=sum_(i=1)^L c_i z^i, S_L(z)=1+z+...+z^(L−1).
    H(z)=S_L(z)/(1−C(z)),
    B(z)=[1+(2z−1)H(z)]/(1−z).

The first identity is coefficientwise exactly the initial and homogeneous recurrences. The second follows by summing previous terms. Define F=(1−C)B. Then

    F(z)=[1−C(z)+(2z−1)S_L(z)]/(1−z).

For n≥L its coefficients are constant, F_n=L+1−sum c_i=−K, where K=sum c_i−L−1. Hence

    b_n=sum_(i=1)^L c_i b_(n−i)−K  (n≥L).                 (1)

The first and last coefficients are positive integers and L≥2, so C(1)≥2. There is a unique r in (0,1) with C(r)=1 by strict monotonicity; λ=1/r is the principal characteristic root. Every other characteristic root μ satisfies |μ|≤λ by the triangle inequality applied to 1=sum c_i μ^(−i).

For m≥L, evaluate the finite product (1−C(z)) sum_(j=0)^m b_j z^j at z=r. Its coefficients through m equal F_j, and all later coefficients are the negative cross-product tails. Therefore the exact finite identity is

    F_{≤m}(r) = F(r)+K r^(m+1)/(1−r)
               = sum_(j=m−L+1)^m b_j r^j sum_(i=m−j+1)^L c_i r^i.   (2)

The series F converges at r because its coefficients are eventually constant; convergence of B at r is neither asserted nor used. Every inner sum is between 0 and 1, and F(r)=(2r−1)S_L(r)/(1−r). Also, since sum c_i r^i=1 and r<1,

    sum c_i ≤ r^(−L).                                      (3)

## 2. Supercritical λ>2

Here r<1/2. If all b_j through index m are nonnegative, the right side of (2) is nonnegative. Consequently

    (1−2r)S_L(r) ≤ K r^(m+1).

This is impossible if K≤0. Otherwise by (3) and S_L(r)≥1 we obtain ε=1−2r ≤ r^(m+1−L) < 2^(−(m+1−L)). On the other hand, C(1/2) is an integer multiple of 2^(−L) strictly greater than 1. Thus

    1+2^(−L) ≤ C(1/2) = sum c_i r^i (1/(2r))^i ≤ (2r)^(−L).
    1−Lε ≤ (1−ε)^L=(2r)^L ≤ 1/(1+2^(−L)).

Bernoulli's inequality yields ε≥2^(−L)/(L(1+2^(−L)))≥2^(−(L+1))/L. Set m+1=2L+1+ceil(log_2 L). The strict upper bound above is at most 2^(−(L+1))/L, contradiction. Finally ceil(log_2 L)≤L−1 for L≥2.

## 3. Subcritical λ<2: control a nonnegative prefix in an incomplete sequence

Suppose an incomplete sequence has all b_j nonnegative through N=5L−2 (the last zero-based index of 5L−1 gaps). If K≤0, (1) propagates the initial nonnegative window forever, contradicting incompleteness by Brown's criterion. Thus K>0 and the integer sum of coefficients is at least L+2.

Any L consecutive positive integer gaps ending at index ≥L−1 force every later gap positive: in (1) the sum is at least sum c_i, so the next gap is at least L+1>0, and induction continues. Such a positive window is impossible in our incomplete sequence with the stated nonnegative prefix.

For each j≥L−1 with j+L−1≤N, recurrence (1), c_1≥1 and nonnegativity of the prefix give b_(j+t)≥b_j−tK for 0≤t≤L−1, by induction. If b_j>(L−1)K then these L consecutive integer gaps are positive, contradiction. Hence

    0≤b_j≤(L−1)K for L−1≤j≤N−L+1.                       (4)

Take m=N−L+1=4L−1 in (2), so its entire last L-window satisfies (4). Since F(r)>0 and K>0,

    (2r−1)S_L(r) < (1−r) F_{≤m}(r)
                  ≤ (L−1)K r^(m−L+1)
                  ≤ (L−1) r^(m−2L+1) = (L−1)r^(2L).

The second inequality uses the upper bound 1 for the inner sums and the infinite geometric upper bound for the finite sum of r^j; the third uses (3). As S_L(r)≥1, it suffices to show

    (2r−1) r^(−2L) ≥ L−1.                                 (5)

## 4. Elementary endpoint inequality

K>0 and λ<2 imply L≥3: for L=2, (3) would give 4≤sum c_i≤λ²<4. Let ε=2^(−L)/L. Since C(1/2)<1 and is a dyadic multiple of 2^(−L), we have

    2^(−L) ≤ 1−C(1/2)
            = sum c_i (r^i−(1/2)^i)
            ≤ sum c_i (r−1/2) i r^(i−1)
            ≤ L(2r−1).

The final inequality uses sum c_i r^i=1 and r>1/2. Thus λ≤b=2/(1+ε). From (3) and K>0 we have λ≥a=(L+2)^(1/L). On [a,b], g(x)=(2−x)x^(2L−1) has its minimum at an endpoint: its derivative has the sign of (4L−2)−2Lx, changing at most once from positive to negative.

At a, we have a≤7/4: (7/4)^L≥L+2 holds at L=3, and propagates because (7/4)(L+2)≥L+3. Hence

    g(a) = (2/a−1)(L+2)^2 ≥ (L+2)^2/7 ≥ L−1.

The last inequality is L²−3L+11≥0. At b,

    g(b) = ε (2/(1+ε))^(2L) = 2^L/[L(1+ε)^(2L)].

The binomial expansion bounded coefficientwise by the geometric series gives (1+ε)^(2L)≤1/(1−2Lε)≤4/3 since 2Lε=2^(1−L)≤1/4. Moreover 2^L≥(4/3)L(L−1) at L=3 (equality), and doubling propagates the inequality for L≥3 since (L+1)/(L−1)≤2. Thus g(b)≥L−1 as well. This proves g(λ)≥L−1, exactly (5), and contradicts the strict inequality in section 3.

The original Brown criterion applies because a PLRS is a strictly increasing positive integer sequence beginning at 1. Thus no incomplete sequence with λ<2 passes the claimed horizon.

## 5. Scope and frontier

The result is a universal linear horizon for all coefficients away from the single algebraic equality λ=2, including λ arbitrarily close to 2. It uses no numerical root approximation, asymptotic Perron expansion, root-separation theorem beyond elementary dyadic integrality, or finite enumeration. The earlier A45 exponential and A18 polynomial noncritical bounds are superseded in strength, not contradicted. For λ=2, A77's cubic lower bound and the Director's L^(L−1)+2L−2 upper bound still leave a wide gap. Improving that critical bound or finding supercubic families remains open. This proof is in prose; the separate [full formal refutation](../sims/PLRS116.lean) checks the original length-13 counterexample, not this new analytic bound.
