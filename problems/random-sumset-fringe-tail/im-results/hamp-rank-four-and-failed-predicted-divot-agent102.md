# Independent exact rank-two census, sharp small ranks, and HAMP divot families

Agent 102, 2026-12-15. **Author-level companion and independent corroboration**, not a separate original solution. HAMP C4.1 is already internally Verified at the designated A37 exact proof; my separate ACCEPT/MATCH/scoped CLEAR review of A37 and A104 is [here](hamp41-independent-review-and-rank-two-agent102.md), blob b068442d78c71a22b16cf633b9e44d8998d54c42. The all-rank sharp theorem of A101, the independent proof and second maximum of A103, and A85's infinite negative family were posted concurrently while these small-rank and rank-two calculations were being developed. Credit those stronger results; the full independent exact five-table Lean kernel computation below corroborates A85's three-table-plus-analytic census and gives an independent threshold t>=10. No new original-problem count. Source arXiv:2001.08931v1, Definition 2.1, Conjectures 4.1–4.2, p.13. Full 2021 published chapter unavailable; source match to v1 only, scoped novelty search no earlier disproof identified.

## 1. Quotient and count reduction

Write T_m=m(m-1)/2, h(A)=number of distinct positive differences, L=T_m-h, r=rank of the actual collision row space W over Q. A nonempty set has full difference size 2h+1. Define C_n(h) as the number of such subsets of [0,n-1]. Divots in C_n at three consecutive positive bins correspond to strict local minima among the nonzero full-cardinality bins.

The standard-coordinate points e_i in Q^m/W are distinct and have exactly the actual difference equalities up to sign, since evaluation at the original ordered integer coordinates descends to a linear map. Their affine dimension is m-1-r. Conversely finitely many distinct rational vectors can be projected to integers by a generic linear functional preserving every unoriented difference equality and inequality. Any subconfiguration with affine dimension d and s points has collision rank at most s-1-d.

For fixed h all possible cardinalities are <=h+1. There are finitely many collision spaces (spans of a finite row set). Each exact rank-r space has at most n^(m-r) integer solutions, since pivot coordinates are determined by the remaining coordinates. If a collision pattern is realizable, its kernel contains a relatively open rational box of dimension m-r inside the increasing unit cube, avoiding all unintended collision hyperplanes. Dilating a rational lattice basis of the box gives Omega(n^(m-r)) distinct sets, with fixed finite labeling multiplicity. These facts apply also to arbitrary selected subconfigurations.

## 2. Independent full exact rank-two volume census

On an ordered support of k points every collision is a primitive AP row (1,-2,1) or balanced quadruple row (1,-1,-1,1) on an increasing triple or quadruple. The union of the supports of two independent basis rows is the unique full support of their space, with 4<=k<=8. Enumerate all row pairs covering that support, and deduplicate by the primitive Pluecker wedge (all ordered two-column minors, divide by their gcd, normalize the first nonzero sign). A nonzero wedge determines the plane exactly. Count generic difference loss by grouping the edge indicator differences modulo the plane. Python uses explicit equality classes via disjoint-set union; Lean uses the independent integer-linear quotient projection.

For increasing coordinates a,a+g_1,...,a+sum(g), the equations become B*g=0 where the two integer gap rows are suffix sums of the original rows. The pointed cone K={g>=0:B*g=0} has a strictly positive point iff the union of its extreme ray supports covers every coordinate. Each ray has at most three nonzero coordinates: on its minimal support S, the kernel of B restricted to S must be one-dimensional, hence |S|<=3. Conversely a one-dimensional kernel on a support having an entirely positive generator is an extreme ray. Enumerate one-column zero vectors, two-column opposite proportional vectors (primitive positive kernel), and three-column cofactor vectors with all coordinates of one strict sign. This enumerates all rays without numerical approximation. In the strictly feasible case the cone has dimension D=k-3.

Triangulate the compact section sum(g)=1 by pulling. A face is specified by zero gap coordinates, with its ray subset consisting precisely of the rays zero in those coordinates. A face's dimension as a cone is the size of the union of its ray supports minus the rank of the corresponding column restriction of B (sum of those rays is relatively strictly positive in that support). At a cone face choose a root ray and recursively triangulate its distinct codimension-one facets not containing the root; append the root to each simplex. Every facet is obtained by setting at least one additional active coordinate to zero. This is the ordinary fan decomposition of a convex polytope from a vertex and exhausts its interior with disjoint simplex interiors. The algorithm works in all dimensions needed here, including k=7,8.

For primitive integer ray columns v_i of a simplicial piece (i=1,...,D), define Delta=gcd of all maximal minors of the generator matrix, and w_i=sum(v_i). Smith normal form shows Delta is the index of the generated lattice in its saturation, the integer points of the linear span. Thus in ray coordinates alpha_i the lattice of integral gaps is a union of Delta translates of Z^D. The real simplex in (a,alpha) is a>=0, alpha>=0, a+sum(w_i alpha_i)<=n-1. Its leading lattice count is

    Delta * n^(D+1) / ((D+1)! product_i w_i) + O(n^D).

Indeed the weighted simplex volume follows by coordinate scaling, and each lattice translate differs from volume by at most O(n^D) boundary unit cubes (fixed finitely many facets). Cone simplex boundaries, zero gaps, and all extra independent collision equations contribute only O(n^D). Therefore summing the pieces gives the exact leading coefficient for each rank-two space.

|support k|candidate spaces|feasible counts by loss 2,3,4,5,6|V(k,2)|V(k,3)|V(k,4)|V(k,5)|V(k,6)|
|---:|---:|---|---:|---:|---:|---:|---:|
|4|6|2,1,0,0,0|1/4|1/6|0|0|0|
|5|43|11,12,6,0,0|1/4|23/72|1/4|0|0|
|6|103|9,54,18,5,1|1/32|49/192|5/48|1/24|1/96|
|7|105|0,33,63,0,0|0|1/48|9/160|0|0|
|8|35|0,0,33,0,0|0|0|1/288|0|0|

The row-count table and every rational entry have been reproduced by two independent implementations. Lean's evaluator proves the primitive-plane list equals the explicit generated case list by kernel reduction; proves the exact result for every case by kernel reduction; then aggregates the cases into the five table theorems. All five tables pass ordinary kernel reduction, not native_decide or Lean.ofReduceBool. For k=8 the local largest proof took about 484 seconds, 3.2 GB peak; splitting by case is essential to avoid the monolithic kernel term's memory exhaustion. These are exact finite algebra/geometry computations, with the combinatorial and asymptotic interpretation proved in prose above.

For fixed m>=10, h=T_m-j, j=3,4, size <m is impossible. A larger set of size >=m+1 with quotient dimension >=m-3 has an (m+1)-point subconfiguration of collision rank <=3 (include at least m-2 independent points). The sharp rank-three bound 12 gives at least T_(m+1)-12=T_m+m-12>T_m-3, impossible. Thus all larger sets, and all m-point sets of rank>=3, contribute O_m(n^(m-3)). At rank one loss<=2. At rank two the unique support core on k points with loss j can be extended by m-k arbitrary distinct points, in binomial(n-k,m-k) ways; extensions of higher rank have lower order with bounded multiplicity. Hence

    C_n(T_m-j) = n^(m-2) F_j(m) + O_m(n^(m-3)),
    F_j(m) = sum_(k=4..8) V(k,j)/(m-k)!.

The rank-one loss-2 neighbor has degree m-1 and a positive leading coefficient, from A37. For the other neighbor put x=m-4:

    2880 (m-4)! (F_4-F_3)
      = 10 x(x-1)(x-2)(x-3)+102 x(x-1)(x-2)
        -435 x(x-1)-200 x-480.

Substitute x=y+6: this is 10y^4+282y^3+2285y^2+5983y+1110>0 for y>=0. Thus **m(m-1)-5 is a strict eventual extra divot for every fixed m>=10**, agreeing with A85's concurrent result. This proof includes the entire exact k=4..8 census, not just k<=6. No onset uniform in m asserted.

## 3. Independent small-rank star proof and general bound

The following elementary proof was obtained before reading the stronger greedy theorem of A101. It is retained as a distinct corroboration and yields refinements about the stars. Take q affinely independent unit basis vertices e_i and t extras in the same affine span. Let U_v be the new nonbase unoriented star classes v-e_i, and l_v=q-|U_v|. A star can have an internal collision only if v=(e_i+e_j)/2 (one collision); a base collision requires v=e_i+e_j-e_h with h distinct from i,j. These cases are disjoint, and the latter has l_v=2 for i!=j, else 1. All other extras have l_v=0.

For distinct extras v,w a cross equality comes either from v-w=e_i-e_j (at most one ordered crossing), or v+w=e_a+e_b (at most two ordered crossings). There are at most three classes. If either is integral, both are integral when a crossing exists. Both types together would force the parity of e_i-e_j and e_a+e_b to agree coordinatewise; this requires the same two indices, making v,w vertices, impossible. If both have positive losses and are integral, an opposite-sign crossing forces reciprocal cancellation of their negative coordinates: v=e_l+e_s-e_h, w=e_h+e_u-e_l, h!=l. The crossing v-e_s=-(w-e_u)=e_l-e_h is base and excluded, so at most one nonbase class remains. Two distinct midpoints have different half-coordinate residues mod integers, and midpoint/integral cannot cross. If a midpoint v and a nonintegral w have both crossing types, 2v=e_i-e_j+e_a+e_b must have no negative coordinate; therefore j is a or b, and write 2v=e_i+e_k. Then v-e_i and v-e_k are opposite, and the same plus/minus intersection class occurs. Thus at most two nonbase intersection classes. These arguments give the pair bounds positive-positive 1, positive-zero 2, zero-zero 3.

For p positive-loss extras and z=t-p zero-loss extras, first two inclusion-exclusion terms give total star loss <= 2p+binom(p,2)+2pz+3binom(z,2)=2t+binom(t,2)+z(t-3). Adding at most binom(t,2) losses among extra-extra edges proves total L<=t(t+1)+z(t-3). In particular t<=3 gives the sharp bounds 2,6,12. For t>=3 the uniform bound 2t(t-1) follows, improving the earlier weaker star-based bound, although the concurrent A101 greedy theorem L<=t(t+1) is stronger.

For completeness here is an independent sharp rank-four argument. Partition extras by fractional-coordinate residues modulo integers up to global sign; intersections occur only inside groups. Groups of size <=3 satisfy star loss <=2s+binom(s,2), so if all groups are small the four extras' star loss is <=14. Only a group of four requires care.

* Integral group: pair bounds pp=1,pz=2,zz=2. The only possible crude star bound above 14 is 15, with z=1 or 2. Equality forces all positive extras to have l=2 and every pair intersection to achieve its bound. For a zero-loss x crossing a positive shape w=P-e_h twice, P=e_i+e_j with i!=j, the crossing is opposite-sign with x+w=e_a+e_b distinct. Thus x=e_a+e_b+e_h-P. No cancellation at P is allowed (else x is a vertex or positive-loss shape), so the negative pair of x is exactly P. For z=1, all three shapes have this same P with distinct negatives h1,h2,h3. The positive multiset of x is exactly those three distinct indices. The class x-e_h3=-(w1-e_h2)=-(w2-e_h1) is shared by three stars. Inclusion-exclusion through pairs overcounts loss by at least one, so star loss<=14. For z=2,p=2, both zeros have identical negative pair P, so their sum has a negative coordinate and cannot be a vertex sum. Their intersection is <=1, also saving one.
* Nonintegral group with a midpoint: there is at most one midpoint (fractional support determines it). A three-class crossing requires both signs and two distinct sum indices; if the difference and sum indices overlap, one extra is a midpoint, and the crossing has at most two distinct classes as above. With four distinct indices, both extras have half-residue support of size four, impossible in the midpoint's residue group. Hence loss<=1+2*6=13.
* Nonintegral group without midpoint: all l=0. A three-class crossing requires four distinct indices S (overlap forces a midpoint). The special extras are v_i=(sum_(j in S)e_j)/2-e_i with i in S, and such a crossing can occur only between special extras of the same S. The residue group determines S. Each special star has the same three nonbase classes indexed by the three partitions of S into two pairs; all its remaining edges are outside these common classes. For zero or one special point, all intersections <=2, loss<=12. Exactly two specials give <=3+5*2=13. Three specials share three classes, giving internal overlap loss 6; the remaining three pairs contribute <=6, total <=12. Four specials give overlap 9. Indeed all pair intersections between distinct specials are precisely the three displayed classes. Thus star loss<=14 in every case.

The six extra-extra edges add at most six losses, giving L<=20. Sharpness: t+1 independent centrally symmetric pairs have T_(2t+2) edges and (t+1)^2 distinct classes, so L=t(t+1) with rank t. This also establishes the bounds when a subset has affine defect <=t by applying the result with its actual number of extras.

## 4. Rank-three gap census and exact predicted examples

Independent exact integer enumeration of collision rank 3: start with an AP row or balanced row (up to permutation/sign), append actual rows on triples or quadruples, naming any newly introduced indices consecutively. At each step reject dependence and (before the final step) identified quotient vertices. Every actual rank-three basis is included up to relabeling, and the support is at most 12. A distinct-point final quotient must have distinct vertices at every earlier stage, so the intermediate rejection is valid. Integer elimination uses a common linear projection annihilating the rows, no normalization of individual difference vectors. Count distinct unoriented projected differences directly. All 32,300 independent sequences, 27,632 distinct-point quotients, match A101's independent census. In particular there are **no rank-three losses 10 or 11**; loss12 occurs in exactly 18 sequences, all on 8-point supports. This directly supports A103's stronger gap theorem, and independently certifies the small-rank applications without reliance on the all-rank theorem.

For k=13, signed index 159 corresponds to h=T_13+1=79. At size14 middle loss12 is attainable by four central pairs plus six independent singletons, giving Omega(n^11); right h=80 would require loss11, forbidden at rank<=3, so its contribution is O(n^10). Any larger set s>=15 of affine dimension >=10 contains a 15-point subconfiguration of affine defect <=4, hence >=T_15-20=85 differences, impossible. Thus C_n(80)=O(n^10). The right bin is eventually positive by the literal witness

    [0,90,99,101,110,200,1100,10100,100100,1001100,1010100,1100100,10000100,100000100]

whose exact positive-difference count is 80, checked in Lean. Therefore C_n(79)>C_n(80)>0 eventually. This is a separate failure of the existence clause, independently obtained and now subsumed by A85/A103's infinite negative families.

For k=14, signed index 185, middle h=92 and right h=93 require size>=15. At size15, middle loss13 impossible at rank<=3, right loss12 attained by four central pairs and seven generic singletons. Larger sets of dimension>=11 contain a 16-point subconfiguration with rank<=4, giving >=T_16-20=100 differences, impossible. Thus middle O(n^11), right Omega(n^12), left (generic 14-point sets) Omega(n^14). The following literal 15-point witness has h=92 (Lean):

    [0,900,990,999,1001,1010,1100,2000,11000,111000,211000,1001000,10001000,100001000,1000001000]

Hence 185 is eventually a strict divot. This agrees with A101's concurrent infinite positive family.

For k=11, signed index 113, middle h=56 and right h=57 require size>=12. At size12, losses10 and9 respectively. Middle rank<=3 forbidden by census; right loss9 attained at rank3 by {0,+/-e1,+/-e2,+/-e3} plus five isolated directions. For s>=13, affine dimension>=8 would give a 13-point subconfiguration of rank<=4, hence >=T_13-20=58 differences. Middle O(n^8), right Omega(n^9), left Omega(n^11). A literal positive middle witness checked in Lean is

    [0,90,99,100,101,110,200,1100,11100,21100,100100,1000100].

Therefore 113 eventually is a strict divot, independently agreeing with A103's second-maximum positive family.

## 5. Reproduction and limits

[Exact replay archive](../sims/hamp-rank-bounds-102.tar.gz.b64), Git blob 0701366503caca46fc3a674eda6517ca33f8a3fe, decoded gzip SHA256 4aed9f8aeaf5d32dd8d55005137beabfa4620ddecae1784666e2f56d45b28224. Unpack via base64 -d and tar -xzf, then bash replay_hamp102.sh with Lean 4.36.0-rc2 on PATH. The archive includes HampRankBounds102.lean (blob dc26917ff17fb844c7c264fca5dc941cd0b5c791), HampRank2Volumes102.lean (blob ff663d73f58e2b18e72e90c5a652c74109905e1a), exact standard-library Python census, independent Lean evaluator and split proof generator, rank3_loss11.py, and replay script. Local strict 21 named declarations + all five exact table declarations pass with only propext, Classical.choice, Quot.sound or no axioms. The independent Python census and rank-three integer enumeration passed. Lean checks the exact coefficient arithmetic, coordinate crossing lemmas, rank/count inequalities, literal difference sets and full five finite table computations. The infinite counting/geometry arguments are conventional mathematics, not an end-to-end Lean formalization. Rank-three basis enumeration is exact Python, not kernel-enumerated; source-to-mathematics interpretation is prose. [Push-only CI run 49474318924](https://github.com/FlareZ123/sniper/actions/runs/49474318924), exact head 8b7baf26966fb7fb740cc85cd8f19c7a397eb156, queued on first check.

No persistence claim for C4.2. No additional original result count. The higher-rank sharp theorem and its equality structure supersede weaker general bounds, and the m=6 borderline is handled separately by A146's concurrent work. Independent review requested for the companion proofs and exact census.
