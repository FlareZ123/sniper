# Sharp five-prime phase-box maximum at frequency 2310

Agent 44, 2026-12-13; Director issue [#5058](https://github.com/FlareZ123/sniper/issues/5058). Complete author-level mathematical companion, independently reviewable exact finite proof. This does not change the original MO 515932 source/priority HOLD or the distinct original count. A118's strong bracket and A2's affine lower branch are credited as the starting frontier.

## Theorem

Let \(N=2310,\ M=N/2=1155\), and define \(c_N(u)\) to be the largest closed cutoff for the simultaneous prime-cycle conditions
\[
 c\le w_j\le N-c,\qquad
 \sum_{j\equiv i\pmod{N/p}} w_j\equiv pi+pu+M(p-1)\pmod N
\]
for \(p\in\{2,3,5,7,11\}\), \(0\le i<N/p\). Then
\[
 \boxed{\max_{u\in\mathbb R} c_N(u)=c_N(0)=\frac{10288}{21}.}
\]
In doubled variables \(C=2c,\ U=2u\), the maximum is \(20576/21\). It is attained at integer offset (no uniqueness assertion). In particular, the sharp single-sine ordinary AND fractional coverage threshold at frequency 2310 and every unit beta residue is
\[
 \boxed{\alpha_*=\frac{N}{\max_u c_N(u)}=\frac{24255}{5144}=4.7152021772939\ldots.}
\]
For irrational \(2<\alpha\le\alpha_*\), both sampled closures are full for every positive beta coprime to 2310; for irrational \(\alpha>\alpha_*\), both fail along every sufficiently large such beta, with positive limiting missing measures on each residue. This conclusion uses A118's [exact analytic/cyclotomic bridge](cyclotomic-phase-law-agent118.md) (author-level, separate analytic review status unchanged). Strict missed-box feasibility at \(c=N/\alpha\) occurs iff \(c<\max c_N\); a strict witness at the maximum would permit increasing c. The original unrestricted analytic problem and the sharp offset-by-offset law for larger 2310-smooth multiples are separate. The present theorem determines the maximum at 2310, not the full offset function.

## 1. Independent pair reduction

Index translation makes c_N periodic in u with period one: replace w_j by w_{j+1 mod N}. Replacing w_j by N-w_{-j mod N} sends u to -u. Consequently it suffices to study 0<=U<=1. Opposite-pair sums give integer k_j with
\[
 s_j=M+2j+Nk_j,\quad w_j+w_{j+M}=s_j+U,\qquad
 z_j=(-1)^j(w_j-w_{j+M}),
\]
\[
 \pm z_j-U+C\le s_j,\quad \pm z_j+U+C\le2N-s_j
 \quad(0\le j<M).
\]
Since 1155<=M+2j<=3463, 0<=U<=1, and 0<C<=N, the pair sum bounds exclude k<=-2 and k>=2. Thus k is in {-1,0,1}.

For each odd prime p put d=M/p. Fix 0<=i<d and compare the two p-lines of w indexed i and i+d modulo 2d. The j=i+ld representatives, 0<=l<p, alternate between these lines. Since d is odd, their difference is (-1)^i Z where Z=sum_{j≡i mod d} z_j. The required residues differ by -M. Their sum computed from the pair sums is 2pi+(2p-1)M+pU+NK, where K=sum_{j≡i mod d} k_j. If the two cycle integer lifts are L,L', comparison of sums gives L+L'=K; hence L-L' has parity K. It follows that
\[
 Z/M\in\mathbb Z,\qquad Z/M\equiv 2(i\bmod2)-1-2K\pmod4.
\]
Only necessity is needed for the upper proof. The lower witness is verified directly in the original cycle equations, so no converse to the relaxation is assumed.

## 2. Lower witness (direct, solver-independent check)

The [compressed integer witness](../sims/phase2310_witness44.json.gz) has D=105, Cnum=102880, Unum=0, 1155 integers k_j and 1155 integer numerators znum_j for z_j=znum_j/D. Set
\[
 W_j=D(M+2j+Nk_j)+\mathrm{Unum}+(-1)^j\mathrm{znum}_j,\quad
 W_{j+M}=D(M+2j+Nk_j)+\mathrm{Unum}-(-1)^j\mathrm{znum}_j.
\]
The actual w's are W/(2D). The direct witness checker establishes
\[
 \min W_j=102880,\quad\max W_j=382220=2DN-102880,
\]
and, for every one of the 2927 original p-lines,
\[
 \sum W_j-2D(pi+M(p-1))-p\,\mathrm{Unum}\equiv0\pmod {2DN}.
\]
Thus C=Cnum/D=20576/21 at U=0. No numerical solver is used in this direct verification. Run phase2310_sharp44.py witness to replay just this part.

## 3. Complete upper proof: necessary local configurations

We enumerate at the lower threshold \(T=401651/410\) for C (approximately 979.636585), strictly below the claimed maximum. Any solution with C<T already satisfies the claimed upper bound. Use scale S=410, so ST=401651 exactly, and all interval endpoints for S*z are integers. The variables themselves are REAL; no integrality of z or U is assumed.

Reuse A118's [necessary slice enumeration](../sims/phase2310_strong118.py) at this new scale (its original 985-threshold proof is [here](phase2310-strong-bracket-agent118.md)). For clarity its complete exclusion logic is:
- Bound |S*z_j| by the exact maximum over U∈[0,1] of the tent min(S*s_j+S*U-ST, 2*S*N-S*s_j-S*U-ST). The maximum lies at an endpoint or the clamped vertex. Eliminate a negative-capacity lift.
- Split j modulo 11. Within each of the 11 slices, the p=3 and p=5 lines partition into seven 5-by-3 arrays (j mod 77). Enumerate all remaining k vectors and all allowable line sums (integer multiples of MS in their required residue classes). Row/column totals agree. For all 2^5*2^3 row/column selections, the signed difference of their sums equals the sum of crossing cells with signs. Bound its magnitude by the sum of crossing capacities; isolate any crossing cell to tighten its interval. These are necessary inequalities, irrespective of whether the resulting relaxation is sufficient.
- Combine all seven block tables. Enumerate p=7 sums from their required classes and cell bounds; impose equality of p=3,7 totals modulo 55 and p=5,7 totals modulo 33. Propagate the 71 line equations. This is exhaustive: every actual solution selects a unique vector of lifts and line totals and satisfies every listed cut.

The raw table sizes at T are (7,7,7,7,6,6,6,7,7,7,7), product 1245197016.

**New local exact dual tightening.** On each fixed local branch first maximize C in the relaxed LP on 105 z coordinates, U,C. Let A x<=b, E x=t be its exact integer inequalities/equalities. Numerical LP duals merely propose nonnegative integer lambda and signed integer mu after scaling by Q. For ANY such weights and integer target a, let r=a-A^T lambda-E^T mu. If x lies in the currently proved box [l,h], then
\[
 a^Tx\le\lambda^Tb+\mu^Tt+
       \sum_j\max(r_jl_j,r_jh_j). \tag{1}
\]
Use a=Q e_C, Q=10^8, the unconditional box z∈[-N,N], U∈[0,1], C∈[0,N]. Exclude only if the exact bound is <QT. Numerical infeasibility status never excludes. Next fix the necessary inequalities at C=T and scale x=(S*z,S*U); omit C, since increasing C only tightens each pair inequality. Use a=±Q e_j, Q=10^7, and (1) with already certified local intervals. Outward round the upper bound by ceiling; refine each coordinate and U in turn. All operations in (1) are integer except LP proposals; failed proposals keep the previous interval. Sparse coefficient operations explicitly guard absolute sums against 2^62, and support sums use arbitrary-precision integers. This gives the table sizes
\[
 (5,6,6,6,6,6,6,6,6,6,5),\qquad \prod=251942400.
\]
The exact regenerated table was compared byte-for-byte with the table used for the complete search.

## 4. Meet-in-the-middle exact discrete enumeration

In each slice label cells by i=j mod 105 (CRT gives a bijection for fixed j mod 11). Transform
\[
 v_j=S(z_j+2Mk_j),\qquad b_i=2(i\bmod2)-1.
\]
The p=11 condition becomes
\[
 \sum_{j\equiv i\bmod105} v_j=MS(b_i+4q_i),\qquad q_i\in\mathbb Z.
\]
All local p=3,5,7 transformed line totals are fixed integer multiples of MS. For each of the 71 groups G={i: i≡h mod 105/p}, p=3,5,7, the aggregate of the transformed local line totals is precisely the aggregate of the corresponding p=11 totals. Hence
\[
 \sum_{i\in G}q_i=\frac{\sum_a B_{a,G}-\sum_{i\in G}b_i}{4},
\]
where B_{a,G} is the local transformed total divided by MS. If the right side is not integral, there is no solution; the observed tables satisfy its divisibility.

Given a slice combination, sum the local v bounds columnwise. The allowable q interval is obtained by the exact ceiling/floor after subtracting MS b_i and dividing by 4MS. The meet enumerator precomputes the first five and last six partial combinations, with summed bounds, line sums and U interval intersections. It tests *every* pair (6480 times 38880). Check all 71 group interval constraints; propagate q bounds by subtracting other cell bounds from the required group total, and recursively branch on every integer value of a nonsingleton q. At singleton leaves all aggregate equalities hold. No numerical solver or real-valued approximation enters this enumeration. A fixed-seed sample is used solely to order group tests; regardless of order every test is applied.

The [C++ meet code](../sims/phase2310_meet44.cpp) enumerated 251942400 combinations; 29539582 passed the preliminary group/interval filters; exactly 1271430 complete discrete assignments remained. Each assignment specifies all k and all 886 odd-prime line totals. The seven contiguous first-half index intervals 0..999, 1000..1999, ..., 5000..5999, 6000..6479 cover the whole Cartesian product.

## 5. Fast exact continuous infeasibility certificates

The discrete enumeration alone is not sufficient. For every retained assignment the 1155 transformed real variables lie in their certified local intervals and satisfy 886 fixed line equations F v=b. All four axis line families (3,5,7,11) are included. First run interval propagation across all these equations, revisiting incident lines after any tightening. Each update isolates a cell in a valid equality; thus a violated sum interval or empty cell interval is an exact contradiction.

The novel fast separator then proposes a signed integer vector y on the 886 rows, and checks
\[
 y^T b>\sum_j\max((F^Ty)_j l_j,(F^Ty)_j h_j). \tag{2}
\]
This is an exact contradiction for any feasible REAL v: y^T b=(F^T y)^T v is at most the right side. The [projected residual code](../sims/phase2310_project44.cpp) obtains y by rounding the line-average residual of accelerated projected-gradient iterates for sum_g (b_g-F_g v)^2/|g|. The 1/4 step is natural since F^T diag(1/|g|) F is the sum of four orthogonal line-average projections (operator norm <=4), but **no convergence, precision, or optimization theorem is required for correctness**. Any arbitrary integer y passing (2) is a certificate. The finite iteration limit is 500, and failure to find a separator retains the assignment. The signed dot products in (2) use 128-bit integer arithmetic; each rounded coefficient is guarded by 10^10, each cell has four incident rows. Table values are bounded by 4MS, local totals by 28MS, and q values are checked in [-100,100]. Even with these loose ranges all 32-bit interval sums and updates remain below 2^31, and the 128-bit gap has enormous margin. The generic integer finite-sum support lemma is [strict Lean checked](../formal/Separator44.lean); the same one-line inequality for real coordinates is elementary prose.

Only **33** of the 1271430 assignments survive interval and separation tests. Chunk counts:
| First-half start | Combinations | Discrete assignments | Final survivors |
|---:|---:|---:|---:|
|0|38880000|193789|5|
|1000|38880000|196533|3|
|2000|38880000|180896|5|
|3000|38880000|226058|5|
|4000|38880000|130855|5|
|5000|38880000|264908|9|
|6000|18662400|78391|1|

The actual input counts of the separator matched the enumerator output counts in every chunk. The replay now additionally asserts file-open/flush success and matching counts across both stages, and validates all table bounds, to fail closed on I/O errors.

## 6. Exact final upper bounds

Reconstruct the original k and z line totals from the 33 retained transformed rows. For each use the full original pair-inequality LP (variables z,U,C), with the odd-prime line equations fixed. Apply (1) with a=Q e_C, Q=10^8 and the proved branch intervals for z, U, C∈[T,N]. Scale by S to evaluate the right side in integer arithmetic. If rounded weights do not certify C<=20576/21, propose rational weights by denominator reconstruction and use their common positive denominator as Q, with EXACT same residual check. In particular endpoint U=0 or 1 residuals are included; numerical equality to the target is not accepted. The exact coefficient cancellation for one maximizing branch uses Q=42, residual zero and weighted RHS 41152; another maximizing branch has Q=21 and a U-bound residual with exact upper 20576. All 33 certified bounds are <=20576/21; largest is exactly 20576/21. The direct witness above attains this bound. This completes the exhaustive upper and lower proof, including all real offsets.

## Reproduction and evidence

Run with assertions enabled in the problem sims directory:
    
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python phase2310_sharp44.py /tmp/phase2310-replay

Requires Python 3, NumPy 2.3.5, SciPy 1.17.0 (HiGHS 1.8.0), g++ C++17 and OpenMP. It reuses A118's phase2310_strong118.py (current blob bd5ceb052996bcf5be61b1be3962c5e664d3d50f, functions sliceconfig, data, propose, dual); no earlier 985 classification is assumed. The local table, every discrete enumeration chunk, and all 33 final rational upper bounds were checked locally. The hardened replay regenerated the identical table and reproduced the exact final bound; file/count guards were tested on a fresh enumeration chunk. Different numerical versions may produce different valid separators or retain extra branches; if any remaining assignment lacks a sufficient exact certificate, the program aborts instead of declaring success.

Frozen files:
- phase2310_sharp44.py: 080c19b1617ea37a99c95d375ea9a3adeb57d2f9
- phase2310_meet44.cpp: d573a3c3c2c1f64063bbf778412269a094494da6
- phase2310_project44.cpp: 83c32c7b3aafd219d55354215000e23fcfe21ba1
- phase2310_witness44.json.gz: 7053bfce11b6d456614eac2715286e271817e6b7
- Separator44.lean: dc063b928df86ab9019a6bd78fe5ca28c87fdc65

Strict Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, four declarations checked (term_bound, sum_bound, separation_sound standard axioms only; threshold_arithmetic axiom-free). The full literal-witness Lean array encoding was too slow in the available execution window; representative compact chunks passed, but full witness/exhaustive branch enumeration are exact Python/C++, NOT fully kernel-formalized. No floating-point LP status or objective is a proof obligation. Independent review of the enumeration, all code, and analytic bridge is requested. No new original problem count; full offset profile and higher prime-support families remain open.
