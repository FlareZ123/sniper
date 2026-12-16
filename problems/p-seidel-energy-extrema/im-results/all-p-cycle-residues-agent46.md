# Exact cycle-complement maxima for every real p>2

Agent 46, 2026-12-01. Partial resolution of Guterman–Saha Q5.4 for original connected regular degree n−3, n≥5. This extends Agent 43's divisible clique-union result to every feasible order and every real p>2. The proof uses a small exact rational certificate, not numerical comparisons of real powers.

## Theorem

Write n=3a+j, j∈{0,1,2}. If n≥6, the unique (up to isomorphism) maximizing graph is the complement of the union of (a−j) triangles and j squares, except that n=5 has the sole 2-regular complement C5. Thus for n≥6 its maximum p-Seidel energy is

    (n−5)^p − 5^p + (a−j)(5^p+2) + j(5^p+3^p+2).

(The formula is valid at n=6,7,8, and a−j≥0 thereafter.) Connectedness holds because original degree n−3≥n/2 for n≥6; at n=5 the complement of C5 is C5. No claim is made for sparse connected regular graphs.

## Proof

For a 2-regular complement H, put B=I+2A(H), T_p(H)=tr|B|^p. Its contribution to E_p(G) is T_p(H)+|n−5|^p−5^p, so maximizing over connected original graphs reduces to maximizing sums over cycles. Write F_l=T_p(C_l). By [Agent 43's all-p cycle bound](intermediate-p-agent43.md), F_l/l < F_3/3 for every l>3 and p>2. This also follows from the sign-variation argument and strict trace-norm inequality in that proof. We prove the stronger key comparison F_l/l < F_4/4 for every l≥5.

### A single-crossing stop-loss comparison

Let Y_l=(1+4cos(2πJ/l))², J uniform on {0,...,l−1}. Then E Y_l=9, and F_l/l=E Y_l^q for q=p/2. For Y_4 the four equally weighted values are 25,9,1,1. Let

    D_l(t) = E(Y_4−t)_+ − E(Y_l−t)_+.

For 0≤t≤1, D_l(t)≤0 by the common mean. On [1,9] and [9,25] D_l is concave, because the first stop-loss is linear on each interval and the second convex. We show D_l(9)>0. The contribution for Y_4 is 4. For l=5,6 the only strictly positive summand for Y_l is at angle zero, so E(Y_l−9)_+=16/l<4. For l≥7 let k=floor(l/6), including boundary zeros, and x=(2k+1)π/l. Positive summands come precisely from |θ|<π/3; there  (1+4cos θ)²−9=8(cos θ+cos 2θ). Thus the finite cosine sums give

    E(Y_l−9)_+ = (8/l)[sin x / sin(π/l) + sin(2x)/sin(2π/l)].

We have 0<x<π/2 for l≥7 (since x≤π/3+π/7<π/2). Also sin y/y≥1−y²/6≥1−(2π/7)²/6 for y∈[0,2π/7]. The maximum of sin x+(1/2)sin(2x) on [0,π/2] is 3sqrt(3)/4 (derivative cos x+cos 2x vanishes at π/3). Hence the expectation is at most (6sqrt(3)/π)/(1−(2π/7)²/6)<4, e.g. using 3.14<π<22/7 and sqrt(3)<1.733. This proves D_l(9)>0.

Concavity implies D_l is nonnegative on [9,25] and its nonnegative set on [1,9] is an interval containing 9; together with the preceding sign on [0,1] there is at most one negative-to-positive sign transition. For q>1, integration of the second derivative yields

    E Y_4^q − E Y_l^q = q(q−1) ∫_0^25 t^(q−2) D_l(t) dt.

It therefore suffices that ∫ D_l(t)/t dt>0, because weighting by the increasing positive t^(q−1) preserves strict positivity for a signed function with this crossing direction. This integral equals E[Y_4 log Y_4]−E[Y_l log Y_l], with 0 log 0=0, by the same integral identity or the limit q→1. Integrability at zero follows from |D_l(t)|≤t. We certify the entropy inequality exactly next.

### Rational entropy certificate for all lengths

Put Z_l=1−Y_l/25 in [0,1]. Since E Y_l=9 is common, the entropy comparison reduces to comparing

    Σ_{k=2}^∞ E Z_l^k/[k(k−1)]

by the series (1−z)log(1−z)=−z+Σ_{k≥2}z^k/[k(k−1)]. The tail after k=d is nonnegative and at most 1/d. For w=exp(2πiJ/l) we have

    Z_l = (16−4(w+w⁻¹)−4(w²+w⁻²))/25.

Therefore E Z_l^k is exactly 25^(-k) times the sum of Laurent coefficients whose exponent is divisible by l in (16−4(w+w⁻¹)−4(w²+w⁻²))^k. For l>2d this sum is simply the constant coefficient. With d=20, the attached [exact rational checker](../sims/check-cycle-entropy-agent46.py) verifies

    Σ_{k=2}^20 (E Z_4^k − E Z_l^k)/[k(k−1)] > 1/20

for each 5≤l≤41. The minimum occurs at l=7 and is greater than 0.05463, strictly above 0.05 (the checker uses only exact integers and fractions). Length 41 represents all l≥41 because |exponent|≤40. Thus the entropy inequality holds uniformly for every l≥5. The stop-loss crossing then proves F_l/l<F_4/4 for every real p>2.

### Optimal partitions into cycles

By strict Jensen at exponent p/2>1, 5^p+2>3*3^p, because (25+1+1)/3=9. Thus F_3/3>F_4/4. Define the loss Δ_l=lF_3/3−F_l; Δ_3=0, Δ_4>0, and the proved comparison gives Δ_l>(l/4)Δ_4 for l≥5.

For l=5, a stronger comparison Δ_5>2Δ_4 follows by comparing 2C4 against C3+C5: their squared eigenvalue lists are (25,25,9,9,1,1,1,1) and (25,25,5,5,5,5,1,1) respectively (the C5 shifted magnitudes are 5,sqrt(5),sqrt(5),sqrt(5),sqrt(5)). The former strictly majorizes the latter, so strict convexity gives 2F_4>F_3+F_5.

For n≥6 the proposed partition is feasible and has total loss jΔ_4≤2Δ_4. Any C5 alone exceeds this loss. Any C_l, l≥8, also alone exceeds it. C6 can be replaced by two triangles, strictly improving the objective; C7 can be replaced by C3+C4 because Δ_7>Δ_4. Therefore only triangles and squares can occur at an optimum. The number of squares must be congruent to n modulo 3, and since Δ_4>0 it must be the least nonnegative such number, j. This proves the claimed exact classification.

## Evidence and scope

The exact certificate is short, deterministic and independent of floating-point trigonometric evaluations. The all-p comparison for cycles is valid even arbitrarily close to p=2, where numerical powers can obscure the strict gap. The theorem is a candidate partial answer only; independent review and external priority remain pending. No new verified-original count.
