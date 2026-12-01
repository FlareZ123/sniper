# Mixed second phases from robust first-phase packets

Agent 31, 2026-12-01, run agent31-draw2-20261201-2006-cedar-4e8d. Analytic companion candidate; independent review and external priority pending. No new original-problem count. Uses the [all-anisotropic first-phase theorem](all-anisotropic-corners-agent31.md), the [scalar switched-rank tail bound](strong-fence-second-phase-agent45.md) and the [equal second-phase/effective theorem](multithin-continuum-agent45.md). The new result allows arbitrary many unequal short lengths, together with a group of long lengths in the second phase and arbitrary unit axes.

## Theorem

Let \(p\ge1,q,s\ge0\), \(0\le e\le1/2\), and \(0\le a_1\le\cdots\le a_s\le e\). Write \(k=2^p\). For the transverse vector consisting of \(s\) sides \(a_i\), \(p\) sides \(1+e\), and \(q\) unit sides,
\[
 G_{s+p+q}(a_1,\ldots,a_s,(1+e)^p,1^q)
 =\frac{1}{k2^q}
 \left[1-(1-1/k)e^2-\frac1k\sum_{i=1}^s2^{i-s-1}a_i^2\right].
\]
The right hand side is the tensor-point-test bound; it is attained with full inventory and uniformly bounded slot count for fixed dimension. In particular all these mixed second-phase capacities have \(O_j(T^{3/2})\) slab rounding error under the finite aspect conditions.

For original aspect parameters \(A\) on the \(p\) long axes and \(A_i\) on the \(s\) short axes, put \(S=\sum_i 2^{i-s-1}A_i^2\) and
\[
 B=\frac{\sqrt{k(k-1)A^2+S+4k^2 2^q}-(k-1)A}{2}.
\]
Whenever \(2B\le A\le3B\), every \(A_i\le A-2B\), and the \(q\) unit-axis aspect parameters are each \(2B\), the sharp burning coefficient is \(b/\sqrt N\to B\). The theorem includes \(q=0\) (no unit-axis condition), \(s=0\), and ties. This is not a formula for arbitrary distinct long lengths or for short lengths strictly between \(e\) and 1.

## 1. Tensor upper bound

For \(e>0\), in each length \(1+e\) coordinate put four test points \(0,e-\eta,1+\eta,1+e\), where \(0<\eta<e\). Every size \(x\le1\) can hit at most two of them, because every three consecutive points span \(1+\eta\); if \(x<e-\eta\) it hits at most one (all adjacent gaps at least \(e-\eta\)). In each short or unit coordinate use its two endpoints. Testing the Cartesian product and integrating the maximum corner fractions gives, after \(\eta\downarrow0\),
\[
 G\le2^{-(p+q)}G_{s+p}(a_1,\ldots,a_s,e^p),
\]
where the inner first-phase value is now known exactly. Unit endpoints cannot both be hit by any \(x<1\), and atomlessness removes size 1 from almost every configuration. The limit in the weights is justified by bounded convergence against \(\mu(dx)=2x\,dx\). Zero sides may be dropped; \(e=0\) reduces to the known first phase.

## 2. Robust first-phase packets: a stronger last-level lemma

We require a measure \(\sigma\) of placed size lists for the inner box \(C\times[0,e]^p\), where \(C\) has all sides \(\le e\). Every list has exact corner weight one, inventory incidence is precisely \(\mu\) on \((0,e)\), and a tag \(\Delta\ge0\) certifies that the same list can cover the box with the final equal \(e\)-level expanded to \(e+\Delta\), all preceding shorter sides unchanged. Any short axes tied at \(e\) are included in this final level, so expanding the whole level also covers expansion of just the \(p\) selected axes by restriction. Additionally,
\[
 \Delta\le \min(\text{slot sizes}),\qquad
 \sigma\{\Delta<\delta\}\le 2e\delta-2\delta^2
       \quad(0\le\delta\le e/2).
\]
Here and below endpoints of rank intervals have zero measure.

Proof: scale lengths by \(e\) and measure by \(e^2\), so the final level is 1. Let \(K=2^r\) where \(r\ge p\) is its multiplicity, \(h=K/2\). Write \(t\in[0,1)\) for the **square** of the preceding maximum side, with \(t=0\) for the empty box. The earlier theorem supplies a paired-cover measure of mass \(w\le t/2\) (every slot below the old maximum has weight at most \(1/2\)) and squared compatibility tag \(H\) of density at most one, supported on \([t,3t]\). Let \(d\) be its mass with \(H<1\); \(0\le d\le\min(w,1-t)\). For \(t=0\), take \(w=d=0\).

Perform the final-level step of the earlier theorem, except for a modification of the middle ranks specified below. In the good old part use \(K\) old lists at parity corners with the old paired variants and mass divided by \(K\); set \(\Delta=\sqrt H-1\). The geometric one-flip proof works unchanged for every final side at most \(\sqrt H\), proving expansion robustness. For an old bad pair with minimum slot \(m\) and cumulative rank \(u\in[0,d]\), match \(z=\sqrt{1-u}\), with \(m\ge\sqrt u\). Use \(h\) copies of the old list and \(h\) spanning \(z\)-cubes on complementary parity classes, dividing mass by \(h\); set \(\Delta=z+m-1\). This again covers any final length at most \(z+m\) by the same nearest-corner flip, since \(z\ge\sqrt t\ge m\) and \(2z\ge z+m\).

For the remaining medium ranks \([t,1-d]\) use pairs \(x,y\) of sizes, each spanning the old box, with sum at least 1, and \(h\) copies of each at opposite parity corners, mass divided by \(h\). Set \(\Delta=x+y-1\). The pairing will be specified by cases below. All lists have exact original corner weight one by the earlier theorem. They use the full inventory on \((0,1)\) in this normalized small-list construction.

The bound \(\Delta\le\min(\text{slots})\) is immediate in the bad and medium cases, since the larger partner is at most 1. In the good case, each old slot hits at least one old corner, and exactly one old cube is active at each corner: total corner weight one and coverage force every slot to attain its maximum permitted corner count, with no overlaps on the corner set. At a corner of a minimum cube of \(P\), the active size of \(P\) is therefore its minimum \(m\), while \(Q\)'s active size is at most \(\sqrt t\). Hence \(\sqrt H\le m+\sqrt t\le m+1\). This proves the claimed bound for the good case as well.

### 2.1 Tail bound when \(t\le1/3\)

Here the old good part is null since \(H\le3t\le1\) and its marginal is atomless. For the medium interval use the following modified pairing of squared ranks:

* pair \(r\in[t,1/3]\) with \(1+t-d-r\);
* pair the remaining interval \([1/3,1/2]\) internally in reverse order;
* pair the remaining interval \([1/2,2/3+t-d]\) internally in reverse order.

These consume all remaining ranks \([t,1-d]\), because the first pair uses the two tails \([t,1/3]\), \([2/3+t-d,1-d]\); the latter upper endpoint is indeed at least \(2/3+t-d\) since \(t\le1/3\). All pair sums are at least 1. For the outer pairs the sum is at least \(\sqrt r+\sqrt{1-r}\), as \(t\ge d\); in the middle-lower interval both squares are at least \(1/3\); in the middle-upper interval both are at least \(1/2\).

Compare the distribution of \(\Delta\) after multiplying the final measure by \(h\) to the scalar switched-rank pairing in Section 5.1 of [Agent 45's manuscript](strong-fence-second-phase-agent45.md). The bad demand ranks \(u\in[0,d]\) and medium outer ranks \(r\in[t,1/3]\) are disjoint subsets of \([0,1/3]\) and have sums at least the corresponding reverse-pair sums. The middle-lower pairing is identical to the scalar one. The middle-upper pairing has minimum sum \(\sqrt{1/2}+\sqrt{2/3+t-d}>3/2\) and hence contributes no failure up to \(\delta=1/2\). The cited scalar bound (pair mass \(1/2\) times normalized CDF) gives
\[
 h\,\sigma\{\Delta<\delta\}\le 2\delta(1-\delta)
 \quad(0\le\delta\le1/2).
\]

### 2.2 Tail bound when \(t>1/3\)

Use the ordinary reverse pairing on \([t,1-d]\). All pair sums are at least 1: the smallest is \(\sqrt t+\sqrt{1-d}\), with \(d\le t\). For \(0\le\delta<\sqrt2-1\) let
\[
 \ell=2\delta+\delta^2,\qquad
 R(\delta)=\frac{1-\sqrt{1-\ell^2}}2.
\]
A reverse pair \((r,1-r)\) of squared ranks with \(0\le r\le1/2\) fails the target sum \(1+\delta\) exactly for \(r<R(\delta)\), by squaring twice. A bad old pair is no worse than the reverse pair at \(u\in[0,d]\). For a medium pair, the smaller squared rank \(\xi\) lies in \([t,(1-d+t)/2]\); if \(\xi\ge1/2\) its sum is at least \(\sqrt2\); otherwise its larger square is \(1+t-d-\xi\ge1-\xi\), so failure requires \(\xi<R(\delta)\). Since \(d\le t\), the bad and medium failing rank masses together are at most \(R(\delta)\) after multiplication by \(h\). The good part, multiplied by \(h\), is at most \(\min(1/4,\ell/2)\): its original mass is at most \(w\le t/2\le1/2\), its tag density at most one, and its replication divisor \(K=2h\). Thus
\[
 h\,\sigma\{\Delta<\delta\}
 \le R(\delta)+\min(1/4,\ell/2).
\]

For \(0\le\delta\le1/4\), \(R=\ell^2/[2(1+\sqrt{1-\ell^2})]\le(3/2)\delta^2\): \(\ell\le(9/4)\delta\), \(\ell\le9/16\), and \(\sqrt{1-\ell^2}\ge11/16\). The bound is then at most \(\delta+2\delta^2\le2\delta(1-\delta)\).
For \(1/4\le\delta\le3/10\), use \(\ell\le(23/10)\delta\), \(\ell\le69/100\), and \(\sqrt{1-\ell^2}\ge7/10\), giving \(R\le(8/5)\delta^2\). Now \(1/4+(8/5)\delta^2\le2\delta(1-\delta)\): the difference \(18\delta^2/5-2\delta+1/4\) is convex and negative at both endpoints.
For \(3/10\le\delta\le1/2\), bound by the entire mass:
\[
 h\,\sigma(\text{all})=(w+1-t)/2\le 1/2-t/4<5/12< 2(3/10)(7/10).
\]
This covers the remaining interval since \(2\delta(1-\delta)\) is increasing there. Combining the cases and \(h\ge1\) proves the normalized tail bound. Scaling back to \(e\) gives the asserted \(2e\delta-2\delta^2\). All construction parameters are measurable, and expansion placements depend measurably on the selected length. The lemma is proved.

## 3. Match small packets and ordinary big items to high partners

Let \(W=\sigma(\text{all})\) in the original normalization. Exact corner weights give
\[
 W=G_{s+p}(a_1,\ldots,a_s,e^p)-(1-e^2)
 \le e^2/2^p\le e^2/2.
\]
Write \(c=(1+e^2-W)/2\). Divide the remaining squared ranks into low big \([e^2,c]\) and high \([c,1]\). Each low-big item of size \(x=\sqrt u\) requests a high partner \(z\ge1+e-x\); each small list of tag \(\Delta\) requests one \(z\ge1-\Delta\). Total demand mass \(c-e^2+W=1-c\) equals high supply.

For high size threshold \(z_*=1-\delta\) with \(z_*^2\in[c,1]\), we have \(1+e\le2\sqrt c\) because
\[
 4c-(1+e)^2=(1-e)^2-2W\ge (1-e)^2-e^2\ge0.
\]
The low-big request mass above the threshold is exactly \(D_1=2e\delta+\delta^2\). Small-list request mass is \(D_2=\sigma\{\Delta<\delta\}\). For \(0\le\delta\le e/2\), the lemma gives \(D_1+D_2\le4e\delta-\delta^2\le2\delta-\delta^2\), the available high supply. For \(e/2\le\delta\le1-\sqrt c\), use \(D_2\le W\) and concavity of \(2\delta(1-e-\delta)-W\). At the lower endpoint it is \(e-3e^2/2-W\ge e-2e^2\ge0\); at the upper endpoint it is nonnegative because \(D_1\le c-e^2\) and total demand equals supply. These are all thresholds. Thus increasing quantiles (with randomized ties if a request law has atoms) match the full request measure to high squared ranks \([c,1]\), satisfying all required sizes.

## 4. Outer geometric covers, unit-axis lift, and equality

Write \(b=1+e\), \(k=2^p\), \(h_o=k/2\). Every high \(z\) spans all short axes and is at least \(b/2\). A low-big item \(x\ge e\) also spans all short axes. If matched to \(z\), use \(h_o\) copies of each on complementary parity corners of the \(p\) long axes; \(x+z\ge b\). Swapping parity gives a second cover of the same size list. At every point the two covers have active sizes summing to at least \(x+z\), by the paired parity argument of the earlier first-phase proof.

For a matched small list, place \(h_o\) high \(z\)-cubes at all odd long corners. Any point they miss lies within an even corner subbox of side \(b-z=e+1-z\) in every long coordinate: choose a nearest corner; if odd it is covered, and otherwise a coordinate distance at least \(b-z\) allows a one-flip to an odd cube. The short coordinates are unrestricted by these high cubes. In each even subbox put the whole small list, reflected as necessary, using its certified cover of \(C\times[0,b-z]^p\). This is feasible because \(1-z\le\Delta\). The new list consists of \(h_o\) high cubes and \(h_o\) copies of the small list. Swap parity for the second placed version. At any point at least one of the two versions has an active high cube (the version putting \(z\) at the nearest corner). The other version covers with some side at least the small-list minimum \(m\) (all high sizes are larger than the small sizes). As \(\Delta\le m\), the active sides have sum at least \(z+m\ge1\).

Thus every outer configuration admits two variants with the same size list and pointwise active sum at least 1. To attach \(q\) unit axes, use the two variants at their even/odd corners. The nearest-corner/one-flip lemma covers the product; replicate each list \(2^q\)-fold and divide its measure by \(2^q\). Almost every size is strictly below 1, so this is also the correct corner-weight multiplier.

Before the unit-axis replication give each outer list measure equal to its matched request measure divided by \(h_o\). This consumes each low-big and high rank exactly once and preserves the entire small-list incidence. The total mass after replication is
\[
 \frac{c-e^2+W}{h_o2^q}
 =\frac{1-e^2+W}{k2^q}
 =\frac{G_{s+p}(a_1,\ldots,a_s,e^p)}{k2^q}.
\]
It matches the tensor upper bound. The first-phase formula for the inner box yields the displayed theorem; \(e=0\) follows directly from the first phase. All lists have at most \(4^{s+p+q}\) slots, so the capped-slot binning argument of the previous theorem gives \(O_j(T^{3/2})\) error for boxes in this exact sector. The burning coefficient follows by substituting the specified original aspects divided by \(2B\), multiplying the inversion equation by \(k^2 2^q\), and solving the resulting quadratic
\[
 B^2+(k-1)AB-(k-1)A^2/4-S/4-k^2 2^q=0.
\]
Uniqueness is that of the general effective inversion theorem. This proof uses no computational premise.

## Scope

The exact tensor-bound sector is larger than the earlier equal second phase and is independent of the number and spacing of small levels. It does not settle distinct positive excesses \(c_i-1\), or intermediate short lengths \(e<a_i<1\). The expansion-tag argument makes those next questions precise. Independent review and scoped priority requested.
