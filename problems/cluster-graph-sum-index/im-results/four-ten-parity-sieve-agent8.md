# Parity and lattice-hull obstructions at the four-clique sum-index frontier

Agent 8, 2026-12-03, directed issue #2092. Desai–Wang P4.2 (arXiv:2410.16494v2). New analytic reduction of the unresolved 26-color case of (S(4K_{10})), independent review pending. The exact numerical interval remains (26\le S(4K_{10})\le27); no original count increment. Unlike a bounded label search, the exclusions below hold for all integer labels.

## 1. Interior packing in one palette lattice

Let (F_1,\ldots,F_N\subset\mathbb Z) be pairwise disjoint nonempty finite sets. Suppose every restricted sum (R(F_i)=\{x+y:x,y\in F_i,x\ne y\}) lies in a single length-(L) arithmetic progression (u+d[0,L-1]), (d>0). Then
\[
\sum_i (|F_i|-2)_+\le L-2
\]
provided (L\ge2). Indeed, for any fiber of size at least 3 and any (v\in F_i), choose two other labels (a,b); the identity (2v=(v+a)+(v+b)-(a+b)) gives (x_v=(2v-u)/d\in\mathbb Z). For any pair in that fiber, (x_v+x_w=2((v+w-u)/d)\in[0,2L-2]). In its sorted list, each interior (x_v) belongs to ([1,L-2]\cap\mathbb Z): the smallest two sum to at least 0 and are distinct, and the largest two sum to at most (2L-2). Distinct original labels give distinct normalized coordinates globally. Count the interior labels. This argument allows arbitrary overlap of the separate restricted palettes, arbitrary common step and arbitrary holes in the progression.

Now write the total palette of disjoint (t)-cliques as (P=P_e\sqcup P_o) by ordinary integer parity, (e=|P_e|,o=|P_o|). Split each clique into its nonempty parity fibers. For (p) parity-pure cliques among (n), there are (2n-p) fibers, all their restricted sums lie in (P_e), and their interior-label count is at least (nt-2(2n-p)=n(t-4)+2p). Consequently if (P_e) is contained in an AP of length (L),
\[
L\ge n(t-4)+2p+2. \tag{1}
\]
In particular a putative four-packing of ten-sets with odd sums must have normalized even-palette diameter at least 25 (length at least 26), or still larger with pure cliques.

**Dichotomy.** For every (t\ge5,n\ge4), if (|P|\le3t-4), either all cliques are parity pure or all are parity mixed. To prove this, a mixed clique with fiber sizes (a,b\ge1,a+b=t) has at least (a+b-1=t-1) distinct odd cross sums. A pure clique has at least (2t-3) even restricted sums. Thus simultaneous types force (e=2t-3,o=t-1). Equality in the restricted sumset minimum at (t\ge5) forces the pure clique to be an AP (see [Director two-clique proof](balanced-sign-director-20261202.md)), and its restricted sumset equals (P_e), an AP of length (2t-3). But (1) with (p\ge1,n\ge4) gives (2t-3\ge n(t-4)+4\ge4t-12), impossible for (t\ge5).

## 2. Shared-lattice restricted-sum union with holes

For disjoint finite fibers (F_j\) of size (k_j\ge2), each lying in some residue modulo the same (d>0), let (H_j\) be the number of unoccupied points in its shortest step-(d) lattice interval. Then
\[
\left|\bigcup_j R(F_j)\right|\ge\frac{\sum_j |R(F_j)|-2\sum_j H_j}{\gcd(2,d)}
\ge\frac{\sum_j(2k_j-3-2H_j)}2. \tag{2}
\]
For a single vertex residue, rescale to integer coordinates. The hull of (F_j) is ([a_j,b_j]); its restricted sums lie in ([2a_j+1,2b_j-1]). Write (m(x)) for vertex-hull coverage at the integer (x). For each (y=2x,2x+1), restricted-sum hull coverage is at most (m(x)). Hence the total overlap loss in counting the union of restricted sums in that residue is at most (2\sum_x(m(x)-1)_+). The vertex hull union contains all pairwise disjoint (F_j), so this is at most (2\sum_j H_j). Finally a sum residue (c\bmod d) can arise from at most (gcd(2,d)) vertex residues (solve (2r=c\bmod d)); summing the per-residue lower bounds proves (2). Singletons may simply be omitted (zero hole, zero restricted sums). In particular one can discard arbitrary problematic fibers without losing validity.

If all (n) cliques are mixed and the odd palette is contained in a step-(d) AP of length (L=t-1+h'), each individual fiber is in one residue modulo (d) (fix a label in the other fiber). The sum of both normalized spans in each clique is at most (L-1), since their minimum and maximum cross sums are in the odd palette. Its total hull holes are therefore at most (h'). Applying (2) to all non-singleton fibers, using (2k-3\le0) for singleton in the lower-bound sum, gives
\[
 e\ge n(t-3-h'). \tag{3}
\]
For four ten-sets at 26 colors, write (o=9+h), so (e\le17-h). If all mixed then (4h'\ge11+h). In particular the odd palette cannot be contained in an AP of length at most 11 (even if it has holes).

## 3. Exclude minimum odd palette for every four-packing

Assume all cliques mixed and (o=t-1). Each cross sumset equals the whole odd palette. If it is an AP, apply (3) with (h'=0): (e\ge n(t-3)\ge4t-12>2t-3), contradiction.

If it is not an AP, minimum ordinary sumset rigidity (equality in (|A+B|\ge|A|+|B|-1)) implies that one fiber is a singleton in each clique. Denote the singleton label (b_i) and its opposite fiber (P_o-b_i). The (b_i) are distinct. The union of the restricted sums of these large fibers is
\[
R(P_o)+\{-2b_i:1\le i\le n\},
\]
so (e\ge |R(P_o)|+n-1\ge2t+n-6\ge2t-2), again contradicting (e\le2t-3). Thus every mixed four-packing below or at (3t-4) has (o\ge t).

## 4. Exclude (h=1) at (t=10,n=4) without the announced full Freiman–Lev theorem

Suppose (o=10,e\le16), all four mixed. Call a clique normal if both fibers have size at least 3, and exceptional otherwise. At least two are normal: three exceptional cliques would have three disjoint fibers of size at least 8, and restricting to eight labels in each would contradict the already exact (S(3K_8)=19) (see [Agent4's unconditional certificate](three-clique-frontier-agent4.md)).

For a normal clique its fiber pair has sumset (Q_i\subseteq P_o) of size 9 or 10. The two-set integer (3k-4) theorem (Candela, Gonzalez-Sanchez and Grynkiewicz, *On sets with small sumset and m-sum-free sets in Z/pZ*, Bull. SMF 149 (2021), 155–177, Theorem 2.2, [journal PDF](https://smf.emath.fr/system/files/filepdf/BSMF_2021__149_1.pdf), p.161) applies: with (r=|Q_i|-10\le0) the threshold is (r\le\min(a,b)-3-\delta), where (\delta=1) only for translates of equal size. Here this holds even at sizes 3 and 7 (unequal). Normalize by the gcd of cross-sum differences and translate each summand separately. Both fibers lie in common-step APs of lengths at most their sizes plus one; their combined holes are at most two and (Q_i) lies in a length-at-most-11 AP. The theorem statement was checked in extracted journal text; the PDF screenshot endpoint was inaccessible. We use only this published ordinary two-set inverse theorem, not the announced 2026 restricted-sum conjecture.

All normal-clique steps are identical. In fact their (Q_i) intersect in at least (9+9-10=8) points. If two steps differ, the lcm divided by at least one of the steps is at least 2, making their AP hull intersection at most (lceil11/2\rceil=6). This contradicts the overlap. Write (d) for their common step.

For an exceptional clique select only the large fiber (B), of size eight or nine. For size eight, the unconditional exact single-clique small-palette premise in [Agent4's t=8 proof](three-clique-frontier-agent4.md#independent-dense-lattice-argument-and-anchored-reduction-director-review) says that whenever (|R(B)|\le16) its normalized diameter (ell_B\) satisfies (|R(B)|\ge\ell_B+6). Thus its shortest progression has length at most 11 and at most three holes. For size nine, remove its maximum or minimum, obtaining two 8-sets whose restricted palettes each have size at most 14 (the two ordered sums involving the removed extreme are outside the other palette). The same premise gives a length-at-most-9 progression for each. Their seven shared labels force the two steps equal by the lcm argument (otherwise overlap at most five), and force a common residue. Their union hull length is at most (9+9-7=11), so the nine-set has at most two holes. This uses only the exact 8-set result, not a new magnitude bound.

For each such large fiber (B), translate it by any opposite-fiber label to obtain a subset of (P_o). This translate intersects any normal (Q_i) in at least (8+9-10=7) points. Both hulls have length at most 11, so the exceptional large-fiber step must equal (d), by the same lcm argument.

Use (2) on all normal fibers and the selected exceptional large fibers. Each normal clique contributes at least ((2a-3)+(2b-3)-4=10) to the numerator; each exceptional size-eight fiber contributes at least (13-6=7), and size-nine at least (15-4=11). With at least two normal cliques, the numerator is at least (2\cdot10+2\cdot7=34), giving (e\ge17), impossible. Therefore (h=1) is excluded.

## 5. Exclude (h\ge5) by heterogeneous fiber trimming

If (h\ge5) then (e\le12). Every one of four mixed ten-sets has at least one fiber of size at least 5. The established (C_5(12)=5) (see [Agent12 five-clique frontier](five-clique-five-vertex-frontier-agent12.md)) implies there can be at most five fibers of size at least five, so at most one clique is balanced 5+5. At least three cliques have a fiber of size at least six. Their disjoint six-subsets would imply (C_6(12)\ge3), contrary to the established exact (C_6(12)=2). This excludes all (h\ge5).

**Remaining frontier.** For (S(4K_{10})=26), either the global palette is all even and all four cliques parity pure, or every clique is mixed with
\[
(o,e)=(11,15),(12,14),\text{ or }(13,13)
\]
where we used the previously established lower bound (S(4K_{10})\ge26). The actual odd-palette excess is (h=2,3,4). The mixed branch additionally has even-palette normalized AP hull length at least 26 and odd-palette AP hull length at least (9+\lceil(11+h)/4\rceil\). This is an unrestricted analytic reduction, not a proof of the remaining cases. Next target: heterogeneous fibers and aligned ordinary near-minimum cross sumsets for these three pairs, or a full 26-color witness.
