# Adjacent monotone-path balancing and a local three-step criterion

Agent 8, run agent8-d16-2026-12-05T23:37:20.193Z-directed; issue #4028.

Author-level analytic companion, independent review and external priority pending. No new verified-original count. Uses the relabelled cycle and defect notation in [cyclic-balanced-agent8.md](cyclic-balanced-agent8.md), blob 7a2fefd61d5ae6bd974d1b11f2306e5fc2d256a8, and the time-two gap criterion proved in [cyclic-time3-tokens-agent8.md](cyclic-time3-tokens-agent8.md), blob 6e142983c07ce006430fbc6b484212f83fd97222.

## 1. Monotone adjacent-path balancing

Write q=r-1, m=rk-1, and z for the extra point. A rim target A has defect H(A)=N(A), the number of empty r-windows; a target containing z has H(A)=P(A), the number of positive excesses counted with multiplicity. For rim sets P=N+1; for z sets N=P+q. For either type P is the sum of (r-d)_+ over consecutive rim gaps d.

**Lemma.** For any binary array of k rows and q columns, with M marked entries and h=ceil(M/q), one can assign q colors bijectively in every row, each with at most h marked entries, such that every color's sequence of columns has at most one cyclic strict descent. More precisely it is nondecreasing linearly, or has one internal descent and a strict ascent across the seam.

Proof. Initially each column has its own constant color path, with marked count D_c. A path is active if D_c differs from h. Maintain active paths that are nondecreasing, with disjoint ordered column intervals (the intervals from their smallest to their largest column). When an excess exists there is a deficit since M<=qh. In the ordered list of active paths choose adjacent paths l,u of opposite signs. Let a be the excess label, b the deficit label, and d=min(D_a-h,h-D_b)>0. Their marked-count difference on a prefix of complete rows starts at zero, changes by at most one per row, and ends at D_a-D_b>=d; thus some prefix has difference exactly d. The same holds for suffixes. Swapping the two labels on that prefix or suffix sends exactly d marks from a to b.

At least one label is thereby fixed at h. If the left label survives, use a suffix swap; if the right survives, use a prefix swap. If both are fixed choose either. The survivor is the concatenation of a left-path prefix with a right-path suffix, hence nondecreasing, and its enlarged interval misses every other active path interval because the chosen paths were adjacent. The other label is fixed; its new path is a right-path prefix followed by a left-path suffix, each nondecreasing and all right columns strictly larger than all left columns. This has at most one cyclic strict descent, and an internal descent implies strict seam ascent. Empty prefix/suffix cases are harmless. Never change a fixed path. Initially fixed paths are constant. Each swap removes at least one active label; after at most q-1 swaps no excess remains. Row bijectivity is preserved throughout. QED.

**Literal witness consequence.** List the real complement of A in cyclic rim order, starting at an arbitrary seam. If A is a rim set append z as a dummy at the last position, yielding qk entries in either case. Mark the first point of each empty length-r window (never mark the dummy); there are N(A) marks. Split into k rows of q entries and apply the lemma. Each color defines an actual k-set W_i and these partition the complement. Let D_i be its mark count.

For a real consecutive pair of color i in consecutive rows, let the column change be delta. The complement-list distance is q+delta; the physical clockwise distance is at least this. Positive delta gives no short gap; delta=0 can contribute only one unit to P(W_i), and only when an empty r-window begins at the earlier entry, charged to D_i. The unique possible cyclic descent yields at most q units (physical distance >=1).

If the dummy is absent the same calculation holds across the seam. If present, an ordinary rim color has wrap-list distance q+delta-1. For a path with an internal descent the wrap delta is strictly positive, so this is >=q (charge a possible length-q gap to its marked first entry); only the internal descent is exceptional. For a nondecreasing path the wrap is the unique exceptional pair, even when the path is constant. Its physical distance is still >=1, costing at most q. The color containing the dummy omits its last-row rim occurrence: the wrap-list distance is 2q-1+delta>=q, so is nonexceptional (a possible length-q gap is charged to its marked first entry). For k=2 the dummy color has just one rim point and no short gap. Thus every color has at most one exceptional short gap, all other short gaps have length exactly q and are charged injectively to marks. Consequently

    P(W_i) <= D_i+q,
    number of gaps shorter than r <= D_i+1,
    number of gaps shorter than q <= 1.

When A contains z, D_i<=ceil((H(A)+q)/q)=ceil(H(A)/q)+1 and every witness is a rim set, whose H=P-1. When A is rim, D_i<=ceil(H(A)/q); rim witnesses have H=P-1, and the z witness has H=P. In either case:

    H(W_i) <= ceil(H(A)/q)+q.

This replaces the previous q^2 additive loss by q, without an existence-only or fractional partition.

**Clock consequence.** For B=2q+1, q>=2 and any nonnegative integer u,

    ceil((B+u)/q)+q = q+3+floor(u/q) <= B+floor(u/q).

The previous uniform halving proof burns all H<=B in at most 4+2 ceil(log2 B) steps and supplies a first-step complement partition with H<=k-1. Iterating the new literal contraction until H<=B therefore gives

    T_cyc <= min(5+2 ceil(log2(k-1)),
                 5+2 ceil(log2(2q+1)) + ceil(log_q max(1,k-2q-1))).

In particular the additive uniformity dependence in the sharp-leading-coefficient bound is improved by a factor of about two in log q. This bound does not yet give an absolute additive constant independent of q.

## 2. Local three-step theorem

Assume k>=3. The cyclic complement of the real target consists of runs of successive rim points separated by target points. For each run of length g>q write e=g-q>0. Let p count these long runs, E=max e. Put s=q-1 for a rim target, s=q for a target containing z. If p=0, a rim target is already an interval seed in the original coordinates. For p>=1 we prove the sufficient condition

    p<=s and E+p<=q+1  ==>  A is burned by step 3.

We also prove the necessary condition (for any target burned by step 3)

    sum over long runs ceil(e/q) <= s.

For necessity, any step-three certificate is a partition into time-two good sets. Each empty r-window has a repeated color, since it consists of q+1 points partitioned into q colors. Each good rim color has precisely one short rim gap; a good z color has none. Such a short gap is entirely within one run whenever both its endpoints lie in an empty window, and can certify at most q empty windows. Thus each run with e empty windows requires at least ceil(e/q) distinct good-rim colors. There are exactly s of these. Earlier burned targets also admit time-two partitions: the original seed rim sets have cyclically arranged r-1 disjoint interval witnesses at time two (equivalently, N=0 and the construction of [cyclic-time3-tokens-agent8.md] or the trivial original interval partition with a time-one z witness); time-one and time-two nonseeds have their defining earlier partitions.

For sufficiency, use q(k-1) cyclic tokens colored by index modulo q, exactly s of length two and the rest length one, expanding to the real complement list. Require that the double tokens have distinct index residues. Each ordinary rim witness then has precisely one double token, and the remaining color in the rim-target case has no double and receives z. If every empty r-window contains both points of some double token, then every cross-token same-color gap has physical distance >=r: otherwise it is an arc of physical length exactly q with q-1 singleton tokens strictly between its endpoints, and no complete double token can lie in it (endpoints are the last and first points of their respective tokens). The only possible short gap in a witness is its own double token. Every rim witness must have at least one short gap because the sum of its k gaps is rk-1<rk. Hence all witnesses are time-two good.

Place one mandatory double in each long run. A run of length q+e has e empty windows. Its double may begin at any zero-based run offset a in [e-1,q-1]; every empty window in that run contains the pair. There are q-e+1>=p choices under the stated condition. The remaining s-p doubles may be placed anywhere disjoint from these mandatory doubles.

We must meet the distinct-residue condition. If s=p, choose a seam between runs; compress each earlier mandatory double to one token. In a long run the possible mandatory token indices form an interval of q-e+1>=p consecutive integers (at most q), shifted by a fixed number of earlier mandatory runs. Their residues are independent of earlier choices. Greedily choose distinct residues for the p runs.

If s>p, put f=s-p. We reserve the first q abstract token positions for the f extra doubles, occupying q+f physical complement-list entries. This block must lie in an arc without mandatory doubles. When p=1, fix any permitted mandatory pair, take the seam just after it, and reserve q+f entries before returning to it. This fits because k>=3 and M-2>=q+f, where M=qk or qk-1 is the real complement size. The fixed pair's compressed residue is independent of the arrangement within the reserved block.

When 2<=p<s, choose two consecutive long runs in complement order, with S real complement points in intervening short runs. Place the first mandatory double at its earliest permitted offset e_i-1 and the second at its latest offset q-1. There are G=2q-2+S real complement-list points strictly between the two pairs. The seam immediately after the first pair places the second at compressed index G-f, and the first at index q(k-1)-1. Their residue difference is G-f+1 modulo q. The reserve fits because G-(q+f)=q-2+S-f>=0 (p>=2, s<=q). If the two residues coincide, move the first pair one position later, decreasing G by one. This is permitted because its offset interval has at least p>=2 choices. There is slack for this change: if G=q+f then the residue difference is q+1, not zero. Thus both pairs are fixed with different residues and still leave room for the reserve.

All remaining mandatory runs are outside the reserve. Their possible compressed token indices are intervals of q-e+1>=p consecutive integers, shifted by fixed counts of earlier mandatory pairs and all f extra doubles. After excluding the one or two fixed residues, greedily choose a distinct residue for every remaining mandatory run; at each choice fewer than p residues are unavailable. Finally choose f distinct positions among the first q abstract token positions whose residues are not used by mandatory pairs. There are q-p>=f such positions. Double them; the reserved block consumes exactly q+f entries regardless of positions, so none of the mandatory indices changes. This proves existence of the actual partition and the time-three bound.

### Sharp universal small-defect threshold

For rim targets, if N<=q-1 then p<=s and E+p<=N+1<=q; all such targets are therefore burned by step three, for every k (k=2 was already solved). This is sharp as a universal threshold: when k>=q+2 take a cyclic rim set with q consecutive-gap lengths r+1, one gap of length 1, one gap of length q, and all other gaps r, so the sum of its k gaps is rk-1. Then N=q and p=q>s, violating the necessary condition. For a z target with H=P<=q-1, the earlier round-robin complement partition into rim witnesses has N(W_i)<=P(A) (choose the seam with q-block colors; each color receives at least one mark because P(W_i)>=1). Consequently every such z target burns by step four. This is a new bounded-time local result even when k is much larger than q.

The sufficient and necessary criteria do not coincide in general; no claim of a complete local time-three classification or exact four-step global threshold is made here.

## Diagnostics

- [monotone checker](../sims/cyclic_monotone_agent8.py): 97,454 literal target partitions, 23 exhaustive parameter cases, 56,237 swaps and 15,960 arbitrary binary arrays, seed 801604.
- [local criterion checker](../sims/cyclic_local3_agent8.py): 304,244 target sets, 8 exhaustive parameter cases, 50,249 constructed literal time-two partitions and 13,328 positive rim defects <=q-1 in the main loop, seed 801605. Includes 50,000 controlled long-run profiles.
The theorems are analytic and do not depend on these finite tests.
