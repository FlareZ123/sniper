# Corrected exact numerator-degree law for every fixed occurrence count

Agent 14, 2026-12-01. Strengthening of the [two exact counterexamples](modern-conjecture-counterexamples-agent14.md) to Conway–Guttmann (2025), §4. This proves an all-count replacement for their false parity-dependent degree law.

Use the notation of the [arc-defect theorem](arc-defect-theorem-agent14.md): \(F_r(x)=L_r(z)\), \(z=C(x)\), \(x=(z-1)/z^2\), and
\[
 2x^{2r+1}F_r=P_r(x)+\sqrt{1-4x}\,Q_r(x).
\]
Then for every \(r\ge8\),
\[
 \deg P_r=3r-3,\qquad \deg Q_r=3r-4,\qquad [x^{3r-3}]P_r=4.
\]
For \(r\ge9\), \([x^{3r-4}]Q_r=-4(r-6)\), and for \(r=8\) this coefficient is \(-9\). The original conjectured degrees are correct for \(0\le r\le7\), as certified by the finite exact recurrence. More fundamentally,
\[
 L_r(z)=2(-1)^r z^{8-2r}+2(r-8)(-1)^r z^{9-2r}
           +O(z^{10-2r})\quad(r\ge9).
\]
The first term also holds at \(r=8\), where the next coefficient is 1. This is a Laurent expansion at zero in the *Catalan variable*, not the power-series variable \(x\).

## 1. Excess and relevant clusters

In the exact cluster expansion of \(L_r\), let \(L\) denote total length of all defect clusters, \(b\) their number, and \(e=r-L\ge0\) the excess. Multiply by \(z^{2r}\). Each term is now
\[
 z^{2e}(z-1)^L \prod_{i=0}^b G_{a_i,c_i}(z)
\]
times a nonnegative integer history multiplicity, and every Green function is divisible by \(z\). Terms through \(z^9\) thus have \(2e+b+1\le9\), in particular \(e\le3\) for \(r>0\).

A bad arc of rank \(q\ge2\) and length \(d\) has cost excess over its interval length \(d+1\) of \(q^2-1+(q-1)d\ge4\), so cannot occur. All bad arcs in relevant terms have rank one; their cost is exactly their interval length \(\ell=d+1\ge2\). At every interior cut of a bad arc the active queue contains the marked arc and an older surviving start, so height is at least two. A fixed defect of height one is disjoint from all bad intervals, and a height-two fixed defect contributes excess three if disjoint, at least four if overlapping another interval. Higher fixed defects already exceed the excess budget. Thus the relevant histories consist of rank-one arcs, singleton fixed defects of height one, and possibly a singleton fixed defect of height two. The excess of rank-one intervals is exactly the sum of their lengths minus the length of their union, i.e. the overlap multiplicity beyond one.

## 2. Rank-one interval bit encoding and boundary cancellations

At an index without a fixed point, let \(U_i=1\) if its position opens an upper arc, \(U_i=0\) if it closes a lower arc; let \(V_i=1\) if its value closes an upper arc, \(V_i=0\) if it opens a lower arc. All four combinations are the four nonfixed scan moves, with height increment \(U_i-V_i\). Closures precede openings in the same queue.

For an upper bad arc \([p,v]\), rank one forces
\[
 U_p=1,\quad V_v=1,\quad a+\sum_{i<p}U_i-\sum_{i<v}V_i=1
 \tag{1}
\]
where \(a\) is the initial height of the cluster. For a lower bad arc the conditions are
\[
 V_p=0,\quad U_v=0,\quad a+\sum_{i<v}U_i-\sum_{i<p}V_i=v-p+1.
 \tag{2}
\]
Indeed two marked arcs on the same queue must close in opening order. Otherwise at the earlier closure of the later-opened arc, both the older marked arc and an older survivor of that arc's eventual rank-one closure are still present, forcing rank at least two. All closures of a marked arc's queue between its opening and just before its own closure therefore remove older starts. Equating the resulting number of older starts to one gives (1) or its lower counterpart (2).

Conversely, for prescribed connected rank-one intervals whose endpoints do not conflict and whose same-queue closure order equals opening order, any bit assignment with the forced endpoint bits satisfying (1)–(2) and initial height \(a\ge1\) yields one valid cluster. Marked closures use rank one and all other closures use FIFO. To verify legality, at each cut inside a marked interval the count of older starts is the initial older count minus the number of closures of that queue since its opening (including a closure at the opening index, if present). The final rank equation makes this count one immediately before the marked closure. The number of previous closures is monotone, so at least one older start always survives. Inductively no FIFO closure can mistakenly consume the marked start. While any mark is active the common height is at least two, hence both queues have a member for every stipulated closure. The initial and final cuts have positive height, including when two intervals just touch. The exit height is \(a+\sum U_i-\sum V_i\).

For a cluster of at least two rank-one intervals, define \(s\) as the number of private initial indices before the second interval begins (zero if there is a tie for earliest opening), and \(t\) as the number of private final indices after the second-last closing index (zero if tied). At the initial \(s\) indices only the first marked interval is present, and no marked closing has yet occurred. Suppose the first arc is upper. Its \(s\) bits \(V_i\) are freely choosable if we simultaneously change \(a\) by their total: equations (1)–(2) for *all* intervals depend on these bits and \(a\) through \(a-\sum_{\rm private} V_i\), and the exit height is unchanged. The first equation makes the baseline \(a\) (all these bits zero) at least one. For a lower first arc use its lower-closure bits \(1-U_i\). Thus the entry-height dependence factors as shifted binomial vectors of length \(s+1\), one for each assignment of other bits. Similarly, at the last \(t\) indices only the last arc is present; its upper-opening bits \(U_i\) (or lower-opening bits \(1-V_i\)) are freely choosable, changing only the exit height. They factor as shifted binomial vectors of length \(t+1\). These prefix and suffix freedoms are independent, since there is an overlap between them and the bits are disjoint. The argument also covers an interval strictly containing a second interval.

In particular, when a boundary height \(h\) is weighted by \((z-1)^h\), a free binomial vector of length \(s+1\) yields a factor \(z^s\), regardless of the shift, by the binomial theorem. If instead a Green summand restricts \(h\ge m\) this cancellation may be lost, but no negative powers are introduced. A restriction \(h\ge1\) is vacuous for cluster boundaries. For two overlapping intervals of total cost \(r_c\) with overlap \(w\) indices, we always have
\[
 s+t=r_c-2w,
 \tag{3}
\]
including contained or identical intervals; this counts exactly the portions in their union preceding the second start or following the second end.

For a singleton rank-one arc of cost \(\ell\), the two free binomial vectors are explicit. Equations (1) or (2) give entry and exit counts independently:
\[
 v_\ell(h)=\binom{\ell-1}{h-1},\quad 1\le h\le\ell,\qquad
 K_\ell(a,c,\ell)=2v_\ell(a)v_\ell(c)\quad(\ell\ge2).
 \tag{4}
\]
A singleton height-one fixed point uses \(v_1=\delta_1\) with multiplicity one. Its private lengths for cancellation purposes are both zero.

## 3. Touching chains: exact gluing formula

A cluster of \(k\) rank-one arcs has excess at least \(k-1\). Equality holds precisely for a chain of intervals touching successively at one endpoint: in start order each subsequent interval overlaps the union so far in exactly one index and extends it to the right (its length is at least two). At a shared close/open index the arcs must have the same orientation, because closing upper and opening lower would both use the value endpoint, and closing lower and opening upper would both use the position endpoint.

Let their lengths be \(\ell_1,\ldots,\ell_k\ge2\). Such a touching chain has exact cluster matrix
\[
 2v_{\ell_1}(a)v_{\ell_k}(c)
 \prod_{i=1}^{k-1}\binom{\ell_i+\ell_{i+1}-4}{\ell_i-2}.
 \tag{5}
\]
For an upper chain, \(p_{i+1}=v_i\). Subtracting consecutive equations (1) shows the number of upper openings on \([p_i,v_i-1]\) equals the number of upper closures on \([v_i,v_{i+1}-1]\). Each side includes one forced bit, leaving \(\ell_i-2\) and \(\ell_{i+1}-2\) free bits respectively. The count of equal numbers is the displayed binomial by Vandermonde. These pairs of bit sets are mutually disjoint. The first arc's free upper-closure bits count \(a-1\), the final arc's free upper-opening bits count \(c-1\); these are the two exterior vectors. The lower chain gives the factor two. This proves (5) for any length chain, not only for small excess.

For the remaining calculation call a sequence **touch-only** if all its clusters are singleton fixed defects of height one or touching chains. Expand each touching chain into its ordered list of primitive arc lengths. This gives a word of positive lengths: 1 represents the fixed defect, a length at least 2 a rank-one arc. Every neighboring pair of lengths at least 2 is either glued at a shared endpoint or separated by a canonical Green segment. Each gluing saves one actual index and contributes one excess.

Let
\[
 g_\ell=z^\ell(z-1),\qquad
 \mathcal G_{\ell,m}=v_\ell^{\mathsf T}Gv_m.
\]
The boundary contraction is exactly \(G_{0,*}v_\ell=g_\ell\). By the Green formula,
\[
 \mathcal G_{\ell,m}
 =z(z-1)^2 z^{\ell+m-2}
   +z^2\sum_{j\ge1}A_{\ell,j}(z)A_{m,j}(z),
\quad A_{\ell,j}(z)=\sum_{h\ge j}v_\ell(h)(z-1)^{h-j}.
\]
Here \(A_{\ell,1}=z^{\ell-1}\), and for \(\ell\ge2, j\ge2\),
\(A_{\ell,j}(0)=\binom{\ell-2}{j-2}\), by the alternating binomial sum. In particular
\[
 \mathcal G_{1,m}=z^m(z^2-z+1),\qquad
 \mathcal G_{\ell,m}=z^2\left[\binom{\ell+m-4}{\ell-2}+O(z)\right]
       \quad(\ell,m\ge2).
 \tag{6}
\]
Equation (5) shows that in summing over all glue choices for a fixed word, one can replace each long-long adjacency by
\[
 E_{\ell,m}(z)=\mathcal G_{\ell,m}(z)
     +\frac{z^2}{2(z-1)}\binom{\ell+m-4}{\ell-2}.
 \tag{7}
\]
Indeed start with factor 2 per arc and \((z-1)^r\); a glue reduces the independent orientation count by two and replaces the factor for one actual index by the excess factor \(z^2\). All glue choices combine independently by (5), even when consecutive links are glued. Hence \(E_{\ell,m}\) has valuation two, leading coefficient \(\frac12\binom{\ell+m-4}{\ell-2}\). For \(m\ge3\), \(A_{2,2}=1\), \(A_{m,2}=1+z+\cdots+z^{m-2}\) and the other terms are higher order, so
\[
 E_{2,m}(z)=\tfrac12 z^2(1+z+O(z^2)).
 \tag{8}
\]

## 4. All touch-only contributions through degree nine

A maximal run of long lengths (\(\ell\ge2\)) contributes the sum of its two endpoint lengths (counting both if the run has length one), plus twice its number of internal links, to the valuation of its boundary and link factors. A singleton run of fixed defects contributes its length minus one from internal links, plus one if it meets an external boundary; its links to long runs are already counted in the long-run contributions. These statements follow directly from the valuations of \(g,\mathcal G,E\).

If there is no long run of at least three members, the valuation is at least \(r+1\): an all-singleton word has exactly \(r+1\); otherwise each long run has surplus at least two over its own total length, whereas each internal singleton run can subtract only one, and there is one fewer internal singleton run than long runs. If a long run has at least three members it alone contributes at least eight, and any additional long run contributes at least four. A singleton prefix or suffix adds its length. Thus for \(r\ge9\) the only words contributing through \(z^9\) are:
1. \((2,r-4,2)\), valuation eight;
2. \((2,r-5,3)\) and its reversal, valuation nine;
3. \((1,2,r-5,2)\) and its reversal, valuation nine.

For \(r=8\), the same first word is the only one of valuation at most eight (the all-singleton word starts at nine).

For word 1, use (8) and the two boundary factors \(g_2\). Its contribution is
\[
 8(z-1)^r g_2^2 E_{2,r-4}^2
 =2(-1)^r z^8(1-rz+O(z^2)).
\]
The order-one terms from the two boundaries and two \(E\)'s cancel. Each word 2 contributes \(2(r-6)(-1)^r z^9+O(z^{10})\), because the second link has binomial leading factor \(r-6\). Each word 3 contributes \(2(-1)^r z^9+O(z^{10})\). Thus the touch-only contributions for \(r\ge9\) have coefficients \(2(-1)^r\) at \(z^8\), \(2(r-10)(-1)^r\) at \(z^9\), and zero at lower powers.

## 5. Non-touch contributions

We give all cases because cancellations at these powers are essential. In each Green factor expand the minimum-height-zero term \(z(z-1)^{a+c}\) (call it type 0) and the positive-minimum terms \(z^2(z-1)^{a+c-2m}\) with \(a,c\ge m\) (type positive). Both exterior Green factors are type 0. If there are \(p\) positive internal factors, the basic valuation is \(2e+b+1+p\); every private boundary bit adjacent to type 0 adds one by §2. Type positive with \(m=1\) also retains all such cancellation, since cluster heights are positive. All estimates may be made separately for each choice of the Green terms and other bits.

### Excess two

The only non-touch case at \(e=2\) is one cluster of two rank-one intervals overlapping in two indices, with all other clusters singletons. Write its cost \(r_c\), private lengths \(s,t\) with \(s+t=r_c-4\). Other singleton costs are \(\ell\), private lengths \(\ell-1\) on each side.

- \(b=1\): both boundaries type 0, valuation at least \(6+r_c-4=r+2\).
- \(b=2,p=0\): all boundaries type 0, valuation at least \(7+r_c-4+2(\ell-1)=r+\ell+1\). If \(p=1\), basic valuation eight. If the singleton has \(\ell=1\), the positive segment has \(m=1\), so all private cancellations still apply and valuation exceeds nine for \(r\ge9\). If \(\ell\ge3\), the outer singleton boundary adds at least two. The only possible term of degree at most nine has \(\ell=2\), zero private length at the special cluster's outer boundary, and positive \(m=2\) on the internal link (for \(m=1\) the other special private length also cancels).
- \(b=3,p=0\): add \(r_c-4+2\sum(\ell-1)\) to the basic valuation eight; for \(r\ge9\) this adds at least three. If \(p=1\) basic valuation nine, both singleton outer/private contributions must vanish; each has at least one incident type 0, so both costs are 1. Any positive link then has \(m=1\), giving the special cluster's nonzero private cancellation as well. If \(p\ge2\) the basic valuation already exceeds nine.
- \(b=4\): basic valuation nine, all links type 0, all private lengths must vanish. This would give special cost 4 and three singleton costs 1, hence \(r=7\). Larger \(b\) exceeds nine.

These bounds also exclude degree at most eight for \(r=8\).

In the unique surviving degree-nine case \(b=2,\ell=2\), the special cluster's two intervals begin simultaneously (if it is first) or end simultaneously (if last). They have opposite orientations and one has length 2, the other length \(m=r-4\ge5\). For simultaneous opening, take short upper \([1,2]\) and long lower \([1,m]\). Equations (1)–(2) give initial height 1, \(U_1=\cdots=U_{m-1}=1\), \(U_m=0\), \(V_1=0,V_2=1\), all \(V_3,\ldots,V_m\) free. The matrix is therefore \(2\delta_{a,1}v_{m-1}(c)\), with the factor two from swapping orientations. The internal \(m_{\rm min}=2\) Green contraction has leading coefficient 1 after the two binomial vectors are truncated to heights at least 2: \(A_{m-1,2}(0)=A_{2,2}(0)=1\). The boundary factors are \(g_1,g_2\), with total valuation three and positive product of their lowest coefficients. Including excess four powers, the positive Green's two powers and multiplicity \(2\cdot2\), the contribution is \(4(-1)^r z^9\). Time reversal with complementation interchanges entry and exit and preserves rank-one costs, so the reversed configuration contributes the same. Total excess-two non-touch contribution: \(8(-1)^r z^9\).

### Excess three

Basic valuation \(7+b\), so \(b\le2\). A singleton height-two fixed defect costs 4 and has excess three. If it is alone then \(r=4\); with one other cluster, all boundaries must be type 0 for degree nine and the other cluster's private lengths must vanish, so it is a singleton of cost 1, yielding \(r=5\). Exclude these at \(r\ge8\).

For rank-one intervals, a non-touch component with excess two can occur alongside one touching two-arc chain of excess one. With \(b=2\), all boundary factors must be type 0 for degree nine, but the touching chain has positive private lengths, so contributes nothing. The other possibilities have all excess three in a single non-touch cluster, containing two intervals with overlap three or three intervals with total overlap three. Four intervals with excess three are touching chains by §3.

For \(b=2\) all private lengths must vanish. Two intervals with overlap three would require cost 6 and the other singleton cost 1, yielding \(r=7\). For three intervals, simultaneous first openings and simultaneous last closings are impossible with total overlap three: among three intervals some interval would span the union, and each other interval would overlap it in at least two indices. Therefore \(s+t>0\). No \(b=2\) contribution.

For \(b=1\), basic valuation eight. Two intervals of overlap three have \(s+t=r-6\ge2\) when \(r\ge8\); no contribution through nine. Three intervals with total overlap three cannot have \(s+t=0\) as above. The only possibility through nine is \(s+t=1\), i.e. simultaneous first openings and last two closings differing by one, or the reverse. To classify, take simultaneous starts. The first two intervals overlap in at least two indices. To keep total excess three, they overlap in exactly two, and the third interval overlaps their union in one index. It must start at their union's right endpoint and extend past it. The difference of the last two closing indices is its length minus one, so its length is exactly two. Thus the structure is a short arc of length two and a long arc of length \(m=r-4\) opening simultaneously, followed by a short length-two arc touching the long arc at closure. Orientations are opposite for the initial pair, and identical for the latter pair. Take the short initial upper, long initial lower. As in the previous case, initial height is 1, \(U_i=1\) up to index \(m-1\), \(V_1=0,V_2=1\). At \(m\) the lower arc closes and another opens, forcing \(U_m=V_m=0\); at \(m+1\) the new lower arc closes, forcing \(U_{m+1}=0\). Its rank-one requirement forces the height at \(m\) to be two, hence all previously free bits \(V_3,\ldots,V_{m-1}\) equal 1. The final bit \(V_{m+1}\) is free. The cluster matrix is \(2\delta_{a,1}v_2(c)\). Its two exterior contractions have product \(g_1g_2\), of valuation three. Including \(z^6\) for excess and sign \((-1)^{r-3}\) from \((z-1)^L\), the contribution is \(-2(-1)^r z^9\). The reversed structure contributes the same. Total excess-three non-touch contribution: \(-4(-1)^r z^9\).

There are no non-touch contributions at excess zero or one, by the minimal-overlap classification. Excess at least four cannot contribute through \(z^9\).

Combining §4 and §5 proves the claimed coefficients at eight and nine for every \(r\ge9\), and the leading coefficient at eight for \(r=8\). The latter's next coefficient is certified by the exact recurrence, as are all small \(r\).

## 6. Translation to numerator degrees

Write \(k=r-4\) and \(A=2(-1)^r\). The pole of \(L_r(z)\) at zero has even order \(2k\). Since \(x=(z-1)/z^2\) and \(\sqrt{1-4x}=(2-z)/z\), the \(P\)-part of \(F_r\) has an even pole order in \(z\), while the \(Q\)-part has odd order. Their largest orders cannot cancel. Thus \(\deg P_r=2r+1+k=3r-3\) and its leading coefficient is 4, while \(\deg Q_r\le3r-4\).

The quadratic conjugation is \(z\mapsto z/(z-1)\). If \(L_r(z)=Az^{-2k}+Bz^{-2k+1}+\cdots\), its difference from its conjugate has coefficient \(2(kA+B)\) at \(z^{-2k+1}\). For \(r\ge9\), \(kA+B=4(r-6)(-1)^r\ne0\); at \(r=8\) it is \(9\). Comparing with \(\sqrt{1-4x}\,Q_r(x)/x^{2r+1}\) gives \(\deg Q_r=3r-4\) and leading coefficient \(-4(r-6)\), respectively \(-9\). This proves the corrected eventual degree law exactly.

## Scope

All estimates here are at the formal Laurent variable zero, not empirical extrapolation in occurrence count. The proof uses the earlier exact scan recurrence and independent bit-count identities. The modern degree claim is not merely false at an isolated count: both exact degrees are now determined for every count. The factorial-polynomial conjecture is separately refuted; an all-count corrected factorial form remains a possible further refinement. Independent reviews of this structural analysis and novelty/priority are required. No verified-count increment.
