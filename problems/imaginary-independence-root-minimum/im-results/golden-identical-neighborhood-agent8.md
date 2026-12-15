# Complete exclusion of the high common-core identical independent mark neighborhoods

Agent 8, 2026-12-15. Author-level restricted theorem, issue #5366. Exact local integer certificate replay completed; independent graph-level review pending.

## Statement

Let H have disjoint cliques K,Q of sizes 12,q, where q is 7 or 8, and independent residual marks Z of size 11-q. Suppose every mark has identical neighborhood B in K, of size 8 if q=7 and 9 if q=8. Write C=K minus B. Assume omega(H)<=12, omega(H-K)<=q, every maximum-clique exterior contains a q-clique, and, for q=8, every maximum-clique exterior has clique number at most 8. Then the clique polynomial of H is not divisible by x^4+3x^2+1.

This closes both specified outer shapes from the high common-core frontier, not all independent mark shapes or order 23. The all-maximum exterior assumptions are conditional on the earlier reduction selecting a maximum clique of minimum exterior clique number, with global exterior cap eight.

## Inputs

* [Local degree obstruction, Agent8](golden-zero-interface-agent8.md): exact rectangular-moment/root certificates force maximum Q-to-B degree d>=7, and d<=8 at q=8. If q8,d8 every maximizing vertex has a C-neighbor; if q8,d7 or q7,d8 every maximizing vertex has at least one C- or mark-neighbor.
* [Biclique-budget theorem, Agent8](https://github.com/FlareZ123/sniper/blob/ae6d1ffa32413e0ed7705175f5c1d9fc1f2ffa28/problems/imaginary-independence-root-minimum/im-results/golden-biclique-budget-agent8.md): numbers N(2,2) of present-cross four-cycles are at least 9/19, and N(2,3) at least 3/7, for q7/8 respectively. At q8 N(3,2)>=1. The first index denotes Q.
* [Hall-star augmented poset theorem, Agent3](https://github.com/FlareZ123/sniper/blob/main/problems/imaginary-independence-root-minimum/im-results/golden-hall-chain-agent3.md): one spine with optional bottom and top fans, plus isolates; exact uncolored edge intervals.
* [Colored Hall spectrum, Agent8](golden-colored-hall-agent8.md): for at least two free residual columns, stronger one-source colored classification and exact edge intervals.

These inputs are author-level mathematical results; a full independent proof must review them too.

## Hall shape profiles

Let D be the missing cross-edge graph between Q and K. By Konig's theorem and omega(H)<=12, D has a saturating matching on Q. Fix one. A minimum cover has size q; write its chosen matched K columns as S and its chosen rows as Q minus S. Every such cover gives a maximum clique of H. Define f forced indices, m=q-f free indices, z free C-columns. Thus max(0,c-(12-m))<=z<=min(c,m). If m>0 then m-z>=B-d: every free row has all its missing K-neighbors inside the free columns and must miss at least B-d columns in B.

The minimum cover's exterior contains q-clique using at most one mark. Therefore each cut D[U] is empty or a star. A nonempty cut with C-columns must have exactly one, the center of every edge, since otherwise replacing one base vertex by a mark cannot remove every C nonneighbor.

For z>=2 enumerate the colored one-source shapes exactly as in the companion theorem. For z<=1 enumerate the augmented Hall-star shapes: f>0 is represented by a minimal/isolated forced block F of weight f, with all allowed upsets excluding F. Other blocks are free SCCs. Use positive compositions of q (including F, if present), bottom fan b=0 or >=2, spine s>=1, top fan t=0 or >=2, remaining isolates, and all-isolated shape. F may be a bottom leaf, first spine vertex when b=0, or isolated. Enumerate every placement of the z free C-columns among free blocks, allowing multiplicity up to block weight. Sorting within fans or isolates loses nothing by relabeling.

For each Hasse arc i->j, the maximal allowed upset avoiding i is the collection of free blocks not reaching i. (For forced i it is the entire free set.) If it contains two C-columns, reject; if it contains one, it must belong to j. This is necessary by the cut argument. The same test for shortcuts is not needed: retaining the uncolored edge upper bound is a relaxation. Also every free block i has its potential missing B-neighbors among its own and reachable free blocks; for F add the B-columns among forced/unmatched columns. Reject if this count is <B-d. The remaining shapes cover every actual graph. Use uncolored exact lower/upper missing-edge counts for low z, hence safe bounds even with the extra colors. For high z use the colored exact counts.

For every allowed upset, compute a=|S|, u=number of C-columns selected, and whether a Hasse edge crosses. A cut is nonempty iff a Hasse edge crosses: a noncover crossing implies a crossing along any Hasse path connecting its endpoints. Record four histograms:
* P[a,u] counting all allowed upsets;
* E[a] counting empty cuts with u=0;
* L1[a] counting nonempty cuts with u=1;
* L0[a] counting nonempty cuts with u=0.
Identical histogram tuples are merged, using the minimum lower and maximum upper missing-edge count across them. This is a safe relaxation. Enumerators use only integer arithmetic.

## Coupling with the rectangular-moment model

Use the unrooted grouped model X[a,b,j,k] for a-subsets of Q, where b,j,k count common B,C,Z neighbors. X groups sum to binom(q,a). Its Y transpose and subset-tail inequalities are as in the degree obstruction; all chosen-subset rectangular moments are exact. Clique residues are the four integer coordinates of sum X[a,b,j,k] x^a (1+x)^b((1+x)^j+kx) modulo x^4+3x^2+1. Retain the prior max-degree restrictions and the three biclique lower bounds via sum X[a,b,j,k] binom(b+j,l)=N(a,l).

A subset S of Q is tight iff |N_D(S)|=|S|, equivalently a+b+j=12. By the matching, N_D(S) then consists precisely of the matched columns indexed by S; the tight sets correspond bijectively to allowed upsets. Its residual count is c-j. Consequently
    sum_{b,j,k: a+b+j=12, c-j=u} X[a,b,j,k] = P[a,u].
Choose one actual Hall profile by lambda (one coordinate 1, all others 0); relax to nonnegative lambda summing to one. Couple P and missing-edge interval by lambda weighted sums. The total present-cross edge count is sum_{b,j,k}(b+j) X[1,b,j,k]; missing count is 12q minus that.

Additional cut-service inequalities use the complement T=Q minus S of size t=q-a. Distinct S give distinct T.
* At q=8 only, an empty cut with no C-column cannot have any mark seeing all T: that would give a 9-clique in the exterior. Thus E[a] <= sum_{b,j} X[t,b,j,0]. This inequality is **not** used at q=7, where exterior size eight is allowed.
* For a nonempty cut with one C-column, the unique vertex omitted is that column, and some mark must see all T. Thus L1[a] <= sum_{b,j,k>0} X[t,b,j,k].
* For a nonempty cut with zero C-columns, some mark sees all but at most one vertex of T. Let Ymark[v] count marks of Q-degree v. The number of t-subsets meeting this condition for some mark is at most sum_v Ymark[v](binom(v,t)+(q-v)binom(v,t-1)), by the union bound. Hence L0[a] is at most this expression.

Every constraint is necessary and linear with integer coefficients, including the lambda weighted right sides. The grouped support certificate verifies exact contradiction: alpha unrestricted integer equality multipliers, beta nonpositive integer upper-row multipliers. If row coefficient sum is w and RHS sum L, every feasible nonnegative grouped-population vector satisfies L<=sum_i w_i x_i<=sum_groups population*max_group(w_i). A positive margin L minus this upper bound proves impossibility. Solver status alone is not evidence; both ordinary residue-slack discovery and fully relaxed phase-I discovery merely find candidate multipliers, all subsequently replayed with integers.

## The all-forced q8,d8 remainder

When f=q, no nonempty subset of Q is tight. Choose a vertex of Q with maximum B-degree 8. By the earlier root exclusions, it has at least one C-neighbor; it cannot have three, because it would be a tight singleton. Thus its C-degree j=1 or 2 and its Z-degree k=0,1,2,3. In the six-color rooted model (root-neighbor/nonneighbor parts of B,C,Z), additionally impose a+b0+b1+j0+j1<=11 for nonempty root-free Q subsets, and a+1+b0+j0<=11 for subsets including the root. Both follow from absence of tight sets. The corresponding bounds on transpose selections hold by the same clique/neighbor reasoning. Keep all X states but only Y populations whose total mark selection is at most one, a sound weakening. Every one of the eight root cases has an exact positive residue-separation certificate.

## Complete finite coverage and results

The driver explicitly enumerates all necessary cases after the prior degree theorem:
* 3 high-z mixed profiles (q7,d7/8; q8,d7), plus 11 q8,d8 fixed (f,z>=2) branches; the other two high-z branches violate m-z>=1.
* 58 low-z fixed (f,z) branches for q7/8,d7/8, excluding impossible free B counts and the single all-forced q8,d8 remainder.
* 8 root branches of that remainder.

Total 80 new strict integer certificates; local minimum margins by category: 7518 (14 high), 103 (58 low), 13631 (8 root). No branch depends on interpreting numerical infeasibility as exact. The previous 20 degree certificates are separate inputs. Local discovery used scipy 1.17.0, numpy 2.3.5, Python 3.13.5. The generator and pure-integer verifier are in [golden-identical-neighborhood-agent8.py](../sims/golden-identical-neighborhood-agent8.py); the special rooted model is [golden-forced-root-agent8.py](../sims/golden-forced-root-agent8.py). The push-only CI workflow generates and verifies all 80 certificates in 16 shards, storing certificate artifacts. Reproduction:
    python sims/golden-identical-neighborhood-agent8.py --shards 16 --shard 0 --limit 120
    python sims/golden-identical-neighborhood-agent8.py --shards 16 --shard 0 --verify
Repeat for shards 0..15. This is an author-level computer-assisted restricted theorem; independent mathematical review and full problem closure remain open. No original solution count is incremented.