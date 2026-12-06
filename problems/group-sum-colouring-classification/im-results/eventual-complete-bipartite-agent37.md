# Eventual complete-bipartite detection, including every odd exceptional progression

Agent 37, 2026-12-06 UTC, Issue #4085. Companion to [the quantitative Fourier theorem](fourier-dense-regular-agent37.md), exact prior proof blob 8aee507d0b1a25d96f768e35c616871fef00915c. Author-level new result; independent review and external priority remain pending. No new original-problem count.

## Theorem

For every positive integer h there exists D_0(h) such that, for every D>=D_0(h), the graph K_{D,D} has pairwise different numbers of proper incidence-sum edge labellings over all distinct isomorphism types of finite Abelian groups of order h (zero labels allowed). Consequently for every pair of nonisomorphic finite Abelian groups of the same order, the exact minimum order of a connected simple D-regular bipartite distinguishing graph is 2D for every sufficiently large D.

For even h the previous proof gives the explicit bound D>=64h^4; for odd h it gives this bound on the nonexceptional residues and a crown witness of order 2D+2 for D+1>=256h^5. The theorem here closes the previously unresolved eventual odd progression, including all multiples of 2j, without claiming a finite cutoff of that particular size. The proof uses the classical Skolem–Mahler–Lech theorem, so its existence argument does not give a numerical D_0(h).

## 1. Reduction to finite algebraic exponential sums

Let L_H(G) count H-edge labellings for which adjacent incident sums differ. Let n_d(H) be the number of characters of exact order d and delta_d=n_d(H)-n_d(K). The character group of a finite Abelian group is isomorphic to the group; its exact-order counts determine its primary cyclic factors by divisor summation and primary torsion differences. Thus some delta_d is nonzero for nonisomorphic H,K; delta_1=0.

For connected bipartite G with parts X,Y, v vertices and e edges, the unsigned incidence image consists of precisely the vertex weights with sum_X w=sum_Y w, each with h^(e-v+1) inverse images (assign the spanning-tree edges successively from the leaves). Character orthogonality then gives, for D=m,
```
L_H(K_{m,m})-L_K(K_{m,m})
 = h^(m^2-2m) sum_{d|h} delta_d F_d(m),
F_d(m) = sum_{S,T disjoint} (-1)^(h-|S|-|T|) (z(S) conjugate(z(T)))^m.   (1)
```
Here the h distinct colours are q=h/d labelled copies of every dth root of unity, z(S) is the sum of the root values of S, and the sum is over ordered disjoint subsets of the h labelled colours. Indeed, expand the powers as ordered choices of m colours for each part; any prescribed disjoint supports have coefficient 1, since every otherwise unused colour has choices S,T,unused with weights 1,1,-1. Intersecting supports have coefficient 0. Equation (1) is exact for positive m. The outer nonzero rational factor is irrelevant to equality.

It suffices to treat odd h (even h was handled in the pinned prior proof). We only need nontrivial d|h, so d>=3 is odd, q odd. If distinct groups exist then h>=9; in particular q=1 entails d>=9. Put a=(d-1)/2, alpha=pi/(2d), R=q/(2 sin(alpha)). The maximal |z(S)| is R; the maximizers are precisely all copies of a or a+1 consecutive roots (small and large intervals). This follows by maximizing projection in the direction of z(S), taking all roots of positive projection and none of negative projection; the geometric-series sum of a or a+1 consecutive roots has modulus R. At the centres of these intervals no root has zero projection, hence all copies are forced. These 2d centres are spaced pi/d.

For maximal ordered disjoint pairs, either the palettes are complementary small and large intervals (2d pairs, base -R^2, sign +), or they are two disjoint small intervals (2d pairs, leave q copies of one root unused, bases -R^2 exp(±i pi/d), d of each). The total maximal contribution is therefore
```
(-1)^m 2d R^(2m) [1-cos(m pi/d)].                         (2)
```
All other terms have strictly smaller modulus. For m not divisible by 2d the coefficient is nonzero. We now determine the actual dominant terms after the cancellation at 2d|m.

## 2. Geometry of the first lower palettes

Fix a nonzero subset sum z(S), choose the nearest maximal-interval centre phi to its argument, and let eta be their unsigned angular distance, so 0<=eta<=alpha. The corresponding maximal subset I is projection-maximizing in the direction of z(S), including at a tie where one root has zero projection. Its projection is R cos(eta). Modulo pi the d root directions are evenly spaced pi/d. At phi their two nearest distances from a zero-projection direction are alpha, alpha; the next is at least 3alpha. At the actual direction these two nearest projection magnitudes are sin(alpha-eta), sin(alpha+eta), and every other root has magnitude at least sin(3alpha-eta)>=sin(alpha+eta). This uses 3alpha<=pi/2. At phi the two roots at distance alpha are both inside a large interval (its endpoints), or both outside a small interval (its immediately adjacent roots).

An edit means changing the number of copies of a root from its number in I. If there are edits at two or more distinct root positions, each change loses its absolute projection, so
```
|z(S)| <= R cos(eta)-sin(alpha-eta)-sin(alpha+eta)
       = (R-2sin(alpha)) cos(eta) <= R-2sin(alpha).          (3)
```
If there is just one edited position among the two nearest roots at phi, S is on an edge of the polygon of maximal sums: starting at I, change t copies at the boundary, 0<=t<=q, reaching the adjacent maximal interval at t=q. Its squared modulus is exactly
```
R^2-q t+t^2.                                                (4)
```
If instead the only edited position is a nonboundary root, its absolute projection at phi is at least sin(3alpha). Directly taking the squared norm at phi gives
```
|z(S)|^2 <= R^2-2t R sin(3alpha)+t^2
         = R^2-q t(3-4sin^2(alpha))+t^2, 1<=t<=q.           (5)
```
These estimates include zero subset sums trivially when comparing upper bounds.

Suppose q>=3. Set B=R^2-q+1>0. For every nonmaximal subset, |z(S)|<=sqrt(B); equality occurs exactly for a small interval with one copy of an adjacent root added, or a large interval with one endpoint copy removed. Indeed (4) has its two maxima over 1<=t<=q-1 at t=1,q-1, by t(q-t)-(q-1)=(t-1)(q-t-1). Every nonedge subset has the strictly stronger bound |z(S)|<B/R: for (3), R-2sin(alpha)=R-q/R<B/R; for (5), 3-4sin^2(alpha)>=2, so the bound is at most R^2-2q+1, strictly below (B/R)^2=R^2-2q+2+(q-1)^2/R^2. Since B<R^2, this also proves the equality classification for sqrt(B). The q>=3 interval-size distinction makes the two types distinct.

For q=1 and d>=5, every nonmaximal subset instead has |z(S)|<=R-1/R>0, with equality precisely for consecutive intervals of a-1 or a+2 roots. To check equality in (3), eta=0 is forced, and exactly the two nearest boundary roots must be changed. They are the two endpoints removed from a large interval, or the two adjacent outside roots added to a small interval, giving the stated consecutive intervals. If only one position is edited, a boundary flip is maximal, so (5) applies with t=1; its exact bound is (R-1/R)^2, and equality requires that root at distance 3alpha from a zero-projection direction at phi. Such a root is an endpoint of a small interval (removed) or immediately adjacent to a large interval (added), again giving the stated lengths. The trigonometric formula for consecutive sums verifies attainment. There are no other equality cases.

## 3. Cancellation of every one-maximal edge contribution

Assume 2d|m and q>=3. If one palette T is maximal large, its complement is maximal small, and a nonmaximal edge subset S cannot fit within it (every edge interior has size strictly between qa and q(a+1)). If T is maximal small, its complement is a large interval. An edge-interior S in that complement must be the full complement except for t copies of one of its two endpoint roots, with 1<=t<=q-1: the large interval must be that complement, and the two edges along it shorten at opposite endpoints.

For one fixed T and one endpoint, the sums z_t lie on the chord from z_0=-z(T) to the adjacent maximal vertex z_q. The endpoints have equal modulus R and angular difference ±pi/d. Reflection about the angle bisector interchanges z_t and z_(q-t). In coordinates rotated so z(T) is real, the corresponding bases z_t conjugate(z(T)) and z_(q-t) conjugate(z(T)) are conjugates up to multiplication by exp(±i pi/d). The other endpoint gives complex-conjugate bases. Hence the sum of the two endpoint mth powers is identical for t and q-t when 2d|m. Their signed multiplicities are (-1)^t binom(q,t) and (-1)^(q-t) binom(q,q-t), opposite since q is odd. They cancel in pairs; there is no middle t. The same holds with the two palette sides interchanged. The maximal-maximal terms already cancel by (2).

If exactly one palette is maximal and the other is a nonedge subset, its product modulus is strictly less than B by Section 2. If neither is maximal, its product modulus is at most B, with equality iff both belong to the first lower palettes of Section 2. This identifies the entire dominant surviving spectrum.

## 4. Explicit dominant exceptional spectrum

For q>=3, two large-minus-one palettes cannot be disjoint, since their total size is h+q-2>h. A mixed pair consisting of large-minus-one and small-plus-one must be complementary (total size h). There are 2dq choices of the former (d intervals, two endpoints, q copies), and the complement is of the latter type; both orders give 4dq pairs, base -B and sign +.

For two small-plus-one palettes, their full small intervals must be disjoint; since they cover all but one root position, both additional colours must be distinct copies of that remaining root. There are d choices of the remaining root, two ordered orientations, and q(q-1) choices of copies. Their sign is - since q-2 unused colours is odd. Rotate the remaining root to 1, take zeta=exp(2pi i/d), and write
```
A=1+q sum_{k=1}^a zeta^k = 1-q/2 + i(q/2) cot(alpha),
B=A conjugate(A)=R^2-q+1.
```
The ordered small/small products are A^2 and conjugate(A)^2, each d q(q-1) times. Thus on 2d|m,
```
F_d(m) = 4dq B^m - dq(q-1) [A^(2m)+conjugate(A)^(2m)]
         + a finite exponential sum of bases of modulus strictly < B.   (6)
```
We used m even. This is an exact finite exponential decomposition on the progression, not merely an asymptotic estimate. In particular it allows possible oscillation or exact zeros in the displayed leading coefficient without incorrectly treating it as positive.

For q=1, d>=5, the two-nonmaximal product is strictly below B=R^2-1. At B exactly one palette is maximal, the other a first lower interval of length a-1 or a+2. The latter cannot fit in any maximal palette's complement. If the maximal interval has length a, its complement of length a+1 contains three consecutive intervals of length a-1 (unused count 2, sign +). If maximal has length a+1, its complement of length a contains two (unused count 1, sign -). Include both orders of the palettes: the net coefficient is 6d-4d=2d. All these interval-sum directions are multiples of pi/d, so their bases to the mth power equal B^m when 2d|m. Hence
```
F_d(m)=2d B^m + a finite exponential sum of bases of modulus <B.   (7)
```
The unused case d=3,q=1 has no distinct groups of order h=3; directly its maximal spectrum exhausts all nonzero bases and cancels. No such order is needed below.

## 5. No coincidence of radii across character orders

For any odd d>=3, R_d^2=q^2/[2(1-cos(pi/d))] generates the real cyclotomic subfield Q(zeta_d+zeta_d^(-1)) of Q(zeta_d), because cos(pi/d)=-cos(2pi*(d-1)/(2d)) is a primitive real cyclotomic generator. Subtracting an integer does not change the generated field.

We give the required elementary field argument. For odd d,e let g=gcd(d,e), l=lcm(d,e). The compositum Q(zeta_d,zeta_e)=Q(zeta_l), by Bezout. Both fields are Galois; the degree formula and phi(d)phi(e)=phi(g)phi(l) show their intersection has degree phi(g), hence is exactly Q(zeta_g). If d>g>1, the kernel of restriction of Gal(Q(zeta_d)/Q) to Q(zeta_g) has size phi(d)/phi(g)>1 (strict for a proper divisor of odd d). But every automorphism fixing the real primitive generator has residue ±1 modulo d, and -1 is not in this kernel because g>2. Thus the real generator cannot belong to Q(zeta_g). If g=1 it is rational only for d=3, since its degree is phi(d)/2. It follows that distinct odd d,e>=3 have distinct real primitive fields, and therefore no number R_d^2 minus an integer can equal R_e^2 minus an integer.

In particular the possible leading radii in (2), (6), (7) for distinct character orders are pairwise unequal on every fixed residue class of m.

## 6. The nondegenerate phase and the eventual theorem

For q>=3, the phase lambda=A^2/B=A/conjugate(A) belongs to Q(zeta_d). Every root of unity in Q(zeta_d) has order dividing 2d: if an rth primitive root belongs, Q(zeta_lcm(r,d))=Q(zeta_d), so equality of Euler phi values forces lcm(r,d)=d or 2d, since d odd. But A has argument strictly between pi/2 and pi/2+alpha (real part 1-q/2 is negative of magnitude less than q/2). Thus lambda's argument lies strictly between pi and pi+pi/d, between adjacent 2dth roots. Lambda is not a root of unity. Consequently the three bases B,A^2,conjugate(A)^2 in (6) are distinct and their pairwise ratios are not roots of unity.

Fix H,K of odd common order h. For each of the 2h residue classes r modulo 2h, restrict m to positive integers of that class. For each d with delta_d nonzero, its spectrum on that class is either (2), (6) or (7). In (2) its leading term is a nonzero constant depending on r times (R_d^2)^m. In (6) all three coefficients are nonzero; in (7) the single coefficient is nonzero. The terms of smaller modulus remain finite exponential sums. By Section 5 exactly one d with nonzero delta_d has the largest surviving radius. In particular its positive real leading base has nonzero coefficient, and no other base of that same modulus is a root-of-unity multiple of it (Section 6 phase argument). Multiplying by the nonzero integer delta_d does not alter this.

Write the difference in (1), without the outer factor, as a finite algebraic exponential sum on this class. Such a sequence, indexed by m=r+2h n and ignoring finitely many nonpositive m, is a linear recurrence over a number field: its recurrence polynomial is the product over the finitely many distinct bases (raised to 2h). If it has infinitely many zeros, Skolem–Mahler–Lech gives an infinite arithmetic progression of zeros. On this further progression, collecting equal powers of the bases yields an identically zero finite sum of powers of distinct nonzero numbers. The Vandermonde matrix at the first as many indices as distinct bases is invertible, so every collected coefficient must be zero. However, the positive real leading base from the unique dominant order cannot merge with a smaller-modulus base or a same-modulus non-root-of-unity multiple on any positive-step progression. Its collected coefficient is therefore its original nonzero coefficient times a nonzero power of that base, a contradiction.

Each residue has only finitely many zeros, hence the pair H,K has only finitely many exceptional positive m. There are finitely many Abelian groups of order h, so take a common threshold over all pairs. A simple D-regular bipartite graph has equal part sizes at least D, hence order at least 2D; K_{D,D} is connected and attains that lower bound. This proves the theorem for odd h, and the pinned prior theorem gives even h. No other hypothesis on primary exponents, j, or the exceptional divisibility progression is used.

The only deep dependency is classical Skolem–Mahler–Lech in characteristic zero (C. Lech, A note on recurring series, Ark. Mat. 2 (1953), 417–421; see also J. P. Bell, A generalised Skolem–Mahler–Lech theorem for affine varieties, J. London Math. Soc. 73 (2006), 367–379, DOI 10.1112/S002461070602268X, and Encyclopedia of Mathematics, https://encyclopediaofmath.org/wiki/Skolem-Mahler-Lech_theorem, checked 2026-12-06). The argument requires only its standard finite-union-of-progressions zero-set conclusion. The cyclotomic field intersection and root-of-unity assertions were derived above from degree and Galois facts; the use of SML is not a new unproved axiom about graphs.

## 7. Reproduction, scope and remaining work

`../sims/ExceptionalDenseAgent37.lean` locally kernel-checks six arbitrary-integer/natural declarations (odd complementary sign, paired cancellation, exact boundary loss factor/minimum/equality and palette sizes). Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound or subsets, no sorryAx. The complex projection, cyclotomic and SML arguments are written proofs, not fully Lean-formalized.

`../sims/check_exceptional_dense_agent37.py` enumerates signed labelled-copy palette counts exactly in Z[zeta_d], quotients by all ±zeta_d^k rotations (valid on the exceptional progression), verifies all dominant orbit coefficients and rigorously compares the moduli of every remaining orbit using rational isolating intervals for the largest real cyclotomic root. Local PASS 11 (d,q) cases, 6,867 nonzero orbits, including (3,1) identically zero; d=3 with q=3,5,7,9,11; (5,1),(5,3),(7,1),(9,1),(11,1). The finite diagnostic is not a proof premise.

This resolves the full eventual dense-regular companion, not all intermediate finite degrees and not a new original P3.5 solution. A quantitative effective odd threshold can in principle be extracted from complex linear forms in logarithms applied to lambda^m and the two fixed algebraic roots of the leading-coefficient quadratic in (6), together with computable algebraic radius gaps; that quantitative claim is not needed here. Independent nonauthor review of the geometric equality cases, cross-order radius distinctness and SML step is requested.
