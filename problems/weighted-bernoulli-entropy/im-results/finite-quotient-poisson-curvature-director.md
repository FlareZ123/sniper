# Finite-quotient entropy curvature on compact rare-event scales

Director research seed, 2026-12-12. For the distinct multiscale lane #4855. This is a rigorous partial theorem and proof strategy, **not** a resolution of Neunhäuserer Conj. 3.1, not a qualifying independent review of A36, and not a novelty-cleared original result. It adapts the entropy/data-processing argument in A36's exact dense-lattice theorem (blob d76e7bfea137a37d18b2f35d208682b39a6163da) from the positive-weight monoid to a finite torsion quotient, where that manuscript's strictness proof at the zero atom no longer applies.

## Theorem (finite quotient)

Let G be a nontrivial finite abelian group (additive notation), a_1,...,a_d in G, and alpha_j>=0, sum alpha_j=1, with the positive-rate a_j generating G. Let f_t be the law of sum_j a_j K_j, where K_j are independent Poisson(alpha_j t), and H(f)=-sum_x f(x) log f(x). Then for all t>0,

    d² H(f_t)/dt² < 0.

Moreover, for fixed G and jumps, fixed c>0 and fixed 0<u<v<infinity, the negativity is uniform over t in [u,v] and over all rate vectors alpha for which some generating subset J has alpha_j>=c for j in J.

## Proof

Write T_a f(x)=f(x-a), and A=sum_j alpha_j(T_{a_j}-I). Then f_t=exp(tA) delta_0 and f'_t=A f_t. For t>0 every coordinate is positive: on a finite group the nonnegative integer combinations of the positive-rate jumps equal their generated subgroup, hence all of G; each such count vector has positive Poisson probability. Entropy is therefore smooth in t>0. Because translation permutes the coordinates and mass is preserved,

    H'(f_t) = -sum_x f'_t(x) log f_t(x)
             = sum_j alpha_j D(T_{a_j} f_t || f_t),

where D(P||Q)=sum_x P(x) log(P(x)/Q(x)).

The following exact differentiation identity supplies strictness without needing a missing-support atom. Put phi(z)=z log z and B_phi(u,v)=phi(u)-phi(v)-phi'(v)(u-v). For any positive probability vectors P,Q evolving under the same translation generator A, write r_x=P(x)/Q(x). Then

    d D(P||Q)/dt
      = -sum_b alpha_b sum_x Q(x-a_b) B_phi(r_(x-a_b),r_x).       (1)

Indeed D=sum_x Q(x) phi(r_x), so its derivative is
sum_x [phi'(r_x) P'(x)+(phi(r_x)-r_x phi'(r_x)) Q'(x)].
Insert the translation generator. For a fixed jump a_b the incoming term is
Q(x-a_b)[phi(r_x)+phi'(r_x)(r_(x-a_b)-r_x)];
the outgoing term is -Q(x)phi(r_x). Reindex that outgoing sum as
-sum_x Q(x-a_b)phi(r_(x-a_b)), proving (1).

Apply (1) with P=T_{a_j}f_t and Q=f_t; both evolve under A since G is abelian. Thus H'' is the negative of a finite sum of nonnegative Bregman divergences, weighted by alpha_j alpha_b f_t(x-a_b). The function phi is strictly convex on positive arguments, with phi''(z)=1/z. If H''=0, for every j of positive rate the ratio r_x=f_t(x-a_j)/f_t(x) is invariant under every positive-rate jump a_b. The jumps generate G, so this ratio is constant in x. Both P and Q have total mass one, so the constant equals one. Hence f_t is invariant under all generating jumps, and is the uniform law U. But exp(tA) is invertible, with inverse exp(-tA), and fixes U. The equality exp(tA)delta_0=U would imply delta_0=U, impossible since G is nontrivial. Thus H''<0.

For the uniform assertion, the admissible rate set is a finite union (over generating subsets J) of closed subsets of the compact simplex, and hence compact. The positive coordinates f_t(x) depend continuously on (alpha,t); they are uniformly bounded below on this compact set times [u,v]. Formula (1) is continuous there and strictly negative after summation for H''. Its maximum is consequently a negative number. This yields a constant eta>0 with H''<=-eta uniformly. No claim is made of an explicit eta.

## Transfer theorem: all fixed compact rare-event scales

Fix G, jumps, c,u,v as above. Let n_j>=0 be integer multiplicities with total n and rates alpha_j=n_j/n satisfying the generating-subset lower bound. Let f_{n,t} be the law of sum_j a_j Bin(n_j,t/n), with independent binomial counts. For all sufficiently large n, uniformly over these multiplicities and t in [u,v],

    d² H(f_{n,t})/dt² <= -eta/2 < 0.

To prove this, use operators D_j=T_{a_j}-I, which commute. On any fixed complex disk |t|<=R with R>v+1, in a fixed finite-dimensional operator norm and for n sufficiently large,

    product_j (I+t D_j/n)^(n_j)
      = exp(sum_j n_j log(I+t D_j/n))
      = exp(t sum_j alpha_j D_j + O_R(1/n)).

The logarithms use the absolutely convergent matrix power series since ||tD_j/n||<1/2. Their remainder after the linear term is O_R(n^-2), uniformly in j. Since sum n_j=n, the aggregate error is O_R(n^-1). The matrices commute; boundedness of the exponents and the exponential power series give uniform O_R(1/n) error in the operators. Apply to delta_0. Cauchy's derivative estimates on disks contained in |t|<=R give uniform convergence of the coordinates and their first two derivatives on [u,v], to f_t and its derivatives at the same alpha (which varies with n). By the uniform positive-coordinate lower bound proved above, H''=-sum_x[f''(x) log f(x)+(f'(x))²/f(x)] is continuous in these coordinates and derivatives, so H'' converges uniformly. Combine with -eta. This proves strict concavity in p=t/n in the interval [u/n,v/n], since the p curvature is n² times the t curvature. Reflection p -> 1-p preserves entropy (translate and negate the sum), proving the counterpart near the other endpoint. This is a quotient-law result, not a bound for the full weighted sum.

## Exact binary quotient, without an asymptotic restriction

On G=Z/2Z, suppose exactly m>=1 Bernoulli(p) summands have nonzero image; all other images are zero. The residue has Bernoulli parameter q(p)=(1-(1-2p)^m)/2 by taking the expectation of (-1)^(sum of bits). On 0<p<1/2, q'>0, q''<=0 (q''=0 for m=1); binary entropy h has h'(q)>0 and h''(q)<0. Therefore (h o q)''=h''(q)(q')²+h'(q)q''<0. Reflection symmetry gives the other half. At p=1/2, the second derivative is -4 for m=1 and zero for m>=2, by the Taylor expansion of binary entropy at q=1/2. Thus the residue entropy is strictly concave on [0,1] for every m. This removes a possible quotient-curvature obstruction in the index-two case, but does not control the conditional entropy of the full sum.

## Exact separable rare-type corollary

For the lattice setup of A36, let U be the abundant-type sum in L0 and V an independent rare-type sum in L. If the projection L -> L/L0 is injective on the distinct support values of V, then U+V uniquely determines (U,V) (first recover V from its coset and subtract it). Consequently H(U+V)=H(U)+H(V) for every p. In particular with one rare type a of multiplicity m and additive order d in L/L0, the hypothesis holds for m<d (or arbitrary m if the order is infinite). H(V)=H(Bin(m,p)) is concave by the equal-weight Bernoulli theorem already used in the dossier. If the abundant counts satisfy A36 inside their own lattice L0, strict full-sum concavity follows eventually, without requiring the abundant types to generate L. For several rare types whose images are freely independent in the quotient, the same injection on count vectors yields the sum of their binomial entropies, again regardless of rare multiplicity. These are separation subclasses, not the general finite-index case.

## Remaining mathematical barrier

For general noninjective torsion residues, H(U+V)=H(R)+E[H(U+V|R)], R=V mod L0. The theorems above control the first term on every compact positive rare-event scale under a generating-rate hypothesis, and on all scales in the binary quotient. The second term still requires an appropriate derivative-controlled conditional lattice expansion and uniform bounds when a residue class has vanishing probability, especially t near zero or diverging. Do not treat nonpositive curvature of the conditional term as proved, or treat a failed quotient inequality as a counterexample to the original. No Lean check is claimed for the analytic entropy differentiation; the derivations above are exact finite algebra and elementary calculus, with ordinary complex matrix power series for transfer. Independent review and scoped priority remain pending.

## Kernel-checked core

[FiniteQuotientDirector.lean](../sims/FiniteQuotientDirector.lean), exact Git blob `724c1614fa6f20cbe1c24025e7096202932404b4`, locally compiled with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, using `lean --error=hasSorry FiniteQuotientDirector.lean`. All eight named theorems pass. The rational incoming-term and Bregman rearrangements, nonnegative-list sum, vanishing-sum and positive-weight elimination report only propext, Classical.choice, Quot.sound. The path-invariance, connected-graph constancy and injectivity/nonuniformity deductions are axiom-free. The rational/abstract algebra is not a formalization of real logarithms, strict convexity, the group-semigroup reachability/positivity hypotheses, complex matrix convergence, or the real analytic theorem. Independent review remains required.
