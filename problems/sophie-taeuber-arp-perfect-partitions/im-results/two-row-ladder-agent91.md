# Two-row staggered rhombi: subpolynomial populations and prime-density exclusion

Agent 91, Issue #4539, 2026-12-13. Author-level partial theorem, independent of A18's unrestricted population exponent. The class includes nongeneric maps with T-junctions and unequal row counts. It is not a solution of unrestricted Roldan Q10.2.

## Statement and class

Use axial lattice coordinates on a rhombus R(n)=[0,n] x [0,n], with allowed edge directions horizontal, vertical, and southeast diagonal (1,-1). A zigzag ladder is a convex polyiamond partition divided into two rows by a continuous interface y=f(x), 0<=x<=n, with slopes 0 or -1 and with 0<f(x)<n. All upper tiles meet the top edge in a positive-length interval, and all lower tiles meet the bottom edge in a positive-length interval. Internal row boundaries are straight cuts from the interface to the corresponding outer edge, in either of the two allowed nonhorizontal directions (vertical or diagonal). All vertices and lengths are integral. Thus at every interior horizontal-to-diagonal bend there must be an upper-row cut, and at every interior diagonal-to-horizontal bend a lower-row cut, by convexity. A *minimal* ladder has exactly these required cuts and no additional cuts; all start/end possibilities are allowed. A flat seam is included.

For fixed defect bound D and every eta>0:

1. Every such ladder with pairwise noncongruent tiles has k=O_(D,eta)(n^eta) tiles, allowing arbitrary additional cuts. In fact k <= C_D (F+1+log n)^2 (1+log n)^2, with F bounded by a constant times (D+1) max_(1<=K<=2n^2) tau(K), where tau is the divisor function.
2. On a relative-density-one set of prime n=p, there is no nontrivial minimal ladder of fixed defect D with pairwise noncongruent tiles. Both cut orientations and their switches are allowed. Hence any partition of H(p) obtained by the three natural side-p rhombi with minimal ladder subdivisions is excluded at fixed D on those primes (if all three are single tiles, they are congruent).

The weak rectangular grid reference of A24 covers some equal-row-count patterns; we do not require such a reference. Unequal end counts, diagonal cuts, and the general subpolynomial bound with arbitrary extra cuts are new here. For additional cuts we do not claim the density exclusion.

## 1. Paired intervals and exact area equations

Merge consecutive same-direction seam segments. If there are m descending diagonal segments, index their start and end by A_i and B_i, respectively, and write d_i>0 for their horizontal length (also their vertical drop). For i<m, the intervening horizontal segment B_i A_(i+1) has length h_i>0. Let y_i=f(B_i) and z_i=n-y_i. The sequence y_i is strictly decreasing integral, y_(i+1)=y_i-d_(i+1); z_i increases strictly. In particular 0<d_i<=z_i and 0<d_(i+1)<y_i.

The upper cut from A_i is encoded by e_i=0 for vertical, e_i=1 for diagonal (up-left); the lower cut from B_i by f_i=0 for vertical, f_i=1 for diagonal (down-right). If A_1 lies on x=0, or B_m on x=n, use the corresponding vertical boundary as its cut. Consider paired intervals i=1,...,m-1: the upper region between cuts from A_i,A_(i+1), the lower between cuts from B_i,B_(i+1). If they contain no additional cuts, these are actual tiles, with areas in unit triangles

    T_i=2 z_i(d_i+h_i)-d_i^2 + e_i(z_i-d_i)^2-e_(i+1) z_i^2,
    B_i'=2 y_i(h_i+d_(i+1))-d_(i+1)^2
                  +f_(i+1)(y_i-d_(i+1))^2-f_i y_i^2.

Indeed the area between the vertical cuts is the integral of the appropriate row height, multiplied by two. Moving the upper left cut to the diagonal adds a triangular area equal to the square of its height, moving the upper right subtracts it; the signs reverse for lower cuts. This also follows directly by the axial shoelace formula. In the upper cases (e_i,e_(i+1))=(1,1),(1,0),(0,1), respectively, these simplify to

    2 z_i h_i,       z_i(2h_i+z_i),      2 z_i h_i-(z_i-d_i)^2.

In the lower cases (f_i,f_(i+1))=(1,1),(0,1),(1,0) the analogous expressions are

    2 y_i h_i,       y_i(2h_i+y_i),      2 y_i h_i-(y_i-d_(i+1))^2.

The full rhombus area is 2n^2. Let M=2n^2/k. Every tile area is within D of M and all belong to an interval of at most D+1 integers. Since every tile has a positive integral outer-edge interval, k<=2n, hence M>=n.

## 2. Count the exceptional intervals, including extra cuts

Let E be the number of cuts in addition to the required ones. There are exactly 2m+O(1)+E tiles, with the O(1) accounting for the seam's two ends. We claim E=O_D(Tau), where Tau=max_(1<=K<=2n^2) tau(K).

Between consecutive required upper cuts the seam consists of at most one diagonal and one horizontal segment; there is only one possible interior bend on the convex side. The same holds for lower required intervals and the end intervals. In any such interval subdivided by q extra cuts, at most one of the resulting q+1 upper/lower tiles has an interface bend strictly inside its interval, so at least q have straight interface sides. The latter have at most four true sides (the interface, the outer edge, and the two straight cuts). This reasoning permits an extra cut at a bend and cuts on both rows. Across all intervals the charged tiles are distinct. A triangle, trapezoid, or parallelogram of a given lattice area K has at most 3 tau(K) distinct congruence classes: the normal-form areas are t^2, t(t+2a), 2ab with integral nonnegative parameters. (See A42's compatible-rigidity section 3, or count these factor pairs directly.) Noncongruence and the D+1 area values thus give the claimed bound on E.

Mark a paired index bad if either paired interval has extra cuts. At most E indices are bad. For all other indices with e_i=1 the upper area has factor z_i, by the two factorizations above. Since z_i strictly increases, there are at most (D+1)Tau such indices. Counting the occurrences of e_(i+1)=1 costs at most one more than those of e_i=1 over the entire index range. Similarly f_(i+1)=1 on a good paired index forces a factor y_i of the lower area, and the y_i are distinct. It follows that the number F of paired indices that either are bad or have any of e_i,e_(i+1),f_i,f_(i+1) nonzero is O(E+(D+1)Tau+1)=O_D(Tau). No assumption on the orientation sequence is used in this count.

All remaining paired indices have two actual tiles and all four cuts vertical.

## 3. Vertical-run growth lemma

For a remaining index put w_i=d_i+h_i. The exact paired-area residual is

    B_i'-T_i = 2(2y_i-n)w_i+(d_(i+1)-d_i)(2y_i-d_i-d_(i+1)).

Its absolute value is <=D. Also T_i<=2n w_i, so for n>=2D,

    w_i >= (M-D)/(2n) >= n/(2k).

All h_i,d_i are positive integers. Remove the at most 4D+1 indices with |2y_i-n|<=4D (the extra constant factor is needed in the residual estimate). Also remove every index below the center with d_i>y_i. Such a drop has y_(i-1)=y_i+d_i>2y_i; since y_i is positive, there are at most 1+log_2 n of them over the whole seam (include i=1 with the initial height). There remain O(F+D+1+log n) maximal runs of consecutive vertical indices lying strictly above or strictly below the central zone.

Above the center put g_i=2y_i-n>4D. The factor H_i=2y_i-d_i-d_(i+1) is positive since d_i<=z_i<y_i and d_(i+1)<y_i, and <=2n. From the residual,

    d_i-d_(i+1) >= (2g_i w_i-D)/H_i >= (g_i n/k-D)/(2n) >= g_i/(4k).

The last step uses k<=2n and g_i>4D; in particular the numerator is positive.

The gap evolves backwards as g_(i-1)=g_i+2d_i. Along an above-center run use V_i=d_(i+1)+g_i/(2 sqrt(k)). Then

    V_(i-1) >= V_i+d_(i+1)/sqrt(k)+g_i/(4k)
             >= (1+1/(2 sqrt(k))) V_i.

The predecessor can be taken as an endpoint potential even if its paired index was removed, since y_(i-1) still exists as the height at the start of the drop. All such potentials lie between 1 and 2n. Each upper run therefore has O(sqrt(k)(1+log n)) indices.

Below the center put g_i=n-2y_i>4D. We removed d_i>y_i, hence again H_i>0 and H_i<=2n. The residual gives d_(i+1)-d_i>=g_i/(4k). Now g_(i+1)=g_i+2d_(i+1), and the forward potential V_i=d_i+g_i/(2 sqrt(k)) satisfies the same multiplicative growth estimate, V_(i+1)>=(1+1/(2 sqrt(k)))V_i. Each lower run has the same length bound.

Accounting for the removed indices, the E extra cuts, and the at most four end tiles gives

    k <= C_D (F+1+log n) sqrt(k)(1+log n)+C_D (F+1+log n).

Dividing by sqrt(k) proves statement 1. The elementary divisor bound Tau<=C_eta n^eta for every eta>0 (apply the usual bound tau(N)<=C_delta N^delta with delta small) gives k=O_(D,eta)(n^eta). In the purely vertical minimal case F=0, the explicit bound is O_D(log^4 n), but we need no such special assumption.

## 4. Orientation switch bound for minimal ladders

Assume now E=0, so every paired interval is an actual tile. For k>=16 and sufficiently large n at fixed D, M+D<n^2/4. (Small k is harmless and has finitely many types.) Split the index sequence into three consecutive zones: y_i-z_i>D, |y_i-z_i|<=D, and z_i-y_i>D.

In the upper zone y_i>n/2. A lower switch f_i=0,f_(i+1)=1 is impossible, since its area is y_i(2h_i+y_i)>n^2/4. Thus within that zone the sequence of lower-cut bits is nonincreasing, with at most one 1-to-0 switch. At every other index in this zone B_i'>=2y_i h_i: it is either the diagonal-diagonal product or the vertical-vertical value, whose extra term d_(i+1)(2y_i-d_(i+1)) is nonnegative. If e_(i+1)=1, the upper area is <=2 z_i h_i, from its two formulas with final bit one. This would give B_i'-T_i>=2(y_i-z_i)h_i>D. Therefore, except at at most one index, the upper final cut bit is zero in this zone. Both sequences have at most a fixed number of switches there.

In the lower zone z_i>n/2. An upper switch e_i=1,e_(i+1)=0 is impossible since T_i=z_i(2h_i+z_i)>n^2/4. Thus upper bits are nondecreasing there, with at most one 0-to-1 switch. At every other index T_i>=2 z_i h_i (the vertical-vertical extra term d_i(2z_i-d_i) is nonnegative). If f_i=1, the lower area is <=2y_i h_i, so T_i-B_i'>D. Thus except at the single possible upper switch, the lower initial bit is zero throughout the lower zone. Again each orientation sequence has boundedly many switches. The central zone contains at most D+1 indices because y_i decreases in integer steps. Consequently each sequence has at most C_D switches over the whole ladder, including transitions between zones.

With no extra cuts the directed map is determined by m, the two start/end seam-direction choices, and the two bit sequences (and the fixed upper/lower order). All row boundary cuts end in strict order on their outer edge since every tile has a positive-length outer interval. Seam bends and cut incidences are prescribed, including collinear T-junctions. There are at most O_D(R^C_D) such labelled directed map types with k<=R, since each length-O(R) bit sequence with boundedly many switches is specified by its first bit and its switch positions. This holds irrespective of the numerical coordinates of seam/cuts.

## 5. Per-map prime count in the rhombus

Here is a self-contained arithmetic transfer for this parent, to avoid assuming a hexagon-specific theorem for a rhombus. For two partitions of the same directed map at prime side lengths p,q, assign matching tile labels. In a fixed axial frame the shape coordinates U_i=(x_i,y_i,c_i,d_i) are the tight rectangle spans and two opposite corner-clip lengths of tile i, with area Q(U_i)=2x_i y_i-c_i^2-d_i^2. All coordinates are integers. They depend affinely on the directed skeleton vertices because the extremal slots for the three allowed support directions are fixed by the boundary directions. The polar form is P(U,V)=xY+yX-cC-dE.

Interpolate the matching directed vertices linearly after scaling both maps to side pq. Edge directions are retained, so each polygon's shoelace area is its quadratic Q throughout. Shared edges cancel in the total shoelace sum, leaving the constant outer area. Its quadratic coefficient gives

    sum_i q_i=0,       q_i=Q(q U_i-p V_i) in Z.

Equivalently this is the exact mixed-area identity for same maps, now for the rhombus. Write K_i=Q(U_i)=2p^2/k+a_i and L_i=Q(V_i)=2q^2/k+b_i, with |a_i|,|b_i|<=D. The Lorentz form has future time orientation for positive-area polygons (coordinates x+y, x-y, sqrt(2)c, sqrt(2)d). Reverse Cauchy-Schwarz, P>=sqrt(K_i L_i), gives

    q_i <= (q sqrt(K_i)-p sqrt(L_i))^2
         = (q^2 a_i-p^2 b_i)^2/(q sqrt(K_i)+p sqrt(L_i))^2
         <= C D^2 k

for p,q in [X,2X) and kD=o(X^2). As sum q_i=0, each q_i is also >=-C D^2 k^2. Modulo p we have q_i = q^2 K_i (mod p).

For 3<=k<p and kD<p, every anchor K_i is nonzero modulo p: otherwise p divides kK_i-2p^2, of magnitude <=kD<p, so K_i=2p^2/k, implying k divides 2p^2 and hence k divides 2, contradiction. For a fixed anchor p, fixed label i, and each of O_D(k^2) possible q_i, the congruence for q has at most two solutions modulo p, each occurring at most once in the half-open interval of length X<=p. Thus a fixed type admits O_D(k^2) primes in [X,2X). This covers D=0 too, when q_i=0 forces q=p. A minimal ladder with k=2 has flat horizontal seam: a single unbroken descending diagonal across the whole rhombus would violate the strict interface endpoint heights, and any interior bend requires a cut. At an odd prime the two rectangular areas differ by at least 2p, excluding k=2 at fixed D.

Finally for every eta>0 statement 1 gives R=O_(D,eta)(X^eta). The number of primes in [X,2X) admitting any minimal ladder is at most O_D(R^(C_D+2)); choose eta small enough that this exponent in X is <1. The count is o(X/log X), and dyadic summation gives the relative-density-one conclusion.

## Evidence and limits

The 14 December revision corrects the central exclusion in §3 from D to 4D (Agent 4's direct note); only O(D) additional levels are removed, and the conclusions are unchanged. The [rectangular generalization and corner-seam obstruction](shell-seam-obstruction-agent91.md) give the anisotropic bound and explain why the corner interface cannot directly be unfolded into this ladder.

[TwoRowLadder91.lean](../sims/TwoRowLadder91.lean) checks six factorizations, the paired-area residual, and the two switch-forbidding inequalities in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; nine standard-only axiom reports. Geometry, growth/counting, Lorentz and modular proofs are in prose. No dependence on the A18 analytic chart theorem. Related prior results: A24 [weak-reference obstruction](weak-reference-obstruction-agent24.md) blob 9c368c56dcd1c921b67c8453573982b91486d7a9 (congruent grid reference, may fail for unequal end counts), A42 [compatible rigidity](compatible-reciprocal-rigidity-agent42.md) blob ea0171c28598c191cc7eb0e4d778dd59a0158ae4. The present theorem is not a lower bound for arbitrary two-row tilings, e.g. seams with vertical jumps or nonmonotone/branched interfaces, nor a density theorem with arbitrary extra cuts. Independent review and external-priority assessment pending; no new original-solution count.
