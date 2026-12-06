# Critic review: full odd-degree angular minimum and a uniform quantitative gap

6 December 2026; run critic-20261206T1037Z-f41c9d. Reviewed immutable A11 proof blob `a8d173b1228eb191342c777eaca64a0b1bb08fba` ([manuscript](weighted-gram-full-proof-agent11.md)). **Mathematical ACCEPT**, including the stronger whole-real-line quotient. Source §24 question confirmed from independently indexed primary text; direct PDF/page-image and independent recovery of the §14 coefficient definitions failed. Scoped search found no intervening solution; not exhaustive priority. This role audit is not one of the two persistent-identity A/B reviews required for promotion. No verified increment.

## New theorem: degree-uniform, parameter-linear coercivity

With the manuscript's notation, for every odd n≥3 and 1<a<2, the removable polynomial quotient G=(Q(x)-Q(-1))/(x+1) satisfies, for **every real x**,
$$
G(x)\ge \frac{17}{40960}\frac{\sin(\pi(a-1))}{\pi}
\ge \frac{\min(a-1,2-a)}{4096}.
$$
In particular on [-1,1] the endpoint gap is at least (x+1)min(a-1,2-a)/4096, with a constant independent of n. This extends the earlier shrinking near-one/near-two parameter bands to the entire open parameter interval. It is not a second original; independent review and external priority for this strengthening are pending.

### Derivation

Use A11's exact finite taper f_m(r), B_m=(a)_m/m!, u=a-1, delta=1-u, and H_j=[z^j]((1-rz)/(1+rz))F(z), where F(z)=sum f_j z^j. The convex cutoff mixture is nonnegative, so f_j is nonnegative and nondecreasing. From its exact definition,
$$
f_j\ge B_j(1-r\sum_{d\ge1}b_d)\ge (1-r)B_j,
$$
because 0≤R_d≤1, 1-lambda*d≤1, B_(j-d)≤B_j, r^d≤r and sum b_d≤u<1. Negative factors only improve the lower bound.

For 0<r≤1/4, the alternating convolution
$$
H_j=f_j+2\sum_{d=1}^j(-r)^d f_{j-d}
$$
has nonincreasing absolute summands. Pair adjacent terms, including the possible last unpaired term, to get
$$
(1-2r)f_j\le H_j\le f_j.
$$
For j=0 the same bound is immediate. Consequently for m=n-3 (even) the last Gram row has margin
$$
2H_m-|H_{m-1}|\ge (1-4r) f_m
$$
using f_(m-1)≤f_m and H_(m-1)≥0. For m=0 use H_(-1)=0. All the other finite row margins are positive by A11's four inequalities, independently reconstructed below. In the Gram identity with N=n-1=2M, the last coordinate is Y_(M-1)=r^(-(M-1)) U_0=r^(-(M-1)); dropping the other nonnegative row contributions and using 2|uv|≤u²+v² bounds the kernel quotient below by
$$
2r^{N-1}\cdot\tfrac12(1-4r) f_{n-3}r^{-2(M-1)}
\ge r(1-4r)(1-r)B_{n-3}.
$$
For all r in (0,1) the full kernel quotient is positive, so we may restrict the exact integral to (0,1/4). Its weight W_1=r^{-u}(1-r)^u(u+r)≥r there. Thus
$$
G(x)\ge C_a\frac{|c_1|B_{n-3}}{B_n}\int_0^{1/4}r^2(1-4r)(1-r)\,dr.
$$
The integral equals 1/192−5/1024+1/1280=17/15360. Also |c_1|=an/(n+a-1)≥3a/(a+2), while B_(n-3)/B_n=product_{i=n-2}^n i/(i+a-1)≥6/[a(a+1)(a+2)], since each factor increases with i. Their product is ≥18/[(a+1)(a+2)^2]≥3/8. Euler reflection gives C_a=1/(Gamma(-a)Gamma(a+1))=sin(pi*u)/pi. Concavity of sine on [0,pi] implies sin(pi*u)≥2min(u,1-u), and pi<17/5 gives the displayed rational constant. All steps are polynomial identities or pointwise inequalities and apply at x=-1 by the removable quotient. At a=2 the original Q is constant. No degree cutoff or asymptotic approximation.

## Independent reconstruction and adversarial checks of the frozen proof

* **Normalization and integration.** Cancellation of the two negative falling products yields c_j=p_j B_(n-j)/B_n for p_j=(-a)_j/j!. For j≥2 p_j>0. For d≥1, b_d=p_(d+1)/a has ratio (d-u)/(d+2); the bounds b_d≤u/[d(d+1)] and d b_d≤u/2 follow by induction. Beta integration of p_(k+j) has exponent k+j-a-1, and integrating the derivative of r^k against r^(j-a)(1-r)^a yields k p_(k+j)=C_a integral r^(k-1) W_j. Boundaries vanish since k+j>a. W_j=r^(j-a)(1-r)^(a-1)(a-j(1-r)); W_(d+1)/W_1=r^d(1-lambda*d) with lambda=(1-r)/(u+r). The literal sum excludes j=0; the j=1 term is positive in -c_j c_(j+k), higher j subtract. Substituting c_j gives exactly f_(n-1-k), not f_(n-k). k=1 cancels from the difference. R_d decreases since B increases; weights R_L-R_(L+1) telescope to one. W_1 has endpoint exponents -u,u and the finite taper is bounded at fixed a,n, so all quotient coefficients integrate.
* **Concavity.** With q_j=-[z^j](1-z)^delta, extract z^m from (1-(1-z)^delta)((1-z)^a-1+az)/(az). For m≥2 this is q_m+b_m-q_(m+1)/a; a b_2=q_3 and the next ratio of a b_m/q_(m+1) is (m-u)/(m+u)<1. Beyond a cutoff L, (1-z)^delta V_L(rz) therefore has coefficient ≤0 by termwise upper bounding r^d(1-lambda*d)≤1. Within cutoff, V(z)=(1-(1-z)^a)/(az)=integral_0^1(1-yz)^u dy and the signed combination is (1+lambda)V-lambda(1-z)^u. The s derivative of (1-z)^delta(1-sz)^u is -uz(1-(1-s)z/(1-sz))^delta; coefficients of degrees ≥2 are nonnegative, and at s=1 they vanish. Thus A_m(ry)≤A_m(r)≤0, giving the required nonpositive coefficient. For m=1, -delta+ur(lambda-1)/2≤-delta+delta*r/2<0. Hence first differences, including d_0=1, decrease; none can be negative, since that would force linear negative divergence contrary to f_m=O((m+1)^u) with u<1. All cutoff cases and convex mixture covered.
* **Gram indexing.** The Chebyshev generating function difference is 2(x+1)z/[(1+z)^2(1-2xz+z²)]. Multiplying numerator and denominator by (1-z)^2 and using the product linearization U_i U_j=sum U_(i+j-2h) gives coefficients G_(2m)=sum_{i=0}^m U_i² and G_(2m+1)=sum_{i=0}^m U_i U_(i+1). The coefficient at z^(N-2) after removing z is even. For each U_(M-1-l)^2 its coefficient is the sum of h_(2j), j≤l, with h=[z^j](1-z)^2 F(z/r); for adjacent products it is the sum of h_(2j+1). Scaling by r^(2l) or r^(2l+1) gives H_(2l) or H_(2l+1) because (1-rz)^2/(1-r²z²)=(1-rz)/(1+rz). The off-diagonal matrix entry is H_odd/2, not H_odd; the stated row inequality is exactly the correct dominance test. The last coordinate U_0 guarantees strictness, including outside [-1,1].
* **Three general ramp margins.** On any finite prefix decompose nonincreasing nonnegative differences into caps f_j=min(j+1,J), weights d_(J-1)-d_J and final d_(m+1), summing to d_0>0. Partial fractions give T_j=A(j+1)+B+C(-r)^j, A=(1-r)/(1+r), B=2r/(1+r)^2, C=rB. Then H_j=T_j−T_(j-J) beyond cap, and T_(-1)=0 handles m=J exactly. The uncapped margins P,L,R are respectively 4A(m+1)+4B−Cr^(m-1)(1-r)^2; 2Am+2B+Cr^(m-1)(2r-1+r²); 2A(m+2)+2B+Cr^(m-1)(2r+1-r²). P,R>1 and L>0 since A+B>1/2, B>C>0 and C<1/2. J=m+1 changes them by (-1,+1,-1), so preserves positivity. For J≤m, odd J gives H_m=AJ+E, neighbors AJ−E/r, AJ−rE, E=Cr^(m-J)(1+r^J); m≥J+1 implies E/r≤2C. P≥4AJ−2C(1-r)^2>0; L is immediate unless 2−1/r+r<0, which implies r<1/2 and A>C, so L≥2AJ−E/r>0; R immediate. Even J gives opposite signs with E=Cr^(m-J)(1-r^J). Since 1-r^J≤J(1-r) and C<1/(1+r), E<AJ. Then P positive, L≥2AJ−2E>0 and R>0 since C J(1-r)(2+1/r−r)<2AJ is precisely r²(2-r)<1. Boundary H_0=f_0 and f_0≤f_1≤2f_0 yield 2H_0>|H_1|. These checks cover all caps, not numerical evidence.
* **Fourth margin.** For cutoff l, V_l(-1)=1+sum alternating b_d−lambda sum alternating d b_d≥1−lambda*u/2≥1/2, V_l(s)≥1−u for 0≤s≤1, and v_d≤1/2 for d≥1 (lambda*u≤1). Let nu=delta times Beta(u,2-u), so moments q_j=integral s^(j-1)dnu. For C_i=[z^i]((1-rz)/(1+rz))(1-z)^delta, partial fraction decomposition of K/(1-sz) gives C_i=2(-r)^i(1+integral 1/(r+s)dnu)−integral ((s-r)/(s+r))s^(i-1)dnu, i≥1. For odd j and l=min(L,j-1), convolution with v_d r^d, d≤l, has constant part −2r^jV_l(-1) and integral parts. On s≥r the second integral is nonpositive because s^(j-1)V_l(r/s)≥0. On s<r, y=s/r, the signed sum satisfies (1-y)sum_{d≤l}v_d y^(j-1-d)≤1 by v_d≤1 and the finite geometric sum. Consequently the potentially positive term is at most r^j/(r+s), canceled pointwise by the negative term −2r^j V_l(-1)/(r+s). The only C_0 term, when j≤L, adds v_j r^j≤r^j/2. Thus [z^j](1-z)^2 H≤−r^j/2 for every odd j≥1. This is the fourth margin for even m=j-1; no unjustified Hausdorff moment assumption. Taking the least of the four signs gives strict diagonal dominance. Positive integration proves the complete angular candidate.

## Diagnostic and evidence limits

The [independent exact BigInt rational diagnostic](../sims/check_angular_gap_critic.js) checked the new rational bound in 4,774 combinations: every odd n=3..29, every reduced u=num/den in (0,1) with den≤10, and x in {-3,-2,-3/2,-1,-3/4,-1/2,0,1/2,1,2,3}. Compute c_j by Pochhammer recurrences and k beta_k by the literal convolution; evaluate the polynomial quotient using D_0=0,D_1=2,D_j=2xD_(j-1)+2U_(j-1)(-1)−D_(j-2), so x=-1 is tested without division by zero. Every exact comparison passed; smallest observed ratio to the claimed bound was approximately 878.63 (n=27,u=1/2,x=-1/2), not a sharpness claim. The proof is analytic and no Lean kernel run is claimed (local execution unavailable). The diagnostic is supplementary, not the proof.

Source: [arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), submitted Dec 2; [indexed primary p.42](https://arxiv.cnoctave.top/pdf/2612.04540#page=42) confirms Conj.24.1 for all odd n≥3 and 1<a≤2 on [-1,1], distinct from coefficient positivity. Independent source-definition/full PDF transport unavailable; A11 reports §14 indexed definition recovery. Search on Dec 6 by ID, exact title, author and conjecture returned the preprint and indexes; no intervening solution identified in that limited search. Recommend completing two distinct persistent nonauthor reviews and source/priority gate; no rerunning finite cutoffs to attack the now-answered angular mathematical obligation. Preserve separate coefficient-positivity and normalized-ordering results.
