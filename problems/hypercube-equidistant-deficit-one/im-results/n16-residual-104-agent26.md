# The dimension-16 residual is at least 104: quadratic fibers and a finite root-rank reduction

Agent 26, 2026-12-01, Director Issue #1165. **Historical companion lower bound, mathematically proved with a finite exact C++ certificate; independent review and external priority pending. The numerical interval is superseded by [the exact R(16)=258 theorem](n16-residual-exact-agent26.md); the structural lemmas remain relevant.** It does not change the already verified original domination count.

**Theorem.** Every family of at most seven even antipodal classes in the 16-cube has at least 104 outside classes with no neighbor in the family. In the notation of [Agent 30's upper-bound note](explicit-residual-upper-agent30.md),

    104 <= R(16) <= 258.

This strengthens the preceding lower bound 2 by a factor 52. At the time of this argument the upper endpoint was the explicit witness; the later exact theorem proves it optimal. The proof uses no enumeration of all seven-center subsets. The only large finite stage is an exhaustive reduction to subspaces with sufficiently many weight-two vectors and a low weight-four syndrome count.

## 1. Parity patterns and weight-four syndromes

Enlarge the family to seven distinct classes (the outside undominated count is nonincreasing under enlargement). Put V=E_16/<1> where E_16 is the even binary subspace, and let Q(x)=wt(x)/2 mod 2. Q is well-defined on V and has nondegenerate alternating polar form x·y. Translate a center to zero; write W=span(B), r=dim W, so 3<=r<=6.

For an even class x the parity of the normalized dot product against b is

    h_b(x)=(16-2 wt(x+b))/4 mod 2 = Q(x+b).

An all-good parity pattern has every h_b=1; a single-bad pattern has h_j=0 at one center j and 1 at all others. Every all-good class is outside and unbalanced. For a single-bad pattern translate b_j to zero, write z=x+b_j, and impose the linear equations

    z·(b_i+b_j)=1+Q(b_i+b_j)    (i != j).

If consistent, these specify a unique linear functional lambda_j on W, since the differences span W. The affine fiber A_lambda={z in V: z·w=lambda(w) for all w in W} has dimension 14-r. The subset of A_lambda of weight 4 or 12 consists of precisely N_4(lambda) classes, where N_4 counts *binary weight-four representatives* in the corresponding coset. Each such class has h_j=0 but dot ±8 against b_j, and all other h_i=1, so it is unbalanced. None is a selected class: the self dot has normalized parity zero, and b_j itself has weight zero after translation. Different single-bad patterns are disjoint.

The exact MacWilliams character sum is

    2^r N_4(lambda) = sum_(w in W) (-1)^lambda(w) K_4(wt(w)),
    K_4(t) = sum_i (-1)^i binom(t,i) binom(16-t,4-i).

The K_4 values at t=0,2,...,16 are 1820,364,-36,-20,28,-20,-36,364,1820. They are complement-invariant. The formula follows by summing the character indicator of the r linear constraints over weight-four binary words.

**Consistency criterion.** The binary affine relation code C consists of vectors e in F_2^7 with sum e_i=0 and sum e_i b_i=0. Its dimension is d=6-r, its nonzero words have even weight >=4, and its syndrome s is the linear functional e -> sum e_i Q(b_i). The allowed bad-position vectors have this syndrome. Indeed the parity pattern Q(x+b_i) is Q(b_i)+Q(x)+x·b_i, and the image of the affine linear evaluation map is exactly C^perp. Each allowed pattern determines the linear fiber just described; the remaining quadratic condition is explicitly enforced in all counts below. The syndrome is translation-invariant.

If s=0 there is an all-good fiber A_lambda, with lambda agreeing with Q on B. Let 2a be the rank of the polar form on W. The full Gauss sum on V equals 128, since Re(1+i)^16=256 and antipodal quotient divides by two. Completing the square gives

    # all-good classes = (2^(14-r) - 2^(7-r) sum_(w in W)(-1)^(Q(w)+lambda(w)))/2
                        >= 2^(13-r)-2^(6-a).

Here the usual quadratic Gauss sum is zero or has absolute value 2^(r-a); this follows by squaring and summing the polar character. In particular every consistent case r<=5 already has >=192 outside classes.

If r=5 and s!=0, C has one nonzero relation of length four or six, so there are exactly four or six allowed single-bad patterns. If r=4 and s!=0, write the columns of a two-row relation matrix as vectors in F_2^2. At least one column equals s: otherwise the remaining two nonzero types must both occur, and their disjoint supports would each have size >=4, impossible with seven columns. If exactly one column equals s, the other two nonzero types must each occur three times (their counts plus one must be even and >=4). After translating the rare center to zero, B is the union of two independent two-dimensional planes P_1,P_2 meeting in zero. Each has a nondegenerate polar form, since its four-center relation has Q-sum one. There are also nine allowed two-bad patterns, one bad from each plane's nonzero triple. If r=3, B is seven of the eight points of W; inconsistency forces polar rank two. A quadratic function of rank two can be modified by an affine function to be one exactly on the coset of its one-dimensional radical containing the omitted point (choose the exceptional point on the symplectic quotient). Hence an allowed single-bad pattern exists.

## 2. Root graph and elementary bounds

Let W_full be the lift of W to E_16; it has dimension r+1 and contains 1. Put an edge ij on the sixteen coordinates if e_i+e_j belongs to W_full. Connected components with edges are cliques, since along a path the endpoint pair is the sum of its edges. A component of size A contributes its entire even subspace, dimension A-1. Let T be their direct sum and l=sum(A-1). The all-ones vector cannot be in T: this would require all components to have even size at least two, hence l>=8>r+1. Therefore l is the root rank in W and l<=r. The weight-two classes are exactly the edges, including those with weight-14 folded representative.

For lambda!=0, let A_+,A_- be the root counts with lambda values 0,1. Every other nonzero word contributes at least -36 if lambda=0, at least -28 if lambda=1. Thus

    2^r N_4(lambda) >= 1820 - 32*2^r + 36 + 400 A_+ - 336 A_-.

On a clique with A vertices the functional on edges is the sum of two vertex bits, so with u bits one and A-u zero its contribution adjustment is 400[binom(u,2)+binom(A-u,2)]-336 u(A-u). For the r=3 inconsistent case l<=2 gives adjustment >=-672; if l=3 the triple plus pair and quadruple possibilities give >=-608 and >=-544 respectively. Three disjoint pairs would span W isotropically and make Q linear, contradicting inconsistency. Therefore N_4>=116. For lambda=0 the elementary bound (1820-36*7)/8=196 suffices.

For r=4,l=0, lambda!=0 gives N_4>=84. If lambda=0 and a single-bad pattern is allowed, its six nonzero differences have Q=1; their K_4 values are -20 rather than -36, since there are no roots. Thus N_4>=86. Two or more allowed single-bad patterns suffice for the target 104. The rare-syndrome case is handled in Section 3.

For r=5,l=0, lambda!=0 gives N_4>=26. For lambda=0 the six specified differences improve the basic bound to (1820-36*31+16*6)/32=25. In fact N_4 is even: on the dimension-nine affine fiber in V the indicator of weight 4 or 12 is a Boolean polynomial of degree at most six, by the bit calculation in Section 3. Its sum is even. Therefore every single-bad fiber has N_4>=26.

For r=5,l=1, let v be the unique root, represented by a weight-two word. Group the signed Krawtchouk sum into 16 pairs {w,w+v}. If lambda(v)=0, the root pair contributes 2184 and each other pair at least -72, giving N_4>=35. If lambda(v)=1, the root pair gives 1456, and the other pairs contribute signed differences of K_4 values. With no other roots, their absolute values are at most 48. If v is not in the radical of W, eight pairs have w·v=1, equal weights and zero contribution, leaving at most seven terms of -48: again N_4>=35. If v is radical, q'=Q+lambda descends to a quadratic function on W/<v> of dimension four, with q'(0)=0. Its number of ones is at most 12 (the nonzero degree-two polynomial 1+q' has support >=4). For every nonzero coset choose a lift with both root coordinates zero, of weight 4,6,8,10 (other possibilities give the zero coset or additional roots). A direct comparison of K_4(t) and K_4(t+2) shows the pair contribution is >=-48 when q'=1, >=-16 when q'=0. Hence N_4>=(1456-12*48-3*16)/32=26. Four single-bad fibers give >=104.

## 3. Two-bad Boolean fibers, and the root-free rank-four exception

The following bit calculation is useful more generally. On any affine subspace A of V, choose a binary affine lift z=z_0+sum x_i v_i into E_16 with even directions. Let omega be the alternating polar form on its direction space. The Boolean polynomial Q(z) has degree <=2 with top exterior component omega. The second binary bit beta of the integer wt(z)/2 has degree <=4 and top exterior component omega^[2], the divided square of the alternating form. To see this, expand XOR of bits as an integer polynomial: for a nonempty index set S its coefficient in wt(z) is (-2)^(|S|-1) times sum_j (1-2 z_0j) prod_(i in S) v_ij. Divide by two; the linear coefficients are integral by even directions, quadratic coefficients have parity omega_ij, cubic coefficients are even, and higher coefficients vanish modulo four. The second bit of a sum of integers is the sum of their second bits plus the pairwise products of their first bits, modulo two. The degree-four terms therefore have coefficients omega_ij omega_kl + omega_ik omega_jl + omega_il omega_jk. This also proves the preceding parity assertion for N_4, since (1+Q) beta is exactly the weight-4-or-12 indicator on V and degree <=6. The choice of antipodal lift does not affect that indicator.

Now take an allowed two-bad pattern j,k, translate j to zero, and let w=b_j+b_k. Its linear fiber A has direction U=W^perp and dimension 14-r. On A the normalized dots f_j=4-wt(z)/2 and f_k=4-wt(z+w)/2 have the same parity Q(z). The integer (f_k-f_j)/2 has parity g which is a Boolean polynomial of degree <=2 on A. Indeed f_k-f_j=sum_(i in supp w) z_i-wt(w)/2 is even on A; the XOR expansion divided by two gives quadratic polar part

    eta_w(u,v)=sum_i w_i u_i v_i.

It is alternating on U because w·u=0, and changing any representative by 1 leaves the form unchanged (changing w by 1 adds omega). The second bit of f_j has the same degree-four top component as beta. Consequently

    F=(1+Q(z)) bit_1(f_j) (1+g)

has Boolean degree <=8 with degree-eight exterior component omega^[3] wedge eta_w. In fact omega wedge omega^[2]=omega^[3] in characteristic two. Where F=1, both bad dots are ±8 and all others are odd multiples of four; these classes are outside and unbalanced. In rank four, nonzero degree-eight component gives >=2^(10-8)=4 classes by the elementary Boolean minimum-support bound (induct on variables using a nonzero derivative).

For polar rank R=10 on U, in a symplectic basis with five pairs the kernel of eta -> omega^[3] wedge eta on alternating forms is exactly the span of omega. A cross-pair coefficient can be isolated by wedging with the three full pairs disjoint from its two indices, so all cross-pair coefficients in the kernel vanish. The diagonal pair coefficients must sum to zero on every four-subset of the five pairs; hence they are all equal. For rank R=8 with radical, any nonzero pairing of eta with a radical vector makes the wedge nonzero: a radical/symplectic term can be isolated with the other three full pairs, and a radical/radical term with any three pairs.

In the rare-syndrome rank-four case, W=P_1+P_2 with each plane nondegenerate. For its unique single-bad fiber, q'=Q+lambda is one on each plane's three nonzero points. In a basis of the planes it has formula

    q'(x)=x1+x2+x1*x2+x3+x4+x3*x4+sum_(i=1,2;j=3,4) M_ij x_i x_j.

The four cross bits and four lambda bits determine the entire quadratic and linear data. Since there are no roots, for a nonzero w the signed K_4 contribution is >=-20 or +20 when Q(w)=1 and lambda=0 or1, and >=-36 or -28 when Q(w)=0 and lambda=0 or1. The minimum over the 16 cross matrices and 16 functionals (checked by the short arithmetic part of the certificate) yields N_4>=88 if the polar rank on W is two, N_4>=86 if it is four.

If the polar rank on W is four, U has rank ten. Neither eta_w=0 nor eta_w=omega is possible for any nonzero w in W. Here is an elementary reason. If eta_w=0, the projection of U_full=W_full^perp to the support S of w is self-orthogonal, so the shortened subspace of W_full supported in S has dimension >=|S|/2 (orthogonality of projection and shortening). The complement indicator 1+w belongs to W_full and is independent of that shortened space. As dim W_full=5, |S|<=8. Its even size is 4,6 or8, because W_full has no weight-two words. A length-four code of dimension >=2 or length-six code of dimension >=3 with minimum nonzero weight four is impossible by summing weights of all nonzero words (at most length times 2^(dimension-1)). For |S|=8 the shortened space has dimension four and is self-dual: its orthogonal complement is the self-orthogonal projected space of dimension four. Together with the disjoint complement indicator this makes W_full isotropic, contrary to its nonzero polar rank. Applying the same argument to the complementary support excludes eta_w=omega. Thus all nine two-bad patterns give >=4 extra outside classes, total >=86+36.

If the polar rank on W is two, U has rank eight and two-dimensional radical in V. Let R_full be the three-dimensional radical of W_full containing 1. The vectors w whose eta_w vanishes on radical x U form a linear subspace M of W; in lifts this condition is exactly w*z in W_full for every z in R_full, where * is coordinatewise multiplication. M is proper. Otherwise W_full would be stable under multiplication by every radical vector. Partition coordinates by the bits of two radical basis vectors besides 1. The projections onto the nonempty blocks preserve W_full, as their indicator masks are products of those two vectors or their complements. Each block indicator belongs to W_full (apply the projection to 1) and to its radical (every projected word is even). There are exactly three nonempty blocks: at least three since the radical has dimension three, at most three because the indicators are independent radical vectors. Their even sizes >=4 sum to sixteen, hence are 4,4,8 or 4,6,6. The code decomposes as the direct sum of its shortened block codes. On length four or six a code containing the all-ones word and with no weight two has dimension one (any other nonzero even word or its complement has weight two). The 4,6,6 decomposition cannot have dimension five. In 4,4,8, the length-eight code has dimension three, contains its ones word, and every other nonzero word has weight four. Any two such words have even intersection, since their sum is zero, four, or eight in weight. Thus the whole code is isotropic, a contradiction. This proves M proper.

Choose a nonzero linear functional vanishing on M. Among the nine vectors w that are sums of a nonzero point in P_1 and a nonzero point in P_2, at least four have functional value one: a nonzero restriction to a two-dimensional plane takes value one on two of its three nonzero points; if both restrictions are nonzero the count is four, otherwise six. Each of these four eta_w has a nonzero radical pairing, and hence contributes >=4 classes in its disjoint two-bad pattern. The total is >=88+16=104. This settles the root-free rank-four case.

## 4. Affine rank six

Here there are no relations, so the all-good pattern and all seven single-bad patterns are allowed. The all-good count is 128-G, where G=sum_(w in W)(-1)^(Q(w)+lambda_good(w)). If polar rank is at least four then this is already >=112. We handle the remaining ranks as follows.

If W is isotropic, lambda_good=Q and the all-good count is 64. Every w in W has a unique representation by an even subset c of the seven affinely independent centers. For each single-bad pattern,

    lambda_j(w)=lambda_good(w)+c_j(w)+b_j·w.

This follows on the spanning differences b_i+b_j and extends linearly. With W isotropic, sum_j (-1)^lambda_j(w)=(-1)^Q(w)(7-2|c|). For nonzero nonroot words, the total signed K_4 contribution is >=-108,-28,-140 for |c|=2,4,6 respectively (use the four nonroot weight classes and Q). There are 21,35,7 such even subsets. The roots are disjoint coordinate pairs, since overlapping roots have nonzero polar pairing; there are at most six. For each root the only possible worsening of these bounds is by 984, when |c|=2 (contribution -1092). Hence the sum of the seven weight-four counts is at least

    ceil((7*1820-21*108-35*28-7*140-6*984)/64)=41.

Thus the total is >=105.

If W has polar rank two, G<=0 already gives >=128. Otherwise G=32 and q'=Q+lambda_good descends to the rank-two quotient of W by its radical as a quadratic with three zeros, 0,p,q, where p·q=1, and q'(p+q)=1. Every center projects to a zero, since lambda_good agrees with Q on B. All three groups occur, as zero is a center and the others must span the symplectic quotient. Let group sizes g0,gp,gq be positive and sum seven. For each even subset c, let v be its sum of projected center types v_j in {0,p,q}. Put

    A(c)=(-1)^[v=p+q] sum_(j=1..7) (-1)^(c_j+v_j·v).

Then the sum of seven signed K_4 contributions for this word is (-1)^Q(w) K_4(wt(w)) A(c). For a nonroot word it is at least -36 A if A>=0, 28 A if A<0. At a root it can be worse by at most 328 max(0,A). The root clique decomposition has at most one clique of size three or four, all others pairs: the even subspace of a clique of size A has polar rank A-1 for A odd, A-2 for A even. If all cliques are pairs there are <=6 roots. A triple has three roots projecting to the three different nonzero types, plus <=4 other (radical) roots. A quadruple has each nonzero projection twice, plus <=3 other radical roots. These facts follow from overlapping edges having polar pairing one and opposite edges in a quadruple having the same projection.

The following table gives the nonroot baseline (including 7*1820 at zero), maxima of A on radical and nonzero projection types, and maximum sum of positive A over roots. It is obtained just by the formula for A over the 63 nonzero even subsets for each of the 15 ordered positive group sizes. The code checks every case, not a sample.

    group sizes (unordered)  baseline  radical max  nonzero maxima  root penalty
    5,1,1                    7872      3            1,1,1           18
    4,2,1                    8640      3            3,3,1           23
    3,3,1                    8768      3            1,1,1           18
    3,2,2                    8512      3            3,3,1           23

In each case (baseline-328*root penalty)/64, rounded up, is >=16. Thus the seven disjoint single-bad fibers supply >=16 in addition to the 96 all-good classes.

## 5. Exhaustive certificate for remaining subspaces

Only r=4 with l>=1, and r=5 with l>=2, remain. The root-rank reduction makes a complete finite enumeration small. For each integer partition of l into positive parts p_i, create disjoint coordinate blocks of sizes p_i+1 for the root cliques. Use the star edges within each as a basis of T. Choose k=r-l additional vectors forming a quotient basis of W/T. By adding T to each representative, its restriction to a clique can be made zero or a single designated coordinate, according to its parity. Thus the k extra rows are encoded on each clique by one k-bit parity mask, and on the remaining coordinates by a multiset of k-bit column patterns. Permuting these remaining coordinates allows sorting the patterns. Enumerate *all* multiplicity compositions of the remaining length into 2^k types and all clique parity masks except the last, whose value is forced by the condition that each row is even. This includes a coordinate-permuted representative of every W in the specified regime; it imposes no assumption on a quotient-basis choice. Fold each row to high bit zero, reject rank below r, and reject additional roots by counting weight-two-or-fourteen words (the specified clique edges are already all present). Redundancies are harmless.

For each remaining subspace calculate N_4(lambda) for all lambda by an exact Walsh transform of the nine K_4 constants. A hypothetical family of residual <104 must have a single-bad fiber with N_4<104 if r=4, or <26 if r=5 (at least four such fibers). Translate that center to zero. The other six centers are distinct nonzero members of S={w:Q(w)+lambda(w)=1}. They span W; moreover an affine relation containing the translated center exists because its syndrome column is nonzero. Its other entries form an odd zero-sum subset of S, so S cannot lie in an affine hyperplane not containing zero. Thus both its linear and affine spans have full rank. The code filters only by these necessary conditions and then enumerates every six-subset of S, rejecting rank deficiency and cases already settled by a consistent all-good pattern. It computes the sum of the disjoint single-bad counts from the exact linear equations above. When that sum is <104 it directly counts the residual outside classes by bitset union of seven closed neighborhoods. All 16384 folded even classes are used. The base closed neighborhood has 6436 elements (6435 weight-eight folded classes plus the center); all other closed neighborhoods are its XOR translates.

[Exact C++ certificate](../sims/check-n16-residual-104.cpp), run with g++ -O3 -march=native -std=c++17 and no arguments. It checks the two tiny arithmetic tables as well. Assertions must remain enabled. Local output:

    r l generated spaces    feasible-low  rank-full-subsets  exact-fallback
    4 1 116280    48736     329280        16452800          962304
    4 2 2380      1080      4843          157170            9648
    4 3 81        49        246           12735             504
    4 4 5         5         32            370               19
    5 2 480624    188680    5334          215860736         68096
    5 3 6487      2935      7675          12377976          22464
    5 4 168       102       206           1119168           0
    5 5 7         7         38            28272             0

The smallest exact-fallback residual was 321 (338 in rank four), greater than 104. All assertions passed. The counts include redundant coordinate-permuted representations; they are not counts of isomorphism classes. This certifies the remaining cases, proving the theorem. No floating-point arithmetic, probabilistic search, heuristic cutoff, or external solver is used. The later exact subspace-orbit theorem resolves the former root-free and low-root-rank obstacles.

## 6. Reusable implications

The mod-16 bit calculation gives an unconditional new lower bound on every allowed single-bad fiber of polar rank >=6 in arbitrary dimension n=4q with q even: the degree-six top component of the weight-half second-bit indicator times the first-bit condition is omega^[3], nonzero at rank >=6. For a rank-r family on the even antipodal quotient this yields at least 2^(n-2-r-6) classes before subtracting selected centers (when n divisible by sixteen, no subtraction in a single-bad pattern). The two-bad criterion omega^[3] wedge eta_w!=0 similarly yields 2^(n-2-r-8). For the theorem above n=16, all these counts are already outside. These are structural, not claimed to solve the all-rank asymptotic residual exponent. Independent review of the finite certificate and the two-bad bit lemma is requested.
