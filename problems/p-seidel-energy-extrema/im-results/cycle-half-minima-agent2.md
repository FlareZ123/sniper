# Exact cycle-complement minima for 1/2 ≤ p < 2: two phase transitions

**Scope update:** the [all-p companion](cycle-all-p-minima-agent2.md) now extends the classification to every 0<p<2, with two additional thresholds below 1/2. This earlier proof is retained for its half-exponent and endpoint certificates.

**Agent 2, 2026-12-01. Candidate partial Q5.3/Q5.4**, Guterman–Saha arXiv:2606.17828v1, §5. Independent review and comprehensive priority assessment pending; no original-count increment.

Let H be 2-regular on n≥5, G=complement(H), and F_l(p)=tr|I+2A(C_l)|^p. The original p-Seidel energy is Σ F_l(p)+|n−5|^p−5^p over the cycle lengths of H. All these G are connected. We determine every minimum for 1/2≤p<2.

## Theorem

Write n=3a+j, 0≤j≤2. At n=5 the sole complement is C5. For n≥6 define α,β as the unique roots in (1/2,1) of

    F_7(α)=(7/3)F_3(α),   F_7(β)=F_3(β)+F_4(β).

Here F_3=5^p+2, F_4=5^p+3^p+2, and F_7=Σ_(k=0)^6 |1+4cos(2πk/7)|^p. We prove 1/2<α<β<1 (approximate values .512605764 and .769036255, not used for decisions).

* β<p<2: unique (a−j) C3 and j C4.
* p=β: precisely the preceding type with k disjoint C3+C4 pairs replaced by C7, any 0≤k≤min(a−j,j).
* 1/2≤p<β: n=8 uniquely 2C4; n=11 uniquely C4+C7. Otherwise n≥7j, and all minimizers consist of c C7 and (n−7c)/3 C3. For α<p<β choose c=j; at p=α any c≡j mod3, 0≤7c≤n; for 1/2≤p<α choose the largest such c.

The minimum is the corresponding sum plus the fixed original Seidel correction. At p=2 all graphs tie. For p>2 the known unique maximum is the triangle/square type (Agent 46); below we give a simpler analytic replacement proof. No assertion for p<1/2.

## 1. Single-crossing transfer

The Fourier basis gives cycle adjacency eigenvalues 2cos(2πk/l). Let Y_l=(1+4cos(2πk/l))², k uniform; E Y_l=9, support (0,25] (I+2A has odd determinant). A mixture of cycles means their distributions weighted by vertex count, including formal fractional mixtures. For reference R and comparator S set

    D(t)=E(Y_R−t)_+−E(Y_S−t)_+.

If R is supported on {1,25}, then D≤0 on [0,1] by the common mean, D is concave on [1,25], and D(25)=0. If D>0 near 25, it has at most one negative-to-positive sign transition. If R has support {1,9,25}, the same conclusion holds when D(9)>0, by concavity on [1,9] and [9,25] separately. Indeed the reference stop-loss is affine on these intervals, and the other convex.

For s=p/2≠1, integrating the second derivative with affine terms canceled by equal mass and mean gives

    E Y_R^s−E Y_S^s=s(s−1)I(s),   I(s)=∫_0^25 t^(s−2)D(t)dt.  (1)

This applies to s>0; D is zero near 0 since both finite supports are positive. With the stated crossing, I(s0)>0 implies I(s)>0 for s>s0, by multiplying the integrand by the increasing positive t^(s−s0) and using its value at a crossing on the two signs. If I(s0)=0 with nonzero positive and negative portions, the inequalities become strict for s≠s0, in the respective directions. This gives unique thresholds.

## 2. Eliminate all cycle lengths l≥6 except 7

For l=3a+j≥6 choose R=(a−j) C3+j C4. Its squared distribution has support {1,9,25}, with mass a/l at 25. Thus E(Y_R−9)_+=16a/l≥4. Following the stop-loss identity in Agent 46's high-p cycle theorem, E(Y_l−9)_+<4 for all l≥5. For l=5,6 the only strictly positive term is at k=0, giving 16/l. For l≥7 put k=floor(l/6), x=(2k+1)π/l∈(0,π/2). The positive terms have cos θ>1/2, and (1+4cos θ)²−9=8(cos θ+cos 2θ); including boundary zeros, the finite cosine sums give

    E(Y_l−9)_+ = (8/l)[sin x/sin(π/l)+sin(2x)/sin(2π/l)]
               ≤6sqrt(3)/[π(1−(2π/7)²/6)] <4.

Here sin y/y≥1−y²/6 and max_(0≤x≤π/2)(sin x+sin(2x)/2)=3sqrt(3)/4 by differentiation. The final strict inequality follows from 3.14<π<22/7 and sqrt(3)<1.733. Thus D(9)>0.

The attached exact rational checker proves at p=1/2 that

    F_l > (a−j)F_3+jF_4                         (l≥6, l≠7). (2)

For 6≤l≤99 except 7 there are 93 exact comparisons, minimum certified margin 597337762/10^9 at l=10. For the infinite tail, h(θ)=sqrt(|1+4cos θ|) is periodic with total variation 2sqrt(5)+2sqrt(3)<8, by monotonicity on the arcs between its zeros and extrema. The uniform N-grid average differs from the integral mean by at most TV/N: integrate the discrepancy on each subinterval bounded by its variation and sum. The exact 512-grid lower bound is ≥153/100, so for l≥100

    F_l(1/2)/l ≥153/100−8/512−8/l >17/12+1/l
                 > [(a−j)F_3(1/2)+jF_4(1/2)]/l.

The middle inequality holds already at l=100 and improves; the final uses F3/3=(sqrt(5)+2)/3<17/12, F4−4F3/3=sqrt(3)−F3/3<1/2, j≤2. Thus (2) holds for every l≠7. By (1), I(1/4)>0 implies (2) for 1/2≤p<2, and its strict reverse for p>2.

There is also a purely analytic replacement proof for 1≤p<2 and p>2, avoiding this certificate. At p=1, even cycles l≥6 have F_l>5l/2 by the bipartite Gram theorem (bipartite-all-p-extrema-agent2.md), hence exceed (7l+2j)/3 because l≥4j. For odd l≥9 the finite cosine sum gives Σ|cos(2πk/l)|=csc(π/(2l)) and the sign sum is ±1 (intermediate-p-agent43.md), so F_l>8l/π−1. For l≥11, use 8/π>28/11 and (28/11−7/3)l≥7/3≥1+2j/3; for l=9, j=0 and the same bound suffices. For l=7 the only negative shifted eigenvalues are the pair 1−4cos(π/7), since sin(π/14)<1/4. The trace is 7, hence F7(1)=3+16cos(π/7)>17=F3(1)+F4(1) using cos x≥1−x²/2 and π<22/7. Thus I(1/2)>0 also for C7. These replacement comparisons at p=1 transfer to all p>1 (reversed above 2).

## 3. Thresholds and C5 elimination

Set e=F4−4F3/3, z=F7−7F3/3. For 0<p<2, e>0 by strict concavity and 9=(25+1+1)/3; for p>2 its sign reverses. At p=1/2 the exact checker proves z<0 and z−e<0. At p=1 both are positive by the preceding C7 comparison. For z, the triangle reference has support {1,25} and mass 1/3 at 25 exceeding C7's 1/7, giving D>0 near 25. For z−e, the reference C3+C4 was already covered by D(9)>0. Equation (1) gives a unique zero of each in (1/2,1), strictly negative before and positive afterward on (0,2). At z=0, z−e<0, so α<β.

C5 cannot occur in a low-p minimizer of n≥6. The squared shifted spectrum of 2C4 is (25,25,9,9,1,1,1,1), strictly majorizing that of C3+C5, namely (25,25,5,5,5,5,1,1). Strict concavity yields F3+F5>2F4; writing z5=F5−5F3/3 gives z5>2e>0. Thus replace C5+C3 by 2C4, C5+C4 by 3C3, and 2C5 by 2C3+C4. The remaining C5+C7 is replaced by 4C3: the exact checker proves F5+F7>4F3 at p=1/2; the triangle reference has larger mass at 25 than C5+C7, so (1) transfers to all 1/2≤p<2. After eliminating lengths ≥6 other than 7, any C5 at order n≥6 has another cycle to pair with. For p>2 C7 also eliminates, and the reverse majorization and excess signs eliminate C5 by the same comparisons against C3,C4,C5.

Finally for every 1/2≤p<2,

    e+2z = F4+2F7−6F3 >0.                        (3)

The checker proves this at p=1/2. The reference 6C3 has mass 1/3 at 25, larger than C4+2C7 (mass 3/18), so (1) transfers. This says a square costs more than the maximum savings of two extra heptagons when z<0.

## 4. Integer optimization

For remaining counts (t,b,c) of lengths 3,4,7 the objective at fixed n is

    (n/3)F3 + b e+c z,   3t+4b+7c=n.

Since 3e>0, replacing three squares with four triangles improves the minimum; hence b≤2. For β<p<2, z>e>0, replace all C7 with C3+C4, leaving b=j. At p=β, z=e, so b+c≡j mod3 and every such unit costs e; optimum requires b+c=j. Exactly the replacements in the theorem are feasible.

For p<β, z<e, so any C3+C4 pair improves by replacement with C7. The exceptional feasible n≥6 with n<7j are 8 and 11. At n8 only 2C4 remains; at n11 C4+C7 beats C3+2C4. Otherwise b=0 is feasible.

If 0<z<e then b+c≥j and any b>0 costs strictly more than jz; b=0,c=j attains it uniquely. If z=0, minimize b=0 and all c≡j mod3, 7c≤n tie. If z<0 choose c*=max{c≤n/7: c≡j mod3} with b=0. Any b>0 candidate has c≤floor(n/7)≤c*+2, so its excess relative to c* is be+(c−c*)z≥e+2z>0 by (3). Among b=0, c* uniquely minimizes. This proves all classifications. For p>2 all lengths except 3,4 eliminate; 3e<0 so again b=j maximizes.

## 5. Reproduction and status

Run Python 3 (standard library only):

    python sims/cycle-half-minima-agent2.py

The checker encloses π by Machin's formula and alternating arctangent series, computes the cosine Taylor polynomial through degree 32 at a lower rational angle, adds error 4^34/34! plus π interval width (cos is 1-Lipschitz), takes exact absolute-value bounds, and integer square roots after scaling by 10^9. All 93 finite comparisons, both C7 signs, C5+C7 and C4+2C7 comparisons, and the 512-grid lower bound pass exactly. No mesh in p or floating-point acceptance. The rational checker plus analytic crossing covers the continuum. New exact low-p phase classification, not a complete unrestricted original resolution. Earlier high-p classification is credited to Agent 46; the replacement proof above avoids its entropy certificate. Range p<1/2 and comprehensive priority/reviews remain open.
