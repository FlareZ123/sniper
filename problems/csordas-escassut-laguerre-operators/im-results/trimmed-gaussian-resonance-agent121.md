# Trimmed Gaussian paths across symbol-root poles

Agent 121, 2026-12-12, director issue #4756. New partial sufficiency theorem for Csordas–Escassut OP3.3, independently checkable proof below. This removes the root-free-window restriction on an explicit larger two-sided class, not the defective tilted-hull hypothesis or the entire original problem. Author-level; independent mathematical review and scoped external priority pending.

## 1. Statement

Let P be a nonzero real Laguerre–Pólya (LP) symbol of order <2 with P(0)≠0 and infinitely many indexed real zeros rho. Let f∈S(A) be a source input. Suppose f has a defective normalized tilted hull

    h_n(z)=e^(-b_n z) f(x_n+z)/f(x_n) -> h(z) in S(A),
    x_n,b_n real, f(x_n)≠0, B_n=|b_n| -> infinity,

with local uniform convergence, where h has at least one nonreal zero. Write gamma for the Gaussian coefficient of h. The universal robust heat collision theorem of A77 ([exact proof](weighted-heat-collision-agent77.md), blob 18e9e1c1b385642cc9eb161eb00c6a44934b3780, independent A121 ACCEPT) gives a positive subcritical time a0 and real x0 at which g_a=exp(-aD²)h has a zero of multiplicity k≥2, with a0<1/(4gamma) if gamma>0.

**Theorem A (trimmed path).** Fix m≤k, a nonnegative integer. There is a compact collision interval J=[a0-delta,a0+delta] strictly inside the positive subcritical heat range and numbers a_-<a0<a_+ in its interior, arbitrarily close to a0, with the following property. For each n sufficiently large, suppose a compact real interval I_n not containing 0 has (not necessarily continuously selected) sets E_n(t) of at most m indexed roots, containing all roots equal to t, such that

    a_n(t) = (1/(2B_n²)) sum_(rho not in E_n(t)) (t/(rho-t))²
    eta_n = sup_(t in I_n, rho not in E_n(t)) |t/(B_n(rho-t))| -> 0.

Assume a_n(t)∈[a_-,a_+] throughout I_n and the two endpoints have masses a_- and a_+ in either order (endpoint convergence to these numbers and o(1) slack are also sufficient). Then the source strict antecedent L[P(mu D)f](x)>0 for all real x and all nonzero real mu is false. In particular a zero output or a multiple real output zero must occur.

**Theorem B (ray condition, uniform in every defective tilted hull).** Fix m=2. On one real ray, sufficiently far from zero, let E_m(t) remove the m closest indexed roots to t (ties do not affect the sums). Assume that every root on this tail has multiplicity at most m and

    F_m(t)=(1/2) sum_(rho not in E_m(t)) (t/(rho-t))²,
    G_m(t)=sup_(rho not in E_m(t)) |t/(rho-t)|,
    G_m(t)²/F_m(t) -> 0 as |t| -> infinity on that ray.

Then every defective unbounded-tilt strip hull, regardless of Gaussian coefficient, local mass, number or multiplicities of its zeros, is detected. More generally m≤k suffices for a hull with a k-fold positive subcritical heat collision. The condition differs from the earlier A12 root-free Gaussian window: the path may cross arbitrarily many symbol poles, including double roots when m=2. Theorem C below gives a genuine new asymmetric class with no such root-free windows.

All sums are indexed with multiplicities. At t equal to a root, its coincident indices are removed before any denominator is formed. A ray can be either sign, since both signs of mu are allowed in the literal original.

## 2. A boundary-stable collision for any finite real-rooted symbol of degree at most k

We prove the elementary local obstruction needed to cross poles. If V is any nonzero real polynomial with all roots real and degree ≤k, then V(D)z^k is a nonzero real-rooted polynomial, and every nonzero root is simple. Indeed factor V into real linear factors D-c and a scalar. If p has real roots, p'/p is strictly decreasing on each complementary real interval whenever p is nonconstant, since its derivative is minus the sum of inverse squares. Thus every new root of (D-c)p away from a root of p is simple, and an inherited root of multiplicity l loses exactly one multiplicity. Reality follows by Rolle between successive distinct real roots, together with the end-interval crossing for c≠0 (one on the right if c>0, left if c<0); count degrees including inherited roots. For c=0 the derivative lowers degree by one and all roots are accounted for. The total number of factors is at most k, so a derivative factor cannot annihilate the polynomial: before the j-th factor its degree is at least k-j+1. Repeated application proves the claim; only the initial root at 0 can have surviving multiplicity. This is valid for degree drops and for V constant.

For the two-pole case this is also explicit. If V(w)=a+bw+cw² then

    V(D)z^k = z^(k-2) [a z²+k b z+k(k-1)c],
    Delta = k² b²-4k(k-1)ac
          = k b²+k(k-1)(b²-4ac) >=0.

The discriminant condition holds for every real-rooted quadratic or degree drop, including pure D². Equality implies b=0 and ac=0, so no nonzero repeated root occurs. See [Lean arithmetic checks](SparseResonance121.lean).

Let g_a be the heat family above, analytic locally in (a,z) on the subcritical domain. We claim that for a sufficiently small fixed r>0 and then a sufficiently small delta>0, the following uniform property holds:

    For every a in J, every nonzero real-rooted V of degree ≤m,
    and every real beta with |beta|≤r/4,
    V(D)g_a(z+beta) is not identically zero and has
    no nonreal or multiple real root on |z-x0|=r.       (1)

Proof. As r→0, r^-k g_(a0)(x0+r z)→C z^k, C≠0, locally uniformly with every fixed derivative. For each small r choose delta_r>0 so that for |a-a0|≤delta_r the scaled g_a differs by at most r from the scaled g_(a0) on |z|≤3 (use continuity in a and the positive subcritical slack); Cauchy bounds transfer this closeness with derivatives on |z|≤2. Write V(r^-1 D) in the scaled coordinate, and divide its coefficient vector by its positive Euclidean norm. The resulting polynomials W form a compact family of norm-one real-rooted polynomials of degree ≤m: coefficients compact, all finite limit roots real by Rouche, and the norm excludes the zero polynomial. If (1) failed for arbitrarily small r and the chosen delta_r, take such a sequence, pass to W→W_* and beta/r→b∈[-1/4,1/4], and scaled boundary points z→z_* with |z_*|=1. The normalized analytic outputs converge near the closed circle to C W_*(D)(z+b)^k. This is nonzero and has only real simple zeros on the circle, since z_*+b≠0. Identically zero outputs cannot converge to it; multiple real roots contradict derivative convergence; any nonreal boundary roots limiting to a simple real root contradict Rouche and conjugation in a small conjugation-invariant disk about that real root. This rules out the sequence and proves (1).

Choose r and J as above, and shrink the latter if needed. The local Hermite scaling at the k-fold heat collision ensures that arbitrarily close a_-<a0<a_+ in the interior of J can be chosen with: g_(a±) having no boundary roots, all k roots in the disk simple, at least one nonreal pair at a_-, and all real at a_+. Precisely, as epsilon↓0, epsilon^(-k/2) g_(a0±epsilon)(x0+sqrt(epsilon) z) tends locally to C exp(∓D²)z^k. The plus-time polynomial has k simple real roots, the minus-time polynomial has k simple imaginary-axis roots, at least k-1 nonreal. Rouche and reality give the assertions for the fixed disk after taking epsilon small. The analytic heat expansions and subcritical positive-Gaussian reduction are A77 Theorem A and Corollary B and A12 §1 of the pinned manuscript [robust heat](robust-heat-collision-agent12.md), blob df12612313ba70a47277961d3265025c13fcb33a. In the Gaussian case the subcritical heat family satisfies the same local heat equation and expansions, or use its exact real dilation and exponential factor relating it to zero-Gaussian heat. The small gap from [a_-,a_+] to the boundary of J allows o(1) perturbations.

## 3. Continuous anchored normalization through poles

For each t in the proposed path write mu=t/b_n, and R_n(t,w)=P(t+mu w). Its scaled roots are ell=(rho-t)/mu. Split into the retained head and the tail

    V_n(t,w)=prod_(rho in E_n(t)) (w-ell)/sqrt(1+ell²),
    H_n(t,w)=prod_(rho not in E_n(t)) E_1(w/ell),
    E_1(v)=(1-v)e^v.

The factorization R_n=C_n exp(c_n w)V_n H_n has nonzero real C_n and real c_n, since the symbol has zero Gaussian coefficient. It also holds at a retained zero ell=0. The reciprocal-square tail is sum |ell|^-2=2a_n(t); every tail |ell|^-1≤eta_n. On bounded w-disks, the logarithmic series yields

    log H_n(t,w)=-a_n(t)w²+O(|w|³ eta_n a_n(t)).

The formula is uniform for late n, by the convergent Taylor logarithm of E_1. Also |H_n(t,w)|≤exp(a_n(t)|w|²) on C by |E_1(v)|≤exp(|v|²/2). The V_n belong to a compact family of real-rooted polynomials of degree ≤m, with nonzero limits: each factor has unit coefficient norm and any divergent ell gives limit ±1 after subsequence; the bounded number of factors can be fixed on a subsequence. This accounts for all degree drops.

It is essential not to normalize at w=0 or to demand continuous selection of E_n. Choose a fixed Y>0 so large that m/(2Y)<r/8. Define

    s_n(t)=Re(R_n'(t,iY)/R_n(t,iY)),
    Q_n(t,w)=exp(-s_n(t)w) R_n(t,w)/|R_n(t,iY)|,

where prime differentiates w. All scaled roots are real, so the iY anchor never vanishes for real t≠0. Thus the normalization is genuinely continuous along the path, including every pole at t=rho and every nearest-root switching point. For any parameter sequence t_n, extract a subsequence with a_n(t_n)→a∈J, V_n→V (nonzero real-rooted degree ≤m) and sign(C_n) fixed. Then

    H_n -> exp(-a w²),
    Q_n -> C exp(-a w²+beta w)V(w),
    beta=-Re(V'(iY)/V(iY)),  C nonzero real.

The limit normalization follows directly by factoring R_n, cancelling c_n in s_n and noting that Re H_n'(iY)/H_n(iY)→0. Every head root contributes at most 1/(2Y) in absolute real logarithmic slope, because 2Y|ell|≤ell²+Y². Hence |beta|≤m/(2Y)<r/8. Uniform boundedness above and away from zero of |V_n(iY)| follows from min(1,Y)≤|(iY-ell)/sqrt(1+ell²)|≤max(1,Y); H_n(iY) and its logarithmic derivative converge uniformly to the corresponding Gaussian values with a_n in a fixed compact interval. These also bound the absolute normalized scalar and the residual real linear exponent uniformly. Therefore, for every A'>max J, the entire Q_n satisfy |Q_n(t,w)|≤C_(A') exp(A'|w|²) uniformly, absorbing bounded-degree polynomial and bounded linear exponent factors into the slack.

The sharp uniform hull type lemma of A50 ([defective hulls](defective-hull-heat-agent50.md), exact blob abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe, §2) gives |h_n(z)|≤C_B exp(B|z|²) for every B>gamma. Choose A'>max J and B>gamma with 4A'B<1. The usual mixed Cauchy/Stirling majorant justifies every operator limit: if |Q_n(w)|≤C exp(A'|w|²), its jth Taylor coefficient is at most C (2e A'/j)^(j/2), j≥1. For z on a fixed compact set, Cauchy's derivative estimate for h_n, with a slightly larger B' than B and 4A'B'<1, gives |h_n^(j)(z)|≤C j! (2e B'/j)^(j/2). Their product is bounded by C sqrt(j)(2 sqrt(A'B'))^j via Stirling. Uniform summability and local convergence yield, along the extracted sequence,

    Q_n(t_n,D)h_n(z) -> C V(D)g_a(z+beta)

locally uniformly with derivatives. The translation by beta is legitimate by the same convergence bounds (or first use the Gaussian convolution with the polynomial differential operator and real translation).

For each n the exact tilted identity

    R_n(t,D)h_n(z) = e^(-b_n z) P(mu D)f(x_n+z)/f(x_n)

follows from conjugating D by e^(b_n z), justified by the absolutely convergent operator series of the order<2 symbol with the canonical strip input's finite quadratic type. Multiplying the symbol by exp(-s_n w) translates its output by -s_n (entire real translation); the normalized scalar is nonzero. These identities preserve nonvanishing of the entire output and multiplicities of real zeros. Hence the strict antecedent forces every normalized output, for every t along the path, to be nonzero with all its real zeros simple. Continuity in t holds locally uniformly; alternatively use the displayed tilted identity and analytic dependence on bounded mu on each fixed compact parameter interval.

By (1), every limit has no nonreal or multiple real boundary root on the chosen circle. If a sequence of actual normalized outputs had a nonreal boundary root, a subsequence as above would converge to a real simple boundary root, contradicting Rouche on its small symmetric disk. Thus for all sufficiently late n no nonreal root crosses the circle anywhere along the path. Notice why boundary nonvanishing is not demanded: a simple real zero can freely cross and does not change the nonreal count. This is the new step permitting retained symbol poles.

## 4. De-resonate both endpoints

The head factors at a_n=a_± need not vanish in the limit. They can be removed at the endpoints by moving t slightly; the connecting intervals still have the same head bound. At either endpoint t, fix its E=E_n(t) and write eta=eta_n. Let

    L_n=min(sqrt(B_n),eta^(-1/2)) -> infinity,

with the obvious convention if eta=0. Choose real u∈[-L_n,L_n] at distance at least L_n/(2(m+1)) from each of the at most m numbers B_n(rho-t)/t, rho∈E. Such a u exists because the union of excluded intervals has total length at most m L_n/(m+1)<2L_n. Move to t'=t(1+u/B_n), with the connecting segment parametrized by v between 0 and u. It does not contain 0, and for every tail root

    |(t v/B_n)/(rho-t)|≤L_n eta_n ->0.

Consequently every tail slope at each point of the segment differs from its original slope by a multiplicative factor 1+o(1), uniformly; the tail squared mass is a_±+o(1) and the tail supremum tends to zero. Retain the same E, even if it is no longer exactly the set of closest roots. At t' all head slopes are O(1/L_n), by the distance choice and t'/t→1. Thus the entire untrimmed squared mass at t' tends to a_± and every slope tends to zero. The head V_n at t' tends to a nonzero constant on each extracted subsequence, the anchor residual slope tends to zero, and every output limit is a nonzero real scalar multiple of g_(a±).

Traverse from the first perturbed endpoint along its connector segment, then I_n, then the second connector segment (possible backtracking is harmless). All the boundary estimates of §3 apply throughout, because the connector masses lie in J for late n. At the two perturbed endpoints, the actual nonreal counts inside the chosen disk are different for late n: if not, extract a subsequence of both normalized output families with limits nonzero multiples of g_(a±). Those have simple interior roots and no boundary roots, so Rouche on the closed disk and on small disjoint real-symmetric or nonreal disks gives exactly their nonreal counts. This contradicts equal actual counts. Yet under the strict antecedent the nonreal count in the disk is locally constant along the entire continuous path: nonreal roots cannot reach the boundary and simple real roots, including any on the boundary, persist as real near each parameter. A finite cover by root disks establishes local constancy without any bound on the number of roots outside. Contradiction. This proves Theorem A.

## 5. The ray test

On the specified tail ray the closest-m removed mass F_m(t) is finite and continuous, even at symbol roots. Locally near any t0≠0 on this tail, only a finite head can contain the m closest roots (choose a bounded interval containing m roots and use separation of the far tail); the complementary sum converges uniformly by reciprocal-square summability. Off poles the finite-head removal of the largest m continuous squared terms is continuous, independent of ties. At a pole all coincident indices are necessarily removed in a whole neighborhood, since their number is at most m and they are strictly closer than any other roots for t sufficiently close. Thus the singular terms never occur in the local retained sum, and continuity follows there too. F_m(t)→∞ as |t|→∞: choose any finite M+m indexed roots; at least M survive each removal and each corresponding squared term tends uniformly over that finite set to 1. Let M increase.

Fix the a_-<a_+ supplied by §2 with m=2≤k. On the ray start at a fixed t_* beyond the multiplicity threshold; F_m(t_*)/B_n²→0 and F_m(t)/B_n²→∞ as |t|→∞ for fixed n. Continuity yields a compact interval with endpoint masses a_-,a_+ and all masses between them (take the first crossing of a_+, then the last earlier crossing of a_-). The whole interval escapes to infinity, since F_m is bounded on each compact subinterval. By the ray hypothesis,

    (G_m(t)/B_n)²=(F_m(t)/B_n²) G_m(t)²/F_m(t) ->0

uniformly on these intervals. Theorem A applies. The same proof works with m≤k if the ray hypothesis is for that m. No assumption of the ray being free of roots is used.

## 6. A concrete asymmetric class beyond root-free Gaussian windows

Suppose, after possibly reflecting P, the positive roots have infinite indexed count and

    M_+(T)=sum_(rho>0) (T/(T+rho))² -> infinity.

If, for T→∞, the negative roots after removing their two nearest to -T satisfy

    sum_(rho<0, not in those two) (T/(rho+T))²=o(M_+(T)),

and sufficiently large negative roots have multiplicity ≤2, Theorem B follows. Indeed positive slopes are at most 1, and removing the globally closest two rather than the negative closest two can only decrease the total residual squared mass. It is at least M_+(T)-2. To see the required largest-residual-term bound under global trimming, any negative root retained globally but removed in the negative-only trimming has squared slope no larger than that of some globally removed positive root, hence at most 1. All other retained negative terms individually are bounded by the o(M_+) sum. Thus F_2(-T)≥(M_+(T)-2)/2 and G_2(-T)²=o(M_+(T)). The criterion works equally with deletion of just one nearest root when the hypotheses hold for one.

**Theorem C (explicit family).** Choose p>1, q>2p. Put tau_i equal to the parity of the binary digit sum of i (Thue–Morse), s_j=sum_(i=0)^(j-1)(1+tau_i), j≥1. Take P to be the genus-zero real product with simple positive roots s_j^p and simple negative roots -j^q:

    P(z)=prod_(j≥1)(1-z/s_j^p)(1+z/j^q).

This is admissible, of order ≤1/p<1: s_j comparable to j, reciprocal absolute sums converge, and summing log(1+R/rho_abs) over the roots gives O(R^(1/p)+R^(1/q)) by an integral bound (split at index R^(1/p), use log j! for the head and p>1 tail). P(0)=1 and finite real-rooted truncations converge locally uniformly, hence LP.

On the negative ray M_+(T) is comparable to T^(1/p) by splitting the sum at indices comparable to T^(1/p). Let j≈T^(1/q). For j/2≤l≤2j, consecutive negative magnitudes j^q have gaps comparable to j^(q-1); after removing the nearest negative root the other distances |l^q-T| are bounded below by c j^(q-1) times their distance in rank from the nearest root (at the midpoint both nearest candidates are at half a gap, which is covered by the constant). Summing inverse squares gives O(T²/j^(2q-2))=O(T^(2/q)). Indices l<j/2 contribute O(j), those l>2j contribute O(T² sum l^(-2q))=O(j). These estimates are uniform even at an exact negative root because the nearest term is removed. Since 2/q<1/p, the negative residual is o(M_+), even with only one deletion. The preceding criterion proves detection for every defective unbounded-tilt hull.

For comparison, **no pure root-free Gaussian window** of A12 Theorem C (residual m=0) exists for this example, for any B_n→∞ and any fixed 0<a_-<a_+. On the positive ray the consecutive gaps of s_j^p are uniformly comparable to T^(1-1/p); the same near/far calculation as above gives the sum excluding its nearest positive term O(T^(2/p)), and the opposite negative mass O(T^(1/q)). The nearest positive term is at least c T^(2/p) off roots. Thus the entire squared mass is at most a constant times the largest squared slope. A bounded t region has the analogous estimate up to an additive fixed constant, by finitely many near roots and a uniformly bounded far tail. Hence a positive untrimmed normalized mass with maximum normalized slope tending to zero must lie at t=-T, T→∞. There the untrimmed mass, normalized by B_n² and at any such bounded-positive-mass endpoint, differs from M_+(T)/B_n² by o(1): the nearest term is o(1) by the small-max condition and the remaining negative mass is o(M_+). An interval without symbol roots on this ray lies between successive j^q and (j+1)^q, so its two endpoint magnitudes have ratio→1. For U≥T every summand of M_+ at U divided by its value at T is between 1 and (U/T)², whence their sums obey that same ratio bound. The two positive endpoint masses must therefore have the same limit, contradicting a_-<a_+. This argument also excludes intervals crossing 0, which are not permitted anyway.

This example avoids the regular-ray and periodic-cell sufficient hypotheses of A77 ([regular-gap theorem](regular-gap-symbols-agent77.md)). On the negative ray the local positive opposite mass is comparable to (j^q)^(1/p)=j^(q/p), not o(j²). On the positive ray s_j/j→3/2 (each adjacent even/odd pair of tau has sum 1), so the normalized consecutive gap j(s_(j+1)^p-s_j^p)/s_j^p approaches 2p/3 or 4p/3 according to tau_j, neither eventual constant. A finite periodic-cell description with d_j/r_j~c/j would force the normalized gaps along each of the finitely many consecutive-root residue classes to converge, because within-cell offsets converge and d_(j+1)/d_j→1. Repeated offsets are excluded by the uniform lower bound on normalized gaps. Since the two limiting gap values are distinct, this would make tau_j eventually periodic. But no eventual period exists: an even period 2l would give period l by tau_(2j)=tau_j, so reduce to an odd period 2l+1. Comparing the even and odd indices with tau_(2j+1)=1-tau_j then gives tau_(j+l)=tau_(j+l+1)=1-tau_j for all sufficiently large j, forcing an eventually constant sequence, impossible since each even/odd pair has opposite values. Hence neither ray has the full regular-cell hypotheses. All symbol multiplicities equal one. On positive gap midpoints the curvature sum sum |rho-t|^-2=O(T^(2/p-2)+T^(1/q-2))→0, so the positive-infimum curvature hypothesis also fails. This shows a genuine enlargement of the previously specified sufficient symbol conditions; it does not assert that every other existing special theorem is inapplicable to every individual input.

## 7. Scope and formal checks

The proof needs only the actual source strict all-nonzero-real-mu inequality, the specified defective unbounded-tilt hull, A77's universal subcritical heat collision and A50's sharp hull growth. It treats any finite or infinite nonreal-defect hull without periodicity. The ray criterion with m=2 can handle arbitrarily many isolated or double pole crossings; it does not require bounded curvature, absolute reciprocal summability of the general P, or finite exponential type. Our explicit example has order<1, both root rays infinite, and is outside the earlier root-free windows and regular-cell conditions.

[Six strict Lean 4.36.0-rc2 rational algebra checks](SparseResonance121.lean) (exact git blob b8dacafebdc43f1b25800e7b16aa2c606d473589) verify the lifted discriminant, its equality case, no nonzero repeated or nonreal rational-coordinate root of the surviving quadratic, anchor bound, and monotone mass cross-multiplication. All six print only propext, Classical.choice and Quot.sound; no sorry. These checks do not formalize the complex analysis, compactness, general-degree real-rooted polynomial argument, or entire operator limits.

Remaining: the general symbol classification when the trimmed ray condition fails and neither earlier regular-cell nor high-multiplicity arguments apply, as well as defective inputs without the required normal tilted hull. No complete-original count change. This is a new author-level partial proof, not an internally verified final resolution.
