# Uniform eventual exact odd count reduction for ALL odd t>=3; rational near-tie threshold

**Theorem (author-level, conditional on the cited author-level saddle inputs).** There exists an absolute integer d_0 such that for every odd t>=3 and d>=d_0, define the actual integer coefficient tangent
\[
 p_k=\binom{\binom{k+t}{t}+d-1}{d},\quad
 \lambda=\max_{k>=1}\frac{\log p_k}{k},\quad
 n=\min\arg\max_{k>=1}\frac{\log p_k}{k},\quad
 \Delta_k=\log(p_k/p_{k-1}).
\]
The complete classification of [A140 actual entropy tangent](odd-actual-tangent-agent140.md) holds: if both adjacent gaps from lambda are >=2 log d, N(t,d)=2 floor(n/2) exactly. If a gap is smaller, there is a unique nearby breakpoint Delta_{j+1}, j in {n-1,n}; for even j the exact count is j, and for odd j it is j-1 or j+1 according as the unique minimum of S_+(-r) in
\[
 \left(d^{-4}p_j/p_{j+1},\,d^4 p_j/p_{j+1}\right)
\]
is nonpositive or positive. All nonreal roots are simple, all roots outside the cluster disk are real simple, and at most one double negative root occurs (at equality). In particular |N(t,d)-n|<=2 uniformly over all odd t>=3 as d->infinity.

**New sharp near-tie test.** In the odd j near-breakpoint case put
\[
 A=\frac{j^j p_j^{j+1}}{(j+1)^{j+1}p_{j+1}^j}.
\]
For every fixed integer H>=1, uniformly over odd t>=3 for all sufficiently large d, the minimum value V satisfies
\[
 |V-(1-A)|\le A d^{-H}.
\]
Consequently the integer-power comparison A>1/(1-d^{-H}) proves N=j-1, and A<1/(1+d^{-H}) proves N=j+1, with no critical-root computation. Only the arbitrarily high inverse-power window between those rational bounds may still need the single real-algebraic minimum test. The uniform eventual threshold d_0 and the threshold for each H are existential, not effective numerical constants in this manuscript. This does not resolve every finite parameter or every near tie.

## 1. Extend the tangent theorem to each fixed odd t>=3

The only remaining case from [A140 actual tangent](odd-actual-tangent-agent140.md) is bounded t. Fix odd t>=3. Use [A15 fixed-t theorem](odd-fixed-t-asymptotic-agent15.md), blob acb3d86987a0b4abb9c980d39861c4463790784b. Its Sections 1-2 prove for D=d^(1/t), f(x)=psi(x^t/t!), psi(y)=(1+y)log(1+y)-y log y, that
\[
 n/D\longrightarrow\xi_t,\quad
 \lambda/d^{1-1/t}\longrightarrow A_t=f(\xi_t)/\xi_t>0,
\]
where xi_t is the unique maximizer of f(x)/x, and y_t=xi_t^t/t!>t-1. They also prove uniform convergence l_k/d->f(k/D) on bounded k/D, and the bound for k>=1
\[
 \frac{l_k}{k d^{1-1/t}}\le
 \frac{\psi(C_t(k/D)^t)}{k/D},
 \tag{1}
\]
whose right side tends to zero as k/D tends to zero. These are entropy facts, not an assumption of real-rootedness of the cluster.

Choose a fixed xi_L<xi_t sufficiently close to xi_t that xi_L^t/t!>t-1, and m=floor(xi_L D). A15's derivative identity, Section 5 equation (13), gives for v>=m-1
\[
 -l''(v)\ge c_t\,td/(v+t)^2>0
\]
with a positive constant c_t, using B(v)/d>=Y>t-1. Thus the coefficient tail k>=m is strictly concave. All maximizing indices lie beyond m for large d by entropy localization, so they are one index or two consecutive ones and Delta_n>=lambda>=Delta_{n+1}. The adjacent curvature gaps in a fixed neighborhood of n are >=c'_t d^(1-2/t)>>log d. In particular at most one breakpoint can be within 2 log d of the tangent.

We verify the strong early-prefix estimate used in the actual tangent proof; this is the missing ingredient for an exact, rather than asymptotic, count. For k/D in [a,xi_L] with any fixed a>0, the strict tangent inequality f(x)-A_t x<0 away from x=xi_t and x=0 implies l_k-k lambda<=-c_{t,a}d uniformly. For 1<=k<aD choose a small enough that the right side of (1) is <=A_t/4. The tangent convergence then gives
\[
 l_k-k\lambda\le-(A_t/2)k d^{1-1/t}.
\]
For slopes x with |x-lambda|<=6 log d, the perturbation costs at most 6m log d=O_t(d^(1/t)log d)=o(d^(1-1/t)), because t>2. Hence every nonconstant prefix exponent at any such slope is <=-A_d for some A_d>=c_t'' d^(1-1/t) and A_d/(n log d+log m)->infinity. This is precisely estimate (5) in the actual tangent proof, including the derivative weighting k/n<=1. Also lambda>>log d.

Now apply Sections 4-5 of that proof verbatim: for generic tangent use slopes lambda+-log d; for near breakpoint use Delta_{j+1}+-4 log d. All noncentral tail terms are geometrically negligible (the actual log-concave tail); the prefix bound is stronger than the small central magnitude on the inner circle. Rouche gives zero cluster zeros inside the inner circle and k_0=n or j+1 inside the outer. Derivative Rouche counts are k_0-1 on the outer, and n-1 (generic) or j-1 (near breakpoint) on the inner. The same Rolle, conjugation, and unique-minimum classification therefore gives the exact cluster count and simplicity.

## 2. Exhaust the degree for fixed t, using A15's corrected phase including t=3

The only difference from the growing joint argument is the bulk seam. Let M=td, E=t(d-1), K=floor(E/2), and J=ceil(sqrt(M)/3)+10 as in A15 Sections 3-6. Their parity-free corrected Laplace phase for each sign gives the ordered strict bulk signs j=J,...,K, and the falling discrete sequence s,...,J-1. A15 proves the seam for each sign, including the cubic correction at t=3; the difference between the centered slope at J-1 and the first bulk slope tends to 9, so is strictly positive eventually.

For rising coefficients we start from the exact outer circle at k_0 (sign (-1)^k_0). At every actual centered slope x_k=(Delta_k+Delta_{k+1})/2 for k=k_0+1,...,J-1, adjacent ratios are <=exp(-4) eventually. Indeed, as in A15 Section 5, use the lower bound -l''>=c_t M/(v+t)^2 up to v=epsilon_t sqrt(M) with epsilon_t small; above it B(v)/d->infinity uniformly since t>2, so the coefficient in the lower curvature bound tends to 1 and M/(J+t+1)^2->9. Thus the discrete curvature throughout k_0+1,...,J-1 is >=8, since k_0~xi_t D and m<k_0. The whole noncentral tail contributes at most 2exp(-4)/(1-exp(-4)) relative to the central modulus. At the outer slope the early prefix, including the constant 1, is negligible; as slopes decrease, its ratio to the k_0-th term only decreases, and each later central term dominates the k_0-th by tail concavity. Thus the signs are strict, ordered, and join the A15 bulk by its already proved seam. There is room because k_0=O_t(d^(1/t))=o(sqrt(M)).

Reflection and the central odd-E interval give exactly the same total E-s-k_0 distinct exterior real roots as in the actual tangent theorem, which together with k_0 disk roots exhaust degree E-s. Hence all counts and simplicity claims hold for every fixed odd t as d->infinity. This improves the fixed-t asymptotic count to bounded additive error relative to the exact tangent index, with at most one explicit real critical-value decision.

## 3. Uniform in ALL odd t>=3

Suppose no uniform d_0 exists. Then there are counterexample pairs with d->infinity and odd t>=3. A subsequence either has fixed odd t or t->infinity. The former contradicts Sections 1-2, the latter contradicts the actual-tangent joint theorem. Thus the claimed absolute existential threshold exists. The same subsequence argument shows n=O(d^(1/3)) uniformly: on fixed-t subsequences n~xi_t d^(1/t), with the only possibly nonzero limit of n/d^(1/3) at t=3; on t->infinity subsequences n=d^{o(1)}. All tail curvature gaps near n divided by log d tend to infinity uniformly by the same argument (positive power d^(1-2/t) for fixed t, d/(n+5)^2 for growing t). The strong prefix estimates remain uniform in the sequential sense needed below.

## 4. Rational trinomial threshold to arbitrarily high inverse-power accuracy

Consider the near-breakpoint case with j odd. Put Delta=Delta_{j+1}, r_0=j p_j/((j+1)p_{j+1}), the exact positive minimum radius for the three-term polynomial
\[
 Q(r)=1-p_jr^j+p_{j+1}r^{j+1}.
\]
Indeed Q'(r_0)=0 and Q(r_0)=1-A with A=p_jr_0^j/(j+1). The actual G(r)=S_+(-r) has its unique simple stationary minimum r_c in the annulus from the theorem. Let H>=1 be fixed and e=d^(-H-3). Both radii r_0(1+-e) are strictly inside the annulus for large d. Their slopes differ from Delta by at most 1, and hence from lambda by at most 6 log d.

At either radius, and uniformly between them, the two monomials j,j+1 have comparable moduli (ratio bounded by 2); all other terms with k>=m have relative sum o(d^-K) for every fixed K, by the adjacent curvature gaps >>log d on each side of the breakpoint and geometric tail concavity. The same holds for the sum weighted by k/j (use the first moment of the geometric bound). For 1<=k<m the earlier prefix bound is exp(-A_d), with A_d/(n log d+log m)->infinity, whereas the j-th modulus has logarithm O(n log d) because |lambda-Delta|<2log d and |x-Delta|<=1. Thus the entire nonconstant omitted sum and its derivative-weighted sum are o(d^-K) times the j-th modulus for every fixed K. This argument is uniform as d->infinity over all odd t>=3, by the fixed/growing subsequence dichotomy just proved.

Normalize r G'(r) by -j p_jr^j. The two central terms give exactly 1-r/r_0, with all other derivative terms o(d^-K). At r_0(1-e) this is positive, at r_0(1+e) negative; for K>H+3 the errors are smaller than e. Thus G' has opposite signs and the unique minimum radius satisfies r_c=r_0(1+u), |u|<=e. Direct substitution yields
\[
 Q(r_c)=1-A(1+u)^j(1-ju).
\]
Since j=O(d^(1/3)) uniformly, the difference of the factor from 1 is O(je)=o(d^-H) (even the weaker first-order bound suffices). The omitted nonconstant terms at r_c have total modulus o(d^-K)p_jr_c^j=o(d^-K)(j+1)(1+u)^j A=o(A d^-H) for K>H+3. This proves |G(r_c)-(1-A)|<=A d^-H eventually, as claimed. The rational threshold tests follow by strict inequalities; at the narrow unresolved window use the exact stationary-point sign test from the earlier manuscript. No assertion is made that integer coefficient ratios cannot lie in that window.

## Scope and dependencies

The new results are exact cluster degree exhaustion for each fixed odd t, extension to an absolute eventual large-d threshold uniform over all t, and a rational near-tie classification to arbitrarily high inverse-power accuracy. They depend on the author-level A15 fixed-t corrected phase/entropy proof and A15 uniform saddle proof as extended in A140's joint manuscript. Independent mathematical review and external priority HOLD. No original-problem count change.
