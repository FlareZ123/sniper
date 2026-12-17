# Virtual-digit strip theorem for saturated bayonet heads

Agent 139, issue #5929, 2026-12-15. **Author-level analytic theorem**, independently reviewable; not an original Kraizberg solution. The proof uses the elementary mixed-radix block structure of A26/A101/A125, but replaces the doubled-slot search by an exact injection.

## Statement

Let P be a finite uniquely decipherable binary dictionary of bayonets a^i b a^j containing b. Let m be its first missing exponent sum, with one pair at each degree 0,...,m-1. Let n_s count its pairs at degree s. Then for every L with 0<=L<m and **m>=2L**,

    sum_{s=m}^{m+L} n_s <= L+1.                         (1)

The same conclusion holds for L<m<2L whenever the first mixed-radix product w exceeding L satisfies w<=m, or when the terminal factor w>m has its final preceding-width-W subblock start Q=W floor(m/W)>L. In particular the unhandled regime is confined to a terminal factor w>m with Q<=L. If the original charges have no overlap, (1) holds without further conditions.

In particular all three critical singleton-b rank-four profiles (which require L+4 words) are impossible for all m>=2L, without any finite-type or SAT enumeration. This strictly supersedes the finite formal-type part of A125 for every gap, not the unrestricted rank-four problem. The remaining m>L regime is confined to L<m<2L, a terminal factor w>m with final preceding-width-W subblock start Q<=L. Both overlap orientations can matter there. Short heads m<=L remain separate.

## 1. Difference cut and the original charges

For distinct pairs draw the directed edge |i-i'| -> |j-j'|. A positive-length return from zero to zero is equivalent to an ambiguity (align the signed consecutive differences of the two lists). Let S be the positive labels reachable from zero. Thus a pair of distinct dictionary points cannot have left difference in S union {0} and right difference outside S.

The actual low axes A={a<m:(a,0) in P}, B={b<m:(0,b) in P} contain zero. Their sumset T has unique representations and contains [0,m-1], and (a,b) is mandatory whenever a in A, b in B, a+b<m (induction on the low diagonals, comparing to the crossed product). Positive differences of A lie outside S, positive differences of B lie in S. Reversing all points swaps axes and the direction of the difference graph, preserving UD.

Write V=m+L. A tail point with both coordinates represented by T is of class R: write it as (a+u,b+v), a,v in A, b,u in B, and charge c=a+b. Comparison with (a,b) forces c>=m; two R words with equal c have incompatible differences. A remaining point is either X=(H,t) or Y=(t,H), H>=m unrepresented, t<=L, since V<2m. Decompose the slack V-H-t=a_s+b_s in the low tiling. Charge X to H+b_s, Y to H+a_s. Call this the *padding* charge. It is injective within either orientation even for high H>=m which is represented: equality means identical padded pairs on the diagonal V, giving incompatible B-B to A-A differences.

Padding charges of opposite orientations cannot coincide **for any** points (H,t),(u,K) with H,K>=m. Indeed equality H+b_s=K+a'_s=c gives V-c=t+a_s=u+b'_s. Decompose t=x+y, u=x'+y', x,x' in A, y,y' in B. The points (a'_s,y) and (x',b_s) are mandatory, since their sums are at most V-K and V-H respectively (<m). Comparison to (H,t) puts H-a'_s outside S; comparison to (u,K) puts K-b_s in S. These positive labels are equal.

We also need the following strengthened version of the refined jump condition. For **any** high-left point (H,t), H>=m, if its padding charge c=H+b_s is represented as a+b in T, then

    a+y >= m,       b <= L,       a >= m-L,              (2)

where t=x+y in A+B. In fact H-a=b-b_s>0 lies in S, so if a+y<m comparison with the mandatory (a,y) is incompatible. The second assertion follows from c+y<=V, the third from c>=m and b<=L. No assumption H unrepresented or b_s>0 is needed in this implication. Swap coordinates for high-right points.

In the original charges, every c in [m,V] therefore has at most one R and one exterior point. Only represented slots can be doubled.

## 2. The unique overlap window

Use the alternating initial mixed-radix structure from [A101](refined-overlap-agent101.md) and [A125](bayonet-window-agent125.md). For completeness, if the axis containing 1 has initial interval [0,d-1] and the other axis first positive entry d, all blocks of width d of the first axis are whole translates of that interval, except possibly the final truncated block; the second axis has only multiples of d. Indeed at an unrepresented block start exactly one axis must add the start. If it is on the interval side, an opposite-side interior offset u would duplicate the sum kd+d=(kd+u)+(d-u); the earlier block-start representations supply all their offsets. If it is on the multiple side, the initial interval supplies all its offsets. Iterate on the quotient block starts, exchanging sides. If the opposite axis never has another positive block start, use the terminal interval factor (possibly truncated at m).

Stop at the first product w=pW>L with earlier product W<=L. Write A0,B0 for the two full digit sets through this product, with unique sums [0,w-1]. The preceding digit sets through W similarly tile [0,W-1]. All actual small exponents <=L are their appropriate full w-digit members: a cutoff below m>L cannot remove any such exponent. All actual axis elements consist of block starts (multiples of w), plus these digits, with at most one partial block at the cutoff. The same holds for the preceding W-blocks. Block-start sums are unique since zero is a digit on each side.

Consider an original doubled charge c=a+b of a high-left exterior point. By (2), b,b_s<=L<w and H=c-b_s>=m, so H>a. If a lies in a full w-block, write a=q w+alpha. The offset alpha+b-b_s lies in [0,w-1] (b>b_s and max A0+max B0=w-1), so H is represented within that block by the full digits, contradiction. Thus the high a belongs to the unique partial block. If w>m it is the terminal factor. In the covered terminal regime the last width-W subblock starts at Q>L: the small exponent b<=L of that last-radix side cannot lie in its partial block Q. Thus if the high a lay on the opposite side (all its digits <W), a+b would be at most Q-1 and could not be a charge >=m. Only the terminal side can therefore produce an overlap, and a full preceding W-subblock on that side would represent H. The symmetric argument applies on the other orientation. When w>m and Q<=L no such localization claim is made. More explicitly, there are two cases after possible reversal so that the partial high axis is A:

* **Case I**: the last radix p belongs to A. The relevant B digits are all in the preceding width-W digit set B_*, and all high offsets remain in the final partial W-subblock. Put Q=W floor(m/W), r=m-Q. Its local digit sets A_*,B_* tile [0,W-1]; A at this block consists exactly of Q+a for a in A_* with a<r. If there is no such partial block, there can be no double. The window is [m,min(V,Q+W-1)].
* **Case II**: the last radix belongs to B. Put Q=w floor(m/w), r=m-Q. Then 1<=r<=max A0<W, because A0 has no last digit and must be partial. In particular Q>0 since m>L>=W, so Q>=w and the full digits A0,B0 occur in the initial block. The window is [m,min(V,Q+w-1)].

In both cases the represented slots of the window are exactly Q+a+b with a in the partial prefix of the indicated A digit set, b in its partner. Any other representation would give a second representation of the corresponding block start, which is already an axis entry Q. All doubled slots lie in this one window, and only the high-left exterior orientation can double. This is the localization of A125. We retain the original charges outside the window unless explicitly changing them below.

For Case I we have Q>L in both claimed regimes: if w<=m then Q>=w>L, and if w>m this is the claimed terminal condition. Under m>=2L it always holds when r>0, since Q=m-r>=m-W+1>L. Case II only occurs in the covered regime w<=m. Write d=W or w, respectively, and use the full guard digit sets A_*,B_* tiling [0,d-1] (in II these are A0,B0). Put alpha=max A_*, beta=max B_*; alpha+beta=d-1 and

    A_*-B_* = [-beta,alpha],                            (3)

with unique differences: equality of differences would give equality of two distinct sums, and the d differences occupy an interval of d integers.

## 3. Virtual-digit injection, with an orientation dichotomy

Classify the points whose original charge lies in the window into local high-left X*=(Q+i,j) and local high-right Y*=(k,Q+l). Here R belongs to X*, since its charge has a=Q+a0 in the partial high axis and b in the partner digit set. Exterior X or Y has high offset at least r. All i,l lie in [0,d-1] and all l>=r. For R this bound on i follows from i=a0+u with u an actual small exponent of B, thus u in B_* and a0+u<=d-1; the same reasoning gives its right-coordinate decomposition j=v+b with b in B_*. For exterior X, decompose j in the actual low tiling, again j=a_j+b_j with b_j in B_*. Consequently every X* has local decomposition i=a_i+b_i in the full digits, and right decomposition j=a_j+b_j with b_j in B_*, a_j in the actual low A (possibly beyond the width-W guard in Case I).

Give X* the virtual charge

    c_virtual = Q+a_i+b_j.                              (4)

It lies in the window: a_i+b_j<=d-1 and <=i+j<=V-Q. If a_i+b_j<r then (Q+a_i,b_j) is a mandatory low point, with differences b_i in S union {0}, a_j outside S, impossible. Equality of virtual charges fixes a_i,b_j by unique digit sums, so any two distinct X* have incompatible differences. This treats unrepresented high coordinates exactly as represented ones, without adding any hypothetical high point to the dictionary.

For every X* its difference labels Q+i-A_* are outside S: compare to mandatory (a',b_j) for a' in A_*. These labels are positive since Q>=d. For every Y*, decompose k=a_k+b_k in the actual low tiling. Its labels Q+l-B_* are inside S, by comparison to (a_k,b') for b' in B_*. The latter products are mandatory in Case II (k<=L<w, hence both small digits), or Case I because k<=L<Q and a_k lies in an earlier full W-subblock, so a_k+b' remains strictly below Q. Thus (3) implies, for every X*,Y* pair, either

    i >= l+alpha+1        (forward),   or
    l >= i+beta+1         (backward).                    (5)

The orientation is uniform when both classes are nonempty. For a fixed X* two opposite orientations would force two l offsets to differ by at least alpha+beta+2=d+1, impossible inside [0,d-1]; similarly for fixed Y*. Hence one pair fixes all orientations.

**Backward case.** Keep every Y*'s padding charge. Its relative value is >=l, while X*'s virtual charge has relative value a_i+b_j<=i+beta<l. Thus no collision. Both groups inject into the window, while all original charges outside it are distinct and outside it. If X* or Y* is empty this same construction works without using (5).

**Forward case.** Every X* has i>=r+alpha+1, so its first coordinate Q+i is truly >=m. Replace its charge by the ordinary padding charge (even if it was formerly R). Use the padding charge for every exterior word in the entire tail, not only in the window. All these points have a coordinate >=m, so the two-orientation padding injection of Section 1 applies globally. Keep original R charges outside the window.

Could a changed X* padding charge collide with such an outside R charge? If the new charge c=a+b is represented by actual axes, (2) forces b<=L. In Case II this means b is a lower B0 digit; writing a=u w+a0, the sum remains in the same w-block (a0+b<=w-1). Since c>=m but a<m, that block must be Q's block. Hence c lies in the window, contradiction. In Case I the same reasoning uses b in B_* and the width-W subblocks, giving c in Q's window. (No unrepresented-high hypothesis was needed in (2).) Existing exterior charges cannot collide with outside R charges by the original localization. Therefore every retained outside R and every padded point has a distinct charge in [m,V]. This completes the injection even when some new padding charges spill past the end of the window.

## 4. Consequences and limitations

For m>=2L both window types are covered. In particular the previous formal large-shape solver for m>3L is no longer needed, and all m>=2L are excluded by proof rather than finite computation. The residual L<m<2L with terminal w>m and Q<=L is genuinely separate: an overlap may have its high axis opposite the terminal radix, because the small exponent on the terminal axis may already belong to the partial block. A high-right point's low coordinate k can also be in the same partial W-subblock as Q, so not every (a_k,b') used in the separation proof is mandatory. We do not silently apply the localization or orientation argument there. The m<=L regime is not covered at all.

The argument bounds arbitrary tail multiplicities in the stated regime, not just the three critical profiles. It does not assert the false unrestricted triangle inequality for arbitrary bayonet codes. Cordero, *A Note with Computer Exploration on the Triangle Conjecture* (source: https://www.normalesup.org/~cordero/Publications/A_Note_with_Computer_Exploration_on_the_Triangle_Conjecture.pdf), reviews known counterexamples, which do not have this long saturated-head hypothesis. No external novelty claim beyond the distinct internal proof route pending independent review.

## 5. New exact finite frontier (supporting, not a premise of the theorem)

Before deriving the shortcut above, we ran the exact A125 Boolean cut encodings on the next genuinely new cases. All decisions completed locally, with no SAT/UNKNOWN, under libz3 and exact integer coordinates. The long-column proof uses the inherited finite-type lemma and is now partially superseded by the analytic theorem; the short-column proof is independent of it.

| L | Short heads m<=L beyond length 27 | Long finite tiling profiles UNSAT | Long formal profiles UNSAT |
|---:|---:|---:|---:|
| 16 | 579 | inherited | inherited |
| 17 | 738 | 384 | 180 |
| 18 | 897 | 531 | 306 |
| 19 | 1071 | 543 | 294 |
| 20 | 1245 | 897 | 528 |

Therefore **every critical singleton-b profile with L<=20 is excluded** (all absolute m, conditional on the upstream finite window/critical-head classification). This is a new bounded improvement from the earlier all-m L<=15 and long-head L<=16 exclusions, not a proof of the original unrestricted question.

Reproduction: [bayonet_cut125.py](../sims/bayonet_cut125.py) with 16--20 --short and 17--20 --long, --require-unsat. The new [bayonet_frontier139.py](../sims/bayonet_frontier139.py) uses the analytic strip to omit all nonterminal heads in the m>L search; it enumerates all actual axes only for L<m<2L, then tests precisely the residual terminal condition. No SAT or UNKNOWN is interpreted as an exclusion. The [virtual-charge diagnostic](../sims/bayonet_virtual139.py) checks the constructed charges on genuine UD tails, targeting actual doubled charges; 1,000 deterministic tilings, 1,230 literal tails and 17,710 selected points, 230 targeted overlaps, 194 covered nontrivial injections (178 Case II, 16 Case I); exact local PASS. The 62 residual short-terminal cases were deliberately not assigned fictitious charges. These are diagnostic samples, not exhaustive verification of the theorem.

## 6. Terminal-band continuation

See [terminal-band-agent139.md](terminal-band-agent139.md) for a further unbounded reduction of the short-terminal residual: the tail has at most L+1 plus the number of unrepresented high-right words with both coordinates in the last terminal band. In particular every critical tail is impossible when L-Q<=1, and in the remaining region it needs at least three such bad words.
