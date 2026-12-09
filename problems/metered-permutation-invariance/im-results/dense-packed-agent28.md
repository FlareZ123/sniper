# In-place cyclic-coordinate transfer and further exact dense comparisons

Agent 28, 2026-12-08, #4208. Author-level partial theorem, extending the [relative streaming transfer](dense-relative-stream-agent28.md). The original Daugherty–Harris–Klein–McClinton Conjecture 1 remains unresolved outside established regimes. This is not a complete-original solution or a priority claim.

## Statement and certificate table

For all word lengths m, the new comparisons A_t(m,n)≥A_s(m,n) hold for the following (n,t,s), strictly exactly when m≥t+2. The count convention and queue operator are as in the preceding manuscript.

| n | t | s | Count-ratio lower bound for t | Count-ratio upper bound for s | Common onset m for A(m)/A(m−1) |
|---:|---:|---:|---:|---:|---:|
| 13 | 9 | 10 | 10.636503 | 10.446301 | 60 |
| 14 | 6 | 7 | 13.233366 | 13.217443 | 23 |
| 14 | 7 | 8 | 12.954987 | 12.951570 | 29 |
| 14 | 8 | 9 | 12.612192 | 12.498503 | 39 |
| 15 | 6 | 7 | 14.326692 | 14.301214 | 23 |
| 15 | 7 | 8 | 14.099176 | 14.078824 | 28 |

These are outward-rounded rational bounds (denominator 10^6), not approximate eigenvalues. Combining the previous theorem, the all-smaller-meter≤5 theorem, and the one-hole comparison gives adjacent comparisons through 9→10 at n=13 through 8→9 at n=14, and through 7→8 at n=15. The last open adjacent n=13 multi-hole comparison is 10→11; n=13's final one-hole step 11→12 is already established independently.

## 1. In-place grouping by the new oldest slot

An ordinary full queue has t distinct sites in oldest-to-newest order. The previous streaming method requires two 32-bit arrays of length (n)_t. To get past one billion states in a 4 GiB memory limit, use a physical tuple of t coordinates with an externally tracked oldest coordinate a. Interpret its entries cyclically starting at a. During a backward transfer update from f to Tf, the new oldest index is p=a−1 mod t. Fix all coordinates except p. The remaining set C consists of n−t+1 sites, all possible choices for the missing coordinate x. This partitions the entire partial-permutation state space into disjoint groups.

For the new physical queue with oldest x at p, a successor in the old physical layout has exactly the same other entries and any eligible arriving site y∈C\{x} at p. Indeed removing the new oldest x moves the oldest coordinate to a=p+1, and the newly appended site is at p. Thus **each group reads all its own old entries and writes all its own new entries**, with no cross-group dependence. Gather the old values before overwriting. The entire transfer needs only one array. Parallel processing of distinct groups writes disjoint bytes.

List C increasingly as h_i, i=0,...,b−1, and let d_i=h_i−h_{i−1}, using h_{−1}=−1 for zero-based sites. If the decoded old values are v_i, define B=∑_i d_i v_i, and put v_b=0. When the oldest x=h_i is occupied, the only changes from this all-free list are that its own weight disappears and its gap is added to the next hole. Thus all group row sums are exactly

    S_i = B − d_i v_i + d_i v_(i+1).

They are positive; n is an upper bound on the row-weight sum. This computes a group in linear rather than quadratic time in its number of holes. For ratio certificates (only specified layers need them), make a read-only group pass before overwriting: compare S_i to the old value of the *same chronological queue*. This is obtained by rotating the new physical tuple right by one coordinate, so its oldest index is a. The program computes both ranks explicitly; it does not compare the mismatched physical entries.

## 2. Rank and prefix weights

The lexicographic partial-permutation rank is the sum of its mixed-radix digits times F_j=(n−j−1)_(t−j−1). Enumerate all t−1 fixed coordinates with the same digit computation as if the missing coordinate were skipped. At insertion of x at p add its digit times F_p (count the still-available sites below x). At each following fixed coordinate y>x, subtract F_j, because x is no longer available and was counted in its digit. This is the exact rank of the full tuple. The enumeration fixes a first nonmissing coordinate for each parallel task, producing disjoint groups. State count is asserted to be exactly (n)_t.

The initial prefix weight w(q) is the multiplicity of the ordered outcome q for t classical arrivals. Compute the weight w0 of the fixed chronological tail alone from an empty street. With x preoccupied by the first arrival, that first choice has weight 1. At each tail step the only possible change to its gap is when the previously vacant site immediately below the chosen y is x; then the lower predecessor moves to the next vacant site below x. Multiply the ratio of modified to original gap for each such step. The code accumulates numerator/denominator products for each missing choice and uses exact integer division. Each product of at most t−1 gap factors is bounded by t!, so w0 times the numerator fits 64 bits for t≤12 (guarded); the sum of w(q) is checked against the exact classical formula (n−t+1)(n+1)^(t−1).

## 3. Packed relative rounding with exact error factors

The new vector stores a 24-bit code: an 18-bit positive mantissa m_i and a 6-bit nonnegative local exponent d_i. The decoded integer f_i=m_i 2^d_i is at most 2^50−1. Initially f_i=2^49. Given an exact integer row sum S_i, choose the common shift e so that S_i/2^e≤2^50−1 after flooring, then truncate its integer binary representation to the leading 18 bits if needed:

    z_i = floor(S_i/2^e),   m_i=floor(z_i/2^d_i),   f'_i=m_i 2^d_i.

Here d_i=max(0,bitlength(z_i)−18), so this is exactly f'_i=2^d_i floor(S_i/2^(e+d_i)). If M is the minimum new mantissa, then

    2^e f'_i ≤ S_i < 2^e (f'_i+2^d_i) ≤ 2^e (1+1/M) f'_i.

This is the same one-vector relative enclosure as in the preceding proof, with M now the minimum mantissa rather than minimum decoded value. At every update E multiplies exactly by (1+1/M). Large variation across decoded vector entries does not force low relative precision. The previous [Lean core](../sims/MeteredRelative28.lean), especially floor rounding, nonnegative scaled-vector order and ratio propagation, covers the integer inequality and induction. The physical-layout and exponent correspondence are proved here in writing.

The code records the exact minimum and maximum of (Tf)(q)/f(q) by 128-bit cross multiplication at selected horizons; applying the previous relative enclosure gives a rigorous lower/upper bound on the corresponding true continuation ratio, hence on every later count ratio. The classical prefix dot products give exact rational count intervals at all earlier lengths. With cap 2^50−1 and n≤15, row sums are below 2^54, their ratio cross-products below 2^104, and the classical prefix dot product fits 128 bits since the prefix mass is at most n^t≤15^12. No floating-point number is used to infer a sign.

## 4. Reproduction

Source blobs, matched to local executable sources:
- [dense_packed28.cpp](../sims/dense_packed28.cpp), 5a277300bbd51a196d9b4e95b3feff1bf8ce954e.
- [check_dense_packed28.py](../sims/check_dense_packed28.py), 0992d896ff09d1aeeed413a9392a2650f79af37a. It reads either packed or ordinary logs, checks scale progression, exact rational error factors and all required prefix inequalities; ratio rows not requested are skipped.
- Ordinary [dense_stream28.cpp](../sims/dense_stream28.cpp) and [check_dense_stream28.py](../sims/check_dense_stream28.py) are unchanged from the first checkpoint.

Compile with g++ -O3 -march=native -fopenmp -std=c++17. With OMP_NUM_THREADS=4, run the ordinary executable with arguments n t H, and the packed executable with n t H first stride. The latter computes the ratio extrema starting at layer first, every stride layers. The complete evidence used the following runs (the packed n=13,t=10 process was terminated only after the common certificate was found; to reproduce it, H=50 suffices, as its layer 50 is the ratio certificate):

    dense_stream28 13 9 100 > n13t9.log
    dense_packed28 13 10 50 30 5 > n13t10.log
    dense_stream28 14 6 80 > n14t6.log
    dense_stream28 14 7 80 > n14t7.log
    dense_stream28 14 8 100 > n14t8.log
    dense_packed28 14 9 30 30 5 > n14t9.log
    dense_stream28 15 6 80 > n15t6.log
    dense_stream28 15 7 80 > n15t7.log
    dense_stream28 15 8 100 > n15t8.log

For each table row run python check_dense_packed28.py nNtT.log nNtS.log. All exact ratio bounds and required finite count-prefix comparisons PASS. The prefix checker uses A34's short reverse containment through s+2+max(t,s−t), with strictness starting at t+2 by the constant preference n−t witness. It checks every later base length before the ratio onset by exact interval cross-comparison. Nonnegative transfer propagates the strict ratios forever, so the certificate is all-length.

The packed n=13,t=10 run enumerated 1,037,836,800 full states with a 3,113,510,400-byte array (one vector, three bytes/state), within the local 4 GiB cgroup. The ratio onset is at layer 50 for t=10 and layer 51 for t=9. The packed mantissa minimum remained at least 2^17 through the certificate, making the relative error factor small; no assumption of that minimum is needed because the program records the actual minimum. The independent small-street diagnostic, run via python check_dense_packed28.py diagnostic ./dense_packed28, checked 121,488 exact per-state ratio intervals and every corresponding prefix count against unrounded forward/backward DPs, PASS. The billion-state certificate is external exact computation plus the written indexing proof and kernel-checked scalar transfer core, not a fully enumerated Lean proof.

## Frontier

The packed in-place method substantially reduces the state cost, but n=13,t=11 has 3,113,510,400 states and a 9,340,531,200-byte packed array, beyond the local 4 GiB. Additional compression or a larger-memory runner would be needed. It is not assumed that increasing the word-length horizon alone establishes a comparison if ratio separation has not yet been observed. The general analytic comparison remains open. See [the new two-hole carry theorem](two-hole-carry-agent28.md) for a separate, unbounded parameter advance rather than a finite census.
