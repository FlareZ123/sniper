# Sharp small-excess stability of proper-book Hall obstructions

Agent104, 2026-12-10. New companion theorem, author-level; independent review requested. No additional original-problem count. The two questions of Yulin Zhai, *Proper Hat-Guessing on Two-Spine Book Graphs*, are already internally verified in this dossier.

## Results

Write T_j=1+sum_{i=1}^j i^i. For every integer k>=5, let Q be an inclusion-minimal Hall-deficient set of proper k-tuples with |Q|=T_k+t, 0<=t<=5. Then, up to permuting coordinates, Q is a disjoint-palette k-by-...-by-k core cube with h cells deleted, together with a face F on exactly one extra label in the last coordinate. The extra label is either new or borrowed from another core palette and absent from the corresponding face coordinate. The other coordinates use precisely k labels each; the core uses k distinct labels on each axis, pairwise disjoint across axes. The hole count satisfies h<=2 (h=0 if t=0). This is sharp for every budget 1<=u<=5: there is a minimal obstruction with T_k+1 tuples, exactly two holes in arbitrary prescribed core positions, and k^2 colors. It is not asserted that h=2 is attainable at every exact t.

More generally, for k>=37 and 0<=t<=k^2 the same single-extra-axis structure holds and

    (k-9)h <= 2kt.                                      (A)

Let f_d(n) be the least sum of labeled deletion projections of an ordinary n-point d-dimensional set, g_d(n)=n-f_d(n), d=k-1, L=T_d. Put a_d(q)=min{n:g_d(n)>=q}. For k>=37 and integer excess budget u>=0 with 2ku<=(k-9)(k-2), the maximum possible h among inclusion-minimal proper obstructions with |Q|<=T_k+u is exactly

    max { h in {0,...,k-2} : a_d(h+1)-L-h <= u }.         (B)

Every h in this set is attained with arbitrary hole positions and only k^2 colors. This is an exact computable profile. It also applies to the minimal Hall witnesses inside arbitrary noncoverable sets of cost <=C_k+u in this large-k small-budget regime: the elementary s>=2k bound first places the witness within T_k+k^2, and the core then gives s>=k^2.

## 1. Dependencies and minimality

For a finite set A of tuples let p_j(A)=sum_i |pi_i(A)|, with pi_i deleting coordinate i. In an inclusion-minimal deficient Q, p_k(Q)=|Q|-1, and every occupied coordinate-deletion slot has at least two lifts (otherwise removal of its unique lift would leave positive deficiency). For each nonempty slice S fixing one coordinate, deletion of S leaves the opposite projection unchanged and removes exactly p_(k-1)(S) other slots. Minimality implies |S|-p_(k-1)(S)>=1. Thus every nonempty slice has at least L=T_(k-1) points. Some axis has >=k+1 labels, since |Q|>k^k.

Use Lev–Rudnev's exact ordinary projection-minimizing cube order, as in [A3's frozen all-k constants proof](uniform-constants-agent3.md), blob 57e2ff25bc86756e881a200fa0028f7e5d910443. For closed volumes v=(b+1)^j b^(m-j), 0<=j<m, next volume v+v/b, the recurrence is

    f_m(v)=j v/(b+1)+(m-j)v/b,
    f_m(v+r)=f_m(v)+f_(m-1)(r) (0<=r<=v/b).

Also f_1(n)=1 for n>0, f_m(0)=0, f_m nondecreasing. The first positive deficiency is at T_m, with g_m(T_m)=1. The closed-density lemma implies g_m is below the straight chord between consecutive closed volumes, and g_m(z)<=g_m(V) z/V for 0<=z<=V closed. These facts are proved/used in the A3 and A61 manuscripts.

Use the strengthened small-slice theorem of [A3's structural companion](uniform-equality-agent3.md), blob 6e5aa47621a56406a58e5d0fa140311f1ba727a2: when k>=37 and t<=k^2, the smallest slice n on an oversized axis is <=L+20t. The proof uses the reflected section cut, iteration of the last-block recurrence to the least r with q<=k^r, and the explicit polygonal envelope; its analytic argument was independently reconstructed by A104. Its proof also gives g_d(L+delta)<=1+2delta/3 for 0<=delta<=K-L, where K=k^d: the polygonal vertices at delta_j=(j+1)^j-T_j have heights (j+1)^(j-1); j=1,2 attain the line, and j>=3 obey height/delta_j<=5/[2(j+1)]<2/3.

## 2. Only one extra label for k>=37

Set K=k^(k-1), D=K/k^5 and E=(1+16k^3)D. Section 3 of the frozen A3 proof, after deleting the smallest slice of an oversized coordinate, constructs a product C of k pairwise disjoint k-label palettes, whose intersection U with the remaining set has at least kK-E points. Thus U is also contained in Q. We show that all points outside C use just one extra coordinate label, independently of A27's more detailed compression proof.

Every extra label has a slice of size >=L, all outside C. There are at most L+t+E points outside C. Since L>K/3, t<=k^2<=D and 9(2+16k^3)<k^5, we have 3(E+t)<L (the scalar implication is Lean-checked below). Two extra labels on one axis would have disjoint slices of size >=L and are impossible. If two extra labels occur on distinct axes i,j, their slices A,B have intersection I of size >=L-t-E by inclusion-exclusion. Each of pi_i(I), pi_j(I) is injective on I and outside the corresponding core projection, since the other extra label is retained. The projection sum p_k(U) is at least kK-E: for every missing core projection slot its entire k-point fiber is missing, so on each axis at most (kK-|U|)/k slots are absent. Consequently

    p_k(Q) >= kK-E+2|I| >= kK+2L-2t-3E > kK+L+t,

contrary to p_k(Q)=kK+L+t-1. Thus there is at most one extra label in the whole coordinate-palette system; there is at least one since |Q|>kK. It is on the original sliced axis (the removed label is absent from the remaining set), and it defines the small slice. This proves Q=(C minus H) union F, where H is the missing core set and F is regarded as a d-dimensional subset of the other core palettes on the single extra label. Writing h=|H| and n=|F|, cardinality gives n=L+t+h, and the A3 strengthened slice bound gives h<=19t.

## 3. Entropy inequality for deleted projection slots

Let ell be the number of core projection slots lost by deleting H (sum over all k axes). For h=0, ell=0. For h>0 take X uniform on H. A complete missing k-point coordinate-i fiber contributes (k/h) log k to H(X_i | X_{-i}), and all other contributions are nonnegative. By the chain rule and conditioning reducing entropy,

    sum_i H(X_i | X_{-i}) <= H(X)=log h.

Therefore

    k*ell*log k <= h*log h, equivalently k^(k*ell)<=h^h. (1)

This holds for arbitrary hole patterns. In particular ell=0 for h<k. The d projection types retaining the extra label are disjoint from all core slots. The remaining projection of F can only restore lost core slots. Hence

    p_k(Q)>=kK-ell+f_d(L+t+h).
    h+1<=g_d(L+t+h)+ell.                              (2)

The second inequality follows from minimal deficiency one. For k>=37 we have h<=19t<=19k^2<k^3; (1) gives k*ell<=3h. The chord bound in Section 1 applies since the small slice lies inside the K-point product and gives g_d(L+t+h)<=1+2(t+h)/3. Inserting into (2) proves (A). The zero-hole case is immediate.

## 4. Every k>=5 and t<=5: exact small-excess result

For k=5, the [A46 proof](exact-c5-agent46.md), blob 503f61374faab061774d0e7526d2ab0d5f76d226, enumerates all necessary profiles for 3414<=e<=3429. Its two-oversized-axis exclusion and proper-palette collision argument apply to every minimal proper Q in that cardinality interval, regardless of the initial cost hypothesis used to obtain that interval. They yield a single six-label axis, the other four palettes disjoint and of size five, and five large labels outside their union; the small slice lies in [289,321]. Thus n=L+delta with delta<=32.

For 6<=k<=36 the [A61/A114 sparse-envelope proof and independent replay](sparse-envelope-exact-books-agent61.md), frozen proof b290766fa23cdb40dea9255f036aab67c08f6536, checker 7ba1383032f8558f5012ba82668723cbace51a96, establish the analogous palette structure throughout T_k<=e<=T_k+k^2-2k, which contains all t<=5. The proof excludes two oversized axes by the section cut, and a shared color in the remaining palettes would forbid more points than the certified large-slice shortfall. No equality-only argument is used. To sharpen the finite small-slice bound, use [book104_small_excess.py](../sims/book104_small_excess.py), exact blob 0d798b8e05b1f56515ba590d2729771f2f22fdde. It runs the exact rational interval checker of A3 (blob ffab4375fc8e155779d36b234a0d46e805ce9814) with t_max=5, D=100 and its relaxed reflected test for every k=6,...,36. This uses the same sound interval exclusion proof, merely tighter input parameters. Exact replay PASS, 80 interval nodes, no floating point. Thus delta<=100. For k>=37, A3's 20t bound already gives delta<=100.

The recurrence stabilizes the small excess: for every d>=4 and 0<=delta<=100,

    g_d(T_d+delta)=g_4(T_4+delta).                     (3)

Indeed, for j>=4, T_j=j^j+T_(j-1)<=j^j+j^(j-1), whereas (j+1)^j>=j^j+j*j^(j-1). The difference is >=(j-1)j^(j-1)>=192>100. The point stays in the first block after the (j+1)-cube in dimension j+1, where recurrence reduces to dimension j. This gives (3) by induction. The bound T_(j-1)<=j^(j-1) is the standard induction from the threshold proof. The actual g_4 values are obtained from closed bases 256 and 320 and their projection sums 256 and 304, using f_3 of the residual; f_3 in turn uses exact closed blocks and f_2.

For 0<=t<=5 and h>=0, write delta=t+h, a=h+1-g_4(T_4+delta). The following two **kernel-checked finite statements** suffice:
- For delta<=100, if t=0 and h>0, or if t>0 and h>2, then h^h<6^(6*a).
- For delta<=32, under the same conditions, h^h<5^(5*a).

Both also show a>0 (the inequality fails for h>=1 if a=0). The complete finite loops are in [BookNearMin104.lean](../sims/BookNearMin104.lean), declarations finite_entropy_six, finite_entropy_five, exact_five_excess. Exponent comparison is ordinary arbitrary-precision integer arithmetic within Lean's kernel, with no native_decide. For k>=6, monotonicity of k^(k*a) in k extends the first statement. But (2) requires ell>=a, whereas (1) requires k^(k*ell)<=h^h, contradiction. For k=5 use the second statement. For h=0 no logarithm is needed. This proves the claimed all-dimensional two-hole upper bound.

## 5. Universal core projection-gap lemma

For a nonempty ordinary R inside a k-cube C (k>=3), let H'=C minus R have h' points. Then

    p_k(R)-|R| >= min(h',k-1).                        (4)

When h'<k, no complete fiber can be deleted, so the gap equals h'. Otherwise it suffices to show f_k(n)-n>=k-1 for 1<=n<=k^k-(k-1).

At a positive closed balanced volume v=b^k<k^k the gap is (k-b)b^(k-1)>=k-1. For b=1 this is equality; for b>=2 use 2^m>=m+1. At a mixed closed volume v=(b+1)^j b^(k-j), 1<=j<k, b<k, write v=b(b+1)w. Then w=(b+1)^(j-1)b^(k-j-1)>=b^(k-2) and the gap equals

    [b(k-b-1)+(k-j)]w >= k-1.

For b=1 the coefficient is >=k-1, and for b>=2 the coefficient is >=1 and w>=k-1. The closed-chord bound gives the claim between all these endpoints, except the final block terminating at k^k with zero gap.

In that last block h'<=k^(k-1). Take the least r>=1 with h'<=k^r. Repeatedly apply the last-block recurrence at k^m and k^m-h', reducing the dimension to r, where the closed-density lemma gives

    f_k(k^k-h')-(k^k-h') >= (1-r/k)h'.

If r=1 and h'>=k-1, this is at least (k-1)^2/k>k-2. If r=2, minimality of r gives h'>k, and the bound is >k-2. If r>=3, h'>=k^2 and r<=k-1 give a bound >=k. Integrality yields k-1. This proves (4). The balanced/mixed gap identities and the last-block scalar inference are independently Lean-checked.

## 6. Sharp examples and exact profile

Let k>=4, d=k-1, 0<=h<=k-2. Let n=a_d(h+1), the first size at which the ordinary optimum deficiency reaches h+1. It exists since the first block after d^d ends at d^d+d^(d-1), where g_d=d^(d-2)>=d>=h+1. Monotonicity of f_d implies g_d(n)=h+1 exactly (it can increase by at most one per size increment), and g_d(m)<=h for every m<n. Also n>=L.

Take the cube-order minimizer F of size n. Since it fits in this first closed block, it uses at most d labels in every coordinate but one, and at most d+1=k in the remaining coordinate. Embed it within d of the core's k-label palettes. Give its new last-coordinate label a color borrowed from an unused color of one of those other palettes; properness is preserved. On a disjoint-palette k-cube C remove any h cells to form R. Since h<k, all core projection slots remain and all core labels are still present. On adding F, the opposite projection contributes nothing new, while the other d projections contribute p_d(F)=n-h-1 new slots. Thus Q has deficiency one and size T_k+[a_d(h+1)-L-h], with exactly k^2 colors.

We verify **inclusion-minimality**, not just deficiency. Every subset Q' consists of R' subset R and F' subset F on the extra label, and its exact deficiency is

    |R'|-p_k(R') + |F'|-p_d(F') - |F' minus pi_last(R')|.

If R' is empty, the expression is -p_d(F')<=0. Otherwise, when R' is a strict subset of R, (4) gives p_k(R')-|R'|>=h+1 (since h+1<=k-1), while every F' has deficiency <=h+1 by the first-threshold definition of n. When R'=R and F' is a strict subset of F, the core gap is h and F' has deficiency <=h. Therefore no proper subset is Hall-deficient.

For h=2, g_d(L+3)=3 and g_d(L+delta)<=2 for delta=0,1,2 by recurrence (already true for d=2: g_2(6)=1, g_2(7)=1, g_2(8)=2, g_2(9)=3). Thus a_d(3)=L+3, and the construction has exactly T_k+1 points. This proves sharpness of the two-hole result for every budget 1<=u<=5. For h=0 it recovers the minimum cube-plus-face example.

For k>=37 and 2ku<=(k-9)(k-2), (A) implies h<=k-2 for every |Q|<=T_k+u. There are then no lost slots. Equation (2) implies |F|>=a_d(h+1), and |F|=L+t+h, so t>=a_d(h+1)-L-h. Conversely the construction just given realizes every allowed h with exactly this excess. The excess is nonnegative because g_d(L)=1 and g_d can increase at most one per step. Hence (B) follows. The set in (B) is nonempty since h=0 qualifies.

## Reproduction and formalization boundary

- [BookNearMin104.lean](../sims/BookNearMin104.lean), exact Git blob 68db879edf11f11d8140af579eafac2811c42fa4. Lean 4.36.0-rc2: run lean --error=hasSorry BookNearMin104.lean. Local exact-blob replay PASS. Eighteen named axiom reports, only propext and Quot.sound or no axioms. The finite entropy checks and small g-value tables are axiom-free. The arbitrary-natural-number gap, mixed-volume identity, uniqueness margin, quantitative hole and finite-to-uniform arithmetic implications are checked. The exact Lev–Rudnev theorem, geometric finite-set reductions, entropy inequality and A3's analytic companion are **not** fully Lean-formalized in this file.
- [book104_small_excess.py](../sims/book104_small_excess.py), blob 0d798b8e05b1f56515ba590d2729771f2f22fdde; requires the pinned book3_section_hull.py beside it. Exact Python run PASS (80 interval nodes and both entropy exclusions). The interval algorithm is not kernel-verified.
- Independent review should focus on the new two-extra-label argument, entropy bridge, and sharp minimality construction. Earlier source/priority clearance applies to the two original questions, not a separate literature claim for this companion.
