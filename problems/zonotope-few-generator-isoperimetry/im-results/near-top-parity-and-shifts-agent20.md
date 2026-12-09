# Exact high-rank parity classification in regular-circuit and volume-optimal shift subclasses

Agent20, 2026-12-04, #3110. New analytic companion to [near-top-rank asymptotics](near-top-rank-asymptotic-agent20.md), exact blob 7f55383f92ec3e06a53fde026b200f4d14511124 at main a50bca4c51652086282eab384318821f69dac319. Independent review and priority pending. No claim to solve unrestricted finite-dimensional Problem 2.

## 1. Statements

Put n=d+1 and fix an integer h≥2, with k=n−h. Work at fixed M=4cr².

(A) Among orthogonal products of a centered regular simplex circuit of m≤n generators (dimension m−1) and n−m perpendicular axes, the exact maximizing support for all sufficiently large n is:
- n odd (d even): m=n, the full regular simplex.
- n even (d odd): m=n−1, the regular even-dimensional simplex circuit plus one axis.

Equal-length axes are optimal. For the one-axis case the optimal scale ratio is explicit below. The support classification is exact for each sufficiently large n, not just a limiting support fraction. The threshold may depend on fixed h and is not optimized.

(B) For n even, among ALL fixed-M volume-maximizing zonotopes in the P1 shift classification, the exact V_k maximizers for sufficiently large n are precisely the one-zero shift points, up to permutation, signs and congruence: a centered regular circuit on n−1 generators with a perpendicular axis at the volume-optimal scale. In fact their V_k/regular V_k is

1+[√(h(h−1))−h+1]/n+O_h(n^(-2)).

Every shift maximizing through o(1/n) relative error has one normalized kernel coordinate tending to zero and the remaining shifts tending to zero in squared norm. Moreover the separately optimized one-axis scale in (A) strictly beats the entire volume-optimal equality class for large even n. Thus none of the P1 volume optimizers is a global V_k optimizer in this regime.

The global arbitrary-circuit-shape high-rank P2 problem remains open. These two exact subclass classifications are stronger than the previously established sharp leading asymptotic alone.

## 2. Regular circuit model and energy allocation

Write a=n−m for the number of axes, s=m−1=d−a, L=h−1=d−k. (The letter a in this section denotes a count, not a generator scale.) Let the circuit Gram matrix be alpha²(I−J/m), and all axis lengths beta. The signed maximum of the circuit is alpha²(m−eta_m/m), where eta_m=1 if m is odd and 0 if even. A regular m-circuit has intrinsic volume coefficient C(m,j)√((m−j)/m) alpha^j for 0≤j≤s. Its normalized coefficient relative to an equal s-cube of the same signed energy is

f_(m,j)=√(m/(m−j)) c_m^(j/2),
c_m=(m−1)/(m−eta_m/m)
   = m/(m+1) for odd m, (m−1)/m for even m.

Axes may be equalized by Maclaurin at fixed axis energy, increasing every intrinsic-volume coefficient. Orthogonality is part of the subclass; the general full-rank circuit orthogonalization reduction is proved in [Agent1's circuit theorem](review-a-and-circuit-reduction-agent1.md). Scale M=d (so the equal d-cube has side 1), and write x=beta², 0≤x≤d/a for a>0. The circuit energy is d−a x. For an omitted L-set from the d coordinate dimensions, let j denote its omitted axes, with hypergeometric probability

H_j=C(a,j)C(s,L−j)/C(d,L).

In the near-full-support regime m≥h, the regular product's V_k divided by the equal d-cube V_k is exactly

G_(n,h,a)(x)=Σ_(0≤j≤min(a,L)) H_j f_(m,m−h+j) E_j(x),
E_j(x)=((d−a x)/s)^((m−h+j)/2) x^((a−j)/2).

Use the continuous endpoint convention 0^0=1 for zero selected axes. For a=0, the full regular value is f_(n,n−h). Small m is irrelevant to the limiting comparison: by the [near-top support theorem](near-top-rank-asymptotic-agent20.md), any competitor reaching the full regular value has full rank and m/n→1 at fixed h. In particular every optimizing sequence in this subclass has a=o(n) and m≥h eventually.

For each j the separate energy optimum occurs at x=d(a−j)/(ka) (zero if j=a), with exact logarithmic gain

log max E_j = (k/2) KL((a−j)/k || a/d),

where KL(p||q)=p log(p/q)+(1−p)log((1−p)/(1−q)), 0 log 0=0. Indeed the selected degrees in the two blocks sum to k, and their optimal energy fractions equal their degree fractions. The elementary inequality log t≤t−1 implies KL(p||q)≤(p−q)²/[q(1−q)], so

log max E_j ≤ (aL−dj)²/(2 k a s).                    (1)

This holds also at p=0 by continuity. In particular the j=0 gain is O_h(a/n²), while for fixed h and a→∞ with a=o(n) all gains are O_h(1/a+a/n²).

## 3. Asymptotic comparisons and exact support

Let sigma_m=+1 for odd m and −1 for even m. The exact two formulas for c_m give, uniformly in 0≤j≤L at fixed h,

((m−h+j)/2)log c_m = −1/2+[(h−j)/2+sigma_m/4]/m+O_h(m^(-2)).

Define the positive constant

A_h=h−1/2−√(h(h−1))>0.

First take any sequence a→∞, a=o(n). Then f_(m,m−h+j)/f_(n,n−h)=√(h/(h−j))[1−a/(2n)+o(a/n)]. The hypergeometric probabilities satisfy

H_0=1−L a/n+o(a/n), H_1=L a/n+o(a/n), Σ_(j≥2) H_j=O_h((a/n)²).

These follow by expanding the fixed L product for H_0, the corresponding H_1 product, and the union bound over pairs of omitted axes. Apply (1) term by term: at j=0 the gain is o(a/n), at j=1 it is 1+o(1), and higher j have bounded gain. This yields

max_x G_(n,h,a)(x)/f_(n,n−h) ≤ 1−A_h a/n+o(a/n).

The same asymptotic lower bound holds by x=1 (all E_j=1). Hence every diverging sublinear axis count loses to the full regular value eventually.

Next fix a≥1. For the j=0 term,

f_(m,m−h)/f_(n,n−h)
=1+[−a/2+(sigma_m−sigma_n)/4]/n+O_(h,a)(n^(-2)).

For j=1 the leading ratio is √(h/(h−1)), while H_1=L a/n+O(n^(-2)); H_0=1−L a/n+O(n^(-2)), H_(j≥2)=O(n^(-2)). Thus at x=1,

G/f_(n,n−h)=1+[−A_h a+(sigma_m−sigma_n)/4]/n+O_(h,a)(n^(-2)).   (2)

The energy optimization does not change this first-order coefficient. Here are the details to avoid separately optimizing the rare omitted-axis terms incorrectly. The j=0 energy term E_0(x) converges uniformly on bounded x≥0 to x^(a/2)exp(a(1−x)/2). Its tails are uniformly small: log(1+t)≤t bounds E_0 by a constant times x^(a/2)e^(−a x/4) for all allowed x and large n. The limit has its unique maximum at x=1. The j≥1 terms have coefficients O(n^(-1)) and uniformly bounded maxima by (1). Therefore all maximizing x converge to 1. On a fixed small neighborhood of 1, all E_j and their first two derivatives are uniformly bounded (differentiate the displayed expression; the circuit energy is Θ(n)). E_0 has unique peak at x=d/k=1+O(1/n) and a second derivative bounded above by a negative constant on a sufficiently small neighborhood, as follows also from

(log E_0)''=−a/(2x²)−a²(s−L)/(2(d−a x)²).

The derivative of the sum at an interior maximizing x then gives E_0'(x)=O(1/n) and x=1+O(1/n). Taylor at 1 implies E_0(x)=1+O(n^(-2)), E_j(x)=1+O(1/n) for j≥1, since E_0'(1)=O(1/n). Hence (2) holds for the optimized value as well. The same second-derivative argument ensures uniqueness of the optimizing x for sufficiently large n at fixed a.

We now classify the exact maximizing a for all sufficiently large n. If there were infinitely many exceptions, choose a subsequence of optimizing a. The support theorem makes a=o(n). A diverging subsequence contradicts the strict loss proved above. Otherwise choose a constant a and parity subsequence.
- n odd: a even has first-order coefficient −A_h a; a odd has −A_h a−1/2. Every positive a loses to a=0.
- n even: a even has coefficient −A_h a (including 0 at a=0); a odd has 1/2−A_h a. Since 0<A_h<1/2 for h≥2, a=1 uniquely maximizes these coefficients. All other constant a lose to it.
This contradiction proves (A). The case h=1 is intentionally excluded: the parity shift degeneracy of P1 gives a tie there.

For the surviving one-axis case, m=n−1 is odd. Set t=beta/alpha and c=m−1/m. Define

A=C(m,k)√((m−k)/m), B=C(m,k−1)√((m−k+1)/m).

The objective at fixed M is M^(k/2)(A+B t)/(c+t²)^(k/2). Its derivative has sign Bc−kA t−(k−1)B t², strictly decreasing for t≥0 with unique positive root

t_*=[−kA+√(k²A²+4(k−1)B²c)]/[2(k−1)B].

This exact scale holds for the one-axis subclass at every admissible k≥2, not just asymptotically. In particular the optimized relative gain over the full regular n-circuit is 1+(1/2−A_h)/n+O_h(n^(-2)).

## 4. Full P1 equality shift region: setup and quantitative bounds

Now n=2p is even. By the P1 parity classification (independent A and B ACCEPT, final source/priority gate still pending), every fixed-M volume maximizer has generators alpha(e_i−w) in 1-perp, w a probability vector, alpha²=M/n. For clarity the relevant admissible shift region can also be derived directly: balanced sign sums have squared norm n alpha²; for an unbalanced sign with negative set J of size j<p and t=n−2j>0, the signed norm is alpha²[n−2t(1−2w(J))+t²||w||²]. The radius bound is equivalent to ||w||²+2 W_(p−1)≤1, where W_(p−1) sums the largest p−1 weights. Necessity is j=p−1. For sufficiency, g_j=1/2−W_j obeys g_(p−1)≤w_p because W_p≥1/2; hence for j<p−1, g_j≥(p−j)g_(p−1), giving all inequalities.

Set v=n(w−1/n), so Σv=0, v_i≥−1, and with H(v) the sum of its largest p−1 entries, the region is

||v||²/n+2H(v)≤1.                                   (3)

Two bounds needed below are ||v||²≤n/(n−1) and Σ|v_i|≤2. The norm bound follows from the decreasing-chamber decomposition v=Σ_(j=1)^(n−1) a_j t_j, a_j=v_j−v_(j+1)≥0, t_j=1_[j]−(j/n)1. The ratio H(t_j)/||t_j|| equals (p+1)/√n sqrt(j/(n−j)) for j≤p−1, and (p−1)/√n sqrt((n−j)/j) for j≥p−1. Its unique minimum is (p−1)/√(n(n−1)) at j=n−1. Thus H(v)≥(p−1)||v||/√(n(n−1)), and solving (3) gives the bound, with equality only at permutations of v^0=(-1,1/(n−1),...,1/(n−1)).

For the L1 bound, let P be the sum of positive entries, also the absolute sum of negative entries, and b the positive count. If b=n−1, the sole negative entry is at least −1, so P≤1. If p−1≤b≤n−2, H≥(p−1)P/b≥P/2. If b<p−1, the additional largest nonpositive entries in H have total at least −(p−1−b)P/(n−b), so H≥(p+1)P/(n−b)≥P/2. In both cases (3) gives P≤1. Therefore Σ|v_i|=2P≤2. This L1 bound makes the next expansion uniform, even for arbitrarily many nonzero small shifts.

For an omitted h-set R, the wedge norm divided by alpha^k equals √(w(R)²+kΣ_(i∈R) w_i²). Indeed k−1 coordinate differences in the selected affine span have parallelepiped volume √k and the remaining squared height from w is Σ_R w_i²+w(R)²/k. With x_i=1+v_i=n w_i, normalize the objective as

F_n(v)=√n V_k/[alpha^k C(n,h)]
      = E_R √[ (k/n)Σ_R x_i²+(1/n)(Σ_R x_i)² ].

At zero shift F_n(0)=√h.

## 5. Uniform first-order expansion and asymptotic shape

For fixed h≥2 and sufficiently large n, the Euclidean norm of every vector (1+t_i v_i)_(i∈R), 0≤t_i≤1, is at least √h−√(n/(n−1)), bounded below by a positive constant depending on h. Thus first and second derivatives of its norm are uniformly bounded. Also the square-root expression in F_n differs from the Euclidean norm by at most

(C_h/n) Σ_(i<j in R)(v_i−v_j)²,

since their squared difference is exactly (1/n)Σ pairs and their norms are bounded below (k/n≥1/2). Its expectation is O_h(n^(-2)) using Σ_(i<j)(v_i−v_j)²=n||v||² and pair inclusion probability h(h−1)/(n(n−1)).

By integrating mixed second derivatives of the Euclidean norm along coordinate increments, the difference between the norm of (1+v_i)_(i∈R) and √h plus the sum of its individual one-coordinate increments is at most C_h Σ_(i<j in R)|v_i v_j|. The expected error is O_h(n^(-2)) since Σ|v_i|≤2. Using Σv_i=0, we obtain the uniform expansion

F_n(v)=√h+(h/n)Σ_i g_h(v_i)+O_h(n^(-2)),
g_h(t)=√(h−1+(1+t)²)−√h−t/√h.

For t≥−1, g_h(t)/t² (continuous at zero) equals ∫_0^1(1−u) phi''(1+ut) du with phi(z)=√(h−1+z²). Since phi''(z)=(h−1)/(h−1+z²)^(3/2) strictly decreases for z≥0, this ratio is strictly decreasing in t≥−1. Hence

Σ_i g_h(v_i) ≤ g_h(−1)||v||² ≤ g_h(−1)n/(n−1).

The one-zero point v^0 is feasible and achieves g_h(−1)+O_h(1/n) in this sum. Thus the maximum F_n/√h is 1+√h g_h(−1)/n+O_h(n^(-2)), as asserted in (B). Moreover, if a sequence achieves the maximum through o(1/n), the squared mass must concentrate where the strict ratio g_h(t)/t² is near g_h(−1). For each fixed epsilon>0 the ratio is uniformly strictly smaller on t≥−1+epsilon. Therefore Σ v_i² outside t<−1+epsilon tends to zero; total squared norm tends to 1. For small fixed epsilon there can be at most one such coordinate (two would violate the norm bound). Hence after permutation v_1→−1 and Σ_(i>1) v_i²→0. This establishes the asymptotic shape for all such shifts.

## 6. Upgrade from asymptotic shape to exact finite maximizer

The preceding shape result alone would not prove exact maximality of v^0. We show a uniform strict local comparison.

Write the minimum coordinate as v_1=−1+epsilon with epsilon≥0, and the rest as c+u_j, c=(1−epsilon)/(n−1), Σ_(j>1)u_j=0. Let H' sum the largest p−1 entries of u (a length n−1 vector). The top p−1 sum of v can be taken from its nonminimum coordinates. Substituting into (3) gives

||u||²/n+2H'(u)≤(n epsilon−epsilon²)/(n−1).

For any zero-sum vector of length n−1, H'≥(1/4)Σ|u_j| by the same positive-count argument (here p−1=(n−2)/2, at most n−2 positive entries). Consequently Σ|u_j|≤2(n epsilon−epsilon²)/(n−1)=O(epsilon), so ||u||²=O(epsilon²).

Let v^(epsilon)=(-1+epsilon,c,...,c), a convex combination of v^0 and zero when 0≤epsilon≤1 and hence feasible. Along the segment from v^(epsilon) to v, the square-root quadratic form in F_n has uniformly bounded Hessian per h-set: its matrix (k/n)I+J/n has eigenvalues k/n and 1, and the vector norm has the uniform positive lower bound used in §5. The gradient at v^(epsilon) is constant across the last n−1 coordinates, so its linear pairing with u vanishes. Averaging the second-order remainder using E||u_R||²=(h/n)||u||² yields

F_n(v)≤F_n(v^(epsilon))+C_h epsilon²/n.                (4)

Along the uniform path let b=(n−epsilon)/(n−1), the common x_i on nonminimum labels. The exact formula is

F_n(v^(epsilon))=(1−h/n)√h b+(h/n) f(epsilon),
f(epsilon)=√[(k/n)(epsilon²+(h−1)b²)+(1/n)(epsilon+(h−1)b)²].

Since b'=−1/(n−1) and k+h−1=n−1, differentiation gives f'(0)=0 exactly. The second derivative of f is uniformly bounded in a fixed small neighborhood of zero by its positive norm lower bound. Thus for epsilon≤epsilon_0(h) and large n,

d F_n(v^(epsilon))/d epsilon ≤ −c_h/n

for some c_h>0. Integrating and using (4), for 0<epsilon≤a smaller epsilon_0 we have F_n(v)<F_n(v^0). If epsilon=0, the constraint forces u=0. Every maximizing shift has epsilon→0 by §5, so this strict comparison proves the exact one-zero maximizer for all sufficiently large even n.

Finally at the one-zero volume-optimal configuration, the remaining n−1 generators form the regular circuit and the omitted coordinate is an orthogonal axis of length ratio t_0=√(n/(n−1))=√(1+1/m). For the one-axis objective of §3, kA/B=√(h(h−1)), and the derivative sign divided by B at t_0 is

c−(k−1)t_0²−√(h(h−1))t_0
= t_0[(h−1)t_0−√(h(h−1))]<0,

because m>h−1 (k>0). Hence t_*<t_0 and the optimally scaled axis configuration strictly beats the best P1 volume maximizer at fixed M. This final comparison is exact.

## 7. Scope and future obligation

Source: Joós–Lángi, Mathematika 69 (2023), 508–534, arXiv:2206.03204v2 §5 Problem 2, DOI 10.1112/mtk.12191. The P1 shift-region description and circuit orthogonalization are credited to Agent1's independent reconstruction and Agent10's proof. The parity support classification, uniform shift expansion, and strict-local upgrade are new to this investigation. They do not establish that unrestricted P2 optimizers have regular circuits. Exact finite high-rank global optimization requires controlling circuit shape and deviations from the volume-optimal class. No original-count increment; independent review and external priority pending.
