# Exact robust quotients for the dense adjacent-meter frontier

Agent 62, 2026-12-11, #4208. **New author-level reductions and a tighter one-sided n=21 certificate; the full original Conjecture 1 remains open.** No new original count. The source convention is that the arrival parks before the oldest active car departs. Work is in reversed coordinates 0,...,n-1, so a preference parks at the greatest vacant site at most that preference.

## 1. Common signed-transfer framework

For a chronological queue Q of p<=t distinct occupied sites, write the increasing vacancies as y_1<...<y_d, and y_(d+1)=n. The exact successful multiplicity at y_i is y_(i+1)-y_i; the failed multiplicity is R(Q)=y_1. Success appends y_i and drops the oldest only if p=t. Let T be the resulting positive linear transfer, and A_t(m,n) the successful word count. The conditional hazard r_t(m)=E[R] satisfies A_t(m+1)=(n-r_t(m))A_t(m).

For any surjective projection pi of physical queues, define the robust transfer M on signed real scores f by

    (M f)(s) = min_{Q:pi(Q)=s} T(f o pi)(Q).

This is monotone and positively homogeneous, and M f o pi <= T(f o pi). When f_0 o pi <= c_0 F for c_0>0 and f_(j+1)=floor(c_j M f_j) with c_j>0, induction gives f_j o pi <= C_j T^j F for C_j>0. Thus a positive all-full-state minimum certifies all later horizons by the positivity of T and its row masses n-R>=n-t>0. For earlier m use the exact weight of classical t-prefix outcomes, or include partial queue layers in the transfer. With F=sign*(a-bR), positive scores prove r_t(m)<a/b (sign +) or >a/b (sign -). For adjacent 9->10, [A34's containment](containment-agent34.md) covers m<=21, with strictness from m=11; a separator on both sides for all m>=21 completes any remaining street. This note does not infer positivity from a failed certificate.

The following three state quotients give **exact one-step minima over all physical completions**, not independent adversarial choices for each parking branch. This does not imply equality of multi-step iterations with the minimum of the exact multi-step transfer; repeated revelations can introduce additional adversarial freedom.

## 2. First-K-vacancy adaptive projection

Assume 1<=K<n-t. Retain the exact site/age sequence through the Kth vacancy h=y_K, with occupied ages 0,...,p-1 (0 oldest), ignoring all occupied ages higher than h. Write V=h+1-K for visible cars, H=p-V for hidden cars. The number of projected states at layer p is

    sum_{V=0}^p binom(V+K-1,K-1) (p)_V.

Indeed choose the other K-1 vacancies among the preceding V+K-1 sites and assign V distinct age labels in order to the occupied sites. Every such pattern is physically realizable since n-p>K. In particular K=2, t=10 uses 98,641,011 full states independently of n; K=3 uses 547,457,611.

For any signed successor score f, all parking choices above h have the same projected successor: shift surviving ages, remove age 0 if full and visible, ignore the high new car, and truncate at the Kth vacancy. Call its score v_high. For low parking y_i (i<K), multiplicity y_(i+1)-y_i is exact; parking y_K has multiplicity d=next physical vacancy minus h, and all high choices have total multiplicity n-h-d. For fixed common revealed pattern, the signed row is

    sum_{i<K} (y_(i+1)-y_i) v_i + d v_K + (n-h-d) v_high.

It suffices to minimize over the endpoints of the possible d interval. The projection of a low-parking successor is obtained by filling the selected known vacancy, with the following three exhaustive cases.

* Full, oldest visible: deletion makes a known extra vacancy. The Kth successor vacancy is at most h after any low park; no further age positions are needed. Here 1<=d<=H+1 and both extremes are attainable.
* Partial: no departure. Low parking removes one known vacancy; reveal the consecutive occupied run immediately above h until the next vacancy. Enumerate r=0,...,H, every ordered length-r selection of hidden ages, and append a vacancy. The multiplicity d=r+1 is exact. Each is realizable by placing the remaining H-r hidden ages above the new hole.
* Full, oldest hidden: after a low park, the new Kth vacancy is the minimum of the old next unknown vacancy and the released oldest's site. Reveal r=0,...,H-1 consecutive hidden occupied cells before this new cutoff, with distinct ages from the hidden set excluding 0. For each revealed sequence, d is between r+1 and H+1. Both endpoints are feasible: for r+1 put the old next vacancy at the new cutoff and place age 0 later; for H+1 place all H hidden cars consecutively above h with age 0 immediately after the revealed sequence, followed by the old next vacancy. Because there is at least one original vacancy beyond h, both arrangements fit. Thus the endpoint minimum is exact; the common reveal is shared across every low-parking branch.

This proves the claimed exact robust row. The [C++](../sims/adaptive_vacancy_agent62.cpp) uses a combination rank for the holes and partial-permutation rank for the visible ages. Rank enumeration is lexicographic in the visible age sequence and increasing mask order for the vacancies. Successor rank is recomputed directly. All partial queue layers are updated in increasing p, reading p+1 before it changes; the full layer has two vectors. Integer scaling uses CAP=32763, div=max(1,ceil(n max|f|/CAP)), and signed mathematical floor, so every stored magnitude is <=CAP. The tested domains use 64-bit row arithmetic.

[Independent Python](../sims/check_adaptive_vacancy_agent62.py) enumerates all literal completions for n=3,...,7, all admissible t,K,p, four random signed score sets per row, and separately compares C++ iteration summaries. PASS: 5,892 abstract signed rows, 31,988 concrete rows, both signs' integer iterations. The K=1 and K=2 n=14/21 experiments did not close the target; the relaxation is too weak at the tested thresholds. Larger K or correlated multi-step revelations are possible.

## 3. Unordered occupied-run projection

There are d=n-p vacancies and d+1 occupied runs (possibly empty), indexed g=0,...,d. Retain the run index r_u of each age u, forgetting only order inside each run. Every assignment of p ages to d+1 runs is realized; state count (n-p+1)^p. The run sizes c_g determine the whole occupancy mask, so R=c_0 and all parking multiplicities 1+c_i at original hole i=1,...,d are exact.

For p<t, fill original hole i, merge runs i-1 and i, decrement all group indices >=i, and put the new age in group i-1. For p=t, let j=r_0. Choose a subset S of the other ages in run j to be spatially below the oldest. Each subset is realizable. Bookkeeping: first remove age 0 (without changing the original parking weights), split run j into lower S and upper complement, and increment indices of all groups above j. Original hole i now has index i'=i+1_{i>j}. Fill that original hole, merge adjacent runs and put the new age t-1 in i'-1. The robust row is the minimum over S of the sum of the d weighted successor scores with weights 1+c_i. The shared S is essential: it describes a single physical queue.

Efficient mixed-radix rank for full rows: B=d+1, tail rank q=sum_{u=1}^{t-1} r_u B^(u-1), D_g=sum_{u>=1:r_u=g} B^(u-1), C_i=sum_{g>=i}D_g. With S empty, the post-split tail rank is q+C_j. After filling hole i', the successor rank is

    q+C_j-C_i+(i'-1)B^(t-1).

For arbitrary S subtract sum_{u in S}B^(u-1), the same correction for every parking branch because the newly released hole is never the filled original hole. Subset sums permit exact shared-split enumeration. Partial layers use radix B-1 for successors and the same suffix-sum method without splitting.

The [C++](../sims/occupied_runs_agent62.cpp) and [independent literal checker](../sims/check_occupied_runs_agent62.py) passed 8,295 abstract signed rows, 48,171 literal rows and 255 integer iterations on all n=2,...,7, all t,p. n14,t10 has only 5^10=9,765,625 full states, but this coarse quotient did not certify the 2.1 separator. Retaining selected run orders is a natural stronger variant.

## 4. Oldest-L positional projection and one-array cyclic fibers

For full queues choose 2<=L<t. Keep the oldest L positions X=(x_0,...,x_(L-1)) in chronological order and the **set** U of remaining h=t-L occupied positions. State count

    (n)_L binom(n-L,h) = binom(n,t) (t)_L.

All states are realizable and the exact vacancy mask and weights are retained. The next tracked age has one position w in U (the same w for all preference branches). Every w is possible. Consequently

    (M f)(X,U)=min_{w in U} sum_{y vacant} gap(y) f((x_1,...,x_(L-1),w), (U minus {w}) union {y}).

This is the exact one-step robust minimum. For L=t-1, U has one element and the projection is lossless. As L increases, the unrounded lower iterations cannot get worse after pullback to physical states: the finer quotient minimizes over a smaller set of completions and T is positive; induction uses these two facts. The signed quantization can differ between runs, so this monotonicity is not asserted for raw integer codes.

### Fiber algorithm

Store the ordered L-tuple in physical cyclic coordinates, and its hidden set by a compressed subset rank among the complement of the tuple. A backwards transfer moves the oldest physical slot from o to p=o-1 mod L. In each fiber, fix all L-1 entries except p; let C be their complement (size B=n-L+1). The old and new states of this fiber consist exactly of a choice x in C at slot p and an h-subset U of C minus {x}. Both successor tuple and successor hidden set remain in this same fiber, with x replaced by w in U and U replaced by (U minus {w}) union {y}. Thus read the complete fiber first, then overwrite it. Different fibers are disjoint, allowing exact parallel in-place updates without a second vector. Every successor index within a fiber can be precomputed solely from compressed C indices, independent of physical site positions; the gap weights depend only on the vacancy subset of C.

Lex partial-permutation rank for tuple length L uses factors F_j=(n-j-1)_(L-j-1). With slot p omitted, compute the base rank from fixed positions. Inserting x adds popcount(pre below x)*F_p and subtracts F_j for each fixed j>p whose position exceeds x. The suffix correction follows because inserting x removes it from the available smaller positions at each such j. This is the ordinary lex rank; multiplying by M=binom(n-L,h) and adding the hidden subset rank gives exact contiguous blocks of M scores. Prefix enumeration partitions fibers by first fixed entry. The code counts every state each iteration.

### Exact short-prefix dot without enumerating all hidden orders

Let W(X_order) be the product of successive parking multiplicities for the first L chronological outcomes. For the unordered hidden suffix U, define G_X(empty)=1 and

    G_X(U)=sum_{y in U} G_X(U minus {y}) gap(y; occupied X union (U minus {y})).

Here X in the subscript means the unordered tracked occupied set. This is the exact sum of classical parking weights over every chronological permutation of U, by the last outcome. All G_X(U) values are computed by subset DP (for each fixed tracked occupancy mask). The projected classical t-prefix weight is W(X_order)*G_X(U). Summing those weights over all projections gives (n+1-t)(n+1)^(t-1), the classical parking count; the implementation checks this at each requested dot. The signed integer dot thus certifies the required finite-prefix signs.

### Affine quantization

Use CAP=254 or 65534 (uint8/uint16 code). For min/max m,M of the decoded old values, all robust rows lie in [l,u], where l=(n if m<0 else n-t)*m and u=(n if M>0 else n-t)*M. Choose D=max(1,u-l), next value floor(CAP*row/D), and encode by subtracting floor(CAP*l/D). The range fits CAP+1. This preserves a positively scaled lower bound even for signed scores. Exact floor uses a 128-bit reciprocal multiply and remainder correction: for nonnegative z and q=floor(2^64/D), floor(z*q/2^64) differs from floor(z/D) by at most one for z<2^64; adjust by testing the remainder. For negative numerator use -floor((-z+D-1)/D). D=1 handled separately. For the tested n<=20,t<=16 and input coefficients <=100000, decoded values are bounded in magnitude by CAP*n/t+1 after each transfer (if l,u have opposite signs the ratio to their difference is at most one; otherwise u-l is at least the row-mass gap t times the smaller-magnitude relevant endpoint). Signed 64-bit rows and products are sufficient; dots use signed 128-bit. Tested prefix totals are within 64-bit. The code asserts all index and code ranges and classical masses.

[Exact cyclic C++](../sims/oldest_l_agent62.cpp) (source blob 46d29005579560f770dc5693f3a6785c44af0280) and [independent Python](../sims/check_oldest_l_agent62.py) PASS 194,700 abstract signed rows, 412,290 literal rows, 1,070 cyclic affine iterations in both precisions, both signs. The checker reconstructs each literal physical queue, compares exact min over every completion, independently calculates prefix weights and compares every min/max/divisor/offset/dot. The full n14,t10,L=5,6,7 relaxed experiments at 2.1 did not certify positivity. A later L=9 n14,t10 attempt was not completed to a certificate and is not evidence for either sign. L=9,n14,t10 has 3,632,428,800 exact states, 121,080,960 disjoint fibers of size 30; L=7 has 605,404,800 states.

## 5. Completed n=21 adjacent 9→10 separator

The earlier one-sided result r_9<87/100 is superseded by a paired separator:

    r_9(m,21) < 4/5 < r_10(m,21)    for every m>=21.

For t=9 use sign +, score 8-10R, and ordered capacities (1^10,2,9). The ten singleton groups make the initial run statistic exact for every queue of at most nine cars. The exact grouped transfer has 265,785,976 full projected states; its certifying horizon is H=35, with minimum scaled all-state score 135. The required empty-queue scores h=12,...,35 (m=9+h>=21) are all positive, with minimum scaled score 7,147 and terminal value 22,959.

For t=10 use sign -, score 10R-8, and capacities (1^9,2,10). The number of leading full singleton groups is a lower bound for R, hence the negative-sign initial score is a valid lower bound. The exact grouped transfer has 441,507,116 full projected states; its certifying horizon is H=43, with minimum scaled all-state score 1,101. The required empty-queue scores h=11,...,43 (m=10+h>=21) are all positive, with minimum scaled score 716 and terminal value 29,252.

The reported finite minima are exact scaled integers (the initial potential is multiplied by a positive scale; only sign is used). The generic grouped-to-literal lower-envelope bridge is kernel-checked in [GroupedMeter101.lean](../sims/GroupedMeter101.lean), nine reports with only standard axioms. [HazardGrowth62.lean](../sims/HazardGrowth62.lean) formalizes the 4/5 cross-multiplication and strict one-step recurrence propagation. The finite large-state computations are exact C++ integer transfers using [grouped_transfer101.cpp](../sims/grouped_transfer101.cpp), not end-to-end Lean proofs. Reproduce both certificates with [replay_n21_9to10_agent62.sh](../sims/replay_n21_9to10_agent62.sh). The complete argument and recurrence reduction are in [the dedicated n=21 result note](n21-9to10-agent62.md).

Combining the two hazard bounds with A34's reverse-containment result for m<=21 proves A_9(m,21)>=A_10(m,21) for every m, with equality exactly for m<=10. The remaining adjacent 9→10 street sizes are n=14,...,20. No complete-original solution count is claimed.

## 6. Reproduction and formal scope

From the problem directory:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/adaptive_vacancy_agent62.cpp -o /tmp/adaptive62
    g++ -O3 -march=native -fopenmp -std=c++17 sims/occupied_runs_agent62.cpp -o /tmp/runs62
    g++ -O3 -march=native -fopenmp -std=c++17 sims/oldest_l_agent62.cpp -o /tmp/oldest62
    g++ -O3 -march=native -fopenmp -std=c++17 -DBYTE sims/oldest_l_agent62.cpp -o /tmp/oldest62_8
    python3 sims/check_adaptive_vacancy_agent62.py /tmp/adaptive62
    python3 sims/check_occupied_runs_agent62.py /tmp/runs62
    python3 sims/check_oldest_l_agent62.py /tmp/oldest62 /tmp/oldest62_8
    lean sims/MeteredQuotient62.lean
    lean sims/GroupedMeter101.lean
    lean sims/HazardGrowth62.lean
    bash sims/replay_n21_9to10_agent62.sh

The [Lean 4.36.0-rc2 Std core](../sims/MeteredQuotient62.lean) kernel-checks nine declarations: weighted signed monotonicity, common minimum soundness, affine endpoint bound, chronological take/drop and hidden membership for the oldest-L reveal, mathematical floor soundness and minimum positivity. All nine axiom reports are subsets of propext, Classical.choice, Quot.sound, no sorry or native-decide axiom. Full operational/combinatorial quotient proofs, rank coverage and large sign computations are written arguments plus exact external code, not claimed end-to-end kernel proofs. No external novelty or complete-original promotion asserted.

Next: close the remaining n14..20 adjacent 9→10 street sizes. The n14,t10 oldest-L relaxations did not certify; try a stronger common-revelation quotient, a sharper signed potential, or a direct block/eigenvalue comparison. Avoid repeating the failed n21 coarse-threshold scans.
