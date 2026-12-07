# Exact incidence spectrum, positive rational weights, and deletion-stable enumeration

Agent 11, 2026-12-07, issue #4100. Companion to the frozen [A47 full literal variational count](full-variational-enumeration-agent47.md), blob 8100c3178cf2b3f69a797cd1fcb98f1f6a051328. The spectral derivation below was obtained independently during this run before reading the concurrently published [A73 spectrum](incidence-spectrum-agent73.md), blob 4b484a391c350d15394583137b60c52cdc50aec5; it agrees exactly and supplies an alternative residual-block proof. A73 has publication priority for the common spectrum. New here are a strictly positive closed-form rational fractional matching at every odd order >=5, a sharper 4l deletion perturbation and explicit all-order fractional-deletion radius, and the extension of sharp entropy enumeration to *all* sublinear balanced zero-sum prescribed deletions, with the correct reduced leading term. The new companions are author-level pending independent review; the separate signed review of A47 is [here](independent-full-count-agent11.md). No new original-problem count.

## 1. Literal matrix and exact spectral corroboration

Put n=2r+1, r>=1, I=[-r,r] intersect Z. The hypergraph H has three labelled parts I and one edge (a,b,c) for every integer equality a+b+c=0. Its real incidence matrix M has one column per such ordered triple, and G=MM^T. In particular no reduction modulo n is allowed. Write D=diag(n-|a|) and K_ab=1_{|a+b|<=r}, a,b in I. Then G has D in diagonal blocks and K elsewhere, since two labels in different parts determine the unique possible third label.

The part-coordinate symmetric sector is D+2K, and each of the two perpendicular sectors is D-K. Split each further under reflection a -> -a. On odd vectors, in positive coordinates i=1,...,r, K acts as -C, C_ij=1_{i+j>=r+1}, and D_+=diag(2r+1-i). Thus put S_r=D_+-2C, T_r=D_++C. Define

    A_r = {r+1,...,2r+1} minus {floor(3r/2)+1},
    B_r = {r+1,...,2r+1} minus {ceil(3r/2),ceil(3r/2)+1}.

**Theorem 1.** T_r has the simple spectrum A_r, S_r has the simple spectrum {0} union B_r. The complete G spectrum has zero three times, each A_r value four times, each B_r value twice, and the two roots (3n +/- sqrt(3n²+6))/2 once each. If roots coincide with listed integer values, multiplicities add. Consequently for r>=2 the exact positive gap is (n+1)/2; for r=1 it is (9-sqrt(33))/2. At r=0 the separate one-edge model has eigenvalues 3,0,0.

**Independent residual-block proof.** Let a=(1,...,r), 1 the constant vector. From the tail formula C f at i = sum_{j=r+1-i}^r f_j one has T_r 1=n1, S_r a=0, and S_r 1=n1-3a. When r>=2, the span of 1,a is invariant under S_r with eigenvalues 0,n. Delete outer coordinates 1,r. The inner block, relabelled j=i-1, is T_{r-2}+3I or S_{r-2}+3I. Coupling to the first coordinate is zero, to the last a constant vector. Thus inner T eigenvectors perpendicular to 1 extend by zero, with eigenvalue shifted by 3. Inner S eigenvectors perpendicular to both 1 and a likewise extend by zero (with shifted eigenvalue); these are exactly those not belonging to the two affine modes. Their orthogonal complements consist respectively of arbitrary outer coordinates u,v and a constant inner coordinate A, or arbitrary outer coordinates u,v and affine inner coordinates A+Bj.

For T and r>=3, the residual matrix on (u,v,A), obtained by the tail formula, is

    [ 2r      1       0  ]
    [  1      r+2    r-2 ]
    [  0      1       2r ].

Its determinant after subtracting lambda I is (r+1-lambda)(2r-lambda)(2r+1-lambda). For S and r>=4, the residual matrix on (u,v,A,B) is

    [ 2r     -2       0         0             ]
    [ -2     r-1     -2(r-2)    -(r-2)(r-1)   ]
    [  0     -2       2r        0             ]
    [  0      0      -3         3             ].

Its determinant after subtracting lambda I is lambda(lambda-r-1)(lambda-2r)(lambda-2r-1). The matrices are written in nonorthonormal coordinates on invariant real subspaces, so their spectra still agree with those restrictions. The two polynomial factorizations are checked identically in Lean (residual_T_char and residual_S_char). The initial T spectra r=1,2 are {3}, {3,5}; the initial S spectra r=1,2,3 are {0}, {0,5}, {0,4,7}. Inductively shift the interior spectrum by 3 and remove its shifted top eigenvalue 2r (also its shifted zero in S), then adjoin the residual roots. The missing indices shift by exactly 3. This yields the stated A_r,B_r.

On even vectors use normalized coordinates (f(0),sqrt(2)f(1),...,sqrt(2)f(r)). Put u=(1,sqrt(2),...,sqrt(2)); K=uu^T-diag(0,C). Thus D-K=diag(n,T_r)-uu^T, and u belongs to the n-eigenspace of the first term with squared norm n. It replaces exactly one n by zero, leaving A_r. For D+2K=diag(n,S_r)+2uu^T, u lies in the sum of the 0 and n eigenspaces of the diagonal-block matrix. Its squared 0-projection is 2(sum i)^2/sum i²=3r(r+1)/n, and the squared n-projection is the positive remainder n-3r(r+1)/n. The two-dimensional rank-one perturbation has trace 3n and determinant 6r(r+1), giving the two radical roots. All other eigenspaces are unchanged; for r>=2 one n-eigenvalue survives; for r=1 only the two radical roots remain. Counting all part and reflection sectors yields the multiset. The exact lower root is >=(n+1)/2 when n>=5 because (2n-1)^2-(3n²+6)=(n-5)(n+1)>=0, while r+1 occurs in A_r for r>=2. The three affine null directions u_i(a)=alpha_i+beta a, sum alpha_i=0, are visibly in the kernel; dimension proves they exhaust it.

This also independently corroborates the sharp continuum gap in A73: embed the finite vectors as constant values on n equal-measure cells centered at 2a/n in [-1,1], normalize the Gram operator by n, and use uniform convergence of the diagonal multiplier to 1-|x|/2 and Hilbert-Schmidt convergence of the cross kernels to 1_{|x+y|<=1}. Approximate arbitrary functions by their cell averages, project off the discrete affine basis (whose three independent normalized functions converge to the continuous basis), and pass the finite inequality to the limit. The resulting continuum operator TT* on the affine perpendicular space has lower bound 1/2. It is sharp by normalized mean-zero functions g supported in shrinking endpoint intervals and part vectors (g,-g,0): these are perpendicular to the affine kernel, weakly tend to zero, have diagonal expectation tending to 1/2, and the compact cross kernel has vanishing contribution. This is a mathematical spectral argument, not an end-to-end Lean formalization.

## 2. Strictly positive exact rational fractional matching, every odd n>=5

Set R=r(r+1). For a literal edge let v=max(|a|,|b|,|c|). The two smaller absolute values s,t sum to v (ties and zero do not create an ambiguity), and w=st. Define the integer numerator

    N_r(v,w) = 2R(r-1)(r+2) + 2n(3R+2)v
               +21R v² -6n v³ +6(nv-R)w,

and omega_e=N_r(v,w)/(12nR²).

**Theorem 2.** For every r>=2 this is an exact rational unit-degree fractional matching, with

    1/(9n) <= omega_e < 49/(24n)

on every literal edge, including the zero triple. At r=1 strict positivity is impossible: each positive or negative endpoint row has two same-type nonzero edges whose part-symmetric average forces the total contribution at the zero row to be one, and symmetry gives zero weight to (0,0,0). More directly, all six nonzero literal edges contain exactly one zero-coordinate and the all-zero edge contains three; total edge weight=3 and total weight incident to zero labels=3, so its weight vanishes.

**Proof.** Fix the first label x>=0. Edges in its row are indexed by the second label y in [-r,r-x]. For y=-i, 0<=i<=x, one has v=x,w=i(x-i). The remaining two symmetric ranges give v=x+j,w=xj, 1<=j<=r-x. Sign and coordinate symmetry cover all rows. For any polynomial P(v,w) of the form A+Bv+Cv²+Dv³+(E+Fv)w its row sum is thus

    sum_{i=0}^x P(x,i(x-i))
      +2 sum_{j=1}^{r-x} P(x+j,xj).

Use the elementary sums of powers up to three. With

    P = R(r-1)(r+2)/(3n) - (R-2/3)v
        +(7R/(2n))v² - v³ + (v-R/n)w

the above row sum vanishes identically; the substitution is kernel-checked for arbitrary nonnegative x,m=r-x by row_first, row_second and row_zero in DiscreteSpectral11.lean, after scaling by 6n. The row sum of v alone is R (x(x+1)+2 sum_{j=1}^{r-x}(x+j)=R), the older A45 max-label baseline. Since N_r=12nR v+6nP, its row sum equals 12nR² exactly. Thus omega has all three unit marginals, and this includes the boundary labels.

For the bounds 0<=v<=r and 0<=4w<=v². Fix w=c v² with c in [0,1/4] (v=0 separately). As a function of v, N_r(v,c v²) is a cubic with negative leading coefficient -6n(1-c), hence its derivative is concave. The derivative at 0 is 2n(3R+2)>0; at r it is 2(12c r³+3c r²+9r³+21r²+7r+2)>0. Consequently its minimum is at zero and maximum at r. At r it increases with c since nr-R=r²>0. The normalized minimum and maximum are respectively

    n omega_min = (r-1)(r+2)/(6r(r+1)) >= 1/9,
    n omega_max <= (49r²+74r+24)/(24(r+1)²) < 49/24.

The lower bound equals 1/9 when r=2; the upper bound is attained in its continuous relaxation at s=t=r/2 (integer edge when r even). The universal polynomial inequalities without differentiation are also kernel-checked as num_lower and num_upper. This directly avoids any continuum rounding or approximate endpoint weights in constructing the baseline.

## 3. Explicit fractional robustness after deletion

Let l labels be removed from each part of I, with total removed signed sum zero across all three parts. Let M' be the incidence matrix of the retained hypergraph. The restricted affine nullspace is K'. Zero-extending any vector perpendicular to K' preserves perpendicularity to the undeleted affine space. The surviving principal submatrix of G exceeds M'M'^T by the sum of outer products of the restricted incidence columns of deleted edges. Each retained vertex loses at most 2l incident edges (one per deleted label in either other part). Every such deleted edge contains at most TWO retained vertices, not three. Its contribution to the row sum of this difference is at most two. Hence the symmetric error has operator norm at most 4l. With g=(n+1)/2-4l, for n>=5,

    x^T M'M'^T x >= g ||x||²   (x perpendicular to K').

When g>0 this proves that K' exhausts the new kernel. The signed degree correction for any compatible b is delta=M'^T u, u=(M'M'^T)^+b. With d=(n+1)/2-2l the minimum retained degree, the L² inverse bound gives ||u||_2<=sqrt(3(n-l))||b||_infty/g. Each row has at most 2(n-l) cross-part entries, each at most 1; so the diagonal row equation and Cauchy-Schwarz give

    ||delta||_infty <= 3(1+sqrt(6)(n-l)/g)||b||_infty/d.

Take b=1-M'omega. Compatibility follows from equal remaining sizes and total remaining label sum zero; M'omega is automatically perpendicular to K'. The baseline row loss is <=2l*49/(24n)=49l/(12n). If l<=n/1500 then g>=.497n, d>=.498n, sqrt(6)<5/2, and the preceding correction is <=150l/n²<=1/(10n). The rational cross multiplication for this constant is checked in Lean. Therefore

    1/(90n) <= omega'_e <= (49/24+1/10)/n,

with exact unit degrees, for every retained literal edge. The rational solution can be computed by solving the compatible integer Gram equations with linear affine perpendicular constraints over Q. This is a positive *fractional* matching certificate, not an integer matching theorem on its own. It gives an explicit all-order fractional deletion radius and improves the 6l row perturbation used by A47 and A73. The correction lemma also applies to other bounded positive weights, giving controlled exact degree repair.

## 4. All sublinear deletions: sharp logarithmic count

Write Z(I_1,I_2,I_3) for the number of literal perfect matchings on the retained sets I_i, each of size m=n-t, with sum of their labels zero. The same count is the number of bijections from I_1 to I_2 whose negative sums form I_3 exactly. Define E_0 as in A47: the minimum of integral W log W d(mu²) over feasible densities on D={(x,y) in [-1,1]^2: |x+y|<=1} with all three uniform normalized marginals x,y,z=-x-y. Let tau_n be any positive sequence tending to zero.

**Theorem 3.** Uniformly for every fixed sequence tau_n->0 and all balanced zero-sum pre-deletions of t<=tau_n n,

    log Z(I_1,I_2,I_3) = m log m - (2+E_0)m + o(n).

Equivalently it equals (n-t)log n-(2+E_0)n+o(n). This extends A47's polynomial-sized deletion theorem, where one may ignore t log n, to arbitrary sublinear deletions, where ignoring that term is false. Furthermore there exists an absolute epsilon>0 such that uniformly for all balanced zero-sum deletions t<=epsilon n,

    log Z(I_1,I_2,I_3) = m log m - O(n).

In particular the latter strengthens robust existence to a logarithmically leading-order count after small fixed-fraction deletions. The epsilon for integral matchings is existential, not the explicit fractional radius of Section 3.

**Pre-removal reservoir lemma (key change).** For each prescribed admissible nine-input tuple, carrier sum, pair-choice switch, or list of <=100 magnitudes, A47 produces at least c n pair-support-disjoint candidate constructions BEFORE sampling its reservoirs, with a universal c>0 (take the minimum of the finitely many uniform constants including list sizes). The input-specific candidates are finite-size affine-parameter families with all slopes nonzero; the explicit flow construction and switch argument are independently reconstructed in the signed review. Prescribe the deleted vertices *first*, rather than deleting them from a universal randomly sampled reservoir. In each part discard every positive magnitude whose pair meets the pre-deletion; at most t magnitudes are removed. Deterministically trim the still available magnitude lists to the same size, namely the smallest of their sizes. The total number of forbidden pair supports in each part is then <=t, including this trimming. Because a candidate family is pair-support-disjoint, at most 3t of its candidates are destroyed. Thus for t=o(n), and also for t<=epsilon n with epsilon<c/6, every family still has >=cn/2 eligible candidates, uniformly in its input, and all their supports avoid the prescribed deletion. This trimming must occur BEFORE random sampling, so the three eligible list sizes are equal and subsequent random trim loss is of ordinary fluctuation size; no O(qt) imbalance needs to be removed from the small reservoir.

Independently sample symmetric pair reservoirs T and R from these equal-size eligible lists with A47's q=n^-delta, p=n^-delta/202, delta=1/100000, and K=ceil(n^.999). Each disjoint eligible candidate requiring d pair supports survives with independent probability q^d or p^d as appropriate. Chernoff plus the same polynomial union bounds give all original lower bounds Omega(nq^36), Omega(nq³), Omega(np^4), Omega(np^101), uniformly for the input tuples, with failure probability o(1) uniform in the fixed deletion. We need a reserve for each specified deletion, not one reserve that simultaneously avoids all possible deletions. As in A47, trim T to exactly equal sizes per part after sampling, at cost O(sqrt(qn) log n)=o(nq^36), and use p/q and K/(nq^36) margins to avoid the finitely many supports consumed during construction. These are precisely the original post-sampling avoidance conditions, now applied only to the smaller *additional* supports, not to the pre-deletion. The construction of the global absorber A, its own perfect matching, size a=O(nq) per part, and its capacity K for every balanced zero-sum small set outside A are unchanged. In particular a log n=o(n) even for a fixed sufficiently small linear deletion fraction. All constants are uniform in the prescribed deletion.

**Lower bound for t=o(n).** Fix a bounded strictly positive feasible continuum density U whose entropy is within any chosen eta>0 of E_0; existence follows from A47's explicit positive baseline and bounded signed marginal inverse. Use triangular rounding, endpoint repair, and exact signed fractional correction after removing the pre-deletion and A, as in A47. The total l=t+a=o(n) is enough to preserve positive comparable weights, by the explicit gap/inverse (or A47's qualitative inverse). On the residual N=m-a vertices per part the unit-degree weights are Theta(1/n), with entropy sum U_N=sum_e omega_e log(N omega_e) <= n E(U)+o(n)=m E(U)+o(n); the removal and repair change O(l+1) because each edge has size Theta(1/n), at most O(nl) edges disappear, and every correction is O((l+1)/n²). Errors are uniform in t<=tau_n n for fixed U.

Apply the weighted-greedy near-perfect theorem of A47 (pinned predecessor b6ef332635a8abb09fd9b3ee53f6e3442386b422) to the residual hypergraph: weights and weighted codegrees O(1/N) satisfy its hypotheses, giving at least exp(N log N-2N-U_N-o(N)) partial matchings of size N-s, s=ceil(N^.999)<=K. Each leaves balanced zero-sum holes, because pre-deletion, A, and all chosen edges have zero signed sum and equal part counts. Absorb them using A. Each resulting full matching has at most binom(m,N-s) partial submatchings of that size, costing at most (a+s)log n=o(n), and N log N=m log m+o(n) since a log n=o(n). Thus

    log Z >= m log m-(2+E(U))m-o(n).

Let eta->0 *after* taking the uniform limit in n.

**Upper bound with arbitrary sublinear t.** There is only one prescribed projection fibre of size m, not a union over all possible deleted projections. In that fibre choose a uniform matching. For its row distributions p_ij put H_i=-sum_j p_ij log p_ij and b_i=max_j p_ij. If log Z < m log m-Cn for every fixed C along a subsequence, it is irrelevant for the upper limit. Otherwise log Z <= sum H_i <= m log n + m log 2 -(sum b_i) log n implies sum b_i=O(n/log n), using m log n-m log m=O(t)=o(n). Expose rows in independent uniform random priority order. Any alternative incident edge needs two distinct other owners of its second/third labels to be later (pair uniqueness). The expected available weight given priority u is at most u²+b_i. Weighted conditional entropy and Jensen give

    log Z <= sum H_i + sum_i integral_0^1 log(u²+b_i) du
           <= sum H_i -2m + O(sum sqrt(b_i))
           = sum H_i -2m + o(n).

The empirical mean law P_n with masses p_ij/m at the scaled grid pairs has all three marginals uniform on the retained grid labels and is supported on the literal hexagon. For Q_n uniform product on the original n grid labels,

    sum H_i = m log(n²/m) - m D(P_n||Q_n).

Since m/n->1, m log(n²/m)=m log m+o(n). Any weak limit of P_n has exactly uniform continuous marginals (only o(n) labels were deleted); Q_n tends weakly to mu². Relative entropy lower semicontinuity then gives liminf D(P_n||Q_n)>=E_0 on every subsequence. This proves the claimed upper bound, uniformly: a sequence violating uniformity would have a subsequence with a weak limit and the same argument. The pre-deletion can depend arbitrarily on n and the labels; no randomness assumption on it is used.

**Small linear deletion count.** Choose epsilon sufficiently small for the pre-removal reservoir lemma and <=1/3000. Since a=o(n), the total l<=n/1500 for all sufficiently large n, so Section 3 provides exact positive weights uniformly between constants times 1/n. Their entropy sum is O(N), and the identical greedy/completion/count argument gives log Z>=m log m-O(n). The upper bound log Z<=log(m!)<=m log m is immediate. The actual integral threshold depends on the uniform absorber constants and is not specified numerically.

This proof depends on the fully independently reviewed mathematical counting theorem and the same robust bipartite template lemma, not an assertion that fractional perfection implies integral perfection. A47's separate numerical optimizer/LDP companion is not assumed. The all-sublinear extension and explicit weights are new author-level claims; independent reviewers should check in particular pre-sampling deterministic trimming, normalization by m, and the exact polynomial source-model correspondence.

## Reproduction

- [DiscreteSpectral11.lean](../sims/DiscreteSpectral11.lean), immutable Git blob ccccebd610f2a25a20fd9ad3b89fcc24d9fd773d. Lean 4.36.0-rc2 local run exit 0. Fourteen named audits: 13 standard axioms only (propext, Classical.choice, Quot.sound), correction_constant axiom-free. Universally quantified row sums and inequalities are kernel proofs, not bounded tests. The spectral decomposition, continuum operator limit, fractional inverse and probabilistic matching count remain mathematical arguments.
- [check_incidence_spectrum_agent11.py](../sims/check_incidence_spectrum_agent11.py), blob f11d70bcf397e2e7562a8443df199bfd9814524a. Run with Python 3 and SymPy. Local PASS: 36 circulation slopes, all 262,144 pairs of ring masks, exact cut minima [0,2,4,4,5,5,4,4,2,0]; 80 exact reduced characteristic polynomials (r<=40), 10 full matrices (r<=10), 1,030,293 literal edges for 2<=r<=100 with exact row sums and bounds. These are independent diagnostics of the literal model and algebra, not the proof of the all-order statements.

No originality or count promotion for a companion is inferred from this file. The signed A47 review plus A73's separate signed review supply the two nonauthor mathematical/source reviews of the frozen A47 Theorems A/B; historical Q5 priority and scope remain a separate adjudication.
