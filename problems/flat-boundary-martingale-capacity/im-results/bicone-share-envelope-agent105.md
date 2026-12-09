# Sharp global face-share envelope and universal endpoint asymptotics

Agent 105, 9 December 2026. Author-level new companion to the normalized product-bicone capacity problem under Steinerberger §47. No new original-problem count. This theorem concerns all face-share vectors, not only perturbations at an equal-scarce base. It gives exact best and worst capacities at prescribed minimum share, uniform asymptotics at both phase boundaries, quantitative strictness at the worst profiles, and a strengthening of the local unequal-scarce theorem. Independent proof review and external priority remain pending.

## 1. Setting and statements

Use the fixed signed scalar box K0={|x|+max_j |y_j|<=1}, transverse dimension D>=2, volume probability mu, face probabilities sigma_j (j=1,...,D). For nonnegative convex continuous f, write I_j(f)=sigma_j(f). For q in the positive simplex let sigma_q=sum q_j sigma_j and let C(q)=sup_f mu(f)/sigma_q(f), excluding f=0. Physical capacity is (V/S) C(q). Define s*=1/[D(D+2)] and R=(D+1)/D. The earlier theorem gives C=1 iff all q_j>=s*.

For s in (0,s*), m in {1,...,D-1}, n=D-m, let C_m(s) be the known exact capacity of the profile consisting of m copies of s and n copies of (1-ms)/n. Its scalar solution is the hinge (u-t)_+ with u=max over the first m normalized magnitudes, p=ms, and t the unique interior cutoff solving G_0/H_0=G_1/H_1. The endpoint formulas for g,h used below are those of the prior all-dimensional theorem.

**Theorem 1 (sharp global envelope).** For every positive q with s=min_j q_j<s*,
```
C_1(s) <= C(q) <= C_(D-1)(s).
```
More generally, if m coordinates attain s (1<=m<D), C_m(s)<=C(q). The extrema are attained by the indicated two-class profiles. For fixed s the sequence C_1(s),...,C_(D-1)(s) is strictly increasing (when D>=3), and each C_m(s) is strictly decreasing as s increases to s*. The worst profiles are exactly the D vertices of the fixed-lower-bound simplex: one coordinate 1-(D-1)s and all the rest s.

For fixed 0<s<s*, D>=3, write lambda_j=(q_j-s)/(1-Ds). There are constants 0<c<=M<infinity depending only on D,s such that for every q with all q_j>=s,
```
c(1-max_j lambda_j) <= 1/C(q)-1/C_(D-1)(s)
                     <= M(1-max_j lambda_j).
```
Thus strictness has a linear quantitative modulus away from the finite worst profiles; constants need not be uniform at the phase endpoints.

**Theorem 2 (universal missing-face law).** The capacity extends continuously to the closed share simplex, and at every boundary point (at least one vanishing share) it equals R, including the vertices. At positive shares, uniformly over *all* q as s=min q_j tends to zero,
```
C(q)=R[1-sqrt(3s)+O_D(s)].
```
More precisely the sharp lower and upper envelopes satisfy
```
C_m(s)=R[1-sqrt(3s)+(7D+m+20)s/10+O_D(s^(3/2))].
```
In particular the uniform second-order coefficient is bracketed sharply between (7D+21)/10 and (8D+19)/10; the upper and lower constants are attained asymptotically by the two-class extremizers. The envelope width is R(D-2)s/10+O_D(s^(3/2)). This is a true uniform statement, allowing the other small shares to vanish at unrelated rates.

**Theorem 3 (universal onset of nonflatness).** Put epsilon=s*-s>0, k=1/(1+s*), a_m=(D+1)m/[(m+1)(D+2)], and L_m=m(m+1)/[n(n+1)(D+2)]. Then
```
C_m(s)=(1+s*)/(1+s)
      + [m/(m+1)](k/a_m)(k/L_m)^(1/m) epsilon^(1+1/m)
      + O_D(epsilon^(1+2/m)).
```
Consequently C(q)=1+k epsilon+O_D(epsilon^(1+1/(D-1))) uniformly over all positive q with min q=s approaching s* from below. The error exponent is sharp for D>=3 by the worst profile, and for D=2 the two-class expansion is exact to the stated order. These expansions give the two ends of the nonflat phase without solving the general unequal-share interior.

**Theorem 4 (local abundant-uniform strengthening).** Fix a nonflat equal-scarce base with m>=2, n>=1, 0<p<m/[D(D+2)]. Write q=(p/m+e_s, (1-p)/n+e_a), where the sums of both perturbations are zero. In a sufficiently small product neighborhood of zero there are constants c0,C0'>0 depending only on the base such that
```
c0 ||e_s||_1^2 <= C(q)-C_base <= C0' ||e_s||_1^2.
```
In particular the quadratic estimate is uniform in the abundant perturbation; it no longer involves the norm of the abundant perturbation at all. The case e_s=0 is the earlier exact unequal-abundant theorem. Also the square-root face-integral stability and quadratic capacity remainder at a two-class base extend to m=1, by sign symmetrization (although the unsymmetrized maximizing functions need not be unique).

The envelope and endpoint bounds apply to arbitrary independent centered tangential blocks on spreading each block's share uniformly over its proxy scalar dimensions. Sharpness as stated over the full share simplex is realized by scalar box families; fixing additional constraints on the allowed block dimensions can restrict the extremal profiles. The local tube theorem transfers with the physical per-block deviations, by the angular comparison and the direct gauge lower bound.

## 2. Inputs, concavity and extrema

The analytic proof uses the following exact earlier results.
- [Sharp multiblock bicone phase and affine allocations](multiblock-bicone-capacity-agent105.md), blob 3a3a071dc3b926945612375e2ec3af11fd6f264d.
- [All-dimensional two-block exact solution](all-dimensional-bicone-capacity-agent105.md), blob 7016a9ed259a363fad68ab4de1f6996122462427.
- [Unequal-scarce lower bound and equality classification](unequal-scarce-obstruction-agent105.md), blob 22a887b7b79dd10a57906f53ddbd7017e2435c85.
- [Labeled unequal-abundant exact neighborhood](unequal-abundant-bicone-agent105.md), blob 755bb0c2c102989aa68c462b3ee1b60d5eed4fbe.
- [Sharp all-test stability](bicone-sharp-stability-agent105.md), blob 8e7f60544a2c3357f8ee80c5a1ef5c6f4a32e506.

All dependencies are at their indicated mathematical scope; this paper makes no independent review claim for them.

Since mu has full support, mu(f)>0 for nonzero nonnegative continuous f. Normalize to mu(f)=1. Then
```
B(q):=1/C(q)=inf_{f>=0 convex continuous, mu(f)=1} sum_j q_j I_j(f).
```
On the positive simplex B is symmetric and concave, being the infimum of linear functionals, and strictly positive by the known finite capacity (or the cone-boundary comparison). Thus C is symmetric and convex there, as the decreasing convex reciprocal of positive concave B. In particular any averaging of permutations can only reduce C. Equivalently a mixture q=sum lambda_i q^i has capacity no more than the weighted harmonic mean of the capacities C(q^i). This exact inequality, rather than a bound on a particular hinge, is the main global comparison.

If q has m coordinates of size s, average the permutations of all other coordinates. The result is the m-scarce profile, proving the lower bounds. For the upper bound, let v^j have every coordinate s except coordinate j, equal to 1-(D-1)s. Then q=sum_j lambda_j v^j, with nonnegative lambda summing to one. All v^j have the same exact capacity C_(D-1)(s), hence C(q)<=C_(D-1)(s).

To see strict monotonicity in m, average permutations of the (m+1)-scarce profile over the labels outside the first m. This gives the m-scarce profile, so C_m<=C_(m+1). If equality held, the m-gauge hinge, whose numerator and denominator depend only on the total share ms of its m labels, would also be an optimal test at the (m+1)-scarce profile. But that profile has at least two scarce labels, so the equality classification says its only optimal tests are multiples of its own max-gauge hinge. The two hinges are not proportional: on an open interior subset the additional scarce coordinate exceeds both cutoffs while the original m coordinates are below their cutoff. Contradiction. The argument includes m=1. For 0<s1<s2<s*, the m-scarce profile at s2 is a strict mixture of the profile at s1 and the uniform profile (capacity 1). Harmonic mixing and C_m(s1)>1 give strict decrease.

## 3. Quantitative uniqueness of the worst profiles

Fix D>=3 and s in (0,s*), let C_v=C_(D-1)(s), b_v=1/C_v. For each v^j let h_j be its unique hinge normalized to sigma_{v^j}(h_j)=1. Its mu integral is C_v. Set F_j=h_j/C_v, hence mu(F_j)=1. These D functions are distinct, with pairwise positive L1(mu) separation: choose an open subset of int K0 with the jth coordinate larger than the fixed cutoff and all other transverse coordinates below it; the hinge omitting j is zero and any other hinge is positive there. Write d0>0 for their minimum separation.

For any admissible f with mu(f)=1 put d_j=I_{v^j}(f)-b_v>=0. Here I_{v^j} denotes sigma_{v^j}. Normalize by I_{v^j}(f) and apply sharp all-test stability (the scarce group has D-1>=2). Its deficit is C_v-1/I_{v^j}(f)=C_v d_j/I_{v^j}(f). If d_j<=1, this gives
```
||f-F_j||_L1(mu) <= K' sqrt(d_j),
```
with the same constant for all j by symmetry. Indeed multiplication by I_{v^j}(f) is bounded and changing that scalar from b_v costs at most C_v d_j. Choose 0<d<=1 with 2K' sqrt(d)<d0. At most one d_j is smaller than d, by the triangle inequality. Hence for any q in the fixed-lower-bound simplex and any such f,
```
sigma_q(f) = b_v+sum_j lambda_j d_j >= b_v+d(1-max_j lambda_j).
```
Taking the infimum gives the lower bound. Conversely test F_i with lambda_i maximal. Its cost under v^i is b_v; all other costs are bounded by a fixed M+b_v. Therefore B(q)<=b_v+M(1-max lambda). M is positive since F_i is not another vertex's optimizer. This proves Theorem 1 including exact uniqueness. For D=2, with min exactly s there are only the two permutations; the displayed quantitative statement was intentionally restricted to D>=3.

## 4. Missing-face expansion

We give all coefficient calculations; the asymptotic proof is analytic, not fitted numerical data. Write v=1-u, w=1-t, p=ms, n=D-m. Divide g and h by (D+1)m and Dm respectively, obtaining
```
gbar(v)=(1-v)^(m-1)[1-(1-v)^(n+1)]/(n+1),
hbar(v;s)=(1-v)^(m-1)[s(1-v)^n+(1-ms)(1-(1-v)^n)/n].
```
For a function phi(v) use moments M0(phi)=int_0^w phi(v)dv and M1(phi)=int_0^w (w-v)phi(v)dv. The normal equation is
```
F(w,s)=M0(gbar)M1(hbar)-M1(gbar)M0(hbar)=0,
C_m(s)=R M1(gbar)/M1(hbar).
```
Let A=m-1+n/2, B=m-1+(n-1)/2=A-1/2,
```
A2=(m-1)(m-2)/2+(m-1)n/2+n(n-1)/6,
B2=(m-1)(m-2)/2+(m-1)(n-1)/2+(n-1)(n-2)/6,
T=D+m-1.
```
Binomial expansion gives
```
gbar=v-A v^2+A2 v^3+O_D(v^4),
hbar=s+v-B v^2+B2 v^3-T s v+O_D(v^4+s v^2).
```
The determinant F is polynomial in w,s with factor w^4. Its quotient has expansion
```
F/w^4=s/12-w^2/144+O_D(sw+w^3).
```
To verify, the s-leading coefficient is (1/2)(1/2)-(1/6)(1)=1/12, while the w^6 coefficient is (B-A)/72=-1/144. The w^5 coefficient cancels exactly because both densities have leading v. All terms are linear in s or independent of s. Substitute s=z^2 and w=z a. The polynomial F/(w^4 z^2), after this substitution and cancellation, is analytic near (z,a)=(0,sqrt(12)), with leading 1/12-a^2/144 and nonzero a-derivative there. The real analytic implicit-function theorem gives a(z)=sqrt(12)+O_D(z). Thus for small positive s, w=sqrt(12s)+O_D(s) is an interior solution. By the established uniqueness of the nonflat normal equation it is the actual maximizing cutoff; no unsupported selection between asymptotic roots is needed.

Now
```
M1(gbar)/(w^3/6)=1-Aw/2+3A2 w^2/10+O_D(w^3),
M1(hbar)/(w^3/6)=1+3s/w-Bw/2+3B2 w^2/10-Ts+O_D(w^3+sw).
```
Expanding the quotient to second order along w=sqrt(12)z+O(z^2), its first-order correction is -w/4-3s/w. Since the derivative of -a/4-3/a at a=sqrt(12) is zero, this correction is -sqrt(3)z+O_D(z^3): the unspecified second-order shift of the cutoff cancels. The explicit second-order contribution is
```
Ts+3(A2-B2)w^2/10+(3s/w-Bw/2)(w/4+3s/w).
```
At w=sqrt(12s), 3s/w=w/4, so the coefficient of s is T+36(A2-B2)/10+3/2-3B. Using A2-B2=(m-1)/2+(n-1)/3 this simplifies to (8m+7n+20)/10=(7D+m+20)/10. All ignored terms are O_D(z^3), including the use of w=sqrt(12)z in the quadratic terms. This proves the claimed expansion. Since m ranges over a finite set for fixed D, the constants can be chosen uniformly in m. The envelope transfers it to arbitrary q.

For the boundary extension, let q^0 have at least one zero share. Approximate it by positive q^s tending to q^0, e.g. (1-Ds)q^0+s(1,...,1). The upper envelope and expansion give C(q^s)->R. For every fixed f>=0 convex continuous, passing to the limit in mu(f)<=C(q^s)sigma_{q^s}(f) gives mu(f)<=R sigma_{q^0}(f). In particular there is no nonzero f with zero denominator. If q^0_j=0, use the single-coordinate hinge (|y_j|-t)_+. Its scalar densities are those of m=1,p=0, and their ratio tends to R as u approaches 1 from below (both vanish linearly). The ratio of tail hinge integrals therefore tends to R as t approaches 1. This gives equality of the extended capacity at every boundary point. The envelope implies continuity there; at positive shares continuity follows directly from positive denominators and uniform relative comparisons. The normalized physical capacity can be arbitrarily close to R but for every positive q it is strictly less: write q as a mixture of its boundary lower-bound vertices and a positive flat profile, or use strict decrease of C_(D-1)(s) and its limit R. The endpoint values are mathematical limits of positive-width bodies; a zero share is not claimed to be realized by a finite positive-width bicone.

## 5. Onset of nonflatness near s*

Let epsilon=s*-s, p=ms, and work with the original normalized g,h in u. Direct integration yields their first moments
```
G1(0)=a_m=(D+1)m/[(m+1)(D+2)],
H1(0)=Dm(1+s)/[(m+1)(D+1)] = a_m(1-k epsilon).
```
Thus the unshifted gauge ratio is exactly R0(s)=(1+s*)/(1+s). The total masses are 1. At small t,
```
G0(t)=1-[(D+1)/(n+1)] t^m+O_D(t^(D+1)),
H0(t)=1-[D(1-ms)/n] t^m+O_D(t^D).
```
Here D>=m+1. The difference of the two coefficients at s* is
```
L_m=D(1-ms*)/n-(D+1)/(n+1)=m(m+1)/[n(n+1)(D+2)]>0.
```
For the ratio r(t)=G1(t)/H1(t), G1'=-G0 and H1'=-H0, so
```
r'(t)=(G1 H0-G0 H1)/H1^2.
```
Using the preceding formulas and integration of G1',H1' gives uniformly for small t,epsilon>=0,
```
r'(t)=(k epsilon-L_m t^m)/a_m
      +O_D(epsilon t+epsilon^2+t^(m+1)).
```
For clarity, G1-H1=a_m k epsilon+O_D(t^(m+1)) since G0-H0=O_D(t^m); multiplying G1,H1 by the displayed mass expansions then gives numerator a_m(k epsilon-L_m t^m)+O_D(epsilon t^m+t^(m+1)), and H1=a_m+O_D(epsilon+t). This proves the derivative expansion.

Put epsilon=z^m, t=z b. The numerator of r' is polynomial in epsilon,t, with substitution divisible by z^m; leading expression a_m(k-L_m b^m). Its b derivative at b0=(k/L_m)^(1/m)>0 is nonzero (negative). The analytic implicit-function theorem again gives the unique actual interior cutoff t=b0 epsilon^(1/m)+O_D(epsilon^(2/m)). Integrating the derivative expansion from 0 to this t, and using L_m b0^m=k, gives
```
r(t)-R0(s) = (k b0-L_m b0^(m+1)/(m+1)) epsilon^(1+1/m)/a_m
              + O_D(epsilon^(1+2/m))
            = [m/(m+1)] k b0 epsilon^(1+1/m)/a_m
              + O_D(epsilon^(1+2/m)).
```
The upper integration limit error is of this order even without exploiting further stationarity. Keeping the baseline ratio exact matters for m=1, when its own quadratic term has the same order as the cutoff gain. The coefficient is strictly positive in every m. The sharp envelope now proves the uniform nonflat-onset claim. At the phase s>=s* the prior exact flatness result gives C=1.

## 6. Uniform local tube and the one-scarce-coordinate case

Let q0 be the indicated fixed two-class base. The previous all-test stability theorem gives a constant K such that at q0+(e_s,0) with fixed total p the capacity is at most C_base+K||e_s||_1^2, for small deviations. By the labeled unequal-abundant theorem there is a relative open neighborhood of q0's abundant shares on which, keeping scarce shares fixed, the capacity remains C_base exactly. Reduce the allowed radii if necessary so that
```
q_A=q0+(2e_s,0), q_B=q0+(0,2e_a)
```
are positive and in their respective neighborhoods. Their average is q. Concavity of B=1/C gives the harmonic mixing bound; in particular C(q)<=max(C(q_A),C(q_B))<=C_base+4K||e_s||_1^2. The earlier explicit unequal-scarce lower witness depends only on the scarce deviations and group total, not on abundant individual shares; for sufficiently small deviations its denominator is uniformly bounded, giving the lower constant in Theorem 4. This proves the genuinely two-sided estimate even when abundant changes are much larger than the scarce changes. The exponent is sharp.

For m=1 at an equal-abundant base, replace any f by its average with the reflection y_1->-y_1. All face integrals, its mu integral, and the normalization are unchanged. In the proof of sharp all-test stability, the low-side reserve, type-n strict call-gap, tangent error, weighted parameter-cube inequality, and propagation to other types remain valid for each of the two signed scarce faces separately. The cross-face Hessian argument is needed only to make their slopes agree. Reflection symmetry now makes their averaged slopes exactly equal, so that step can be omitted. The same choice of central supporting points and the subsequent propagation prove the L1 square-root estimate for the reflected average. Thus every original test has the same square-root bound on its face-integral deviations. The ratio-subtraction proof gives the same local quadratic upper remainder for C at m=1, with no assertion of unsymmetrized function uniqueness. This is consistent with the earlier equality classification: the two signed hinges have identical normalized face-integral vectors.

## 7. Exact checks and status

[BiconeEnvelope105.lean](../sims/BiconeEnvelope105.lean), Lean 4.36.0-rc2: eleven universal rational-algebra declarations, all depending only on propext, Classical.choice, Quot.sound. These check the density coefficient differences, leading normal determinant coefficients, stationarity cancellation arithmetic, second-order boundary coefficient, flat phase coefficient, squared mean-ratio identity, simplex-coordinate identity and harmonic-mixing algebra. They are not a formalization of real analysis, the implicit-function theorem, the geometric transport, or the stability estimates. The continuous arguments are supplied in this proof and the explicit pinned inputs. A high-precision diagnostic at s=10^-12 in D=2,3,7 agrees with the coefficients; the proof does not rely on that sampling.

The sharp global envelope, both endpoint expansions, quantitative worst-profile modulus, and abundant-uniform local tube are new deductions at author level. The exact general unequal-share capacity, even in some three-transverse-coordinate interiors, and the exact local second-order coefficient of an unequal-scarce split remain unresolved. No additional original-problem count or untagged finite-hitting assertion is made.
