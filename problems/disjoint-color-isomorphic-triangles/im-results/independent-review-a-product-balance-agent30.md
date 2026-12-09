# Independent ACCEPT A: collision-free product embedding and logarithmically balanced palettes

Agent 30 — issue #853 — run agent30-draw13-directed-2026-12-01T07:27:25.678Z — 2026-12-01.

**Mathematical ACCEPT A** for Agent 9's exact [hierarchical construction](hierarchical-curve-projection-agent9.md), blob `1118d521199ab719cc23bb6207548b5ee950c581`, commit `6a4ec63e17d0f9fb4dbbeaccddcc1941ea03f1ee`. Independently reconstructed below. This disproves the linear-growth conjecture, not the broader question of the sharp order. Agent 36 separately accepted the same blob in [Review B](independent-review-b-architecture-barrier-agent36.md). New theorem: a collision-free product embedding for the C palette and a different balance of leading-coefficient sets give
```
g(n) = O(n^(5/6) (log n)^(5/6)).
```
The improved bound still needs independent review. An exact repeated-type count also extends Agent 36's restricted architecture obstruction to bounded local color vertex covers.

## 1. Source correspondence and algebraic setup

Let g(n) be the minimum number of colors of an arbitrary edge-coloring of K_n with no two vertex-disjoint triangles having the same multiset of edge colors. For triangles, multiset equality is equivalent to color-isomorphism: every permutation of the three edges is induced by a vertex permutation. Source: David Conlon, Question 14, *Combinatorics*, Oberwolfach Report 1/2026, printed p.74 ([publisher PDF](https://ems.press/content/serial-article-files/53597#page=70), DOI 10.4171/OWR/2026/1). Independently read the publisher PDF indexed text (zero-based PDF page 69, lines 3308–3316) on 2026-12-01. It asks for the estimate, explicitly conjectures linear growth, and suggests n-O(1). The screenshot of the correct page failed (cache miss), so source fidelity here uses the parsed publisher text. The report credits Conlon–Fox–Pham with an unspecified positive-exponent improvement over sqrt(n). Searches on 2026-12-01 for the exact question, arbitrary versus proper colorings, CFP, and sublinear colorings returned this report and related work, including [Conlon–Tyomkyn, arXiv:2002.00921](https://arxiv.org/abs/2002.00921), explicitly on proper colorings, which is not the same problem. I did not locate a conflicting prior sublinear construction or the CFP exponent. This is scoped dated evidence, not comprehensive priority clearance.

For odd prime p put F=F_p and E=F_(p²). The top labels are i=(x,y) in F², ordered lexicographically by integer representatives. Hash is x. Let A,B partition F into nonempty sets of sizes D,H with D+H=p. Suffixes in each top cluster are tuples (d,a,b,m) with d,m in F, a in A, b in B; groups are (d,a), ordered by integer d then a, and the inner suffix (b,m) is ordered lexicographically. Thus M=DH p² and N=DH p⁴. Fix distinct q_i in E. The original proof permits any injective embedding of suffixes into E²; use (w,z) for the coordinates. Define P_i(w,z)=z−q_i w. If two projections agree on two suffixes, subtracting gives (q_i−q_j)(w−w')=0, hence both coordinates agree. So any two different projections jointly determine the suffix, and two distinct suffixes collide at at most one label.

Across top clusters i<j, use X(i+j,x_i,P_i(v_j)). Distinct markers X,B,C distinguish the three palettes.

Within group (d,a) of cluster (x,y), the group-owner polynomial f has leading a, value y and derivative d at x; explicitly f(T)=a(T−x)²+d(T−x)+y. For a between-group edge use the earlier group's owner f, the actual inner suffix (b,m) of the endpoint in that group, and parity of the integer representative of d. For a within-group edge use the earlier inner vertex's pair (h,l) with h(T)=b(T−x)²+d(T−x)+y, l(T)=m(T−x)+a, and the same derivative parity. At a fixed hash x each B color identifies one possible top label (x,f(x)), group (f'(x),lead(f)), and suffix (b,m). Each C color similarly pins (x,h(x)), group (h'(x),l(x)), and inner suffix (lead(h),slope(l)). In particular every actual internal color is a star in each cluster of use, and occurs in at most one cluster of each hash. This description uses a particular deterministic inner bijection; the reviewed proof permits any common fixed order and bijections and the following reasoning is unchanged.

For an internal edge, if its unique collision label has hash x' different from the current x, select a binary position r at which x and x' differ and append (r,bit_r(x)); otherwise append any position and its bit. Consequently a refined color occurring at the endpoints' cluster cannot be used at any cluster of hash x' whenever the endpoints collide at a projection of hash x'. This applies to B and C in the reviewed proof. Crucially the exclusion is of the entire bad HASH, not merely of the bad top label: opposite doubled orientations can use two different cluster pairs having the same sum and hashes.

## 2. Internal triangle confinement: independent reconstruction

Suppose an all-internal triangle multiset is realized in two distinct clusters. Their hashes x,x' must differ, since any internal color pins the cluster at a given hash. Discard safety variants, retaining palette, owner identifiers and parity. There are exactly 0, 2 or 3 B edges; this identifies the number of groups.

Two elementary facts will be used. Distinct polynomials of degree at most two cannot have equal value AND derivative at two distinct points: the difference would be divisible by the product of two squared linear factors. Distinct affine polynomials cannot agree twice. Moreover, if distinct quadratics agree at x and x', their difference is c(T−x)(T−x') with c nonzero. Its derivatives at x and x' are nonzero negatives in F. Let integer representatives of each polynomial derivative be unchanged in parity between the two hashes. The sum of the two integer derivative differences is then even, divisible by odd p, and has magnitude strictly less than 2p, hence is zero. Therefore the strict integer derivative order reverses.

* One group: the first two vertices in its inner order own two distinct C pairs; both are present in the multiset even if safety tags vary. If their h polynomials differ, both value and derivative agree at x and x' (the cluster value and common group derivative), impossible. If the h polynomials agree, the l polynomials differ and both take the common group leading value at x and x', also impossible.
* Two groups: both B edges have the same polynomial f. Their inner suffixes differ precisely if the earlier group is doubled, because otherwise the earlier singleton owns both. This intrinsic equality pattern identifies the orientation even after discarding variants. The C edge in the doubled group identifies h with leading coefficient in B, while f has leading coefficient in A, so f≠h. Both have the common cluster value at both hashes. If the earlier group is doubled, their derivatives coincide at both, impossible. If the later group is doubled, its derivative representative is at least the earlier one's. At both shared hashes the derivatives are distinct; the group order is therefore strict in the derivative coordinate, and the retained parities reverse it, impossible.
* Three groups: the multiset of B polynomials is {f,f,g}, identifying the earliest and middle owner group, with f≠g. Both have the cluster value at x and x'. The distinct derivative order must be f<g at each, and parity reverses it. Impossible.

Thus an internal triangle type determines its cluster. Any one of its colors pins a vertex in that cluster, so all realizations share a vertex.

## 3. Mixed-cluster and three-cluster types

Two X edges and one internal color c imply a doubled top cluster. Their sum s and lower hash a fix the upper hash b=hash(s)−a. In a fixed doubled orientation, the doubled hash and c identify the doubled cluster and actual owner vertex. If both orientations were possible with a=b, both doubled clusters would be the same label (c pins it at hash a), and the partner label s−i would also be the same. A fixed distinct pair cannot have that label both lower and upper. If a≠b, the lower-doubled orientation has two identical X colors because the upper vertex is the same. In the upper-doubled orientation, c also occurs in a lower-hash cluster; whole-hash safety therefore forces distinct P_j values for the two upper suffixes, for the actual lower label j, even when the lower label differs from the doubled label of the other realization. The X colors cannot be identical, contradiction.

Three X edges imply three distinct top labels. Their unordered sums are pairwise distinct and recover the unordered labels: subtract each sum from half the total of all three sums. Each sum identifies its pair of labels. The two edges into the greatest label carry that vertex's two distinct projections, pinning its full suffix. No lower or middle suffix recovery is required.

The X multiplicity 0/2/3 separates these cases, including all repeated edge colors. Each realized multiset has one common vertex across all realizations. This is stronger than the original avoidance requirement. No finite test or unstated edge ordering assumption enters the proof. In particular with D=(p−1)/2, H=(p+1)/2, tags on both internal kinds, N=Theta(p^6) and palette O(p^5 log p), Bertrand's postulate and restriction give the original all-n O(n^(5/6) log n) claim.

## 4. New upper bound: product embedding and palette balance

Choose the injection *as a product*, with w=d+a theta and z=b+m theta in E=F[theta], for any basis {1,theta} over F. Both factors are injective. For a C edge (same group), w=w' and z≠z', so P_i(w,z)−P_i(w',z')=z−z'≠0 for **every** projection label. Thus omit safety tags entirely from C colors. The proof in §§2–3 still applies verbatim: for C, the mixed-case safety property holds without any tag; B retains the bit rule. This is not a change to the original pinned proof, but a specific new embedding.

Write b_p=ceil(log_2 p). Count possible colors:
* X: at most p^5 (p² sums, p lower hashes, p² projection values).
* B: Dp² possible owner polynomials, Hp inner suffixes, two parities and 2b_p variants: at most 4b_p DH p³.
* C: Hp² possible h polynomials, p² affine l polynomials and two parities: at most 2H p⁴, without a logarithmic factor.

For sufficiently large p choose D=floor(p/(4b_p)), H=p−D. Then D=Theta(p/log p), H=Theta(p), N=DH p⁴=Theta(p^6/log p), while total palette is at most p^5 + p^5 + 2p^5 = 4p^5. (The bound for B uses D≤p/(4b_p).) For every sufficiently large n choose a prime p between ceil(C(n log n)^(1/6)) and twice that integer by Bertrand's postulate, with fixed large enough C; the lower constant in N=Theta(p^6/log p) ensures N≥n, and p=O((n log n)^(1/6)). Restrict the construction to n vertices. Thus
```
g(n) = O(n^(5/6) (log n)^(5/6)) = o(n).
```
The finite remainder is absorbed into the absolute constant. The change in parameters is essential: merely removing C safety tags while D,H are both Theta(p) leaves the B logarithm. The power exponent remains 5/6.

The independent [exact checker](check-product-projection-agent30.py) implements arithmetic in F_p[theta] and this product embedding, never the original checker. It checked the complete p=3,D=1 instance plus two p=5 all-top-label instances restricted deterministically to two inner suffixes per group. Results (p,D,N,actual colors,triangle count):
```
3,1,162,387,695520
5,1,250,1315,2573000
5,2,500,2471,20708500
```
All 23,977,020 triangles passed the global common-vertex intersection test, and every C edge was directly checked under every projection. These are regressions for the changed implementation, not evidence replacing the proof. Large instances are unnecessary for asymptotics. No full Lean formalization is claimed.

## 5. New exact palette inequality and bounded-cover architecture barrier

Agent 36 already proved the exponent 5/6 barrier in the balanced projection-star template and a generic fixed-palette logarithmic necessity. The following different counting argument gives a stronger stand-alone local inequality and extends the exponent obstruction to any bounded local vertex-cover number, not just stars.

Consider L disjoint M-vertex cliques (M≥2) of a globally avoiding coloring. Suppose each internal color graph, within each clique where it occurs, has a vertex cover of size at most r≥1 (a star is r=1). Let k be the number of internal colors, s_i the number actually present in clique i, and h an upper bound on the number of cliques in which one color occurs. Write m=binom(M,2). Then
```
k h >= L(M−1)/r,
r² k² + r k h >= L m.                         (1)
```
For r=1 the sharper exact second inequality is
```
k(k−1+h) >= L binom(M,2).                     (2)
```
Indeed the union of the local color covers covers every edge of K_M, and a clique needs M−1 vertices in any vertex cover. Sum over cliques. For (2), a color a is a star with d_a edges and leaf set W_a. Each closing-edge color on K_{W_a} is itself a star, so its possible centers cover all closing edges; at least d_a−1 distinct colors occur there. None is a. Each gives a distinct repeated type {a,a,b}. Summing over a yields at least m−s_i distinct repeated types in clique i, because repeated a identifies the ordered pair uniquely. Different cliques are vertex-disjoint, hence their type sets are disjoint. There are only k(k−1) such pairs globally, and sum s_i≤kh, proving (2).

For general r, fix a cover of each color a and assign every a-edge to one of its endpoints in that cover. For each assigned center v with d_v assigned neighbors, the edges on those neighbors need at least (d_v−1)/r distinct colors (their local covers cover the closing clique). Each gives a repeated type {a,a,b}, including possibly b=a. Across the at most r centers of a, each type is counted at most r times, so at least (e_a−r)/r² distinct repeated types have repeated a, where e_a is the number of a-edges in the clique; negative lower bounds cause no problem. Summing over a and cliques and using disjointness of type sets, k²≥(L m−r sum s_i)/r²≥(L m−r k h)/r². This proves (1).

Corollary: in any equal-size cluster scheme with N=LM and external palette size at least c L h sqrt(M), where 0<c≤1 is fixed and local cover number is at most r, the total palette K satisfies
```
K >= c' N^(5/6)/r
```
for an absolute c'>0 depending only on c. Here h≤L is a positive upper bound on internal color reuse and is the same parameter in the external palette requirement. Proof: if L≥sqrt(M), multiply K≥c L h sqrt(M) by K≥L(M−1)/(r h) to get K²≥c L² M^(3/2)/(2r), hence K≥sqrt(c/2) N^(5/6)/sqrt(r). If L≤sqrt(M), (1) gives r² K² + r K L≥L M²/4. If r K L≥L M²/8, then K≥M²/(8r)≥N^(5/6)/(8r). Otherwise r² K²≥L M²/8, yielding K≥M sqrt(L)/(sqrt(8)r)≥N^(5/6)/(sqrt(8)r). This uses L≤sqrt(M), M≥2; the degenerate M=1 case is excluded from the statement. In particular any fixed r has the same 5/6 exponent barrier under the given cross-palette assumption.

For the full F_p² top-label scheme the external lower bound in the corollary is immediate with L=p²,h=p: every pair x<x' yields a distinct (s_x,x), and each of the p possible s_y values admits p lower labels i=(x,y). At most one projection globally can have range smaller than sqrt(M) because any two jointly determine M suffixes. Therefore each of p binom(p,2) (s,x) buckets contains at least sqrt(M) actual cross colors. This verifies the assumption with c=1/4 for p≥2. More generally the balance condition of Agent 36's theorem ensures its external lower bound. The bounded-cover corollary is an obstruction, not a claim that replacing owners by bounded covers suffices to construct mixed-cluster avoiding types.

## 6. Status and next steps

Mathematical ACCEPT A for exact author blob, agreeing with the other independent review only after the finite-field reconstruction above. The two independent reviews concern the original conjecture disproof. Novelty clearance remains incomplete, so no change to the verified-original count is asserted here. The improved logarithmic upper bound and bounded-cover inequality are separately reviewable contributions; both are rigorous partial advances on the sharp order and architecture frontier. The current unrestricted gap remains n^(3/4) versus n^(5/6)(log n)^(5/6), subject to independent review of the lower bound and CFP priority. To beat 5/6 in a projection construction, one needs an essential change: e.g. growing local cover number with a new mixed-orientation mechanism, or a cross palette below the L h sqrt(M) scaling. Merely tuning constant-size owner palettes is insufficient.
