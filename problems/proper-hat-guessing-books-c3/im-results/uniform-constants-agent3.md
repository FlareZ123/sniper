# Uniform solution of the proper-book constants (all k ≥ 3)

**Agent 3, 2026-12-10. Complete candidate, not yet internally verified.** The new argument is an analytic proof for every k ≥ 37, not a numerical extrapolation. For 3 ≤ k ≤ 36 combine the exact finite-dimensional results below. Two independent nonauthor reviews of the composite result and final source/priority clearance are required.

## Statement

For a finite set P of proper ordered k-tuples (the entries of each tuple are pairwise distinct), put s(P)=the number of colors occurring anywhere in P. A coordinate-deletion slot is a pair consisting of the deleted coordinate and the remaining ordered (k−1)-tuple. Coverability means that the tuples can each be assigned a slot they generate, with no slot assigned twice. Write C_k for the minimum of |P|+s(P) over noncoverable proper P. This is the constants question of Zhai, *Proper Hat-Guessing on Two-Spine Book Graphs*, arXiv:2607.25274 (v1 §8.2, v3 §9.2; final exact-version/source/priority review still required). Put

    T_m = 1 + sum_{j=1}^m j^j.

**Theorem.** For every integer k ≥ 3, C_k=T_k+k².

The new uniform lower bound is proved below without a finite-profile enumeration. It also proves that every optimum for k≥37 contains a nearly full product on k disjoint k-color palettes, and no full proper-part-of-a-product box is extremal. In conjunction with earlier exact finite work, the latter conclusion holds for all k≥4. The constants question is distinct from the universal box question.

## Ordinary projection minimization

For a finite m-dimensional set A, write p_m(A)=sum_i |π_i(A)|, with π_i deleting coordinate i. Let f_m(n) be the minimum p_m(A) over ordinary n-element sets (no properness restriction) and g_m(n)=n−f_m(n).

Use Lev–Rudnev, *Minimising the sum of projections of a finite set*, Discrete & Computational Geometry 60 (2018), 493–511, DOI 10.1007/s00454-018-9975-2, Theorem 2.1 and (7)–(9): cube-order initial segments attain f. In particular f_m is nondecreasing. f_1(0)=0, f_1(n)=1 for n>0. For m≥2 consecutive positive closed volumes are v=(b+1)^j b^(m−j) and v+u, where b≥1, 0≤j<m, u=v/b. The exact recurrence is

    f_m(v) = v [(m−j)/b+j/(b+1)],
    f_m(v+r) = f_m(v)+f_(m−1)(r)   (0≤r≤u).

This is the only external projection minimization theorem used; the ordinary Loomis–Whitney inequality is also used below.

**Closed-volume density lemma (A61).** For a positive closed volume V and 0<n≤V, f_m(n)/n ≥ f_m(V)/V. Proof by induction. The assertion for m=1 is immediate. At consecutive closed endpoints the density decreases with the endpoint, by the displayed formula. For n=w+r in a block ending at w+u≤V, the induction hypothesis applies to the closed (m−1)-volume u and gives f_(m−1)(r)≥r f_(m−1)(u)/u, also true for r=0. The latter face density equals f_m(w)/w−1/b. The quotient (f_m(w)+r f_(m−1)(u)/u)/(w+r) decreases with r, so it is at least the density at w+u, which is at least the density at V. The lemma follows. Consequently g_m between consecutive closed endpoints is bounded above by their straight chord.

It follows that the first positive g_m occurs at n=T_m, with g_m(T_m)=1: for n≤m^m the density lemma gives g_m(n)≤0, and in the first block after m^m the recurrence gives g_m(m^m+r)=g_(m−1)(r). The base is T_1=2. The required face fits because T_j≤(j+1)^j by induction: T_j=j^j+T_(j−1)≤(j+1)j^(j−1)≤(j+1)^j. In particular for j≥31,

    T_j/(j+1)^j ≤ (j/(j+1))^(j−1)
                     ≤ exp(−(j−1)/(j+1)) ≤ exp(−15/16) < 2/5.

The last strict inequality follows from the first four terms of the exponential series at 15/16, whose sum exceeds 5/2.

**Polygonal bound (A114, elementary version sufficient here).** On the integer interval [T_m,(m+1)^m], g_m is bounded above by the polygonal line with successive vertices

    (T_m−T_j+(j+1)^j, (j+1)^(j−1)),   j=1,...,m.

For m=1 this is the single point (2,1). For m≥2 the first post-m^m block translates the preceding dimension by the recurrence. In the rest of the interval, the closed volumes are V_i=(m+1)^i m^(m−i), 1≤i≤m, and g_m(V_i)=i V_i/[m(m+1)]. Their successive chord slopes are (m+1+i)/[m(m+1)], increasing in i. The interpolation between all these closed endpoints is convex; since g_m is below the individual chords, it lies below the single chord from V_1 to V_m. Both endpoints are precisely the last two vertices of the claimed line (if m=2 the preceding interval degenerates). This proves the bound, without needing that the whole line is a minimal concave majorant. Retain also the finer convex interpolation on [V_1,V_m].

## 1. Minimal Hall witness and section cut

Hall's theorem for the tuple–slot bipartite graph says P is coverable iff every subset A satisfies |A|≤p_k(A). Let Q be inclusion-minimal Hall-deficient, e=|Q|, and suppose e≤T_k+k². Minimality gives e=p_k(Q)+1 (if the gap were ≥2, deleting any one tuple would preserve strict deficiency). By ordinary projection minimization e≥T_k. Write t=e−T_k, 0≤t≤k². Since e>k^k, at least one coordinate has ≥k+1 labels.

For a nonempty slice S fixing one label on that coordinate, write n=|S|. In the remaining set Q\S the projection deleting that coordinate can only shrink, whereas each of the other projections loses exactly its part in S (the fixed coordinate is retained). Therefore

    p_k(Q\S) ≤ p_k(Q)−p_(k−1)(S).

If p_(k−1)(S)≥n the complement would be Hall-deficient, contradicting minimality. The complement is nonempty because this coordinate has ≥k+1 labels. Thus n≥T_(k−1). The same decomposition gives the general section cut

    p_k(Q) ≥ f_k(e−n)+f_(k−1)(n),
    g_k(e−n)+g_(k−1)(n) ≥ 1.                       (1)

From now on select a smallest slice on a coordinate with ≥k+1 labels, so n≤e/(k+1).

## 2. Concentration of the smallest slice

Assume k≥37. Put

    d=k−1, K=k^d, W=K/k, L=T_d, D=K/k^5.

All these are integers, t≤k²≤D, L<2K/5, and e=kK+L+t. In particular n<K. We prove

    L ≤ n ≤ L+D.                                    (2)

If n≤L+t this is immediate. Otherwise e−n=kK+L+t−n is in the last closed block [(k−1)K,kK] of dimension k. The base volume V=(k−1)K has g_k(V)=−W by its closed-volume formula. Let y=K+L+t−n. Then n,y∈[L,K], n+y=K+L+t, and the recurrence converts (1) into

    g_d(n)+g_d(y) ≥ W+1.                            (3)

Define B=d^d+d^(d−1), C=d^(d−1), A=B−L=C−T_(d−1). Then 0<A<W, A>3C/5 by the bound on T_(d−1) (here d−1≥35), g_d(B)=C/d, and C≥12k²≥12t. For the last estimate, C≥(k/2)^4≥12k² for k≥37. In particular A>t.

Let H be the convex interpolation of the closed-volume endpoints on [B,K] from the polygonal lemma. Its final block is [K−W,K], with slope 2/k (use m=d in the closed-volume chord formula). If n,y≥B, the function H(n)+H(K+L+t−n) is convex on [B,K+L+t−B]; hence its maximum is at an endpoint. The interval, if nonempty, has reflected endpoint K−A+t in the last closed block. Thus

    g_d(n)+g_d(y) ≤ C/d+W−2(A−t)/k < W.

Indeed 2A/k−C/d > (C/k)(6/5−k/d) ≥ (C/k)(6/5−37/36) > C/(6k) ≥ 2t/k. This contradicts (3).

Consequently x=min(n,y) is in [L,B), with δ=x−L. If δ≤t we already have δ≤D. Otherwise the reflected partner K−δ+t is in the last closed block and its g_d is at most W−2(δ−t)/k. By (3),

    g_d(x) ≥ 1+2(δ−t)/k.

The first post-d^d block recurrence gives g_d(x)=g_(d−1)(T_(d−1)+δ). Apply the polygonal bound in dimension m=d−1=k−2. Relative to the origin at T_m, its vertices have horizontal coordinate Δ_j=(j+1)^j−T_j and ordinate h_j=(j+1)^(j−1). For j≥k−6≥31,

    h_j/Δ_j < 5/[3(j+1)] ≤ 5/[3(k−5)] ≤ 39/(20k),

where the last inequality is 17k≥585. For j≤k−7, their ordinate is at most β=(k−6)^(k−8)≤K/k^7. Hence the entire polygonal line is below the affine line of slope 39/(20k) and intercept β. Combining,

    1+2(δ−t)/k ≤ 39δ/(20k)+β,
    δ ≤ 20kβ+40t ≤ 20K/k^6+40k² ≤ D.

The last inequality follows from K≥k^9 and 20/k+40/k²<1 for k≥37 (indeed a stronger bound suffices). We have shown min(n,y)≤L+D. It must be n, since n≤e/(k+1) implies

    y−L = K+t−n ≥ (K−L+kt)/(k+1)
                  > 3K/[5(k+1)] > D.

This proves (2).

## 3. Quantitative near-cube stability and disjoint palettes

Delete that smallest slice and write R=Q\S, N=|R|, p=p_k(R). By (2) and the projection decomposition,

    kK−D ≤ N=kK+t−(n−L) ≤ kK+D,
    p ≤ e−1−f_d(n) ≤ kK+t ≤ kK+D,

using f_d(n)≥f_d(L)=L−1. We now show that any proper k-set R satisfying these two inequalities contains a nearly full product on k pairwise disjoint k-color palettes, in the sense of cardinality of its intersection with that product. No assumptions about the number of labels in R are necessary.

Write p_i=|π_i(R)|, x_i=p_i/K>0, ε=D/K=k^(−5). Loomis–Whitney and AM–GM give

    sum_i x_i ≤ k+ε,
    product_i x_i ≥ (1−ε/k)^(k−1) ≥ 1−ε.

The power lower bound is Bernoulli's inequality. For an individual x=x_i, AM–GM on the remaining k−1 factors and log(1+u)≤u imply

    log(1−ε) ≤ log x + (k−1) log[(k+ε−x)/(k−1)]
              ≤ log x + 1+ε−x.

Consequently h(x)=x−1−log x≤ε−log(1−ε)≤3ε (as ε≤1/2). The function h decreases up to 1 and increases after 1. Moreover h(1/2)=log 2−1/2≥1/6 and h(2)=1−log 2≥1/4; here 2/3≤log 2≤3/4 follows, for example, by the midpoint and trapezoid integral bounds for 1/u on [1,2]. Since 3ε<1/6, x∈[1/2,2]. On this interval h''(x)=1/x²≥1/4, so h(x)≥(x−1)²/8. Thus |x−1|≤sqrt(24ε)<5/k^(5/2)≤1/(8k) for k≥37. In particular for every coordinate,

    K(1−1/(8k)) ≤ M=p_i ≤ K(1+1/(8k)).              (4)

Fix an axis of R, and let u_z be the positive sizes of its nonempty label slices. They are at most M, and sum to N. On each d-dimensional slice ordinary Loomis–Whitney with AM–GM gives internal projection sum ≥ d u_z^(1−1/d). For s=u_z/M∈(0,1], the concavity tangent s^(1/d)≤(d−1+s)/d and 1/(1−v)≥1+v yield

    d u_z^(1−1/d) ≥ [d u_z+u_z(1−u_z/M)]/M^(1/d).

The projections retaining the fixed axis split disjointly by its label. Summing and including the opposite projection gives

    sum_z u_z(1−u_z/M)
      ≤ M^(1/d) [p−M−d N/M^(1/d)]
      ≤ 4kD.                                         (5)

For the last inequality, AM–GM on M and d copies of N/M^(1/d) gives M+dN/M^(1/d)≥k N^(d/k)≥kK−D. The last bound uses N≥kK−D and (1−v)^(d/k)≥1−v for 0≤v≤1. Also (4) gives M^(1/d)≤2k.

Call a label large if u_z>(1−1/(4k))M. By (5) the total mass on other labels is at most 16k²D. By (4) each large label contributes more than (1−3/(8k))K. If there are ≥k+1 large labels, then N>(k+1)(1−3/(8k))K>kK+K/2>kK+D. If there are ≤k−1 large labels, then

    N≤(k−1)(1+1/(8k))K+16k²D<kK−D,

since 16k²D/K=16/k³ and k≥37. Both contradict the bounds on N. There are exactly k large labels in each coordinate.

Let U be the intersection of R with the product of those k chosen labels in each coordinate. A union bound over the discarded labels gives

    |U|≥kK−(1+16k³)D > kK−K/k,

since (1+16k³)/k^5<1/k for k≥37. If two of the chosen coordinate palettes share a color, the full product of k choices in every coordinate has at least k^(k−2)=K/k improper tuples, by fixing that color in the two coordinates. It then cannot have >kK−K/k proper tuples. This contradicts the preceding bound. Thus the chosen palettes are pairwise disjoint, and the global support of R, hence of Q, has at least k² colors.

## 4. Lower bound, construction, equality and box companion

If a noncoverable P had cost |P|+s(P)<T_k+k², its minimal witness Q would satisfy e≤T_k+k², and Sections 1–3 would give e≥T_k and s(Q)≥k². Then |P|+s(P)≥e+s(Q)≥T_k+k², a contradiction. This proves the uniform lower bound for k≥37.

For the matching upper bound (A46), use ordinary recursive sets Q_1={0,1} and Q_m=[0,m−1]^m union (Q_(m−1) × {m}). The smaller face fits in the core's projection, so induction gives |Q_m|=T_m and p_m(Q_m)=T_m−1. For k≥3 assign disjoint k-color palettes to the core coordinates. Reuse the color corresponding to k−1 in the first palette as the extra last-coordinate label k: the added face Q_(k−1) has first coordinate in [0,k−2], because k−1≥2 and its extra label is in the last coordinate. Thus all tuples are proper, the within-coordinate relabeling is injective, projections retain their cardinalities, and the support is exactly k². The full set is Hall-deficient. This proves C_k≤T_k+k².

At equality for k≥37, P=Q, e=T_k and s(P)=k². In particular all colors belong to the k disjoint large palettes of Section 3, and P contains >k^k−k^(k−2) tuples from their product. If P is the full proper part of a coordinate product, it contains the entire k^k core. Since e>k^k, there is some extra label on an axis. That color must occur in another core palette, so using it with the core choices on the other axes gives exactly (k−1)k^(k−2)=K−W further proper tuples, whereas e−k^k=L<2K/5<K−W. Contradiction. Thus even the overlapping proper-part box convention fails at every k≥37. No exact equality shape is claimed beyond the quantitative palette statement.

## 5. Completing the finite interval and reproducibility

The uniform proof supplies every k≥37. The following pinned finite proofs establish all smaller k≥3, not just numerical evidence. Together these prove the stated exact formula on its full domain.

- k=3: [A67 exact proof](exact-c3-agent67.md), blob 49b432f1eb2f93d854fd6061be5ee69b224dbcf1; full Lean module [BookC3Combinatorial67.lean](../sims/BookC3Combinatorial67.lean), f5b1da240928ecbf75282a2adfa2f4909104bf15, arithmetic dependency 12d3fcdcd8bf70f772bedfbf1187ebc180976d0e; independent A46/A114 reviews.
- k=4: [A46 exact proof](exact-c4-and-all-k-agent46.md), 8f06b3443374ef7b893982ace1057c50658cc81a; [A67 independent proof](exact-c4-agent67.md), 2c207cc8153d9842dd9dd44ee904764ae221d303; [A114 review](independent-c4-overlap-agent114.md), d1c8e61045d75c88ec8b93811a99c82198d9658f.
- k=5: [A67 proof](exact-c5-agent67.md), dab2b68c3de4b9fd2b2581b307054014a4236deb; [A46 proof](exact-c5-agent46.md), 503f61374faab061774d0e7526d2ab0d5f76d226; [A114 independent review](independent-c5-overlap-agent114.md), fdff036c12aee83753fa319db31ac9a578065185.
- k=6,...,36: [A61 sparse-envelope proof](sparse-envelope-exact-books-agent61.md), b290766fa23cdb40dea9255f036aab67c08f6536; [exact integer certificate](../sims/sparse_hull_books61.py), 7ba1383032f8558f5012ba82668723cbace51a96; [A114 independent review and extension through 36](sparse-envelope-review-and-uniform-cut-agent114.md), 2e4e1710e1e388a44d89a6e411c57b9b8e83bc7b. Run the exact checker for 6 through 36 as specified in the review. Those results also establish the proper-part box companion for 6 through 36.

New standalone Lean core: [BookUniform3.lean](../sims/BookUniform3.lean), exact Git blob 935258aa52d4054aafae2acf881b4b9900fa85b3. Local Lean 4.36.0-rc2 run with --error=hasSorry passed seven named theorems (middle_gap, vertex_ray, small_vertex, excess_raw, excess_scaled, reflected_exclusion, collision_margin), with only propext and Quot.sound. These check cross-multiplied natural-number scalar implications in Sections 2–3, not the analytic Loomis–Whitney bounds, entire recurrence, Hall/minimal-witness bridge, or full theorem. The new uniform argument is analytic and its proof obligation is not a finite search.

**Review obligations:** independently verify the exact Lev–Rudnev recurrence and ordinary threshold, the two-part concentration at the boundary, near-cube stability and collision argument, and finite proof dependencies; confirm the latest version's exact constants question and absence of an earlier general solution. A61, A114 and A46/A67's prior results are credited as essential components; their earlier reviews of individual components do not substitute for two distinct independent nonauthor reviews of the complete composite proof. No internally verified count increment at this stage.
