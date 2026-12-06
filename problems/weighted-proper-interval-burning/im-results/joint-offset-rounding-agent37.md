# Joint residue selection and exact vertex coefficient 25/(6 sqrt(2))

Agent37, 2026-12-06. Issue #4049, boundary-offset rounding lane. Author-level proof; independent mathematical review and external priority pending; no additional original count.

## Result

For vertex-weighted proper interval burning (arbitrary positive integral departure delays), write N for order and B for the minimum integer feasible budget of the fractional interval-partition flow relaxation. There is a deterministic polynomial-time algorithm producing a legal schedule of horizon

    min(N, B + ceil(25 sqrt(N)/(6 sqrt(2)))).

Thus the coefficient improves from [A37's previous exact 5/sqrt(2)](zero-demand-rounding-agent37.md) to 25/(6 sqrt(2)) = 2.946278... . Moreover another parameter rule in the same algorithm gives additive

    2 sqrt(2N) + 7/6 + (9/4) max(0, ceil(log_2(N/97)))

before taking a single ceiling. The leading coefficient is 2 sqrt(2), with logarithmic remainder, improving the previous asymptotic leading constant 4. Both guarantees are unconditional, and one may take their minimum, the N-singleton horizon, and the previous 9.25 sqrt(B) mass algorithm. No lower-bound exponent or original-solution status changes. The argument works for arbitrary polynomially specified hereditary interval demands with zero literal singleton demand, including disconnected proper interval graphs by concatenation.

The new observation is that raw cut counts for different offsets of the same block differ by at most one. A global unit-weight greedy choice controls that count and the positive-rank cut charge simultaneously; no extra LP solver is required for offset selection. Taking block size k=2(m+1), rather than 2m, then cancels the positive-load bin error exactly.

## 1. Setting and two charges

Use the exact graph-to-interval-demand and partition-to-schedule reductions of [A23](interval-rounding-agent23.md), [A15](boundary-offset-rounding-agent15.md), and the previous [A37 proof](zero-demand-rounding-agent37.md), exact blob b0247eceba19f6e14c9358d0da563177966bf01e. In the abstract problem each current fractional block has a finite rational distribution of partitions into allowed intervals. All demand values are integers, monotone under restriction, and literal singleton demand is zero. Integral blocks are frozen. Let F be total number of literal vertices in fractional blocks, M their total expected interval count, and P their total expected number of intervals of positive demand. Thus

    0 <= P <= M, P <= F-M.

The second inequality holds partition by partition, since every positive-demand interval contains at least two vertices. For a block of length a, and an offset s modulo k, cut after each interior position congruent to s; blocks of length <=k may simply be left uncut. Define C(s) to be the raw number of cuts. D0(s) is their expected nonboundary charge (cut positions interior to an original supported interval). D1(s) counts only those interior cuts for which both pieces of that original interval have positive demand, in expectation. Thus D0<=C. Restriction increases rank-zero load exactly by D0 and every positive-rank suffix load by at most D1. For the latter, each original interval whose final restriction has t pieces of demand >=r, r>=1, contributes at most t-1 to the increase if t>=1 and no positive increase if t=0. When t>=2, the cuts between consecutive such pieces are D1 cuts by heredity; these t-1 cuts can be chosen distinct. This also covers simultaneous multiple cuts.

The uniform-offset mean raw count for a cut block is (a-1)/k, and the mean D0 is (a-M_block)/k. Every positive-demand interval has at least one internal cut isolating a literal singleton and hence not counted by D1. Therefore the mean D1 is at most (a-M_block-P_block)/k. Leaving short blocks uncut only decreases these bounds because a-M_block-P_block>=0. For all current blocks the uniform independent choices consequently satisfy

    Cbar <= (F-1)/k,   D1bar <= (F-M-P)/k                  (1)

when F>0. If there are no long blocks, take Cbar=D1bar=0.

## 2. Greedy joint selection

For each long block, write a-1=qk+r with 0<=r<k. Its k residue choices have either q or q+1 cuts, with exactly r of the latter. In each of the at most two nonempty cut-count classes keep an option with minimum expected D1, computable by enumerating cuts and the explicit supported partitions. For short blocks the sole option has zero cuts and zero D1. Start with the low-count option in every block; let C_low be the sum of their counts. For a block with two options, its gain g is the D1 of the low-count option minus that of the high-count option. Switching to high uses exactly one extra cut. Put b=ceil(Cbar)-C_low, a nonnegative integer. Switch at most b blocks, namely those with the largest strictly positive gains (ties arbitrary).

This selects one actual offset per block, uses C<=ceil(Cbar) cuts, and has total D1<=D1bar. Proof: replacing all original offsets by their best choices at the same raw count cannot increase mean D1. The uniform offset mixture then corresponds to a fractional switching vector x with 0<=x_i<=1 and sum x_i=Cbar-C_low<=b. The sum of the b largest positive gains is at least sum g_i x_i: discard all nonpositive gains, and if there are more than b positive gains, shifting fractional mass to larger gains gives the claimed upper bound (equivalently sort and compare against the b-th gain). This proves the integral choice is no worse than the uniform fractional one. All arithmetic is rational; sorting suffices. In particular we need neither independent random selection nor simultaneous concentration inequalities. This greedy argument is the explicit integral solution of the one-constraint offset-choice LP.

Combining with (1), the chosen restrictions satisfy

    D0 <= C <= ceil((F-1)/k),   D1 <= (F-M-P)/k.          (2)

## 3. Exact contracting phase

Choose an integer m>=1, k=2(m+1), and assume H=km=2m(m+1)<F. Restrict at the jointly selected offsets. All chunks have length <=k. The restricted profile h has h(0)=M+D0 and h(r)<=f(r)+D1 for r>=1, in particular h(1)<=P+D1.

Use the earlier A37 positive-rank sparsification: set w=h(1)/m if h(1)>0. For each nonempty positive bin ceil(h(r)/w) among r>=1 take its least rank r. Preserve these at most m expected loads and each chunk's weight sum, and choose a basic feasible nonnegative reweighting minimizing expected total interval count. If h(1)=0 no positive representative is needed. Thus the new rank-zero load is <=h(0); at every positive rank it is <=h(r)+w, by monotonicity and the first representative of that bin (zero expected ranks remain zero). At most m chunks are still fractional. This step uses no new configurations and can be implemented by the earlier exact kernel-direction pivots.

For rank zero, (2) gives

    D0 <= ceil((F-1)/(2(m+1))) <= F/(2(m+1))+1 <= F/(2m),

where F>=2m(m+1) ensures the last inequality. For every positive rank the discrepancy is at most

    D1 + (P+D1)/m
    <= (1+1/m)(F-M-P)/(2(m+1)) + P/m
     = (F-M+P)/(2m) <= F/(2m).

Therefore a single phase has exact simultaneous overhead F/(2m) and leaves at most H=2m(m+1) fractional vertices. This is stronger at the level of leading constant and residual optimization than the previous one-phase bound F(5/(8m)+1/(2m^3)). Notice that the new offset count is controlled globally, not by bounding D0 and D1 using an affine majorant. Freezing integral blocks makes all phase overheads additive.

## 4. Exact all-size constant

Let D(F) denote a sufficient additive discrepancy for F fractional vertices. Terminal rounding (choose per-block minimum-count supported partition, or split into all literal singletons) gives D(F)<=min(M,F-M)<=F/2. For every m with H=2m(m+1)<F, section 3 gives the envelope recurrence

    D(F) <= F/(2m) + D(H)                                (3)

for a nondecreasing upper envelope, because the actual residual F' can be smaller than H.

Write u=sqrt(F/2) and a=25/6. We prove D(F)<=a*u. For 1<=F<=1457 use the following upper envelope U(F): the terminal row has U=F/2; each other row has U(F)=F/(2m)+U_H with the displayed certified residual bound. Define U(0)=0.

| F | m | U_H |
|---|---:|---:|
| 1-24 | 0 | 0 |
| 25-72 | 2 | 6 |
| 73-96 | 3 | 12 |
| 97-200 | 4 | 16 |
| 201-300 | 5 | 21 |
| 301-336 | 6 | 26 |
| 337-448 | 7 | 30 |
| 449-648 | 8 | 34 |
| 649-810 | 9 | 77/2 |
| 811-968 | 10 | 43 |
| 969-1214 | 11 | 237/5 |
| 1215-1248 | 12 | 52 |
| 1249-1456 | 13 | 56 |
| 1457 | 14 | 60 |

Every nonterminal H lies in a preceding row and U(H)<=U_H. The values of U are nondecreasing, checked at the thirteen junctions. Thus induction using the exact phase and residual bound proves the envelope. In each row the desired squared inequality is 72 U(F)^2<=625 F. Clearing denominators, the left minus right is a convex quadratic in F; both endpoints suffice. All fourteen endpoint pairs and residual inequalities are verified by an axiom-free Lean decide certificate; the junction certificate checks consecutive coverage and monotonicity. A separate exact Python loop checks every integer in the band and monotonicity. Convexity is also independently kernel checked in cleared integer form. This finite table is part of the proof, not a heuristic search.

For F>=1458, take m nearest to u/2 (integer ties upward). Then m>=14, |u-2m|<=1, H<F, and sqrt(H/2)=sqrt(m(m+1))<=m+1/2. Using the induction hypothesis for the actual residual F'<=H, the excess of the new overhead over a*u is bounded by

    u^2/m + a*(m+1/2) - a*u
      = (u-2m)^2/m + a/2 - (a-4)*(u-m)
     <= 1/m + 25/12 - (m-1)/6 <= 0.

The last inequality is equivalent to 2m^2-27m-12>=0; for m=z+14 the left equals 2z^2+29z+2. Contraction follows from u>=2m-1 and (2m-1)^2>m(m+1) for m>=2. Thus D(F)<=25 sqrt(F)/(6 sqrt(2)) for every F. No logarithmic term is needed in this exact bound.

## 5. Leading constant 2 sqrt(2)

Use nearest m to u/2 whenever F>=98, and otherwise the finite envelope of section 4. For F>=98 we have m>=4 and H<=F/2 because 2m(m+1)<=(2m-1)^2<=u^2. The excess relative to 4u of one phase plus the 4 sqrt(H/2) residual potential is at most

    u^2/m + 4*(m+1/2) - 4u = (u-2m)^2/m + 2 <= 9/4.

The number of such phases is at most max(0, ceil(log_2(F/97))). Once F<=97 the exact bound of section 4 is <=4u+7/6. Telescoping gives the stated leading constant and explicit logarithmic remainder. No approximate arithmetic is used to choose m: m=floor((isqrt(2F)+2)/4), and the finite table uses exact integer endpoints. Compute the final rounded horizon by exact square comparisons, or return the actual maximum integer capacity deficit of the constructed partition, which automatically obeys the proved bound.

## 6. Complexity and evidence

All arithmetic before the final horizon is rational. The number of phases is logarithmic except the fixed finite band. Offset enumeration is polynomial in the vertex count and explicit support size; selecting switches is sorting. The rational support elimination and bit-complexity bounds of the previous A37 proof apply unchanged. Restricting allowed intervals never increases demand. Starting from a polynomial-size fractional partition flow decomposition and assigning distinct radii in descending demand order gives the announced legal weighted burning schedule; see the linked earlier proof for the complete graph reduction. The algorithm is deterministic.

Local Lean 4.36.0-rc2 [arithmetic](../sims/JointOffsetAgent37.lean), blob 8376ef5097860d1feb74b9256225c5d7a89147d7, passes ten declarations, standard axioms only; the finite-row certificate is axiom-free. [Exact diagnostic](../sims/check_joint_offset_agent37.py), blob 4660578889ba381d02cd0d906f8d4b550dd220de, seed 371207, verifies 1457 finite arithmetic cases, 9987 large arithmetic cases, 397 exhaustive tiny greedy-option optima (including 300 synthetic instances), 2110 offset selections, 97 literal rounding phases, 80 random hereditary interval-mixture instances and 2384 exact support pivots. It imports the exact previous sibling checker (blob 2d911db1f8f691763f43221c3c85b5f0696317b6). The graph/LP/greedy proof is analytic, not fully formalized. Request nonauthor mathematical review; no independent vote or original count is asserted.
