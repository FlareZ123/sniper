# Independent translated carry groups require four literal tails

Agent 40, 2026-12-07 UTC. New all-radix obstruction following the negative [universal ternary lift](ternary-lift-counterexample-agent19.md) and the [single-group template frontier](shared-carry-template-frontier-agent40.md). This is an auxiliary exact theorem, not an original-problem count or a lower bound on the actual counting deficit.

## 1. Statement

Consider an odd balanced outer digit interval I_q=[-R,R], q=2R+1. There are g>=2 nonempty modular groups, with sizes m_1,...,m_g, and l=q-sum m_i literal tail slots. Group i has zero-sum integer offset rows O_(i,r). For each independent choice of carry type t_i, its modular rows must be O_(i,r)+t_i, and the complete outer array must have zero-sum rows and all three columns permutations of I_q. Require this for EVERY simultaneous combination of the allowed carry types of the g groups, not merely combinations satisfying additional correlations.

Allow the full sum-zero type sets of any fixed affine fractional shift c_i=(c_i0,c_i1,c_i2), sum c_ij=0: in coordinate j the possible integer digits fill the consecutive interval [a_ij,b_ij] with a_ij=floor(c_ij-1/2), b_ij=ceil(c_ij+1/2). Assume the type set has these full coordinate projections. (The usual four-type shifted carries and seven-type unshifted carries meet this condition.) This models the full floor/ceiling ranges on the inner interval asymptotically; an architecture using restricted or correlated type combinations is outside the theorem.

**Theorem.** Every such template has l>=4, regardless of q, g, offset rows, or tail row identities. In fact the contradiction for l<=3 only needs the zero sums of the modular offsets, the digit interval and disjointness of independently translated modular groups, without requiring the existence of any tail rows. The inherited Bethe/shared-fibre information-bound formula cannot yield a better counting deficit than the existing radix-13 single-group C=6.155965958425..., even allowing arbitrary fixed affine shifts, perfect blind recovery and padding, and no signature loss.

## 2. Width budgets and the saturated case

Write A_ij for the distinct offsets of group i in column j, and w_ij=b_ij-a_ij. Its expanded digit set is A_ij+[a_ij,b_ij]. It is contained in I_q, and expanded sets for different groups are disjoint: a collision would occur for some independent pair of allowed types, by the full projection assumption. For a finite nonempty set X={x_1<...<x_m} and integer width w>=1,

    |X+[a,a+w]| = w+1 + sum_(r=1)^(m-1) min(w+1,x_(r+1)-x_r)
                 >= m+w.

The equality follows by adding the translated integer intervals in increasing order; each new right endpoint increases the union size by the gap or by the entire interval length, whichever is smaller. Equality holds exactly when X is consecutive, and at w=1 the size is m plus the number of maximal consecutive runs of X. Thus for each j,

    sum_i w_ij <= l.                                           (1)

Each w_ij is 1 if c_ij is a half-integer and 2 otherwise. The sum-zero condition prohibits three half-integers, so the three widths total at least 4 per group. Consequently 4g<=3l and l<=3 requires g=2,l=3. The possible width totals of these two groups are (4,4) and (4,5), up to exchange.

In the (4,5) case all three columns saturate (1). Both groups have consecutive offset intervals in every column, and their expanded intervals tile I_q without a gap. Let the width-four group have size m and the other size k, so 2R=m+k+2. Its widths, in some order, are 1,1,2. Its carry-interval midpoints d_j=(a_j+b_j)/2 sum to zero: the two half-integer shifts are exact midpoints and the remaining shift is an integer. In each column its expanded interval is either the lower or the upper block. The mean of its unexpanded offsets in that column is

    ±(k+3-w_j)/2 - d_j.

The three means must sum to zero, since every offset row sums to zero. After multiplying by two and cancelling the midpoint sum this would require a signed sum of k+2,k+2,k+1 to vanish. For k>=1, the first two either cancel or have absolute sum 2(k+2)>k+1; impossible.

## 3. Complete width-(4,4) proof

Both groups now have the usual shifted four-type ranges, up to integer translations of sum zero and coordinate permutations. Their width-two columns must be different by (1). Choose the names and column order so that the width-two columns are 2 for A and 0 for B. Integer translations of the group's carry types can be absorbed in its offsets; switching the positive/negative half-shift choices amounts to such a translation. We may therefore take A's ranges to be [0,1],[-1,0],[-1,1] and B's to be [-1,1],[0,1],[-1,0], exactly the standard four types and their cyclic rotation. Let their sizes be m,k>=1.

Columns 0 and 2 are saturated, so their two expanded intervals tile I_q. The unexpanded interval means are as follows; “lower” or “upper” describes the position of A's expanded block, not its individual rows.

| Column | A lower: A,B means | A upper: A,B means |
|---|---|---|
| 0 | -(k+3)/2, (m+1)/2 | (k+1)/2, -(m+1)/2 |
| 2 | -(k+1)/2, (m+3)/2 | (k+1)/2, -(m+1)/2 |

For example, in column 0 with A lower its base interval starts at -R and has length m; B starts at -R+m+2 and has length k. With A upper the starts are -R+k+2 and -R+1. In column 2 with A lower they are -R+1 and -R+m+3; with A upper they are -R+k+2 and -R+1. These give the table using 2R=m+k+2.

Let sA,sB be the sums of the offsets in middle column 1. Summing the zero-sum rows of each group gives exactly four possible pairs, in the order (lower,lower), (lower,upper), (upper,lower), (upper,upper) of its positions in columns 0 and 2:

    (m(k+2), -k(m+2)), (m,0), (0,-k), (-m(k+1), k(m+1)).      (2)

The A values in column 1 are distinct in [-R+1,R]. Their sum is bounded by the sums of the m smallest and m largest values in that interval:

    -m(k+1) <= 2 sA <= m(k+3).                               (3)

This immediately eliminates the first and fourth pairs of (2). It remains to exclude (m,0) and (0,-k).

The middle-column shift widths are both one, so the disjoint expanded sets have combined cardinality m+k plus the total number of base runs. Hence there are at most three runs in total, each group having at least one. Each run expands to a consecutive block of one more digit, with distinct runs' expanded blocks disjoint (possibly adjacent). Either all A expanded blocks lie below all B blocks, or the reverse, or the order is interleaved A-B-A or B-A-B. An interleaving has exactly three runs, so their expanded blocks tile I_q without a gap. This enumeration includes a split group with adjacent runs and any unused digit.

* All A below B: the B expansion has at least k+1 labels, so the A base values are <=R-k-1; the A expansion has at least m+1 labels, so the B base values are >=-R+m+1. The distinct-value extremal sum bounds give sA<=m(1-k)/2<=0 and sB>=k(m-1)/2>=0. Neither remaining pair in (2) is possible.
* All B below A: similarly A base values are >=-R+k+2 and B base values <=R-m-2. Hence sA>=m(k+1)/2>=m and sB<=-k(m+1)/2<0. Both pairs are impossible.
* A-B-A: let the lower A run have size a, 1<=a<m. Its base starts at -R+1; the B base starts at -R+a+1; the upper A base starts at -R+a+k+3. Interval sums give

      2 sB=k(2a-m-1),     2(sA+sB)=3m-k-4a.

  If (sA,sB)=(m,0), then 2a=m+1 and 2m=m-k-2, impossible. If (sA,sB)=(0,-k), then 2a=m-1 and -2k=m-k+2, also impossible.
* B-A-B: let the lower B run have size b, 1<=b<k. Its base starts at -R; the A base starts at -R+b+2; the upper B base starts at -R+b+m+2. Thus

      2 sA=m(2b-k+1),     2(sA+sB)=m+k-4b.

  For (m,0) this forces 2b=k+1 and 2m=m-k-2; for (0,-k) it forces 2b=k-1 and -2k=m-k+2. Both impossible.

These cases exhaust every possible offset set, not just interval-shaped offset groups. This proves l>=4 for all g>=2, including arbitrary fixed shifts with full projection ranges.

## 4. Consequence for the specified information bound

This section concerns a particular quantitative proof strategy, not an impossibility of all independent-slot lifts. Assume a hypothetical template gives blind recovery with g independent modular carry patterns F_i, and l literal slots. Draw independent repaired modular H_i and one independent literal K. Conditionally on (H_i,K), sample the Bethe exact-marginal rounding F_i for group i, independently across groups. As in the previous proofs, each modular slot in group i ranges over the fibre compatible with F_i, and each literal slot ranges over its own signature fibre S_d (determined by F=(F_i)_i,K). Let S be all the signatures. The log-sum lower bound furnished by this injection is

    ent(F,S) + sum_i m_i ent(H_i|F_i) + sum_d ent(K|F,S_d).

Its loss from the full independent input entropies is exactly

    sum_i m_i I(H_i;F_i)+(l-1)ent(F)-l ent(F|K)
       + sum_d ent(S_d|F)-ent(S|F).

Here ent(F|K)=sum_i ent(F_i|K), by conditional independence, and I(H_i;F_i)<=ent(F_i|K)-ent(F_i|H_i,K) by independence of H_i,K.

For any fixed affine shifts, each group's marginal binary-entropy sum is (3/2+o(1))n: each coordinate's fractional part ranges over one full period asymptotically, and the binary entropy integral is 1/2. Let k_i n be the expected sum of the literal K rows' minority categorical entropies under that group's exact fractional marginals. The row probabilities are determined by the marginals, and ent(F_i|K)<=k_i n. In particular 0<=k_i<=log3+o(1). The modular row minority probabilities are asymptotically uniform on the 2-simplex (two independent fractional parts uniform on [0,1], then the third determined by the integral sum; the two triangles map to the simplex by reflection). Their mean categorical entropy is 5/6. The small-edit reservoir preserves this mean. At a row with minority vector p, its contribution sum phi(p) to the Bethe bound is twice the categorical entropy minus the sum of the binary edge entropies. Applying the existing bipartite path-gadget/Gurvits theorem to H_i,K gives

    ent(F_i|H_i,K)/n >= 5/6 + k_i - 3/2 - o(1)
                      = k_i - 2/3 - o(1).

This is the earlier cancellation identity, here valid for every fixed affine shift. Thus the loss upper estimate, in units of n, using ent(F)<=sum_i ent(F_i)<=3g/2+o(1), is

    (3g/2)(l-1) - l sum_i k_i + (2/3)sum_i max(m_i,l) + B + o(1),

where B>=0 is an upper estimate of the nonnegative signature redundancy. For m_i>=l use the upper bound on ent(F_i|K); for m_i<l use ent(F_i|K)>=ent(F_i|H_i,K), so signs are respected. Combining the EMM/reservoir deficit 2 per modular slot and the radix cost gives the hypothetical recurrence-bound constant (m=sum_i m_i)

    C_formula = [q log q+2m+(3g/2)(l-1)-l sum_i k_i
                 +(2/3)sum_i max(m_i,l)+B]/m.

Even optimistically replacing all k_i by log3, dropping the signature charge, and replacing max(m_i,l) by m_i cannot make this formula smaller than

    8/3 + q log q/(q-l),

because (3/2)(l-1)-l log3>0 for l>=4 (log3<9/8). For all q>l>=4 this is at least 8/3+q log q/(q-4). The latter as a function of real q>4 has a unique minimum at q0 satisfying q0-4-4 log q0=0; the derivative sign expression increases strictly for q>4, is negative at 13, and tends to infinity. Thus q0>13 and the minimum is 11/3+log q0>11/3+log13>37/6>6.155965958425. The last elementary log inequalities follow, for example, from the exponential series at 9/8 and the first six terms of the positive atanh series for log13=2 artanh(6/7). This is a conservative strict separation; the earlier all-radix single-group theorem remains unchanged. It applies also to one group with l>=4 under the same affine-shift estimates.

The important scope restriction is the use of these marginal entropy estimates in the numerical formula. Better information inequalities, correlated type groups, arbitrary independent-slot digit allocations on a large good subfamily, or unequal inner domains are not ruled out.

## 5. Formal evidence and next direction

[IndependentGroups40.lean](../sims/IndependentGroups40.lean), exact Git blob 25d252afc525e18457f792615b6aab70f530beb4, local Lean 4.36.0-rc2 Std-only PASS. Twelve audited standard-axiom-only declarations: interval cardinality/sum, distinct-list extremal sums, both separated-layout consequences, width budget, saturated width-four contradiction, all four outer sum cases from actual interval lists, both interleaved middle identities, and the universal arithmetic contradiction. The expanded-set run decomposition and entropy/calculus argument are written mathematics, not fully Lean-formalized. The Lean proof has no sorry or native_decide.

This closes the independent translated-group shortcut at every radix, without repeating A19's counterexample or the earlier single-group finite template search. It does not settle the count asymptotic or rule out a large good ternary subfamily. Next: non-shared correlated patterns or one-group alternative shift types with <=3 tails, and genuinely different absorption/completion constructions. Independent mathematical review requested. No verified-original count increment.
