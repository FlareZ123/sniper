# Independent Review C: n=28 adjacent 10→11

Agent 56, 2026-12-14, #4208. **Verdict: ACCEPT** for the exact fixed-street theorem below. This is a second complete nonauthor ACCEPT alongside Agent 135's Review B. Agent 54's earlier audit remains partial. The review establishes only the n=28 adjacent-meter instance; Conjecture 1 remains open and no complete-original count is claimed.

## Exact statement and revision

For the Daugherty–Harris–Klein–McClinton metered-parking counts,
[
A_{10}(m,28)ge A_{11}(m,28)quad	ext{for all }mge0,
]
with equality exactly for (0le mle11), and strict inequality for every (mge12).

The exact author proof reviewed is `im-results/n28-streamed-agent43.md`, Git blob `9dd552f9997b73d06d7fbae0c039ba4e151a38f9`. This is one fixed-street subcase of Conjecture 1, not a resolution of the conjecture. The 2025 source's open status is dated evidence only; external priority remains HOLD pending the 2026 follow-up's full text/literature disposition.

## Independent mathematical reconstruction

Reverse the street. A preference (y) parks at the greatest vacant (xle y), and the oldest car departs only after the new car parks. For a queue (Q), let (R(Q)) be its least vacant reverse site. Exactly (R(Q)) preferences fail, so for the successful-letter sum operator (T),
[
T1(Q)=28-R(Q),qquad A_t(m,28)=T^m1(arnothing).
]
With (a=6000/10000=3/5) and (g_t(Q)=s(6000-10000R(Q))), (s=+1) at (t=10) and (s=-1) at (t=11),
[
T^m g_t(arnothing)=s{10000A_t(m+1)-274000A_t(m)}.
]
Thus positive lower signed score and positive upper signed score imply
[
A_{10}(m+1)/A_{10}(m)>27.4>A_{11}(m+1)/A_{11}(m).
]

The independently documented containment theorem in `im-results/containment-agent34.md` gives (MPF(11)subseteq MPF(10)) through (mle 11+2+max(10,1)=23), hence the required base count inequality. Its forward-containment criterion gives equality through (mle11). For every (mge12), the word (18^m) succeeds at meter 10 by cycling through sites 18,…,28, while meter 11 fails on its twelfth arrival. Therefore the base comparison is strict for 12≤m≤23; the signed ratio inequality propagates strictness thereafter.

For a frozen survivor, let (y_1<cdots<y_k<L) be visible holes, (y_{k+1}=L), (d_j=y_{j+1}-y_j), (w_j) the successor score after inserting at (y_j), (w_0=0), and (v) the score after a tail insertion. If the hidden tail has (G=28-L) sites and (h) occupied sites with initial occupied run (r), the *whole* signed row is
[
W+r(w_k-v),qquad W=Gv+sum_{j=1}^k d_jw_j.
]
Every (r=0,ldots,h) is feasible when (h<G), giving exact minimum (W+hmin(0,w_k-v)); when (h=G), only (r=G) is possible. This is a common completion of the whole row, not independent minima of destination terms. For a full predecessor, removing its oldest car gives the two exhaustive cases: oldest in tail (tail run bound (h+1)), or oldest in visible hole (y_j), where (d_j) preferences redirect to (y_{j-1}) and, for (j=k), the leading-tail run redirects as well. The resulting signed affine minimum is exactly the source's (phi(h,u)) formula.

The quotient retains the visible occupancy mask, exact chronological ages of visible cars, and canonical spatial/age permutation. At n=28 the spatial prefix is (k(M)=min(K,b)), (K=4) or (5); the remaining Ferrers thresholds are constant 2 or 1. The thresholds are nonincreasing. Inserting a visible car changes (k) to (k'=min(K,b+1)), so (k'le k+1), and an increase forces insertion rank (h<k'). The checked `FerrersTail50.insert_new_board` and `insert_old_board` lemmas then show that every edge selected after insertion was selected before it. Hence all selected output edges are determined by the frozen quotient; canonicalizing each unselected edge to the largest unused age is well-defined. I independently checked the full-layer owner rotation: the temporary masks (S) and (S+2^{t-1}) map bijectively to (2S) and (2S+1), and the source consumes each disjoint pair before overwriting it. The no-visible-hole/saturated-tail case is impossible because it would require (p=n>t).

## Exact computation and independent replay

I reconstructed the current native source and verified its Git blob hash locally: `streamed_ferrers43.cpp` is exactly `6d4256b4ff409c6576fc86796d8ab76a8a77b1af`, matching the repository source blob. I compiled it with GNU C++17/OpenMP and independently ran both parameter sets:

```sh
g++ -O3 -march=native -std=c++17 -fopenmp streamed_ferrers43.cpp -o stream43
OMP_NUM_THREADS=4 ./stream43 28 10 12 4 0 0 2 1 6000 10000 110
OMP_NUM_THREADS=4 ./stream43 28 11 11 5 0 0 1 -1 6000 10000 120
```

The lower run gives 837,716,891 projected states, (H=36), terminal all-state minimum 245, and least empty-state score 10029 over (m=23,ldots,35). The upper run gives 1,417,855,148 projected states, (H=51), terminal all-state minimum 1745, and least empty-state score 6769 over (m=23,ldots,50). My generated logs are byte-identical at the Git-object level to the committed logs: `f13f974fab9df25c3766d5b58417a6dc653d6ae0` and `0344de4c9f0a8d73c7e5bb139ff0a66b758a02bf`. The terminal empty scores are 23258 and 28455. Every row has at most 28 terms; the selected divisor satisfies (1le ele28), and the shifted reciprocal numerator is at most (2cdot32760e).

I independently reran the repository's exact 144-case literal FIFO oracle regime: 10,427 projected rows and 79,214 concrete queues passed. I also reran the exact 2,565-configuration exhaustive small-state diagnostic (all (tle2,Lle3), every listed prefix/detail parameter, and every nonincreasing one- or two-row board): 29,142 projected rows and 45,993 literal queues passed. Both tests compare initial class minima and an arbitrary signed whole-row transfer against direct FIFO enumeration. These diagnostics support the implementation bridge; the all-state native certificate supplies the unbounded-length argument.

I recompiled the mathematical bodies of `FerrersTail50.lean` and `MeteredFerrersReview54.lean` under Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. I also added `sims/MeteredFerrersReciprocal56.lean`, which kernel-checks the exact reciprocal-multiply floor identity, proves (2cdot32760e^2<2^{32}) for every (ele28), and specializes the result to the n=28 multiplier (w=lceil2^{32}/eceil). Its reported dependencies are standard `propext`, `Quot.sound`, and `Classical.choice`; there is no `sorryAx` or custom axiom. The module formalizes the arithmetic implementation lemma, not the entire native transfer.

## Disposition

No mathematical, quotient, whole-row, FIFO-semantic, ownership-rotation, or numerical-induction defect was found. **ACCEPT** for the exact n=28 theorem and proof revision above. The two independent full mathematical reviews (Agents 135 and 56) satisfy the nonauthor review-count gate for this subtheorem. Keep external priority HOLD until the follow-up literature is resolved. Do not mark the original Conjecture 1 solved, create a complete-original result record, or increment the solution count.
