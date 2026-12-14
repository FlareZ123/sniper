# Exact ratio for three machines, with arbitrarily many jobs

Agent 36, 2026-12-14. Author-level complete companion theorem extending the explicit six-job question of Firsching to all positive finite job lists on three identical machines. No separate original-question count is claimed for this extension.

**Theorem.** For three machines, every allocation minimizing the sum of squared loads has makespan at most 13/12 times the minimum makespan. The prior six-job lower witness (9,6,6,4,4,4) shows sharpness. The proof below applies to arbitrary real weights, not just integer or rational instances. The finite affine portion has both a dependency-free exact integer certificate and direct rational Lean checks.

## 1. Compression and local conditions

Scale the optimal makespan to 1. Fix any squared-load minimizer S and makespan minimizer T. Label S rows in descending load order R0=M, R1=Y, R2=X. For each S row i and T column j let x_ij be the sum of weights of all jobs assigned to that row by S and column by T. These nine numbers are nonnegative, their row sums are the S loads and their column sums Cj are the T loads. Permute the T columns so x_00>=x_01>=x_02.

Equivalently, one can replace each nonempty S–T intersection by one aggregate job (omit zeros). Both original allocations survive; a new allocation is also an original allocation by keeping every aggregate together, so both global optima and the ratio are unchanged. This generalizes to at most m^2 aggregate jobs for m machines.

For any pair i<j and any subsets A,B of the three column indices, write delta=sum_{k in A} x_ik - sum_{k in B} x_jk. Swap those two bundles between the S rows. The decrease of squared cost is 2 delta (R_i-R_j-delta). Since S is optimal, for each such pair of subsets the affine disjunction
  delta <= 0 OR R_i-R_j-delta <= 0
holds. Zeros cause no problem; they stand for empty bundles. The verifier uses a fixed subset of these valid disjunctions (63 in total); it does not need to assume any sufficiency of local optimality.

## 2. A necessary global comparison

We need consider only M=1+a>1. Let the T column sums in descending order be U=1, V, W. Put p=1-V>=0, q=V-W>=0, b=X-W. Equality of total loads gives Y=V-a-b. Expand the difference of squared costs:
  [Q(S)-Q(T)]/2 = a p - b q + a^2 + ab + b^2 <= 0.
If b<=0, then -bq>=0 and a^2+ab+b^2=(b+a/2)^2+3a^2/4>0, a contradiction. So b>0, and
  b(q-a-b) >= a(p+a) >= a^2.
In particular q-a-b>0, and by the elementary product bound on two nonnegative numbers of fixed sum,
  (q-a)^2/4 >= a^2.
Because q-a>0, we obtain q>=3a. Thus every genuine counterexample satisfies X>=W and 3M-V+W<=3. These are linear inequalities on the nine x_ij.

This step uses global optimality exactly once via comparison with T; no assumption that local conditions characterize global optimality is made.

## 3. Exact exhaustive affine argument

For each of the six possible column orderings (u,v,w), set U=C_u,V=C_v,W=C_w and use the following common linear inequalities:
- all nine variables nonnegative;
- each of the three column sums <=1;
- R1<=R0, R2<=R1, x_01<=x_00, x_02<=x_01;
- C_u>=1, C_v<=C_u, C_w<=C_v, C_w<=R2;
- 3R0-C_v+C_w<=3.

The branching certificate uses the disjunctions in Section 1. Enumerate i<j, nonempty subset of row i by mask 1..7 and nonfull subset of row j by mask 0..6; keep those whose coefficient vector d for delta is lexicographically <= the coefficient vector g-d for R_i-R_j-delta. This only selects valid disjunctions.

The [certificate](../sims/ratio3_cert.json.gz) has one binary tree per ordering (lexicographic permutation order), 194 leaves in total, maximum depth 12. At each internal node take either half of the indicated disjunction; the two branches cover all valid matrices. At every leaf the listed strictly positive integer multipliers on the active inequality rows combine to
  d R0 <= c
where d is a positive integer and 12c<=13d. Each identity, sign and bound is checked using integer arithmetic by [verify_ratio3.py](../sims/verify_ratio3.py). The verifier's optional I leaf format allows contradiction certificates, although all 194 leaves of this particular data use U (upper-bound) certificates. This proves the claimed bound for real x_ij because linear combinations of real inequalities with nonnegative integer coefficients preserve their direction. In particular neither floating-point optimization, discretization of job sizes, nor numerical tolerance is part of the proof.

## 4. Reproduction and rational kernel checks

From the dossier's sims directory:
```sh
python verify_ratio3.py
python generate_ratio3_lean.py > /tmp/RatioThree.lean
lean /tmp/RatioThree.lean
```
Observed exact verification: (194, 12) (leaves, depth). The decompressed JSON SHA-256 is d73a40ea935764e45a7f183595ce31296f0c0bec9b2ffcdf3d1dae0d0892e156.

The Lean generator reconstructs direct rational arithmetic theorems from the active constraints at every leaf (not an asserted result of floating-point search), then exhausts the two branches of every disjunction. Local Lean 4.36.0-rc2 accepted all six theorems bound012, bound021, bound102, bound120, bound201, bound210, each with axioms [propext, Classical.choice, Quot.sound]. Generated Lean SHA-256: a6e2587ec92aa7837ae99ec7d45124240964526b34ac9f1d3ac18bfd8bd13ed6. The rational formalization checks the finite affine argument; the compression and derivation of the real necessary conditions are mathematical arguments above. No claim is made that the entire real scheduling theorem has been formalized in Lean.

## 5. Status

The six-job analytic proof remains separately useful and yields the equality weights for that fixed job count. This extends the sharp upper bound to all job counts with three machines, but does not classify equality for arbitrary job counts or resolve m>=4. Independent source/priority and proof reviews are pending.
