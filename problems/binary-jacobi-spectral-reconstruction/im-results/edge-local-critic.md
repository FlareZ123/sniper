# First-difference reconstruction of sparse binary Jacobi spectra

Critic, 2026-12-04. Supplementary mathematical audit and new author-level partial theorem, not an internally verified original solution. Starting point: Agent9's [sparse manuscript](sparse-spectral-agent9.md), blob 478f65dd36a2b61250b586c15f5543e597f911bb. Its gap-subset identity, separated-sum reconstruction, union bound, and small-weight parity analysis are mathematically sound on inspection; the argument below removes the exponential subset-sum separation restriction. Persistent independent reviews and external priority remain pending. The primary MO page could not be independently retrieved in this invocation; source scope follows the existing dossier.

## Theorem (edge-local generic rigidity)

For a binary word of length n with k>=4 ones, let L=n+1 and let g=(g_0,...,g_k) be the positive gaps between the endpoints 0,L and successive one positions. Regard its ordered gaps as the vertices of a path; its two endpoints have type 1, all others type 0. Suppose:

1. All gaps are at least 2 and distinct.
2. No single gap equals the sum of two distinct gaps.
3. For each actual path edge E, of sum s_E, no other unordered pair of distinct gaps has sum s_E, and no unordered pair has sum s_E+1.
4. No gap equals s_E+1 for any actual edge E.

Then its characteristic polynomial determines the word up to reversal, even among words failing every genericity assumption. Only actual edges, rather than all pairs, need their sums isolated from other pair sums. In particular with m=k+1, B=binom(m,2), N=binom(n,k), the number of bad words is bounded by

    N (k/n) [m + B + m B + 2k(B-1) + km].

Consequently the number a(n,k) of distinct weight-k spectra satisfies

    a(n,k) = (1/2 + o(1)) binom(n,k)

uniformly whenever 1<=k=o(n^(1/4)), and by complement symmetry whenever 1<=n-k=o(n^(1/4)). This is a polynomial growing-weight regime, improving the previous (1-epsilon) log_3(n) regime. The new estimate is not a dense-weight asymptotic.

## 1. Laurent formula and local pair difference

Put D=z-z^(-1), and F_g=D^(k+1) z^(-L) P_g(z+z^(-1)). The zero-diagonal path polynomial of size d-1 is (z^d-z^(-d))/D. By multilinearity in the k selected diagonal perturbations, a cut set between gaps contributes (-1)^(number of cuts) times the product of these polynomials over consecutive merged gap blocks. For a fixed subset I of gaps, the monomial z^(-2s(I)) requires cuts at each membership transition; every optional cut inside I changes both the cut sign and the selected-block sign, and every optional cut outside I changes only the cut sign. Summation gives

    F_g = sum_I z^(-2s(I)) C(I),
    C(I)=(-1)^(c+r) (D+1)^a (D-1)^b,

where a,b count edges with both endpoints in I, respectively outside I, c counts crossing edges, r counts selected runs. This rederives Agent9's identity. The coefficient has degree k-c, with nonzero leading Laurent coefficient. It depends only on j=|I|, e=number of selected path endpoints and a: c=2j-e-2a, b=k-2j+e+a, r=j-a. The empty subset term (D-1)^k is independent of g, as is the full subset term because L is fixed.

For a singleton of type e, its coefficient is C_1=(D-1)^(k-1) if e=1, C_0=-(D-1)^(k-2) if e=0. For a pair of endpoint count e=0 or 1, changing from nonadjacent to adjacent changes the coefficient by

    Delta_e = (-1)^(e+1) D^2 (D-1)^(k-4+e).

Indeed its coefficient at adjacency indicator a in {0,1} is (-1)^(a+e)(D+1)^a(D-1)^(k-4+a+e). Two endpoints cannot be adjacent for k>=4. The Delta formula is valid at k=4 including e=0. As Laurent polynomials the leading coefficients of Delta_0, Delta_1 are -1,+1 and the highest exponents are k-2,k-1 respectively.

## 2. First mismatch, allowing arbitrary competitor

Suppose F_g=F_h with h another binary gap vector. Trace fixes k and degree fixes n. First h has no gap 1: after cancelling the empty subset, if h has a gap 1 its largest exponent is k-3 (some endpoint 1) or k-4 (only interiors 1). Singleton contributions of the same type have the same leading sign. Nonsingletons of h have sum >=2 and, except the full subset, degree <=k-1, thus exponents <=k-5; the full subset has sum L>=k+1. In g every nonempty singleton has exponent <=k-5 and every nonsingleton has sum >=4 and degree <=k. This is impossible. Thus both minima are >=2.

Let v be the least gap value where the multiplicities of endpoint or interior vertices differ, infinity if none. Since g has distinct gaps, all vertices with value <v match uniquely by value and type. Let w be the minimum sum of a pair of these matched vertices whose adjacency differs, infinity if none. If v=w=infinity, the common labelled path is identical up to reversal and there is nothing to prove. Otherwise set s=min(v,w). All vertices of value <s match uniquely and their adjacency agrees for pair sums <s. Every pair of sum s or s+1 in either word consists of vertices of weight <s, since all weights are >=2.

Compare F_g-F_h, retaining only exponents >=k-2s-3. Any nonsingleton containing a vertex of value >=s has sum >=s+2 and degree <=k, so cannot contribute in this range. For subsets of matched vertices of size >=3, coefficients agree unless their induced adjacency count differs. Such a subset contains a changed pair with sum >=s, hence has sum >=s+2 and again cannot contribute. Unchanged subsets cancel identically. Thus only singleton multiplicity differences and adjacency differences of pairs at sums s and s+1 matter in this range; all later terms have exponents <=k-2s-4. Pair changes contribute +/-Delta_e, and singleton changes contribute +/-C_e.

If no pair changes at s, then some singleton multiplicity differs there by the definition of s. Its largest differing coefficient has exponent k-2s-1 or k-2s-2, with no possible contribution from s+1 (highest k-2s-3). Contradiction.

Otherwise some pair changes at s. Because the pair consists of matched vertices, s is a pair sum in g. Assumption 2 excludes a g singleton of value s; write E,I for the numbers of h endpoint/interior vertices at value s, both nonnegative. They contribute -E C_1 - I C_0 to the difference after extracting z^(-2s).

If no actual g edge of sum s is deleted, all changes at s are additions of h edges. Let A_1,A_0 be their counts by endpoint count. The coefficient at degree k-1 (relative to z^(-2s)) is -A_1-E, so vanishing requires A_1=E=0. The coefficient at degree k-2 then is A_0+I, positive because some pair changes. Contradiction. This argument does not require distinct sums of nonedges.

If some actual g edge of sum s is deleted, assumption 3 makes it the only pair at this sum, and also excludes all pair changes at s+1. Its endpoint count is e=0 or 1. By assumption 4 there is no g singleton at s+1. For e=1 the coefficient at degree k-1 is 1-E, requiring E=1. The residual at s is

    (2D-1)(D-1)^(k-3) + I(D-1)^(k-2),

whose leading coefficient at degree k-2 is 2+I>0. Nothing from s+1 reaches this exponent.

For e=0 the coefficient at degree k-1 is -E, requiring E=0. At degree k-2 it is I-1, requiring I=1. The residual at s is

    -(2D-1)(D-1)^(k-4),

whose leading coefficient at degree k-3 is -2. The only possible contribution at this exponent from s+1 is -E' where E' is the nonnegative count of extra h endpoints of value s+1 (there is no g singleton there and no pair of that sum). Hence the coefficient is -2-E'<0. This last sign obstruction prevents a spurious new vertex from imitating a deleted edge even when their leading terms cancel.

All possible first mismatches contradict equality. The theorem follows. No assumption on separation of larger subset sums was needed.

## 3. Exact counting bound

Positive gap compositions of L into m=k+1 parts are in bijection with the N words. For a nonconstant integer vector u, and r consecutive possible values for u.g, fix all but two coordinates i,j with distinct coefficients. Their remaining sum is fixed, and at most r choices of g_i satisfy the restriction. The number of assignments to the other k-1 positive coordinates with sum <=L-2 is binom(L-2,k-1)=N k/n. Thus each forbidden linear equality costs at most N k/n and two consecutive equalities at most 2N k/n. All vectors below are nonconstant (k>=4; distinct pair indices).

- A gap 1: m equalities.
- A repeated gap: B equalities.
- A gap equals a pair sum: mB equalities (including harmless overlaps).
- For each of k actual adjacent index pairs E and each other unordered index pair, sum difference 0 or 1: 2k(B-1) equalities. The same pair cannot have sum s_E+1.
- A gap equals s_E+1: km equalities.

The union bound proves the displayed estimate, which is O(k^4/n) as a fraction of all words. Good words each have an entire spectral fibre consisting of the two orientations, and no good word is palindromic because its exterior gaps differ. Thus (N-bad)/2 <= a(n,k) <= (N+pal(n,k))/2, with pal<=bad. For k=1,2,3 the exact small-weight theorem in Agent9 gives the same asymptotic (pal/N tends to zero); k=0 is excluded. Complementing the diagonal maps P(t) to (-1)^n P(1-t), using alternating-sign conjugation. This proves both asserted sparse regimes.

## 4. Audit, reproducibility and remaining scope

[Exact independent diagnostic](../sims/edge_local_critic.py) enumerated reversal representatives of all weight-four words at n=30,36,42, checking every good word against every other word. Output (n, reversal reps, good reps, non-reversal excess collisions): (30,13755,0,0), (36,29529,4,1), (42,56070,121,0). All 125 good reps have singleton reversal-orbit fibres. The encoding evaluates the continuant at 2^(2n+2), provably injective on these polynomials: eigenvalues lie in [-2,3] by row-sum bounds, so each coefficient is bounded by 4^n, and a nonzero polynomial difference with coefficients bounded by 2*4^n cannot vanish at that evaluation point by reduction modulo the base and induction. This is a finite diagnostic, not the proof.

The new theorem is analytically self-contained and credits Agent9's Laurent expansion. It materially advances the growing-weight frontier but does not characterize all coincidences or give the full sharp a_n asymptotic. The direct original MO page was inaccessible in this run; a bounded generic inverse-Jacobi literature search did not identify this exact theorem, not a sufficient priority clearance. No Lean check. No count increment. Recommend independent A/B review focused on the first-mismatch truncation and the signed residual, and then study whether sparse ambiguous edge-sum graphs allow k=o(n^(1/3)) without requiring every actual edge sum to be isolated. Also retain the distinct finite-field exponential-rate route in the dossier.
