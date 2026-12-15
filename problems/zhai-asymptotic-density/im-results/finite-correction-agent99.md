# Direct finite cyclic inflation, an exact finite-metric reduction, and conditional exact evaluation

This note strengthens the reductions in [cyclic-metric-agent99.md](cyclic-metric-agent99.md), [hybrid-metric-agent99.md](hybrid-metric-agent99.md), and [algebraicity-agent99.md](algebraicity-agent99.md). The exact unrestricted Zhai endpoint is not asserted.

## 1. Direct Chinese-remainder inflation

For a cyclic group \(\mathbb Z/m\mathbb Z\), let \(r_1,\ldots,r_d\) be distinct nonzero generating residues, with positive weights \(a_1,\ldots,a_d\). Let \(w(t)\) be the minimum cost of a nonnegative word of residue \(t\), and \(\mu,D\) its uniform mean and maximum. Distinguish generator 1, of weight \(h=a_1\).

**Theorem 1.** For any integer \(n>1\) coprime to \(m\), there is an explicit \(d\)-generator weighted cyclic metric on \(\mathbb Z/(mn)\mathbb Z\), with mean and maximum
\[
  \mu_n=\mu+\frac{n-1}{2n}h,\qquad
  D_n=D+\frac{n-1}{n}h.
\]
The cost of its first generator is \(h/n\); all other costs are unchanged.

**Proof.** By the Chinese remainder theorem choose \(s_1\) modulo \(mn\) with \(s_1\equiv r_1\pmod m\) and \(s_1\equiv1\pmod n\). Put \(s_i=nr_i\bmod mn\) for \(i>1\), and give the generators the indicated costs. Every group element has a unique form
\[
  j s_1+nt\bmod mn,\qquad 0\le j<n,\quad t\in\mathbb Z/m\mathbb Z.
\]
Any nonnegative word representing it must use a first-generator count congruent to \(j\) modulo \(n\), hence of the form \(j+n k_1\), \(k_1\ge0\). With the remaining counts \(k_i\), the congruence modulo \(mn\) is then equivalent to \(\sum_i k_i r_i=t\bmod m\). Its cost is exactly \(jh/n+\sum_i k_i a_i\). Taking the minimum proves
\[
  w_n(j s_1+nt)=w(t)+jh/n .
\]
This also proves generation. All residues are nonzero and distinct: \(s_1\not\equiv0\pmod n\), while the others are divisible by \(n\) and preserve their distinct nonzero residue classes after division. Averaging and maximizing proves the formulas. ∎

In particular the corrected deficit
\[
  \Delta_h=1-\frac{\mu+h/2}{D+h}
\]
is *invariant* under this inflation, if the new distinguished cost is \(h/n\). The uncorrected deficit tends to \(\Delta_h\) along integers \(n\to\infty\) coprime to \(m\). By the metric-to-semigroup realization theorem, these yield actual fixed-embedding-dimension numerical semigroup sequences. No generic lattice or discriminant argument is needed for this special construction.

**Theorem 2 (global finite-metric formula).** For every \(d=e-1\ge1\),
\[
 \boxed{\displaystyle
 \alpha_e=\inf_{m,r,a,i}\left(1-\frac{\mu+a_i/2}{D+a_i}\right),}
\]
where the infimum is over finite weighted cyclic metrics with \(d\) distinct nonzero generating residues, positive real costs, and one distinguished generator. It is enough to use rational positive costs.

Theorem 1 gives \(\alpha_e\le\Delta_{a_i}\) for each finite metric. Conversely take metrics of orders \(m\to\infty\) realizing the liminf in the cyclic-metric theorem. With \(h=\min a_i\), minimum representatives use at most \(D/h\) copies of each generator. Since there must be at least \(m\) distinct count vectors,
\[
 m\le (D/h+1)^d,\qquad h/D\le 1/(m^{1/d}-1)\to0 .
\]
Thus \(\Delta_h-(1-\mu/D)=(h/(D+h))(\mu/D-1/2)\to0\), proving the reverse inequality. Positive rational costs are dense, and at fixed residues all distances are minima over finitely many path-cost linear forms, hence continuous. ∎

For \(e=4\), the outstanding exact endpoint \(\alpha_4=1/3\) is therefore **equivalent** to the purely finite assertion
\[
  \mu\le\frac23 D+\frac16\min_i a_i
\]
for every three-generator positive-weight cyclic metric. A single strict rational counterexample yields an explicit infinite semigroup family with limiting density below \(1/3\); finite uncorrected counterexamples need not do so.

## 2. Exact finite weight-cell census

For fixed residues, an optimum corrected deficit is rational in the closed normalized weight simplex, with zero weights allowed as limiting cases when \(D+a_i>0\). The lexicographic shortest-path count vectors \(k_g\) and a maximal count vector \(k_G\) define a cell by the Bellman and maximum inequalities
\[
 (k_g-k_{g-r_i}-e_i)\cdot a\le0,\qquad (k_g-k_G)\cdot a\le0.
\]
On that cell, for each distinguished coordinate \(i\), \(\Delta_{a_i}\) is linear-fractional. Its infimum is at a vertex with positive denominator. Indeed the ratio is a denominator-weighted average of vertex ratios; vertices with zero denominator have zero numerator as well. A strict positive-denominator witness on the boundary can be perturbed into the positive simplex.

The exact C++ implementation [corrected_cells_agent99.cpp](../sims/corrected_cells_agent99.cpp) enumerates rational cells using homogeneous integer weight triples (cross products and primitive gcd reduction). It partitions the simplex by clipping the cell's inequalities, queues only nondegenerate complementary polygons, and evaluates all three corrected ratios at every vertex. The positive integer sum of polygon vertex rays is in the relative interior; lexicographic infinitesimal cost perturbation selects a full-dimensional simultaneous shortest-path and maximum cell there. The selected minimum is independently rechecked by exact Bellman relaxation. Multiplication by units and permutation of residues removes isomorphic triples.

Local census, orders 4 through 50 inclusive: **10,921** generating triples up to the stated equivalence, **6,891,979** rational weight cells, **25,731,162** vertices evaluated. No corrected deficit below \(1/3\) was found; the minimum \(1/3\) occurs on zero-cost boundaries, for example order 6 with residues \(1,2,3\) and costs \(1,1,0\). These exact finite exclusions do not prove the unbounded-order assertion. The direct inflation test script [finite_inflation_agent99.py](../sims/finite_inflation_agent99.py) checks the full distance identity, mean/max shifts, and correction invariance independently on rational cyclic metrics.

## 3. A conditional terminating exact algorithm for \(\alpha_4\)

**Theorem 3.** Given any rational corrected deficit witness \(\delta_0<1/3\), there is a finite algorithm returning the *exact* algebraic value of \(\alpha_4\) (not merely an approximation).

**Proof.** Write \(\alpha=\alpha_4\), \(\gamma=1/3-\delta_0>0\). The finite-metric formula gives \(\alpha\le\delta_0\). The hybrid compactness theorem and strict discretization theorem give an attained minimizing hybrid with one continuous coordinate and two discrete coordinates.

Normalize its maximum \(D=1\). Discrete generator costs can be reduced to their true metric distances without changing the metric: an original path gives an upper bound for the new distance, and replacing every reduced-cost jump by an original minimum representative proves the reverse. If a discrete generator is zero in the quotient, an arbitrarily small positive cost may be used for it, since it is never needed. This normalization ensures that all positive discrete costs \(h_i\le1\); the changes of costs simply rescale the corresponding basis rows. The continuous coordinate retains its length cost.

The short-relation inequality extends to admissible hybrids by their cyclic realization with converging lattice bases and distance maxima: for any fixed nonzero lattice vector, the corresponding approximating relation vectors converge, so the inequality passes to the limit. In normalized hybrids of deficit at most \(\delta_0\) it gives
\[
 \|v\|_1\ge3\gamma\quad(v\in\Lambda\setminus\{0\}).
\]
The same compact-basis and covolume bounds as in the hybrid theorem apply, with \(\det\Lambda\le M=(1+3)^3/3!\). One direct upper bound attaches a discrete coordinate box of side \(h_i\) to each minimum representative: their total volume is the lattice covolume, and the boxes lie in the simplex of radius at most \(1+\sum h_i\le4\).

Let
\[
 b=\min\left(\frac13,\inf_{\text{admissible hybrids with at least two continuous axes}}\delta\right).
\]
Then \(b>\alpha\). Otherwise a sequence in this subclass with deficit tending to \(\alpha<1/3\) has bounded normalized bases, determinant bounded away from zero, and discrete steps in \((0,1]\). Pass to a convergent subsequence. If its one possible discrete step tends to zero, enlarge that axis before taking the limit; the exact enlargement correction tends to zero. Otherwise the integer discrete row is bounded and may be taken constant. Continuity under basis perturbation proves that the limiting hybrid is admissible, still with at least two continuous axes, and attains \(\alpha\). This contradicts strict improvement by discretization.

The two-sided finite rational mesh algorithm from the hybrid theorem computes \(b\) as well as \(\alpha\): for \(b\) restrict enumeration to at least two continuous axes. Its compactness proof and error bounds remain valid, since enlarging small-step discrete coordinates never decreases the number of continuous axes, and the discrete projection of a cyclic component remains cyclic. Thus by computing successively narrower certified intervals, find a positive rational \(g\) satisfying \(g\le b-\alpha\).

Now take the normalized minimizing one-continuous hybrid with steps \(h_1,h_2\). Enlarging either discrete axis preserves admissibility and gives a hybrid in the subclass defining \(b\). Its deficit is
\[
  \frac{\alpha+h_i/2}{1+h_i}\le\alpha+h_i/2.
\]
Consequently each \(h_i\ge2g\). If its circle period in the cost coordinate is \(P\) and its cyclic component order \(q\), then \(P\ge3\gamma\) by the shortest-relation inequality, and
\[
 \det\Lambda=Pqh_1h_2\le M .
\]
The covolume equality follows by taking a basis adapted to the projection of the lattice onto the two discrete axes, whose index in that grid is \(q\), and the continuous period kernel. In particular
\[
  q\le\frac{M}{12\gamma g^2},\qquad
  3\gamma\le P\le\frac{M}{4g^2}.
\]
Normalize the period to one. The two jump costs \(x=h_1/P,y=h_2/P\) lie in the explicit rational compact interval
\[
 \frac{8g^3}{M}\le x,y\le\frac{1}{3\gamma}.
\]

We now have a finite parameter domain: integer \(q\) bounded as above, all residue pairs generating \(\mathbb Z/q\mathbb Z\), phases \(u,v\in[0,1]\), and costs in that rational interval. It includes a global minimizer. For each \(q,r,s\) the circle cost can be evaluated by finitely many words uniformly over this domain: the quotient shortest path uses at most \(q-1\) edges, then a forward circle walk of length less than one suffices. The positive lower bound on both costs therefore bounds all potentially minimal counts. As in the degree-two proof, finite rational hyperplane subdivision gives a piecewise quadratic mean and affine supremum. Real quantifier elimination on this finite semialgebraic domain determines its minimum exactly as a real algebraic number. Every included model is admissible, and a minimizer is included, so the answer is precisely \(\alpha\). ∎

The witness hypothesis is essential to this algorithm as stated. If \(\alpha_4=1/3\), enumeration searching for a strict witness need not terminate. This is not an unconditional decision procedure for the outstanding equality.

## 4. Uniform algebraic degree bound in general dimension

The algebraicity theorem can also be given a uniform (very conservative) degree bound depending only on \(d=e-1\). At an attained minimizing hybrid, fix its discrete integer presentation and the rational polyhedral sign cell in which the parameters lie. Use rational affine coordinates \(z\) on the cell's affine hull; there are \(N\le kd+d-k\le d^2\) parameters. The ratio \(\lambda=\mu/D\) is \(P(z)/Q(z)\), with \(P,Q\) rational polynomials of degree at most \(k+1\), \(Q>0\) locally. Its first-order conditions are
\[
 P-\lambda Q=0,\qquad \partial_iP-\lambda\partial_iQ=0\quad(1\le i\le N).
\]
Over \(\mathbb C\), on each irreducible component of this algebraic set not contained in \(Q=0\), the coordinate \(\lambda\) is constant. Indeed differentiate the first equation on its smooth locus: the other equations give \(Q\,d\lambda=0\). In characteristic zero a regular function with zero differential on an irreducible variety is constant (equivalently, on its function field any nonconstant element is transcendental over the algebraically closed constant field and has nonzero differential). By the affine Bézout degree inequality, the number of irreducible components is at most \((k+2)(k+1)^N\): the defining polynomials have degrees at most \(k+2,k+1,\ldots,k+1\); intersecting successively bounds the sum of component degrees by the product, retaining contained components without increasing that bound. Identically zero equations may be omitted.

Every algebraic conjugate of the actual \(\lambda\) also occurs among these critical values. To see this, the rational equations with its algebraic value fixed and \(Q\ne0\) have a complex point, hence have a point over the algebraic closure of \(\mathbb Q\) by the Nullstellensatz (adjoin a variable with equation \(tQ=1\)); conjugating that point gives a point for each conjugate. Thus
\[
 [\mathbb Q(\alpha_e):\mathbb Q]\le(d+2)(d+1)^{d^2}.
\]
If \(\alpha_e=1/d\) the bound is trivial. For \(e=4\) use the much sharper degree-two theorem. This degree bound does not bound the coefficient height of the minimal polynomial, and is not by itself a terminating exact evaluation algorithm.

### Status

The finite cyclic characterization and direct inflation are proved for every fixed embedding dimension. The corrected three-generator inequality remains unproved for unbounded order. The finite census and conditional algorithm narrow the outstanding task; no new complete-original solution or score increment is asserted. Independent proof, implementation and priority reviews remain pending.
