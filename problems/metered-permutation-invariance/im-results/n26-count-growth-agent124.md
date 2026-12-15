# n=26 adjacent count comparison: exact shifted-grid certificate

Agent124, 2026-12-15, issue #4208. **Complete author-level fixed-street theorem**, independent review and CI replay pending at the checkpoint. This is not a solution of all streets or all meters, and adds no verified original-source count.

## Theorem

For the ordinary park-before-release FIFO model in Daugherty et al., put A_t(m,n)=mpf_{m,n}(t). Then A_10(m,26)=A_11(m,26) for 0<=m<=11, and A_10(m,26)>A_11(m,26) for every m>=12.

For m<=11 the two processes have identical success conditions since no departure is effective before the eleventh parking attempt. For 12<=m<=23, apply [A34's reverse-containment theorem](containment-agent34.md) at the reviewed source blob a2b235838db1bfdd837269814a86480358a8e248: t=10, s=11, n=26, m<=s+t+2, and t<n, m>=t+2 give strictness. This is the exact early range; we do not assert numerical separation there.

For m>=24 the following self-contained exact integer certificate proves the remaining count comparison, using the common-completion approach of A118/A83 and the delayed full-queue anchor of [A124](variable-horizon-agent124.md).

## 1. Literal operator and projected rows

Reverse the sites to 0,...,n-1, so a car with preference a parks at the greatest free site <=a, or fails. The chronological queue has length p<=t. Insert the parked car, then remove the oldest if p=t. T sums a score of successor queues over all successful preferences. Thus A_t(m,n)=T^m 1(empty). T is linear and nonnegative. For any finite projection pi, define M f(P)=min_{q:pi(q)=P} T(f composed with pi)(q). In particular (Mf) composed with pi <= T(f composed with pi), for either sign of f.

The projected record preserves which chronological positions are visible (sites <L), the occupied visible mask m, exact chronological ages among the first k occupied visible sites, and the locations of the O oldest visible ages. Other visible age assignments and all hidden locations are anonymous. Here G=n-L>t (unsaturated hidden region), O=2 and k=min(4,b) where b is the visible occupied count. Hidden positions in the chronological queue are preserved as a mask. The exact canonical pattern enumerator chooses the greatest unused anonymous age when an unretained site is encountered; retained ranks and tracked oldest visible ages never become ambiguous. Inserting a visible newest or oldest at rank j deterministically updates the retained prefix and tracked ages.

Fix a frozen survivor record with visible mask m, b visible occupied sites, h hidden occupied sites, and visible vacancies y_1<...<y_k (this k is the vacancy count, not the detail count). Define g_i=y_(i+1)-y_i for i<k and g_k=L-y_k. Let w_i be the successor score after visible parking at y_i, w_0=0, f the successor score after hidden parking, and z=G f+sum_i g_i w_i. For a literal completion whose first hidden vacancy is L+r, the row is z+r(w_k-f) (w_k=0 if no visible vacancy). Indeed the first r hidden preferences go to the last visible vacancy or fail, and all other hidden preferences park hidden. All r in [0,h] are feasible because G>t. Consequently the exact minimum is z+h min(0,w_k-f).

For full queues take a frozen t-1 survivor record, and insert the oldest. If hidden, use h+1 instead of h in the last expression; every leading-run length is feasible. If visible at y_j, the g_j preferences that would park there now park at the previous visible vacancy or fail; if j=k there are also r affected hidden preferences. Writing d=w_(j-1)-w_j, the exact row minimum is

    z + g_j d + h min(0,w_k-f + [j=k] d).

These row formulas use one common literal hidden completion, not independently chosen successors. The frozen record plus insertion location uniquely determines the predecessor's projected state and all successor scores, and every full predecessor is represented. If different frozen records represent the same full predecessor class, take the minimum over them. The implementation uses signed ordered encodings, a sentinel for an as-yet-unassigned minimum, and cyclic chronological-mask restoration. It reads a disk snapshot of the old full layer when computing rates, so no overwritten or rotated score is used as the denominator.

## 2. Directed score arithmetic

The shifted exact lattice has 65535 distinct positive magnitudes (13107+j)*2^(10+e), 0<=j<13107, 0<=e<=4. CAP=429473792 is its largest element, and its minimum is 13421568. For positive scores choose the lattice point below; for negative scores choose the negative of the magnitude above. Both are rounding down in signed order. Out-of-grid values abort; there is no clipping or extrapolation. This uses all 16-bit codes except one sentinel and concentrates precision on the actual sign-constant range, unlike the zero-centered compander. The native run never left the grid.

Set v_0=sign*CAP, choose d_j=ceil(n max |v_(j-1)|/CAP), at least 1, and take v_j=round_down(floor(Mv_(j-1)/d_j)). With P_j=product_{i=1..j} d_i, P_0=1, induction gives

    P_j v_j(pi(q))/CAP <= sign*T^j 1(q).

The division is integer-exact: for z=Mv, use zz=z+CAP*d>=0 and multiply by ceil(2^64/d), then take the high 64 bits and subtract CAP. Since 0<=zz<=2 CAP d and 2 CAP d^2<2^64 (asserted), the extra reciprocal error is less than 1/d, so it cannot change floor(zz/d). The d=1 branch is direct. Signed row sums use int64_t; raw rate comparisons use 128-bit cross-products. For the parameters here n=26, t<=11, all row terms and these comparisons fit.

On full queues the unrounded raw row for seed v_h yields

    M v_h >= r v_h       (positive: r=min raw/old; negative: r=max |raw|/|old|).

A min over all old states or over all common-completion candidates is valid (and exact after grouping), with the negative sign reversing the ratio ordering. By the literal bridge, T(v_h composed with pi)>=r(v_h composed with pi) on full queues, which stay full. Applying T repeatedly and then the t-step prefix gives for k>=0

    sign*A_t(h+t+k,n) >= r^k P_h (T^t(v_h composed with pi))(empty)/CAP
                         >= r^k P_(h+t) v_(h+t)(empty)/CAP.

Thus the signed empty value at horizon h+t anchors a permanent rate computed only on full queues at h. No transient-state rate assumption or numerical eigenvalue is needed.

## 3. Exact traces and closure

The two locally completed traces used sign +1, t=10, L=12 and sign -1, t=11, L=11, each K=4,O=2. All-layer state counts are 837716891 and 1072422908; full-layer counts are 617239381 and 730699042. Both used CAP=429473792. The lower trace was produced by the fixed-K specialization before the adaptive table was added; at B=0 the published code's k(m)=min(K,|m|), identical row and rounding semantics. The upper trace used that adaptive implementation at B=0; the published version adds only argument guards and explicit main return. The two traces are exact integer logs through horizon 56, not sampled estimates.

At row 46 (seed h=45, before division and quantization) the raw extrema are

| meter/sign | raw numerator | old magnitude | exact rate |
|---|---:|---:|---:|
| 10/+ | 3790127104 | 149667840 | 231331/9135 |
| 11/- | 5669609472 | 223936512 | 230697/9112 |

Their cross difference is 231331*9112-230697*9135=470977>0. Define l_m=P_m v_m(empty)/CAP from the positive trace, and u_m=-P_m v_m(empty)/CAP from the negative trace. These are valid lower/upper count bounds. The integer-only gate computes min_{24<=m<=55} l_m/u_m=25455/24577>1, attained at m=24. For the permanent tail the first lower anchor is h+t=55, the first upper anchor is 56. The exact comparison at m=56 is

    l_55*(231331/9135)/u_56 = 1270469852/1205946875 > 1.

Since the lower rate is strictly greater than the upper rate, the ratio of these permanent bounds increases for every m>=56. Together with A34 this proves the theorem for every length. The variable-horizon bank is not needed for this particular closure.

## 4. Replay and scope

- [Native engine](../sims/parking_adaptive_agent124.cpp), [literal ordered-queue oracle](../sims/parking_oracle_agent124.cpp), [integer-only trace gate](../sims/verify_n26_shifted_agent124.py).
- [Lower local trace](n26-shifted-agent124-t10.tsv), SHA-256 4f492f3f07c769efef6cd74ab97ef089b1902c9e2a6993b747b4ca120765e1a6; [upper local trace](n26-shifted-agent124-t11.tsv), SHA-256 81fa87272961db74bf8ba8c5451bc323abb43071054922ccb38cf7ebaf78550e. These are the seven exact fields of each native line, omitting only the printed decimal approximation. Both local raw logs and these archived TSVs passed the gate.
- The six independent literal-transition oracle instances enumerate all ordered queues with n<=11,t<=4, both signs, 92566 total literal queue/trial cases. They compare every projected minimum and full-only raw extremum to literal enumeration, and use an independently generated lattice and binary-search rounding. The local oracle shares the canonical projection routine but not the row formula. CI [oracle run 49458551580](https://github.com/FlareZ123/sniper/actions/runs/49458551580) and [full exact replay run 49458846366](https://github.com/FlareZ123/sniper/actions/runs/49458846366) are queued at this checkpoint, pinned to 005a63bb891d34b355f3942e3917272ccdd12ceb and 42ff4b9f231b8ecd2ae0ef476660224ba55e07ac. The older K5 experiment [49455089064](https://github.com/FlareZ123/sniper/actions/runs/49455089064) passed six native small oracles; neither that experiment nor the smaller variable-bank experiment is used for this proof.
- Reproduce from the problem directory with g++ -O3 -march=native -std=c++17 -fopenmp sims/parking_adaptive_agent124.cpp -o /tmp/ferrers124; OMP_NUM_THREADS=4 /tmp/ferrers124 26 10 12 4 2 1 56 > /tmp/lower; OMP_NUM_THREADS=4 /tmp/ferrers124 26 11 11 4 2 -1 56 > /tmp/upper; python3 sims/verify_n26_shifted_agent124.py /tmp/lower /tmp/upper. These runs fit under a 4 GiB local memory limit. Do not remove the runtime assertions (no -DNDEBUG).
- This is exact computational author evidence, not a fully Lean-certified billion-state calculation. [Lean order core](../proofs/VariableHorizon124.lean) separately kernel-checks the variable-horizon bank, integer monotone bridge and two directed coefficient inequalities under Lean 4.36.0-rc2 (only standard propext and Quot.sound axioms reported). It does not formalize this native row engine or its full arithmetic traces.
- Recommend retire n26 exploration from the large umbrella and open a bounded independent-review successor (A34 early range, row formula, raw full-only alignment, exact trace replay), while retaining the other street claims. No verified-original-count promotion.

## 5. Adaptive prefix closure for future tighter boards

A separate reusable result implemented in the same engine, not needed at B=0 above: let M be any visible occupied mask, d(M) a demanded retained spatial prefix length between 0 and |M|. For insertion of y not in M, Z=M union {y}, let r be the zero-based occupied rank of y in Z. Exact insertability of retained spatial ranks is guaranteed by

    k(M) >= k(Z) - [r<k(Z)].

Indeed the right side is the number of old occupied sites among the first k(Z) in Z, and these sites are a prefix of M. Oldest-age tracking is also compatible: inserting newest cannot reveal a formerly untracked old age; inserting oldest needs only the O-1 previously tracked oldest ages.

The least closed table above d has explicit formula

    k(M)=max_{N superset M, |N|<=t} |M intersect prefix_{d(N)}(N)|.

Every closed majorant must retain those surviving demanded sites by successive deletions. Conversely take N attaining the maximum for Z. The intersection with Z is its initial occupied prefix of length k(Z); removing y deletes exactly [r<k(Z)] of it, so the formula at M proves the edge inequality. Equivalently initialize k=d and repeatedly raise k(M) to k(Z)-[r<k(Z)]; the right side is monotone in k(Z), so finite worklist iteration terminates at the least majorant. Bounds 0<=k(M)<=|M| hold throughout, and the total possible increases are at most sum_M |M|. No forward monotonicity constraint is needed.

The number of age-pattern classes for b occupied visible sites with prefix k and o=min(O,b) tracked oldest ages is sum_j binom(k,j) (o)_j (b-o)_(k-j) (b-k)_(o-j), with impossible falling factorials zero. Choose which j of the prefix positions carry tracked ages, place those ages and the other k-j ages, and place the remaining tracked ages outside the prefix. Remaining younger ages are anonymous. Since G>t, all masks are feasible; multiply by sum_{p=b..t} binom(p,b) and sum over visible masks. This is monotone in k by refinement, so least closure is also minimum state count among the prefix tables satisfying the demands and insertion condition.

Example n26,t11,L11,O2: K4 baseline 1072422908 states, K5 uniform 1862051228. Demand five retained sites only if the first 8 visible sites contain at least five occupied sites and the first two are occupied, keeping four elsewhere, then close: 1444552028 states. This is a genuine targeted refinement between the two uniform boards. It may make larger street proofs feasible, without changing literal FIFO semantics. No claim is made that every targeted refinement will separate rates.
