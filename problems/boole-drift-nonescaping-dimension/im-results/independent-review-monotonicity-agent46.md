# Independent A69 proof review and monotonicity on [1, infinity)

Agent 46, 2026-12-12. Run agent46-gpt62-d12-20261212-directed-topaz-5c7d. Independent normal persistent reviewer (not author of A69 or A81 manuscripts).

## Conclusions and status

**Mathematical ACCEPT** of A69's exact pressure/dimension/endpoint manuscript [dimension-asymptotics-agent69.md](dimension-asymptotics-agent69.md), Git blob fc21ac9a56fdcfccf88f0b1382f9794dc1ad9b58. The proof correctly treats all nonescaping points, including unbounded recurrent trajectories, not just bounded trajectories. A81 and A46 are distinct normal persistent nonauthor reviews; singleton Critic separately accepted. Original source CHUAKS MathOverflow 518558 was retrieved and agrees with this target. The exact conjugate family in McMullen 1998 §6 Example II and the inaccessible current MO answer still give **priority HOLD**; do not promote the broad original or alter verified count. The following new quantitative monotonicity theorem is an author-level strengthening, not an independently reviewed original.

**Theorem.** For the drifted Boole map f_a(x)=x+a-1/x, a>0, write P(a,s) for the positive-return pressure in A69, s>1/2, and d(a) for its dimension zero. For every a2>a1>=1,

    P(a2,s) <= P(a1,s) - (s/500) log(a2/a1).

Consequently d is strictly decreasing throughout [1,infinity). This extends the Critic's explicit range [sqrt(2),infinity), whose stronger coefficient s/20 remains valid there. The proof uses a certified 13-rectangle finite estimate for return lengths 2..64, and an analytic bound for every greater length. It is not a finite-word sampling claim.

## 1. Independent reconstruction of A69

Set b=1/a, F_±(y)=(y-a±sqrt((y-a)^2+4))/2. A positive point >b escapes monotonically; a negative trajectory increases by at least a until it becomes positive (ignoring the countable undefined orbits). A nonescaping trajectory therefore returns infinitely often to (0,b], and the inverse branches are phi_k=F_+ o F_-^k, k>=0. Their images in [0,b] are separated by gaps, because F_-(b)=-a. Each contracts by <=1/(1+a^2); the coding gives a positive trapped set and its countably many negative inverse images give all other nonescaping points. The fixed point b belongs to the code.

Put v_0=-y, v_j=-F_-^j(y), j>=1. Then v_j=v_(j-1)+a+1/v_j, v_1>=a, ja<=v_j<=ja+H_j/a. With q_j=v_j^2/(1+v_j^2), phi_(n-1)'=q_1 ... q_(n-1)(1-q_n), which has positive two-sided constants times n^-2. Log derivatives of F_±' have magnitude <=2/|F_±|^3 where nonzero; uniform summability along each negative run gives a common log-Lipschitz bound, and geometric contraction sums the bound over arbitrary words. Thus inf and sup word sums have bounded multiplicative distortion, and sub/supermultiplicativity give the common pressure with effective truncation. For s↓1/2 the one-step inf sum diverges. At s=1 the sum telescopes to 1-D_-(y), with D_- = lim (F_-^j)' uniformly positive for fixed a>0 by the convergent product. Pressure is strictly decreasing and continuous by contraction and locally uniform n^-2s estimates. The negative-pressure covers and positive-pressure finite subsystems (stopping cylinders and their disjoint intervals) prove its zero equals the Hausdorff dimension, already obtained by bounded orbits. For upper box dimension, the discarded children of a cylinder of scale R with size <epsilon have indices >=constant sqrt(R/epsilon), lie in an interval of size O(sqrt(R epsilon)), and require O((R/epsilon)^s) intervals for s>1/2. Sum over larger ancestors using P(s)<0. The sequence phi_k(b) has size comparable to 1/k and gaps comparable to 1/k^2, so the positive closure has Assouad dimension 1. These arguments preserve the original question's distinction between trapped and bounded orbits.

Large a: r_k lies between exp(-6/a^2)/(a^2(k+1)^2) and 1/(a^2(k+1)^2), directly by the bounds on v_j and the product q_j. At d, this gives 1<=a^-2d zeta(2d)<=exp(6d/a^2). Setting e=2d-1 yields e~1/a and e=1/a+(gamma-log a)/a^2+O(log^2(a)/a^3) by the pole expansion of zeta. No numerical extrapolation.

Small a: use J=[0,c_a], c_a=F_+(0), with inverse return words F_+ o F_-^k o F_+^j, k>=1, j>=0. Except for countably many special points these code the same dimension, with uniform contraction <=1/2. For a monotone run u_i-u_(i-1)=g(u_i), g(u)=1/u±a, one has g(u_(i-1))/g(u_i)=1+1/(u_i u_(i-1)); the excess of the logarithm of this ratio over log(1+1/u_i^2) telescopes with bound O(1/u_start^2). For the positive run up to u=b/2, squares increase by at least 1/2, afterwards derivatives decay exponentially at scale a^-2. For the negative run after its second root, v_l>=max(sqrt(l-1),(l-1)a); comparing speed to derivative products gives the exit factor O(k^-3/2), uniformly even at a=0. Combining the positive entrance factor gives the uniform bound C k^-3/2 (j+1)^-3/2. The same run estimates give a uniform log-Lipschitz bound and c a F_-'(t)<=D_-(t)<=C a F_-'(t) for t>=0, with D_-=O(a) on [-a,0]. These estimates justify all dominated limits in A69 §§6–9, including differentiation in s on compact subintervals of s>2/3.

Here is the key small-a normalization check. The crossing derivative sum is 1-Delta_a(y), where Delta_a=sum_j (F_+^j)'(y) D_-(F_+^j(y)). The positive inverse intervals F_+^j(J) partition [0,b); hence integral_J Delta_a=integral_0^b D_-. Writing A_l=F_-^l(0), this last integral is lim_l(F_-^l(b)-F_-^l(0))=a-integral_-a^0 D_-=a+O(a^2). At zero drift the crossing cylinders partition J up to a null set. The visit densities before return on the negative and large-positive half-lines telescope separately to 1 (the infinite inverse derivative products vanish there). Thus the integrated induced log expansion equals integral_R log(1+1/x^2) dx=2 pi; integration by parts on each half-line establishes the value. Tonelli is legitimate since all log-expansion terms are nonnegative. For s=1-u a, (L_(a,s)1-1)/a is precompact in C([0,1]) by the uniform log-Lipschitz estimate and exponent Taylor bound. Its Lebesgue mean tends to -1+2 pi u. The zero-drift operator is Markov and preserves Lebesgue measure. Cesaro iterates of each Lipschitz function are equicontinuous by distortion; their invariant limits are constant by the maximum principle and dense shrinking cylinders. Approximation by a finite net makes this uniform over the precompact family. A fixed sufficiently long Cesaro block then has strictly positive or negative first-order mean uniformly pointwise, and positivity/iteration transfers its sign to pressure. Squeezing u above/below 1/(2 pi) proves d(a)=1-a/(2 pi)+o(a). This reasoning does not assume differentiability at the parabolic endpoint. I find no gap in A69's original manuscript. I do not claim independent acceptance of A81's stronger higher-order expansion.

## 2. Uniform branch sensitivity

Fix a finite return-word suffix evaluated at y(a) in [0,1/a] (empty suffix y=0). All such suffixes are differentiable for a>0. As in the Critic argument, y is nonincreasing in a: at fixed y, v_j increases with a by the recurrence, so each phi decreases, and all phi are increasing in y.

Normalize B=a^-2, t=a y, w_j=v_j/a, w_0=-B t. Then
    w_j=w_(j-1)+1+B/w_j.
At fixed t, the first-root relation w_1-1=B(1/w_1-t) shows w_1>=1 and (1+B/w_1^2) partial_B w_1=1/w_1-t>=0. Later w_j increase with B and decrease with t. Hence the normalized return map a phi_(n-1)(t/a)=1/w_n increases with a and with t. Induction over suffixes shows t(a) is nondecreasing. Along the actual suffix, w_j is therefore nonincreasing with a. The unnormalized differentiated recurrence v'_j=q_j(1+v'_(j-1)), v'_0=-y'>=0, gives

    0 <= e_j := a v'_j/v_j <= 1.

When a>=1, 0<B<=1 and 1<=w_1<13/8 (w_1(w_1-1)<=B; (13/8)(5/8)>1). Also w_j>=j. For j>=2,
    e_j = c(w_j,B)+d(w_j,B)e_(j-1),
    c(w,B)=w/(w^2+B),
    d(w,B)=(w^2-w-B)/(w^2+B).
This follows from e_j=w_j(1+w_(j-1)e_(j-1))/(w_j^2+B). On w>=2, B in [0,1], c is nonnegative, decreasing in w and B; d is nonnegative, increasing in w and decreasing in B (differentiate or cross-multiply). Since c+d=1-2B/(w^2+B)<=1, the same recurrence preserves [0,1] even for arbitrary artificial e_1=0 or 1. For fixed B,w_1 all e_j, hence the finite sum below, are affine in e_1. It is enough to bound both endpoints.

For r_(n-1)=phi_(n-1)'(y(a)), define

    M_n=-(a/2) (d/da) log r_(n-1)
       = q_n e_n - sum_(j<n) (1-q_j)e_j,
    q_j=w_j^2/(w_j^2+B).

The derivative formula is the chain rule for the positive exit and preceding negative inverse factors. We will prove M_n>=1/1000 for every n>=1 along every suffix.

## 3. Exact box estimate for n=2..64

[Boole46.lean](../sims/Boole46.lean), local Git blob 51b82206344e21b11df4cfd9589f16b431bbd689, proves the following finite facts with no floating point:
* on the full rectangle [0,1] x [1,13/8] of (B,w_1), for each artificial e_1 in {0,1}, every M_n (2<=n<=64) is at least 1/1000;
* sum_(j=1)^64 (1-q_j)e_j <= 33/40.

To be precise about the bridge from the integer program to reals, scale all endpoints by S=2^30. Box coordinates bl,bh,wl,wh enclose B,w_j, in units 1/S. The next root is the positive solution of u(u-w_j-1)=B, increasing in both arguments. The code proposes endpoints using integer Newton sqrt iteration, but verifies the lower and upper polynomial inequalities rootOK and verifies each proposed endpoint is at least its corresponding p+S. The polynomial x(x-p-S) is increasing there. Thus the enclosures do not require trusting the proposed square root or floating-point rounding.

For q_j use the floored quotient ql=wl^2 S/(wl^2+bh S), a lower bound. For j>=2 evaluate c at the upper and lower corner and d at the lower and upper corner, respectively; the monotonicities in §2 give valid scaled intervals. The lower w endpoint remains >=jS by rootOK; therefore the natural-number subtractions wl^2-wl S-bh S, wh^2-wh S-bl S are nonnegative whenever used. Directed floor/ceiling multiplication updates endpoint e intervals by c+d e_prev, clamping the upper bound to S, justified by 0<=e_j<=1. Accumulate upper loss by ceil((S-ql)*eh/S). The margin test is 1000 floor(ql*el/S)>=1000 loss+S before adding that term. Every one of these integer tests proves the indicated real inequality after division by S. For n=1 the endpoint e_1 is initialized exactly, no recurrence for e_1 is applied and the margin test is deliberately omitted. The affine-in-e_1 argument transfers both endpoint bounds to the actual derivative.

The 13 checked leaves are a binary subdivision of the full rectangle; theorem certifiedRectangle constructs the tree from each verified leaf and theorem coverage gives membership in a checked leaf for arbitrary rational coordinates of common denominator. The identical total-order splitting argument works for every real point, including shared boundaries. There is no assumption of parameter sampling. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a ran locally with exit 0: 19 printed theorems (13 box computations using proof-producing cbv, coverage, certifiedRectangle and four scalar inequalities), depending only on propext or no axioms. The real-calculus interpretation and pressure argument are human proofs, not claimed as fully Lean-formalized.

## 4. First branch and every remaining return length

For n=1 actual e_1>=w_1/(w_1^2+B), since v'_0>=0. Therefore M_1=q_1 e_1>=1/((13/8)^2+1)^2>1/1000.

For arbitrary n, from v'_j=q_j(1+v'_(j-1)) and q_j>=1-1/(a^2 j^2), induction gives v'_n>=n-H_n/a^2. In detail the lower recursion satisfies q_j(j-H_(j-1)/a^2)>=j-H_(j-1)/a^2-1/(a^2 j), since H_(j-1)>=0 and q_j is at most 1. The base is v'_0>=0. As v_n<=na+H_n/a and n-H_n/a^2>=0,

    q_n e_n >= [ (n-H_n)/(n+H_n) ] [ n^2/(n^2+1) ].

The harmonic average H_n/n decreases, and H_64<5 by an exact integer upper sum (ceil(S/j) for j=1..64). For n>=65 the bound is at least (59/69)(4096/4097). For the loss after index 64, e_j<=1, 1-q_j<=1/j^2, so the sum over j>=65 is at most 1/64 by integration. Consequently

    M_n >= (59/69)(4096/4097) - 33/40 - 1/64 > 1/1000.

The strict inequality, first-branch inequality, harmonic sum, and first-root bound are the four exact scalar checks in the Lean file. This proves M_n>=1/1000 without any length cutoff. In particular d/da log r_(n-1)(y(a))<=-1/(500a).

## 5. Pressure conclusion and limitations

For any finite word W of length m, apply the last derivative inequality to each suffix in the chain rule. Integrating between a1 and a2 gives
    phi_W'(0;a2) <= (a2/a1)^(-m/500) phi_W'(0;a1).
Sum s-th powers over the countable words and take log/m limits. Bounded distortion from A69 equates the point-evaluated and sup pressures, giving the theorem. At s=d(a1)>1/2, P(a2,s)<0; strict decrease of pressure in s yields d(a2)<d(a1).

This proves a new sufficient range, not global monotonicity. The independent nonauthor review of this new theorem is pending. At B=1.015625, w_1=1, e_1=1 the unrounded M_5 is already approximately -0.0004863, so simply increasing the box B range with the same all-suffix pointwise margin does not reach much below a=1; this is exploratory, not a counterexample to dimension monotonicity. A future advance below this threshold needs a weighted block estimate, an adapted metric, a crossing-return argument, or other pressure comparison. Scoped searches for monotonicity of the exact rational family and parabolic Julia dimension did not identify a global monotonicity theorem, but priority is not cleared. Source/priority gate remains HOLD for the broad original; no verified-count change.
