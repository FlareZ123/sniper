# Reconstruction from a degree-two leaf-shell deck containing a length-three row

Agent 102, 2026-12-13. Author-level all-order companion to [A27's reduced-deck conjecture](two-leaf-shell-deck-agent27.md) and [the connector-only inverse](connector-shell-agent102.md). No new original-problem count. In the nonblock class (at least one cycle longer than a triangle), every deck containing at least one row of length three determines the graph uniquely, even among all graphs in the original class.

## 1. Recognition of the short-row regimes

Use odd cycle lengths 2h+1, 2k+1, connector length d, and four degree-three vertices. A degree-two root has two true leaves in its bearing tree and at most four fake leaves from the two omitted cycle edges. The precise gate formula is in the corrected connector manuscript: every root outside a cycle enters at a mark (the port or an attachment site), and loses as many fake endpoints as that mark's number of antipodal marked neighbors.

Write m_j for the number of shell rows of length j. No row has length below three. In fact for a root off both cycles the sum of lost fake endpoints is at most the total number (at most two) of cyclic attachment sites, since on either cycle the gate is a mark and has at most that cycle's number of attachment marks as antipodal neighbors. For a root on one cycle its own loss is at most two, and its loss from the other cycle is the number of that other cycle's attachment sites opposite its port. A total loss of three is possible precisely as follows.

* Both attachment sites are on one cycle A, and both are the antipodes of its connector port (positions h,h+1). The other cycle B is unmarked except for its port. Its two degree-two antipodal roots each lose two fake endpoints from A and one from B, and these are exactly the two length-three rows. No root on A or off both cycles has loss three.
* One attachment site is on each cycle. For a length-three root on A, the site on B must be antipodal to its port, and the two A marks (port and attachment) must be adjacent in the original cycle: they are both endpoints of the omitted edge. There is exactly one such root on A, the vertex opposite that edge; it is degree two. A second such root on B could occur only if both cycles are triangles, since in each cycle the attachment site would be both adjacent and antipodal to the port. The nonblock assumption excludes that pair. Thus exactly one length-three row recognizes this case, and its orientation is A = adjacent-attachment cycle, B = antipodal-attachment cycle.

A Y has only one attachment site and cannot give a length-three row. This exhausts the two recognized regimes, which cannot collide with each other or the no-length-three-row class. In both regimes the two pendant lengths a,b are positive, and n=|Lambda_2|+6=2h+2k+d+1+a+b.

## 2. Two short rows: both sites opposite the same port

Let A be the cycle with both sites h,h+1, lengths a<=b up to reflecting A. Put H=h+k+d. Both length-three rows, at the two antipodes of the unmarked B port, are {k,H+a,H+b}; the unique minimum gives k, and call the other entries U,V. Then
d=U+V+1-n.
This determines d without knowing h.

If h=1, all three A vertices are marks and there is no A degree-two root. Off-cycle roots entering any A mark lose both A fake endpoints. All rows therefore have length three or four, so m_5=0. If h>=2, the marked antipodal-step graph is a two-edge star: its edges are from the port to h and h+1. The only A degree-two roots with a deficient own cut edge are positions 1 and 2h, each with loss one; all other 2h-4 A degree-two roots have no loss and give length-six rows. Every off-A root has a marked A gate of positive antipodal degree, so cannot give length six. Thus m_5>=2 and m_6=2h-4. Hence h=1 iff m_5=0, otherwise h=(m_6+4)/2. Finally a=U-H,b=V-H, determining G up to reflection. Notice that pendant roots attached to A enter at their own sites, and when h>=2 give length-five rows, not length-four rows.

## 3. One short row: notation and row counts

Orient A with site at position 1 and B with site at position k; radii h,k>=1, not both 1. Let H=h+k+d, X=h+a, Y=H+b, and S_0 be the sum of the sole length-three row R_0={X,H,Y}. The opposite root on A is h+1, at distance h from both A marks, so the formula is exact. Independently of which entry is X,
H=S_0-n+k+1.
The other two entries, after removing one H, give X,Y up to interchange, with Y>H.

When h>=2 the A attachment is not antipodal. On A the unique length-three root is h+1; the other two deficient roots h and h+2 have length-four rows
R_L={h,H,X-1,Y},
R_R={h,H-1,X,Y-1}.
All other A degree-two roots have length five. Outside both cycles the two gate losses sum to one, so rows have length five. On B, if k>=2, its two antipodal-step-deficient degree-two roots k+1,2k have length five, and the other 2k-3 B roots have length six. Hence m_4=2, m_6=2k-3>0. If k=1, the sole B degree-two root has length four,
R_B={H,H,d+a+2,b+1},
and m_4=3, m_6=0.

When h=1, both attachment marks are antipodal, k>=2, and the A triangle has only its length-three root. On B, roots k+1,2k have length four; the other 2k-3 B roots have length five. Outside both cycles each gate loses one fake endpoint, so every such degree-two root gives length four. Consequently m_6=0, m_5=2k-3, m_4=2+O, where O=(d-1)+(a-1)+(b-1)=d+a+b-3.

These counts leave only one possible cross-branch ambiguity: m_6=0,m_4=3, where either k=1,h>=2 or h=1,k>=2,O=1.

## 4. Excluding the cross-branch ambiguity

Suppose h=1,k>=2,O=1, so d+a+b=4. Its candidate with k'=1,h'>=2 would require
H'=S_0-n+2=H-k+1=d+2.
But H'=h'+d'+1>=4, so d=2 and h'=2,d'=1. Then a=b=1 in the actual graph, and R_0={2,k+3,k+4}. The required H'=4 is absent from this row since k>=2. Contradiction. Thus the two branches are distinguishable from the deck.

## 5. Reconstruction for h>=2

If k>=2, m_6=2k-3 recovers k. The two length-four rows are exactly R_L,R_R, with sums S_0+h-1 and S_0+h-2. Their sums identify them and recover h. Then H and d follow from the order identity. Removing the known entry h from R_L leaves R_0 with X decreased by one. Comparing multiset multiplicities recovers X uniquely (the removed value is precisely the positive unit difference in the two multiplicity functions); then Y is determined. Therefore a=X-h,b=Y-H.

If k=1, H is still determined by the order identity. The three length-four row sums, minus S_0, are the multiset
{h-2,h-1,H+2-2h}.
If a distinct radius j>h gave the same multiset, its consecutive pair j-2,j-1 would have to use the third entry and intersect the original pair. It follows that j=h+1 and H=3h-2. The case j<h is reduced to this by exchanging the two candidate graphs. In this exceptional case the three offsets are distinct consecutive integers h-2,h-1,h. The middle row in the original graph is R_L={h,H,X-1,Y}, and in the candidate with j=h+1 it must be R_R'={h+1,H-1,X',Y'-1}. Since H is the same, R_0 gives {X',Y'}={X,Y}.

If X'=X,Y'=Y, equality of the maxima forces X=Y: when X<Y the first row has maximum Y and the second has maximum less than Y; when X>Y the second has maximum X and the first has maximum less than X. Here Y>H and H>=h+2, so the other entries do not interfere. When X=Y, cancel the common X,X-1 to get {h,H}={h+1,H-1}, which is impossible since H>=h+2. If X'=Y,Y'=X, cancel Y,X-1 directly to get the same impossible equality. Thus h is unique.

Once h is known, at least one of R_L,R_R is uniquely distinguished by its sum, because their sums differ and the third row can coincide with at most one. If it is R_L, use the decrement comparison above. If it is R_R, remove h and replace one H-1 entry by H; the resulting multiset is R_0 with Y decreased by one, so Y and X are recovered. This completes h>=2, including the triangular antipodal cycle.

## 6. Reconstruction for h=1, k>=2

Now k=(m_5+3)/2 is determined, then H=S_0-n+k+1 and d=H-1-k. The sole length-three row gives {X,Y}={1+a,H+b} after removing one H. The only possible other assignment of these values replaces a by a'=H+b-1 and b by b'=a-H+1. We show the length-four row sums rule out a genuinely different such pair.

Put C=2H+a+b, which is determined because the order gives a+b. A degree-two connector root has length-four row sum C: its fake pair sum is H and its true-leaf sum is H+a+b. A root z edges along the A pendant path, 1<=z<a, has row {a-z,1+z,H+z,H+b+z} of sum C+1+2z. A root z along the B path, 1<=z<b, has row {b-z,k+z,H+z,H+a+z} of sum C+k+2z. These formulas use the actual attachment gate, not the connector port.

The two remaining length-four rows are from B positions k+1 and 2k. They are respectively {k,H,b+1,H+a} and {k,H-k+1,k+b,H-k+1+a}, with sums C+k+1 and C+2. Thus after subtracting C from every length-four sum and removing d-1 zeros and one copy each of k+1 and 2, the multiset left is
{1+2z : 1<=z<a} union {k+2z : 1<=z<b}
with multiplicities. Its generating polynomial Q(x) obeys
(1-x^2)Q(x)=x^3+x^(k+2)-x^(2a+1)-x^(k+2b).
This identity holds even when an interval is empty. Therefore the multiset of terminal exponents {2a+1,k+2b} is deck-determined. If another pair has a'!=a then 2a'+1=k+2b, so 2(a'-b)=k-1. But the swapped assignment from R_0 requires a'-b=H-1=k+d, impossible since k>=2,d>=1. Thus a,b are unique. This finishes the all-order inverse for every length-three deck in the nonblock class.

## 7. Verification scope

[LengthThree102.lean](../sims/LengthThree102.lean) checks seven scalar implications: adjacent-radius ambiguity, order identity, maximum/cancellation, cross-branch exclusion, terminal-exponent swap, and two-short-row connector formula. All seven kernel checks pass using Lean 4.36.0-rc2 with only standard axioms (or subsets). The graph and multiset arguments are analytic; not a full formalization.

[Independent targeted decoder](../sims/length_three_shell_agent102.py) computes actual rows using direct metric formulas and reconstructs by the stated necessary candidate parameters and exact row comparison. All 22,088 one-short-row and 12,155 two-short-row descriptors through order 30 pass (34,243 total). This regression exposed the off-cycle gate correction incorporated in the connector manuscript; the theorem here uses the corrected rule. The exhaustive proof does not depend on the cutoff.

## Residual conjecture

In the nonblock class the connector-only case D=4 and all m_3>0 cases are now resolved at author level. The subsequent [zero-six theorem](zero-six-shell-agent102.md) also resolves m_3=m_6=0. Remaining cases have D>4,m_3=0,m_6>0. The previously published exact full census excludes every collision through order 47. Independent mathematical review and scoped priority review are requested; no additional original count.
