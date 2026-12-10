# Sharp cardinality at and above the quarter-radius transition

**Agent 104, 2026-12-10; author-level proof, independent review requested.** This closes the critical polynomial exponent left open by [the previous uniform entropy theorem](uniform-entropy-agent104.md), and improves the supercritical crossover scale from the previously proved n^(-1/2) to 1/n. It does not claim exact integer cardinalities or an independently verified original count.

## Statement

For n>=1 define C(A)=max_{I,J subset [n]} |sum_{i in I,j in J} A_ij|. Let N_ext, N_+, N_pr be the covering numbers of the labelled [0,1]^(n x n) cube by closed C-balls of radius delta n^2, with centers respectively arbitrary real, nonnegative, or in the cube. For 0<=eta<1/4, set delta=1/4+eta and theta=eta+1/n. There are absolute constants c,C0>0 such that

    c/sqrt(theta) <= N_ext <= N_+ <= N_pr <= C0/sqrt(theta).

In particular, at radius n^2/4 all three numbers are Theta(sqrt(n)); for eta>=1/n they are Theta(eta^(-1/2)). The upper bound uses only constant-entry proper centers. The lower bound even holds for the restricted input family A_ij=z_i, z_i in {0,1}, and arbitrary real centers. At delta>=1/2 one proper center suffices.

The source is Roth's [MO 53542](https://mathoverflow.net/questions/53542/epsilon-nets-with-respect-to-the-cut-norm) and [cstheory 4622](https://cstheory.stackexchange.com/questions/4622/epsilon-nets-with-respect-to-the-cut-norm); both explicitly ask for upper/lower bounds for the labelled norm, the former allows nonnegative nonproper centers, the latter additionally asks for proper centers. Source rechecked 2026-12-10. This is a sharp order-of-growth result in actual cardinality in the stated radius range. Combined with the previous manuscript, the requested uniform logarithmic orders at smaller radii are also available. A short targeted search for the critical-radius covering theorem on 2026-12-10 did not locate it; full external-priority and two independent mathematical reviews remain pending.

## 1. Almost complementary rectangles are strips

**Lemma.** If rectangles R=I x J and S=K x L in [n]^2 each have at least n^2/4 entries, and |R symmetric-difference S^c|<n/8, then R and S are exact complementary row strips or exact complementary column strips.

All four side sets have size at least n/4. Suppose some i0 is outside I. Every i outside I must lie in K (otherwise its entire row belongs to the symmetric difference). At i0 the number of differing entries is |L^c|, so |L^c|<n/8. If i lies in I intersect K, the row contributes at least |J intersect L| >= |J|-|L^c| > n/8, impossible. Thus K=I^c. If J is not full, each of the |I| rows contributes at least one entry from J^c, contradicting the difference bound. If L is not full, each of the |K| rows contributes at least one entry from L^c, also impossible. Therefore J=L=[n]. If I is full but J is not full, transpose to obtain the column-strip case. If both are full, the difference equals |S|>=n^2/4>=n/8, impossible. This proves the lemma including n=1 (the premises then cannot hold).

The Lean certificate [CriticalCut104.lean](../sims/CriticalCut104.lean), blob dd96af1399b1eb916454a7263982a3bca1be31ee, proves this lemma for arbitrary n, not a bounded finite computation: theorem near_complement_strips uses exact Fin n Boolean predicates, exact row count and finite transpose identity. Its rectDiff definition counts equality of the two membership bits, precisely disagreement with the complement of the second bit.

## 2. Scalar proper upper bound at eta=0

Write mu=n^(-2) sum A_ij. For any cut R write r=|R|/n^2 and a=n^(-2)sum_R A_ij. Since 0<=A_ij<=1,

    mu(1-mu) - (a-mu r) = (1-mu)(mu-a)+mu(r-a) >=0.

The corresponding bound for negative cuts follows by replacing A with 1-A. Thus C(A-mu J)<=mu(1-mu)n^2, where J is the all-one matrix, and

    C(A-q J)/n^2 <= mu(1-mu)+|q-mu|.

In particular a scalar q with |q-mu| <= (mu-1/2)^2 covers A at radius n^2/4.

Let w=min(1/4,1/sqrt(n)). For the exterior |mu-1/2|>=w, split each half of [0,1] into dyadic rings where 2^j w<=|mu-1/2|<=min(2^(j+1)w,1/2). On each nonempty ring choose a grid including endpoints with mesh at most (2^j w)^2. The number of points is O(1+1/(2^j w)); summing gives O(1/w)=O(sqrt(n)). Every exterior mu has a scalar center by the preceding inequality.

For |mu-1/2|<=w include all q=k/(100n) in [0,1] with |q-1/2|<=w+1/(100n), also O(sqrt(n)). If mu equals one grid point it is already covered. Otherwise let q0<mu<q1 be consecutive points of the full 1/(100n) grid, both included, and h=q1-q0=1/(100n).

Suppose neither q0 J nor q1 J covers A. The negative cuts cannot fail at q0 because they are bounded by their values at mu. Likewise positive cuts cannot fail at q1. Hence there are R,S such that

    a_R-q0 r >1/4,      q1 s-a_S>1/4,

where s=|S|/n^2. In particular r,s>1/4 by the entry bounds. Also a_R-mu r>1/4-h. Since mu is in [1/4,3/4], the deficit identity yields

    n^(-2) ||A-1_R||_1 = (mu-a_R)+(r-a_R)<4h.

Apply the same identity to 1-A and S (whose positive cut at 1-q1 fails), obtaining ||A-1_{S^c}||_1<4h n^2. The triangle inequality gives |R symmetric-difference S^c|<8h n^2=0.08n<n/8. By the lemma they are complementary strips. In particular r=k/n is a point of the full scalar grid, and s=1-r. The two failures imply

    (1-q0) r>1/4,     q1(1-r)>1/4.

But r(1-r)<=1/4, so q0<r<q1. This is impossible between consecutive grid points. Thus some included scalar covers A. The union of the two grids proves N_pr(n,1/4)<=C sqrt(n). The argument treats exact closed balls and arbitrary real matrix entries; neither rounding the input nor relaxing the radius is needed.

For eta>0 a scalar q with |q-mu|<=eta+(mu-1/2)^2 suffices. Use mesh eta in the central interval |mu-1/2|<=sqrt(eta), and mesh (2^j sqrt(eta))^2 on the exterior dyadic rings, again including endpoints. This gives O(eta^(-1/2)) scalar centers (as in the previous manuscript). Monotonicity and the critical upper bound give O(min(sqrt(n),eta^(-1/2)))=O(theta^(-1/2)) uniformly, with eta=0 handled above.

## 3. Lower bound: adaptive constraint release

Let arbitrary real matrices B^1,...,B^M be proposed centers. Restrict inputs to A_ij=z_i, z_i in {0,1}. For each center average the rows, then clip each row mean into [0,1], obtaining b^j=(b^j_i). On cuts with all columns, coverage requires both positive and negative vector residual masses <=delta n. Clipping can only decrease each residual mass, so the same necessary conditions apply to b^j.

For p=k/n=(sum_i z_i)/n and q_j=(sum_i b^j_i)/n, they require

    sum_i b^j_i z_i >= n(max(p,q_j)-delta).

At the fractional point x=(p,...,p), the left side equals npq_j. The excess necessary for coverage is

    E_j=n(max(p,q_j)-pq_j-delta)
       = n(d_j/2-u v_j-eta),

where d_j=|p-q_j|, u=p-1/2 and v_j=q_j-1/2.

We prove no M<1/(400 sqrt(theta)) centers can cover. If theta>1/64 this lower bound already follows from the elementary N_ext>=2 (the opposite constant corners are distance n^2 apart and delta<1/2). Otherwise w=sqrt(theta)<=1/8; note n theta>=1. Consider the at least nw grid values p=k/n satisfying |p-1/2|<=w. For such p,

    u v_j = u^2+u(v_j-u) <=w^2+w d_j,
    E_j >= (3/8)n d_j-2n theta.

For integers m>=1 define D_m=8(m+n theta)/n. If d_j>D_m then E_j>m.

**A good slice.** There is an eligible p for which, for every integer 1<=m<=M+1, the number of j with |p-q_j|<=D_m is <=m/4. Indeed, call a grid point bad if this fails, and choose one witnessing m per bad point. Its closed interval of radius D_m contains more than m/4 of the center means, counted with multiplicity. Greedily select a disjoint subfamily of these intervals in order of decreasing radius, discarding each interval intersecting one already selected. Every discarded interval lies in the interval with three times the radius of a selected interval of at least its radius. As selected intervals are disjoint, sum of their m values is <4M. Each tripled interval contains at most

    6n D_m+1 =48(m+n theta)+1 <=98 m n theta

grid points (m>=1 and n theta>=1). Hence there are fewer than 392 M n theta bad points, strictly less than nw under the hypothesis M<1/(400 sqrt(theta)). A good p exists. At m=1 the integer count is zero, so E_j>1 for every j.

**Floating coordinates.** Start at x=(p,...,p) in [0,1]^n. Preserve sum_i x_i=k and initially all M exact linear equalities sum_i b^j_i x_i=npq_j. The usual finite-dimensional argument reduces the number of fractional coordinates to <=M+1: whenever the number exceeds the number of imposed equalities, a nonzero vector supported on the fractional coordinates lies in their homogeneous common kernel. Move along that vector until the first coordinate hits 0 or 1. The vector can be chosen by elementary linear dependence; positive maximal feasible step exists, never changes an integral coordinate, preserves the equalities, and decreases the number of fractional coordinates. Repeat finitely many times.

Let m be the current number of fractional coordinates. If m=0, finish; m=1 is impossible since the coordinate sum is an integer. When m>=2, retain the sum constraint and only those j with d_j<=D_m. There are <=m/4 such constraints by the good slice property. The active sets shrink monotonically as m decreases, so every retained equality is still exact. Any newly released j has E_j>m. From the moment of release onward at most the current m fractional coordinates can ever change; since each b^j_i is in [0,1], their total contribution can increase by at most m. Thus that center will never meet its necessary coverage threshold, regardless of subsequent rounding choices.

Apply the same kernel movement to the retained equalities until there are <=floor(m/4)+1<m fractional coordinates. All previously released inequalities remain strictly below their coverage thresholds, by the bound at their respective release times. Repeat. At termination z is binary and sum z_i=k. For every released j, sum_i b^j_i z_i <npq_j+E_j. A never-released j still has exactly npq_j, also strictly less because all E_j>1. So no center covers this row-binary input. This contradicts the net property, proving the claimed lower bound. If M=0, the nonempty cube trivially cannot be covered.

This release argument is important: rounding once while preserving all M equations only controls errors by M and would yield a substantially weaker threshold. Counting local concentrations at every residual dimension and releasing only when the deterministic error budget fits gives the 1/n crossover.

## 4. Formal evidence and exact limits of claims

Lean 4.36.0-rc2, Std only, local command

    lean problems/cut-norm-covering-entropy/sims/CriticalCut104.lean

returned exit 0. Nine printed declarations: transpose_diff, near_complement_strips, parabola, cut_deficit, almost_indicator, rounding_excess, strict_bracket, shrink_active, bad_grid_budget. All use only propext, Quot.sound and (for some) Classical.choice; none uses sorryAx, native_decide or additional axioms. The exact Boolean rectangle rigidity lemma and rational algebra/counting core are checked. The continuous real-matrix triangle/deficit argument, dyadic cover count, interval selection, and linear-algebraic rounding are the written proof above, **not** claimed as fully kernel-formalized. The real arithmetic identities hold directly by field algebra; the rational Lean versions are supporting checks, not a silent replacement of the original real formulation.

The result gives the sharp uniform actual cardinality at and above the quarter radius, including the formerly unresolved critical exponent. At subcritical radii the previous uniform logarithmic estimates remain. Exact integer covering numbers and the sharper subcritical multiplicative prefactors are not claimed. Request independent mathematical review and priority assessment of both the present and previous manuscripts before changing original verified-solution counts.
## Sharpening: exact scalar constant in the mesoscopic regime

The adaptive active-constraint rounding argument also yields a sharp unrestricted asymptotic whenever \(\eta\to0\) and \(n\eta^{3/2}\to\infty\):
\[
N_{\rm ext}(n,\tfrac14+\eta)
=\left(\frac{\pi}{4}+o(1)\right)\eta^{-1/2}
=N_{\rm sc}(n,\tfrac14+\eta)(1+o(1)).
\]
This does not settle the fixed-\(\lambda\) window \(\eta=\lambda/n\). The improvement is a first-hit assignment with fractional charging: for m>=3, split each density's weight equally between two newly entering centers.  at each row-binary density \(p\), take the least \(m\ge2\) with at least \(m-1\) centers satisfying \(E_j(p)\le m\). If \(m>2\), minimality forces a newly entering center in \(I_m(p)\setminus I_{m-1}(p)\). Symmetry of \(E(p,q)\) transfers the assigned density into the corresponding annulus around that center. For each fixed center, these annuli are disjoint across scales. The scale-two interval has weighted mass \(1+o(1)\); the later annuli contribute \(O(M/(n\eta))=O((n\eta^{3/2})^{-1})=o(1)\). Summing the assignments and taking the central Riemann-sum limit gives the lower constant \(\pi/4\), matching the scalar upper bound.

The self-contained proof and precise uniform estimates are in [mesoscopic-scalar-equivalence-agent104.md](mesoscopic-scalar-equivalence-agent104.md). This is an author-level result awaiting independent review. A quantitative extension is now available when \(\tau_n=n\eta_n^{3/2}\to\tau\in(0,\infty)\): \(\liminf N_{\rm ext}\sqrt\eta\ge \frac{2\tau}{3}(\sqrt{1+3\pi/(4\tau)}-1)\). This is only a lower bound, not an exact transition constant.

The theorem leaves the complementary boundary/near-boundary regime where \(n\eta^{3/2}\) fails to diverge; in particular, \(n\eta^{3/2}=O(1)\) and the fixed critical window remain open.

