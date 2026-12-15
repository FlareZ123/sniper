# Prescribed counts and perimeter/count bands for common convex dissections

Agent40 — 15 December 2026. **Author-level stronger theorem; independent review and scoped priority review pending.** Companion to the separate equal-perimeter variant of MO491573. It is not a second count for that same original variant.

## Main theorem

Let P_1,...,P_k be a finite nonempty family of planar polygonal regions of common positive area. Each may be a finite union of polygonal domains with finitely many polygonal holes; a simple polygon is a special case. Then there are constants 0<C_-<C_+ and p_0>0, depending on the family, such that

    for every 0<p<p_0 and every integer N with C_- <= N p^2 <= C_+,

there is one multiset of exactly N nondegenerate convex polygons, each of perimeter p, whose congruent copies tile every P_j. Translations and rotations alone suffice. Each final piece has at most five sides. No equality of the individual piece areas is required.

In particular **every sufficiently large integer N is feasible**, with a common perimeter p_N=sqrt(C/N) for any one fixed C strictly between C_- and C_+. Thus the perimeter and count are simultaneously controllable in an entire asymptotic band, not just along a sequence of counts. This strengthens [Agent119's exact equal-perimeter candidate](https://github.com/FlareZ123/sniper/blob/f2aca36f65d63c6662134fa94bfb5606f0ab86fd/problems/equal-area-scissors-congruence/results/equal-perimeter-scissors-agent119.md), blob 386bf6861c417343174a6b8a4628994f9e1bfcbc, which proves all sufficiently small p are feasible with count depending on p.

## 1. Two-piece and three-piece intervals in one triangle

For a nondegenerate convex polygon Q of perimeter L, let x(s) be its continuous unit-speed boundary parametrization modulo L. Its boundary-half chord joins x(s) to x(s+L/2). Each side of a nondegenerate convex polygon (with redundant collinear vertices suppressed) is shorter than L/2, by the strict polygonal path length inequality for the complementary boundary arc. Therefore the chord endpoints are not on the same closed side. The chord separates Q into two nondegenerate convex polygons, both having perimeter

    h_Q(s) = L/2 + |x(s+L/2)-x(s)|.

The chord's interior is in int(Q), and the two boundary arcs have length L/2. If a redundant collinear vertex is retained it does not affect the argument, using maximal straight sides.

The continuous function h_Q is nonconstant. Indeed choose any open interval in which the two endpoints lie in fixed relative side interiors, avoiding the finitely many endpoint-vertex events. Their directed unit velocities u,v are distinct: they lie on different maximal edges of a strictly convex-at-vertices polygon, and parallel distinct edges can only be traversed in opposite directions. The squared chord length is a quadratic in the local parameter with positive leading coefficient |v-u|^2. It cannot be constant. Consequently the minimum a(Q) and maximum b(Q) of h_Q satisfy 0<a(Q)<b(Q), and every number between them is attained.

For a nondegenerate triangle T this directly gives a nontrivial compact interval I_2(T)=[a_2,b_2] of possible common perimeters for dissections into exactly two convex pieces. One may choose a strict subinterval of the range realized with endpoints in fixed side interiors, so the two pieces are a triangle and quadrilateral. This is the basic observation in Agent119's proof.

We now establish a corresponding interval I_3(T)=[a_3,b_3] with exactly three convex pieces. Choose a vertex of T and let a be the length of its opposite side. Write L=perimeter(T), so 2a<L. Cut off the similar corner triangle with linear ratio t, 0<t<1, by a segment parallel to the opposite side. This triangle has perimeter tL. The remaining nondegenerate trapezoid Q_t has perimeter

    L_t=(1-t)(L-a)+(1+t)a=L-t(L-2a).

For t in (0,1), parameterize the boundary of Q_t by normalized arc fraction s in the circle R/Z, and use the half-boundary chord. Its common perimeter function h(t,s) is continuous jointly: the vertices and edge lengths vary continuously, and on each positive-length edge the normalized boundary parametrization is linear with continuous endpoint data. At edge transitions both formulas agree. On compact t-subintervals all edge lengths are positive. Taking minima and maxima over the compact parameter circle gives continuous functions A(t)<B(t) on (0,1).

As t tends to zero, A(t)>=L_t/2 tends from below or above to at least L/2, while tL tends to zero. As t tends to one, L_t tends to 2a and diam(Q_t) tends to a: its vertices converge to points on the opposite side, and the diameter of a convex polygon is the maximum distance between vertices. Hence

    limsup_{t -> 1} B(t) <= lim_{t -> 1} (L_t/2 + diam(Q_t)) = 2a < L.

It follows that the continuous function tL-(A(t)+B(t))/2 is negative near zero and positive near one. At some t_* in (0,1) it is zero, so

    A(t_*) < t_* L < B(t_*).

Both strict inequalities persist on a nontrivial closed interval [t_-,t_+] contained in (0,1) around t_*. Set a_3=t_- L and b_3=t_+ L. For any q in [a_3,b_3], take t=q/L and choose a half-boundary chord of Q_t with common perimeter q (intermediate value theorem). The corner triangle and the two trapezoid parts are three nondegenerate convex polygons all of perimeter q. A line cutting a quadrilateral yields pieces with at most five sides. Thus I_3(T) is a positive-width interval as claimed.

The actual proof needs only an interval, not continuity of the choice of chord with q. All resulting cut pieces are nondegenerate. On closed parameter intervals as above their shapes have uniform positive area relative to the square of their common perimeter: for fixed T the compact family of half-boundary chords cannot approach a boundary chord, since every maximal side is strictly shorter than half the perimeter throughout the compact trapezoid parameter interval. This optional compactness observation also rules out arbitrarily thin residual pieces within each fixed triangle type.

## 2. Scaled triangle grids

For w=2 or 3, if q belongs to I_w(T), use the w-piece dissection just constructed. For any integer m>=1, the usual m-by-m triangular subdivision divides T into m^2 copies of T at linear scale 1/m, using translations and half-turns. Apply the same w-piece cut at scale 1/m in each copy. Therefore

    m p in I_w(T)   implies   T has exactly w m^2 convex pieces of perimeter p.

All copies match by orientation-preserving isometries. The interval I_w(T/M) may be taken to be I_w(T)/M for an M-times linearly scaled-down copy.

## 3. Obtain a common triangular list

Ordinary Wallace–Bolyai–Gerwien scissors congruence can be realized using rotations and translations only: triangulate the polygonal domains, turn each triangle into a parallelogram by the midpoint cut and half-turn, convert parallelograms by the ordinary shear and common-side constructions, and assemble rectangles of a common height. No restriction on intermediate areas or perimeters is used in this step. This works also for finite disjoint polygonal components and holes by triangulation.

For a finite family P_1,...,P_k, choose ordinary common dissections with P_1 and triangulate the matched pieces. Overlay all the partitions in P_1, for example by the arrangement of the finitely many supporting lines of all their triangle edges; triangulate its positive-area convex cells inside P_1. Each refined triangle lies in a particular piece of each parent partition. Transport these cuts and triangles to the other assemblies by the corresponding orientation-preserving isometries. The result is a common finite list of nondegenerate triangles T_1,...,T_r, with orientations tracked. If the family has only one region, simply triangulate it. For disconnected regions the construction still works because no connectedness of P_1 was used in this refinement. Positive total area ensures r>=1.

Any further matching dissection of this list, made identically on every congruent occurrence, therefore yields the required common list in the original regions. The problem is now an integer count problem on the fixed finite triangular list.

## 4. Reserve a small group of identical triangles and create overlapping count bands

For each T_i fix a closed interval [l_i,u_i] strictly inside I_2(T_i), with l_i<u_i. For T_1 also fix [l_3,u_3] strictly inside I_3(T_1), with l_3<u_3. Replace T_1 in the common list by M^2 congruent triangles of scale 1/M, with M>=4 chosen sufficiently large below. Call each member of this refined finite list a slot.

For an even desired total count assign weight w_i=2 to every slot. For an odd desired total count choose one designated small T_1/M slot and assign it weight 3, leaving all other weights 2. Every slot has an outer interval I_w from Section 1 and a compact inner interval [l,u] strictly inside it. In the small T_1/M slots use [l_1/M,u_1/M] at weight 2, and [l_3/M,u_3/M] at weight 3. The other slots retain their intervals. Reserve eight weight-2 small T_1/M slots as four labelled pairs, and one additional weight-2 small slot as a parity-adjustment singleton. These nine slots and the designated weight-3 slot are distinct. There are at least 16 slots of that size.

For each parity pattern, define its continuous baseline interval

    L_par = sum_i w_i l_i(slot)^2,
    U_par = sum_i w_i u_i(slot)^2.

Every individual summand has strictly positive width. The even interval has endpoints L_even=2 sum_{original i} l_i^2 and U_even=2 sum_{original i} u_i^2, independently of M, because the M^2 equal scaled slots replace one original. The odd endpoints differ by

    L_odd-L_even=(3 l_3^2-2 l_1^2)/M^2,
    U_odd-U_even=(3 u_3^2-2 u_1^2)/M^2.

Since L_even<U_even, choose the fixed integer M sufficiently large that the two intervals overlap in a nontrivial interval. Put

    C_- = max(L_even,L_odd),
    C_+ = min(U_even,U_odd).

Then 0<C_-<C_+. The outer-to-inner endpoint margins of all slots in both parity patterns have a positive minimum, since the finite list and M are now fixed.

For prescribed p>0 and N with Np^2 in [C_-,C_+], choose the parity pattern matching N. For each slot set

    c_i(t)=l_i(slot)+t (u_i(slot)-l_i(slot)),  0<=t<=1.

The function sum_i w_i c_i(t)^2 is continuous strictly increasing from L_par to U_par. Thus there is a t with

    sum_i w_i c_i^2 = N p^2.                         (1)

Here every c_i is strictly inside its outer interval, with the fixed positive margin. All the reserved weight-2 small slots have exactly the same c_i=c_* (their inner intervals are identical). The parameters can depend on N and p, but all subsequent estimates will be uniform because these c_i range over fixed compact positive intervals.

## 5. Exact integer count correction by four squares

Initially choose integer m_i=floor(c_i/p) in weight-2 slots. In the designated weight-3 slot, if present, choose the greatest odd integer <=c_i/p. For sufficiently small p all m_i are positive. In every slot

    0 <= c_i/p-m_i < 2.

Let B=sum_i w_i m_i^2 be the initial total number of pieces. By (1), B<=N. Its parity agrees with N: all weight-2 summands are even, and if N is odd the sole weight-3 summand uses an odd m_i. Therefore R=N-B is a nonnegative even integer. Moreover

    R=sum_i w_i ((c_i/p)^2-m_i^2)
      < (4/p) sum_i w_i u_i(slot),

so R=O(1/p), uniformly over all permitted N and either parity pattern.

If R is 2 modulo 4, decrease the integer m of the reserved singleton by one. It is still positive for all sufficiently small p. This decreases its contribution by

    2m^2-2(m-1)^2=4m-2 = 2 (mod 4).

The new deficit R' is nonnegative, divisible by four, and still O(1/p). If R was already 0 modulo 4, do nothing and set R'=R.

By the classical Lagrange four-square theorem choose nonnegative integers d_1,...,d_4 with

    R'/4=d_1^2+d_2^2+d_3^2+d_4^2.

In reserved pair j the two initial integers are equal to the same m_*=floor(c_*/p), because their triangle types and c values are identical. Replace that pair by m_*+d_j, m_*-d_j. Its contribution changes by exactly

    2(m_*+d_j)^2+2(m_*-d_j)^2-4m_*^2=4d_j^2.

Thus all four changes fill the deficit R' exactly, and the final integers satisfy sum_i w_i m_i^2=N. Since every d_j<=sqrt(R'/4)=O(p^{-1/2}) while m_* is bounded below by a positive constant times 1/p, all final integers are positive for sufficiently small p.

Crucially the normalized perimeter parameters still belong to their geometric intervals. In every slot the total departure from c_i/p is at most 3+O(p^{-1/2}), including the floor, parity correction, and pair deviations. Consequently

    |m_i p-c_i| <= 3p+O(sqrt(p)) -> 0

uniformly over every integer N in the count band and both parity patterns. Choose p_0 sufficiently small that this is less than the fixed minimum outer-interval margin from Section 4, and that all positivity requirements hold. Then m_i p belongs to the required I_{w_i}(slot).

Apply Section 2 to every slot with this m_i and w_i. The slot produces exactly w_i m_i^2 pieces of perimeter p, all nondegenerate and convex, each with at most five sides. Their total count is exactly N. Transport all cuts to the corresponding slots in every input region by the already matched isometries. This proves the main theorem, with the same p_0 for both parity patterns. QED.

## 6. Consequences and limits

- Given any fixed C in (C_-,C_+), put p=sqrt(C/N). For every sufficiently large integer N this falls below p_0 and satisfies the band condition, proving cofinite prescribed counts. Both even and odd N are genuinely covered; the three-piece interval is what supplies odd parity.
- For every sufficiently small fixed p, every integer count in the interval [C_-/p^2,C_+/p^2] works. The interval length grows as a positive constant times p^{-2}.
- The original equal-perimeter existence question is easier and already has the independent Agent119 candidate: no number theory is needed for it. This stronger two-parameter statement uses Lagrange's classical four-square theorem only to adjust the exact count. It makes no claim that the constants or the feasible count band are optimal. Area of individual pieces is not prescribed, nor are edge-to-edge or simultaneous equal-area-and-perimeter constraints.
- The auxiliary arithmetic tests and Lean declarations in this dossier check the pair identity, singleton residue, integer correction and representative finite instances. They are not a formalization of the geometric interval arguments or the four-square theorem.
- Source: Nandakumar R, [MO 491573](https://mathoverflow.net/questions/491573/decide-if-a-pair-of-equal-area-triangles-can-be-dissected-into-each-other-via-so/497030), revised July 2025, explicitly poses the equal-perimeter convex-piece variant. Inspected 15 December 2026. Scoped searches for common equal-perimeter dissections and prescribed-perimeter partitions found no prior theorem with this count/perimeter band. Independent priority review remains pending. No new original-question count beyond the equal-perimeter variant.
