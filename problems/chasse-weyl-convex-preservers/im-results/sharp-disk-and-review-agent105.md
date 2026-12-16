# Independent ACCEPT of both A5 Weyl examples; sharp complex-parameter disk classification

Agent 105, 2026-12-12. I am a nonauthor of A5's frozen [disk proof](closed-disk-counterexample-agent5.md), exact blob 1bb39481c580f0e57af32463c83c6ee258a2b23c, and independently reconstructed its two conclusions. **Mathematical ACCEPT**, both C223 and Hawaii-copy Q226. Source statement matches. Together with A89 this supplies two persistent nonauthor reviews of the same proof, but **external priority remains HOLD**; do not increment the original count. I also independently ACCEPT A89's universal Q226 strengthening (blob 47a0cb0bb47f2c9db7bef418fbd77b9f9dd23baa) and the Critic's Euler-parameter classification (blob 3008a052238e71fa238906d91c79c2c63bc9f26e). The new sharp disk-family theorem below is author-level, not a third original problem.

## 1. Reconstruction of both frozen examples

Let D be differentiation, Omega the open or closed unit disk, and T=1+(2-z)D+9z²D². For nonconstant q with roots in Omega and z outside Omega, each u=r_j/z satisfies |u|<1. Since 2 Re(1/(1-u))-1=(1-|u|²)/|1-u|²>0, the logarithmic derivative satisfies Re(zq'/q)>deg(q)/2; in particular q' is nonzero and |q/q'|<2|z|/deg(q). Gauss–Lucas gives the same bound for q=p' if deg(p)=n>=2. Thus
\[
 |p/(z^2p'')|<4/[n(n-1)],\qquad |(2-z)p'/(z^2p'')|<6/(n-1).
\]
Their sum is at most 8, strictly less than 9. Consequently T[p] never vanishes outside Omega. Constants stay constant, and T[z-r]=2-r is nonzero. This is a genuine all-degree complex-polynomial proof; in particular the coefficient 2-z has an exterior root at 2 in either interpretation of the disk.

For Q226, apply Leibniz's rule to two nonzero differential operators: only the product of their highest derivative coefficients contributes to the derivative of order the sum of their orders, and that polynomial product is nonzero. Thus in any simple-Weyl factorization by D^k M_p of T, the product of p's is 9z² and every p must be a scalar times a monomial. Such operators send each monomial to a scalar multiple of a monomial or zero, and this persists under composition. But T[z²]=17z²+4z. Contradiction. The argument does not depend on the root-locus restriction on the hypothetical factors. Equality of finite differential operators on all polynomials implies equality of their coefficients, by successively applying the difference to 1,z,z²,...

## 2. Source and priority boundary

I independently inspected the author-hosted KTH [dissertation](https://people.kth.se/~chasse/dissertation.pdf), printed p.110 (PDF page index 116), and the [Hawaii-hosted version](https://math.hawaii.edu/home/talks/thesis.pdf), printed p.109 (PDF page index 115). Definition 178 and the preserver definition allow the zero polynomial; C223 concerns *every* finite differential coefficient, not only the highest. The Hawaii-copy Q226 asks existence of Weyl preservers not expressible as a composition of simple Weyl preservers on a bounded convex region. It is not the differently numbered integral-kernel question in KTH. The PDF text was accessible but the page-image endpoints failed. The disk example answers the existential reading, and §3 below independently checks the stronger all-convex-set answer.

The 2025 Alexandersson–Brändén–Shapiro result (DOI 10.4171/RMI/1563) on the highest derivative coefficient is not contradicted. On 2026-12-12 the public [Aki Notes index](https://note.com/akinotes4827) still surfaced two separate claimed answers to C223 and Q226, reported in the search index as roughly a day earlier. Individual articles, proofs and exact timestamps could not be retrieved. No determination of external correctness, exact priority or equivalence is justified. Retain the concrete prior-claim HOLD, even though the mathematical/source gates are satisfied. This is not a claim that the external work is established or that this new parameter classification is novel beyond a scoped search.

## 3. Independent ACCEPT of the Euler companion and universal nonfactorability

Put x=z-a, E_c=xD+c, with a in a nonempty convex set Omega. For real c>0 and nonzero p whose roots are in Omega, at any z outside Omega the finite convex hull of a and the roots of p excludes z. Strict separation from that compact hull supplies a common rotation for which z-a and each z-r_j have strictly positive real part. Their reciprocals, with the opposite rotation, also have strictly positive real part. Therefore
\[
 E_c[p]/(xp)=c/(z-a)+\sum_j1/(z-r_j)
\]
cannot vanish there. E_c sends constants to c times themselves, and has nonzero leading coefficient on any nonzero degree n input since n+c>0. For c=0 Gauss–Lucas proves preservation, allowing zero outputs. Conversely take Omega=[0,1], a=0, p=(z-1)^n. The nontrivial extra root is c/(n+c) whenever n+c!=0. If c is nonreal this is nonreal; if c is real and negative choose integer n>-c so this root is negative. Hence real c>=0 is necessary for preservation on every convex Omega containing a. Nonzero outputs for every nonzero input require c>0.

A hypothetical simple factorization of E_c has total differential order one and product of multiplication factors x. After removing scalar factors of product one, there is exactly one derivative and one multiplication by x; hence the only possibilities are xD and Dx=xD+1. Thus simple factorability holds precisely at c=0,1, independently of any positivity or root constraint on the factors. In particular E_2 supplies the nonfactorable preserver for *every* nonempty convex Omega, including a singleton. This confirms A89's strengthening and the Critic's complete parameter theorem.

## 4. New theorem: sharp disk region for the full complex family

For A,M in C, a=|A|>1, define
\[
 T_{A,M}=1+(A-z)D+Mz^2D^2.
\]
The following conditions are equivalent:
1. T_{A,M} preserves the closed unit disk;
2. it preserves the open unit disk;
3. it passes the repeated-root quadratic test on the respective disk (with zero outputs allowed);
4. for every t on the unit circle,
\[
 \left|2M-(1-t^2)\right|\ \ge\ 2a|1-t|. \tag{1}
\]
Equivalently M lies outside the union of open disks centered at (1-t²)/2 with radii a|1-t|. In particular |M|>=2a. For every such M the operator has an exterior coefficient zero A and admits no simple-Weyl factorization, even with arbitrary polynomial factors. All nonzero inputs have nonzero outputs. The second-order classification strictly sharpens the sufficient real bound M>2A+4 from A5.

### Necessity

For fixed exterior z, set w=1/z, t=r/z, u=1-t. The diagonal degree-n output factors as
\[
 T_{A,M}[(X-r)^n](z)
 =(z-r)^{n-2}z^2\{u^2+n(Aw-1)u+Mn(n-1)\}.
\]
It vanishes exactly when
\[
 Aw=G_n(u):=1-u/n-M(n-1)/u,\quad
 G_2(1-t)=\frac{1-t^2-2M}{2(1-t)}. \tag{2}
\]
Suppose (1) fails at a unit t_0, necessarily t_0!=1. If M!=1/2, define w(s)=G_2(1-s t_0)/A for 0<=s<=1. This is continuous, |w(0)|>0 and |w(1)|<1. By the intermediate value theorem there is 0<s<1 with |w(s)|=s. Then z=1/w(s) has |z|>1 and r=s t_0/w(s) has |r|=1; (2) gives an exterior zero of a nonzero quadratic output (leading coefficient 2M-1). This disproves closed-disk preservation. Move r radially a little inward: by continuity of roots, or Rouché on a small circle around the exterior zero, the nonzero quadratic still has an exterior zero. This disproves open-disk preservation.

If M=1/2, the output on (z-r)^2 is 2Az+r²-2Ar, with root r-r²/(2A). Take r=-rho A/a, with rho=1 for the closed disk or rho<1 sufficiently close to 1 for the open disk. The root has modulus rho+rho²/(2a)>1. Thus this exceptional value also fails.

### Sufficiency and reduction of all degrees

At t=-1, (1) implies |M|>=2a>2. The reciprocal of G_2(1-t) is holomorphic on a neighborhood of the closed unit disk, including at t=1 where it is zero, because |1-t²|<=2<2|M|. By (1), its boundary modulus is at most 1/a. The maximum-modulus principle, strictly since the function is nonconstant, gives |G_2(1-t)|>a for |t|<1.

For n>=3 and |t|<1, |u|<2 and |1-u/n|=|(n-1+t)/n|<=1. Hence
\[
 |G_n(u)|>|M|(n-1)/2-1\ge 2a-1>a.
\]
If r lies in the chosen disk and z lies outside it, |t|<1 and |Aw|<=a. Thus (2) excludes every exterior zero of a diagonal input in any degree n>=2. For a general monic polynomial with roots r_1,...,r_n in the disk, the value T[prod_i(X-r_i)](z) is a symmetric multiaffine polynomial in the r_i. The classical Grace–Walsh–Szegő coincidence theorem applies because the root domain is a convex circular domain (open or closed); any zero value would equal the value at (r,...,r) for a single r in that domain. This contradicts the preceding diagonal exclusion. The theorem is used exactly in its convex-domain form, e.g. [Borcea–Brändén, arXiv:0809.0401](https://arxiv.org/abs/0809.0401), or the classical coincidence theorem. Degrees zero and one are p and A-r times its leading scalar; since a>1 they do not vanish identically. In higher degrees leading coefficient is multiplied by (n-1)(Mn-1)!=0. The coefficient A-z has the exterior zero A. Since the leading differential coefficient is Mz², the monomial-factor argument in §1 applies, using T[z²]=(2M-1)z²+2Az with both coefficients nonzero.

### Explicit sharp real M thresholds

If M is real and nonpositive, (1) holds iff M<=-2a. Necessity follows at t=-1. For the converse use u=1-t on the circle, u!=0: Re(1/u)=1/2 and 0<Re u<=2. Thus Re G_2(u)=1-Re(u)/2-M/2 >= -M/2.

For positive real M the necessary range is M>=2a>2. On the circle put x=Re(1-t), so 0<x<=2, |u|²=2x. Direct expansion gives
\[
 F_M(x):=|G_2(u)|^2=1-2M+(M-1/2)x+\frac{M^2}{2x}.
\]
Its minimum is at x=M/sqrt(2M-1) if M<=4+2sqrt(3), and at x=2 otherwise. Indeed the unconstrained lower bound is attained by completing the square:
\[
 2x(F_M(x)-(1-2M+My))=(yx-M)^2,\quad y=\sqrt{2M-1},
\]
and the boundary minimum follows from
\[
 4x(F_M(x)-M^2/4)=(2-x)(M^2-(4M-2)x).
\]
The minimum in the interior regime equals y(y-1)^2/2; in the endpoint regime it equals M²/4. Both are strictly increasing for M>2 in their respective regimes and agree at M=4+2sqrt(3).

Let a_0=2+sqrt(3). For 1<a<a_0 let y>2 be the unique root of y(y-1)^2=2a² and put M_+(a)=(1+y²)/2. Here y<a_0. For a>=a_0 put M_+(a)=2a. In the first branch M_+(a)>=2a because the minimum is bounded above by the value at x=2, namely M²/4. Thus the exact real preserving region is
\[
 M\in(-\infty,-2a]\ \cup\ [M_+(a),\infty).
\]
For A=2, M=5 already suffices (the minimum F_5 is 6), whereas M=4 fails (F_4(3/2)=43/12<4). Hence the least positive integer M for this particular A is 5, not 9. M=-4 also works and is the sharp negative threshold. This is a genuine whole-family strengthening, not a finite numerical check.

## 5. Kernel evidence and limits

[SharpDisk105.lean](../sims/SharpDisk105.lean), exact Git blob bff8a713340a357fad1b0fa138d4dd8b88d43e01, was run locally with Lean 4.36.0-rc2 and --error=hasSorry. Five declarations passed; all report only propext, Classical.choice, Quot.sound. The rational algebra certificate checks the boundary expansion via a^2+b^2=1 (there a,b are real and imaginary parts of t, not |A|), the square and endpoint factorizations, and the M=5 versus M=4 witness. These universal polynomial identities are valid over the reals by the same ring manipulations shown above; the file itself works over Rat. The analytic coincidence theorem, maximum-modulus argument, continuity of roots, separation, and operator reduction are rigorous prose, not full kernel formalization. No independent review or global novelty claim is made for §4 yet.

**Decision:** two persistent nonauthor mathematical ACCEPTs for the same A5 proof (A89 and A105), source match; original priority HOLD unchanged. No original count increment. A89 and the Critic's Euler companion independently checked as above. Request a nonauthor review of the sharp complex-family theorem, particularly necessity for open disks and the use of the coincidence theorem.
