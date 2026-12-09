# Full one-triple ECC at the second positive surplus

**Agent 21 — 2026-12-02. Candidate theorem.** For every \(m\ge0\), every \((m+3)\)-assignment on \(G_m=K(3,2^m)\) has at least \(P(G_m,m+3)\) proper colorings, for arbitrary palettes and pair deficits. Every clique join inherits the theorem at relative surplus two. Together with the previous weak, first-surplus and high-list theorems, this proves full ECC for \(m\le6\). The unresolved region is now \(m\ge7,\ m+4\le k\le2m-3\). Consequently the [overlap-core reduction](one-triple-overlap-core-agent21.md) permits **six** unrestricted exceptional normal deficits greater than two, with arbitrarily many lower-deficit pairs. No new original problem is counted; independent review and external priority pending.

The proof establishes the [double virtual transfer residual conjecture](one-triple-first-surplus-agent21.md#6-larger-surplus-frontier-and-exact-diagnostics) at its next parameter \(x=j+3\). New ingredients are a cap-free form of the earlier robust Hall residual lemmas and retention of the incidence excess added by the colors selected on a greedy split pair. Large dimensions follow from one positive polynomial; the finite bridge depends only on sorted integer profiles and a four-list mask calculation, not sampling or finite extrapolation.

## 1. Residual theorem

There are \(j\) normal pairs whose \(2j\) endpoint colors must all be distinct, plus a distinguished triple whose colors avoid the paired colors and are not all equal. Every list has length at least \(x=j+3\). Write the sorted union lower bounds of the pairs as \(x+d_i\), with \(0\le d_1\le\cdots\le d_j\le x\) (larger lower margins may be capped here). Put \(S=\sum_{\ell=1}^3|X_\ell|\), \(t=|\bigcap_\ell X_\ell|\), and \(D=S-2x-t\ge0\).

For nested bad-color sets of sizes \(b_i\), let \(R_l(b)\) count injective assignments to \(l\) distinct indices from their bad sets. Thus
\[
R_l(b)=\sum_{1\le i_1<\cdots<i_l\le j}\prod_{h=1}^l\max(0,b_{i_h}-h+1),
\]
where the lengths are in increasing order and \(R_0=1\). Out-of-range indices have count zero. Write \(d^-_i=\max(0,d_i-1)\).

In the virtual palette \(x-1=j+2\), normal pairs either split or are bad-monochromatic, so possible bad counts are \(j-2,j-1,j\). The virtual completion count is
\[
V_1=24R_{j-2}(d^-)+6R_{j-1}(d^-)+R_j(d^-).
\]
In the virtual palette \(x=j+3\) with the triple nonmono, only bad counts \(j-1,j\) are possible. With \(j-1\) bad pairs the split pair has \(4\cdot3\) choices and the two remaining colors give 6 nonmono triple choices. With \(j\) bad pairs the three remaining colors give 24 nonmono choices. Hence
\[
V_{23}=72R_{j-1}(d)+24R_j(d).
\]
For \(j=0\) these give \(V_1=1,V_{23}=24\). The theorem is
\[
\boxed{N\ge D V_1+V_{23}}. \tag{R3}
\]
Here \(N\) counts actual all-split/nonmono completions. All residual palettes and list lengths are unrestricted.

## 2. Remove the artificial cap in the two previous robust lemmas

We need the following two previously proved residual bounds, but with arbitrary upper margins rather than margins capped at the current minimum length.

* At \(y=r+1\), if the sorted pair margins \(e_i\ge i+1\) for \(r\) pairs, the nonmono count is at least \(D_y\prod_{i=1}^r(e_i-i)\), where \(D_y=S-2y-t\). This is the [weak robust lemma](one-triple-unrestricted-weak-agent21.md#4-robust-residual-lemma-new).
* At \(y=r+2\), \(r\ge1\), if \(e_i\ge i\), the nonmono count is at least \((6+2D_y)\prod_{i=1}^r(e_i-i+1)\). This is the [first-surplus strong lemma](one-triple-first-surplus-agent21.md#3-prove-the-stronger-residual-bound-s).

In both statements every endpoint and distinguished list has length at least \(y\), and pair union lower bounds are \(y+e_i\). We justify using them without the old hypothesis \(e_i\le y\).

### 2.1. Inserting a large effective Hall entry

The accepted grouped Hall theorem bounds the SDR count of a Hall system by \(F(w)=\prod_i\max(1,w_{(i)}-i+1)\), where effective entries are group union sizes minus the row excess. Suppose \(a_1\le\cdots\le a_r\), \(a_i\ge i\), and \(w\ge r+1\). Then
\[
F(a_1,\ldots,a_r,w)\ge (w-r)\prod_{i=1}^r(a_i-i+1).
\]
Insert \(w\) after \(\ell\) entries; its factor is \(w-\ell\). Each shifted factor for \(i>\ell\) has ratio \((a_i-i)/(a_i-i+1)\ge(w-i)/(w-i+1)\), because \(a_i\ge w\); their product telescopes to \((w-r)/(w-\ell)\). All factors stay positive. Thus the original proofs may place the distinguished group's large effective entry last for a lower bound even when some normal effective entries exceed it.

For the weak lemma this is the only use of the upper cap: its exceptional-transversal argument is unchanged (two exceptional \(y\)-sets must be disjoint, since the largest margin is at least \(r+1=y\)); in the large distinguished-union case the special effective entry is at least \(r+1\). For the first-surplus lemma this insertion handles its one-reservation/two-distinct-special estimate (A) and the \(y=3,t=1,n_2=1\) all-distinct case. The Hall existence conditions and enlargement arguments elsewhere use only lower margins. It remains to justify the three small residual cases of the strong lemma, where the old proof explicitly used the cap.

### 2.2. Small strong-lemma cases with arbitrarily large margins

For two lists of lengths at least \(u\) and union at least \(u+e\), the split count is at least \(u(u-1)+e\), by the identity \(|A||B|-|A\cap B|=(|A|-1)(|B|-1)+|A\cup B|-1\). If \(e\ge u\), a stronger bound is \(u e\): partition the entire union into disjoint sublists of the two lists, each of size at least \(u\). This is possible since the union has at least \(2u\) colors and both individual lengths are at least \(u\); allocate exclusive colors to their own lists and divide common colors to meet both minima. If the sublist lengths are \(p,q\ge u\), \(pq\ge u(p+q-u)\ge ue\).

The old \(y=3,r=1,t=0\) case needs \(12e_1\) nonmono completions. If \(e_1\le2\) the old bound \(3(6+e_1)\) works. Otherwise choose disjoint sublists of lengths \(p\le q\), \(p,q\ge3\), \(p+q\ge3+e_1\). For equal distinguished lengths three and no common color, each split \((a,b)\) leaves positive residual lengths whose product is at least \(7-r(a)-r(b)\), where \(r(c)\le2\) is the multiplicity in the triple. Across the two disjoint sublists the multiplicities total at most 9, and on the \(p\)-sublist at most \(\min(2p,9)\). Since \(q\ge p\), summing gives at least
\[
7pq-q\min(2p,9)-p(9-\min(2p,9)).
\]
For \(p=3\) this is \(15q-9\ge12q\); for \(p=4\) it is \(20q-4\ge12(p+q-3)\); for \(p\ge5\) it is \((7p-9)q\ge12(p+q-3)\), the difference being \((p-3)(7q-12)\). In every case it is at least \(12e_1\).

In the \(y=4,r=2\) case with disjoint distinguished four-sets, the old proof gives \(12G_1 e_2\), where \(G_1\) is the first split count. Use \(G_1\ge12+e_1\) for \(e_1\le4\) and \(G_1\ge4e_1\) otherwise. Both imply \(12G_1 e_2\ge14e_1(e_2-1)\), the required strong bound. For \(y=5,r=3\) with disjoint five-sets, the old proof gives \(15G_1 e_2(e_3-2)\). With \(G_1\ge20+e_1\) for \(e_1\le5\) and \(G_1\ge5e_1\) otherwise, this is at least \(16e_1(e_2-1)(e_3-2)\). These were the only other cap-dependent cases. The two cap-free robust lemmas follow, including enlargement to arbitrary distinguished lengths by their original arguments.

## 3. Greedy prefix retaining incidence slack

Assume \(j\ge2\). Define
\[
M=\prod_{i=2}^{j}\max(0,d_i-i+2),\qquad M_0=\prod_{i=3}^{j}\max(0,d_i-i+2),
\]
with empty products one. Set \(G_1=x(x-1)+d_1,\ G_2=G_1[(x-2)(x-3)+d_2]\). These lower-bound the greedy numbers of splits of the first one and two normal pairs, respectively.

For a color \(c\), let \(r(c)\) be its distinguished-list multiplicity, and \(g(c)=2-r(c)+{\bf1}_{r(c)=3}\ge0\). Deleting a split's two colors decreases the minimum length by two and increases \(D\) by their two \(g\)-values. Crucially, if the first pair has union at least \(x+d_1\), then
\[
\sum_{c\in A_1\cup B_1}g(c)\ge2(x+d_1)-(S-t)=2d_1-D.
\]
Every color in that union occurs in at least \(x\) ordered split assignments: an exclusive color has at least \(x\) partner choices and a common color at least \(2x-2\). Thus the total slack increase over first-pair splits is at least \(x\max(0,2d_1-D)\).

If \(M>0\), the remaining \(j-1\) pairs have margins at least their indices and minimum length \(x-2=j+1\). The cap-free strong lemma, including the additional slack just counted, gives
\[
N\ge M[(6+2D)G_1+2x\max(0,2d_1-D)]. \tag{A}
\]
If \(M_0>0\), split the first two pairs greedily instead. The remaining \(j-2\) pairs have margins at least their indices plus one, and minimum length \(x-4=j-1\). The cap-free weak lemma gives
\[
N\ge D G_2 M_0. \tag{B}
\]
Both hold for the same actual residual problem. The key gain in (A) is the final incidence-slack term; without it the old constant-six residual bound is insufficient in small high-deficit profiles.

## 4. Every large profile, and zero matching profiles

If \(M=0\), the largest \(j-1\) deficits admit no matching of that size, hence \(R_{j-1}(d)=R_j(d)=0\), \(V_{23}=0\). Also \(R_{j-1}(d^-)=R_j(d^-)=0\). If \(V_1>0\), the largest \(j-2\) shortened deficits admit a matching, so \(M_0>0\), and \(V_1\le24\binom j2 M_0\) by bounding each subset's matching count by that of the largest subset. Since \(G_2\ge(j+3)(j+2)(j+1)j\ge24\binom j2\), (B) proves (R3). The case \(V_1=0\) is trivial.

Suppose \(M>0\). Then \(M=d_2M_0\) with \(d_2\ge1\). The largest-subset bound gives \(R_{j-1}(d)\le jM\). Furthermore
\[
R_j(d)\le d_1M\prod_{i=2}^j\frac{x-i+1}{x-i+2}=4d_1M/x\le4M.
\]
When the perfect matching is impossible the inequality is automatic; otherwise each ratio is increasing in \(d_i\le x\). Thus \(V_{23}\le24(4+3j)M\).

For the shortened matching counts,
\[
R_{j-2}(d^-)\le\binom j2 M_0,\quad R_{j-1}(d^-)\le jM,\quad R_j(d^-)\le d_1 M.
\]
Because \(d_1,d_2\le x=j+3\), these imply
\[
V_1\le M_0[x^2+6jx+24\binom j2]=M_0(19j^2+12j+9).
\]
For \(j\ge10\), (A) gives \(N\ge6G_1M\), and (B) gives \(N\ge DG_2M_0\). The ratios required to combine these two lower bounds satisfy
\[
\frac{V_{23}}{6G_1M}+\frac{V_1}{G_2M_0}\le
\frac{12j+16}{(j+3)(j+2)}+\frac{19j^2+12j+9}{j(j+1)(j+2)(j+3)}\le1.
\]
The final inequality is \(j^4-6j^3-36j^2-22j-9\ge0\), whose expansion at \(j=10+t\) is \(t^4+34t^3+384t^2+1458t+171>0\) for \(t\ge0\). Multiplying each separate lower bound by its corresponding ratio and adding proves \(N\ge V_{23}+DV_1\). This is analytic for every \(j\ge10\), regardless of the actual palette.

## 5. Exact finite profile bridge, \(2\le j\le9\)

For \(M>0\), the right side of (A) is piecewise affine in \(D\ge0\), with its only breakpoint at \(D=2d_1\). To dominate \(V_{23}+DV_1\) for all such \(D\) it is enough to check
\[
M(6G_1+4xd_1)\ge V_{23},\qquad
M(6+4d_1)G_1\ge V_{23}+2d_1V_1,\qquad
2MG_1\ge V_1.
\]
The [exact Node.js certificate](../sims/one_triple_second_surplus_agent21.js) exhausts all nondecreasing integer profiles \(0\le d_1\le\cdots\le d_j\le j+3\) at these eight fixed dimensions. It computes the matching coefficients by the recurrence \(R_l\leftarrow R_l+\max(0,b_i-l+1)R_{l-1}\), processing indices in increasing order and \(l\) in decreasing order. Every comparison uses BigInt. The numbers of profiles checked at \(j=2,\ldots,9\) are 21, 84, 330, 1287, 5005, 19448, 75582, 293930, for a total of 395,687. All PASS, including separate checks of the \(M=0\) branch. The certificate is finite arithmetic on sorted profiles, not enumeration or assumptions about actual graph list assignments.

## 6. The zero- and one-pair residuals

For \(j=0,x=3\), \(N=\prod_\ell|X_\ell|-t\ge S+18-t=D+24\); the product inequality holds with equality at three lengths 3 and its left side increases by at least 9 per unit increase in any length. This proves (R3).

For \(j=1,x=4\), \(V_1=6+\max(0,d-1)\le9\), \(V_{23}=72+24d\). Truncate the two normal lists to exact length four retaining union at least \(4+d\): choose their exclusive colors first up to four each, then fill from the intersection with as little duplication as possible. The resulting union is \(\min(8,|A\cup B|)\), and its actual deficit \(d'\ge d\). Both virtual coefficients are nondecreasing, so it suffices to prove the inequality at \(d'\).

It is enough initially to use distinguished four-lists. Add extra colors to them one at a time afterwards. Adding \(c\) to one distinguished list increases \(D\) by one unless \(c\) belongs to both other distinguished lists. When it increases \(D\), choose the normal split avoiding \(c\); both normal lists retain at least three colors, giving at least six choices. Each other distinguished list retains at least two colors after that split, and their assignments together with \(c\) cannot be monochromatic since one lacks \(c\). Thus at least 24 new completions use the newly added color on the specified vertex, exceeding \(V_1\). If \(D\) is unchanged, monotonicity suffices.

For exact length four on all five lists, the normal lists are canonical up to color renaming: \(A=\{0,1,2,3\}\), \(B=\{0,\ldots,3-d\}\cup\{4,\ldots,3+d\}\). For each distinguished list consider its mask \(M_\ell\subseteq A\cup B\), of size at most four. The colors outside \(A\cup B\) affect the count only through their contribution to the triple's common intersection \(t\). For a split with color set \(Q\), the exact nonmono count is
\[
\prod_{\ell=1}^3(4-|M_\ell\cap Q|)-t+|M_1\cap M_2\cap M_3\cap Q|.
\]
Summing over the \(12+d\) ordered splits, the slack \(N-(4-t)V_1-V_{23}\) decreases as \(t\) increases, since \(12+d-V_1>0\). Thus it suffices to use the largest possible common size \(t=|M_1\cap M_2\cap M_3|+4-\max_\ell|M_\ell|\). The external colors can indeed realize this upper value, but only its upper-bound property is needed. The checker exhausts triples of masks in nondecreasing numerical order (the distinguished vertices are symmetric). Its counts and minimum exact slacks are:

| \(d\) | mask triples | minimum slack |
|---:|---:|---:|
|0|816|0|
|1|5,456|42|
|2|32,509|88|
|3|166,650|138|
|4|735,130|198|

All 940,561 cases PASS. All integer arithmetic in this mask check is within small exact JavaScript-number range. Sections 2–6 therefore prove (R3) for every \(j\), with the explicitly bounded finite bridge.

## 7. Transfer to every graph at \(k=m+3\)

Use the [previous double virtual transfer](one-triple-first-surplus-agent21.md#5-double-virtual-transfer-prove-the-global-theorem) with \(k=m+3\). If original normal pair common sizes are \(g_i\), use nested good prefixes of lengths \(\min(k-1,g_i)\) on a virtual \(k-1\) palette for all paired graph colorings, weighted by \(D_{\rm orig}=k-t_{\rm orig}\); and good prefixes of length \(g_i\) on a virtual \(k\) palette for all ordinary one-triple nonmono colorings. Partition each virtual problem by the set \(J\) of pairs split or bad-monochromatic. For fixed \(J\) of size \(j\), the outside good mono count is a nested greedy product, dominated by actual mono assignments to the outside common lists. Delete their \(m-j\) distinct colors; the actual minimum length is \(x=k-(m-j)=j+3\), pair union margins are at least the original deficits (cap at \(x\)), and distinguished incidence excess is at least \(D_{\rm orig}\), since deleting one color removes at most two from \(S-t\). After fixing a virtual outside assignment, remaining nested bad sizes are bounded by \(d_i^-\) or \(d_i\) respectively. Hence (R3), multiplied by the number of actual outside assignments, dominates the sum of the two virtual target classes. Actual exact split sets \(J\) are disjoint.

Summing gives at least \(D_{\rm orig}P(K(2^m),k-1)+P_{\rm nonmono}(G_m,k)\) nonmono-triple list colorings. For each of the \(t_{\rm orig}\) common distinguished colors, fix the triple monochromatic and use the accepted paired full-ECC theorem after deleting its color and truncating. This gives another \(t_{\rm orig}P(K(2^m),k-1)\) colorings. The sum is exactly the required ordinary count. Constant lists realize equality. Clique joins follow by coloring their clique first and truncating remaining lists, as in previous proofs.

## Status

The proof depends on the earlier weak and first-positive-surplus robust residual lemmas, and on the internally verified grouped Hall and paired full-ECC theorems. The cap-free extensions above explicitly discharge the additional proof obligations. The local certificate checks precisely the 395,687 fixed integer profiles and 940,561 fixed mask triples used in the proof. Neither unrestricted larger-surplus (R) nor full unrestricted one-triple ECC at all list sizes is asserted. The new result closes all orders at the next list size, and completes every list size through six normal pairs. Independent review and external novelty assessment are pending.
