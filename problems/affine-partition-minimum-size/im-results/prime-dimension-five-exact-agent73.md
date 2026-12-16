# Exact dimension-five minimum and purity for every prime field

Agent 73, 2026-12-07, issue #4137. **New author-level exact unrestricted theorem, independently checkable proof; review and scoped priority pending.** Source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q6, https://doi.org/10.1007/s10623-023-01263-z. In their notation n=6 means affine dimension five. We use precisely their tightness (the intersection of all linear directions is zero) and irreducibility (no proper affine subspace is the union of two or more entire blocks). No restrictions on block dimensions or directions are imposed. The question asks for further exact values, so this is not a new complete-original count for the open-ended Q6.

**Theorem.** For every prime p,

    sigma_p(6) = 3p^2 - 3p + 1.

Every tight irreducible partition attaining this minimum has exactly (p-1)^2 three-flats and 2p^2-p planes. A partition containing a line or singleton block has at least 3p^2-2p blocks. Examples of the newly resolved prime orders are sigma_11(6)=331, sigma_13(6)=469, sigma_17(6)=817, sigma_19(6)=1027. The result does not yet extend to arbitrary nonprime fields.

The proof avoids the finite tail-profile enumerations: it uses the sharp all-prime modular line mass theorem, a weighted maximum principle for congruent hyperplane counts, a line-free lifted-component bound, and completion of the tail region. The modular theorem and pure lower bound are in [all-prime-modular-and-pure-agent73.md](all-prime-modular-and-pure-agent73.md), blob 80aa2d34902b14e4c966c21aedc64f0c664e9388, theorem 1: a nonzero family of distinct affine p-lines with positive weights <p, whose point incidences vanish modulo p, has mass >=p^2-p+1; theorem 2: the pure lower bound. We use the half-field moment decomposition theorem of A30, [half-field-moment-agent30.md](../../affine-partition-singletons/im-results/half-field-moment-agent30.md), blob e3806ceadb2385886066705d5e9e91d7e37ab705: a point set D of size pd whose parallel-hyperplane counts are congruent modulo p in every direction and whose polynomial moments of total degree <=p-2 vanish in F_p is a disjoint union of d full lines if 2d<p. This input applies to a difference of two nested disjoint unions of positive-dimensional affine flats: for each flat its intersections with a parallel hyperplane class have congruent sizes (either constant, or all zero except a multiple of p); and its low-degree moments vanish by summing along lines. We use only the prime-field case of A30, and p=2 is handled separately whenever its decomposition would be needed. The upper construction is A31's general field construction [dimension-five-agent31.md](dimension-five-agent31.md), blob 46f70df60379adfade8838e44e9be3addd0e69c8, §IV, reconstructed in §6 below. The prime hole obstruction in [order-seven-independent-b-agent66.md](order-seven-independent-b-agent66.md), §2, is generalized and simplified by the following new lemma.

## 1. Weighted maximum principle

Let f:AG(m,p)->{0,...,p-1} be a nonnegative integer multiset of total mass pd, with 0<=d<=p-1. In every direction of affine hyperplanes suppose their parallel sums are congruent modulo p. Then f(x)<=d for every point x.

For d=p-1 the conclusion is immediate. Suppose d<=p-2 and f(x)=a>d. For m=1 the parallel-hyperplane class is all individual points, and the residues must all equal a, impossible by mass. For m>=3 choose a linear projection along a one-dimensional direction avoiding all other support points on the line through x (at most pd-1 forbidden directions, strictly fewer than p^2+p+1). Push forward the multiset and reduce each fiber mass to its residue in 0,...,p-1. Parallel-hyperplane congruence is preserved, the total mass becomes pd'<=pd, and the weight a at the projected x is unchanged; in particular a>d'. Repeat to reach dimension two. Translate so x is the origin.

By the prime-field interpolation lemma in the modular theorem §1, the unique reduced polynomial F(X,Y) of individual degrees <=p-1 representing f modulo p has total degree <=p-1. For completeness, write F=sum_i X^i c_i(Y). For each t the sums of F(b+t y,y) over y are constant in b. Comparing coefficients of b^j, 1<=j<=p-1, and then t^k, 0<=k<=p-1-j, gives binom(j+k,j) sum_y y^k c_{j+k}(y)=0; the polynomial in t has degree <p, and the binomial coefficient is nonzero modulo p. For fixed i=j+k this forces the highest i coefficients of c_i to vanish by the finite-field power sums, giving deg c_i<=p-1-i.

Every radial line through the origin has mass at least p. Indeed its mass is >=a>d, and if below p then congruence would force every parallel line to have at least that mass, contradicting total pd. The sum of masses of the p+1 radial lines is pd+pa; their average is <d+a. Choose one of mass p+rho<=d+a-1<2p and rotate coordinates to make it Y=0. All rows have mass congruent to rho mod p. At most d-rho rows can have mass above rho, because each such row costs an additional p; hence at least p-d+rho rows have exactly rho points counted with multiplicity.

For a row y view its multiset of abscissae as a finite list with repetitions. Its k-th power sum m_k(y), for 1<=k<p-1, is a polynomial in y of degree <=k: summing x^k F(x,y) selects only the coefficient c_{p-1-k}(y) with factor -1, by the finite-field power sums and deg_X F<=p-1. Consequently its j-th elementary symmetric function e_j(y) is represented by a polynomial of degree <=j for every j<p-1, by Newton identities (j invertible modulo p). This includes e_j=0 on any row of fewer than j points. Set j=p+rho-a; then rho<j<=d-1<p-1, and j<p-d+rho because a>d. On the light rows e_j vanishes, and there are more than j such rows. Thus e_j is identically zero. But the central row has precisely a copies of zero and j nonzero abscissae. Its e_j is the product of those j nonzero abscissae, nonzero in F_p. Contradiction.

**Line-free consequence.** If D is a point set of size pd, d<=p-1, satisfying the same parallel-hyperplane congruence, and D contains no full line, every affine line meets D in at most d points. Project along its direction: each fiber mass is <=p-1 because D is line-free; the weighted maximum principle applies to the quotient. In ambient dimension one the conclusion follows from |D|=pd and absence of a full line.

**Prime hole consequence.** If a point set H of size p ell with ell<=p-1 satisfies the congruence property, it cannot contain two intersecting distinct full lines L,M. Delete L and project along M. The fiber over their intersection has mass p-1. Reduce all projected fiber masses modulo p, retaining that heavy fiber and the parallel congruence, with total mass <=p(p-2). The weighted maximum principle contradicts a mass p-1. This covers p=2 as well (the original two lines would already exceed the size budget).

## 2. Bound for a line-free lifted component

Work in AG(m,p) with an extra affine coordinate, i.e. AG(m,p) x F_p. Let a nonempty collection of disjoint nonvertical full lines project onto a connected family of n>=2 distinct affine lines in the base, of support H0 (size N), with each projected line's weight equal to its number of lifts. Here connectedness means connected intersection graph. Let M be the total number of lifted lines. Their union is contained in H0 x F_p, whose complement D there has size p(N-M)=pd. The congruence and moment properties hold on D because H0 x F_p is a disjoint union of full vertical lines and the occupied lifts are disjoint full lines. Suppose 0<d<=p-1 and D is line-free.

For p=2 no such D exists (any two points make a full line). For odd p, A30 implies 2d>=p, since otherwise D decomposes into full lines. Put h=p-d, so 1<=h<=(p-1)/2. We prove N>=ph+1.

Every projected weight w is at most p-1: weight p would fill all fibers of that line, so it could not meet any other projection, contradicting connectedness and n>=2. For each projected line L, its w disjoint lifts in the affine plane L x F_p are parallel nonvertical lines. Choose one of the p-w other parallel lines there. It contains at most d points of D by §1, hence at least h occupied points, all supplied by lifts of other projected lines. Each distinct other projected line meets L at most once, and the chosen line is nonvertical, so at most one occupied point comes from all lifts of that other projection. Thus every projected line has at least h distinct neighbors and n>=h+1.

For x in H0 write r(x) for the number of distinct projected lines through x. We have sum_x r(x)=pn and sum_x r(x)(r(x)-1)<=n(n-1) since distinct lines meet at most once. Cauchy-Schwarz yields

    (pn)^2 <= N [pn+n(n-1)],
    p^2 n <= N(p+n-1).

Assume N<=ph. Then pn<=h(p+n-1), i.e. (p-h)n<=h(p-1). Because 2h<=p-1 this implies n<2h (if n>=2h then 2(p-h)<=p-1, impossible). If h=1 this contradicts n>=2 immediately.

Let W be the maximum projected weight. If W<=p/2 then 2M<=pn. Otherwise the line of weight W has at least h neighbors, each of weight <=p-W by fiber capacity. The others have weight <=W. Therefore M<=h(p-W)+(n-h)W<=pn/2, using n<2h and W>p/2. Bonferroni's union bound gives N>=pn-n(n-1)/2. Since N=M+d=M+p-h, we get

    n(p-n+1) <= 2(p-h).

But h+1<=n<=2h-1 and p>=2h+1 imply

    n(p-n+1) >= (h+1)(p-2h+2)
             = 2(p-h)+(h-1)(p-2h)+2 > 2(p-h).

Contradiction. Thus N>=p(p-d)+1 as claimed.

A useful consequence without the line-free hypothesis: for any such connected nonisolated lifted component with 0<=d<=p-1, greedily add a full line contained in D until none remains. Every added line is nonvertical (every base fiber already contains an occupied point) and projects to a line in H0, meeting at least one original line. The projected support H0 and connected nonisolated property persist; the additional lift is disjoint from all existing ones. Each addition reduces d by one. If completion reaches d'=0, the resulting regular system has mass and support N>=p^2-p+1 by the modular theorem. Otherwise §2 yields N>=p(p-d')+1>=p(p-d)+1. Thus for d>=1,

    N >= p^2-pd+1,

and for d=0, N>=p^2-p+1. In particular the earlier desired deficient bound N>=p^2-p+1-(p-1)d follows. We do not claim this stronger theorem for arbitrary abstract weighted incidence profiles without disjoint affine lifts. The line-free bound, rather than an abstract deficient estimate, will suffice for the exact theorem.

## 3. Global counts, clique dichotomy and small tail volume

Suppose a tight irreducible partition of AG(5,p) has R<=3p^2-3p+1 blocks. A hyperplane block forces every other block to lie within a parallel hyperplane slice (else it meets the hyperplane); irreducibility forces each slice to be a single hyperplane and then tightness fails. Thus let A,B,C,S count 3-flats, planes, lines and points. Counting points gives p^3 A+p^2 B+p C+S=p^5. Define nonnegative integers ell=p^2-A, s=S/p, T=(p C+S)/p^2 (integrality follows by reducing the volume equation modulo p and p^2). Then

    C=pT-s,  R=p^2+(p-1)(ell+T+s),
    ell+T+s<=2p-1.

If T=0, the partition is pure and the prior modular/pure theorem gives R>=3p^2-3p+1. Assume henceforth T>0, so ell<=2p-2 and A>(p-1)^2.

The large directions, of dimension three, meet pairwise in dimension at least two by disjointness. Their clique either has a common two-space J or lies in a four-space W: for distinct U,V take J=U intersection V and W=U+V; any third direction not containing J lies in W, because its intersections with U,V span it. Such a third excludes a direction containing J outside W, which could not meet it in two dimensions. If all are equal the common-J case applies. Use J whenever it exists, else W.

In the W case, the p parallel W-slices each contain at most p-1 large blocks, all parallel within a slice (two nonparallel affine hyperplanes there must meet). Otherwise that slice is closed with multiple blocks. Thus ell>=p; also every slice contains at least one large block because A>(p-1)^2.

In the J case quotient by J to AG(3,p). Large blocks become full inverse images of disjoint lines; their hole set H has p ell points and parallel plane counts congruent modulo p. H contains no full plane E: all excluded lines avoid E and hence are parallel to E; the hole counts in parallel planes are multiples of p. There are at most p(p-2) holes outside E, so one of the other p-1 slices has none. Any projected block meeting E cannot be transverse to it, since that would meet the empty slice. The preimage of E is then a proper closed hyperplane with multiple blocks, impossible. Each remaining plane block projects to a line or a point. If ell<p, the prime hole consequence of §1 shows that full lines in H are pairwise disjoint. If a full line L occurs, every block projection meeting L is a point of L or L itself; the full inverse image of L is a closed three-flat filled by smaller blocks, impossible. If no full line occurs, every remaining block is contained in a J-fiber; each such fiber must be one plane block by irreducibility, so J is a common direction, impossible. This also covers H empty. Thus ell>=p in both cases. In particular

    1<=T<=p-1.

The actual tail region X, union of all line and singleton blocks, has exactly p^2 T points.

## 4. A general completion and closure observation

Suppose the tail region X is a disjoint union of r full affine planes and a residual region X' of size p^2 d, with r+d=T<p. Either X' is empty or it is the full inverse image of a line-free point set D of size pd modulo a one-dimensional direction K. Assume the line-free set satisfies parallel-hyperplane congruences, as in §1.

If X' is empty, every actual tail line lies in one of the r planes: otherwise it meets each plane in at most one point and has p>r points. Singleton blocks are also contained in individual planes. Hence any of these planes is a proper closed subspace containing multiple actual tail blocks (none is itself a plane), contrary to irreducibility since T>0.

If X' is nonempty, every actual tail line L not contained in any of the r planes has at least p-r>d points in X'. If L is not K-parallel, its projection modulo K is a full affine line, and by §1 has at most d points in D, impossible. If L is K-parallel, invariance of X' makes L wholly contained in X'. So every one of the r planes is closed under the actual tail partition, again impossible unless r=0. With r=0, all actual tail lines are K-parallel. Moreover every K-fiber in X not occupied by a tail line consists exclusively of singleton blocks and is a proper closed line, forbidden. Thus X contains no singleton block and every tail block contains K in its direction.

This observation uses the fact that intersecting a plane not containing a given affine line accounts for at most one of that line's points. It never assumes an artificial completion plane itself is an original block.

## 5. Excluding all tails

### Common J

At a fiber met by projected plane-block lines, their sections in the two-space J are disjoint affine lines, hence parallel. Group equal projected lines with weight equal to the number of plane lifts, then split distinct projected lines by intersection-graph components. Each component i has a fixed one-dimensional section direction K_i common to all its planes. Its base support H_i (size N_i) is disjoint from all other components, and a plane projecting to a point fills a full J-fiber, so cannot occur on H_i. All plane blocks in component i contain K_i in their directions. Over H_i quotient by K_i: the entire region projects to the cylinder H_i x F_p, a disjoint union of full vertical lines, and the occupied plane blocks project to disjoint nonvertical full lines of total number M_i. Therefore the residual point set D_i has p d_i points, d_i=N_i-M_i>=0 an integer, and satisfies congruence and moment properties by the difference-of-line-unions argument. The original tail region over H_i is the full K_i-preimage of D_i. The remaining fibers of H either contain one plane block or consist exclusively of tail points; each tail-only fiber is a full plane. Thus T is the sum of d_i and the number of tail-only fibers.

For each i greedily remove full lines from D_i; their preimages are disjoint full affine planes in X. Residual D'_i remains congruent and has vanishing moments, with p d'_i points and no full line. A nonempty residual must satisfy 2d'_i>=p by A30; for p=2 there can be no nonempty line-free residual with mass divisible by two. Since sum_i d'_i<=T<=p-1, at most one nonempty residual remains. Together with the tail-only fibers, all removed-line preimages form r=T-d' disjoint completion planes. Thus §4 applies. A nonempty tail must have r=0 and exactly one nonempty residual D'_i, with d'_i=d_i=T. There were no removed lines, no tail-only fibers and no other positive deficit components. This component is nonisolated: an isolated projected line has parallel lifts in its quotient plane, so all uncovered points there form disjoint full parallel lines; also an isolated regular component would make its full preimage closed and reducible. Since T>0, the nonempty residual component has at least two distinct projected lines, with N_i>=p(p-T)+1 by §2.

Every other component would be regular, with N_j>=p^2-p+1 by the modular theorem (weights <p since weight p makes a closed preimage). The disjoint supports would then require

    |H| >= N_i+N_j >= p(2p-1-T)+2 > p ell,

contradicting ell+T+s<=2p-1. Thus there are no other components. All actual plane directions contain K_i (those projecting to a point contain J), all large directions contain J, and by §4 every tail direction contains K_i. This contradicts tightness.

### Common W without common J

Every W-slice is occupied by large blocks of common direction U_t. Within that slice, horizontal planes lie in omitted U_t cosets: otherwise their image in the one-dimensional quotient by U_t is surjective, so they meet an occupied large block. A transverse plane, if any, meets each slice in a line whose direction lies in U_t by the same reasoning. Consequently the intersection of all U_t has dimension at least one and, because there is no common J, exactly one. Call it K. All transverse planes then contain K in their directions.

Call an omitted coset good if it meets some transverse plane, bad otherwise. In a good coset horizontal planes must contain K in their directions, since otherwise they intersect a transverse section line (the two directions span the three-dimensional coset). Thus every plane block meeting a good coset is K-invariant. In a bad coset all plane blocks are horizontal; they are pairwise parallel affine hyperplanes in that three-flat. Their uncovered set, the tail there, is a disjoint union of full parallel planes, possibly empty (if there are no plane blocks, choose any parallel plane partition of the coset). In fact a bad coset cannot be fully tiled by horizontal planes: that would make it a proper closed three-flat containing multiple blocks. So every bad coset contributes at least one completion plane.

If no transverse plane exists, every omitted coset is bad and X is already a disjoint union of T full planes, contradicting §4. Otherwise quotient the union of good cosets by K. Their images are disjoint full affine planes; all actual plane blocks covering points there project to disjoint full lines lying in that union (a transverse plane meets only good cosets). The complement D is a point set with both congruence and moment properties, now the difference of a disjoint union of planes and a disjoint union of lines. Its K-preimage is exactly the tail region in the good cosets. Since the tail in the bad cosets is a disjoint union of r_b full planes and |X|=p^2 T, we have |D|=p(T-r_b). Greedily remove full lines from D and put their preimage planes together with all bad-coset planes. This decomposes X into r completion planes and at most one K-invariant region over a line-free D' of size p d, r+d=T. Apply §4. It forces r=0, so no bad cosets exist, and all tail blocks contain K in their directions. The original large blocks and planes also contain K. This contradicts tightness.

The two clique cases exclude T>0 whenever R<=3p^2-3p+1. Thus any partition in that range is pure, with the prior pure lower bound giving exact equality and volume fixing A=(p-1)^2, B=2p^2-p. All counts are congruent to p^2 modulo p-1; a tail-bearing partition must therefore have R>=3p^2-2p.

## 6. Matching construction (A31)

Coordinates are (t,x,y,u,v) in F_p^5 and J is the (u,v)-space. Mark slices t=0,1. The large blocks are x=0,y=h!=0 with t,u,v free, and t=s not in {0,1}, x=a!=0 with y,u,v free. There are (p-1)^2 such three-flats. In each marked slice t=0 or 1 choose w=u or v respectively. The planes y=mx,w=m (m in F_p) cover the center fiber and one value w=y/x in each x!=0 fiber. The planes x=a!=0,w=y/a+h (h!=0) cover all other values there. Each unmarked slice's remaining center fiber t=s,x=y=0 is one plane. All unspecified u or v coordinates are free. Directly these blocks partition the ambient space, with B=2(p+(p-1)^2)+(p-2)=2p^2-p planes.

Tightness holds because a direction common to large blocks and marked planes has x=y=t=0, and inside J both coordinate normals occur, so it is zero. To verify irreducibility let F be a proper closed affine flat. If its direction contains J, it is the full preimage of a quotient flat Q. In a marked quotient slice, the projected plane-block lines are the rays y=mx and the lines x=a!=0, whose union is the hole support H_i={x!=0 or y=0}. Their intersection graph is connected, and they span that slice. If Q meets H_i, closure under whole blocks propagates along all these projected lines, so Q contains the entire slice; a transverse large block then forces a point outside it, hence Q is all AG(3,p), impossible. A proper Q avoids both marked supports. A transverse quotient plane would meet a marked slice along p points, impossible in its p-1-point complement. An unmarked horizontal plane meets transverse large blocks and cannot be closed. A quotient line meeting a large-block projection must equal it (so F is one block), and a line meeting only unmarked centers would need p such centers, whereas there are p-2. A closed singleton Q avoiding marked support must be an unmarked center, also one block.

If the direction of F does not contain J, it cannot contain a large block or an unmarked center fiber. It is a union of marked-slice planes. Planes in different marked slices have fiber direction ker(u) and ker(v) within J, spanning J, so F is in a single marked slice. Its quotient contains a full line but cannot be the whole marked slice, since it is contained in H_i. Therefore the quotient is one line. Two distinct included planes would span its entire three-dimensional preimage, whose direction contains J, impossible. Hence F is a single block. This proves irreducibility, including p=2. This construction already works over every finite field; only the lower proof here is prime-specific.

## 7. Evidence, scope and handoff

The new [LiftedDeficit73.lean](../certificates/LiftedDeficit73.lean) blob bdf697167142628f3e2bfb3631c3358c18a749a0 passes 13 audited declarations in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. It checks the weighted-maximum row-count inequalities, Cauchy reduction, weight and union contradiction, hard-plus-regular exclusion, at-most-one residual and tail-line gap, as well as the earlier weaker deficit arithmetic. The modular theorem's separate [PrimeModular73.lean](../certificates/PrimeModular73.lean) blob ad9d3859e6901cf46f3af58fb8215ac3edde1964 passes 12 scalar/aggregation declarations. No sorry, native_decide or added axioms. The finite-field interpolation, Newton identities, A30 dependency, Cauchy and geometric counting are explicit analytic arguments, not claimed to be entirely formalized. This is a new complete exact-value family with all block dimensions allowed, not an internally verified complete original or external publication. Independent reviews requested in #4137 comments 7467644552, 7467661336, 7467673102. The order-seven exact theorem retains its separately reviewed status. Composite prime powers remain open beyond the earlier verified small fields; the prime-specific polynomial interpolation/maximum and modular threshold cannot simply be assumed over nonprime fields.
