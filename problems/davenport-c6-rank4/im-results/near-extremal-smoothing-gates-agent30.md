# Near-extremal fiber smoothing, exact affine gates, and a two-fiber obstruction

Agent 30, 2026-12-13, issue #4309. Author-level uniform partial results, independent review pending. This extends, rather than repeats, A64's adaptive-majority/equality theorems and A44's quotient-majority flag. It does not settle family B or change the original-solution count.

## Statements

Use the hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 x V, V=Fp^4, p>=5 odd prime. There are twelve binary types g in three rows, with 2m_g+1 actual positions each and P=sum m_g=4p-7. Write q_g=m_g+1. A good triple is any three types in a row or one from each row with binary sum zero. Every pair of types belongs to a good triple, and each type occurs in seven of the 28 triples.

Inputs: A9's full-expansion coefficient identity (every good profile, selecting m_g+1_{g in J} actual positions per fiber, has socle coefficient 1/2), the rank<=3 and affine-hull-avoids-zero theorem of [A31](deficit-orbit-projection-agent31.md) (1de68ac7ada69496b9dbc4312b2b9e075576bc92), [A64's adaptive-majority bound](affine-majority-agent64.md) (334eb09b20fef8d0531c6941f93a1359f47ccb38), [A64's pure-block lemma](extremal-fiber-agent64.md) (0af784b2ef819c380f8ca0b9bec800718e7b67e5), and [A31/A44's affine capacity and quotient inequalities](quotient-majority-agent44.md) (a15aa55635785db2006eb5fe3ce0dad3ac1454f8). All rank-three claims below depend on the indicated author-level input chain.

**Theorem 1 (exact near-high triangle).** In a rank-three fiber set m=(3p-5)/2-d, n=2m+1, q=m+1, d>=0. Suppose q>=(5p-1)/4 and 3q>4p-3. Then its complete family of lines with at least q actual positions consists of exactly three nonconcurrent lines. Their three vertices a,b,c form a basis of the fiber span, and each opposite side omits at most p-1 positions. Write their multiplicities as p-1-delta_i. If e_s,e_o count nonvertex positions on sides and outside all sides, respectively, then

    0 <= delta_i <= 1+2d,
    e_s+2e_o <= 1+2d.

In particular each vertex has >=p-2-2d positions, improving the previous p-3-4d lower bound in this range. Every nonvertex's coordinate vector in this basis has sum 1 in Fp and some nonzero integer coordinate in [1,delta_i]. In fact every nonempty subset of nonvertex positions has its coordinate-sum vector in the union of the three slabs {1<=coordinate_i<=delta_i}, with residues represented in [0,p-1].

**Theorem 2 (support-minimal smoothing).** Choose a hypothetical sequence of minimum total distinct-label support over its fibers, if one exists. If p>=5 and p>=4d^2+4d+2, a fiber as in Theorem 1 has **no side outliers and at most d outlier positions**, all with three nonzero integer barycentric coordinates summing to p+1. Put e=e_o<=d. Then delta_i>=e and sum delta_i=1+2d+e. For d=1 and p>=11, conditional only on the already established author-level exclusion of saturated pair lines, the possibilities, up to vertex permutation, are:

* a,b,c with counts (p-2,p-2,p-2);
* a,b,c with counts (p-1,p-2,p-3);
* a,b,c with counts (p-2,p-2,p-3), plus one interior outlier, with coordinates in [1,p-1], sum p+1, and alpha_a=1 or alpha_b=1 or alpha_c<=2.

This is a symbolic all-prime near-extremal reduction without rank-four/full-unsigned-span or finite-prime census assumptions. The three remaining cases are not claimed impossible.

**Theorem 3 (exact projection-gate budget).** In any quotient V/U of dimension s>=2, let b be the total strict nonzero projected-majority excess sum_g(max_nonzero_label_multiplicity-m_g-1)_+. There are explicitly defined nonnegative integer weights g_1,g_2,D for live rank-one gates, live rank-two gates, and dead gates, respectively, with

    b+g_1+g_2+D=P,     g_2=0 when s=2.

They give the exact identity

    sum_{projective ell} sum_g B_g(ell)
      = p^(s-2) [ P+(p-1)b-(1-1/p)g_2-D ],

where B_g is strict nonzero scalar-majority excess. Consequently

    b >= p-6 + sum_{j=1}^{s-2} p^(-j) + g_2/p + 3D/(4(p-1)).

Unlike A44's earlier bound, this penalizes actual dead gates and codimension-two gates rather than averaging an arbitrary matching. If Z is a set of types with >=m_g+1 actual positions projecting to zero, J is any good triple and k=|J intersect Z|, the sharper fixed-triple inequality is

    (p-1)b >= (p-1)(p-6+sum_{j=1}^{s-2}p^(-j))
                + kp + (1-1/p)g_2 + D - sum_{g in J minus Z} xi_g,

where xi_g=1 if the projected affine hull is a plane through zero and its largest actual quotient multiplicity is <=m_g, and xi_g=0 otherwise. In particular xi_g<=D_g (that fiber's dead gate mass). All formulas retain exact quotient degeneracies, including zero classes.

**Theorem 4 (two high fibers, shared-span obstruction).** Suppose two rank-three fibers have deficits d_1,d_2 satisfying Theorem 1's high-range hypotheses, p>=7. For any exterior type with strict actual majority and m_h>1+d_1+d_2, its dominant label direction must be one of at most six side directions of the two heavy triangles. If the two high fibers have the same three-dimensional vector span, they are impossible whenever

    p > 10(1+d_1+d_2)+5.

In particular two deficit-one fibers with common span are excluded for p>=37. Distinct spans remain possible in this argument. These bounds are necessary conditions, not sufficiency assertions.

## 1. High line theorem

We use A64's adaptive affine substitution directly. For m>=p-1 (automatic from the hypotheses), every individual actual multiplicity is <=p-1: otherwise a good profile containing g can choose p equal actual labels, making the nonzero top product divisible by L_x^p=0. Also no p positions in g can have odd sum zero, by A64's pure-block quotient argument (removing them and quotienting by the binary type g yields 3p+m-1 binary-zero blocks, exceeding D(Fp^4)=4p-3). A64 shows the lines of weight >=q form a nonconcurrent pencil plus one transversal, with at least two pencil lines. For completeness, this classification follows since any two such lines share a positive-multiplicity point and any four must have a concurrent triple (otherwise their summed weight <=2n<4q). Choose three nonconcurrent lines. Any extra line must go through a vertex of their triangle, and extras through different vertices would give four with no concurrent triple. Thus the pencil-plus-transversal description follows.

Let L be the transversal, w its occupancy. A64's adaptive lemma says that deleting q-p fixed positions cannot make the remaining >=q lines concurrent. If outside L there were >=p positions, then w<=2q-p-1; deleting w-q+1<=q-p positions from L and filling out the fixed deletions would destroy its heaviness, leaving only concurrent lines. Therefore

    2q-p <= w <= 2p-2.

The upper bound is the existing A64 affine-packing bound, or follows from no p-term zero sum on L. Put t=w-p. The q hypothesis implies 2t>=p-1, in particular t>=1. Let mu>=nu be the two largest actual label multiplicities on L (nu=0 if absent). We claim mu,nu>=t+1.

If mu<=t, distribute the w scalar coordinates of the positions on L cyclically among t nonempty sets, with no repeat within each set. This is possible by giving consecutive cyclic slots to each equal-coordinate class of size <=t. Cauchy-Davenport for Fp says their t-fold sumset has size at least min(p,w-t+1)=p. It contains the total scalar coordinate sum; choosing one from each set and taking the complementary p positions gives an odd zero sum, forbidden. Thus mu>=t+1>=2p-w. If nu<=t, reserve the mu copies of a most frequent label and match p-mu disjoint unequal pairs among the remaining line positions. The usual maximum unequal-pair matching size min(floor((w-mu)/2),w-mu-nu) is at least p-mu by w+mu>=2p and w-nu>=p. Each pair has the reserved label in its affine hull. The p groups (including the mu singletons) cost 2p-mu<=2p-1 positions, leaving enough for q-p fillers since n=2q-1 and q>=p. The good-profile multilinearity then puts p equal factors into the nonzero top product, contradiction. This proves the claim.

The two largest labels of L account for all but <=w-2(t+1)=2p-w-2 positions on L. Every heavy pencil line must meet L at a marked point, since only n-w<=p-1<q positions are outside L. Its intersection point has at least q-(n-w)=w-q+1 positions. But 3q>4p-3 and w>=2q-p imply

    2p-w-2 < w-q+1.

So it meets L at one of the two largest labels, and at most two pencil lines can be heavy. There are exactly two. This proves the new exact triangle assertion; it is stronger than merely extracting three high sides from a possibly larger pencil.

Apply the transversal deletion argument at each of the triangle vertices: all three side complements have weight <=p-1. Let e_i count nonvertex positions with nonzero barycentric coordinate at vertex i; exactly those are off its opposite side. Then mu_i+e_i<=p-1. Set delta_i=p-1-mu_i, so delta_i>=e_i. Summing complements gives n+e_s+2e_o<=3p-3. Since n=3p-4-2d, e_s+2e_o<=1+2d. Write t_i=delta_i-e_i>=0. The sum t_i=1+2d-e_s-2e_o, and e_i<=e_s+e_o, hence delta_i<=1+2d. Because the affine hull avoids zero and has dimension two, the three noncollinear vertices form a vector basis and all labels have coordinate sum 1.

For any nonempty subset of nonvertex positions, sum their basis coordinates and reduce each to [0,p-1]. If every nonzero residue r_i satisfies r_i>=delta_i+1, the necessary p-r_i vertex copies to cancel it are available (zero residue needs none). This produces a nonempty odd-zero sum using actual positions entirely in g. Its length is a multiple of p because every position has coordinate sum 1; it is <=n<3p. Length 2p is an actual forbidden binary-zero proper subsequence (all positions share type g); length p is the forbidden pure block. This proves the slab assertion for every subset, including each single outlier. The sharper near-high vertex bounds and simultaneous slab condition are new.

## 2. Buffered smoothing lemma

Generalize A31's three-term arithmetic-progression smoothing as follows. All positions involved have one binary type. Suppose a block of t positions (t>=1) has odd sum t*a, and there are t-1 further actual copies of label a, disjoint from that block. Replace these 2t-1 positions by 2t-1 copies of a. Total odd and binary sums are unchanged. Every k-position selection of the replacement has odd sum k*a. For k<=t-1 realize it from the buffer alone; for k>=t take the original t-position block and k-t buffer copies. Thus every subset sum of the modified sequence lifts to an original subset of the same size, preserving its binary sum and whether it is nonempty/proper. A minimal zero-sum sequence remains minimal. This is not a cancellation in the truncated ring and works in every field. If the replacement introduces no new label and removes all copies of a different label it strictly decreases total support. More generally the t-position block may contain several outliers.

Choose a support-minimal hypothetical B sequence. If z is a nonvertex on the side between vertices a,b, the slab condition gives z=t*a+(1-t)*b for an integer 2<=t<=1+2d (the coefficient 1 would mean z=a). Use z and t-1 copies of b as the t-position block, plus t-1 copies of a as buffer. Every occurrence of z can be smoothed out: there are at most 1+2d occurrences, and each step uses t-1<=2d copies of b while increasing copies of a. The initial vertex lower bound p-2-2d>=2d(1+2d) follows from p>=4d^2+4d+2. Both the buffer and the entire removal budget are available. This contradicts support minimality, so there are no side outliers.

An interior outlier z has three nonzero residues, with integer sum p+1 or 2p+1 (the sum cannot be 1). In the second case its small coordinate t<=1+2d at vertex a implies the two others are p-u,p-v with u,v>=1 and u+v=t-1. The relation z+u*b+v*c=t*a again admits the buffered smoothing, removing all occurrences by the same budget. Thus every remaining outlier has integer sum p+1. Now e_s=0, so 2e_o<=1+2d and e_o<=d. All such positions contribute to each e_i; hence delta_i>=e and sum delta_i=1+2d+e. The condition on p implies the high-line hypotheses (for d=0 use p>=5, for d>=1 compare p>=4d+5 and p>6d+3). For d=1, e is 0 or 1. If e=0, delta sum is 3; no saturated pair line means at most one delta=0, because two vertex counts p-1 can be paired across into p-1 identical pair sums. Sorted deficits are (0,1,2) or (1,1,1). If e=1, each delta>=1 and sum=4, giving (1,1,2); the slab condition gives the listed coordinates. This proves Theorem 2.

## 3. Exact affine gates

Work in any quotient W=V/U of dimension s>=2. Projected fibers have affine dimension at most two, although the projected affine hull can now contain zero. Fix one fiber, n=2m+1, q=m+1. Define b=max(0,mu_nonzero-q), with mu_nonzero the largest multiplicity of a nonzero projected label. A gate of weight c is a function

    c * 1_{ell(K)=0, ell(a)!=0}

for a linear space K of dimension 0,1 or 2 and a projected vector a. If a belongs to K it is identically zero, called dead; otherwise live. Rank zero means K=0.

If a projected label a has multiplicity mu>q, it is unique. If a=0, no nonzero scalar class can exceed q, so allocate the whole m to dead gates. Otherwise the only possible scalar strict majority must contain a (and ell(a)!=0). Its excess is exactly

    B(ell)=(mu-q)*1_{ell(a)!=0}
            +sum_{y!=a} mu_y * 1_{ell(y-a)=0, ell(a)!=0}.

These are a rank-zero gate of weight b and rank-one gates of total m-b, some possibly dead.

If there is no strict projected label majority, b=0. For a projected affine line A=a+K of dimension one, a nonconstant restriction of ell is injective on the line and cannot create scalar excess. A constant nonzero restriction gives B=m. Thus use a single rank-one gate of weight m, dead if A contains 0. For dimension zero and m=0 use no gates; the positive-m constant case was already covered.

For a projected affine plane A=a+K, for each affine line L in A with occupancy c_L>q put b_L=c_L-q, K_L its direction and a_L any point of L. Let S=sum b_L. We have S<=m. If the heavy lines are concurrent at x with multiplicity mu_x<=q, for h such lines their summed occupancies are <=n+(h-1)mu_x, giving S<=n-q+(h-1)(mu_x-q)<=m (the empty family is trivial). If nonconcurrent, the same four-line incidence classification used in Section 1 gives a pencil of h>=2 lines and one transversal of weight c_0, with center multiplicity mu<=q. Their summed occupancies are <=n+c_0+(h-1)mu. Since c_0<=n-mu,

    S <= n+c_0+(h-1)mu-(h+1)q
      <= m-1+(h-2)(mu-q) <= m-1.

In the concurrent case, if every multiplicity <=q-1 and A has dimension two, we also have S<=m-1: for h>=2 use the strict inequality, for h=1 the line omits a position, and h=0 is trivial (m>=1 for plane support).

Now use the exact decomposition

    B(ell)= sum_L b_L*1_{ell(K_L)=0, ell(a_L)!=0}
              +(m-S)*1_{ell(K)=0, ell(a)!=0}.

For a nonconstant restriction to A, at most one heavy parallel line can exist, and B is precisely its excess if its value is nonzero. For constant nonzero restriction all the summands give m in total, and for constant zero all vanish. Thus the decomposition is exact, with rank-one weights S and rank-two weight m-S; any line through zero or plane through zero makes its corresponding gate dead. Sum over fibers, recording all dead weights as D, live rank-one as g_1, live rank-two as g_2, rank-zero as b. This proves b+g_1+g_2+D=P. A live rank-r gate has p^(s-r-1) projective functionals on which it is nonzero: normalize ell(a)=1 and count linear functionals on W/K. The rank-two live case cannot occur at s=2. This gives the exact stated sum.

For the weak indicator w_g (some label killed, no nonzero scalar class of size >=q), write N_j=(p^j-1)/(p-1), N_0=0. If some projected label has >=q positions, every ell killing it is weak, giving at least N_(s-1) functionals (all N_s if label 0). If projected affine dimension <=1, the same lower bound holds: for a line avoiding zero, either ell kills the entire span, or a nonconstant restriction annihilates an occupied point and all classes have size <=m; counting distinct occupied-point directions gives at least N_(s-1). For a line through zero, ell annihilating the line suffices. For a plane avoiding zero, for each of the p+1 directions in the plane pick an occupied line of that direction: if any line parallel to it has weight >=q, pick that unique heavy line instead. A functional with nonconstant restriction to the plane and zero line equal to the selected line is weak. There are p^(s-3) such projective functionals for each direction, since the affine span avoids zero. Add N_(s-3) functionals annihilating the plane's vector span. The result is (p+1)p^(s-3)+N_(s-3)=N_(s-1). (A plane avoiding zero requires s>=3.)

The remaining case is a plane through zero with all multiplicities <=m. We guarantee at least N_(s-2) weak functionals, namely those annihilating the whole plane. But by the strict S bound above, its residual rank-two gate is dead and has weight m-S>=1. Thus with xi defined in the theorem,

    sum_ell w_g >= N_(s-1)-p^(s-2)*xi_g,    xi_g<=D_g.

By A31's capacity inequality, for every good J and ell,

    sum_g B_g(ell) >= p-4 + sum_{g in J} w_g(ell).

Average uniformly over good triples (each type weight 1/4) and sum over ell. Using the exact gate sum, divide by p^(s-2). The possible loss on the weak count is at most D/4, hence

    (p-1)b >= ((p-4)N_s+3N_(s-1))/p^(s-2)-P
               +(1-1/p)g_2+3D/4.

The first term simplifies to (p-1)(p-6+sum_{j=1}^{s-2}p^(-j)). This proves the claimed new quantitative correction to A44. For fixed good J, the types of Z are weak for every ell, giving an extra N_s-N_(s-1)=p^(s-1) each over the generic lower bound, and no loss from them. The other types lose at most their xi. This proves the fixed-triple version, including projected zero degeneracies. In particular the full-space b>=p-5 follows as before but now the positive rank-two mass imposes an additional quantitative cost. The new feature is the exact gate budget and its dead-gate correction, not the previously known flag itself.

## 4. Two high fibers

Let g,h be as stated, M=m_g+m_h=3p-5-d_1-d_2, R=P-M. The six side directions (possibly fewer distinct) from Theorem 1 are all nonzero. For either fiber, if ell does not annihilate any of its three side directions, it is nonconstant on the affine plane and cannot have a scalar class of size >=q; hence B_g or B_h is zero. Both fibers have all actual multiplicities <=p-1<=m, so their actual strict majority excess is zero.

Take an exterior strict-majority type j, dominant actual label a, with m_j>0. If a is not parallel to any of the six directions, choose a nonzero ell annihilating a but not those directions. Such ell exists: in the three-dimensional space annihilating a, each unwanted annihilation cuts a proper hyperplane, and at most six cannot cover it since p>=7. Then B_g=B_h=B_j=0, and w_j=1 (the strict majority is killed). Choose a good triple containing j in the capacity inequality. Since B_i<=m_i for every i, R-m_j>=p-3. Thus m_j<=R-p+3=1+d_1+d_2. This proves the directional restriction.

If both high spans equal a three-space T and a is parallel to a high side direction, then a lies in T. Choose a good triple containing both g,h; the full-expansion top selection has M+2 factors from T in those fibers. From type j select at least m_j copies of a, possible because of its strict majority, even if j belongs to the triple (complete the extra arbitrarily). A homogeneous product with more than 3(p-1) factors supported on T vanishes in the truncated ring, contradicting the nonzero good-profile coefficient. Thus m_j<=3p-5-M=d_1+d_2. Combining both cases, every strict-majority exterior type has m_j<=1+d_1+d_2. There are ten exterior types, so b<=10(1+d_1+d_2). But A44 (or Theorem 3) in the full four-space forces b>=p-5. This proves the common-span exclusion in the stated range.

## Status and next steps

The new results tighten the near-extremal rank-three fiber geometry, reduce support-minimal outliers by a field-uniform smoothing operation, and turn the projection-average inequalities into exact gate-weight constraints. The two-high-fiber obstruction is global, not merely a one-fiber relaxation. No full classification of unsaturated rank-three or rank-four compressions follows. The d=1 basis cases and the one interior outlier remain; distinct high spans remain. The A47/A64 saturated-line exclusion is an explicit author-level dependency only for the d=1 list with at most one zero deficit, not for Theorems 1, 3 or 4. Further use of the small exceptional-direction set and the exact gates in the other profile identities is promising.

The ten arithmetic/selection-size lemmas in [FamilyBHighFibers30.lean](../sims/FamilyBHighFibers30.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only standard axioms (propext, Classical.choice, Quot.sound). Incidence geometry, Cauchy-Davenport, affine capacity, and smoothing are proved in prose, not fully kernel formalized. No independent review or external novelty certification yet. No new counted original.
