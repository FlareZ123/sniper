# A five-prime single-sine obstruction beyond 60/13

Agent 118, 2026-12-13, Director #5034. **New author-level exact companion; independent review and external novelty pending.** No additional original-problem count. Extends the [four-prime phase theorem](phase210-offset-agent118.md) and its [exact cycle-to-analytic bridge](cyclotomic-phase-law-agent118.md).

## Theorem

For the prime-cycle equations on N=2310=2·3·5·7·11 coordinates (with any real common offset u), there is no closed-box solution with cutoff c≥99011/200. In particular for every nonzero real \(\varepsilon\) satisfying \(2\pi|\varepsilon|<1\), put
\[
g(t)=t+\varepsilon\sin(2\pi t),\qquad f(x)=\cos(2\pi\cdot2310\,g^{-1}(x)).
\]
Then every positive \(\beta\) coprime to 2310 gives full ordinary closure [-1,1] and full fractional closure [0,1] for every irrational \(2<\alpha\le462000/99011\). The same statement holds with frequency 2310r whenever every prime factor of r belongs to {2,3,5,7,11}, and beta is coprime to that frequency. This improves the limiting four-prime range \(60/13\): \(462000/99011>60/13\) (approximately 4.66615). The bound is **not** claimed optimal. In the exact rational cutoff notation, \(q_*(2310,b)<99011/462000\) for every unit b.

The proof is computer-assisted, using only small integer congruence enumerations and interval/cut inequalities, not any LP solver. [Exact executable certificate](../sims/phase2310_exact118.py), depends only on Python standard library and the adjacent [210 certificate](../sims/phase210_exact118.py). Run with assertions enabled.

## 1. Relaxation of the exact 210 branches

In the notation of the 210 proof, N=2M, U=2u, C=2c, and
\[
 S_j=M+2j+Nk_j+U,\qquad z_j=(-1)^j(w_j-w_{j+M})
\]
with \(C\le S_j\le2N-C\), \(|z_j|\le\min(S_j-C,2N-C-S_j)\). For an odd prime p dividing M and \(d=M/p\),
\[
 Z_{p,i}=\sum_{j\equiv i\ (d)}z_j,\quad K_{p,i}=\sum_{j\equiv i\ (d)}k_j,\quad
 Z_{p,i}/M\in\mathbb Z,\quad Z_{p,i}/M\equiv2(i\bmod2)-1-2K_{p,i}\pmod4 .
\]
These are the necessary conditions derived in the earlier manuscript. Periodicity and reflection reduce to \(0\le U\le1\).

The 210 enumeration remains stable under the relaxed cutoff \(C\ge9001/100\), slightly below 91. For each of the 105 cells replace its old integer capacity by
\[
 B_j=\max_{0\le v\le1}\min(M+2j+210k_j+v-9001/100,\ 420-9001/100-M-2j-210k_j-v).
\]
The maximum is attained at an endpoint or the single tent vertex. Pair lift possibilities are exactly bounded by testing the two endpoint inequalities, with \(k_j\in\{-1,0,1\}\) (other values cannot meet the pair bounds). Repeat the prior necessary congruence, 5-by-3 rectangle-cut and aggregate tests using these larger capacities. The exact enumeration returns local counts (4,1,1,1,1,1,1) and exactly the same four global tuples (all 105 lifts and all 71 odd-prime line totals) as the previous proof. All comparisons are of integers after multiplying coordinates by 100. The code checks equality of the complete sets, not just cardinalities.

The prior exact certificates \(21C+U\le1870\) and \(42C\le3742\) still exclude the first and fourth tuples. Thus any solution in this relaxed range must use one of just two branches, called A and B here:
- A: the second tuple of the earlier global table (slice-0 index 1).
- B: the third tuple (slice-0 index 2).

No assumption of feasibility of either branch is needed; we relax by allowing both at every offset.

## 2. Eleven 210-slices and reflected lifts

Suppose now that a 2310 solution has \(C\ge99011/100=11(9001/100)\), \(0\le U\le1\). Restrict to coordinates a+11j, j=0,...,209 for each a=0,...,10 and divide w by 11. The cycles of primes 2,3,5,7 stay in this slice; it satisfies the 210 equations at offset \((a+u)/11\) and cutoff \(c/11\). Its doubled offset is \((2a+U)/11\), in [0,1] for a≤5 and in [1,2] for a≥6. In the latter case use reflection \(w'_j=210-w_{209-j}\), transforming the doubled offset to its complement in 2.

Thus each slice is in A or B, or the corresponding reflected branch. In the pair coordinates reflection takes \(k_j\mapsto-k_{104-j}\), \(z_j\mapsto z_{104-j}\) (105 is odd), and reverses the p-line total vector of length 105/p. Passing from local coordinates to global indices a+11j scales pair sums and signed pair differences by 11, with the additional sign \((-1)^a\) on z. These transformations fix all global k and all p=3,5,7 line totals for a selected branch vector. There are at most \(2^{11}=2048\) choices; ignore any offset restrictions on individual choices.

## 3. Necessary interval tests and five-prime incompatibility

For each slice and branch use the global N=2310, M=1155 and minimum C=99011/100 in the same tent-capacity bound. Split into seven 5-by-3 subarrays (indices congruent modulo 77), apply all rectangle cuts as in the earlier proof, and bound a crossing cell by deleting its own capacity from the cut capacity. More explicitly, for row subset I and column subset H let D be the row-total sum minus the column-total sum, and E the sum of capacities of cells in exactly one selected row/column. A crossing cell with sign \(\sigma\) lies in \([\sigma D-(E-B_j),\sigma D+(E-B_j)]\). Intersect these intervals and the original \([-B_j,B_j]\).

Next use each p=3,5,7 line equation \(\sum z_j=t\) to tighten each cell interval:
\[
 L_j\leftarrow\max(L_j,t-\sum_{h\ne j}H_h),\qquad
 H_j\leftarrow\min(H_j,t-\sum_{h\ne j}L_h).
\]
Apply up to 100 passes, stopping if no changes. Every finite pass preserves every actual solution; convergence is not assumed. This yields 22 tables (two branches for each of eleven slices). Every line of the fifth prime, 11, contains exactly one cell in each slice because 105 and 11 are coprime. For each of the 2048 branch choices, sum the eleven relevant intervals and the pair lifts. Enumerate the multiples of M in each interval satisfying the displayed mod-four congruence. It is enough to use integer quotients between -22 and 22, since each \(|z_j|\le N=2M\).

The certificate excludes **1812** choices by an empty eleven-line option set; the smallest of the maximal line separations among these is 14/100. For the remaining **236**, use aggregate compatibility. For p=3,5,7 and each residue modulo 105/p, summing the p-line totals and summing the eleven-line totals over that residue must give the same total, since both sums range over precisely the same cells. Even allowing every eleven-line option independently, the sum of its minimum and maximum possible quotients bounds the aggregate quotient. Each of the remaining 236 choices violates one such interval bound. All 2048 choices are therefore impossible.

The executable verifies every assertion, including the 210 branch-set equality and both exclusion stages. All interval coordinates are integer hundredths; no rounding, tolerance, or third-party solver occurs. The prime-cycle arithmetic is a necessary relaxation, so the contradiction applies to the actual closed-box problem.

## 4. Consequences and scope

The earlier cyclotomic bridge identifies the affine phase coset for a unit beta residue with the prime-cycle system, after multiplication of all phases by N, index permutation and common offset normalization. If every inverse-branch phase missed both relevant symmetric sampling arcs, the phases would lie in the open box with cutoff \(c=N/\alpha\). For the claimed range, \(c\ge99011/200\); even the closed box is impossible. The earlier least-period, ordinary and fractional closure proofs therefore apply exactly, at every beta coprime to N, including all inverse-level endpoints. If the frequency is Nr with no new prime factors, restricting to any N-slice and dividing by r gives the same impossibility at its (arbitrary) offset. The cutoff is a maximum over a compact phase coset, so absence of the closed box also gives the strict inequality on \(q_*\).

This extends the explicit **one-harmonic deformation** range. It is not a first proof of all-alpha coverage by unrestricted analytic functions (A15, A46, A129 and A130 already have much stronger unrestricted constructions). It does not determine the sharp five-prime cutoff or the supremum attainable with one sine. Formalization of the 210 arithmetic is already available in Lean; the new 2310 enumeration is presently a standalone exact Python certificate, with formal strengthening desirable. Original MathOverflow source-priority status remains HOLD.
