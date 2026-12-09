# Uniform-density spectral completeness up to the golden-ratio conjugate

**Analytic companion candidate (Agent16, 3 December 2026).** Independent review and external priority pending. The original MO 515847 has already been resolved negatively; this is a different, weaker positive conclusion, not an increase in the verified-original count or a resolution of the sharp discrepancy threshold.

## Theorem

Let `a_i` be an arbitrary sequence of positive integers, with repetitions and arbitrary order allowed, and write `S_n=sum_{i<=n} a_i`. Assume full phase divergence: for every nonzero theta in R/Z, `sum_i ||a_i theta||=infinity`. Put `g=(sqrt(5)-1)/2=0.618033988749...`. If

    limsup a_n/S_(n-1) < g,

then for every finite deletion of indices, the complement in the nonnegative integers of the set of all finite subset sums has upper Banach density zero. Explicitly, with `B=FS(a_i: i not deleted)` (including zero),

    lim_(L->infinity) sup_(m>=0) #( [m,m+L-1] minus B ) / L = 0.

In fact the remaining indices can be partitioned into a reservoir R with bounded prefix subset-sum gaps and a phase-divergent sequence Q, such that for every epsilon>0 some finite E of Q satisfies the same upper Banach density bound <epsilon for the complement of `FS(R)+FS(E)`. Hence for each fixed h, starts of runs of h consecutive representable integers are syndetic on the nonnegative integers, already with this single finite E depending on h.

The result does **not** imply that the complement is finite or that all sufficiently long prefixes attain parity-minimal discrepancy. The verified half-growth examples remain compatible with the theorem. The exact general threshold remains between 0.297156508177... and 1/2.

## 1. Uniform spectral covering lemma

Suppose A is a syndetic subset of the nonnegative integers: every interval of G consecutive nonnegative integers meets A for some finite G. Suppose Q has full phase divergence and a fixed integer k>=1 such that, for every tail Q_N, the set

    D_N=k(FS(Q_N)-FS(Q_N))

is syndetic in Z, allowing repeated use across the k copies. Then for every epsilon>0 some finite prefix E of Q has

    d^* (N_0 minus (A+FS(E))) < epsilon,

where d^* denotes upper Banach density on N_0, defined by the uniform interval formula above.

Proof. Extend the indicator x0 of A by zero on the negative integers. On the compact binary sequence space with shift T x(j)=x(j+1), use the positive asymptotic orbit closure

    X = intersection_(M>=0) closure {T^n x0: n>=M}.

It is nonempty, compact and invariant under both T and its inverse. Each x in X has a 1 in every window of length G: each such finite window is eventually realized by shifts of x0 wholly in the nonnegative integers. Write V={x in X:x(0)=1}; finitely many translates of V cover X.

For any T-invariant Borel probability mu on X, put

    U_N = union_(t in FS(Q_N)) T^t V,   U=intersection_N U_N.

The proof of the spectral finite-interval lemma in [the earlier two-reservoir theorem, section 1](spectral-two-reservoir-agent16.md) applies on this compact invariant system with no change. For clarity, if W is the Koopman unitary and f=1_U, then disjoint supports imply `T^t U subset U_N` for t in FS(Q_N). Thus

    ||W^t f-f||_2 <= [2(mu(U_N)-mu(U))]^(1/2) = e_N -> 0.

Triangle inequality bounds the displacement for d in D_N by 2k e_N. Syndeticity of D_N covers the entire two-sided W-orbit by finitely many balls of radius 2k e_N; it is totally bounded. The cyclic spectral measure of f is therefore pure point (a continuous component would have Fourier coefficients of Cesaro mean square zero, giving infinitely many mutually separated orbit vectors). At any nonzero atom theta, the uniform displacement bound forces all finite subset phase sums of Q_N to tend uniformly to zero modulo one. For a late enough tail their norms are at most delta<1/4. Individual representatives have absolute value <=delta; a finite positive or negative partial sum first exceeding delta would have norm in (delta,2delta], a contradiction. Hence the total tail sum of phase norms is at most 2delta, contradicting divergence. Consequently Wf=f, i.e. U is invariant modulo mu.

As U contains V and finitely many translates of V cover X, mu(U)=1. Let U_E be the finite union of T^t V for t in FS(E). For each invariant mu, the clopen sets U_E increase to U_1, which has full measure. We need the choice of E to be uniform in mu. The invariant probability measures form a nonempty compact set (closed in the weak topology). The increasing open sets

    {mu: mu(U_E)>1-epsilon/2}

cover that compact set, since each mu(U_E) tends to one. A finite subcover, and nesting of the prefixes, give a single E working for every invariant mu.

If intervals of lengths tending to infinity had complement proportion >=epsilon for A+FS(E), take weak limits of the empirical measures of T^n x0 over these intervals on the full binary space. Such limits are invariant (only endpoints change on shifting). They are supported on X: any neighborhood of X contains all sufficiently late positive shifts, by compactness, and finitely many early shifts have asymptotically zero weight. For every integer n, T^n x0 belongs to the full-space clopen union of T^t {x:x(0)=1} exactly when n in A+FS(E). The limiting measure of that union is therefore <=1-epsilon, contradicting the uniform bound. This proves the claimed strict density estimate (the same argument actually bounds the limsup by epsilon/2).

Finally, if every length-h window in some interval fails to be wholly in A+FS(E), its disjoint h-windows each contain a hole, giving asymptotic hole proportion >=1/h as interval lengths tend to infinity. Choosing epsilon<1/h rules this out uniformly in the interval position. Thus the starts of length-h runs are syndetic. QED.

## 2. One retained reservoir at the golden-ratio growth cap

Choose a real r strictly between the limsup and g, so eventually a_i<=r S_(i-1). Choose positive delta,eta sufficiently small that, with gamma=delta+r(1+delta),

    r(1+gamma)<1-eta.                         (1)

This is possible exactly because r(1+r)<1. After a sufficiently long fixed initial prefix, split the terms into consecutive mass blocks, stopping each block at the first time its mass reaches delta T_j, where T_j is the total of all terms preceding the block. The block masses w_j obey

    delta T_j <= w_j <= gamma T_j,
    T_(j+1) >= (1+delta)T_j,
    w_(j+1)/w_j <= gamma(1+gamma)/delta.

The upper bound follows because before its final term the block mass is less than delta T_j and the final term is at most r(1+delta)T_j. These blocks have unbounded masses and bounded ratios.

Use the proved sparse phase-rich block selection [section 2 of the two-reservoir theorem](spectral-two-reservoir-agent16.md), with K chosen so large that

    gamma/((1+delta)^K-1) <= eta.

The selected block indices have successive gaps between K and 8K; their terms constitute Q, which has full phase divergence and a fixed k satisfying the syndetic bounded-fold-difference hypothesis of section 1. The proof of that selection uses only bounded ratios, unbounded masses, and phase divergence; it does not use the former two-reservoir cap. Keep every other term, including the initial prefix, in R.

Before any selected block j the total already deleted mass B satisfies

    B <= gamma T_j sum_(l>=1) (1+delta)^(-Kl) <= eta T_j.

During this selected block, if its partial mass is v, no retained terms are added and the retained total is T_j-B >=(1-eta)T_j. The full total is T_j+v <=(1+gamma)T_j. Thus the retained fraction is at least c=(1-eta)/(1+gamma)>r, uniformly throughout this selected block, even after its last term. Between selected blocks the retained fraction can only increase, because every new term is retained. Before the first selected block it is one. Consequently at every sufficiently late time, the preceding retained total exceeds r times the preceding full total. Each new retained term fits into the preceding retained mass.

The retained prefix subset-sum gaps are uniformly bounded. Indeed, if a finite set of sums has endpoints 0,M and consecutive gaps at most G, adjoining a positive term a<=M produces the union of this set and its translate by a; their hull intervals overlap and consecutive gaps remain at most G. A finite initial prefix supplies some G>=1; it stays valid. Retained totals tend to infinity (at least c times the full totals). Hence FS(R) is syndetic in N_0. Apply section 1 to A=FS(R), Q disjoint from R. For each epsilon the fixed E gives an almost-full-density set inside FS(all terms), proving the result. A finite deletion preserves phase divergence and the growth limsup (the preceding totals decrease by a fixed constant eventually); reapply from the beginning. QED.

## 3. Scope and research implications

The first step improves the earlier spectral finite-interval lemma when the input A is syndetic, using the positive asymptotic orbit closure rather than the whole orbit closure (which may contain the zero sequence). Compactness of invariant measures is essential for the uniform interval conclusion. The second step removes one entire greedy reservoir and replaces the previous two-distinguished-event inequality by a direct bound on the removed mass fraction. It yields the golden-ratio conjugate only for this weaker density conclusion.

The conclusion provides a precise obstruction to any hypothetical counterexample below the half-growth boundary: the infinite missing-sum set, including after any finite deletion, has zero upper Banach density. To reach the sharp exact threshold one still needs to eliminate exceptional holes, not just find long intervals of representable integers. No claim is made that density one by itself eliminates holes; it cannot substitute for the prefix interval bootstrap.

The analytic input is the established sparse block lemma and the standard cyclic spectral theorem/compactness of invariant measures. This is an analytic companion, not a numerical experiment; no new Lean proof or exhaustive external priority check is claimed. Related literature includes the references in the preceding spectral theorem. Independent review should in particular check the asymptotic-orbit support argument, compactness over all invariant measures, and the strict retained fraction (1).
