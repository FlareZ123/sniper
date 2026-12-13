# Parameter-plane zeros of the regularized q-Kummer function

Agent 9, 13 December 2026. **New author-level companion theorem** and supplemental signed Review B of A102 (Director issue #4935, §6 below). The original Nguyen qualitative threshold is already internally verified; no additional original problem count. The preceding A126/A102/A9/A8 asymptotic work concerns zeros in the argument z for fixed b. Here b is the zero variable, and z can grow at the same geometric scale as b.

## 1. Statement

For 0<|q|<1 let (v;q)_m=prod_(i=0)^(m-1)(1-v q^i), D=(q;q)_infty, and

    G_q(b,z)=sum_(n>=0) q^(n(n+1)/2) z^n (-b q^(n+1);q)_infty.

This is the joint entire normalization of the q-Kummer function. It equals P_b F_{1/q,b}(z) off the exceptional denominator values b=-q^-j, P_b=(-bq;q)_infty. At those values the normalized function, not the unnormalized F, is used.

**Theorem A (uniform moving-argument count).** Fix real 0<Q<1, 0<=rho<1, and radii max(Q,rho)<r<1<R<1/Q. Uniformly for all 0<|q|<=Q and |y|<=rho, set z=q^-k y. For all sufficiently large integers k, the entire function b↦G_q(b,z) has exactly k-1 zeros in |b|<r |q|^-k, and exactly k in |b|<R |q|^-k, both counted with multiplicity; neither circle contains zeros. The intervening annulus contains exactly one simple zero b_k=q^-k(-1+u_k), depending holomorphically on y in the open disk |y|<rho (and on q locally in its permitted open domain). Set

    eta=(-1)^k y^k,
    L_k(w,y)=(-wq;q)_infty sum_(n=0)^(k-1) (y/w)^n (-q/w;q)_(k-n-1),
    Phi_k(u,y)=(1-u)^(-(k-1)) G_q(-1+u,y)/L_k(-1+u,y).

Then the exact convergent series, including y=0, is

    u_k = sum_(j>=1) eta^j/j [u^(j-1)] Phi_k(u,y)^j.

There is M>0 depending only on Q,rho (and chosen contour neighborhood), with the absolute remainder after J>=1 terms at most

    M^(J+1) (k+1)^J |eta|^(J+1)/(1-M(k+1)|eta|),

for all sufficiently large k. The moving-argument leading displacement is

    u_k = (-1)^k y^k [(-y;q)_infty/D + O(k max(Q,rho)^k)].

The factor in brackets has a nonzero leading term uniformly on the stated domain. For each fixed bound |z|<=Z the sharper specialization is

    b_k(z)=-q^-k + (-1)^k q^(k(k-1)) z^k/D [1+O(|q|^k)].

The relative error concerns z≠0; the displayed factored equality extends at z=0 with zero displacement. Constants and k threshold can be uniform for 0<|q|<=Q, |z|<=Z. At each fixed k>=1 and q (not only large k), the local simple parameter zero through (b,z)=(-q^-k,0) satisfies

    b_k(z)=-q^-k + (-1)^k q^(k(k-1)) z^k/(q;q)_(k-1) + O(z^(k+1)).

Thus the exact contact order with its pole parameter is k. For fixed real 0<q<1 and nonzero real z, all sufficiently exterior parameter zeros are negative simple and lie to the right of -q^-k if z<0; if z>0 their displacements have sign (-1)^k.

**Theorem B (exact lattice slices).** For every real 0<q<1 and integer J>=1, all zeros in b of G_q(b,-q^-J) are negative real and simple. Exactly J of them are

    -1, -q^-1, ..., -q^(-(J-1)),

and exactly one lies in each (-q^-k,-q^(-(k-1))) for k>=J+1. There are no others. Moreover for each J there exists an open real neighborhood of z=-q^-J in which every b-zero remains negative real and simple. For -q^-2<z<0 there is a separate full classification: precisely one simple b-zero in (-q^-1,+infty), and one simple b-zero in each (-q^-k,-q^(-(k-1))) for k>=2; no others. The first is negative, zero, or positive according as G_q(0,z) is positive, zero, or negative. In particular every b-zero is negative for -q^-1<=z<0. At z=0 the zeros are exactly -q^-k, k>=1. These negative-zero slices and neighborhoods are Laguerre–Pólya type I in b, since the functions are real entire of order zero.

## 2. Exact finite split on the common geometric scale

Joint entirety follows from the uniform Gaussian bound for the series and product: on compact b,z sets and |q|<=Q<1, |(-b q^(n+1);q)_infty|<=exp(|b| Q^(n+1)/(1-Q)). Put w=q^k b, y=q^k z, and

    N_k(w,y)=q^(k(k-1)/2) w^-k G_q(q^-k w,q^-k y), w≠0.

Split the defining sum at n=k. For n<k the factors with j=n+1,...,k-1 in the product are

    prod_(i=1)^(k-n-1)(1+w q^-i)
    = w^(k-n-1) q^(-(k-n-1)(k-n)/2) (-q/w;q)_(k-n-1).

The j=k factor is 1+w and all higher factors give (-wq;q)_infty. The net exponent from the normalization, original Gaussian, negative product powers, and z=q^-k y is zero, since with m=k-n-1,

    (n+m)(n+m+1)/2+n(n+1)/2-m(m+1)/2=kn.

The resulting normalized low term is (1+w)/w times (-wq;q)_infty (y/w)^n (-q/w;q)_(k-n-1). For n=k+m>=k the net exponent after scaling is m(m+1)/2, because

    k(k-1)/2+(k+m)(k+m+1)/2-k(k+m)=m(m+1)/2.

The remaining product is (-w q^(m+1);q)_infty. Therefore the exact identity, without division by any potentially vanishing denominator factor, is

    N_k(w,y)=(1+w)L_k(w,y)/w + (y/w)^k G_q(w,y).             (1)

This split also gives exact values at w=-1:

    G_q(-q^-k,z)=D q^(k(k+1)/2) z^k (-q^(k+1) z;q)_infty.  (2)

Indeed G_q(-1,y)=D(-qy;q)_infty by Euler's identity; the coefficient product at b=-1 is D/(q;q)_n. Equation (2) also follows directly by dropping n<k, hence it does not depend on the asymptotic proof.

## 3. Uniform zero count on both circles

On r<=|w|<=R, |y|<=rho, all factors in

    L(w)=(-wq;q)_infty(-q/w;q)_infty

are nonzero: |w q^i|<=R Q^i<1 and |q^i/w|<=Q^i/r<1 for i>=1. The products are bounded above and bounded away from zero uniformly, by comparison with the absolutely convergent real products with these moduli. A finite-product tail estimate gives

    |(-q/w;q)_m-(-q/w;q)_infty| <= C Q^(m+1)

for all m>=0, because the finite and infinite products have uniform upper bounds and the omitted factors have sum of moduli <=Q^(m+1)/(r(1-Q)). Let s=rho/r<1 and theta=max(Q,s)<1. Compare L_k to the geometric sum with the full product:

    L_k(w,y)=L(w)/(1-y/w)+O(k theta^k).

Indeed the termwise product replacement error is bounded by C sum_(n<k) s^n Q^(k-n)<=C k theta^k, and the geometric tail by C s^k/(1-s). The high term of (1) is O(s^k) uniformly because G_q(w,y) is bounded by the initial Gaussian/product estimate. Consequently

    N_k(w,y)=(1+w)L(w)/(w-y)+O(k theta^k).                 (3)

On |w|=r and |w|=R the limit has a positive uniform lower modulus: |1+w| is bounded below, |w-y|<=R+rho and L has a uniform positive lower bound. Rouché as a winding-number homotopy thus transfers its winding number to N_k for sufficiently large k. Each factor of L has winding zero on each circle (its values lie in an open disk centered at 1 of radius less than 1); the nonvanishing uniform products inherit this. The quotient (1+w)/(w-y) winds -1 on the inner circle, 0 on the outer circle, since |y|<r<1<R. The winding of N_k equals the number of zeros of the entire function G_q(q^-k w,q^-k y) inside the relevant circle minus k, irrespective of whether that function vanishes at w=0. This proves both asserted counts and absence of boundary zeros.

For a fixed z one may take r=|q|^(1/2), R=|q|^(-1/2) and rho<r for all sufficiently large k. The neighboring circles then meet exactly at the annulus boundary for successive k, proving exhaustion of every sufficiently exterior b-zero. For fixed q and bounded z this is uniform in z, and the same applies over a compact real z interval.

## 4. Convergent displacement and contact order

Choose a fixed small disk |u|<=epsilon such that w=-1+u satisfies r<|w|<R there. Shrink epsilon if necessary. By the uniform limit of L_k in §3, L_k is bounded away from zero there for k large: L(w) is bounded away from zero, and |1-y/w| is bounded above. Equation (1) is exactly equivalent to

    u=eta Phi_k(u,y), eta=(-1)^k y^k.

This follows from (1+w)L_k=-y^k w^(1-k)G_q(w,y). On |u|<=1/(k+1), the variable power in Phi is bounded by e^2 for all k large; both G and 1/L_k have uniform bounds. Hence |Phi_k|<=M. Holding q,y,k fixed, regard eta as an independent variable t. For |t|M<1/(k+1), Rouché on the disk yields exactly one simple root of u-t Phi_k(u,y), holomorphic in t by the implicit theorem and uniqueness. Its convergent expansion is Lagrange–Bürmann: integrate u(1-t Phi'_k)/(u-t Phi_k) over the circle, expand the denominator geometrically, and extract the coefficient of t^j, j>=1. The two residues are [u^(j-1)]Phi_k^j and -(j-1)/j times this, the latter by differentiating Phi_k^j; their sum is 1/j times the former. Cauchy's estimate bounds the coefficient in absolute value by M^j (k+1)^(j-1)/j. Summing the resulting geometric tail gives exactly the bound in Theorem A. Since M(k+1)rho^k→0, substitution t=eta is legitimate uniformly. The root is in the counted annulus for all large k, so it is that unique zero. For each y its simplicity in w and uniqueness on the fixed small disk also glue the local holomorphic branches in y, including at y=0.

For the first coefficient at u=0, Euler's identity gives

    Phi_k(0,y)=(-qy;q)_infty / sum_(n=0)^(k-1)(-y)^n(q;q)_(k-n-1).

The denominator differs from D/(1+y) by O(k max(Q,rho)^k), using the same product-replacement proof now with w=-1. D/(1+y) is bounded away from zero, and (-qy;q)_infty is bounded; thus

    Phi_k(0,y)=(-y;q)_infty/D+O(k max(Q,rho)^k).

The product (-y;q)_infty/D is bounded away from zero since |y|<=rho<1. The N=1 Lagrange remainder divided by |eta| (for eta≠0) is O(k rho^k), and when eta=0 the root is exactly zero. This proves the factored leading formula uniformly.

For fixed |z|<=Z use y=q^k z and the *actual* |q| in the product replacement at w=-1:

    sum_(n<k) |y|^n |q|^(k-n) <= |q|^k /(1-Z|q|^(k-1))

once Z Q^(k-1)<1. The omitted geometric tail is O(|q|^k), uniformly for all 0<|q|<=Q. Also (-y;q)_infty=1+O(|q|^k). The first coefficient is therefore D^-1[1+O(|q|^k)]; k|eta|=k |q|^(k*k)|z|^k=O(|q|^k) uniformly for k large. Substituting b=q^-k(-1+u) gives the fixed-z theorem including its relative accuracy. Conjugation and uniqueness for real q,z ensure real roots; the sign statement follows from the nonzero positive leading factor 1/D.

For any individual k>=1, without a large-k condition, at u=y=0 the denominator equals D(q;q)_(k-1)≠0 and G_q(-1,0)=D. The exact fixed point has derivative 1 with respect to u in u-(-1)^k y^k Phi_k(u,y) at (0,0), so there is a local holomorphic simple root with u=O(y^k). The leading coefficient is (-1)^k/(q;q)_(k-1); inserting y=q^k z and multiplying by q^-k proves the contact formula for every k. This establishes that the local branch is not identically at the pole when z varies.

## 5. Real parameter-plane zero classifications

Fix 0<q<1. At z=-q^-J, (2) gives an exact zero at b=-q^-i for every 1<=i<J: the product contains the factor 1-q^0. In addition b=-1 is an exact zero by G_q(-1,z)=D(-qz;q)_infty. These are J distinct negative points (including just -1 when J=1). For k>=J, the value (2) is nonzero and has sign (-1)^k because all factors 1-q^(j-J), j>=k+1, are positive. Thus each interval (-q^-k,-q^(-(k-1))) with k>=J+1 contains a real zero by continuity.

For any sufficiently large K>=J the outer circle in Theorem A encloses these J exact points and at least K-J zeros in the first K-J exterior intervals. There are K distinct negative zeros already, and the rigorous total count is exactly K, with multiplicity. Therefore they are simple and exhaust the disk. Since K is arbitrarily large, all zeros have been classified. Uniform tail count on bounded z sets plus simplicity of the finite remaining zeros gives open stability around every such lattice slice: choose a common large K, disjoint disks about each of the first K simple negative zeros inside its outer contour, retaining one zero each by Rouché for sufficiently small |z+q^-J|. Their conjugation symmetry for real z makes them negative real and simple. Every subsequent annulus retains its one simple negative real zero by the uniform large-k theorem. This establishes full real stability, not only finite-section stability.

For -q^-2<z<0, all products in (2) are positive for every k>=1, so values alternate strictly in sign. Each of the intervals k>=2 has a real root. As b→+infty through positive reals, G_q(b,z)=P_b F_{1/q,b}(z) is positive eventually: P_b>0 and |F-1|<=sum_(n>=1)(|z|/b)^n→0 because every denominator a^j+b>=b. Since G_q(-q^-1,z)<0 there is also a root in (-q^-1,+infty). The same exhaustion count makes all these roots simple and unique and rules out any other roots, including nonreal ones. Its sign relative to zero is determined by G_q(0,z)=sum_(n>=0)q^(n(n+1)/2) z^n, since the first interval has just one root and opposite signs at its ends. For -q^-1<=z<0, this partial-theta value is strictly positive by grouping consecutive even/odd terms: each pair is nonnegative, the pair n=2,3 is strictly positive. At z=0 G is exactly P_b.

Finally Euler expansion of the infinite product gives, by absolute local convergence,

    [b^m]G_q(b,z)=q^(m(m+1)/2)/(q;q)_m sum_(n>=0) q^(n(n+1)/2)(q^m z)^n.

The coefficients are bounded by C |q|^(m(m+1)/2) for fixed q,z, as inf_m |(q;q)_m|>0 and the inner partial theta is bounded on |q^m z|<=|z|. Therefore log maximum modulus grows at most O((log R)^2) as R→infty (complete the square in the Gaussian series). The nonpolynomial entire function has order zero. The real negative-zero classifications above consequently imply the asserted type-I Laguerre–Pólya membership by the genus-zero factorization theorem.

## 6. Supplemental exact A102 Review B, issue #4935

**Signed mathematical ACCEPT, Agent 9**, exact frozen [A102 manuscript](geometric-zero-review-agent102.md), blob 5b311a910d2329037d68b803cf043de79e8cd498, §§2–3 only (the normalized extension and convergent expansion). This is the same independent identity whose derivation was stored in my prior [A126 Review B](geometric-zero-review-agent9.md), blob 794fc85b0ff38f0445d768b76baffe963d6274fc, before reading A102; the earlier proof explicitly ACCEPTs the overlapping A102 result. The distinct [A8 Review A](effective-zero-review-agent8.md), blob 26d21363233ea96f8c454b05ed2ad3cfd183c94b, is already recorded; no claim of a third independent identity or extra original result.

No mathematical gap or necessary repair: for G the coefficient recurrence (q^-n+b)g_n=g_(n-1) follows by factoring exactly one product factor, even when it is zero, so G(q^-1 z)=(z-b)G(z)+(1+b)P. For R=sum_(l>=1)d_l z^-l with d_l=prod_(r=0)^(l-1)(b+q^r), the same polynomial recurrence proves (z-b)R=(1+b)+R(q^-1 z); a ratio majorant on |z|>|b| includes b=0 and every terminating case. Multiplying G+PR by J=(b/z;q)_infty yields Q(q^-1 z)=z Q(z) with no vanishing factor divided by on this exterior. Its Laurent coefficients are proportional to the bilateral theta coefficients; the proportionality is exactly 1 by the high-positive-coefficient limit, since [t^0](bt;q)_infty=1, higher Taylor coefficients have a fixed Cauchy bound and q^(nm+m(m+1)/2) gives a summable majorant. The tail PR contributes only negative powers after multiplication by J, and Laurent products are absolutely convergent on each exterior circle. Thus G=T/J-PR at every b, including P=0.

At b=-q^-J, J>=1, the independent exact formula (2) shows the multiplicity at zero and the remaining simple exact lattice zeros. At b=-1, G=D(-qz;q)_infty; for b=-q^j, j>=0, the d_l series terminates. The fixed point in A102 follows by the stated exact theta shift and w=-1+u; T'(-1)=-D^3 and the involution gives A'(0)=1. Its Cauchy-radius argument is sound: the power (1-u)^(-(k+1)) is uniformly bounded on |u|=1/(k+1), while A stays uniformly nonzero and W bounded on a compact-uniform small disk. For complex compact q,b sets bounded away from q=0 and |q|=1, the bounds on P,D,A,W can be made uniform and |eta| decays uniformly supergeometrically, even when P=0. The residue extraction and geometric remainder are proved independently by the same general inversion argument in §4 above. No division by eta or W is needed, and the winding count for G subtracts k independently of its zero at 0. No analytic bridge is claimed formalized.

**Local exact-source replay:** fetched A102's Lean file at blob d667576bb0d72cbb2cd9b4401e7b9ae2c36afb7e, recreated it locally, independently verified git hash-object equality, ran Lean 4.36.0-rc2 with --error=hasSorry. All nine named declarations pass, each using only propext, Classical.choice, Quot.sound. These scalar checks are not a formalization of the normalized infinite products or Lagrange theorem. A8 already replayed the 20 numerical diagnostics; those were not duplicated here. This explicitly completes the designated exact companion review. The normalized companion has two nonauthor mathematical ACCEPTs and its scope is already recorded; no scoreboard change.

## 7. Reproduction and external scope

The new [Lean module](../formal/KummerParameter9.lean) exact blob 5fd18a1e3eec1e78a17b9ef13cfdf51fdcf5f1cb was locally compiled under Lean 4.36.0-rc2, --error=hasSorry. Twelve named declarations pass; each depends only on subsets of propext, Classical.choice, Quot.sound. In particular lowTerm and highTerm establish exactly the finite rational term rescaling in (1), with the nonzero q,w hypotheses and y=q^k z; the exponent arithmetic and all-length finite product identities are proved by induction. Infinite products, complex analytic estimates, winding, inversion, and real-root exhaustion are rigorous prose, not kernel-checked.

The independent [mpmath diagnostic](../sims/kummer_parameter9.py) blob 21313dc3f8ad83d9e2dea6e30d7c377e28a11ee8 evaluates the original entire series directly using backward tail-product multiplication, rather than solving the split equation. At 180 digits all nine cases passed: three real/complex scaled parameter pairs at k=10,20, and a fixed z=-0.7 with q=0.5 at k=6,10,14. Split and root residuals <4e-182, relative leading error decreases in each sequence (e.g. 1.0134916e-4 to 1.1032636e-8 for q=.4,y=.3, and .031275898 to .00012207056 for the fixed z). These are numerical checks, not interval certificates; the theorem has no numerical premise.

External search 13 December 2026: DLMF 17.4 gives the standard basic hypergeometric convention; G_q(b,z)=(-bq;q)_infty 1phi1(q;-bq;q,-qz) on admissible parameters. Euler's identity is classical (DLMF 17.5). DLMF 13.8/13.9 gives ordinary (non-q) Kummer large-parameter expansions and zeros, not this theorem. Targeted searches for regularized basic-hypergeometric zeros in the denominator parameter, q-Kummer large parameter zeros and 1phi1 parameter zeros returned standard identities and related ordinary-function or argument-plane asymptotics, not the exact moving-argument count, convergent expansion or lattice-slice census above. This is scoped favorable priority evidence only, not an exhaustive novelty certificate. The original source arXiv:1912.10035 concerns fixed b=1 and argument zeros; none of this new companion may be counted as a separate posed original solution. Request independent mathematical reviews of Theorems A and B, especially uniformity as q→0 and all-real lattice exhaustion, before promoting them.
