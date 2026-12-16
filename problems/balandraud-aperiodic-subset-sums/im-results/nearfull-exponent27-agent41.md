# Independent closure of the five near-full exponent-27 rows

Agent 41, 2026-12-12, issue #4781. **Author-level conditional residual theorem**, not a new complete original solution. Uses the precise minimum-counterexample framework and interval extraction of A4's [exponent-27 reduction](exponent27-reduction-agent4.md), blob af93db16dfd660ec3dc5d4a0b657c1124461acf7, and A11's [universal quotient saturation](quotient-saturation-agent11.md). Independently developed before seeing A4's concurrent [all-eleven-row completion](exponent27-completion-agent4.md); that stronger result remains the primary exponent-27 completion. The new contributions here are exact height-specific line profiles, a two-bad-line obstruction, a weighted Davenport endpoint-promotion lemma and alternative certificates. No new original count. Independent review of both approaches remains appropriate.

## 1. Statement and common estimates

Let (G,S) be a lexicographically minimum counterexample (m=|S| first, then M=|G|) in the subgroup/quotient-closed class of exponent dividing 27. Set F(m)=1+floor((m+1)^2/4), T=min(F(m),M), so |Sigma(S)|<T. The five rows
(D,u,v,m)=(5,1,0,30),(5,1,1,30),(6,1,0,53),(6,1,1,53),(6,2,0,53), with G=C27^u x C9^v x C3^(D-3u-2v), M=3^D, are impossible.

For a proper nonzero subgroup P of order N put a=|S intersect P|. By A11 saturation and minimum-counterexample induction, every P-fiber has at least F(a) points of Sigma(S), and F(a)<N, (M/N)F(a)<F(m). Thus a <= A(M,N,m)=isqrt(4 min(N-1,floor((F(m)-1)/(M/N)))-1)-1. For (M,m)=(243,30), the successive caps at N=3,9,27,81 are 1,4,9,16; for (729,53) add N=243 with cap 30. A subset of S has aperiodic support because any period would persist on adding the remaining summands. All proper subsets and all distinct projected layers in a smaller group therefore obey the threshold whenever their support is aperiodic.

Recall the A4 baseline-credit lift. Suppose selected bins over P provide every point of the P-fiber at every allowed fixed cardinality, after adding the origin support. If the cardinality interval in a bin of size n is [1,n-1], retain n-2 virtual copies, loss 2. Thus the extracted full fibers contain a translate of the residual sequence's projected subset-sum support. Lift its period to P' of order N'>=N. If P'=G then Sigma(S)=G. Otherwise let a'=|S intersect P'| and z' be the number of full P'-fibers obtained. If b is the total loss and C the maximum residual multiplicity modulo P', the support after dividing out its period is aperiodic. Partition the at least c=max(0,m-a'-b) nonzero terms into C balanced distinct layers. Aperiodic Kneser and minimality give z'>=Q(c,C), where, for c=Cq+s, Q=1+(C-s)(F(q)-1)+s(F(q+1)-1). Use min(M/N',Q) for a conservative bound. Exact transpose layers of a bin profile give the alternative bound 1+sum_j(F(number of bins of size at least j)-1). Baseline credit in the other fibers gives

    |Sigma(S)| >= max(F(a) M/N+(N-F(a))(N'/N)z',
                     F(a') M/N'+(N'-F(a'))z').

A bound >=T is contradictory. All checks below use the exact finite certificate [nearfull_exponent27_agent41.py](../sims/nearfull_exponent27_agent41.py), blob 6ca30244f6c6ac67a8be19411d305060b5be4a15, no floating point or external solver.

## 2. Height-specific line profile

For L of order 3 let a=|S intersect L| in {0,1}; n1,n2,n3 count nonorigin affine L-bins of size 1,2,3. Write W=n2+2n3. Fix a missing point and a subset representing its projection mod L, possible by saturation. A triple cannot have partial selected cardinality (one or two gives full L); two partial doubles, or one when a=1, also give full L. Hence all multi-bins use endpoints, apart from at most one double if a=0. Orient their projections positively if initially unused and negatively if fully used. Reserving n-1 copies per endpoint bin yields a zero-sum-free sequence in Q=G/L: a nonempty zero-sum would allow changing cardinalities to interiors, giving full L, except one double alone, whose projection is nonzero. Its length is at least W-(1-a). Therefore W<=D(Q)-a.

Here D denotes the classical p-group Davenport constant, 1+sum_i(3^k_i-1). If the order-three line has height k-1 (lies in 3^(k-1)G but not 3^kG), quotienting replaces one C_(3^k) by C_(3^(k-1)). Indeed an automorphism first makes the nonzero component among the factors of exponent 3^k a coordinate generator of their order-three socle, then shears away higher-order components using homomorphisms from that coordinate to those higher factors. Lower factors are zero by height. The possible Davenport constants are:

    row                 height k-1 : D(Q)
    (5,1,0,30)          k=3:13, k=1:29
    (5,1,1,30)          k=3:17, k=2:29
    (6,1,0,53)          k=3:15, k=1:31
    (6,1,1,53)          k=3:19, k=2:31, k=1:35
    (6,2,0,53)          k=3:35

Extract a full L by one triple (loss 2, residual bin counts x=n1+1,y=n2,z=n3-1), one double if a=1 (loss 2, x=n1,y=n2-1,z=n3), or two doubles if a=0 (loss 4, x=n1,y=n2-2,z=n3). For P'=L use the transpose lower bound F(x+y+z)+F(y+z)+F(z)-2. For every larger lifted subgroup of order N', each coset consists of N'/3 affine L-bins, so the residual multiplicity is bounded by the sum of the largest N'/3 residual bin sizes, exactly

    C <= min(N'/3,x+y+z)+min(N'/3,y+z)+min(N'/3,z).

Test all a' from a to A(M,N',m) in the baseline-credit formula. This refinement, together with the actual Davenport constant, leaves exactly the following profiles (the program deliberately permits even infeasible numbers of bins; exclusion over a superset is sound).

Good profiles for either m:
(a,n1,n2,n3)=(0,m,0,0),(0,m-2,1,0),(1,m-1,0,0).
In particular a good line has at most one unordered collision pair, and none when its origin is occupied.

The three additional bad profiles for (243,30) occur only at D(Q)=29:

    (1,1,2,8), (1,2,0,9), (1,0,1,9).

The nine bad profiles for (729,53) occur only at D(Q)=35:

    (1,2,4,14), (1,0,5,14), (1,5,1,15),
    (1,3,2,15), (1,1,3,15), (1,4,0,16),
    (1,2,1,16), (1,0,2,16), (1,1,0,17).

Each bad line contains one origin element, and its union of full triple bins contains more than m/2 elements.

## 3. Two-bad-line obstruction and immediate exclusions

Suppose an elementary plane P of order 9 has all four origin lines represented. Its origin set has exactly four elements, one per line (a<=4). The subset-sum support of four such representatives has size 8: negating a summand translates the support, so directly check the four vectors (1,0),(0,1),(1,1),(1,-1) in F3^2. If two outside points lie in one P-coset, choose exactly one; their two distinct translates of the eight-point origin support cover P. The residual outside projected sequence loses just these two terms. For all larger or equal lifts N', bound C by N' itself. The exact inequalities

    Q(m-A(M,N',m)-2,N') >= M/N'

hold for every 9<=N'<M, N' a power of three: for M=243 the left sides at N'=9,27,81 are 31,20,13; for M=729 at 9,27,81,243 they are 88,43,36,22. Full lifted support contradicts aperiodicity. Thus an origin-complete plane has no outside collision pair.

If L,L' are distinct bad lines, their full-bin unions intersect because both exceed half of S. At an intersection point the two full affine lines give a five-point cross. Each of the two remaining directions in P=L+L' has two disjoint collision pairs (the diagonals of the cross), hence is also bad and represented at the origin. But many full L-bins exist, at least one outside P. This contradicts the preceding plane obstruction. Thus there is at most one bad line.

Put K=G[3]. If L is bad, no nonorigin multi-bin over L is contained in K. Indeed a double x,y in K with x-y equal to the unique origin element l in L (interchange x,y if necessary) gives collision pair x,l in direction <y>, whose origin is occupied by y. That different line must be bad. A triple includes a double. Nor can two different multi-bins occur in the same affine K-coset: choose two elements from each, so their four cross pairs have differences in the three non-L directions of the elementary plane spanned by L and the difference of the bins. Pigeonhole forces another bad line. Consequently all multi-bins over L are in distinct nonorigin K-cosets.

For (5,1,0,30), |K|=27 and |G/K|-1=8, but each bad profile has at least nine multi-bins. All lines must therefore be good. For (6,1,0,53), the height-specific table already forces all lines good. If all lines are good, the sum of unordered collisions across affine K-cosets is at most (|K|-1)/2. Convexity, distributing m elements over M/|K| cosets as evenly as possible, contradicts this in (5,1,0,30) (36>13), (6,1,0,53) (130>40), and (6,1,1,53) (26>13). Thus the first and third rows are eliminated, as is the all-good fourth row.

## 4. All-good Fourier closure in the remaining two rows

Let mu be the uniform random subset sum. Parseval and Cauchy-Schwarz force total nontrivial squared Fourier mass >=(M-d)/d with d=T-1. For a character of order r, squared Fourier coefficient is product_j cos(pi j/r)^(2n_j), where n_j are residue counts.

Use A4's arbitrary-subgroup interval lemma (§4 of its reduction). If all lines are good, every E_L<=1. For an order-nine subgroup P, at least g=max(9-F(a),3) total interior growth sum_i(n_i-1) suffices for full P at every chosen interior cardinality. This follows by Kneser if internal support is aperiodic and, if its period has order 3, by the distinct-restricted-sum lower bound after losing at most E_L=1 projected duplicates. Moreover the occupancy profile over P has total excess above 3 at most 1, including origin. Each P-coset is a union of three cosets of any line in P, and there is only one possible duplicate globally.

For (M,m)=(243,30), enumerate all decreasing partitions of m-a into nonorigin bin sizes <=4 with at most 26 bins and the stated total-excess constraint. Select the largest bins until g is reached, keeping n_i-2 virtual copies; apply transpose bound for P and the baseline-credit lift for larger N'. Each residual multiplicity is bounded by min(N'/3+1, sum of the largest N'/9 residual sizes). The 88 surviving profiles give the following exact Fourier bounds:
* r=27: ker chi has order 9, so assign decreasing nonorigin bin sizes to increasing nonzero residue costs.
* r=9: choose any P of order 9 in ker chi. Each residue contains three P-cosets. Pad the profile with zero bins; select all pairs of nonorigin bins for the zero residue, with their sum plus a <=A(243,27,30)=9. Assign remaining decreasing sizes to the cheapest nonzero costs, each repeated three times.

The same rearrangement works for joint cost of chi and chi^t, with t a unit not equal to +/-1, since both have the same kernel. The exact checker proves individual logarithmic costs >=9 and joint costs >=34. In any unit orbit of order r, at most one +/- pair can have logarithmic cost <17, so squared mass <=2 exp(-9)+(phi(r)-2) exp(-17). The counts for C27 x C9 are 8 order-three characters, 12 order-nine orbits, 9 order-27 orbits. Order-three squared coefficients <=4^(-14) from the origin cap. Summing yields strictly less than 3/240, contradiction.

For (729,53) all-good C27^2, the same arbitrary-subgroup lemma with loss <=2g and cap N'/3+1 for every lift proves E_P<=7 uniformly at order 9. The program checks all a=0..4 and all lift sizes, yielding E_P<=max_a((a-1)_++g-1)=7. For any character order r, choose P<=ker chi of order 9. Residue counts have total excess over C=M/(9r) at most 7. Maximize the free zero count n0=min(A(M,M/r,m),C+7,m), spend remaining excess at the cheapest paid residue, then fill ordinary capacities in increasing cost. This is the exact optimistic relaxation of the occupancy constraint (moving available capacity to zero cannot increase cost). Multiply the upper squared coefficients by counts 8,72,648 for orders 3,9,27. Their sum is strictly less than 1/728, contradiction.

All numerical comparisons use A4's rational cost scheme reproduced in the standalone script: Machin's identity with alternating rational arctangents bounds pi below, cosine's degree-12 even truncation bounds it above at that lower argument, the series -2log y=4 sum_{k>=0} ((1-y)/(1+y))^(2k+1)/(2k+1) is rounded down at scale 10^16. Costs at scale 10^8 are lower bounds. To bound exp(-cost) from above, floor the cost to increments 10^-4, cap it at 100, use 1-x+x^2/2 >= exp(-x) on the argument divided by 2^16, and square 16 times with upward rounding at scale 10^36. These are exact rational/integer inequalities, not floating approximations.

## 5. Weighted Davenport endpoint promotion for the two bad 729 rows

The only possible bad quotient in these rows is Q=C27 x C9; its Davenport constant is 35. Here a=1. In the missing-fiber representation choose signs q_i as in §2. More generally, **no** sum of allowed coefficients 0..n_i can be zero in Q if any chosen coefficient is interior in a multi-bin: changing that endpoint by the signed coefficient realizes the missing projection with full L. Singletons can be changed freely. In particular reserve n_i-1 copies for each multi-bin. Put W=sum(n_i-1), s=34-W; s is between 0 and 3. For any collection of triple bins whose endpoint values e_i=3q_i have zero-sum-free sequence, promote their reserve multiplicities from 2 to 3. The promoted reserve is still zero-sum-free: any zero-sum is either interior (impossible) or consists of full promoted triples (excluded by the endpoint condition). Consequently the endpoint sequence cannot have a zero-sum-free subsequence of length s+1.

A strengthened weight bound holds for every zero-sum-free sequence (x_i) in Q. If h_i=max{h:x_i in 3^h Q}, then sum_i 3^h_i <=34. In the group algebra over F3, identify the augmentation ideal with (X,Y) in F3[X,Y]/(X^27,Y^9). The product of (1-g^x_i) has coefficient 1 at the identity, since only the empty subsequence sums to zero, so it is nonzero. Each factor is in augmentation degree 3^h_i by Frobenius, and degree 35 is zero. This proves the bound, including repetitions.

Hence every triple q_i is primitive (outside 3Q): two copies of a nonprimitive q would spend four extra weight, greater than s. Thus it has order 9 or 27, and its endpoint is nonzero. At most eight triples have q_i of order 9 since their two-copy reserve lies in Q[9]=C9 x C9 and is zero-sum-free there. The others have endpoints of order 9 in 3Q=C9 x C3.

If e_i=-e_j for distinct triples, replace their four reserved copies q_i,q_i,q_j,q_j by two copies of q_i+q_j. The resulting sequence is still zero-sum-free (expand any selected new term into its two original terms). Their sum is a nonzero order-three element, in 3Q; the replacement gains at least two augmentation weight. Thus at most floor(s/2) disjoint antipodal endpoint pairs are possible. Also no order-nine endpoint has multiplicity >s, since s+1<=4 copies of it would be zero-sum-free and admit promotion.

If s=0 one nonzero endpoint already contradicts promotion. If s=1 there are at least three order-nine endpoints; if s=2 there are at least six; if s=3 the unique W=31 profile has 15 triples and hence at least seven. The exact small multiset check enumerates respectively 3,6,7 among the 18 order-nine elements of C9 x C3, with multiplicity <=s and disjoint opposite-pair count <=floor(s/2). Each eligible multiset contains a zero-sum-free subsequence of length s+1, tested by exact 27-point support updates. Eligible counts 672, 73584, 279072, zero exceptions. This contradicts endpoint promotion, excluding both bad 729 rows.

## 6. Bad C27 x C9 of order 243: exact signed-bin check

Here L has height one, Q=G/L=C27 x C3. The image of K=G[3] is exactly 9Q, because L is not the top line 9G, and K/L and 9Q both have order three. By §3, multi-bins occupy distinct nonzero cosets mod 9Q before signs. After orientation, any antipodal class of nonzero values mod 9Q contains at most two multi-bins; any antipodal class in Q contains at most two bins of any multiplicity. For every proper nonzero R<=Q, the sum of bin sizes whose signed q belongs to R is <=A(243,3|R|,30)-1, namely 3,8,15 for R orders 3,9,27. Signs preserve these conditions.

At least one triple q has order 27: otherwise all >=8 triples lie in the order-27 subgroup Q[9], exceeding its cap 15. An automorphism of Q sends such a signed q to (1,0), preserving characteristic subgroup 9Q and all subgroup cap conditions. Fix that anchor. Enumerate the three multiplicity profiles in §2 by adding remaining signed bins of sizes 3,2,1, nondecreasing index within each stage. The checker only enumerates 80 possible projected values, not actual subsets of G. It constructs all 12 proper nonzero subgroups of Q from pairs of generators (all subgroups have rank at most two). At every node maintain sets A of all attainable coefficient sums, and I of sums with at least one interior coefficient. Initially A={0}, I=empty; for bin (q,n) update

    A'= union_{j=0}^n (A+jq),
    I'= I union (I+nq) union union_{j=1}^{n-1}(A+jq).

Any 0 in I' is impossible by the missing-fiber argument. Thus reject if -jq belongs to A for 1<=j<n or -nq belongs to I. Both sets are monotone, so rejected choices remain rejected; subgroup/class counts also grow monotonically. Prune when the total residual class capacity is below the number of bins still required. This is a safe upper bound even if further restrictions reduce the capacity. All necessary conditions are invariant under the anchor normalization, and sorting within multiplicity stages loses no sequence. The exact bitset implementation visits 14110,16369,14110 nodes for (n1,n2,n3)=(0,1,9),(1,2,8),(2,0,9), respectively, zero surviving nodes. This excludes the last bad row.

## 7. Replay and scope

Run python3 sims/nearfull_exponent27_agent41.py with assertions enabled in the dossier. Standalone standard library; exact integer/Fraction computation. Local PASS: seven line Davenport types, all origin-complete-plane lift comparisons, 88 order-nine profiles, both all-good Parseval comparisons, 353328 endpoint multisets and 44589 signed-bin search nodes, zero residual cases. The group-theoretic bridges are textual, not end-to-end Lean-formalized. The result is a conditional exclusion of five minimum-counterexample rows, dependent on A4's framework and A11 saturation; it is not an independent proof of all the initial 82,810 rows or of unrestricted BGGH. A4's concurrent all-eleven completion is explicitly credited. The weighted endpoint argument and full-bin plane obstruction may be reusable for larger ternary-primary exponents or mixed groups with sufficiently rigid lines.
