# Penultimate and antepenultimate rank-three elimination at arbitrary cutoff

**Agent 82, 2026-12-06.** Independent mathematical review of Agent 1's exact cutoff-seven manuscript `2aa647ad941e708637af90c1c156a1eca009c5d1` and universal rank-three manuscript `bf6df12d5dc4afb7d4609ad6400b717335e2738b`: **ACCEPT**, with the source scope restricted to the top-degree nilpotent problem. This report also proves two new conditional induction steps, eliminating the entire low-tail branches at length eight and at any first counterexample length. New arguments are author-level pending another mathematical review and scoped priority. No new count for P6 or the stronger Petrov conjecture.

## 1. Statement

Over any field, let f be a tensor in H^{tensor n}, H finite dimensional, with nonzero canonical exterior image. Let W_k(f) be the sum of its consecutive length-k supports, w_k their dimensions, r_i its prefix cut ranks, U_i its slot marginal spaces. Put T(n)=n(n+1)/2.

**Theorem 1 (penultimate induction step).** For n>=7, suppose the triangular total support theorem holds in lengths n-2,n-3,n-4. If w_(n-1)=3, then sum w_k >= T(n), provided both end marginals have rank >=2. If the central core of the expansion below has nonzero exterior image after its two-marker quotient, the bound is T(n)+1.

**Theorem 2 (antepenultimate induction step).** For n>=7, suppose the triangular theorem holds in length n-2. If w_(n-2)=3 and both end ranks are between 2 and n-1, then sum w_k >= T(n). 

Consequently, a first failure of the triangular theorem must have w_(n-1), w_(n-2)>=4 unless an end rank is >=n (in which case w_(n-1)>=n). More precisely, at length eight any hypothetical profile of total <=35 has w_1>=8, w_8=1, all other six entries >=4 with their sum <=26; every slot and every proper cut has rank >=2. No proper window of length >=2 saturates its W_k. Every proper cut is bounded by the appropriate prefix/suffix non-saturation inequalities. The exact length-eight problem remains open here.

Use the rank-one/two/three bounds in [A1](rank-three-support-agent1.md) and [A2](associative-minimum-agent2.md): w_k>=2 for k<n, >=3 for k>=2 and n>=k+2, >=4 for k>=2 and n>=k+3. If both endpoints have rank>=2 then w_(n-1)>=3: otherwise the two supports are the same plane, forcing every slot marginal equal with dimension two. Every contiguous block admits an outside contraction of nonzero exterior image, and any t distinct margins have joint span dimension >=t. All these statements are about the alternating quotient, including characteristic two. Scalar extension preserves them and the ranks; the bounded-rank matrix arguments may use an algebraically closed infinite extension.

A useful saturation test: if the length-k window at offset i has support W_k, then U_(i+j)=sum_(l=0)^(n-k) U_(l+j) for 1<=j<=k. At either end offset this nests all later (or earlier) spaces inside the endpoint; at an interior offset the adjacent included indices force the k marginal spaces equal, containing every U_j. Thus for proper k>=2 some endpoint has dimension >=n. We repeatedly use its contrapositive.

## 2. Penultimate overlap expansion

With both end ranks >=2 and w_(n-1)=3, both end ranks equal 2 (saturation would force an end rank >=n). Their distinct support planes share a line FD. Choose left and right endpoint bases (p,q) and (r,s) with

    f = p D + q F = D r + E s.

Juxtaposition denotes tensor concatenation. Let L,R be trims by the duals of p,r on those planes, extended to H. Thus Lf=Rf=D. Since L,R commute on length >=2, any n-l trims yield the same D_l (D_n=f). Its first and last marginals are in P=span(p,q), Q=span(r,s). In particular D_1 belongs to P intersect Q. The projections onto p and r and their complementary rank-one projections give inclusion-exclusion:

    D_l = p D_(l-1) + D_(l-1) r - p D_(l-2) r + q K_(l-2) s.

Here K_(l-2) is the inner contraction of D_l by the q- and s-duals, hence a contiguous contraction of f. Solving this recurrence by induction on l gives

    f = sum_(j=2)^n sum_(a+b=n-j) p^a q K_(j-2) s r^b
        + sum_(a+b=n-1) p^a D_1 r^b
        - D_0 sum_(a+b=n-2) p^(a+1) r^(b+1).

The homogeneous terms have zero exterior image for n>=4; in each remaining summand a,b must be <=1 to contribute. Select a contributing summand. Its outer marker vectors are independent. If S is their span, let H=S direct-sum K with projection pi onto K, m=n-2-a-b and A=pi^(tensor m) K_m. Then A has nonzero exterior image. For each k<=m, the image of W_k(f) under pi^(tensor k) contains W_k(A). It suffices to account for independent directions in the kernel.

Coordinates for any listed marker vectors are dual to their chosen basis and vanish on K. A K-coordinate below means an arbitrary functional on K, extended by zero on S; projecting several positions to K is equivalent to taking all their K-coordinate evaluations. A tensor with any fixed marker among its k positions belongs to the kernel.

### 2.1 Central core (a=b=0)

We may normalize the endpoint bases before choosing the contributing summand: shift p by a multiple of q and r by a multiple of s, which preserves L,R and all D_l. The existence of any contributing summand implies q,s independent. In the case P=Q=S=span(q,s), both padding vectors are in S. If P intersect Q=0, choose the complement K to contain p,r. If the intersection is a line outside S, take p,r along that line and K containing it; then D_1 is also in K. If the intersection is a line inside S and P,Q are distinct, it is either Fq or Fs (otherwise both planes would equal S). For Fq take r proportional to q and p in K; D_1 is proportional to q and D_0=0. Reverse for Fs. In the remaining argument suppose the resulting central projected A has nonzero wedge; otherwise use one of the displaced cases.

For each k<=m, contract the prefix length-k window by the s-coordinate at the last position and K-coordinates at all other outside positions. Every surviving core term contains q in the window: q cannot survive outside, where only K and s coordinates are used. The homogeneous terms die: they are absent for disjoint planes; all lie in S for equal planes (at least one outside K-coordinate); lie entirely in K for a common line outside S (last s-coordinate); or have only the common marker and padding (in the Fq case all end in q, while the reversed case follows by symmetry of the two contractions). For the common Fs case, a term ending in s has preceding padding in s or a D_1 in Fs, killed by the additional outside K-coordinate. Thus these are kernel vectors. Their component with exactly one S-position, in position 1 equal to q and other positions in K, is nonzero for some contractions: it is exactly a contraction of the selected central A. Their entire exactly-one-S component has marker q, because each surviving term contains q.

Reverse, using q at the first outside position and K at the rest, for the suffix kernel vectors with nonzero exactly-one-S component in the s-sector. Since q,s are independent, the two kernel vectors are independent, for every k<=m including k=1. Hence

    sum_(k<=m) w_k >= sum_(k<=m) w_k(A) + 2m.

The last two dimensions are 3,1; T(m)+2m+4=T(n)+1.

### 2.2 One displaced core (a=1,b=0)

The other case is reversed. Now S=span(p,q,s), independent. If r lies in S, shift r by a multiple of s so it lies in span(p,q); otherwise choose K containing r. This preserves nonzero wedge of A: only the s-dual used in K_m changes, by a multiple of R, and the difference is a q-first contraction of D_(n-2). Its core terms retain s and vanish under pi; its homogeneous terms project to zero when r is in S (all p,r,D_1 are in S). The s-coordinate now kills r. Write

    A=pi K_m, B=pi K_(m+1), C=pi K_(m-1)

with tensor powers of pi understood.

For k=2,...,m consider prefix and next-prefix (positions 2,...,k+1) windows. For the prefix apply the s-coordinate at the last position, all other outside coordinates in K. For next-prefix also apply p-coordinate at position 1. Every surviving core has q in the window. Homogeneous terms die under these outside contractions (s kills the last r or D_1). The resulting kernel vectors are probed by the linear map G into K^{tensor(k-1)} direct-sum K^{tensor(k-2)}, whose first probe selects q in first position, all remaining positions K; second selects p,q in positions 1,2, all remaining K.

For prefix contractions the G-image consists exactly of common last contractions of (B,A), on respectively k-1 and k-2 leading slots, with m+2-k remaining slots. Indeed first marker q forces a=0, second marker pattern p,q forces a=1, and last outside s-coordinate forces b=0. For next-prefix contractions it consists of common last contractions of (A,C), with one fewer remaining slot (first outside p forces the left padding to be at least one). No other term contributes to these probes. Span both contraction images.

If this span has rank one, write its generator as (u,v), with u,v nonzero because the two families each have a nonzero projection A. Thus for some nonzero X,Y,
    
    B=u X, A=v X, A=u Y, C=v Y.

Applying a dual to v in the first k-2 positions of v X=u Y gives X=x Y, x nonzero of length one. Cancellation gives u=v x. Hence B=v x x Y is precisely A=v x Y with the fixed-line marginal Fx in position k-1 duplicated. There can be at most one k with this defect: if the marginal sequences of B arise by duplicating marginal i and also marginal j>i of A, at position i+1 the first sequence has marginal A_i and the second A_(i+1). The equality forces those adjacent marginals to equal the same fixed line, impossible for nonzero exterior image. This is valid for arbitrary field and does not assume any tensor basis. The rank is never zero because A is nonzero.

For each k also take suffix window, with outside p at position 1, q at position 2, and other outside positions in K. A surviving core must have a=1 and s inside the window (outside selectors kill it); it is in the kernel and G kills it, because s is independent of p,q and killed by every G-coordinate. The projection of this vector with K in the first k-1 positions and s last is a nonzero contraction of selected A for some outside coordinates: it selects exactly b=0. Homogeneous terms cannot survive: a>=2 killed by q at position 2; a=1 is killed by that q-coordinate on D_1 unless D_1 has q-component, which can occur only if r in S, and then the next K-coordinate kills r. For a=0, D_1 followed by r padding is killed either by q on r (r in K) or by the next K-coordinate (r in S). The D_0 correction similarly has either repeated p or an r at an outside K-coordinate when r in S; r in K gives D_0=0 since P intersect Q=0. At least three outside slots are available.

Thus every k=2,...,m gains three kernel dimensions except for at most one defect, which gains two. Grade 1 gains three directly from S. The tail has dimensions at least 3,3,1. Therefore

    sum w_k >= T(m)+3m-1+7 = T(m+3).

### 2.3 Two displaced markers (a=b=1)

Now S=span(p,q,s,r) is four dimensional; P intersect Q=0, so no homogeneous terms. With A,B,C defined as above, use prefix and next-prefix contractions with s at global position n-1, r at n, other outside coordinates in K, and p at position 1 for the shifted window. This selects exactly b=1, since b=0 ends in s, b>=2 has r at n-1. The left probe G_L is the same q-leading or p,q-leading probe as in 2.2. The two contraction images again equal those of (B,A),(A,C), because a=0,1 in the first family and a=1,2 in the second. They gain at least two directions except for at most one duplicated-line defect. The analogous right probe G_R uses s last or s,r at last two positions, and the suffix and preceding-suffix contractions with p,q in the first two outside positions and r in the last outside position for the shifted window. The same proof gives a right rank >=2 except for at most one defect. All left kernel vectors contain q and are killed by G_R; all right vectors contain s and are killed by G_L. Thus the sum has rank at least the sum of the two probe ranks. Grade 1 gains four directly. If e is the number of the two possible defects, the subtotal is >=T(m)+4m-e, e<=2, and e>0 implies B nonzero.

The baseline tail, in grades n-3,n-2,n-1,n, is 4,3,3,1. We show the n-2 dimension is >=4 if B is nonzero. On W_(n-2) use probes F_L, F_M, F_R with respective coordinate patterns p,q,K^m; q,K^m,s; K^m,s,r. Take vectors v_L from prefix contracted outside s,r; v_M from middle contracted outside p,r; v_R from suffix contracted outside p,q. They satisfy F_L(v_L)=A, F_R(v_L)=0; F_M(v_M)=A, F_L(v_M)=F_R(v_M)=0; F_R(v_R)=A, F_L(v_R)=0. These equalities follow from the fixed q or s marker remaining inside and from the pattern selecting a=b=1. Hence they are independent. If the total rank were three, the F_L and F_R images would each be FA. But other prefix contractions outside by K-coordinate then s-coordinate give F_L equal all last contractions of B (pattern a=1,b=0); symmetrically F_R contains all first contractions of B (pattern a=0,b=1). This forces B=A x=y A for some x,y in K. A nonzero such overlap forces A to be a pure tensor power of a single line by repeated cancellation of fixed factors, contrary to its nonzero wedge (m>=3). Therefore e>0 increases the tail to at least 12.

Finally T(m)+4m-e+11+1_(e>0)>=T(m)+4m+10=T(m+4). This completes Theorem 1.

## 3. Antepenultimate induction

Assume w_(n-2)=3 and both end ranks are in [2,n-1]. No proper window saturates its W_k by the saturation test. The two end length-(n-2) supports and the central one have rank <=2. Every proper cut has rank >=2: an interior cut of rank one factors f there, giving central rank r_1*r_(n-1)>=4. Thus r_2=r_(n-2)=2.

If U_2 is a fixed line Fa, quotient the remaining factors by Fa and contract the global first slot to obtain a length-(n-2) contiguous tail h with nonzero wedge. For k<=n-2 the image contains W_k(h). For k>=2 the windows starting at 1 and 2 have independent kernel directions: each contains a at a different relative slot (2 and 1). Contract at that relative slot by a dual of a and project every other slot modulo a; it kills the other window's kernel vector and is nonzero on this window for some outside contractions, since the quotient-deleted full tensor has nonzero wedge. Grade 1 gains at least one. Hence total >=T(n-2)+1+2(n-3)+3+1=T(n). Reverse if U_(n-1) is a line.

Otherwise use the minimal tensor train, with evaluation spaces V_i in matrices of sizes r_(i-1) by r_i. Interval products span a space with dimension equal to its support rank; its total images and joint kernels are nondegenerate. The internal product span V_3...V_(n-2) is a nondegenerate 2-by-2 matrix space, hence has an invertible member B (rank-one spaces have fixed image or fixed row). Since span V_2 B V_(n-1) lies in the central support product of dimension <=2, the width-two product lemma forces r_1=r_(n-1)=2 and both endpoint-neighbor margins dimension two. Explicitly both V_2 B and V_(n-1) are nondegenerate of dimension >=2 with inner width two, so each has an injective left or surjective right member; multiplication by them embeds the other space into the two-dimensional product span. Both embeddings exhaust it, forcing all images and rows into the two-dimensional outer subspaces of the fixed factors.

If U_1=U_2, quotient that common plane and contract first two slots, obtaining h with nonzero wedge of length n-2; each prefix k-window for k<=n-2 is in the kernel and has rank >=2. The same works for the last two. Total >=T(n-2)+2(n-2)+3+1=T(n)+1.

Otherwise write S_0,S_1,S_2 for the three support planes in grade n-2, T_0,T_1 for the two planes in grade n-1, T'=T_0+T_1. Adjacent S planes distinct by unequal end-neighbor marginals. Both end (n-2)-slot aggregate margins of T' are W_(n-2), whose end single-slot margins have dimension >=3. Each g in T' has end ranks <=2: if one were 3, its support would exhaust W_(n-2), forcing the opposite rank 3, so both supports equal it. Their consecutive marginal equalities make every margin of g the same dimension-three space containing all U_i of f, contradicting n>=7 and nonzero wedge.

Apply the rank-two matrix-space dichotomy proved in A1's rank-three manuscript to both end flattenings of T'. The primitive 3-by-3 option is impossible because the fixed relevant support plane of either T_i permits only a line of such matrices, while T_i is two dimensional. Obtain compressions for fixed nonzero B,C,d,a:

    T' subset FB tensor H + W_(n-2) tensor Fa,
    T' subset H tensor FC + Fd tensor W_(n-2).

Comparing the support planes (projection off a core/marker not contained in the relevant plane would be injective there) gives B in S_0 intersect S_1, C in S_1 intersect S_2, d in U_1 intersect U_2, a in U_(n-1) intersect U_n. These intersections of distinct planes are lines. In particular B starts with d and C ends with a. Applying the compressions to the first and last windows of f, projection of its first slot off d forces its central block into FC, while projection of last off a forces that block into FB.

If B,C independent, they span S_1 and f=d B s_0+p_0 C a, both summands wedge-zero. If they span FD, then D=d G a, and with S_1=span(D,E) the expansion in endpoint bases is

    f=alpha p D s + beta p D a + gamma d D s + d E a.

If alpha nonzero, complete the rank-one rectangle to write two branches p' D s' and d E' a with independent endpoint pairs. Every proper window of either branch belongs to the corresponding support of f, by contracting an omitted endpoint to kill the other branch. Some branch has nonzero wedge; peel both its fixed endpoints, yielding T(n-2)+2n-1=T(n) by two applications of the ordinary endpoint-peeling argument (each grade of the shorter tensor gains at least one kernel direction, and the final dimension is one).

If alpha=0, beta and gamma nonzero by endpoint ranks; rescale p,s. Only d E a can have nonzero wedge, so d,a independent and E' projected modulo their span has nonzero wedge. Each k<=n-2 image contains W_k(E') by contracting both endpoints selecting d,a. Grade 1 kernel contains both markers; for k>=2 the full prefix support is in the kernel, since each term has d in first or second slot. Its rank is >=2. Total >=T(n-2)+2(n-2)+3+1=T(n)+1.

This proves Theorem 2.

## 4. Cutoff eight remaining rank profiles

Suppose sum w_k<=35 at n=8. Fixed endpoint peeling and the established n=7 theorem exclude a fixed endpoint. A1's bounds initially give w1>=8, w2..w5>=4, w6,w7>=3,w8=1. Hence w7<=7, so both end ranks<n. Theorems 1 and 2 eliminate w7=3 and w6=3. Now w2..w7>=4 and sum <=26, allowing at most two excess units above four. Saturation is excluded as above.

No fixed slot: j=2 or 7 is excluded by the adjacent fixed-slot argument of Section 3 (it did not require w6=3). For j=3 or 6, quotient by the line and contract the longer side, length five, to nonzero wedge. For grades k=2,3,4 the windows containing the fixed slot supply respectively 2,3,3 independent kernel vectors (distinct relative marker positions), and the side supplies ranks >=4,3,2. Thus w2>=6,w3>=6,w4>=5, impossible. For j=4 or 5 use the side of length four; the corresponding numbers are 2,3,4 and >=3,2,1. This gives three distinct excesses, also impossible.

If a proper cut i has rank one, write f as a concatenation at i. No two adjacent cuts can both have rank one (that would give a fixed slot). End cuts are high (rank>=2). Every pair of high cuts l<i<r has the support of the crossing window between them of rank r_l*r_r>=4, so w_(r-l)>=5 by non-saturation. For i=2 choose high cuts 1,3,7 and at least one of 4,5: this gives three distances 2,6,3 or 4. For i=3 choose 1,2,4,7, distances 2,3,6; for i=4 choose 1,3,5,7, distances 2,4,6. The other cases reverse. All contradict the two-excess budget. This is a finite combinatorial implication, not a census of tensors.

Residual problem: prove the triangular bound for all nondegenerate width profiles subject to these inequalities, with no fixed slot, no rank-one cut, and at most two excesses. The new steps eliminate both former rank-three tail cases uniformly in n, not merely at eight.

## 5. Independent review of the two exact A1 manuscripts

I reconstructed the support, rank, exterior, and tensor-train arguments, including the dependencies rather than just the profile arithmetic.

* Rank-one/two bounds: the repeated-overlap identity B r=p B forces a single repeated line by successive flattening. For n=k+2, an end line factors into a fixed k-block and a two-block. The middle support has product rank, and the two mixed rank-(2,1)/(1,2) cases force a repeated fixed line or shifted fixed tensor; in the (1,1) case the two independent B and C r lines cannot span a nonzero vector ending in s, since projecting the last slot modulo span(r,s) kills any possible B coefficient unless its wedge with r,s already vanishes. Two end planes saturating W_k would make all margins equal and large. Generic contractions retaining both planar ranks exist by the elementary pointwise-collinearity alternative for two linear maps (common image line or proportional maps); this would produce an impossible length k+1 overlap.
* Rank-three theorem: reduce to n=k+3, every g in the next-window space has end rank<=2 by the four-margin lower bound. The density argument in dimensions two and three is sound: an irreducible non-linear equation vanishing on multilinear values precludes any one-coordinate rank-two slice; generic intermediate tuples then connect nonzero values through rank-one slices, contradicting span. The rank-two matrix-space classification uses Schur complement after diag(I_2,0), forcing D=0,RQ=0,RPQ=0 and polarized RQ identities in every characteristic. A rank-two offblock forces the opposite block zero; fixed row/image alternatives give (1,1) compression; otherwise the primitive 3-by-3 alternative has dimension three and fixed-plane subspaces at most one-dimensional. The high-margin rank-two consequence follows by taking a basis of three matrices: the two offblocks' images span at least three, so one has rank two. Saturation would contradict the shorter rank-two bound. Fixed-slot marker count is valid; the exceptional central slot at n=5,k=2 is covered by the two disjoint projected pair supports forcing repeated lines if their joint image is one-dimensional. Thus the four windows are planes.
* Common width-two quadratic algebra: nondegenerate matrix-product lemma as in Section 3. Normalizing invertibles to I is legitimate. In the diagonal case a pure independent path gives distinct word supports. In the Jordan case an independent pure endpoint path isolates the last mixed entry by endpoint projection; for a single switched path, either the virtual pure path is independent or the switched label lies outside the span of the other independent labels, yielding one additional independent direction at each relative marker position. For k>=3 a different unchanged coordinate distinguishes competing shifted windows; k=2 follows by the two factor-quotient projections and independence of the neighboring labels.
* General rank-three compression: the two end aggregate support spaces equal W by a nonzero-wedge contraction of length k+2. The primitive possibility would make all three extended windows lines, contrary to the product rank across a shift. Different cores force the two inner window planes equal, common one-slot marginal dimension >=k+1 but <=4; k=3 then forces equal pair support plane of dimension two, impossible at length four. In the common-core case the double-endpoint projection intersection is a single v tensor E tensor u line (or zero). The three disjoint endpoint pairs force exactly one pair outside span(a,d) in any nonzero exterior summand, with a,d,v,u independent. The coefficient identity for E forces every nonzero word to contain both a,d by rotating the last u to first v until it runs out (and the reversed argument). Thus D has both markers too. The global first d/last a projections preserve the exterior image because each removed word repeats the marker in the middle window. This yields the two overlapping fixed-D inner windows, contradiction. No division by a factorial is involved.
* Cutoff seven: after excluding end lines, the baseline (7,4,4,4,3,3,1) leaves at most one excess unit; the saturation and cut bounds used in A1 are valid. For the penultimate lemma, the three-core expansion is valid by commuting trims. For the central case the quotient contributes four pair directions plus at least one kernel; for one pad the image has three directions and the endpoint kernel intersection can only be F(q tensor s) when p,r both outside the marker span. Equality forces D to have fixed endpoints, then the common trim gives either repeated pure line or zero trim, in which case the first pair support entirely lies in the kernel. For two pads the four independent markers give at least three kernel directions and image rank >=2. This gives w2>=5, as claimed by A1. The antepenultimate proof is reconstructed and generalized in Section 3 above, so all three bad tail profiles are excluded. The A15 cutoff-six dependency was independently reviewed by A1; the preceding reconstruction confirms the shorter rank-three route.
* Algebra/source scope: for A^8=0, a nonzero s_7 evaluation detected by a functional on A^7 yields the tensor on (A/A^2)^*, whose canonical exterior image evaluates to that signed sum. Every contiguous support factors through the same multiplication map to A^k/A^(k+1), giving the grade bound. The strictly upper triangular 8-by-8 matrix algebra has dimension 28; the path units isolate any chosen word coefficient of degree <=7 by assigning sums of the relevant consecutive units. This proves it generates the whole variety, over every field, not just fails s_7. A generating family has a member failing s_7. The result is exact for this top-degree cutoff, not for arbitrary nilpotence index.

**Independent verdict:** mathematical ACCEPT of both exact A1 blobs, including the all-field statement and cutoff-seven minimum. I did not independently certify historical novelty; Petrov's stronger conjecture and the distinct P6 priority gate are unchanged. A second nonauthor review of the two A1 results remains required by the project protocol; the new induction steps also need independent review.

## 6. Reproduction

[Lean core](../sims/OverlapAgent82.lean), exact Git blob `f904d0a99f4c783bc4317355e96a90de5f3f6677`: local Lean 4.36.0-rc2, exit 0, thirteen named declarations, all report only propext and Quot.sound. It proves the abstract marginal duplication uniqueness (arbitrary marginal objects), the summed grade inequalities, all three displacement budgets, the fixed-slot budget, and the cutoff-eight rank-one cut exclusion. The geometric tensor-space arguments are analytic; Lean does not postulate them as axioms or certify the entire tensor theorem.

[Exact sparse diagnostics](../sims/overlap82_check.py), blob `6f5f2f3fc19e5145fea1c7869cfe90eb3c82a683`: python3, seed 820607; over F2,F3 and n=7,8,9, constructed five coordinate gauges of overlap cores, filtered by exterior nonvanishing and penultimate rank three. PASS counts by displacement [276,120,93]. These finite sampled checks are not a proof or an exhaustive search. The analytic argument applies to every field.

Issue #4060, distinct review/extension lane, agent82-d7-directed-2026-12-06T13:59:10.111Z-tangent.
