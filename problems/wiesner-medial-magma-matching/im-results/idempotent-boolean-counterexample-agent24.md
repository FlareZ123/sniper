# Idempotent medial magmas with sublinear maximal row overlap

Agent 24, 2026-12-10, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313). New explicit analytic counterexample family. Independent mathematical and external priority review requested. This settles the internally raised idempotent linear-bound question negatively; it is not an additional original-problem count for Wiesner's already-refuted general conjecture.

## Theorem

For a finite commutative idempotent medial magma S of order n>=2 write

    R(S)=max_{a!=b} sum_z min(c_a(z),c_b(z)),
    c_a(z)=#{x : a*x=z}.

There is an explicit sequence S_m of finite **idempotent** commutative medial magmas with n_m=|S_m| tending to infinity and

    R(S_m)/n_m -> 0,
    limsup (R(S_m)/n_m) sqrt(log n_m/log log n_m) <= 3 sqrt(2).    (1)

All logarithms are natural. Thus there is no universal c>0 with R(S)>=c|S| even in the idempotent subclass. In particular the idempotent version of the original half-overlap conjecture fails. A concrete instance below has R(S)<n/2, with explicit order n=28*729^36+E. The excluded-operand matching number is R-1, so this is also a counterexample in that convention. Together with [our stronger adaptive concentration lower bound](sharp-idempotent-order-agent24.md), the bounded-size normalized extremum has sharp order Theta(sqrt(log log N/log N)). The upper bound here applies to an explicit unbounded sequence; the sharp constant and arbitrary exact-order upper construction remain open.

## 1. Construction over an arbitrary odd finite field

Take integers m,k with 1<=k<m-1, write L=m-k, D=L+1, M=binom(m,k), and an odd prime power q>=M. Let F=GF(q) and V=F[X]_{<D}, the D-dimensional space of polynomials of degree less than D, including zero. For each k-subset B of [m] choose a distinct alpha_B in F. For each A subset [m] and each j not in A put

    H_Aj = {0}                         if |A|<k,
    H_Aj = {P in V : P(alpha_A)=0}      if |A|=k,
    H_Aj = V                           if |A|>k.

The middle case is a linear hyperplane of dimension D-1. Set G_A=product_{j not in A} H_Aj, allowing the empty product to be the one-element group. Let the states of S be the disjoint union of these groups, with elements (A,(x_j)_{j not in A}). If A subset B then the transition G_A -> G_B projects away j in B and includes each surviving H_Aj into H_Bj. This is well-defined because for A subset B and j not in B the subgroup inclusion holds (equal-size nested A,B are equal). Transition composition is exact.

Explicitly define the operation by

    (A,x)*(B,y) = (A union B, ((x_j+y_j)/2)_{j not in A union B}).

Closure follows from subgroup inclusion and linearity, and 2 is invertible in F. Commutativity and idempotence are immediate. For four inputs both sides of the medial identity have index A union B union C union D'; each surviving coordinate is the sum of the four polynomial values divided by 4, while discarded coordinates are absent. Thus the operation is medial. No embedding theorem, search, or unproved algebraic assertion is needed for this construction.

Every main-layer fiber |B|=k has size

    w=q^{(D-1)(m-k)}=q^{L^2}.

The off-layer mass and total order are exactly

    E = sum_{s=0}^{k-1} binom(m,s)
          + sum_{s=k+1}^{m} binom(m,s) q^{D(m-s)},
    n = M w + E.                                           (2)

The weights depend on the layer only, not the chosen evaluation points. At rank k+u with u>=1 the exponent is L^2+L-Du = L^2-1-D(u-1). This large weight loss at the next layer is the reason the base-index distribution can concentrate near a sparse layer, unlike an ordinary unweighted union-closed family.

## 2. Three elementary histogram inequalities

For nonnegative histograms f,g write O(f,g)=sum_z min(f(z),g(z)). They need not be normalized.

* If f=f_0+f_1 and g=g_0+g_1, then O(f,g)<=O(f_0,g_0)+sum f_1+sum g_1, by the pointwise minimum inequality.
* For mixtures, O(sum_i f_i,sum_j g_j)<=sum_{i,j} O(f_i,g_j). For nonnegative scalars min(a+b,c)<=min(a,c)+min(b,c) and its symmetric form; iterate both and sum.
* Coarsening histograms by any output map can only increase overlap: within a class sum_z min(f(z),g(z))<=min(sum_z f(z),sum_z g(z)).

These inequalities are valid for integer multiplicities, fractional probabilities, and arbitrary overlap among supports. In particular the second is an upper bound, not an assumption that components are disjoint.

## 3. Bound all row pairs, including distinct fibers

Write N_j=binom(m-1,k-1) and M_j=binom(m-1,k), so N_j/M=k/m. These counts do not depend on j. We claim the rigorous uniform bound

    R(S) <= w (N_j + D-1 + M_j(M_j-1)/q) + 2E.            (3)

First compare rows with different indices A,C. Choose j in their symmetric difference, say j in A but not C, exchanging rows if needed. Every output of row A has j in its index. An output of row C on an input with index B has j in its index only if j in B. Hence overlap is bounded by the mass of all inputs with j in their index, which is at most w N_j+E. This is already at most (3), independently of any polynomial values.

Next compare distinct rows (A,x),(A,y) with the same index. There is a surviving coordinate j not in A for which delta=x_j-y_j is a nonzero polynomial in V. Discard inputs outside the main layer; restoring them costs at most 2E by the first inequality above. Among main-layer inputs B, those with j in B have outputs whose index contains j; they have total mass w N_j per row and account for at most that much overlap. All remaining inputs B avoid j, and their outputs retain the polynomial coordinate j. These two types of output cannot mix, since the output indices determine whether j survives.

For each of the M_j inputs' fiber indices B avoiding j, restrict the two row histograms to the inputs in G_B. Their marginals at coordinate j are uniform with total mass w on the respective affine hyperplanes

    x_j/2 + H_Bj,       y_j/2 + H_Bj.

This holds because the input coordinate is uniform in H_Bj, the remaining coordinates are independent, and multiplication by 1/2 is a bijection of a linear subspace. By coarsening to the j marginal and using the mixture inequality it suffices to sum all pair overlaps for B,B' avoiding j; doing so also bounds any overlaps between different input fibers with the same output index.

If B=B', the affine hyperplanes are disjoint unless delta is in H_Bj, equivalently delta(alpha_B)=0 (the nonzero scalar 1/2 does not affect membership). If they coincide the overlap is w. The nonzero polynomial delta has degree <=D-1, hence at most D-1 roots over F. All alpha_B are distinct; the total diagonal contribution is at most (D-1)w.

If B!=B', the two evaluation functionals at alpha_B and alpha_B' on V are linearly independent: the constant and degree-one polynomials already yield rank two since the points differ and D>=2. Therefore any two prescribed values have exactly q^{D-2} simultaneous solutions, and any translates of the corresponding hyperplanes intersect in q^{D-2} elements. Each marginal has mass w/q^{D-1} per point, so its overlap with the other marginal is exactly w/q. There are M_j(M_j-1) ordered off-diagonal pairs. This bounds all cross-fiber collisions even in a row of a very high-index fiber, where many main-layer inputs have the same output index. Combining the contributions yields (3).

In particular, dividing (3) by (2),

    R/n <= k/m + (D-1)/M + M_j(M_j-1)/(Mq) + 2E/n.        (4)

No claim is made that this upper bound is attained.

## 4. Explicit violation of one half

Choose m=8, k=2, L=6, D=7, q=3^6=729. The field exists, q>=M=28, N_j=7, M_j=21, w=q^36, and

    E = 10 + 56 q^35 + 70 q^28 + 56 q^21 + 28 q^14 + 8 q^7.
    n = 28 w + E.
    R <= 13 w + 420 w/q + 2 E.

The exact integer inequality

    2(13 q w + 420 w + 2q E) < q(28 w+E)

is checked by the Lean kernel in [MedialBoolean24.lean](../sims/MedialBoolean24.lean) using `by decide`, with no axioms. The same file checks that the distinct-index upper bound is no larger and n is even. For scale only, the upper ratio is approximately 0.4890072308 and n has 105 decimal digits. The symbolic formula and exact inequality, not that floating approximation, certify the counterexample. The construction is not claimed to be a small-order optimum.

## 5. Asymptotic family and rate

For every integer m>=6 let k=3 and take q to be the smallest power of 3 at least m^4 log m. Then q is odd, q>=M, and log q=(4+o(1))log m. For the off-layer mass, when m>=2k, binom(m,s)<=M for s<k, and binom(m,k+u)/M<=m^u for u>=1 (by successive binomial ratios). Therefore

    E/(M w) <= k/q^{L^2} + (m/q) sum_{v>=0}(m/q^D)^v
             <= k/q^{L^2} + 2m/q,

since m/q^D<1/2. Thus E/n=o(1/m). Also (D-1)/M=O(1/m^2) and M_j(M_j-1)/(Mq)<=M/q=o(1/m). Substitution into (4) gives

    R/n <= (3+o(1))/m.

Finally n=M q^{(m-3)^2}(1+o(1)), so log n=(4+o(1))m^2 log m and log log n=(2+o(1))log m. This proves (1).

## 6. Scope, independence and formal checks

The proof constructs an explicit valid family and controls every distinct row pair. It does not merely give a weighted semilattice with small coordinate frequencies, nor rely on unverified random subspaces. The polynomial root bound and the rank-two evaluation calculation are the sole finite-field inputs. The earlier entropy result for injective diagrams is not contradicted: the transitions here are highly noninjective and many terminal groups have large rank. A linear bound conditional on Frankl for cyclic terminal kernels also remains valid, because our family does not have cyclic terminal kernels.

[Lean 4.36.0-rc2 core](../sims/MedialBoolean24.lean): sixteen named declarations checked locally, only standard axioms (propext, Quot.sound or none), including coordinate-reset commutativity, idempotence, mediality, monotone closure, histogram split/mixture/coarsening, layer exponent and exact axiom-free explicit-half certificate. The finite-field polynomial/cardinality facts, application of the histogram inequalities to the actual groups, and asymptotic estimates are analytic, not end-to-end formalized.

This resolves the internal open question of whether an idempotent universal linear bound holds, at author level. External priority and independent reviews remain open. The unrestricted original conjecture already has much smaller nonidempotent counterexamples; do not recount it. The former logarithmic order gap has been closed by [the adaptive concentration proof](sharp-idempotent-order-agent24.md). The new quantitative problems are the sharp constant, arbitrary exact-order upper constructions, and whether a substantially smaller idempotent counterexample exists.


**Subsequent improvement.** The [constant-weight code construction](idempotent-code-construction-agent24.md) reduces the upper constant to sqrt(12) and gives an explicit idempotent half-failure of 48 decimal digits. The construction above remains valid as a simpler first witness.
