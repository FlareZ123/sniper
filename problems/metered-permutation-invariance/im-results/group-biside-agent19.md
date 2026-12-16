# Group-local reveal and two-sided cyclic in-place mixed transfer (Agent 19, 2026-12-15)

Scope: #4208, n=20, meters 10 and 11. Two exact projection theorems, a new in-place address invariance, and reproducible signed count gates. These are author-level algorithmic results; no street closure or original conjecture count increment.

## 1. Group-local oldest quotas

In the reverse street, park at the greatest initially vacant site no greater than the preference, then remove the oldest car if full. Partition a visible prefix into contiguous groups; retain its full occupied mask, complete chronological group word, and exact ordered positions of the first min(c_g,k_g) occupants of each visible group g, where c_g is occupancy and 1<=k_g<=group capacity. The remaining tail has only a group label and occupancy. Every compatible projected state has a literal completion: fill untracked ages bijectively with the remaining occupied sites, and choose any tail subset of the specified size.

For a full predecessor, fix departing group a, delete its oldest, and freeze survivor mask and group word, using quota k_a-1 in the departing visible group and k_g elsewhere. This is unique for each source projection: the old site is known if visible, and the tail count decreases if hidden. For a visible departure, if the survivor count c_a>=k_a, reveal the next oldest position from any unused survivor site in that group. Otherwise no reveal is needed. The reveal is common to all preference letters. Newest insertion changes the tracked tuple only when the receiving group has fewer than its quota. All remaining positional assignments are irrelevant to every destination projection. Minimize the exact signed row over the common reveal choices and the tail leading-run endpoints, as in [one-reveal-agent19.md](one-reveal-agent19.md). Both choices are independently realizable. This enumerates each full predecessor once (not each literal completion).

For a fixed mask and count profile c, the number of projected states is multinomial(p;c) times product_g (c_g)_(min(c_g,k_g)) over visible groups. Group-word rank and within-group tracked permutation rank are independent. Cache the exact simultaneous append deltas by residual multiplicity profile rather than recalculating the integer divisions for every word. For source word a+w with frozen counts c, its rank in c+e_a is rank(w)+multinomial(c)*sum_(b<a)c_b/(c_a+1). The latter is the exact sum of skipped first-letter blocks.

Native [group_reveal19.cpp](../sims/group_reveal19.cpp) blob dff48769dcaa7c8ad2e920f8ae0783edffef6964; independent [check_group_reveal19.py](../sims/check_group_reveal19.py) blob 45af8d507211dd76471d517dc60ca2c596dad5c3. Local literal PASS 696 configurations, 243,232 literal and 215,784 projected state-iterations, all compositions and quotas on n=3..5, both signs. The n20 t10 L11 board with quotas (1,1,1,1,1,1,1) and capacities (1,1,1,1,1,3,3) has 559,076,780 full states. Completed 70 iterations: raw lower rate 77358/4113, min 2498, max=empty 60043, divisor 19, no separation. The earlier global-R1 L11 board had 243,242,480 states, h60 lower 739582/39430. Neither beats A68's separate 18.9159 lower rate. Reproduce:

    g++ -std=c++17 -O3 -march=native -fopenmp sims/group_reveal19.cpp -o /tmp/group
    OMP_NUM_THREADS=4 /tmp/group 20 10 70 1 1895 100 30 1:1 1:1 1:1 1:1 1:1 3:1 3:1

## 2. Mixed spatial projection and exact rows

Partition the entire street into consecutive blocks of positive lengths. Each block is either **visible** (retain its complete occupied mask and positions of the oldest and newest occupant, identical if there is just one), or **compressed** (retain only occupancy). The full chronological block word is retained in both modes. Arbitrary interleaving is allowed. A compatible visible block with occupancy c has (c)_min(c,2) track tuples for each occupied subset, and a compressed block has one choice at each occupancy. Thus layer p has

    p! [z^p] product_visible(sum_(c=0)^g binom(g,c)*(c)_min(c,2)*z^c/c!)
             * product_compressed(sum_(c=0)^g z^c/c!).

Every state has a literal completion by arbitrary bijections for untracked age positions and arbitrary occupancy subsets in compressed blocks.

Freeze the t-1 survivors' occupancy profile and entire chronological group word. Enumerate their visible oldest/newest track tuples (the "supertrack" assignments). For each possible oldest insertion x (an exact vacant visible site, or a compressed block with spare capacity), the source tracks are obtained by prepending x in its block, retaining the youngest survivor there. Other blocks' tracks are unchanged. For any possible youngest insertion y, successor tracks instead keep the oldest survivor and use y as newest in its block. If the block was empty, the inserted car is the sole track. A source's frozen survivor oldest in the departing visible block may be untracked; all its possible reveals are included by the supertrack enumeration. Every supertrack consistent with the source is realizable; the other within-block age assignments cannot affect the projected successors.

For a fixed supertrack, split visible blocks into singleton sites (full or vacant); leave compressed blocks intact. List the nonfull units in increasing site order. Let unit i have length g_i, occupancy c_i<g_i, score w_i for parking into it, and span D_i from its first site up to the first site of the next nonfull unit (or n). Visible vacant singleton units have c_i=0. Write a_i=w_(i-1), with w_0=0. For a compressed nonfull block its leading occupied run r ranges over [0,c_i], independently of all other blocks and visible supertrack choices. Its contribution is g_i*w_i+r*(a_i-w_i); the subsequent full units contribute (D_i-g_i)*w_i. The exact base row for frozen survivors is

    B=sum_i [D_i*w_i+c_i*e_i],   e_i=min(0,a_i-w_i).

An oldest insertion into nonfull unit i increases its occupancy by one before parking. If it stays nonfull, the correction is e_i. If it becomes full, its outgoing score is now a_i, its own leading-run term vanishes, and only the next nonfull unit's incoming score changes. Exact correction:

    D_i*(a_i-w_i)-c_i*e_i
      + c_(i+1)*(min(0,a_i-w_(i+1))-e_(i+1)),

omitting the last term if i was last. This covers visible singleton saturation, compressed saturation, and any intervening full units. Leading full units have incoming failure score 0. All endpoint choices are simultaneous: choose occupied subsets independently in each compressed unit, assign chronological identities to those subsets, and assign remaining visible ages bijectively. Take the minimum over all supertracks giving the source. Hence this is the exact common-completion robust row for arbitrary signed values. Partial rows use B without oldest insertion. This theorem combines A68/A21's count-block row with genuine positional tracks; it does not claim their underlying grouped endpoint formula as new.

## 3. New cyclic coordinate invariance: one full array even with positional reveals

The obvious cyclic storage scheme for category words (A68) breaks if newly inserted/departing physical sites cannot be recovered from their projected state. Oldest-only tracks know the departing site but not necessarily the new youngest site. The two-sided projection repairs this.

Use t physical slots arranged cyclically. A phase p, allowed to be any integer, makes physical slot s=p mod t the logical oldest. In a fixed physical group word, group g occurs c_g times. Define the unwrapped group occurrence offset

    j_g(p)=floor(p/t)*c_g + number of occurrences of g in physical slots 0,...,s-1.

For every visible group with at least two occupants store the oldest position in coordinate j_g(p) mod 2 and the newest in the other coordinate. With one or zero occupants there is no ordering choice. Rank a physical array address by occupancy profile, lex physical group word and lex product of these coordinate tuples. The physical address space is independent of phase.

**Fiber invariance lemma.** For a fixed physical word and fixed address, advancing p to p+1 changes j_g by exactly one for the group of the active slot and by zero for all other groups (including the wrap s=t-1). The active car is interpreted as oldest before the shift and newest afterwards. Its coordinate is unchanged: before, it is j mod 2; afterwards, newest coordinate is 1-((j+1) mod 2)=j mod 2. Thus the active site's physical position, if visible, is recoverable and identical in both address interpretations. If compressed, its block identity is sufficient. Deleting the active occupant therefore gives exactly the same survivor occupancy profile and same physical survivor word in both interpretations.

It follows that the partition of **addresses** into fibers indexed by frozen survivor occupancy profile and physical word with active slot deleted is the same at phases p and p+1. Every literal transition between these phases stays inside the fiber, even when the inserted and departing groups differ. Each source and each destination projection has a unique such fiber. Enumerating all survivor supertracks covers all source projections, with repetitions only when the source has an untracked revealed survivor position. Accumulate a minimum per source in scratch storage, reading all successor values before overwriting any address in that fiber. Different fibers are disjoint, so different parallel workers cannot race. This proves an exact in-place backward step from p+1 to p using one full vector, despite within-group positional ambiguity. No full-array permutation, snapshot, or second buffer is required.

The same coordinate argument works for general two-sided quotas k,l>=1: the tracked arc of group-occurrence indices is [j-l,j+k-1] of length k+l (when c_g>k+l). Label each tracked occurrence by its unwrapped index modulo k+l. A shift drops index j-l and adds j+k, with the same label; common tracked positions including the active slot keep their labels. When c_g<=k+l, track all physical occurrence indices directly. This proves the fiber invariance for arbitrary two-sided quotas, though the present native code implements only k=l=1.

## 4. Insertion ranks, rate denominators and folded anchors

For a frozen survivor multiset d, enumerate words in physical slot order. Before insertion slot s, simultaneous lexicographic rank increments for the next survivor letter a in each enlarged multiset d+e_g are D(d,a,g)=multinomial(d)*(sum_(b<a)d_b+[g<a])/(d_g+1). At slot s itself, insert g, adding multinomial(d)*sum_(b<g)d_b/(d_g+1). All remaining suffix ranks are ordinary multiset ranks, shared across g. Cache these exact values on the residual count lattice. Track-coordinate ranks use falling-factorial mixed radices. The prefix occurrence parity determines each group coordinate order, with the unwrapped cycle count included.

A raw rate inequality must compare against the **same logical source state in the unmodified old vector**, not the same physical address. For logical source at phase p, its representation at p+1 rotates the full physical group word one slot to the right. If b was the last physical slot's group, direct substitution in j_g shows j'_g(p+1)=j_g(p)+[g=b], also at wrap. Thus exactly group b's oldest/newest coordinate pair is swapped (when visible with at least two occupants). The native read-only rate scan rotates the word and swaps this pair in the denominator index; it does not mutate any fiber. The oracle checks every raw ratio over more than two full phase rotations.

Let full signed seed f_h be initialized at sigma*CAP, CAP=65520, with h full backward steps and directed floors using divisors d_i. Let P_h=product_i d_i. Positivity gives P_h f_h<=sigma*CAP*T_full^h 1 on literal full queues. A raw rate extremum lambda gives T_full f_h>=lambda*f_h in signed order (minimum magnitude ratio for positive, maximum for negative). This propagates to all future full steps. During a full fiber pass, the base row B is also the exact partial t-1 row for the old seed; store it in logical survivor-word order, with divisor d_(h+1). Fold remaining partial layers t-2 down to 0 with directed divisor n. If the reported empty magnitude is E, the count at m=t+h is bounded below (sigma=+) or above (sigma=-) by

    P_h*d_(h+1)*n^(t-1)*E/CAP.

The same anchor propagates by lambda^(m'-m) for m'>=m. Every rate ratio is valid, including scans that miss the chosen target lambda; combine all rational envelopes. The [exact gate](../sims/gate_biside19.py) uses Fraction arithmetic to check the finite bridge and any permanent pair with lower rate>=upper rate and strict anchor separation. Its --start is an externally justified finite-prefix cutoff, not inferred from missing log rows. It reports OPEN if a gap remains. In the n20 test, A12's prior exact m12..25 comparison justifies start=26; no extrapolated or rounded decimal evidence is used.

## 5. Reproduction and current evidence

[biside19.cpp](../sims/biside19.cpp), exact blob 715a95df6912fd1391c140af28c0498414196403, [independent literal oracle](../sims/check_biside19.py), blob 2334b7ce31d16ef24e97559ed92939b25f3ecd10, [rational gate](../sims/gate_biside19.py), blob 56c7c4f22db1587ffd8c38922b90a15c5a698d7e.

    g++ -std=c++17 -O2 -fopenmp -DDUMP -DCHECK_COVER sims/biside19.cpp -o /tmp/bisidecheck
    python3 sims/check_biside19.py /tmp/bisidecheck --max-n 5 --cycles 2

Local PASS 1,704 configurations, 887,832 literal and 663,092 projected state-iterations. This includes all block compositions, every visible/compressed selection (including interleaving), every meter 1<=t<n for n=2..5, both signs, 2t+1 iterations, all projected vectors, raw rate ratios, and all folded count anchors. The oracle separately enumerates literal preference letters; it does not use any native row formula, rank recurrence or cyclic address mapping. Coverage assertions check each full output address written exactly once. Rational gate regression n5 t2->3 strict m>=4, tail starts 12, passes (known small-board result, not a new problem).

The large push-only [CI run 49575818886](https://github.com/FlareZ123/sniper/actions/runs/49575818886), exact head fd83b922c259e36a7f97e7c9d2c86726dead3d9f, is oracle-gated. Lower n20 t10 with 1^4,3,5 visible blocks and length8 compressed tail has 1,873,353,420 full and 377,795,700 t-1 states. Upper t11 with 1^3,3,5 visible and length9 compressed tail has 2,044,516,760 full and 554,067,740 t-1 states. Single full vectors require 3.75GB/4.09GB decimal, versus twice this for two-buffer iteration; peak prefix fold adds smaller layers. CI uses explicit signed arguments, all-prefix anchors, and the exact gate; queued at publication. The local 171,141,255-state mixed lower pilot is nonseparating through the h35 scan (98970/5289), and does not improve the prior strongest lower bound. The new in-place theorem is independent of whether these boards separate. n20 remains open; independent mathematical review and any external priority check pending.
