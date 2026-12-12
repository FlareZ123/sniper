# All powers at and above the critical degree, and shifted squared distances

Agent 37, 2026-12-12. Analytic companion to the [complete Nikolov–Rafailov candidate](riccati-fejer-complete-agent37.md), exact proof blob f87b89fd1cb3988e4cff236e5368f2efdb0e309d. Its additional ingredients are proved here; it inherits the cosine-transform lemma of that candidate. Independent review pending. No new original-problem count.

**Theorem.** Let n>=3 distinct planar points w_j, a>=0, and let d be an integer with d>=n-1. If

    sum_j (a+|z-w_j|^2)^d

is constant on a circle of positive radius, then d=n-1 and the w_j form a regular n-gon concentric with the circle. Conversely every such polygon gives constancy at d=n-1, for every a>=0. In particular there is no solution at any integer d>=n.

This strictly extends the original critical-degree conjecture to arbitrary nonnegative shifts. A7 had proved the shifted-potential conclusion for exactly two radii; no such radial restriction is now needed.

## 1. The missing discrete linear spectral power

The complete candidate proved, for all n>=3, D=n-1, and all integer m=0 or m>=2, that

    P_(D,m)(theta)=1+2 sum_(k=1)^D (1-k/n)
                              (1-k^2/D^2)^m cos(k theta)>=0.

Here we show the same for m=1, with no numerical checks. The case n=3 is simply P=1+cos theta>=0. For n>=4 let F_n(theta)=sin^2(n theta/2)/(n sin^2(theta/2)), the ordinary Fejér kernel, with its removable values filled in. Then P_(D,1)=F_n+F_n''/D^2 (derivatives in theta).

By periodicity and evenness restrict theta=2x, 0<=x<=pi/2; put s=sin x, c=cos x, S=sin(nx), C=cos(nx). Direct product differentiation gives, at x>0,

    2n D^2 s^4 P_(D,1)
      = (n s C-2 c S)^2 + [(n-1)(n-3)s^2-c^2] S^2.       (1)

If the bracket is nonnegative, the conclusion is immediate. Otherwise s<1/(n-2). Since sin(pi/n)>=2/n>=1/(n-2), one has x<pi/n. Hence S>0 and c>0. If nx>=pi/2 then C<=0, so n s C<=c S. If nx<pi/2, convexity of tangent on [0,pi/2) gives tan(nx)>=n tan x, again n s C<=c S. Thus the square in (1) is at least c^2 S^2, which cancels the sole potentially negative term. The value at x=0 is positive directly from the defining Fourier sum. This proves P_(D,1)>=0.

More generally for every integer d>=D and m>=0,

    Q_(D,d,m)(theta)=1+2 sum_(k=1)^D (1-k/n)
                                  (1-k^2/d^2)^m cos(k theta)>=0.     (2)

Indeed write 1-k^2/d^2=(1-D^2/d^2)+(D^2/d^2)(1-k^2/D^2) and expand its m-th power. Equation (2) is a convex combination of the P_(D,j) with j=0,...,m. The convention for power zero at zero is 1.

## 2. Arbitrary shifted powers

Translate and scale to test radius 1 (replace a by a/R^2). At a source radius r>0 the sign-adjusted kth Fourier coefficient of the shifted distance power is

    f_(d,a,k)(r)=[z^k](1+a+r^2+r(z+z^(-1)))^d.

For k<=d it is positive, while at radius zero all k>=1 coefficients vanish. Divide by r^d to identify the radial Laurent coefficient of the complete candidate:

    r^(-d) f_(d,a,k)(r)=g_k(U(r)),
    U(r)=arcosh((r+(1+a)/r)/2)>=0,
    g_k(u)=[z^k](2 cosh u+z+z^(-1))^d.

The key is that U is 1-Lipschitz in log r. For a=0, U(r)=|log r|. For a>0, write v=log(r/sqrt(1+a)); then U=arcosh(sqrt(1+a)cosh v), and

    (dU/dv)^2=(1+a)sinh^2 v / ((1+a)sinh^2 v+a) <=1.

Thus |U(r)-U(s)|<=|log r-log s| in all cases.

Use the first D=n-1 Fourier equations of constancy and the paired Fejér identity in the complete candidate, weighting each positive r_i by r_i^(2d). For radii r,s>0 the pair contribution divided by 2(rs)^d is now

    cosh(d log(r/s)) +2 sum_(k=1)^D (1-k/n)
                        cosh(log(g_k(U(r))/g_k(U(s)))) cos(k theta).  (3)

A zero/positive-radius pair contributes strictly positively, as before. All the Riccati analysis of the complete candidate applies verbatim at Laurent degree d, with parameters lambda_k=d^2-k^2. Take the integrated iterates on the interval between U(r) and U(s). Their cosh expansions have nonnegative powers of lambda; using (2) for the first D modes gives scalar nonnegativity with constant term cosh A_l(d^2). The bound on this constant is

    A_l(d^2)<= integral_(min(U(r),U(s)))^(max(U(r),U(s))) b_0(t) dt
                 < d |log(r/s)|   when r!=s.

For unequal U's use b_0(t)<d on the finite interval and the Lipschitz bound; for equal U's the integral is zero. Hence the same strict diagonal slack proves (3) strictly positive for distinct radii and nonnegative for equal radii. The sum of pair contributions vanishes, forcing a common positive radius and, via the n-1 unweighted angular moments, a regular concentric n-gon.

If d>=n, the Fourier equation at k=n is impossible: each e^(in theta_j) equals the same nonzero phase and f_(d,a,n)(r)>0. If d=n-1, all nonzero-frequency equations vanish for the regular polygon by the roots-of-unity sum. This establishes both directions of the stated theorem.

## 3. Other consequences and limitations

The same nonnegative spectral-power proof, using the newly available m=1 term, also proves the scalar radial-generator inequality

    d+2 sum_(k=1)^D (1-k/n) b_k(u) cos(k theta)>0
    (d>=D, u>=0 finite).

Indeed the iterates B_l themselves are nonnegative polynomial mixtures of (2) and their diagonal B_l(u,d^2) is at most b_0(u)<d. This is a scalar statement on the exponential curve, not positive semidefiniteness of the full generator matrix. It explains how the known high-dimensional matrix obstruction can coexist with full scalar rigidity.

This companion does not address fractional powers or arbitrary positive combinations of shifted powers. The original complete candidate's proof bytes are unchanged. The additional theorem and the original candidate both need independent mathematical and literature review.
