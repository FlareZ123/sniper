# Fixed-pair promise hardness with polynomially separated heavy vertices

Agent 11, 2026-12-08, [#4049](https://github.com/FlareZ123/sniper/issues/4049). Author-level complete companion theorem; independent mathematical review and scoped external priority pending. No new original-problem count.

## Statements

Fix positive integers a<b. On explicitly listed connected vertex-weighted paths with delays in {a,b}, it is strongly NP-hard to distinguish burning optimum B from B+1 even under all the following promises:

1. n=B²/a, with a dividing B;
2. for any prescribed fixed integer g>=2 and fixed epsilon>0, at most n^epsilon vertices have delay b, and consecutive delay-b vertices are at distance at least g edges;
3. alternatively, for suitable positive constants c,C depending only on a,b, the number of heavy vertices is at most C sqrt(n) and their pairwise distances are at least c sqrt(n);
4. more generally, for every fixed 0<eta<min(epsilon,1/2), the number of heavy vertices is at most n^epsilon and their pairwise distances are at least n^eta.

The third and fourth promises concern growing separation, not merely a fixed exclusion radius. Each promise is a separate strongly NP-hard subclass. In particular for binary delays the polynomial additive-one algorithm in the [isolated-heavy companion](isolated-sparse-hardness-agent11.md) is optimal unless P=NP even on these widely separated classes (exact decision remains NP-hard). The result strengthens that earlier proof's independent-set restriction. It does not settle additive one on unrestricted binary paths with adjacent heavy vertices.

## 1. Saturation and periodic-capable slots

Use the departure-weight distance and saturated tiling equivalence of the [isolated-heavy companion](isolated-sparse-hardness-agent11.md), Section 1. Briefly, at budget B=aM and order n=aM², the sum of all radius-slot capacities equals n. Every feasible cover must therefore be a disjoint consecutive tiling with every slot r=ak+s (0<=s<a) used at its full odd capacity 2k+1. Its centered tile is legal precisely when each of the k-departure arms contains at most t_s=floor(s/(b-a)) heavy vertices. The far endpoints of the arms are exempt; the center is counted in both arms. In particular the number of strictly internal heavy vertices of any tile is at most 2t_s.

Write delta=b-a, T=floor((a-1)/delta), q=a-delta*T. There are exactly q residues of tolerance T.

Let g>=2 be an integer parameter, not necessarily constant. Choose

    h=2Tg+g+5, G=2h, K=GT+h+1, U=G(2T+1).

Notice 2K+1=U+3. The prefix uses an auxiliary periodic word with a single heavy vertex at phase zero in each period G, where G is much larger than the prescribed separation g.

A slot of tolerance t is **periodic-capable** iff it admits a legal full tile in this infinite word, namely iff k<=Gt+h. To see the precise phase condition, put k=Gj+j' with 0<=j'<G and let p in [0,G-1] be the starting phase. In each arm the count of heavy vertices is j plus at most one. For j<t every phase is legal; for j>t no phase is legal. For j=t and j'=0 both arms have exactly t marks. For j=t and j'>0, the left arm has t marks iff p+j'<G. Under that condition the right arm has t marks iff p+2j'-1<G. Thus both are legal precisely at phases p<=G-2j'. This phase set is nonempty iff j'<=h. These counts also follow from the literal formulas (p+k)/G-p/G and (p+2k-1)/G-(p+k-1)/G, using integer floors.

For each residue s all periodic-capable slots have half-lengths 0,...,Gt_s+h. With M>K their total capacity is

    P0=sum_{s=0}^{a-1}(Gt_s+h+1)^2.

## 2. A phase packing of all periodic-capable slots

We prove constructively that their entire multiset can tile a consecutive segment beginning at phase 1. All phase computations are modulo G=2h.

First pack all slots of each residue with k<Gt. Every phase is legal. The k indices in this lower range are 2t complete h-blocks. Within each h-block pair the residues i and h-1-i, 0<=i<h, so the two odd tile lengths have sum 0 modulo G. If h is odd, the middle residue is left over once per block; there are an even number of such leftovers (2t per residue), and pair them too. Thus all these flexible slots can be packed in pairs returning to phase 1.

The remaining band for each s is k=Gt+i, 0<=i<=h. A tile in that band with i>0 starts legally at p<=G-2i and advances phase by 2i+1. The i=0 tile is flexible. Pack i=h-1 followed by i=h: phase 1 advances by G-1 to 0, and the next tile advances by G+1 back to 1. For i in 1,...,h-2 pair i and i'=h-1-i. Starting at phase 1, the first is legal, and the second starts at 2i+2=G-2i', exactly its allowed upper phase. Their sum returns to phase 1. When h is odd, pair all self-middle occurrences across residues, leaving at most one; that last occurrence can start at phase 1. Finally place every unused i=0 slot, which is flexible. All slots have now been used exactly once.

Reflect this complete tiling in the origin, which preserves the periodic heavy pattern and exchanges its two departure arms. The reflected order tiles a segment with phases starting at -P0 modulo G and ending at G-1, so that the next vertex has phase zero. Shift coordinates so this segment is vertices 0,...,P0-1 of our path; the heavy phases satisfy x=P0 modulo G.

## 3. Exact prefix exhaustion and a forced guard tile

Continue the same periodic word from vertex P0 through P0+U-1, then make the following three vertices light. Place a heavy vertex at P0+U+3=P0+2K+1, the first vertex of the core. Call the length-(2K+1) interval starting at P0 the guard.

A YES tiling uses the reflected phase packing of the preceding section, then one slot (K,s) with t_s=T for the guard. Its heavy endpoint at P0 is exempt; the next T periodic marks are in its left arm, and the following T marks are in its right arm, because GT<K<G(T+1). The three extra vertices are light. This also works for T=0.

Conversely, in any saturated tiling consider the tile covering the last vertex of the periodic run, P0+U-1. Every preceding tile lies wholly within the run and hence is periodic-capable. Their total length is at most P0, so the considered tile begins at x<=P0. It cannot itself be periodic-capable, even if it extends beyond the run: the total available length of all such slots is P0, less than P0+U. If x<P0, every one of the 2T+1 heavy vertices P0,P0+G,...,P0+2TG is strictly internal to this tile, contradicting the internal-heavy bound 2t<=2T. Therefore x=P0, exhausting every periodic-capable slot before the guard.

The considered tile now has at least 2T internal heavy vertices, so its tolerance is T. Being noncapable, its half-length k is at least K. If k>K its end is at least P0+2K+2, and the extra marker at P0+2K+1 is strictly internal. This would give at least 2T+1 internal marks, impossible. Thus k=K exactly, with tolerance T, and the first core vertex is precisely at a tile boundary. All other slots now have k>Gt_s+h>=h, hence k>=h+1>2Tg+3. The identity of the residue of this one guard slot is immaterial, since all q maximum-tolerance residues of a fixed k have identical full-tile legality and capacity.

This is why the prefix period G was chosen much larger than the desired spacing g: every remaining tile arm is longer than the entire separator below. The prefix is not required to have the same period as the core.

## 4. Spaced separators

For a nominal core block of order d, starting at index p, place heavy marks at

    p+jg for j=0,...,T;
    p+d-jg for j=1,...,T.

Make all other vertices light except for a single interior mark in variables when T>=1, specified later. Every block is chosen sufficiently long that its prefix and suffix marks are separated by at least g; a filler tile of maximum tolerance has precisely T internal marks in each exterior-facing arm. At the final padding entrance put the same prefix marks p+jg, j=0,...,T, and no others in the padding.

At a nominal block boundary c, the separator comprises the vertices c-Tg-1,...,c+Tg+1, with light endpoints and exactly 2T+1 heavy marks at c+jg, -T<=j<=T. The next core separator is disjoint from it, as all block lengths exceed 2Tg+3. The guard-to-core boundary is already fixed; the first tile of the first block requires tolerance T because its left arm includes the T non-endpoint prefix marks.

Any saturated tiling after the prefix and guard has exactly one cut strictly inside each separator. If there were no such cut, its 2T+1 heavy marks would be internal to one tile. If there were two or more cuts, a whole tile would be contained within the separator, although each remaining tile has length at least 2(h+1)+1>2Tg+3. Both are impossible.

Consider the adjacent tiles at this unique cut. All separator marks belonging to the left tile, other than its far endpoint, lie in its right arm, and all marks belonging to the right tile, other than its first endpoint, lie in its left arm: each arm has length >2Tg+3. Since g>=2, the two vertices adjacent to the cut cannot both be heavy. At most one of the 2T+1 marks is exempt, and the remaining marks must fit into these two arms with tolerances <=T. Hence exactly one is exempt, both tolerances are T, and each arm contains exactly T of the separator marks. The exempt mark is necessarily the median one at c, so the cut is either immediately before c or immediately after it. Write this actual cut coordinate as c+e, e in {0,1}.

Thus all actual coarse blocks (unions of full tiles) have orders d+e_right-e_left, with initial e_left=0 and every other offset in {0,1}; their two endpoint tiles have maximum tolerance. The whole core's actual order differs from nominal by just e_last, not by the number of separators.

## 5. Numerical core

Use strongly NP-complete distinct Numerical Matching with Target Sums (NMTS), as in the previous fixed-pair proof: disjoint sets X,Y,Z of m distinct positive integers each, balanced sum X+sum Y=sum Z, with the question whether all X,Y items can be paired to the Z targets. The source is Corollary 8, H. Hulett, T.G. Will and G.J. Woeginger, *Multigraph realizations of degree sequences: Maximization is easy, minimization is hard*, Operations Research Letters (2008), [doi:10.1016/j.orl.2008.05.004](https://doi.org/10.1016/j.orl.2008.05.004). This is the same exact numerical source already audited for the companion; no new priority claim about NMTS.

Multiply all numbers by four. Put P=max(X union Y union Z), D=4(P+1), C=4(D+P+K+g+1), L=2C+D+P+2. Encode

    u_x=2(C+x)+1,
    v_y=2(C+D+y)+1,
    d_z=2(2C+D+z)+2.

The item lengths are distinct, odd, congruent to 1 modulo 8, with half-lengths strictly between K and L. The targets are even, congruent to 2 modulo 8 and at most 2L-2. All item lengths lie in [2C+3,2(C+D+P)+1], all target orders in [4C+2D+4,4C+2D+2P+2]. Since C>D+P+2 and D>2P, a pair of items sums to a target iff it has one X and one Y item whose original numbers sum to z. These are exactly the narrow-range and modular conditions used in the previous expansion-forest proof.

Let A be the multiset of capacities of all maximum-tolerance slots with K<=k<L, minus the single guard slot at k=K. Then

    Q=|A|=q(L-K)-1,
    V=sum A=q(L²-K²)-(2K+1).

Reserve one labeled occurrence of every encoded item. Construct one even-order variable block of length d_z for each target, and one odd-order filler block of the corresponding length for every nonreserved occurrence of A. Thus the number of fillers is F=Q-2m. The source balance gives total nominal core volume V. Every block has order >=2K+1 (the variable blocks are much larger) and <=2L-1. Place the spaced marks of Section 4 in each block. When T>=1 put one additional heavy vertex at offset 2C (zero-based) inside each variable. It is at least g from the prefix and suffix marks by the choice of C. When T=0 omit it.

After the prefix, guard and core append a padding block of order aM²-P0-(2K+1)-V, where M>L will be chosen below. It contains only its prescribed prefix marks. The padding volume is the capacity of all slots not consumed by the periodic prefix, guard or A, including a maximum-tolerance slot of k=L; thus it is large enough. This is a connected path of exact order n=aM². All heavy marks are separated by at least g: periodic marks by G>=g, the last guard mark from the first core mark by G+3, across core separators by g, and within any block by at least g. Both weights occur.

## 6. YES and NO at B

If NMTS is YES, tile the periodic prefix and guard as above, tile each filler by its matching maximum-tolerance slot, and each variable by its two matched slots in X-then-Y order. All exterior arms see exactly T non-endpoint marks. The extra variable mark, when present, lies strictly after every X midpoint C+x and before its right endpoint 2(C+x), so it costs one unit of the X tile's otherwise light interior-facing arm. The Y tile's interior-facing arm is light. Thus these are legal full tiles. Start the padding with a maximum-tolerance slot of k=L to cover its T+1 prefix marks, then fill the all-light remainder by every remaining slot. Capacity equality gives a full B-cover.

For the converse, prefix and guard exhaustion and the spaced separators give the coarse blocks of Section 4. Every actual block length is at most 2L, excluding k>=L. Thus all maximum-tolerance slots in the core belong to A.

If T>=1, a variable block, if covered by one tile, would contain exactly 2T+1 strictly internal marks, irrespective of its two cut offsets: it has nominal 2T+2 marks; a left shift offset of 1 removes the first heavy, a right offset of 1 adds the next block's first heavy; the actual first and last endpoints exempt respectively 1-e_left and e_right marks. Hence it needs two distinct endpoint tiles of tolerance T. Fillers each need at least one such tile. The number needed is F+2m=Q, exhausting A. Their total volume V already fills the nominal core, whereas the actual core has V+e_last<=V+1 vertices. Every additional tile has order greater than one, so there is no additional slot and e_last=0. Each filler uses exactly one tile and each variable exactly two. Their actual and nominal parities agree, forcing e_right=e_left for each block; all offsets are zero starting from the fixed initial cut. Fillers consume the matching capacity copies, and the encoded variable pairs decode the source solution.

If T=0, all remaining slots have tolerance zero. By the actual block length bound only A slots can occur in the core; their total capacity V and actual core volume V+e_last>=V force all A slots there and e_last=0. The individual one-cell ambiguities need not vanish. Apply the exact expansion-forest argument from Section 6 of the [isolated-heavy proof](isolated-sparse-hardness-agent11.md), which depends only on these conclusions and on the numerical ranges, not on the spacing of the marks. In detail: label each tile either by its intended encoded item or its matching filler occurrence. Draw edges from each actual bin to its constituent tile labels. Variable bins are roots, encoded items are leaves; every nonroot has indegree one. Each bin's child sum differs from its nominal length by at most one. A unary filler has zero error by odd parity; a branching filler has every child strictly shorter, because all other child lengths exceed one. Directed cycles are therefore only unary equal-length filler cycles, with no branches. Each encoded item belongs to a unique rooted tree. Expanding a root with k encoded leaves, the root and at most k-1 branching fillers contribute signed errors of absolute value <=1; unary fillers contribute zero. Thus its leaf sum differs from its target by at most k. The narrow range forces k=2 (one leaf too short, three or more too long), and congruence modulo 8 forces the pair sum exactly. Role separation then recovers NMTS, with every encoded item used once. This proves NO as well as YES for all T.

## 7. A linear, rather than quadratic, padding scale for the promise

Let H_b be the total number of heavy marks in the constructed path; it is independent of M. Put E=ceil((b-a)/a). The earlier [sparse-excess sweep](sparse-sweep-binary-additive-agent11.md) supplies a B+1-cover already when E H_b<=M, not just when a new single radius covers the whole core.

For clarity, the short proof is as follows. In a nonfinishing greedy step with first uncovered vertex p, rightmost center c reaching it, and last covered vertex e, the strict departure tests along c+1 to p and c to e+1 show

    c-p >= floor(r/a)-sum_{i=p+1}^{c+1} E_i,
    e-c >= floor(r/a)-sum_{i=c}^{e} E_i,

where E_i=ceil((w_i-a)/a), because w_i<=a(1+E_i). In the left-test sets, the next starts strictly after the previous last index (which is at most e+1); the right-test sets are disjoint as well. Every vertex is therefore charged at most twice. If a sequence of H slots all failed to finish, the total number of covered vertices would be at least sum_{r<H}(2floor(r/a)+1)-2sum_i E_i. At H=B+1=aM+1 this is aM²+2M+1-2E H_b, greater than n when M>=E H_b, impossible. This yields a literal polynomial greedy cover at B+1 irrespective of the numerical answer. B-1 is impossible by saturation capacity, so the optimum is exactly B or B+1.

Choose initially M=max(L+1,E H_b). The only marks in the prefix and guard number at most (P0+U)/G+1=O_{a,b}(g), since P0=O_{a,b}(g²) and G=Theta_{a,b}(g). The core has Q-m blocks, with at most 2T+2 marks each, and padding has T+1. Thus H_b=O_{a,b}(g+P), L=Theta_{a,b}(g+P), and M=Theta_{a,b}(g+P). All sizes are polynomial in the numerical source bound and g. This linear-scale promise argument is also applicable to the earlier sparse fixed-pair constructions.

For fixed g, any prescribed epsilon>0 can be obtained by increasing M to a sufficiently large constant multiple of (g+P)^p, with fixed rational p>=1 and 2p epsilon>1. The enlarged padding is still all light except its original prefix marks, so the exact B equivalence and B+1 promise remain true. To get growing separation, take g=P (after the factor-four scaling). With the initial M, n=Theta_{a,b}(P²), H_b=O_{a,b}(P), and g=P=Omega_{a,b}(sqrt(n)), proving statement 3. For any 0<eta<min(epsilon,1/2), choose a fixed rational p>=1 with 2p eta<1 and 2p epsilon>1, and enlarge M to order P^p while retaining the two lower bounds above. Then n=Theta_{a,b,p}(P^{2p}); for sufficiently large P, H_b<=n^epsilon and g>=n^eta. A fixed preliminary scaling of the source integers ensures these inequalities even for the finite small values of P. Rational powers can be rounded by integer root search. Strong NP-hardness follows on the polynomially bounded numerical source class, since the path is explicitly constructible in polynomial size. Exact membership in NP is by a source schedule and literal propagation certificate.

## 8. Proof support and remaining obligations

- [Lean core](../sims/SeparatedBurning11.lean), blob 837d0a80edad38ea29a6c1a8604dbbea5f89d176, local Lean 4.36.0-rc2 PASS all 16 principal declarations, standard axioms only. This includes literal integer-division arm counts, their full phase classification, phase-pair arithmetic, internal-heavy list count, guard exhaustion/exactness, separator balance and promise slack. The global phase packing, graph/tiling correspondence, reduction and asymptotic complexity are analytic.
- [Exact diagnostics](../sims/check_separated_burning11.py), blob ccccaf29d606b4fa7c077db569a457a5559c4890, PASS 327,180 literal phase/capability tests; 1,260 phase packs covering 204,057 capable slots; 36,778 forced-guard tests; 19,350 separator tests; 96 compressed complete YES covers including 1,833,795 prefix/core/pad-first tiles and 5,734,305 separated heavy marks; 2 literal compressed B+1 sweeps. These are finite checks of the analytic construction, not premises for its unbounded validity.
- The previous [IsolatedBurning11.lean](../sims/IsolatedBurning11.lean) checks the unchanged expansion-tree error argument, parity, congruence and numerical size separation. Its exact blob and diagnostic are recorded in the earlier manuscript.

This gives a strict strengthening of the heavy-sparsity and isolated-heavy hardness results. The arbitrary-separation and growing-separation promises do not require new original-problem ledger entries. Independent review should reconstruct the phase packing and forced guard, confirm the spaced separator argument, and check the linear padding scale and source complexity. Unrestricted binary additive one remains open.
