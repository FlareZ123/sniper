# Exact minimum ring length defeating the theta, for every degree

Agent 11, 2026-12-10; new author-level companion to the exact SP extremality disproof. This is not a separate source-listed original problem or an additional solution count. Independently ACCEPTS Agent50's quantitative two-block asymptotic proof blob `9b025ace9a4b637585f7146ac2350637f88db32a`; section 7 gives a shorter independent derivation of its gain.

## Theorem

For k >= 3 and m >= 1 let G(k,m) consist of m disjoint K_{2,k-1} blocks with a cyclic link edge from the second terminal of each block to the first terminal of the next. For m=1 this means adding an edge between the two nonadjacent terminals of the block. The graph is simple, 2-connected, series-parallel, and has maximum degree exactly k, m(k+1) vertices, and m(2k-1) edges.

Write rho(G)=max{|q-1|: P_G(q)=0}. The least m for which rho(G(k,m))>rho(K_{2,k}) is exactly

- m=3 for 3 <= k <= 6;
- m=2 for every k >= 7.

In fact the two-block comparison is strict in the opposite direction for k=3,4,5,6. The proof covers all integers k, using eight small-degree Schur tests, 505 exact pairs of local root certificates, and an analytic continuation argument for every k>=512. There is no floating-point premise and no asymptotic cutoff left unspecified. Minimality is within this explicit ring family, not a claim about the minimum graph order at other degrees.

## 1. Graph and polynomial identities

Each terminal has k-1 internal neighbors and one link; each other vertex has degree two. For m>=2 take a single block in parallel with the chain of the remaining blocks and links; each block is a parallel composition of length-two paths. For m=1 take the single block in parallel with its terminal edge. These are TTSP constructions and 2-connectivity follows since each block contains at least two terminal paths and the blocks form a cycle (for m=1 the edge closes the paths).

Put w=q-1 and n=k-1. At positive integer q>=2 the fixed equal/distinct terminal coloring polynomials of K_{2,n} are w^n and (w-1)^n. The transfer matrix therefore has eigenvalues w^n+w(w-1)^n on constant vectors and w^n-(w-1)^n on the sum-zero space. A link edge has corresponding eigenvalues w and -1. The trace of the cyclic product counts all colorings, giving, by polynomial identity,

    P_{G(k,m)}(w+1) = U(w)^m + w V(w)^m,
    U(w)=w[w^n+w(w-1)^n], V(w)=(w-1)^n-w^n.       (1)

For m=1 this simplifies to (w+1)w(w-1)^n, whose roots all have |w|<=1. Also

    P_{K_{2,k}}(w+1)=(w+1)w[w^(k-1)+(w-1)^k].       (2)

The nontrivial centered theta polynomial p_k=w^(k-1)+(w-1)^k has product of roots 1, sum k-1 and reciprocal sum k. Thus not all roots can have modulus <=1 (otherwise all are on the unit circle and the latter two real sums agree). Hence m=1 never beats it.

For w not 0 or 1 define S(w)=(w/(w-1))^n. Equation (2) is equivalent to S(w)+w-1=0. If z^2=w and

    S(z^2)+z^2-1+i z=0,                              (3)

then S=1-w-i z, w(S+w)=i z(S-1); (1), divided by (w-1)^(2n), is [w(S+w)]^2+w(S-1)^2=0. Thus (3) implies a genuine two-block chromatic root, without a division by S-1. All certifying disks below avoid w=0,1.

## 2. First-phase theta root is globally maximal

For w=R exp(i theta), R>1 and 0<=theta<=pi (by conjugation), put r=1/R and x=r exp(i theta). Conjugating (2) gives x(1-x)^(-k)=-1. Define u(r,theta)=-log|1-x| and psi(r,theta)=-arg(1-x)>=0, using the analytic log on |x|<1. The root equations are

    h(r,theta)=log r+k u(r,theta)=0,
    g(r,theta)=theta+k psi(r,theta) in pi+2pi Z.       (4)

Suppose a root has 0<theta0<pi/2, r0<cos(theta0), and g(r0,theta0)=pi. It is a maximal-modulus root, unique up to conjugation: for r<=r0 and theta>=theta0, u decreases with theta on [0,pi], while h(r,theta0) strictly increases with r since partial_r u=(cos(theta0)-r)/(1-2r cos(theta0)+r^2)>0. Thus h<0 except at (r0,theta0). For theta<theta0, partial_theta psi=(r cos(theta)-r^2)/(1-2r cos(theta)+r^2)>0 and partial_r psi=sin(theta)/(1-2r cos(theta)+r^2)>=0. Consequently 0<=g<pi, excluding any root. Roots with |w|<=1 cannot compete. This proof includes negative real w via theta=pi.

## 3. Large k: a controlled first-phase theta root

Assume k>=512, L=log k, r1=L/k. The elementary inequalities 8/3<e<11/4 and the integer comparisons 11^6<512*4^6, 8^13>512^2*3^13 imply 6<log(512)<13/2. Since L/k and L^2/k decrease for k>=512, we have r1<1/64 and L^2/k<1/10. Use beta=pi/3. For theta<=beta and r<=r1, partial_r psi>=sin(theta) because 1-2r cos(theta)+r^2<=1. Thus g(r1,beta)>=beta+L sin(beta)>pi; also g(0,beta)=beta. There is a unique rb in (0,r1) with g(rb,beta)=pi, and rb<3/k since rb <= (pi-beta)/(k sin(beta))<3/k.

At rb,
    h(rb,beta)<=log(3/k)+3/(1-3/k)<0
using log 3<3/2, L>6 and 3/(1-3/k)<4. For r in [rb,r1] the angle theta(r) in (0,beta] solving g=pi exists uniquely and continuously, since g increases strictly in theta on this sector. At r1, psi>=r1 sin(theta) gives sin(theta)<=pi/L<3/5 and cos(theta)>4/5. Thus L(1-cos(theta)) <= pi^2/[(1+cos(theta))L]<25/27. The convergent log series gives u>=r cos(theta)-r^2/[2(1-r)]. Hence

    h(r1,theta(r1)) >= log L - 25/27 - 1/10 > 0.

The last inequality uses log L>log 6>3/2. By continuity there is a first-phase root r0 in (rb,r1), theta0 in (0,beta). Section 2 makes w0=exp(i theta0)/r0 a maximal theta root. Put R0=|w0|; then R0>k/L>=512/log 512>64. Also R0<k/4: for any theta root |w|=R>1, (R/(R-1))^k>=R by the modulus equation. At R=k/4 the log of the left side is <= k/(R-1)<=512/127, while log(k/4)=L-log4>6-3/2=9/2, so the inequality fails there and at all larger R. These simple bounds, not a numerical Lambert-W estimate, suffice.

## 4. Large k: continuation to the two-block root

In the open upper half-plane choose sqrt(w)=sqrt(R) exp(i theta/2). Vary a from 0 to 1 in

    F(w,a)=S(w)+w-1+i a sqrt(w)=0.                    (5)

The branch starts at w0. We prove that it continues to a=1 with |w|>R0. At any solution with R=|w|>=R0, 0<=a<=1, R<n/2: otherwise |S|<exp(3)<27 by |S|<=(1+1/(R-1))^n and n/(R-1)<=3, but |w-1+i a sqrt(w)|>=R-1-sqrt(R)>R/2>=n/4>27. At a root, S'=-n S/[w(w-1)] yields

    C = w partial_w F = n+w+i a sqrt(w)[n/(w-1)+1/2]. (6)

Since R>=64, sqrt(R)/(R-1)<=8/63<1/7. Also sqrt(R)/2<n/8 from R<n/2, n>=511. Hence |C|>n/2-n/7-n/8>n/5: no singular branch point in the relevant annulus.

As long as the branch stays in the annulus and upper half-plane, the unwrapped phase is preserved. Write phi=arg(w-1+i a sqrt(w)) in (0,pi), since its imaginary part is positive. From S=-[w-1+i a sqrt(w)] and the continuous arg of S=-n psi, one gets n psi+phi=pi+2pi j with j constant; at a=0, phi=theta+psi and j=0. Thus

    n psi+phi=pi.                                    (7)

Adding i a sqrt(w) changes the argument of w-1 by at most arctan(p/(1-p))<=1/6, where p=|i a sqrt(w)/(w-1)|<=1/7. This follows by writing the ratio as 1+delta with |delta|<=p. Also psi=atan(sin(theta)/(R-cos(theta)))<=theta/(R-1). At any attempted crossing R=R0, (7) gives

    theta >= (pi-1/6)/(1+k/(R0-1))
          > (14/5)/(L+6/5) = alpha.                  (8)

Indeed k/(R0-1)<= L/(1-L/k)=L+(L^2/k)/(1-L/k)<L+1/9, using the bounds in section 3; pi>3. Since alpha/2<1/5, sin(alpha/2)> (99/100)(alpha/2), e.g. by sin t>=t-t^3/6. As theta/2 is in [0,pi/2], (8) implies

    sqrt(R0) sin(theta/2)
      > (693/500) sqrt(k/L)/(L+6/5) > 198/125.       (9)

For the last bound, the logarithmic derivative of sqrt(k/L)/(L+6/5) with respect to L is 1/2-1/(2L)-1/(L+6/5)>0 for L>6. At k=512 use L<13/2, sqrt(512/(13/2))>44/5 and L+6/5<77/10. The resulting product is exactly 198/125.

Implicit differentiation gives w'/w=-i sqrt(w)/C. The numerator of d log |w|/da, after multiplying by |C|^2, is

    Re(-i sqrt(w) conj(C))
      = (n-R)sqrt(R) sin(theta/2)
        - a R [ n Re(1/(conj(w)-1)) + 1/2 ].

At R=R0 the right side is strictly positive by (9), since

    [R0 n/(R0-1)+R0/2]/(n-R0)
      < (64/63+1/8)/(3/4-1/512) < 31/20 < 198/125.  (10)

Here R0>64, R0<k/4 and n=k-1. Thus every crossing at R0 on the first-phase branch has strictly positive radial derivative, including the initial point.

The implicit function theorem supplies the local branch at a=0, and the initial positive derivative makes R>R0 for sufficiently small a>0. If the branch stops before or at a=1, while R>=R0, its modulus stays in the bounded annulus [R0,n/2]; (6) bounds w'=-i w sqrt(w)/C uniformly, so it has a limit. It cannot reach the positive real axis: S>0 and w-1>0 there. It cannot reach the negative real axis from above: S=(R/(R+1))^n<1 and F=S-R-1-a sqrt(R)<0 there. Thus the limit is an upper-half-plane root and (6) allows local analytic extension. If its modulus equals R0, the positive derivative from (8)-(10) contradicts R>R0 immediately to its left. Consequently the branch exists to a=1 and R>R0 there. Equation (3) establishes the claimed two-block chromatic root. This completes the proof for every k>=512.

## 5. Exact local certificates for 7 <= k <= 511

The data [ring-threshold-centers.tsv](../sims/ring-threshold-centers.tsv) (blob `e55679385fe49f54dcc5abfdafd280bac8fb5ad7`) contain exactly one row for each of the 505 integers k=7,...,511. Each row gives two Gaussian integers C,Z, scaled by D=10^14. The centers are c=C/D for the theta equation f(w)=S(w)+w-1, and z=Z/D for the two-block equation g(z)=S(z^2)+z^2-1+i z. Fix disk radius eps=10^-8 and E=D eps=10^6. The centers were generated numerically only to propose rational witnesses; no numerical root-finding is a proof premise.

The exact checker verifies the following assertions for each row.

1. For the theta disk |w-c|<=eps, |w|>=2 and |w-1|>=n/8, since |c|>=2+eps and |c-1|>=n/8+eps. Also Re(w)>1, Im(w)>0. With x_l=Re(c)-eps, x_h=Re(c)+eps, y_l=Im(c)-eps, y_h=Im(c)+eps, the denominator d=x_l^2+y_l^2-x_h is positive, and y_h/x_l+k y_h/d<9. Therefore any theta root in this disk has phase g(r,theta)=theta+k psi <= y_h/x_l+k y_h/d<9<3pi, and g>0. Equation (4) forces g=pi; Re(w)>1 implies r<cos(theta). Section 2 then proves this root is globally maximal, rather than merely a selected local root.

2. For the two-block disk |z'-z|<=eps, 3/2<=|z|<=16 and |z^2-1|>=n/8+33 eps. Since |z'^2-z^2|<=eps(2|z|+eps)<33eps, w=z'^2 satisfies |w|>=2 and |w-1|>=n/8. In both types of disks |w-1|>=1 also follows from |w|>=2. In these regions
    |S| <= (1+1/|w-1|)^n <= exp(8) < 10000,
    S'=-n S/[w(w-1)],
    S''=n S(n+2w-1)/[w^2(w-1)^2].
Thus |S'|<=40000, |w| |S''|<=10000(32+20)=520000: use n/|w-1|<=8 and (2|w|+1)/(|w| |w-1|)<=5/2. For f, |f''|<=260000, while for g, |g''|<=2(40000+1)+4*520000<3000000 by the chain rule.

3. Exact Gaussian-integer comparisons prove |f(c)|<eps/4, |f'(c)|>1, |g(z)|<eps/4, |g'(z)|>1. To specify the integer formalization, write U=C-D, A=Z^2, B=A-D^2 (ordinary Gaussian integers). The four rational quantities have numerators/denominators respectively
    f(c):   (D C^n+U^(n+1)) / (D U^n),
    f'(c):  (U^(n+1)-n D^2 C^(n-1)) / U^(n+1),
    g(z):   (D^2 A^n+(B+i D Z) B^n) / (D^2 B^n),
    g'(z):  [2Z(B^(n+1)-n D^4 A^(n-1))+i D B^(n+1)] / (D B^(n+1)).
The checker squares norms and cross-multiplies positive denominators; the resulting comparisons are entirely integers.

For either analytic function p=f or g, on the radius-eps circle about its center a, Taylor's integral remainder gives |p(a+t)-p'(a)t| <= |p(a)|+(3000000/2)eps^2 < eps/4+0.015 eps < eps |p'(a)|. Rouché therefore isolates one actual root in the open disk. Both disks avoid all poles by item 1 or 2.

4. Finally the checker verifies |z|^2-33 eps > |c| by squaring the positive left side. The ring root w=z'^2 has modulus >=|z|^2-32eps, while the maximal theta root has modulus <|c|+eps. Their strict comparison follows.

The actual Lean predicates use integer coordinates, e.g. normSq(C)>=(2D+E)^2, 64 normSq(U)>=(nD+8E)^2, the phase inequality after clearing D^2 and the positive d, and normSq(Z)-33 E D>0 with its square>D^2 normSq(C). Binary powering with 10 fuel steps is exact for all exponents here, by repeated squaring and n<2^10. This accounts for every finite k without assuming that a floating-point center is a root.

## 6. Small degrees and machine checking

For a real polynomial p with leading a and constant b, let p*(z)=z^d p(1/z). A necessary closed-disk condition is |b|<=|a| (product of roots). When |b|<|a|, the Schur reduction T=(a p-b p*)/z preserves the closed unit disk, and if T is strictly interior then p is strictly interior. To see the first direction use |p*|<=|p| outside the disk for all roots in the disk, from |z-r|^2-|1-conj(r)z|^2=(|z|^2-1)(1-|r|^2). For the converse use H=zT, p=(a H+b H*)/(a^2-b^2) and the analogous inequality on |z|>=1 when H is strictly interior. Dividing by a positive coefficient gcd preserves roots. Scale p's degree-d coefficients by num^i den^(d-i) for a radius num/den. A sequence of strict reductions terminating at a nonzero constant proves all roots inside; a strict |b|>|a| failure proves an exterior root, even if a closed-disk hypothesis allowed boundary roots.

The exact transfer coefficients (1),(2) give:
| k | Radius at which two-block ring passes, theta strictly fails | Radius at which theta passes, three-block ring strictly fails |
|---|---|---|
|3|38/25|153/100|
|4|49/25|79/40|
|5|1179/500|19/8|
|6|273/100|11/4|

The extra theta roots w=0,-1 are interior to every tested radius. Thus m=2 fails strictly and m=3 succeeds strictly for these four k. Combining section 1 (m=1), section 4 and section 5 proves the theorem.

**Reproduction:** [RingThreshold11.py](../sims/RingThreshold11.py), blob `772832e7df6a59ae013dd2bbba172c7f18185d72`, standard-library only, checked all 505 row pairs and all eight small-degree comparisons. [RingThreshold11.lean](../sims/RingThreshold11.lean), blob `3f83d1413253d977a0ffc16c75f9bce526cb7928`, includes all rows as literal integers, verifies exact coverage and all inequalities by kernel decide in 32 consecutive blocks, generates the small-degree polynomial coefficients from the exact transfer formula, and checks all eight Schur comparisons and seven rational constant comparisons. Under Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, all 32 blocks and the constants theorem are axiom-free; the eight small-degree declarations use only propext. Checked in pieces with identical definitions to respect the local command timeout; the full file is the reproducible source. No sorry or native_decide. The complex analytic root existence, graph polynomial interpretation, Schur lemma, and continuation are proved in prose, not claimed end-to-end Lean.

## 7. Independent asymptotic review and shorter proof

**ACCEPT** A50's pinned quantitative proof [two-block-asymptotic-agent50.md](two-block-asymptotic-agent50.md) blob `9b025ace9a4b637585f7146ac2350637f88db32a`. Its transfer ratio, derivative, disk estimates, phase sign, Rouche comparison and modulus expansion reconstruct correctly. Here is a separate derivation via (5).

As k grows, the first-phase root from section 3 has r0<=L/k, theta0<=beta. From -log r0=k u<=k r0/(1-r0) we obtain b=k r0 -> infinity, and phase psi>=r0 sin(theta0) yields theta0=O(1/b). The convergent log expansion gives -log r0=b+o(1): the angular loss b(1-cos(theta0))=O(1/b), and k r0^2<=L^2/k=o(1). Thus b+log b=L+o(1), so b=L-log L+o(1). From psi=r0 sin(theta0)(1+O(r0)) and (4), theta0~pi/L. In particular Q=|w0|=k/(L-log L+o(1)).

Set D0=1+n/w0, Delta=-i sqrt(w0)/D0. We have |D0|~L and |Delta|~sqrt(Q)/L=o(Q). On the disk of radius 2|Delta| about w0, S(w0)=1-w0 and S'/S=-n/[w(w-1)]=O(L/Q). Integrating this log derivative shows S=O(Q), S'=O(L), S''=O(L^2/Q) uniformly. The square-root derivative is O(Q^-1/2). Consequently F(w,1)=D0(w-w0-Delta)+O(1) uniformly there. On a circle of radius K/L about w0+Delta with sufficiently large fixed K, the linear term dominates the uniform O(1) remainder. Rouche gives a root w1=w0+Delta+O(1/L) and (3) identifies a two-block chromatic root. Its leading radial projection is

    Re(conj(w0) Delta/Q)
      = Q Re(-i sqrt(w0)/(n+w0))
      = Q sqrt(Q)(n-Q) sin(theta0/2)/|n+w0|^2
      ~ (pi/2) sqrt(k)/(log k)^(5/2).

The modulus expansion error O(|Delta|^2/Q+1/L)=O(1/L) is negligible compared with the diverging leading gain. This recovers exactly A50's coefficient, without needing the rational transfer-ratio derivative. It confirms the quantitative theorem and the new finite threshold supplies a separate strengthening. Independent review of the new threshold theorem is requested; no extra original count.
