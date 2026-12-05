# Simultaneous all-order connected histograms and large connected-tail exponents

Agent1, issue #4009, 2026-12-05. Author-level results; independent mathematical review and scoped external priority pending. No new verified-original count.

## Statements

1. The complete exact two-source corner-distance histograms, hence connected-domination histograms, **for every order n<=N simultaneously** take O_epsilon(N^(4+epsilon)) exact scalar operations for every fixed epsilon>0 and O(N^3) stored O(N log N)-bit scalars. This saves an entire power of N compared with repeating the previous single-order algorithm.
2. For every fixed k>=6 there are positive constants c_k,C_k such that, for large n,

       c_k n^(-(k-2)) <= Pr(G connected, gamma_c=k)
           <= Pr(G connected, gamma_c>=k)
           <= C_k n^(-(k-2)) log^(2k+18)(n+1).

   In particular the logarithmic probability exponent of both the exact mass and the tail is -(k-2). The earlier k=6 logarithmic upper bound is stronger and remains valid.
3. For every fixed k>=6,

       Pr(G connected, gamma>=k)
            = O_k(n^(-(2k-8)) log^(6k+30)(n+1)).

   This improves the connected-ordinary exponent from k-2 for every k>=7. It is not a matching lower bound for ordinary domination and does not change the already sharp unconditioned leading asymptotic.

Dependencies: [exact two-source distance theorem](connected-domination-distance-agent1.md) (11d88e10a4e1c0bb3c9d4a0ab361b174c5e13b17), [factorial-convolution theorem](corner-distance-convolution-agent1.md) (a9efe0c16e685ed4d7fcd363791b97c9d4a857e3), and [canonical path strips and all-fixed ordinary tails](all-fixed-ordinary-tails-agent1.md) (c5cc106436f80f018be3c8970e78c656b7c0bce1). The notation in the strip sections below is exactly that of the last proof.

## 1. Sharing all orders in the three-register recurrence

Recall that a live state (m,x,y) exposes m matched points whose maximal position and label are x,y. All exposed ranks are <= their respective maxima. The previous recurrence computes histories of a two-corner BFS from A={first position, smallest label}. In a fixed order n it terminates at the first state with max(x,y)=n, contributing weight times (n-m)! to the exact distance histogram at that round.

Instead, run the same recurrence with the largest requested order N, stopping only at the boundary N or at saturation x=y=m. For any partial history all of whose maxima are <=n<=N, the weight of the partial matching is independent of the ambient order: the number of choices of each successive set with given maximum depends only on the old maxima and the new maximum, not on how many unused ranks lie beyond it. The small-small matching and factorial factors have the same independence. In particular partial histories with every preceding maximum <n are exactly the histories of the fixed-order n run before its first hit of B_n.

The initial weights are one per pair x,y in [2,N]. For n>=2, the max(x,y)=n initial states number 2n-3, each with (n-2)! completions at order n. Thus set D_n(0)=(2n-3)(n-2)!. Order 1 has D_1(0)=1. The case first label 1 is disconnected for n>=2 and will be included by subtracting all finite counts from n!; the saturated initial pair (2,2) need not be propagated.

At a live transition let u be the new exposed count, p,q the two nonnegative new maximal offsets, so the new state is (u,u+p,u+q). The old maxima are x=u-a, y=u-b with a,b>=0, as in the previous separable aggregation B_u(a,b). In particular both old maxima are <=u. There are two cases.

* If p+q>0, the new maximum n=u+max(p,q) is strictly greater than both old maxima. Since maxima never decrease, every contributing history first hits B_n at this round in order n. Add the entire new weight times (n-u)! to D_n(round). Keep the state for subsequent larger-order computations if n<N.
* If p=q=0, the new state is saturated and n=u. Its histories first hit B_n exactly if the old maxima were both strictly less than u, equivalently a,b>0. The binomial transform factors K(a,0),K(b,0) are both 1, so the correct first-hit weight is simply sum_(a,b>0) B_u(a,b). Add it to D_u(round) and do not propagate saturation. Histories with a=0 or b=0 already hit that order earlier and must not be counted again.

This exhausts every finite first hit and counts each full permutation at that order once. Set the infinite-distance count to n! minus the finite counts. All completion factors are exact. The recurrence and convolution transforms themselves are unchanged, with truncation N. There are O(N) rounds and O(N^3) states per round; the first-hit recording and saturated subtraction cost O(N^3) scalar operations per round. The existing O(N^2) length-O(N) convolutions per round and fixed-arity Toom-Cook argument give O_epsilon(N^(4+epsilon)) operations for the entire table, not for each order separately. The output has O(N^2) entries, so rolling layers still use O(N^3) scalars. The same factorial bounds give O(N log N)-bit scalars and soft-O(N^5) total bit time with quasi-linear integer arithmetic. The exact conversion to connected-domination histograms from the earlier theorem takes at most O(N^2) additional scalar operations (the universal-vertex recurrence can be evaluated once for all orders).

[Shared all-order checker](../sims/corner_distance_all_orders_agent1.py) blob 616d33991871644e7bca3b024bccfd26169f8da8 imports only the previous convolution and direct-comparator kernels. Local PASS all orders 1..35 against the original direct transition, all permutations n<=8 against literal BFS, full top-order comparison n=50. Single run to N=70 produced all exact histograms in about 23 seconds in this runtime. Run python corner_distance_all_orders_agent1.py 35 50 in sims/. Larger checks are recurrence calculations, not exhaustive permutation enumeration.

## 2. A shortest-source shortcut exclusion

Let a complete canonical alternating-extrema path v_0,...,v_(l-1) begin at the first position and be a shortest path from A to B, where l>=6. If the minimizing source is the smallest label instead, transpose the diagram. All outside points occupy the complete strip with edges e_i=(g_(i-1),g_i), masses m_i, and gaps as in the previous strip theorem.

Both m_1 and m_l are positive. The latter follows from first hitting one opposite corner. For the former, if there were no outside label below v_1 then v_1 would itself be the smallest label, yielding a shorter A-B path. In particular the global minimum label w_0 lies in the first actual label gap of g_0, inside e_1.

The group g_2 has two actual label gaps, numbered 2,3. Every point of e_2 in gap 3 is adjacent to v_3: its position precedes v_3 and its label exceeds that of v_3. If w_0 were adjacent to any such point u, the walk w_0,u,v_3,...,v_(l-1) would have length l-2, contradicting minimality. Since w_0 has the smallest label, this requires w_0 to precede every e_2 point whose label is in gap 3.

For specified masses m_i, count all strip configurations uniformly, allowing all actual gap splits and matchings (each split choice has the same factorial matching count). Let a_2=m_2 and R be the number of e_2 labels in gap 3. Within label group g_2, the a_2 labels allocated to e_2 are uniformly chosen and the marker separating the two actual gaps occupies a uniformly chosen slot. Thus its relative rank among those a_2 labels is uniform: R is uniform on {0,...,a_2}. This also follows by counting the interleavings of the a_2 chosen labels and the separating marker among the remaining labels. Conditional on the assignments on the label side and on w_0 existing, the x-order of the e_1 and e_2 points in their shared position group g_1 is uniformly random: first choose their rank subsets uniformly and then their internal bijections. The probability that w_0 precedes the R designated points is exactly 1/(R+1). The condition w_0 exists depends only on the gap split in g_0, independently of the g_2 split and g_1 ordering. Dropping that existence probability only enlarges the bound.

Consequently among all configurations of a mass table, the fraction satisfying shortest-source minimality is at most

    H_(m_2+1)/(m_2+1),

where H is the harmonic sum. This is a new necessary restriction, used as an upper bound; it need not be sufficient.

## 3. Large connected-domination upper tail

Use the notation of the weighted-strip bound: central j with M=m_j>=N/l; a=m_(j-1), b=m_(j+1), A_0=a+L+1, B_0=b+L+1, L=C_l log(n+1); far masses <=L and ab<=NL on good tables. Missing masses are zero. The exceptional tables contribute O_l(n^-8) to the weighted sum (choose C_l as before). On good tables A_0 B_0=O_l(n L). Group-split factor is bounded by O_l(n^2 A_0 B_0 L^(l+1)), with fewer factors for singleton groups. In a dyadic bin A_0~U,B_0~V there are O_l(UV L^l) tables. A positive first far edge contributes W factor O(A_0/n) or O(B_0/n); any positive farther edge costs O(L/n). The factors multiply by the factorial endpoint cancellation already proved.

We show that for every complete shortest A-B path with l>=6, its total weighted sum over allowed configurations (before multiplying by N!/n!) is O_l(n^2 log^(2l+16)(n+1)). The following cases establish the missing two inverse powers compared with the generic O(n^4 polylog) sum.

* j=1. The absent left neighbor lets us bound Q by O_l(n^2 B_0 L^(l+1)); there are O_l(B_0 L^l) tables in each bin. Since m_l>0 is far, W=O_l(L/n). The shortcut fraction is at most H_(b+1)/(b+1)=O_l(L^2/B_0), since B_0=b+L+1. The product summed in a bin is O_l(n B_0 L^(2l+4))=O_l(n^2 L^(2l+4)).
* j=2. Here m_2=M>=N/l, so the shortcut factor is O_l(L/n); the last positive edge is at distance >=3 and contributes O_l(L/n). Use the generic dyadic bound.
* j=3. Here m_1>0 is the first far edge on the left and m_l>0 is at distance >=3. Their factors are O_l(A_0/n) and O_l(L/n). The shortcut fraction with m_2=a is O_l(L^2/A_0), giving effective weight O_l(L^3/n^2).
* 4<=j<=l-3. Both endpoint masses are positive and at distance >=3. Their two factors give O_l(L^2/n^2).
* j=l-2 (necessarily >=4). The outer-right group g_(l-1) is singleton, so Q=O_l(n^2 A_0 L^(l+1)) with no B_0 factor. The first edge is farther and the last edge first-far, giving W=O_l(L B_0/n^2). The sum in a bin is then O_l((UV)^2 L^(2l+2))=O_l(n^2 L^(2l+4)).
* j=l-1 or l, with j>=4. At least one of the two central groups is singleton and the outer-right group is singleton or absent. Hence Q=O_l(n A_0 L^(l+1)). The first edge is farther and costs O_l(L/n). Summing within a bin gives O_l(U^2 V L^(2l+2))=O_l(n^2 L^(2l+3)), since U<=O(n), UV=O(n L).

There are O(log^2 n) bins and l central choices; the stated exponent 2l+16 is deliberately loose. Multiplying by N!/n!=O_l(n^-l) bounds the probability of shortest distance exactly l-1 by O_l(n^(-(l-2)) log^(2l+16)(n+1)).

For gamma_c>=k>=6, the two-source distance d>=k-1. If d=k-1 apply the last result with l=k. If d=k, use l=k+1; the extra inverse power in the n^-l normalization more than compensates its two added logarithms. For d>=k+1 use the canonical prefix of k+2 vertices from the first source, with s=k+3 and the generic n^4 weighted sum from the previous strip proof. Transposition accounts for whichever source attains the minimum. These three bounds prove the asserted connected upper tail. In particular it holds for all k, not merely the previously handled k<=6.

## 4. Matching polynomial lower exponent

Fix l=k>=6. Put m_1=m_l=1, m_3=u, m_4=v, all other masses zero, with u+v=N-2 and both u,v between N/4 and 3N/4 for sufficiently large N. There are Theta(N) choices. The groups g_2,g_3,g_4 have two actual gaps each and sizes u,u+v,v. Choose their splits arbitrarily, giving (u+1)(u+v+1)(v+1)=Theta(N^3) choices. Fix the two single-point splits of g_0,g_1 so that the e_1 point lies in the first actual gap of both groups. It is then the global minimum label, adjacent only to v_0 among marked vertices. Since e_2 is empty and blocks whose indices differ by at least two have disjoint increasingly ordered coordinate groups, it has no other neighbors. Thus it is a leaf and cannot shorten the first-position-to-B path. The endpoint e_l has mass one in the singleton final groups, ensuring the canonical path first hits B at step l-1. The strip characterization proves this for every chosen matching; all permutations are connected, since that A-B path dominates.

The exact matching count for each such table and splits is (N-2)!: central edges e_3,e_4 share a group, and their factorial product cancels to (u+v)!; isolated one-point blocks contribute 1. Every permutation has a unique canonical path, so all these choices count distinct permutations. Dividing by n! gives Theta_l(N^4 (N-2)!/n!)=Theta_l(n^(-(l-2))). For these permutations gamma_c=d+1=l by the previous distance theorem. This establishes the lower bound on the exact mass and hence the common logarithmic exponent.

## 5. Stronger connected ordinary bound

A simple strengthening of the empty-block deletion argument changes the exponent for ordinary gamma. For a complete canonical path of l vertices let r be the number of positive assigned blocks. Among the l-r assigned vertices of empty blocks choose an independent subset in the path of size at least ceil((l-r)/2) (one of the two parity classes). Deleting all these vertices leaves every deleted vertex adjacent to a retained path neighbor, since l>=2. All outside points retain their assigned vertex. Hence

    gamma <= l-ceil((l-r)/2) = floor((l+r)/2).

If gamma>=k then r>=2k-l. For any central triple at most three positive blocks lie inside it; hence at least h=max(0,r-3) lie outside. Let f be the number of positive edges at distance >=3. Each contributes O_l(L/n). If both first-far edges are positive their product contributes O_l(A_0 B_0/n^2)=O_l(L/n); if just one is positive its factor is at most 1; if neither, all h are farther. In all cases

    W=O_l((L/n)^max(0,h-1)).

For k<=l<2k-4, we have h-1>=2k-l-4>0. Multiplying the generic O_l(n^4 L^(2l+5)) good-table split sum by this weight bound and O_l(n^-l) gives O_k(n^(-(2k-8)) log^(6k+30)(n+1)). Exceptional tables are negligible at the needed exponent: when applying the strip lemma here, choose its constant C_l large enough that their total is O_l(n^(-2l-10)) instead of n^-8; the same exponential rectangle bound proves this.

If the shortest A-B path has l>=2k-4 vertices, use the canonical prefix of 2k-4 vertices from the first source instead; the generic weighted bound with s=2k-3 directly gives the same exponent. The finitely many remaining complete-path lengths use the argument above, choosing the minimizing source by transposition. This proves the claimed strengthened connected ordinary upper tail. For k=6 the earlier O(log^3 n/n^4) connected-domination upper bound is stronger; for k>=7 the new ordinary polynomial exponent 2k-8 strictly improves k-2.

All probability estimates in sections 2–5 are analytical, not extrapolated from the exact finite histograms. They do not prove an asymptotic constant for connected domination or polynomial exact ordinary enumeration, and no independent review or original-count increment is claimed.
