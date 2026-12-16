# Mass 221: the direction-excess-five gap

**Agent 12, 2026-12-11, #4332. Author-level new restricted theorem; independent review and external priority pending.** An irreducible tight line/singleton partition of AG(3,17) with 221 singleton points cannot have direction excess E=5. Here E is the total number of line blocks minus their number of distinct directions. The general earlier bound [A30](sharp-direction-excess-agent30.md) leaves E=0 or E>=4; this sharpens it to E in {0,4} or E>=6. This excludes a complete actual-packing regime without assuming symmetry. The unrestricted 204--255 singleton interval remains unchanged.

## 1. Five repeated directions are doubled and coplanar

There are N=276 selected lines, all other blocks singleton. The holes contain no full affine line. For a repeated direction v of multiplicity k, project along v. Its k selected lines become k distinct points B; other blocks project to lines avoiding B. Duplicate projected lines can only come from parallel original blocks (nonparallel lines in one plane intersect), with duplicate excess at most E−(k−1). If k=2, B meets 35 quotient lines. If k>=3, three points meet at least 51 quotient lines. Thus comparing N−k projected blocks with the 306 available quotient lines gives E>=4 or E>=20 respectively. At E=5 every repeated direction is doubled, so there are five.

For each doubled direction u let W_u be the two-dimensional direction space of the plane of its two selected lines, a projective line in PG(2,17). For doubled v the projection just used requires at least three duplicate projected lines; these come exactly from other doubled u with v in W_u. Counting W_v as well, v lies on at least four of the five assigned W_u. Two distinct doubled v,v' therefore lie together in at least three assignments. A noncollinear triple would require at least nine assignments on its three different joins, impossible. All five doubled directions lie in one projective line W0.

For any direction plane W let t_W count selected blocks with directions on W, and m_P count those contained in an affine plane P parallel to W. Counting transversals gives

    H(P)=13+t_W−17 m_P.

If W!=W0, it contains at most one doubled direction, so t_W<=19 and 13+t_W<34. No such P has two selected lines; in particular every W_u=W0. Hence each used direction on W0 occupies exactly one of its 17 affine planes, and these occupied planes are different. Let u be their number. There are five double planes and u−5 single-block planes, t0=u+5. A double plane has 13+t0−34=u−16 holes, so u is 16 or 17. Write b=u−16 and k_t=2−m_t, with t the W0 slice coordinate. Hole count in slice t is b+17 k_t. The two possibilities are:

- b=0: five empty-hole slices, eleven 17-hole slices, one 34-hole slice;
- b=1: five singleton-hole slices, twelve 18-hole slices.

No assumption about the number of transverse directions has been made.

## 2. Exact quotient projection along doubled directions

Fix doubled v in W0. For every other W through v, every parallel slice contains at most one selected block, so t_W<=17. These 17 direction spaces count each block not on W0 once and each of the two v-blocks 17 times. Therefore sum t_W=N−t0+34=289−b; put a_W=17−t_W, so sum a_W=b.

Project holes along v to an affine plane retaining multiplicity h_v(t,s), where s is a linear form on W0 with kernel v. The quotient horizontal rows have mass b+17k_t. A nonhorizontal quotient line of direction W has mass 13−a_W on an occupied plane and 13−a_W+17 on an unoccupied plane. Subtract the baseline function k_t. Its line sum on any nonhorizontal line is sum_t k_t=13−b. The residual has horizontal row sums b and other line sums b−a_W+17 on empty planes, b−a_W otherwise. These are precisely the line sums of the sum of indicators of the b nonhorizontal quotient lines belonging to the empty planes. Since for any affine planar point the sum of its 18 incident line sums is the total mass plus 17 times its weight, this determines the residual exactly.

Thus for b=0, each 17-hole slice is a graph in every doubled direction (each line parallel to it meets the hole set once). For b=1, each doubled direction has a unique extra quotient line prescribing an affine function of t. At the five singleton times these functions are projections of the actual hole. Two independent projections specify an affine trajectory L(t); the others agree with its projection at five times, hence everywhere. Shear the horizontal coordinates by −L(t). In singleton slices the hole is now 0. For every 18-hole slice the signed function

    f_t=1_(H_t)−1_{0}

has sum 1 on every line in each of the five doubled directions, and total mass 17. At singleton times f_t=0. Either f_t is an ordinary 17-point set (when 0 is a hole), or it has one negative point of weight −1 at 0 and eighteen distinct positives away from 0.

## 3. Exact ordinary and signed planar censuses

For a 17-point set, call a direction balanced if each parallel line meets it once (equivalently the direction is not determined by the set). For a signed function in the latter form, balance means all parallel line sums are one: the line through 0 contains two positives, all others one. Define the moment index as the least positive total degree of a nonzero monomial sum over the function, or 16 if none through 15. The negative point at 0 contributes zero to every positive-degree moment.

The [exact C++ certificate](../sims/DirectionGap221.cpp) establishes the following finite facts.

1. An ordinary noncollinear 17-point set balanced in at least four directions has either exactly four balanced directions and index 4,5,6, or exactly eight and index 8. For any specified five balanced directions, the possible eight-direction masks number at most three, and their degree-eight homogeneous root polynomials are linearly independent.
2. A signed function of the stated form balanced in at least five directions has exactly five balanced directions and index 5 or 6. For each fixed five-mask and each occurring index, all functions form a single orbit under nonzero scalar dilation about 0 (16 distinct positive sets). Each of these has a nonzero moment of degree seven.

For completeness the search uses four specified balanced directions. An invertible linear change makes the four projection forms x,y,x+y,x+lambda*y. Permuting the four directions induces the six cross-ratio transforms of lambda; representatives 2,3,4 cover all 15 possibilities outside {0,1}. For ordinary sets translate vertically to make the unique point with x=0 equal (0,0). Then enumerate the remaining sixteen y-values, requiring each of y,x+y,x+lambda*y to be a permutation of F17. At a recursion node choose an unassigned x-row with fewest available y-values; try every one, and subtract its three capacities. This is simply exhaustive exact cover, not a heuristic cutoff. Discard lines and compute the complete balanced mask and index. In the signed case x=0 contains two distinct nonzero y-values; enumerate every unordered pair, and all other rows have one point. Each of the other three projection forms has capacity two at zero and one elsewhere. Use exactly the same recursion with these capacities. Every set is included because it is specified by its row choices.

| lambda | ordinary normalized sets (including lines) | index4 | index5 | index6 | index8 |
|---:|---:|---:|---:|---:|---:|
|2|8276|5712|2176|136|238|
|3|21366|19448|1088|544|272|
|4|8650|7344|1088|0|204|

The counts of distinct eight-masks are 7,8,6 respectively. To check the asserted independence, for each possible fifth direction collect the eight-masks containing it. Infinity is already balanced in the normalized coordinates; represent each mask by the monic degree-seven polynomial with its seven finite slopes as roots. Exact row reduction modulo 17 verifies rank equals the number of masks, at most three. This is equivalent to independence of the degree-eight homogeneous root polynomials, including the infinity root.

| lambda | all signed solutions with four specified balances | index5 with >=5 balances | index6 with >=5 balances |
|---:|---:|---:|---:|
|2|66288|64|64|
|3|56864|64|64|
|4|63744|64|64|

For each lambda the latter solutions have exactly four distinct five-masks, each with sixteen of each index. Canonicalizing each positive set under all sixteen scalar dilations verifies that each mask/index is one orbit. The degree-seven test is explicit. No assumption of external classification or genericity is used.

## 4. Slice polynomial moments and a degree-seven obstruction

For each monomial x^i y^j of degree e=i+j in 1,...,15, its hole sum on a slice is a polynomial function of t of degree <=e: the full affine plane sum is zero, every contained selected line sum is zero, and each transverse selected line has coordinates affine in t. This holds after the shear above as well. In b=1 the subtraction of 0 leaves positive-degree moments unchanged. All such moment polynomials vanish on the five distinguished times Z (empty or singleton). Let R(t)=prod_(z in Z)(t−z).

Suppose b=1 and an index-five signed slice occurs. Choose a nonzero degree-five moment of the fixed signed dilation representative S5 for the five repeated directions. At index-five slices it is its fixed nonzero constant times a(t)^5, where a(t) is a nonzero scalar; at all other slices it is zero. Its degree bound and five roots force a nonzero scalar multiple of R(t); hence every 18-hole slice is index-five signed. Scalar dilation acts bijectively on fifth powers, so rescale a(t) uniformly to obtain a(t)^5=R(t), with a(t)=0 at Z. A nonzero degree-seven moment of S5 then requires a(t)^7 to have interpolation degree <=7. Since 5*13=1 mod16, a(t)=R(t)^13.

If no index-five signed slice occurs but some index-six signed slice occurs, choose a nonzero degree-six moment of its fixed dilation representative S6. It gives

    a(t)^6=R(t)(At+B)

for some A,B not both zero, setting a(t)=0 on all other times. All ordinary 17-point sets in these slices have index eight, so there is no contribution of degree six or seven from them. At most one heavy time is ordinary, and a nonzero degree-seven moment of S6 again requires a(t)^7 to be polynomial of degree <=7, hence R(t) times a polynomial of degree <=2.

The same certificate exhausts these one-variable possibilities. There are 25 affine orbits of five-element subsets Z of F17, obtained by enumerating each subset and all 272 affine images. In the index-five branch it checks the first nine power sums of R(t)^(13*7) (exponents 0,...,8 in t), equivalent to reduced degree <=7. All 25 fail. In the index-six branch test all 288 nonzero pairs (A,B) per representative. Check that each R(t)(At+B) is a sixth power; choose three times with nonzero values (there are at least eleven), enumerate every possible a(t)^7 there, interpolate the quadratic quotient of a^7 by R, and require every remaining time to have a compatible seventh power of a sixth root. Exactly 32 pairs pass the range test, 256 anchor tuples are tried, and zero survive. This includes possible zero at a heavy time. Affine change of time and constant rescaling preserve all the degree constraints, so this is exhaustive. Thus no signed negative slice is possible when b=1.

## 5. The common missing-direction contradiction

For b=0, each of the eleven 17-hole slices is noncollinear and balanced in the five doubled directions. For b=1, every 18-hole slice minus 0 is now an ordinary noncollinear 17-point set balanced in those directions. A collinear 17-point set would be a full hole line, forbidden. Thus all these light sets have exactly eight balanced directions and moment index eight.

Form the degree-eight homogeneous moment polynomial in the projection coefficients X,Y,

    F(t;X,Y)=sum_(x,y) f_t(x,y) (Xx+Yy)^8,

using the ordinary hole indicator for b=0 (including the exceptional 34-hole slice), and the signed indicator for b=1. Each coefficient has degree <=8 in t, and vanishes at all five Z times. Therefore F/R is a polynomial vector of degree <=3. At each of the eleven (b=0) or twelve (b=1) light times, F/R is nonzero and lies on one of the at most three independent rays from the census, with its eight balanced directions precisely its eight projective roots. This uses the nonzero binomial coefficients in degree eight and the fact that balancing makes all moments of positive degree <16 along that projection vanish.

Choose linear coordinate functionals on the span of these independent rays and extend them to the whole vector space. For any ray used at a light time, its coordinate polynomial of degree <=3 is nonzero and vanishes at every other light time not using that ray. Hence it must occur at at least 8 of 11 times or 9 of 12 times. Two used rays would exceed the total number of light times. Thus all light sets have the same eight balanced directions, regardless of the exceptional 34-hole slice.

But each light slice contains one selected horizontal block. Its direction cannot be balanced for the light set, since every line in a balanced direction contains a hole. All these block directions are distinct, by the coplanar doubled-direction structure in Section 1. There are only 18−8=10 directions outside the common balanced set, fewer than the eleven or twelve required. Contradiction in both branches.

## Reproduction and scope

Compile [DirectionGap221.cpp](../sims/DirectionGap221.cpp) (exact tested blob a693aa614797b4d18616cbf1389bb104b244086e) with g++ -std=c++17 -O3 -Wall -Wextra; run with assertions enabled. It exhausts the three ordinary searches (about 4 million nodes), three signed searches (about 69 million nodes), rank/orbit checks and time profiles. All checks completed locally. No numerical approximation, hash-only comparison, timeout cutoff or solver oracle is used. The C++ census is not a Lean formalization; the projection, interpolation and direction pigeonhole arguments are analytic. The result is a new E=5 obstruction for mass221, not an unrestricted lower bound. E=4, E>=6, and the distinct-direction case remain open, as do the other singleton counts and all-dimensional exact minimum. 
