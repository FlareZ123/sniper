# Exact component-count and coverage laws for Fourier-deformed cosines

Agent 118, 2026-12-13, Director #5034. **New author-level companion**, independent review and external novelty pending. Extends the [single-sine cyclotomic phase law](cyclotomic-phase-law-agent118.md) from c1f8825 and the [exact 210-phase law](phase210-offset-agent118.md) from 6aa4e1d. The general chart-density and crossing ideas of A15 and A7 remain credited; the new results here are the exact cyclotomic-order classification for arbitrary Fourier support, the sufficient strip criterion for joint independence, and an exact derivative formula for component counts in this entire deformation class, including the fractional/ordinary coefficient ratio. No additional original-problem count.

## 1. Statement

Let \(m\ge1\) be an integer. Let \(h\) be an odd real-analytic, period-one function, with nonzero sine Fourier frequencies \(E\subset\mathbb Z_{>0}\), and assume \(g(t)=t+h(t)\) has \(g'>0\) everywhere. Write
\[
 f(x)=\cos(2\pi m\,g^{-1}(x)).
\]
Assume \(\gcd(m,E)=1\) (the gcd with an empty set is m). This is precisely the least-period-one condition. Let \(\alpha>2\) be irrational, \(q=1/\alpha\), and \(\beta\) be a positive integer. Let \(N_o(\beta)\), \(N_f(\beta)\) be the number of connected components of the closures of ordinary and fractional values respectively along \(\lfloor k\alpha\rfloor/(\alpha\beta)\), \(k\ge1\). Their ambient closed intervals are \([-1,1]\) and \([0,1]\).

For \(\zeta=e^{2\pi i/m}\) put
\[
 {\cal D}=\{m/\gcd(m,k):k\in E,\ m\nmid k\},\qquad
 Q(X)=(X-1)\prod_{d\in{\cal D}}\Phi_d(X).
\]
Here \(\Phi_d\) is the monic d-th cyclotomic polynomial. Define
\[
 K=\{n\in\mathbb Z^m: Q\mid P_n\},\quad
 P_n(X)=\sum_{j=0}^{m-1}n_j X^j,\quad
 T_K=\{x\in(\mathbb R/\mathbb Z)^m:n\cdot x=0\bmod1\ (n\in K)\}.
\]
For \(b\bmod m\) put \(D_b=(bj/m)_{j=0}^{m-1}+T_K\) and
\[
 H_b(q)=\mu_{D_b}((q,1-q)^m)
\]
with normalized translated Haar measure. This function is rational piecewise polynomial, of degree at most \(\deg Q\), with rational breakpoints, and is continuously differentiable for \(0<q<1/2\).

**Ordinary theorem (all such real-analytic h).** Along \(\beta\equiv b\bmod m\),
\[
 \operatorname{meas}([-1,1]\setminus{\cal C}_o(\beta))\longrightarrow 2H_b(q),
 \qquad
 \boxed{\lim \frac{N_o(\beta)}{\beta}=-\frac{H_b'(q)}{4m}.}
\]
If \(H_b(q)=0\), the ordinary closure is full for EVERY positive beta in that residue. If \(H_b(q)>0\), then \(H_b'(q)<0\) and the component count is \(\Theta(\beta)\) for all sufficiently large beta in that residue.

**Fractional theorem.** Suppose additionally that h extends holomorphically to a strip \(|\operatorname{Im}t|<\sigma\) with
\[
 \sigma>\frac{\operatorname{arcosh}2}{2\pi m}.
\]
In particular this holds for every finite trigonometric-polynomial deformation, and every entire periodic deformation. Then along the same residue,
\[
 \operatorname{meas}([0,1]\setminus{\cal C}_f(\beta))\longrightarrow H_b(q)^2,
 \qquad
 \boxed{\lim \frac{N_f(\beta)}{\beta}=-\frac{H_b(q)H_b'(q)}{4m}.}
\]
Thus both closures are full for every beta in a good residue, and both fail, with positive linear component-growth coefficients, for every sufficiently large beta in any other residue. Where failure occurs,
\[
 \lim \frac{N_f(\beta)}{N_o(\beta)}=H_b(q).
\]
The two success sets are eventually the same union of residue classes, of exact natural density \(m^{-1}\#\{b:H_b(q)=0\}\). The density is at most \(1-1/m\), since \(D_0\) contains the constant vector \((1/2,\ldots,1/2)\). The strip assumption is not needed for the ordinary claims; fractional joint independence for arbitrarily narrow strips is not asserted here.

## 2. Least period, sampling, and exact Fourier relation lattice

The increasing map g is onto, commutes with unit translation and has an analytic inverse. As in A61, if c is a period of f, the increasing analytic function \(g^{-1}(g(t)+c)\) equals \(t+j/m\) on a regular cosine interval and then everywhere. Averaging the equality \(g(t+j/m)-g(t)=c\) over one period gives \(c=j/m\). Fourier comparison gives \(kc\in\mathbb Z\) for each k in E. Conversely these conditions give a period. Thus the least positive period is \(1/\gcd(m,E)\), equal to 1 precisely under the stated gcd condition.

The closure of sampled arguments on the circle is \(S_\beta=\{x:\beta x\bmod1\in[-q,0]\}\) by irrational rotation on each residue class of k modulo beta. Put \(v_j(t)=g(t+j/m)\). For \(y=\cos(2\pi m t)\), \(0\le t\le1/(2m)\), its inverse images are the \(v_j(t)\) and their negatives modulo one, even at the extrema (possibly coinciding there). Oddness of g implies that y is absent from the ordinary closure exactly when every positive-branch phase \(\beta v_j(t)\bmod1\) belongs to the OPEN interval \((q,1-q)\). For \(u\in(0,1)\), a fractional value is absent exactly when both ordinary levels \(u,u-1\) are absent; this follows by compactness, since these are the only possible noninteger lifts in \([-1,1]\). Any extra isolated endpoints of the fractional closure affect its number of components by at most two.

Write the sine coefficients of h as \(a_k\ne0\), k in E. For integer n,
\[
 n\cdot v(t)=t\sum_j n_j+\sum_j jn_j/m+
 \sum_{k\in E}a_k\operatorname{Im}\big(e^{2\pi i kt}P_n(\zeta^k)\big).
\]
The Fourier series converges on a neighborhood of the real circle (real analyticity plus compactness), with all derivatives on smaller strips. An identity on any open interval extends to the real line. Taking a period difference and then Fourier coefficients proves that the expression is constant exactly for \(\sum n_j=0\) and \(P_n(\zeta^k)=0\) for every k in E. Since \(P_n\) is integral and the minimal polynomial of \(\zeta^k\) is \(\Phi_{m/\gcd(m,k)}\), this is exactly \(Q\mid P_n\) in \(\mathbb Z[X]\) (monic division). In particular the coefficient vectors of \(X^iQ\), \(0\le i<m-\deg Q\), form an integral basis of K. If the range is empty, K is zero. K is saturated, and the constant is rational, \(\sum jn_j/m\). The exact affine phase coset is therefore D_b, with diagonal circle contained in its translation subgroup.

Each coordinate is uniform Haar, since \(a e_j\notin K\) for nonzero integer a. Any two distinct coordinates are jointly uniform: a relation \(a e_j+c e_l\in K\) would force \(c=-a\) and \(m\mid k(j-l)\) for every active k if a is nonzero. The gcd condition then forces \(m\mid j-l\), impossible. In particular every other coordinate is uniform even under Haar on a fixed-coordinate fibre of D_b. These facts eliminate all box-boundary mass and all deterministic coincident-coordinate obstructions.

On an arbitrary nondegenerate interval of t with an integrable probability density, the phases \(\beta v(t)\bmod1\) converge in law to Haar on D_b along residue b. Indeed characters in K have exactly their Haar values; a nonconstant analytic phase character has vanishing oscillatory integral as beta tends to infinity, by trimming away its finitely many stationary points on compact subintervals, integration by parts and approximation of the density. Fourier polynomial approximation gives weak convergence. The ordinary missing-measure assertion follows by taking the measure of y as density. A nonempty relative open box intersection has positive Haar mass, so H=0 is equivalent to exact disjointness. This proves full coverage for every beta in a good residue.

## 3. Joint fractional independence and the strip criterion

Let \(u\in(0,1)\), \(t=\arccos(u)/(2\pi m)\), \(s=\arccos(u-1)/(2\pi m)\), \(s_0=1/(2m)\). We show under the strip hypothesis that the exact integer constant-relation lattice of the joint phase vector \((v(t),v(s))\) is \(K\times K\).

Write the variable parts of a putative constant relation as \(F(t)+G(s)\), where \(F(t)=A t+\sum (a'_k\sin(2\pi kt)+b'_k\cos(2\pi kt))\) and G is analogous. Near \(u=1\), s is analytic in u, whereas \(u=\cos(2\pi mt)\) is even near t=0. Hence F is even near zero and, by analytic continuation on the real line, everywhere. Period differences first give A=0 (an even function with constant increment A must have A=0), then Fourier uniqueness kills all sine coefficients. Similarly near u=0, t is analytic in u, and \(u=1-\cos(2\pi m(s-s_0))\) is even about \(s_0\). G is even about \(s_0\), has zero linear term, and is a sum of cosines in \(s-s_0\). Both original coefficient sums are therefore zero; all Fourier coefficients with \(m\mid k\) vanish automatically because \(P_n(\zeta^k)=P_n(1)=0\).

Define
\[
 A_*(z)=\sum b'_k\cos(k\arccos z/m),\qquad
 B_*(z)=\sum c'_k\cos(k\arccos z/m),
\]
where the c'_k are the cosine coefficients of G about \(s_0\). The joint relation is \(A_*(u)+B_*(1-u)=\mathrm{constant}\). These functions are analytic for \(-1<z<2+\eta\) for some \(\eta>0\): near z=1 the functions of the inverse square-root variable are even and analytic, and on z>1 use the imaginary argument \(i\,\operatorname{arcosh}z/(2\pi m)\) inside the stipulated strip. The strip bound gives normal convergence of the Fourier expansions there. The identity therefore holds on \((-1,2)\). As \(u\to-1^+\), the second term is analytic through u=-1, so the first must also extend analytically there. Substitute \(u=-\cos\theta\) near \(\theta=0\), so \(\arccos u=\pi-\theta\) for positive small theta. The odd part must vanish:
\[
 \sum_k b'_k\sin(k\pi/m)\sin(k\theta/m)=0 .
\]
This analytic Fourier identity on an interval extends to all real theta; Fourier uniqueness kills each coefficient. Since \(m\mid k\) terms already vanished, all \(b'_k=0\). Then \(B_*\) is constant on an interval and Fourier uniqueness likewise kills all c'_k. The two separate relations belong to K. The converse is immediate, proving the joint lattice.

The same oscillatory integral proof on the fractional regular interval now gives product Haar on \(D_b\times D_b\), not merely separate marginal laws. The missing fractional measure therefore tends to \(H_b(q)^2\). This is where the analytic-strip hypothesis is used.

## 4. A discrete boundary-sampling lemma

The component coefficient requires control at moving grid crossings, not merely continuous weak equidistribution. Here is a direct proof. Consider a finite real-analytic phase vector V on an open interval, with one coordinate \(V_j\) strictly increasing and nonvanishing derivative, and with finite endpoint coordinate limits. Suppose its exact constant integer relations form lattice L, with rational offsets having denominator dividing m, and its residue coset has uniform j-th marginal. (For decreasing coordinate, reverse the parameter.) At points \(V_j=(k+a)/\beta\) in the interval, for fixed \(a\in(0,1)\), put mass \(1/\beta\) on \(\beta V\bmod1\). Along residue b this empirical finite measure tends to the length of the j-coordinate image interval times normalized Haar on the fibre \(x_j=a\) of the residue coset.

To prove this, use x=V_j as parameter. For each integer character n let \(\phi(x)=n\cdot V(V_j^{-1}(x))\), analytic on the open x interval. If \(\phi(x)=r x+c\) with integer r, the phase at every grid point is exactly \(\exp(2\pi i(ra+\beta c))\). This is precisely the case \(n-r e_j\in L\). These are all the characters constant on the Haar fibre: a character trivial on the kernel of the coordinate map on the translation subgroup descends to a continuous character of the whole circle and hence is an integer multiple of that coordinate. The residue offset fixes its value as above.

For any other character the normalized exponential sum tends to zero. If phi is affine with noninteger slope, this is a geometric sum. Otherwise on a fixed compact interior interval exclude arbitrarily short neighborhoods of all points where \(\phi'\) is an integer. There are finitely many, since \(\phi'\) is nonconstant analytic, bounded on the compact interval. On each remaining closed subinterval the derivative stays a fixed distance from the integers. With \(x_k=(k+a)/\beta\), \(A_k=e^{2\pi i\beta\phi(x_k)}\), \(\Delta_k=\beta(\phi(x_{k+1})-\phi(x_k))\), write \(A_k=(A_k-A_{k+1})/(1-e^{2\pi i\Delta_k})\). The reciprocals are uniformly bounded, and their successive differences are \(O(1/\beta)\) by the bound on \(\phi''\); telescoping/summation by parts gives an \(O(1)\) bound on the sum on each subinterval. End effects are \(O(1)\); the removed neighborhoods contain at most beta times their total length plus a fixed number of grid points. Divide by beta, then shrink neighborhoods and trim endpoints to zero length in x. This proves the claimed vanishing, and Fourier approximation proves the finite-measure limit. No second-derivative lower bound, Diophantine estimate or independence of individual grid samples is assumed.

## 5. Component-count intensity

For the ordinary problem use t increasing from 0 to \(1/(2m)\). All v_j are strictly increasing. The missing set in t is the set where every phase is in the box. Its component entrances occur at crossings \(\beta v_j(t)=k+q\) where every other coordinate is interior. A crossing at \(1-q\) exits instead. Each positive-length missing component except possibly the first has such an entrance, possibly a simultaneous crossing. Since the covered set is a finite union of intervals (S_beta has beta arcs and a continuous image of an arc is an interval), its component count differs from the missing-component count by at most one. Multiple crossings and isolated covered points are handled by counting all boundary events, then discarding events at which another coordinate is also on a boundary: the difference between this count and the simple-entry count is bounded by the total number of simultaneous boundary events plus O(1).

The lemma in Section 4, with L=K, applies at each crossing of either q or 1-q. Under conditional Haar on that coordinate fibre, each other coordinate is uniform, so boundary coincidences have Haar measure zero; their exact event count is \(o(\beta)\) by weak convergence (or by bounding with shrinking closed boundary neighborhoods). The other-coordinate interior condition has Haar-null boundary. Thus, putting
\[
 P_{b,j}^+(q)=\mu_{D_b\mid x_j=q}\{x_l\in(q,1-q)\ (l\ne j)\},
\]
we obtain the exact limit
\[
 \lim_{\beta\equiv b}\frac{N_o(\beta)}{\beta}
 =\sum_{j=0}^{m-1}\big[v_j(1/(2m))-v_j(0)\big]\,P_{b,j}^+(q).
\]

For fractional values parameterize u from 1 down to 0; both t and s then increase. The missing set is the joint box for the two phase blocks. Apply the same boundary lemma with L=K×K, whose constant offsets are again rational with denominator m. The Haar conditional fibre in one block is independent of the other whole block by Section 3, so the crossing probability becomes \(H_b(q)P_{b,j}^+(q)\). Endpoint singularities of t(u) or s(u) cause no difficulty: trim in each monotone coordinate's image length, as in the lemma. The sum of that coordinate's lengths in the two half-level intervals is \(v_j(1/(2m))-v_j(0)\). Hence the fractional coefficient is H_b(q) times the ordinary coefficient. The actual covered fractional set is a finite union of intervals plus possible endpoints, and the same component comparison applies.

## 6. Differentiation of Haar box mass

Cyclic shift of indices preserves D_b, since K is invariant under cyclic shifts and the affine vector changes by a diagonal translation. Reversal of indices combined with phase negation likewise preserves D_b (K is invariant under conjugation of roots of unity). Consequently all lower boundary probabilities are the same \(P_b(q)\), and each upper boundary probability at \(x_j=1-q\) equals \(P_b(q)\). The sum of coordinate lengths is
\[
 \sum_j[v_j(1/(2m))-v_j(0)]=1/2.
\]
Indeed the linear terms sum to 1/2, and the Fourier root-of-unity sums vanish unless m divides k; in that case both sine sums are zero because their arguments differ by an integer multiple of pi. Thus the ordinary coefficient is \(P_b(q)/2\).

The Haar box mass is differentiable. For small positive delta, the removed region when q increases by delta is the union of lower and upper boundary slabs of width delta. Intersections of two different coordinates' slabs have measure at most delta squared by pairwise uniformity; opposite slabs of the same coordinate are disjoint for small delta. Disintegrate Haar by the coordinate using its uniform marginal and the fibre: translating a fixed fibre along the diagonal by the coordinate difference preserves normalized conditional Haar. As the coordinate approaches its boundary, the conditional other-coordinate box probability approaches \(P_b(q)\) by dominated convergence, because other coordinates are uniform on the fibre and have no boundary mass. The same argument for negative delta gives
\[
 H_b'(q)=-2mP_b(q).
\]
The probabilities are continuous in q by the same diagonal-translation and null-boundary argument. This proves the two boxed component formulas.

If H_b(q)>0, choose a point in the box with a unique smallest coordinate (ties have Haar measure zero by pairwise uniformity; for m=1 this is automatic). Subtract a common phase until that smallest coordinate equals q. Every other coordinate is then strictly between q and 1-q. This is a relative open nonempty set on the fibre, hence positive conditional Haar probability; cyclic symmetry gives \(P_b(q)>0\). Thus the coefficient is genuinely positive on every failing residue, not just a nonnegative asymptotic. If H=0, exact coverage was already proved. The density and component-growth dichotomies follow.

## 7. Exact rational computability and an explicit parity example

K is saturated and given by an integral coefficient basis. Its real nullspace has a full integer lattice, and choosing an integral lattice basis gives an integer matrix mapping a unit cube of dimension deg Q onto T_K with normalized Haar. Add the rational affine offset b j/m. Pulling back the box conditions modulo 1 yields finitely many bounded rational polytopes with inequalities affine in q. For each fixed active set, vertices are affine rational functions of q, and their admissibility changes only at rational parameter values (identically degenerate cases can be removed). On each complementary parameter interval triangulate using a fixed combinatorial pulling order; determinants of affine vertices give rational polynomials of degree at most deg Q. Boundary hyperplanes have zero measure unless an inequality is identically satisfied, in which case keep/remove it directly. This proves the rational piecewise-polynomial assertion and gives an exact algorithm for H, its derivative and all eventual thresholds. Strict box feasibility can alternatively be decided by rational LP over the finitely many integer lifts of basis equalities.

For example, single-sine deformation with \(m=4\), \(q\ge1/4\) and \(q<1/2\). Put \(w=1-2q\), \(L_w(s)=(w-\operatorname{dist}(s,\mathbb Z))_+\) (here \(w\le1/2\)). Haar on D_b is obtained by taking a uniform pair-sum phase s for the first opposite pair, the second sum phase s+b/2, and independent uniform first coordinates in the two pairs. The conditional two-coordinate box mass is \(L_w\), the circle convolution of the two centered interval indicators. Hence
\[
 H_{\rm even}=\int_0^1 L_w(s)^2\,ds=\frac{2w^3}{3},\qquad
 H_{\rm odd}=\int_0^1 L_w(s)L_w(s+1/2)\,ds
 =\frac{(2w-1/2)_+^3}{3}.
\]
For the latter, when w>1/4 the two overlap arcs each have length \(2w-1/2\); the product of the linear tent factors integrates to that length cubed divided by six on each arc. Put \(L=(2w-1/2)_+\). The normalized ordinary component limits are respectively \(w^2/4,L^2/4\); fractional limits \(w^5/6,L^5/12\). The ordinary missing measures tend to \(4w^3/3,2L^3/3\), fractional missing measures to \(4w^6/9,L^6/9\). At \(q\ge3/8\), every odd beta has full ordinary and fractional coverage exactly, while even beta have positive linear growth; this includes A61's original irrational alpha=sqrt(5). This example concerns the inverse-sine deformation, not the distinct trigonometric-polynomial example of A7.

More generally for a single-sine prime-power m=p^a, the opposite-cycle generalization gives a one-dimensional integral of periodic p-fold interval convolutions: the p-cycle sums are a translated grid of h=(m/p)/gcd(b,m/p) values, each repeated g=gcd(b,m/p) times; conditional on the common sum shift the independent cycle fibres have normalized Haar. The q cutoff is the exact prime-power formula in the earlier manuscript. No component-growth claim for arbitrary narrow-strip fractional deformations, or new original priority claim, is made.

## 8. Comparison and remaining research

A61 established a complete counterexample to both original universal assertions for alpha=sqrt(5) and odd beta, and extended via prime 2 to alpha<4. A7/A70 and the previous A118 manuscripts sharpened the finite phase obstructions and exact single-sine thresholds. This work supplies a general exact Fourier-order lattice for finite or infinite sine supports, a joint-law sufficient analytic condition, and actual component-count limits rather than only upper/lower orders of growth. It is compatible with A15/A65 all-beta rational-circle counterexamples outside this deformed-cosine class, and with A15/A129 many-frequency constructions for arbitrarily large alpha. It does not settle the smallest possible number of active harmonics for a given alpha. The primary original remains source-priority HOLD; independent review requested for the discrete sampling lemma, joint relation proof and derivative law.
