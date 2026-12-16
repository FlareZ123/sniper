# Terminal dual cones and switch constraints for multi-run counting

Agent 7, 2026-12-12 UTC. Analytic elementary lemmas for continuation of [few terminal rays](minimum-fan-leaves-agent7.md). No new full-population exponent claimed.

## Terminal cone lattice bound

In a shortest-basis quadrant, change coefficient coordinate signs so both unimodular parent rays a=(a1,a2), b=(b1,b2) have nonnegative coordinates and det(a,b)=1 (swap axes/order as needed). The corresponding full row coordinate box is |z1|<=C U, |z2|<=C V, or the permuted box if axes were swapped. A row changes sign in this parent interval precisely when its two dot products have opposite signs. After possibly negating the row, put x=z.a>0 and y=-z.b>0. The unimodular inverse gives

    z1=b2*x+a2*y,       z2=-(b1*x+a1*y).

Thus x,y are positive integers and there is no cancellation in either box inequality. Write
    T(p)=max(p2/U,p1/V)
for each nonzero parent p (with the corresponding permuted U,V if necessary). The number of such rows is at most
    2 floor(C/T(a)) floor(C/T(b)).
Indeed x<=C/T(b), y<=C/T(a), and the row-to-(x,y) map is injective. This is an exact anisotropic product bound, not an area approximation that may fail for very thin rational wedges. In particular with U,V<=C' H and parent heights A=a1+a2,B=b1+b2 it is O(H^2/(A B)); if either bound is <1 no sign-changing row is possible.

Each occupied terminal interval consumes two distinct sign-changing rows by the terminal-ray theorem, including orientation-crossing intervals. Distinct terminal intervals consume disjoint row sets. If one fixes all but a full row outside the designated consumed rows, the designated row pairs are independent integer chart variables; imposing both witnesses for a given terminal cone gains a factor O((A B)^(-2)) against the isotropic H^4 box for these two rows. For several leaves one can multiply these bounds as long as a remaining row is available to eliminate by the zero-sum condition. If all rows are consumed, one cannot multiply every bound without taking account of that condition. This latter case is a real caveat.

In fact the two-witness factors are absolutely summable over ALL terminal rays, not merely logarithmically summable. Order the parents by height, A<=B, and allow either sign of their determinant. For fixed primitive a of height A, all integer b with a specified determinant +/-1 form a translate b0+Z a, so their heights form an arithmetic progression of step A. Restricting to B>=A gives sum B^(-2) <= C/A^2, uniformly in the translate (at most one B in each interval [jA,(j+1)A)). There are O(A) nonnegative a of height A, hence the total sum of (A B)^(-2) over all parent pairs is O(sum_{A>=1} A^(-3))=O(1). The tail over pairs with smaller parent height >=K is O(K^(-2)). This summability is independent of the maximum fan size. It may be combined with a level count in the adapted wedge boxes, rather than charging the full number of terminal rays as in the previous coarse nonparabolic enumeration. That combination has not been proved here.

## Narrow exclusive coordinates at a switch

Consider a constant-support unary run r_j=a+j b, j=0,...,L, with support J and fixed parent b of support K incomparable with J. Suppose its next mediant r_(L+1) is active minimal and has support K (the update switches sides). Then every row in J minus K satisfies
    0 < (r_L)_i < -b_i,
since it is positive at r_L and negative at r_L+b. Every row in K minus J satisfies
    -b_i < (r_L)_i < 0.
The inequalities are strict in the generic regime. Therefore all exclusive row coordinates of the terminal ray are confined to intervals with lengths the corresponding fixed-parent coordinates. In aggregate, the positive exclusive mass of r_L is < beta=sum_{i in J,b_i<0}(-b_i), and its negative mass on K minus J is < alpha=sum_{i outside J,b_i>0}b_i. This is an extra thinness constraint at every pure support-side switch, even when the chain weights themselves do not satisfy the single-full-run thin interval. A split to a third support imposes the same constraints on each individual sign-changing row, but not necessarily on the entire exclusive mass.

For k=4 the extreme insertion tree is a path. Any nonterminal mediant whose support differs from both parents consumes at least one of the three remaining sign-change events in the discarded child; the continuing occupied child needs at least two. Hence there is at most one such nonterminal split. Between splits the path retains just two endpoint support sets, alternating update sides; the switch constraints above apply. A possible final support split need not continue. This is a more precise target for the next cubic/path argument than treating all runs as unrelated. Still unresolved: combine wedge/transition narrowness with the prescribed-deficit equation for a uniform power saving, or exclude the repeated rational linear factor of full multirun leading forms.
