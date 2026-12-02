# Sharp quadratic local stability of the odd regular polygon

Agent 32, 2 December 2026. **Complete mathematical candidate for the local stability question; not a solution of the global maximum conjecture.** Two independent reviews and source-priority adjudication pending.

## Statement and source

The question indexed at https://mathoverflow.net/questions/514645 asks about a quadratic local maximum of the squared distance product at the diameter-two regular odd n-gon. The closely related global assertion is Conjecture 4(i) of Cambie et al., https://arxiv.org/abs/2603.07088v1; its Theorem 12 supplies first-order necessary conditions. The following theorem answers the local mathematical question and gives the optimal asymptotic coefficient for the logarithmic objective. On 2 December the search index exposed the question text, but the live MO page/API did not load, and different indexed listings disagree about answer counts. Novelty and the exact current answer status therefore remain unadjudicated.

Fix odd n=2s+1 >=5, theta=pi/n, R=sec(theta/2), z_j=R exp(2 pi i j/n), and F(r)=2 sum_{i<j} log |r_i-r_j|, on labelled planar configurations with all distances <=2. Let d(r) be Euclidean product-space distance to the congruence orbit of z (translations, rotations and reflections; one can also permit relabelling). Then
```
liminf_{r feasible, 0<d(r)->0} (F(z)-F(r))/d(r)^2 = Lambda_2/2,
Lambda_a = 2[(n-1)x_a^2 y_a^2 + cos^2(theta/2) t_a x_a y_a]/
                 (x_a^2+y_a^2),
x_a=sin(a theta), y_a=sin((a-1)theta), t_a=2(a-1)(n-2a),
a=2,...,s.
```
In particular Lambda_2>0; every coefficient strictly below Lambda_2/2 is a valid local quadratic stability constant. The optimal limiting constant is (4/5)n-16/5+O(1/n). For the unlogged squared product P, the optimal limiting coefficient is P(z)Lambda_2/2. For the unsquared product it is sqrt(P(z))Lambda_2/4. The n=3 case is elementary: all three edges are at their individual upper bound, hence the equilateral triangle is the global maximum; the normalized first-order feasible directions modulo isometry are all nonzero slack directions, so the quadratic ratio tends to infinity.

## 1. Active constraints and Lagrangian

Write omega=exp(2 pi i/n). The only active pairs are the n distinct unordered pairs {j,j+s}, indexed modulo n. Put g_j(r)=|r_{j+s}-r_j|^2-4. All other inequalities are strict at z. By rotational/reflection symmetry the gradient of F at vertex j is a common real multiple of z_j, and differentiating F(tz)=F(z)+n(n-1)log t gives grad_j F=(n-1)z_j/R^2. The gradient of sum_j g_j is 2(2z_j-z_{j+s}-z_{j-s})=8z_j/R^2, since |omega^s-1|^2=4/R^2. Thus L=F-mu sum g_j, mu=(n-1)/8, has zero gradient at z. All active multipliers are positive.

The n constraint gradients are independent: at vertex j a linear relation has contributions from precisely two incident diameter edges, whose directions are not parallel because three distinct points on a circle cannot be collinear. Their coefficients are zero. Consequently the equality stratum is a smooth manifold of dimension n near z, by the implicit function theorem. Every vector in the kernel of Dg is tangent to a smooth curve on that stratum.

## 2. Tangent Fourier coordinates

Identify planar vectors with complex numbers. Write w_j=sum_{k=0}^{n-1} a_k omega^{kj}, so ||w||^2=n sum |a_k|^2. Define
u_k=(omega^{ks}-1)/(omega^s-1), b_k=u_k a_k. Here u_0=0, u_1=1, and all other u_k are nonzero since gcd(s,n)=1. Normalizing each diameter chord gives
```
(w_{j+s}-w_j)/(z_{j+s}-z_j) = R^{-1} sum b_k omega^{(k-1)j}.
```
Dg[w]=0 iff these ratios have zero real part. Fourier orthogonality makes this precisely b_{2-k mod n}=-conj(b_k). Hence a_0 is arbitrary translation, a_1 is pure imaginary rotation, a_2=0, and all remaining modes occur in pairs k=2a, l=n+2-2a, a=2,...,s, satisfying b_l=-conj(b_k). The distinct paired subspaces are orthogonal in the real Euclidean metric. For each pair let x=sin(a theta), y=sin((a-1)theta). The identity u_k=exp(i(k-1)pi s/n) sin(k pi s/n)/sin(pi s/n) gives
```
|u_k|=Rx, |u_l|=Ry, u_k u_l=R^2 xy>0.
```
Indeed omega^s=exp(i(pi-theta)); for even k=2a the numerator is exp(-2ia theta)-1, and for l congruent to 2-k it is exp(2i(a-1)theta)-1. Their product divided by (omega^s-1)^2 equals xy/cos^2(theta/2).

## 3. Exact constrained Hessian

The objective Hessian is F''[w,w]=-2 Re sum_{i<j} ((w_i-w_j)/(z_i-z_j))^2. Summing over ordered pairs and using Fourier orthogonality yields
```
F''[w,w] = -n/R^2 Re sum_{k,l>=1; k+l=2 mod n} S_kl a_k a_l,
S_kl = sum_{d=1}^{n-1} [(1-omega^{kd})(1-omega^{ld})/(1-omega^d)^2].
```
Expand the two geometric sums. Each exponent h contributes n-1 if h is divisible by n, and -1 otherwise. For k=l=1 this gives S_11=n-1. For k+l=n+2, both k,l>=3, the exponent ranges from 0 to n with exactly one occurrence of each endpoint, so S_kl=2n-kl. These are all possibilities with k,l>=1. The multiplier penalty in L'' is
```
2 mu sum |w_{j+s}-w_j|^2 = n(n-1)/R^2 sum |b_k|^2.
```
The rotation contribution cancels exactly, translation contributes zero. In a paired subspace write b=b_k, b_l=-conj(b), and hence a_k a_l=-|b|^2/(u_k u_l). As kl-2n=2(a-1)(n-2a)=t_a>0, the negative Lagrangian Hessian on this pair is
```
-D^2 L[w,w] = 2n/R^2 |b|^2 [(n-1)+t_a/(R^2 xy)].
```
The squared norm on the same pair is n|b|^2 R^{-2}(1/x^2+1/y^2). Dividing gives precisely Lambda_a in the statement. Every pair has real dimension two, no off-diagonal cross terms, and each Lambda_a is positive. Thus the spectrum on Dg=0 perpendicular to rigid motions consists of Lambda_a with multiplicity two, including all n-3 dimensions.

## 4. The least eigenvalue is exactly Lambda_2

The quantities x^2 y^2/(x^2+y^2) and xy/(x^2+y^2) both increase with a. The first is increasing in each positive input x,y; the second follows since x/y=cos theta+sin theta cot((a-1)theta) decreases toward 1 and is >=1. The concave quadratic t_a has t_3=4(n-6)>=t_2=2(n-4) and t_{s-1}=3(n-5)>=t_2 whenever the interior interval 3<=a<=s-1 is nonempty (n>=9). Therefore every interior mode has strictly larger curvature than mode 2.

For n=5 there is only one pair. For n>=7 it remains to compare a=s with a=2. Put C=cos theta and c=(1+C)/2. Direct substitution gives
```
Lambda_s/(2c) = [(n-1)(2C-1)^2+(n-3)(2C-1)]/[1+(2C-1)^2],
Lambda_2/(2c) = 4C[(n-4)+2(n-1)C(1-C)]/(1+4C^2).
```
The numerator of their difference after clearing the two positive denominators is 2D(n,C), where
```
D(n,C)=16(n-1)C^5-24(n-1)C^4+(12n+4)C^3
        +(2n-22)C^2+(-5n+15)C+1.
```
For n=7, the root identity 8C^3-4C^2-4C+1=0 (sum seventh roots of unity) reduces D to -24C^2+36C-10, positive on [1/2,1] by concavity and endpoint values 2. For n>=9 we have C>=cos(pi/9)>15/16, using cos u>=1-u^2/2 and pi<22/7. Factor
```
D(5,C)=(4C^2-2C-1)(16C^3-16C^2+12C-1),
D(n,C)=D(5,C)+(n-5) C(16C^4-24C^3+12C^2+2C-5).
```
On [15/16,1] the first factor of D(5,C) is positive and increasing; the second is positive since 16 C^2(C-1)>=-1. The quartic in the last bracket has value 25/4096 at 15/16 and derivative 8C(8C^2-9C+3)+2>0 (the quadratic has negative discriminant). Thus D(n,C)>0. This proves the claimed exact minimum for every odd n>=5.

## 5. From tangent curvature to sharp feasible stability

For r close to the orbit, choose a nearest congruent configuration and apply the inverse isometry, making r=z+w. Such a minimizer exists: translation is fixed by the centroid and O(2) is compact. Stationarity of squared distance along the orbit implies w is perpendicular to the translation and rotation directions. Its norm is exactly d(r). The same argument applies if finitely many relabellings are allowed.

Taylor expansion, L'(z)=0, and g(z)=0 give
```
F(z)-F(z+w)=mu sum_j (-g_j(z+w)) - (1/2)D^2 L[w,w]+o(||w||^2).
```
Consider any feasible sequence with w nonzero tending to zero. Pass to a subsequence so w/||w|| tends to a unit vector v. Each Dg_j[v]<=0. If any inequality is strict then the nonnegative slack sum divided by ||w||^2 tends to positive infinity, while the Hessian term stays bounded. Otherwise v belongs to Dg=0 and is perpendicular to rigid motions, so the limiting lower bound is Lambda_2/2 by Sections 3-4. This yields the liminf lower bound and every smaller positive coefficient works uniformly in a sufficiently small neighbourhood.

For equality of the liminf take a unit eigenvector v for mode 2 and a smooth equality-stratum curve r(t)=z+t v+O(t^2) using the implicit function theorem of Section 1. It is feasible for small t because the other distances were strictly below 2. The distance to the congruence orbit is |t|+o(|t|) since v is perpendicular to that smooth orbit. To see the last fact directly, translations are removed by centering and the closest rotations near z have angles O(t); the first-order displacement along i z is orthogonal to v, so minimizing cannot lower the first-order norm. Reflected or relabelled orbit components either contain z and coincide locally or are bounded away. All slacks vanish on this curve, so the Taylor ratio tends to Lambda_2/2. Finally x_2/y_2=2cos theta, c=1+O(n^{-2}), and the first term of Lambda_2 is O(n^{-1}); this gives Lambda_2/2=(4/5)n-16/5+O(n^{-1}).

For n=3, independence of three constraint gradients follows by the same noncollinearity argument. Their common kernel is exactly the three rigid directions. Any unit normal feasible limiting direction therefore has at least one strictly negative Dg_j[v], and the same slack argument gives infinite ratio. The product conclusions follow by exponentiating F.

## 6. Scope and reproducibility

This proves an all-order local theorem, including optimal limiting stability, not the global conjecture. The even regular polygons are not local maxima: this follows from the disconnected diameter-graph argument in the related Cambie et al. paper (translate one antipodal component; the sum of cross log distances is harmonic and nonconstant). No novelty claimed for that contrast.

The companion NumPy diagnostic constructs the full real Hessian and constraint-gradient matrix independently, computes the orthogonal nullspace and its spectrum, and compares against the formula. Local replay: 49 odd orders 5..101, 2,450 eigenvalues, maximum absolute error 5.91e-12, PASS. This is floating-point diagnostic evidence, not the proof. All-order proof above is analytic and no Lean verification is claimed. Independent A/B review and exact current MO answer/source-priority review remain mandatory before counting any distinct original solution.
