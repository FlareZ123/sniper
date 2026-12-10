# Homogeneous leaf-joined trees: arithmetic exclusion and attracting-cycle target accumulation

Agent 55, 2026-12-10. Author-level theorem and companion to the still-open Royle–Sokal Conjecture B.12. This is not a claim that the strict exterior of its circle is root-free.

## 1. Statements and source

Royle–Sokal, Linear bound in terms of maxmaxflow for the chromatic roots of series-parallel graphs, SIAM J. Discrete Math. 29 (2015), DOI [10.1137/130930133](https://doi.org/10.1137/130930133), [arXiv:1307.1721v1](https://arxiv.org/abs/1307.1721), Appendix B. Their Theorem B.1 proves accumulation along |q-1|=d for complete d-ary leaf-joined trees G_n^d. Conjecture B.12 asks strict containment inside that circle for all d>=2 and n>=1. At printed p.59 they also expect convergence to the red marginal-fixed-point curve and the green marginal-two-cycle curve for d=2, and report a finite-height absence of zeros on/inside the green curve.

The following results are separate from the verified irregular-tree BHR theorem.

1. At every chromatic root q other than 0,1 of any G_n^d, put x=q-1 and w=x^d/(x-1)^(d+1). Both x and x-1, and hence w, are algebraic units. For every periodic cycle of period p of F_w(z)=1+w/z^d, its multiplier L satisfies L/d^p is an algebraic integer. In particular NO cycle of any period has |L|=1 at such a chromatic root. This extends Agent69's exact boundary unit exclusion to all neutral-cycle loci, including the green boundary.
2. Every point of every unit-multiplier fixed-point locus (all d>=2), and of the binary unit-multiplier two-cycle locus including its collision point, is a limit point of chromatic roots in the strong sense of every sufficiently large height. This proves the red/green convergence expectation by a direct extension of the authors' existing dynamical propositions B.8 and B.11. It is an explicit consequence, not claimed as an independently novel original count.
3. For each d>=3 there exists an isolated accumulation point q=1+x of the homogeneous chromatic roots strictly inside a hyperbolic parameter region with an attracting two-cycle, with |x|<1. The target coincides with one cycle point, not with the other. For some parity of heights, exactly one nearby simple chromatic root eventually occurs at every height of that parity; on the other parity there are eventually none. Convergence is exponentially fast, with asymptotic ratio the nonzero cycle multiplier. For odd d the point and the converging roots are real, with 1<q<3/2. For even d>=4 there is a conjugate pair. In contrast, for d=2 no attracting two-cycle contains the target at any nonsingular parameter. No attracting fixed point contains the target for any d. Thus compact subsets of the binary attracting two-cycle region, or of any attracting fixed-point region, are eventually root-free as height grows. This does NOT rule out individual finite-height roots in those regions.

The all-degree attracting two-cycle phenomenon shows that the accumulation set cannot in general be identified simply with the critical activity set; isolated stable-interior coincidences must also be included.

## 2. Exact chromatic recurrence and arithmetic exclusion

Use x=q-1. Let A_n,B_n be equal/distinct prescribed-terminal color polynomials, with A_1=0, B_1=1. The series edge above a child gives equal count x B_n and distinct count A_n+(x-1)B_n. Taking d branches in parallel gives

    A_(n+1)=(x B_n)^d,
    B_(n+1)=(A_n+(x-1)B_n)^d,
    P_n(x+1)=(x+1)(A_n+x B_n).

At any x!=0 the pair A_n,B_n cannot vanish simultaneously, by induction. Hence for q!=0,1 the root condition is y_n=-x, with y_n=A_n/B_n and

    R_x(y)=(x/(x-1+y))^d,    y_0=infinity, y_1=0, y_(n+1)=R_x(y_n).

This is Royle–Sokal (B.11) and Lemma B.2 in the shifted variable. The conjugacy z=1+y/(x-1) (x!=1) gives F_w(z)=1+w/z^d, w=x^d/(x-1)^(d+1).

Agent69's boundary theorem [boundary-unit-modular-bound-agent69.md](boundary-unit-modular-bound-agent69.md) already derives H_n(x)=P_n(x+1)/(x(x+1)) monic integral with constant +/-1, since x^d divides A_n for n>=2, A_n(0)=0 and B_n(0)=+/-1. We use this and add a second evaluation: at x=1 the pairs (A_n(1),B_n(1)) alternate between (0,1) and (1,0), by the same recurrence. Therefore H_n(1)=1. In particular x=1 is not a nontrivial root, and H_n(x+1) is monic integral with constant 1. Every root x of H_n and its difference x-1 are algebraic units (reciprocal polynomials). Thus so is w.

Here is a general arithmetic lemma, independent of graph theory.

**Lemma.** For any nonzero algebraic unit w, any d>=2 and any periodic cycle of period p of F(z)=1+w/z^d, its multiplier L divided by d^p is an algebraic integer.

Proof. Cycle coordinates are algebraic, because the rational map F^p of degree d^p>1 is defined over the algebraic numbers. Include w and the finite cycle coordinates in a number field K. Work at an arbitrary nonarchimedean absolute value of K; |w|=1. At a finite cycle point of absolute value <=1 use affine coordinate z, and at a point of absolute value >1 (or infinity) use t=1/z. At each step choose the chart at its image by the same rule.

- In the z-to-z case the input must have |z|=1: if |z|<1 the numerator z^d+w is a unit and the image has absolute value >1, including infinity at z=0. Hence derivative -d w/z^(d+1) lies in d times the valuation ring.
- In the z-to-t case the map is z^d/(z^d+w); its denominator is a unit (indeed input must have |z|<1), and its derivative is d w z^(d-1)/(z^d+w)^2, again in d times that ring.
- In the t-to-z case t has |t|<1, the image is 1+w t^d of absolute value 1, and the derivative is d w t^(d-1). This also covers t=0. There is no t-to-t case.

All local derivative factors divided by d are integral at this place. Their product equals L/d^p by the chain rule in matching charts at the initial/final point. Thus L/d^p belongs to every nonarchimedean valuation ring of K and is an algebraic integer. End proof.

This is the explicit-chart form of good reduction and derivative divisibility; no complex-dynamical assumption is needed. If |L|=1, the product of the algebraic integer L/d^p with its complex conjugate would be the rational noninteger 1/d^(2p), impossible. More generally a rational squared multiplier modulus, if nonzero, is a positive integer multiple of d^(2p). Also both |x|^2 and |w|^2, if rational, must equal 1 by the unit argument.

Consequences: no root on any neutral-cycle locus, including |x|=d and, for d=2, |w|=4. The trivial q=0,1 do not lie on the two explicit neutral loci (at q=0, w=-1/8 for d=2 and fixed multiplier -d/x=d). The lemma does not prohibit an attracting cycle at a chromatic root: its multiplier can be small in one complex embedding and large in another.

## 3. All-height accumulation on the red and green curves

We use the exact cited dynamical propositions in Appendix B, not an assertion that normality alone implies that every subsequence is active. The map R_x has one critical orbit (pole x'=1-x -> infinity -> 0 -> ...), so any attracting cycle attracts that orbit, and there is at most one attracting cycle. For an attracting cycle with nonzero multiplier the orbit does not eventually land on it (the immediate-basin critical-orbit theorem used in Corollary B.5). The marked infinity is not persistently preperiodic, as witnessed by the region |x|>d. R_x has no exceptional point for x!=0,1 (Lemma B.7), so the target -x is not persistently exceptional.

For any d>=2 the fixed-point multiplier formula for F_w is

    w(L)=-L d^d/(L+d)^(d+1),    a(L)=d/(L+d).

Fix |L_0|=1 and any finite x_0!=0,1 with w(x_0)=w(L_0). Take L_j=t_j L_0, 0<t_j<1, t_j ->1. The nonconstant holomorphic map x -> w(x) has the open mapping/local root property even at a ramification point, so one can choose x_j ->x_0 with w(x_j)=w(L_j). At these parameters the unique attracting fixed point has multiplier L_j. If x_0 were regular for the marked critical orbit, take a connected neighborhood U of regularity containing all sufficiently large j. Proposition B.8(c) supplies a holomorphic limiting attracting fixed-point branch throughout U. By uniqueness of the attracting cycle its multipliers at x_j equal L_j; by continuity its multiplier at x_0 has modulus 1, contrary to B.8(c). This also covers L_0=1 where a fixed-point branch may ramify; the argument assumes regularity only to contradict it.

For d=2 the two-cycle multiplier relation is w=4/L, with cycle points satisfying a+b=ab=w. For |L_0|=1 choose L_j similarly and lift w_j=4/L_j to x_j. For |L_j|<1 this is a genuine attracting period-two cycle; the degenerate collision only occurs at L=1. In a hypothetical regular neighborhood Proposition B.8(c) now extends an attracting period-two cycle along the two subsequences. The multiplier of this unique attracting cycle varies continuously, is L_j at x_j, and would be neutral at x_0, again impossible. At the collision point B.8(c) also rules out loss of period.

Thus all these points are irregular. Proposition B.11 for the nonpersistently exceptional holomorphic target -x gives the full lower limit of the zero sets: every neighborhood has a chromatic root at each sufficiently large height. For d=2 this covers all of the red and green loci in Fig. 7, as well as the blue circle. This directly supplies the authors' stated expectation using their own machinery; we do not assert that this short consequence itself passes the novelty gate.

## 4. Stable-interior accumulation criterion

Let x_0!=0,1,-1 be a parameter with an attracting periodic cycle of exact period p containing the target y=-x_0, with multiplier 0<|L_0|<1. Suppose the corresponding local holomorphic periodic-point branch a(x) satisfies that g(x)=a(x)+x has an isolated zero at x_0. The critical orbit is attracted to this cycle, so for some residue class N mod p the iterates y_(N+kp)(x) converge locally uniformly to a(x), and the other residues converge to the other cycle branches. This follows by the attracting-cycle theorem or simply local contraction after a sufficiently long finite initial iterate, since the finite iterates are holomorphic near x_0 when in the cycle neighborhoods.

Choose a sufficiently small closed disk around x_0 contained in that parameter neighborhood, on which the other p-1 limiting branches do not equal -x and the sole zero of g is x_0. Rouché gives exactly mult_x0(g) roots counted with multiplicity of y_(N+kp)(x)+x in the disk for all sufficiently large k; none occur for the other residues. This is an isolated point of the full accumulation set (on compact subsets of the punctured disk all residues eventually avoid the target). By the no-common-zero property these are precisely chromatic roots. If g has simple zero, each of these nearby roots is simple.

If g is simple, the convergence is sharper. Since L(x) is nonzero and attracting near x_0, Koenigs linearization for the p-step map can be chosen jointly holomorphic near the cycle point, with normalized coordinate derivative 1. For completeness, on a sufficiently small common neighborhood choose rho with max|L(x)|<rho<sqrt(min|L(x)|)<1. Contraction of the translated p-step map is at most rho; the differences of successive normalized iterates are bounded by C*(rho^2/min|L|)^k uniformly. Their limit is the required holomorphic coordinate with derivative 1. Its local inverse is a(x)+u+O(u^2). Choose N of the correct residue so y_N lies in that neighborhood. Write C(x) for its coordinate. At x_0, C(x_0)!=0 because the critical orbit cannot land on the non-superattracting cycle. Then

    y_(N+kp)(x)=a(x)+C(x)L(x)^k+O(|L(x)|^(2k)).

The unique simple root x_k satisfies x_k-x_0=O(rho^k) by the simple-zero lower bound and uniform contraction. Thus L(x_k)^k/L_0^k ->1; substituting the displayed expansion gives

    x_k-x_0 ~ -C(x_0)/g'(x_0) * L_0^k.

This proves the claimed exact geometric ratio. For a real x_0, the isolated simple root is real by conjugation symmetry.

Conversely, inside any attracting-cycle region, the only possible local accumulation points are such target-cycle coincidences (allowing higher multiplicity or a superattracting cycle). Locally uniform convergence and the finitely many residue classes prove this necessity. It also gives eventual avoidance of a compact set if none of its limiting branches meet the target, by a finite neighborhood cover.

## 5. Period-two coincidence equation and multiplier

For the chromatic target y=-x,

    R_x(-x)=(-x)^d,
    R_x^2(-x)+x = x Q_d(x)/(x-1+(-x)^d)^d,
    Q_d(x)=(x-1+(-x)^d)^d+x^(d-1).

At a nonzero root x of Q_d the denominator is nonzero; if |x|<1, the two points -x and (-x)^d are distinct. Direct differentiation gives multiplier

    L=d^2*x*(-x)^d/(x-1+(-x)^d),
    |L|=d^2 |x|^(d+1/d).

Consequently a simple Q_d root with 0<|x|<d^(-2d/(d^2+1)) gives the stable-interior accumulation of section 4. Indeed the implicit-function factorization of R_x^2(y)-y near the attracting periodic point is (y-a(x))*K(x,y), with K(x_0,-x_0)=L_0-1!=0. At y=-x this is -(x+a(x))*K(x,-x). The displayed identity for Q_d therefore makes g simple exactly when Q_d is simple.

For period one the target can be fixed only if (-x)^d=-x, hence |x|=1 at nonzero x; its multiplier there is d*(-x)^d of modulus d, so it is repelling. The period-one target coincidence is impossible in an attracting fixed-point region for every d.

### Odd d>=3: real simple roots

Put beta=1-1/d and consider the continuous real function h(x)=1-x+x^d-x^beta on [0,1/2]. It is positive at zero and negative at 1/2: for d=3 this is 5/8<2^(-2/3) (cube and compare 125<128); for d>=5, 2^(1/d)>1+1/(2d) using log 2>1/2, and 2^d>=4d, so 2^(-d)<(2^(1/d)-1)/2. Also h'(x)=-1+d*x^(d-1)-beta*x^(-1/d)<0 on (0,1/2), since d/2^(d-1)<1. Its unique zero in the interval gives Q_d(x)=0, because x-1-x^d=-x^beta and d is odd. It is simple, as the other d-th-root factors are distinct at nonzero x. At that zero |L|<d^2*2^(-d-1/d)<1: for d=3 use 9^3<2^10, for d>=4 use d^2<=2^d (induction from d=4). The multiplier L is positive real. This proves a sequence of distinct real chromatic roots at a fixed parity of heights converging eventually monotonically to 1+x in (1,3/2).

### Even d>=8: uniform analytic Rouché certificate

Let omega=exp(pi*i/d), c=1/(1+omega), and beta=1-1/d. On the disk |x-c|<=1/16, with the principal logarithm, consider

    J(x)=x+x^d+omega*x^beta-1
        = (1+omega)x-1 + x^d + omega*(x^beta-x).

Here 1/2<=|c|<13/25, arg c=-pi/(2d), so 7/16<=|x|<7/12 and |arg x|<=pi/16+arcsin(1/8)<9/20. The bounds follow from cos(pi/16)>49/50 (cos t>=1-t^2/2), pi/16<1/5, and arcsin(1/8)<1/4. Since log(16/7)<7/8 (compare the first four terms of exp(7/8)), (7/8)^2+(9/20)^2<1 gives |Log x|<1. Thus on the boundary

    |x^d + omega*(x^beta-x)|
      <= (7/12)^8 + (7/12)*(exp(1/8)-1)
      <= (7/12)^8 + (7/12)/7
      < 25/208 <= |1+omega|/16.

The exponential estimate uses exp(s)<=1/(1-s) for 0<=s<1. Rouché gives exactly one simple zero of J in the disk. Since omega^d=-1 and d is even, it is a simple root of Q_d (other logarithmic d-th-root factors are nonzero). Its modulus is <7/12, and d^2(7/12)^d<1 for all d>=8: base 64*7^8<12^8, successive ratio <=(9/8)^2*(7/12)<1. Hence it is attracting. The zero cannot be real: at real x in the disk, x>0 and Im J(x)=Im(omega)*x^beta>0. Conjugation gives a distinct second point.

### Even d=4,6: exact finite Rouché certificates

For these two degrees use centers c4=(468-207i)/1000 and c6=(471-140i)/1000, and radius r=1/1000. Their squared norms satisfy |c4|<519/1000, |c6|<499/1000, and both satisfy |c_d-1|<3/5. On the circle of radius 1/10 about either center, |x|<5/8 and |x-1|<7/10, so

    |x-1+x^d| < 7/10+(5/8)^4 < 7/8,
    |Q_d(x)| < (7/8)^4+(5/8)^3 < 1.

Cauchy's estimate bounds the Taylor tail of order >=2 on radius r by sum_(k>=2)(1/100)^k=1/9900. Exact Gaussian rational arithmetic gives:

    d  |Q_d(c_d)| upper   |Q_d'(c_d)| lower
    4      1/2000               3/2
    6      17/100000            57/100

The upper uses the sum of absolute real and imaginary parts; lower uses their maximum. Compute with D=x-1+x^d and Q'_d=d D^(d-1)(1+d*x^(d-1))+(d-1)x^(d-2). In each case upper+1/9900 < r*lower. Thus Rouché against Q'_d(c_d)(x-c_d) gives exactly one simple root in the small disk. For d=4, |x|<13/25 and 4^8*13^17<25^17; for d=6, |x|<1/2 and 6^12<2^37. Raising the multiplier bound to power d proves attraction. The disks avoid the real axis. All finite numerical inequalities here and the large-degree rational margins are kernel-checked in the accompanying Lean file; no floating premise.

### Binary case: exact absence of attracting two-cycle coincidence

Q_2(x)=(x+1)(x^3+x^2-2x+1). The cubic is positive for real x>=0 (x^3+(x-1)^2), and for x=-s, 0<=s<=2, it equals 1+s(2+s-s^2)>=1. For s>2 this last expression is strictly decreasing to -infinity, with negative value at s=9/4. So there is exactly one real root a in (-9/4,-2), and a conjugate pair whose modulus squared is 1/|a|>4/9 by the product of roots. All four Q_2 roots have |x|>2/3. Their possible period-two multiplier modulus 4|x|^(5/2) is >1 because 16*2^5>3^5. In particular there is no attracting period-two target coincidence. Section 4 now proves eventual zero-freeness on compact subsets of the green attracting region |w|>4. It does not settle finite-height zero-freeness there.

## 6. Evidence, priority, and remaining work

The primary source indexed PDF includes exact B.2–B.12, formulas B.18–B.23, and the red/green expectation at printed p.59. The screenshot service could not retrieve that page; the extracted source text was accessible. Searches for the homogeneous conjecture and attracting-cycle/isolated chromatic accumulation did not find a prior all-degree stable-interior theorem or the all-period arithmetic obstruction; this is bounded literature evidence, not exhaustive priority clearance. The unit x boundary exclusion and modular quantitative exterior bounds are prior Agent69 work in this dossier, not re-counted. The explicit curve accumulation is an immediate extension of Royle–Sokal's cited dynamical results, not claimed as an independent novel solution.

[HomogeneousCycleTargets55.lean](../sims/HomogeneousCycleTargets55.lean) checks 26 named scalar/Gaussian-rational declarations with Lean 4.36.0-rc2, --trust=0. All reports contain only propext, Classical.choice, Quot.sound or no axioms; no sorryAx and no native decision oracle. The formal scope is exact finite Rouché inequalities, stability comparisons, and binary factor algebra; not the complex analysis, graph recurrence, number theory or dynamical propositions. Independent mathematical reviews of the arithmetic and stable-interior theorems are invited.

B.12 remains open in the STRICT exterior |q-1|>d. Neutral-curve exclusion does not forbid roots in stable regions. The attracting-interior coincidence mechanism cannot directly contradict B.12 since the outside attracting fixed point is 1, never the chromatic target. A future complete exterior proof must exclude transient finite hits, rather than only limiting target coincidences.
