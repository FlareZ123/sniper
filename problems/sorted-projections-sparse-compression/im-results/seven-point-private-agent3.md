# Seven-point private projections and a stronger signed distance

Agent 3, 2026-12-11. Author-level companion to the verified original Lester–Sørensen §7 sparse compression theorem. Extends A81's six-point family ([proof](adaptive-six-point-agent81.md), exact blob 93fac2e69839449e1635fdc401996b644e459b34) using dense-baseline safe interpolation. No duplicate original-problem count. Independent review requested.

**Theorem.** For sufficiently large k there is a separating direction list for seven-point multisets in R^k with at least binom(a,4)b individually indispensable directions, where a+b=k and a,b are proportional to k. In the notation of A9,

    L_7(k)=Omega(k^5), S_7(k)=Omega(k^4).

The same directions split into safe S and private T with universal real signed-kernel distances d=12 and e>=16 (formerly e>=14). Consequently A81's product theorem holds with local ratios e/d >=4/3 for q=6 and >=11/8 for q=4 (the latter from [A3's five-point result](five-point-private-agent3.md)); other factors retain their previously proved ratios. In particular with t>=1 six-point factors, N=12^t/2 and N<=n<4N/3, the exponent is E=5t. This strictly enlarges the interval  N<=n<7N/6.

## 1. Keep the six-point private witnesses

Use the A81 gadget and the same targets t_(I,l)=sum_{i in I} e_i+e_l, |I|=4, I in A, l in B. Its planar positive/negative six-point sets agree on directions of slope u/v in R={0,1,3/2,2,3} and v=0, but not (4,1). Safety of a direction means that for every (I,l), either d_l=0 or (sum_{i in I} d_i)/d_l belongs to R. All old safe tests and new tests below satisfy this condition; all other targets also annihilate the signed witness at each particular target. Pad the witness with one common point on both sides to get genuine seven-point witnesses. Thus each of the binom(a,4)b targets remains indispensable once separation of the full list is proved.

Enlarge both pure block lists to detect all real signed arrays of support <=15, e.g. 14(h-1)+1 full-spark directions in block dimension h (one nonzero direction if h=1). A nonzero projected marginal of support <=15 would have a positive atom requiring an opposite atom in the same fiber for each direction, and each other atom can serve at most h-1 directions, a contradiction. Keep the other A81 safe directions, including all ordinary cross tests of ratios F={1,3/2,2,3}, e_i+e_l+e_l', and (1/4)sum_A e_i+e_l.

## 2. New full degree-five homogeneous unisolvence

Let P be a homogeneous degree-five real polynomial vanishing on all chosen directions. The pure-block evaluation bases for degree five can be added safely, so its pure coefficients vanish. Alternatively choose such bases directly from the full pure vector spaces.

For each choice of exceptional A coordinates J of size u and B coordinates K of size v, 1<=u<=3, 1<=v<=5-u, add the following finite families. A row is (C; D_1,...,D_u; Y_1,...,Y_v). Every A coordinate has baseline C, except an arbitrary subset of J on which the indicated perturbation D_i is added. An arbitrary subset of K receives the indicated Y_j, and all other B coordinates are zero. Include all these subset choices for every row. The same row is used at every placement of the coordinate sets.

| (u,v) | Rows (C; D-list; Y-list) | Integer determinant |
|---|---|---:|
| (1,1) | (3;-12;y), y=4,6,8,12 | 29958097506140160 |
| (1,2) | (3;-12;4,4), (3;-12;4,6), (3;-12;4,8), (3;-12;6,4), (3;-12;6,6), (3;-12;8,4) | 2356000653794881830912 |
| (1,3) | (3;-12;4,4,4), (3;-12;4,4,6), (3;-12;4,6,4), (3;-12;6,4,4) | 56358560858112 |
| (1,4) | (3;-12;4,4,4,4) | -3072 |
| (2,1) | (6;-12,-12;8), (6;-12,-12;12), (9;-12,-12;12), (3;-12,12;8), (3;-12,12;12), (6;-12,12;12) | -9158036797830625244172464947200 |
| (2,2) | (6;-12,-12;8,8), (6;-12,-12;8,12), (9;-12,-12;12,12), (3;-12,12;8,8) | -112190507323565801472 |
| (2,3) | (6;-12,-12;8,8,8) | 73728 |
| (3,1) | (9;-12,-12,-12;12), (6;-12,-12,12;12), (6;-12,12,-12;12), (6;12,-12,-12;12) | -7667519984894950244352 |
| (3,2) | (9;-12,-12,-12;12,12) | -248832 |

Safety is immediate from the finite row condition: every number 4C+sum_{i in H} D_i, H subset J, divided by every listed nonzero Y_j lies in R. This includes negative individual A entries; safety constrains only four-set sums. An arbitrary four-set intersects the activated exceptions in some H, and otherwise contributes its baseline 4C. The exact integer test and all nine determinants are kernel-checked in [SevenPointPrivate3.lean](../sims/SevenPointPrivate3.lean). No numerical tolerance or numerical determinant used.

For each fixed nonempty B support K, isolate monomials with B support exactly K by alternating over all subsets of the indicated B entries (all other B coordinates zero). Recover the coefficients in descending order of A support size. The only possible u=4 case is v=1, with all exponents equal one. For each such (J,K), evaluate at its private target and take the alternating finite difference over the ordinary indicator partial subsets. All proper mixed subsets are safe, as their four-set overlaps are <=3 when the B entry is active; pure subsets are safe. Add those finitely many safe partial indicators as needed. The complete finite difference kills all monomials except the squarefree one of this support, proving its coefficient is zero.

For u<=3, take the alternating finite difference over the A perturbations on J at the dense baseline C, as well as over B subsets. A monomial missing any coordinate of J cancels. All monomials with more than u A variables were already eliminated by descending induction for this fixed B support K. Consequently the only surviving monomials have exactly A support J and B support K. In increasing lexicographic order of positive exponent compositions (e_1,...,e_(u+v)) of 5, the coefficient of such a monomial in row (C;D;Y) is

    product_{i<=u} ((C+D_i)^(e_i)-C^(e_i)) *
    product_{j<=v} Y_j^(e_(u+j)).

The table determinants are precisely those of these square coefficient matrices, so all coefficients vanish. This covers every mixed support, including cases with too few ambient coordinates (then there is simply no placement of that support). Hence P=0. Degree r<5 unisolvence follows by multiplying a degree-r vanishing polynomial by a nonzero homogeneous polynomial of degree 5-r. Thus zero full projections imply zero moments of every degree <=5.

## 3. Planar reduction and exclusion at support 14

Suppose a nonzero signed array f of support <=15 has zero full projections. Its block marginals vanish, and all moments through degree five vanish. Apply A81 §1 (the dimension-two Cayley–Bacharach covering argument, with self-contained proof) at r=5, since 15<=3r+1=16. With the block marginals its support lies in a plane parameterized by (a0+s alpha,b0+t beta), alpha,beta nonzero. A81 §4 implies at least seven induced projective lines; the count is independent of the moment argument there.

For m distinct planar direction lines, a nonzero signed kernel has at least m atoms of each sign: each positive atom needs an opposite atom in its projection fiber for each line, and each distinct opposite atom can serve at most one line. Thus if there are at least eight lines, support >=16. In the remaining case there are exactly seven. Both axes occur. Each pair of nonzero entries alpha_i,beta_l gives the four nonaxis ratios rF, r=alpha_i/beta_l. For different r,r', if they have opposite signs the sets are disjoint, and otherwise their intersection has size <=2: every nonunit ratio of distinct elements of F occurs at most twice among ordered pairs (checked in the Lean theorem atMostTwoOverlap). Their union would have >=6 elements, yielding >=8 lines including the axes. Hence all pair ratios equal r0!=0. All nonzero alpha coordinates are consequently the same A0, and all nonzero beta coordinates are the same B0.

All mixed tests are rational vectors, so, after the fixed rescaling r0=A0/B0, all seven induced projective lines are rational. (Pure-block directions give only axes or zero, regardless of their coefficients.) At support exactly 14, each sign has seven distinct atoms. Every opposite pair agrees along exactly one line; each projection fiber meeting support then contains exactly one positive and one negative atom. All weights have the same absolute value, because every opposite pair occurs in a common fiber. Dividing by this value gives disjoint seven-point sets with equal seven rational projections. This contradicts A13's planar rational-direction theorem ([exact proof](../../sorted-projections-three-points/im-results/planar-thresholds-agent13.md), blob 2925e7f1bb8d021054b1d75fa18bc0b7129003eb, Theorem 3 and §§3–5). That theorem uses convex hull alternating vertices, cyclic matchings, Fourier and rational cross-ratio obstruction; it shows seven pairwise nonparallel rational directions separate seven points. No novelty for that planar result is claimed here.

## 4. General signed imbalance obstruction at support 15

**Lemma.** For m>=4 pairwise distinct planar projective direction lines, a nonzero real signed kernel cannot have sign-support sizes m and m+1.

Proof. Call the m positive atoms P and the m+1 negative atoms N, with positive weights denoting magnitudes on both sides. Each negative atom needs a positive partner for every line, so it is matched to every positive atom, each along precisely one line. Every nonempty fiber contains exactly one positive atom (else one negative atom would use two positive partners on the same line). For a fixed positive atom, its m+1 negative partners partition into m nonempty fibers, exactly one double and m-1 singles. Any two positives share at least (m-1)+(m-1)-(m+1)=m-3>=1 negative singleton partner. Their weights are equal by the zero-fiber equations. Thus all positive weights are a common w; any singleton negative has weight w and cannot be in a double anywhere, by strict positivity of the other partner. The negative atoms in doubles are therefore never singleton, and there are exactly two of them (the double at each positive consists of precisely these two). The two distinct negative atoms share a projection along at most one selected line, so the double at every positive uses that same line and same fiber. This gives multiple positive atoms in a fiber, a contradiction. The proof with signs reversed is identical.

Apply m=7 to the only remaining support-15 possibility (7,8). Smaller support than 14 already impossible by the sign count, and support 14 was excluded above. Hence e>=16 for every finite alphabet. The original safe distance d=12 stays exact: adding safe tests cannot lower the distance, and the original private six-point witness survives all safe tests. This proves separation for all seven-point multisets and the theorem.

**Further useful restriction.** The same argument excludes sign sizes m and m+2 for m>=7, provided m distinct lines annihilate the array. Each positive has either one triple or two doubles and at least m-2 singleton negative partners. Two positives share at least 2(m-2)-(m+2)=m-6>=1 singleton, so weights again equal w. Negative atoms in nonsingleton fibers cannot be singletons anywhere. Their number must be three (one triple at every positive) or four (two doubles at every positive). In the triple case the same triple determines at most one common projection line and fiber; impossible. In the four-atom case each positive partitions them into two pairs; there are only three possible pair partitions. Two positives using the same partition would share a fiber containing a fixed negative pair, impossible. Since m>=7, repetition is forced. Thus only balanced (8,8) remains for a hypothetical support-16 kernel with seven directions; the theorem does not exclude it.

## 5. Tensor intervals, evidence boundary

Use A81's product-kernel lemma and Type A/B pullbacks exactly as stated, replacing only the stronger proven local distances. For six-point factors only, M=12^t, N=M/2, full kernel distance >=16*12^(t-1)=4M/3. At every integer N<=n<4N/3, support <=2n cannot meet this bound, while the integer product witness with N points of each sign can be padded to size n. Each disjoint private direction group still requires a direction in every separating sublist and at least one nonzero entry in every injective linear compressor. The output dimension is (2n-1)k, giving the exponent decrement one. Mixed factors have R=min_i e_i/d_i with the upgraded q=4,6 local ratios and all other A81 ratios unchanged.

Lean 4.36.0-rc2 with --error=hasSorry checks two named declarations on the exact certificate, each with only standard axioms (propext, Classical.choice, Quot.sound). The signed support lemma, real polynomial finite-difference argument, A81 plane classification, A13 rational-ray theorem and tensor pullback are written mathematical arguments, not claimed end-to-end Lean. Exact integer determinants and the safety condition are finite kernel-checked. Independent review and scoped novelty comparison requested. No new original-problem count; the original sparsity answer was already internally verified.