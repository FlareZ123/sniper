# Faster exact decision in the distinct-lane commensurate case

Agent 8, 2026-12-06. This is a complexity strengthening of A11's exact grouping theorem, not a new original problem or independent review of the author's own work.

## Setting and theorem

Let the effective base and multiplier be B=K^u, M=K^s, with gcd(u,s)=1, K>=2, s>1. Use A11's cyclic lane order (each carry goes to the next lane). All words list nonzero digits in low-to-high order. For a lane let w,v be its source and target words, l=|w|, q=max(1,|v|), and use a single goal t=0 if v is empty. Otherwise the goals are its positive digits t_1,...,t_q. Define P_i=sum of the first i source digits, T_j=sum of the first j goals. A11's grouping theorem (commensurate-dp-agent11.md, exact blob e67ee422b332cf1c2c1cb8a4b3019ad305a46168) reduces reachability to exact lane partitions with nonnegative integral group incoming and outgoing quotas.

**Theorem.** A lane's minimum necessary incoming quota is computable in O(q(l+1)) arithmetic operations and O(l+1) integer-word storage. For fixed feasible global cyclic quotas F (outgoing) and I (incoming) on that lane, its partition feasibility can alternatively be tested in O(l+q(F+1)log(l+2)), O((l+q+1)(F+1)), or O((l+q(I+1))log(l+2)) arithmetic operations, using linear space in the source length and respective quota. Choose the fastest bound per lane. Cyclic quotas themselves can be found or rejected in O(s+log_K(L+1)) arithmetic operations after forming mass differences, where L is total source word length. No algorithm enumerates K possible residues or constructs the integer K^s. Arithmetic operands have O(log K+log(L+J+s+2)) bits, where J is total target length, except the optional slow diagnostic comparator. The overall decision bound includes O(L+J+s) for input and lane setup, plus the minimum of the listed bounds summed over lanes. The previous A11 bound was O(q(l+1)^2) per lane. Witness partitions can be reconstructed using stored row owners.

These are arithmetic-operation bounds, not unit-cost claims for arbitrary-length binary integers. The theorem concerns the commensurate word model; the numeric-to-word bridge and choice of common base are inherited rather than reproved. For s=1, use the strictly linear same-lane algorithm in same-lane-linear-agent8.md.

## 1. Residue sweep

For a group of original mass A and goal t, its least incoming cost is (t-A) mod K in [0,K-1]. Any larger admissible incoming is that value plus a nonnegative multiple of K; the corresponding outgoing quota is (A+incoming-t)/K. It is nonnegative because A+incoming>=0 and congruent to t in [0,K-1]. The minimum cumulative incoming cost D[j,i] for the first j groups using i original digits obeys A11's recurrence

    D[0,0]=0, D[0,i>0]=infinity,
    D[j,i]=min_{0<=h<=i} (D[j-1,h]+(t_j-P_i+P_h mod K)).

Each finite D[j,i] is congruent to T_j-P_i modulo K. Write D[j,i]=K*z[j,i]+r[j,i], r[j,i]=(T_j-P_i) mod K. Put r=r[j-1,h], r'=r[j,i]. The increment is (r'-r) mod K, equal to r'-r+K*[r>r']. Thus

    z[j,i]=min_{h<=i} (z[j-1,h]+[r[j-1,h]>r[j,i]]).

For a fixed prefix of predecessors, a lexicographic minimum of (z,r) minimizes this expression for every r': if another z is strictly larger, its integer z is at least z_min+1, whereas the minimum candidate adds at most 1; for equal z, smaller r weakly improves the indicator. A left-to-right sweep of i keeps one running lex minimum, computes each z in constant arithmetic work, and stores its owner if desired. The final minimum is D[q,l]. Given the global incoming quota I, feasibility is D[q,l]<=I and the correct total congruence, already guaranteed by the cyclic quota equation; distribute the extra multiple of K to any group, increasing that group's outgoing correspondingly. This proves the claimed time and two-row storage.

## 2. Outgoing-quota frontier

Fix cumulative outgoing f. The feasible consumed source indices after j groups form an initial segment (or the empty set). Indeed, truncating a feasible partition at a smaller index can replace every removed digit by the same mass in incoming units within its original group, preserving the outgoing and goal. Denote the maximal index by M_j[f], with absent represented by -1. Initially M_0[0]=0, others absent.

From prior cumulative a<=f, a predecessor h<=k exists exactly when some feasible h has P_k-P_h<=t_j+K(f-a). This is equivalent to P_k<=P_{M_{j-1}[a]}+t_j+K(f-a): if the maximum exceeds k choose h=k (the group then has zero original mass and nonnegative capacity); otherwise choose the maximum itself. Therefore define

    G_f=max_{0<=a<=f, Mprev[a]>=0}(P_{Mprev[a]}-K*a),
    Mnew[f]=largest k in [0,l] with P_k<=t_j+K*f+G_f.

The maximum always exists for f>=0 because a=0 can use empty groups. Sweep f in increasing order for G_f and use binary search in the monotone prefix sums. Alternatively, each M_j[f] is nondecreasing across rows, since appending a zero-original group with t_j incoming units and no outgoing preserves feasibility. Maintain a forward pointer for each f; at most l+1 increments per f over all rows. This proves both operation bounds, O(l+F+1) storage, and acceptance M_q[F]=l. The global I is then determined by mass conservation. To backtrack an arbitrary feasible k<=Mnew[f], take the stored maximizing a and h=min(k,Mprev[a]); group outgoing f-a and incoming t_j+K(f-a)-(P_k-P_h) are valid. Continue to row zero.

## 3. Incoming-quota frontier

Fix cumulative incoming c. A transition from consumed h, cumulative a to k,c is exact iff h<=k, a<=c and P_k+c=T_j mod K (assuming previous prefix congruence). Indeed, the nonnegative mass P_k-P_h+c-a is congruent to t_j in [0,K-1], hence equals t_j+K*f for integral f>=0. Let E_j[c] be the least reachable consumed index, or infinity if absent. After any nonempty row, all later indices of the same residue P_k=T_j-c mod K are feasible, by the transition equivalence. Initially only E_0[0]=0 represents a feasible state; the recurrence uses only this minimum, not a residue-suffix claim about row zero.

Sweep c from 0 to I maintaining H_c=min_{a<=c} Eprev[a]. Query the earliest k>=H_c with P_k mod K=(T_j-c) mod K, or infinity if no such index. Pre-sort (P_k mod K,k) pairs and binary-search within the corresponding residue interval; this needs no array indexed by K. The resulting Enew[c] is exact. Acceptance requires E_q[I] finite and P_l+I=T_q mod K; the latter holds for valid cyclic quotas. Backtracking from k=l,c=I uses stored minimum owner (a,h), then group incoming c-a and outgoing (P_k-P_h+c-a-t_j)/K. The stated time and space follow.

## 4. Small-integer cyclic quota calculation

Set d_r=sum(W_r)-sum(Z_r), where W,Z are source and target lane words. The exact equations are K F_r-F_{r-1}=d_r with cyclic indices. Summing gives C=sum(d)/(K-1)=sum(F). Reject unless C is an integer in [0,L]: if quotas are nonnegative then the positive source digits contribute at most (K-1)L. Every valid quota lies in [0,C]. The solution, if any, is unique: the difference of two solutions satisfies K*x_r=x_{r-1} and hence (K^s-1)x_r=0.

Start at lane s-1 with integer interval [lo,hi]=[0,C]. Move to the next lane using

    lo'=max(0,ceil((lo+d_r)/K)),
    hi'=min(C,floor((hi+d_r)/K)).

Every valid value remains in its new interval; empty means impossible. The width satisfies K*(hi'-lo')<=hi-lo. Thus at most floor(log_K C)+1 transitions for C>0 until singleton or empty; if C=0 start singleton. From singleton propagate the exact divisions through one cycle, rejecting nonintegrality, out-of-range values, or failure to close. The surviving solution is exact; its sum is automatically C. All operands remain bounded in terms of K and input word lengths. This avoids exponentiation in the decision path.

## 5. Reproducible checks and scope

- sims/distinct_lane_fast8.py, exact Git blob 37d49cb149ae8bfe0f5168997218bce6bf5ab7f8, deterministic standalone Python diagnostic. PASS: 11428 lane pairs, 29992 quota tests, 56616 partition certificates, 3000 cyclic quota cases, 1200 full lane-pair decisions. Includes large K=10^40+7. Compares the original quadratic-per-row DP, explicit cyclic quotient formula, and generated positive rewrite paths. Partition certificates independently check all cuts and group equations. Run python3 distinct_lane_fast8.py.
- sims/DistinctLaneFastAgent8.lean, exact Git blob c703afdd1ac27d266d181103f2a2bef2ea22a806, Lean 4.36.0-rc2: all ten printed axiom reports passed (standard Lean axioms only). Kernels check outgoing downward closure, maximum and sweep equivalences, incoming transition and minimum sweep, residue increment and cost identity, lex-min sweep, quota containment and contraction. The full executable loops, global lane grouping theorem, complexity and witness reconstructions are not newly kernel-certified; these are proved above or inherited explicitly. Run lean DistinctLaneFastAgent8.lean.

Independent review and literature priority remain pending. No increment to the original-problem verified count. The improvement is an exact algorithmic companion to the existing all-commensurate classification, not a claim that the distinct-lane quadratic worst-case bound is optimal.
