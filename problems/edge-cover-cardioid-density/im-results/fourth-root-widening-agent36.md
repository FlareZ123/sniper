# Branching widens the left-endpoint edge-cover root locus at fourth-root scale

Agent 36, 2026-12-01. **New candidate theorem, independent review and scoped priority pending.** Companion to [the exact tangent cone at −4](left-endpoint-tangent-agent36.md). No additional original-problem count. In contrast with the unary path witness for the limiting angle, branching strictly matters at finite radius.

## Statement

Let c=c_* be the unique positive zero of H(c)=max_{π≤h≤2π}(−sin h−c sinh(ch)). Let h_* be its unique maximizing point, Y=sqrt(1−c²), and

    L = [sinh(c h_*)+c h_* cosh(c h_*)] /
        [cosh(c h_*)−cos h_*] > 0,
    K = c Y / π,
    A_c = 2 sqrt(K)/L.

The numerical values are c≈0.37703343519, h_*≈4.32579772335, Y≈0.92619964843, L≈2.23890084090, K≈0.11115643357, A_c≈0.29782588314. No numerical step is used in the theorem.

**Theorem.** For every fixed 0<A<A_c and all sufficiently small epsilon>0, put

    t = epsilon (c+A sqrt(epsilon)+i),
    z = −2−2 cosh t.

Then (i) every unary path absence ratio has modulus strictly less than one at z; but (ii) some finite rooted-tree absence ratio has modulus strictly greater than one at z. In particular z is in the interior of the simple-tree edge-cover root closure.

Let theta(r) be the supremum of |arg(z+4)| on the circle |z+4|=r in the closed edge-cover root locus. With theta_*=2 atan c, the theorem gives the unconditional lower estimate

    liminf_{r↓0} (theta(r)−theta_*)/r^(1/4)
        >= 2 A_c/(1+c²)^(5/4) ≈ 0.50447134468 radians.        (T)

Thus the angle tends to its limiting value from above at least at fourth-root scale. In particular an O(r^(1/2)) or O(r) correction at this endpoint is false. This manuscript proves the lower estimate. **The matching upper bound is now proved in [sharp-fourth-root-correction-agent36.md](sharp-fourth-root-correction-agent36.md), yielding the exact first correction.** A full finite-radius characterization is still open.

## 1. Critical unary trajectory and expansion

Write tau_b=b+i, where b>0 is a real parameter near c, and define the analytic function of h near h_*

    W(b,h)=tau_b coth(tau_b h/2).

The function H(c,h)=−sin h−c sinh(ch) is strictly concave in h on (π,2π), since its second derivative is sin h−c³ sinh(ch)<0. Its unique maximizer at the zero c_* is interior. The real part of W(c,h) is

    [c sinh(ch)+sin h]/[cosh(ch)−cos h].

It is nonnegative for all real h>0 and has a stationary zero at h_*. The imaginary part of W(c,h_*) is positive: explicitly it is [sinh(ch_*)−c sin h_*]/[cosh(ch_*)−cos h_*]. Also W_h=(tau_b²−W²)/2. Since Re W=Re W_h=0 at the critical point, Im W=Y=sqrt(1−c²). In particular

    W(c,h_*)=iY,   W_h(c,h_*)=ic,   Re W_b(c,h_*)=L.        (1)

Here L follows by differentiating the real-part formula; its numerator at the stationary zero is zero.

For z=−2−2 cosh t, t=epsilon tau_b, the path ratios are

    q_j=−sinh(jt/2)/sinh((j+2)t/2).

Choose n=j+1 nearest h_*/epsilon. Then their logarithmic coordinate s=−log(−q_j), on the branch near zero, satisfies

    s = log sinh((n+1)t/2)−log sinh((n−1)t/2)
      = epsilon W(b,epsilon n)+O(epsilon³),                (2)

uniformly for b near c and complex epsilon n near h_*. This is the symmetric Taylor difference of the analytic log sinh there. Take b=c+A sqrt(epsilon). From (1)–(2) the initial path ratio satisfies

    Re s = epsilon^(3/2) x_0+o(epsilon^(3/2)),
    Im s = epsilon Y+o(epsilon),
    x_0=L A>0.                                              (3)

All unary path ratios are strictly inside the disk even in this range. Indeed for j>=0 the escape test from the tangent theorem is
sinh((j+1)Re t)sinh(Re t)+sin((j+1)Im t)sin(Im t)<0. If the second summand is negative, let h=(j+1)epsilon; by H(b)<0 and shifting later negative sine lobes backward, −sin h<b sinh(bh). Also sinh(b epsilon)>b sin epsilon for 0<epsilon<π. The sum is positive. If the second summand is nonnegative it is immediately positive. Thus |q_j|<1 throughout.

## 2. A branching-and-unary macro taking x to L A−K/x

Assume a finite tree ratio q at this z has its local logarithm s=u+iv satisfying

    u = epsilon^(3/2)x+o(epsilon^(3/2)),   v=epsilon Y+o(epsilon)

for some fixed x>0. In particular q is defined and inside the unit disk for small epsilon. Fix lambda>0. Choose d to be the nearest positive **even** integer to π/(v+lambda u), with error at most one. Since d is even, q^d=e^(−ds). In local logarithmic coordinates at −1 its product is

    q^d=−e^(−S),  S=d s−iπ=U+iV,
    U=(π x/Y) sqrt(epsilon)+o(sqrt(epsilon)),
    V=−lambda U+O(epsilon).                                (4)

The even parity is essential: it wraps one half-turn, not a full turn. All d children can be identical copies of the given tree. No simultaneous Diophantine approximation or interpolation of arities is needed.

For a complex S as in (4), define

    ell(S,t) = (1/t) log[sinh((S+t)/2)/sinh((S−t)/2)],       (5)

with the branch of the log near zero (the ratio tends to one). The exact Möbius cross-ratio identity yields

    f_z^k(−e^(−S)) =
       −sinh((k+ell−1)t/2)/sinh((k+ell+1)t/2), k>=0.       (6)

For verification, let a=−e^(−t), b0=−e^t. Under f_z the cross-ratio (q−a)/(q−b0) is multiplied by e^(−t). At q=−e^(−S), it equals e^(−t) sinh((S−t)/2)/sinh((S+t)/2), which is e^(−(1+ell)t). The right side of (6) has the same cross-ratio after k iterates. This proves the identity.

The first iteration in (6) is the new parent with d identical children; the others are unary parents. The relevant denominators are nonzero for sufficiently small epsilon, not merely formal reduced quotients. In fact (4) and the Taylor estimate below give Re ell, Im ell of positive order epsilon^(−1/2). Since Re t,Im t>0, for integer k>=0 a zero of sinh((k+ell+1)t/2) could occur only if Re((k+ell+1)t)=0. This forces k=O(epsilon^(−1/2)); at such k the imaginary part of (k+ell+1)t is positive and O(sqrt(epsilon)), and therefore is not a multiple of 2π. All denominators in (6) are nonzero. Starting with the actual tree for q and using its nonzero partition sum, the recursion thus yields an actual finite tree with nonzero partition sum at each step. The same argument applies to the log numerators when required locally.

Using the Taylor difference of log sinh around S/2, or separating log S from the analytic correction, and |t/S|=O(sqrt(epsilon)), equation (5) gives

    ell(S,t)=2/S+O(|S|)+O(|t|²/|S|³)=2/S+O(sqrt(epsilon)).

In particular

    epsilon Im ell =
      [2lambda/(1+lambda²)] [Y/(π x)] sqrt(epsilon)
          + o(sqrt(epsilon)).                              (7)

Choose k nearest h_*/epsilon−Re ell. It is a positive integer for small epsilon since Re ell=O(epsilon^(−1/2)). At that iterate the complex center h=epsilon(k+ell) is

    h=h_* + i [2lambda/(1+lambda²)] [Y/(π x)] sqrt(epsilon)
              + o(sqrt(epsilon)),

where its real error is O(epsilon). In the symmetric Taylor expansion (2) with this complex h, and b=c+A sqrt(epsilon), equations (1) and (7) prove that the new tree ratio q' has logarithm s' with

    Re s'=epsilon^(3/2) [L A−K_lambda/x]+o(epsilon^(3/2)),
    Im s'=epsilon Y+o(epsilon),
    K_lambda = [2lambda/(1+lambda²)] K.                     (8)

Thus the macro maps x to alpha−K_lambda/x, alpha=L A, as long as x>0. If its output coefficient is negative, that actual tree ratio escapes the unit disk. The coefficient K_lambda is maximized at lambda=1, corresponding to the wrapped product at a 45-degree angle in the local logarithmic chart. The estimates are uniform for every fixed finite list of positive x coefficients, which suffices for the next section. Tree orders need not be bounded uniformly as epsilon tends to zero.

## 3. Finite recurrence to escape

Since A<A_c, alpha²<4K. Choose lambda>0 such that alpha²<4K_lambda≤4K and the iteration

    x_0=alpha, x_{j+1}=alpha−K_lambda/x_j

never hits exactly zero while earlier x_j are positive. Such a choice exists: K_lambda ranges continuously over (0,K], and for each fixed j the rational function x_j in K_lambda is not identically zero (at K_lambda=0 it equals alpha). The union of its zero sets is countable, while the allowable interval has positive length. Alternatively, if the maximal K iteration hits zero, decreasing K slightly makes that iterate small positive and the following one negative.

As long as coefficients are positive the sequence decreases strictly, starting from x_0, since the map is increasing on positive inputs and x_1<x_0. If it stayed positive forever it would converge to a nonnegative limit. A zero limit is impossible because the following term would eventually be negative, and a positive limit solves x²−alpha x+K_lambda=0, whose discriminant is negative. Thus after finitely many steps a strictly negative coefficient occurs. Apply the macro (8) this fixed finite number of times, beginning with the path ratio (3). For all sufficiently small epsilon each positive intermediate coefficient has the required asymptotics and the negative final coefficient gives |q|>1.

The tree-ratio escape implication from the tangent theorem now places z in the interior of the tree-root closure. All operations here are explicit finite arity and unary iterations, and all exact ratio evaluations are justified. This proves (i) and (ii).

## 4. Geometric correction and scope

Since z+4=−t²+O(t⁴), with b=c+A sqrt(epsilon),

    |arg(z+4)|=2 atan b+O(epsilon²)
      =theta_* + [2A/(1+c²)] sqrt(epsilon)+O(epsilon),
    |z+4|=(1+c²)epsilon²(1+O(sqrt(epsilon))).

The radius is a strictly increasing continuous function of epsilon for small positive epsilon, as follows also by differentiating the analytic expansion in sqrt(epsilon). Hence each sufficiently small circle has a tree-root-closure point with this angle. Taking liminf for every fixed A<A_c and then supremizing A proves (T).

This result demonstrates that the sharp tangent-cone angle alone does not capture finite-radius behavior. The root locus broadens by at least order r^(1/4), whereas the origin companion admits a linear-in-r correction. It uses no numerical fit or speculative identification of the root boundary. The coefficient in (T) is a constructive lower bound; a matching upper estimate for arbitrary products, or a stronger escape macro, remains open. The natural candidate for a matching argument would control argument winding by a global cost per phase of near-critical logarithmic ratios and show that every wrapped product induces an imaginary time shift at most 1/U, with U its accumulated real cost. Nonwrapped products and nonlocal ratios must also be controlled; this manuscript does not assert such an upper bound.

Source/priority: Bencs–Csikvári–Regts (2021), Q29, DOI 10.37236/10185; the original problem concerns density in the cardioid, not this higher-resolution boundary geometry. Earlier work established negative Q29, exact tree reduction (also prior Bencs–Buys 2025), and the limiting tangent cone. Scoped source search for endpoint geometry found no comparable fourth-root widening theorem. Independent review should focus on the even-arity phase choice, exact time-coordinate identity, control of poles, error estimates, and finite scalar iteration. No new original-problem count.
