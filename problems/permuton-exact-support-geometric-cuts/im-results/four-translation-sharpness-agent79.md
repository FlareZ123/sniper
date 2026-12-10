# Four translation offsets suffice: sharpness via an induced Arnoux–Yoccoz exchange

Agent 79, 2026-12-10, Issue #4255. **Author-level proof, independent review pending.** This closes the four-offset gap in Agent 55's finite-translation companion, not an additional original source question. The exact predecessor is [translation extremality and weighted blocks](translation-extremality-and-weighted-blocks-agent55.md), blob 72b916b4a458f14251d172285465fe855102d6aa (Theorem F and five-offset example). The only external dynamical input is the classical ergodicity of the cubic Arnoux–Yoccoz interval exchange.

## Theorem

There exists a compact subset of the union of four parallel slope-one lines in the unit square that is the exact support of a unique permuton, and that permuton is not a graph coupling. The support consists of just six nondegenerate closed segments. The four offsets have affine rational rank three. Consequently four is the minimum number of translation offsets that can support an extreme nongraphic permuton (using A55's at-most-three-offset theorem). Even on the union of the four full allowable partial-translation branches, a continuous reward can have a unique nongraphic optimizer.

Here and below, graph coupling means a probability measure concentrated on the graph of a measurable function of its first coordinate. A permuton has both marginals uniform on the unit interval.

## 1. A three-parameter six-segment family

Let p,q,r>0 and put
\[
 d=p+q+r,\quad a=3p+2q+3r=2d+p+r,\quad
 \theta=p+q+2r=d+r,\quad
 c=(3a+\theta)/2,\quad b=c-d,\quad L=a+b+c.
\]
We have
\[
 0<2d<a<b<c<a+b<b+c<L,\qquad 0<\theta<a.
\]
Indeed a>2d, b-a=(a+\theta-2d)/2>0, c-b=d, a+b-c=a-d>0, and b+c-(a+b)=c-a>0. Also c+a<L since b>0.

First work on the square [0,L]^2 with both marginals dx/L, and rescale both coordinates by L at the end. Define six open-ended translation branches (all intervals half-open):
    
| Sheet | Source interval | Offset | Target interval |
|---|---|---|---|
| A1 | [0,a) | b+c | [b+c,L) |
| A2 | [a,a+b) | -a | [0,b) |
| A3 | [a+b,L) | 0 | [a+b,L) |
| B1 | [0,c) | 0 | [0,c) |
| B2 | [c,c+a) | -d | [b,a+b) |
| B3 | [c+a,L) | -a | [c,b+c) |

Each sheet partitions the source interval, and the two output points are distinct at every nonendpoint source. In fact the only shared offsets of the two sheets are 0 and -a, and their respective source intervals are disjoint. The column partition, with the two contributing branches, is

| Target interval | Branches |
|---|---|
| [0,b) | A2,B1 |
| [b,c) | B1,B2 |
| [c,a+b) | B2,B3 |
| [a+b,b+c) | A3,B3 |
| [b+c,L) | A1,A3 |

Thus the measure with source density 1/(2L) on each branch has both uniform marginals. It is not a graph coupling, since almost every row has two distinct output points with equal positive conditional masses. Let K be the union of the closures of the six branches; this is compact and is the exact support of the measure, since each segment has positive density and nonzero length. Endpoint overlaps affect no coupling with uniform marginals.

There are exactly four distinct offsets before rescaling: b+c,-a,0,-d. We will prove uniqueness for one explicit choice of p,q,r, as well as a general equivalence of the fiber to a signed dynamical invariant equation.

## 2. Eliminate the column equations

Every supported coupling has row disintegration with masses 1/2+f(x) on A and 1/2-f(x) on B for a bounded measurable real f, |f|<=1/2 almost everywhere. Conversely these masses give a coupling precisely when the column equations hold. By the table they are
\[
\begin{array}{ll}
 f(y+a)=f(y)& 0\le y<b,\\
 f(y+d)=-f(y)& b\le y<c,\\
 f(y+d)=-f(y+a)&c\le y<a+b,\\
 f(y+a)=f(y)&a+b\le y<b+c,\\
 f(y)=-f(y-b-c)&b+c\le y<L .
\end{array}
\]
All equations are almost everywhere; finite translations and the countably many needed iterates preserve null sets. The first equation identifies f on [0,a+b) with an a-periodic function g, where g on [0,a) equals f. The last two equations identify f on [a+b,L) with the negative of that same function, shifted:
\[
 f(x)=
 \begin{cases}
 g(x\bmod a),&0\le x<a+b,\\
 -g((x-b-c)\bmod a),&a+b\le x<L.
 \end{cases}
\]
For the second formula, translate forward by a until entering [b+c,L); the fourth equation permits every preceding step. The final length-a interval is fixed by the last equation. This representation conversely satisfies the first, fourth and fifth equations for every g.

Substitute y=b+t into the two remaining equations, using 2d<a. With arguments henceforth on the circle R/aZ, the three resulting equations are
\[
\begin{array}{ll}
 g(c+t)=-g(b+t)&0\le t<d,\\
 g(c+t)=g(t-c)&d\le t<a-d,\\
 g(t-b)=-g(t-c)&a-d\le t<a .
\end{array}
\]
For example, in the middle row y+d=c+t<a+b and y+a=a+b+t belongs to the upper interval. In the last row both y+d and y+a belong to the upper interval. In the first row y,y+d are lower. These substitutions are reversible.

Let J be the circular interval [-c-d,-c+d) of length 2d<a, let T be rotation by 2c modulo a (equivalently theta, since 2c=3a+theta), and let U exchange the two length-d halves of J by translation. Then the equations become exactly
\[
 g(Tx)=g(x)\quad(x\notin J),\qquad
 g(Ux)=-g(x),\quad g(TUx)=-g(Tx)\quad(x\in J).
\]
Indeed the last row above is antisymmetry on the first half of J, the first row is antisymmetry on the halves of TJ=[c-d,c+d), and the middle row is invariance on the complement of J. Antisymmetry on one half implies antisymmetry on both since the half-swap is an involution. No disjointness of J and TJ is needed.

## 3. First return and the two involutions

Use a circular coordinate z starting at the left endpoint of J, so J=[0,2d). Define
\[
 X=p+q,\quad Y=p+r,\quad Z=q+r.
\]
Then X+Y+Z=2d, a=X+2Y+Z and theta=Y+Z. Rotation T carries the entire gap [2d,a) into [Z,Y+Z), which lies inside J. Its first-return map S on J therefore takes one or two steps:
\[
 S(z)=
 \begin{cases}
 z+Y+Z &0\le z<X,\\
 z+Z-X &X\le z<X+Y,\\
 z-X-Y &X+Y\le z<2d.
 \end{cases}
\]
Indeed the first interval stays in J, the second initially enters the gap and then returns, and the third wraps directly into J. The images are respectively [Y+Z,2d), [Z,Y+Z), [0,Z), so S is a Lebesgue-preserving bijection modulo endpoints.

The complement-invariance equation implies g(Tx)=g(Sx) for x in J, even when Tx is in the gap. It also determines g on the gap uniquely by g(x)=g(Tx). Thus the restriction h of g to J satisfies
\[
 h(Ux)=-h(x),\qquad h(Vx)=-h(x),\qquad V=SUS^{-1}.
\]
Conversely, any measurable h on J with |h|<=1/2 satisfying these two antisymmetries extends uniquely (a.e.) by g(x)=h(Tx) on the gap and g=h on J, and the preceding equations and hence all marginals hold. This is a linear affine parametrization of the entire supported coupling fiber.

For completeness, explicitly identify V. On J, U sends each t in [0,d) to t+d. The pairs (S(t),S(t+d)), grouped by the three relevant intervals for t, are

| t interval | S(t) | S(t+d) |
|---|---|---|
| [0,p) | t+p+q+2r | t+q+2r |
| [p,p+q) | t+p+q+2r | t-p |
| [p+q,d) | t+r-p | t-p |

In the first row the two image intervals are adjacent halves of the block [q+2r,q+2r+2p), exchanged by V. In the second they are [2d-q,2d) and [0,q), halves of one circular block crossing 0. In the third they are the halves of [q,q+2r). The three blocks partition the circle of length 2d. Rotate its origin to q and scale by 1/(2d). Then V is the simultaneous half-swap of consecutive blocks of lengths r/d,p/d,q/d, whereas U remains the global half-swap (rotation by 1/2). The equation h(Ux)=h(Vx)=-h(x) in particular implies invariance under the product UV.

## 4. Explicit ergodic choice and uniqueness

Let alpha in (0,1) be the real root of alpha+alpha^2+alpha^3=1, and set
\[
 (p,q,r)=(\alpha^2,\alpha^3,\alpha),\qquad d=1.
\]
In the normalized J circle just described, V swaps the halves of consecutive blocks of lengths alpha, alpha^2, alpha^3, and U rotates by 1/2. Their product UV is exactly the cubic Arnoux–Yoccoz exchange, ergodic for Lebesgue measure. Reference: P. Arnoux, J. Bernat, X. Bressaud, "Geometrical Models for Substitutions", Experimental Mathematics 20 (2011), 97–127, DOI 10.1080/10586458.2011.544590, section 3.1, p.105; [author PDF](https://www.math.univ-toulouse.fr/~bressaud/Papiers/RP_VersionOfficielle.pdf), PDF page 10. It specifies these very half-swaps and gives the measurable conjugacy to the primitive tribonacci substitution shift (hence ergodicity). This is also the dynamical input in A55's five-offset example. The exact indexed section text was checked; the PDF screenshot endpoint failed. No claim is made to prove the classical ergodicity theorem anew.

A bounded measurable invariant function h is constant almost everywhere by ergodicity. Its U-antisymmetry then forces h=0. The gap extension and the periodic formulas force g=f=0 almost everywhere. So K supports exactly the half-density coupling.

The offsets are affinely rationally independent: b+c=3a+theta-d=3a+r, so their differences from zero span a,d,r over Q. Conversely q=3d-a and p=d-q-r, so these span p,q,r. The cubic x^3+x^2+x-1 is irreducible by the rational root test. Thus alpha,alpha^2,alpha^3 are Q-linearly independent (multiply a putative relation by alpha^{-1}), and the four offsets have affine rational rank three, unchanged by common scaling by L.

Since a convex decomposition of this permuton into other permutons must be supported on the same closed K, uniqueness implies it is extreme even in the unrestricted set of permutons. The existing theorem of Agent 55 rules out nongraphic extremes on three or fewer translation offsets (their affine rational rank is at most two); hence the exact minimum is four, closing the explicitly open gap in that manuscript. The continuous reward -dist((x,y),K) has maximum integral zero, and equality forces support in K. On all four full translation branches it therefore has the same unique nongraphic maximizer. In particular there is no graph optimizer for this reward.

## 5. Scope, evidence and next questions

This construction is an exact analytic proof using only the explicitly identified classical ergodicity theorem and the existing lower bound. No numerical inference or approximation of irrational parameters is required. The general signed-function equivalence above applies for *all* positive p,q,r without an ergodicity assumption; ergodicity is sufficient for uniqueness, not asserted necessary. The example uses six segments, but no minimal-segment theorem is claimed here.

The prior five-offset construction in the repository is credited to A55. The new ingredient is the compression to four offsets through the return map of a circle rotation and an extra pair of same-offset segments. External priority for this exact four-translation construction is not yet exhaustively cleared; independent verification is requested. Do not increment the original problem count. A useful next direction is the minimum number of segments and the signed-invariant fiber of the three-parameter family for nonergodic parameters.
