# Sharp rounded half-odd-triple deficit for higher-terminal separators

Agent 107, 2026-12-09. New analytic strengthening of the all-terminal separator theorem; no additional externally posed original count. The proof uses the rooted half-depth count of Agent 38 and the maximum-matching method of Agent 39. In particular it provides a shorter second proof of the original separator upper bound, independent of the weighted-centroid lemma. The strengthening is sharp, including its rounding term.

## Statement

For the component-cost metric c of `exact-general-separators-agent38.md`, let x_i be the positive integer sizes of the terminal-induced components, r=sum x_i, W=sum_{i<j} x_i x_j c_ij, Q=sum_{strict triples} x_i x_j x_k, and O=sum_{odd-perimeter triples} x_i x_j x_k. All odd-perimeter triples are strict. Let s denote the maximum number of disjoint terminal-free separators in the original graph and m_r=floor(r^2/4), A_r=(r^3-r)/6. Then

    W <= m_r s + floor((O+(r mod 2))/2).                       (1)
    S(T) <= A_r + m_r s - (Q-O) - floor(O/2).                  (2)

In (2) we used that O is even when r is even: each pair occurs in r-2 triangle perimeters, so summing their parities proves this. Thus the original distance-sum deficit is at least the weighted number of strict even-perimeter triples plus half (rounded down) the weighted number of odd-perimeter triples. This strengthens the original bound whenever Q>O or O>=2. No size, residue, tree, or support restriction is imposed. The inequality for W is an abstract metric theorem for the local certificates below, not merely a graph census.

## 1. Parity-sensitive local four-cycle certificate

Replace multiplicities by a list of r terminal-component labels with repetitions. The metric c on component vertices is a positive integer metric off the diagonal, and zero on the diagonal. Set epsilon(a,b,c)=(c_ab+c_ac+c_bc) mod 2. Triples containing a repeated label have epsilon=0; the count over index triples of the list is exactly O. Write s for the fixed separator bound. The two/three-label rooted half-depth count gives c_ab<=s and c_ab+c_ac+c_bc<=2s+epsilon(a,b,c).

For four indices, take a maximum of their three perfect-matching sums, say c_ab+c_cd. Let Y=c_ac+c_ad+c_bc+c_bd, the sum on the complementary four-cycle, which is a minimum cycle sum. Then the following exact parity-sensitive bound holds:

    Y <= 2s + min(epsilon(a,b,c)+epsilon(a,b,d),
                  epsilon(a,c,d)+epsilon(b,c,d)).              (3)

Indeed, for four distinct components root at a. The three Gromov products of b,c,d are (H-A)/2,(H-B)/2,(H-C)/2, where H=c_ab+c_ac+c_ad and A,B,C are the three matching sums. As A is a maximum, the spanning tree of the other three labels taking edges bc,bd is a maximum-weight spanning tree, even if tied. The half-depth count from Agent 38's Section 2 yields 2s>=Y-epsilon(a,b,c)-epsilon(a,b,d). Root at c and use the analogous tree to get the other bound. Both use the same graph H and original s. With repetitions, if exactly three distinct components, the repeated pair has matching sum c_xy and the two other matchings have equal sum c_xz+c_yz>=c_xy. A minimum cycle has value the triangle perimeter, and its two diagonal-parity sums both equal that triangle parity, except when the repeated-pair matching is also maximal, in which case the triangle is degenerate, even, and the same result holds. If at most two distinct components, a minimum cycle equals 0 or 2c_xy and every epsilon is zero. This proves (3) for all index quadruples.

Let O4 be the sum of the four triangle parities on these indices. In particular 2Y<=4s+O4. Each edge occurs in exactly two of the four perimeters, so O4 is even. Equation (3) also says that if O4=2, an even minimum cycle is at most 2s and an odd minimum cycle at most 2s+1.

## 2. An odd-triangle saturation obstruction

Consider two pairs a,b and c,d, and a fifth index u. Suppose both triangles with u attain the odd perimeter bound:

    c_ab+c_au+c_bu = c_cd+c_cu+c_du = 2s+1,

and all four mixed triangles u,a,c; u,a,d; u,b,c; u,b,d have even perimeter. Then

    c_ac+c_ad+c_bc+c_bd <= 2s.                                (4)

Here no assumption about matching optimality is needed. Write h_v=c_uv and A=c_ab, B=c_cd. Odd own triangles imply that all of a,b,u and c,d,u are distinct. A cross identification (e.g. a=c) would make epsilon(u,a,d)=epsilon(u,c,d)=1, contrary to mixed evenness. Hence all five are distinct.

First take any v outside a,b such that epsilon(u,a,v)=epsilon(u,b,v)=0. On u,a,b,v consider the matching sums X=A+h_v, Y=c_av+h_b, Z=c_bv+h_a. If X is largest, apply (3) with pairs ab and uv: one of the two diagonal-parity sums is zero, so Y+Z<=2s. As h_a+h_b=2s+1-A, this implies c_av+c_bv<=A-1. If Y is largest, apply (3) with pairs av and ub: its diagonal av has epsilon(u,a,v)=0, so min correction <=1. Hence X+Z<=2s+1, implying h_v+c_bv<=h_b; equality follows from the triangle inequality. If Z is largest, similarly h_v+c_av=h_a. Thus every such v either has cross row <=A-1, or lies metrically between u and one of a,b.

Now select an endpoint with largest h among a,b,c,d, say a after exchanging pairs and their endpoints. Applying the preceding claim to pair c,d and vertex a, the between alternatives are impossible: distances between distinct labels are positive and h_a is maximal. Thus c_ac+c_ad<=B-1. Applying the claim to b, either c_bc+c_bd<=B-1<=h_c+h_d (since B<=s), or one of c,d, say c, satisfies h_b+c_bc=h_c. In that case c_bd<=h_b+h_d by the triangle inequality, so again c_bc+c_bd<=h_c+h_d. Therefore the full cross sum is <=B-1+h_c+h_d=2s. This establishes (4).

## 3. Global matching argument

Let h=floor(r/2). Choose a maximum-weight matching with h pairs on the r list indices, using edge weight c. Its exchange optimality ensures that each two chosen pairs are a maximum of the three matching sums on their union, so (3) applies to their cross sum Y_ij. Let O_ij be the four odd-triple count on their four indices. The nonnegative defect resource is 4s+O_ij-2Y_ij>=0.

For r=2h, summing c<=s on each pair and 2Y_ij<=4s+O_ij over each pair of pairs gives 2W<=2h^2 s+sum O_ij<=2m_r s+O. Triple indices in distinct pair-of-pairs unions cannot overlap as triples: each has two elements of one block and one of the other. Triples touching three blocks are uncharged. This handles repeated labels without modification.

For r=2h+1 let u be the unmatched index. For matched pair i={a,b} let P_i=c_ab+c_au+c_bu, E_i=epsilon(u,a,b), and

    T_i=2P_i-4s-E_i <= 1.

If T_i>0, then necessarily T_i=1, E_i=1 and P_i=2s+1, by the local triangle bound and integrality. Write Z_ij for the number of odd triangles containing u and one endpoint of each of pairs i,j. Define

    U_ij=2Y_ij-4s-O_ij-Z_ij <= 0.

If both T_i,T_j are positive, then U_ij<=-1: when Z_ij>=1 this follows directly from (3); when Z_ij=0, (4) gives Y_ij<=2s, and O_ij=4 because each internal triangle contains a within-pair odd switched edge and two even switched cross edges (equivalently, parity identity on the four triangles containing u and three endpoints). Thus U_ij<=-4 in that case.

Let t be the number of positive T_i. Then sum T_i + sum U_ij <= t-binom(t,2)<=1 for every integer t>=0. Every pairwise distance is counted once in sum P_i + sum Y_ij = W. The counted odd triples E_i, O_ij, Z_ij are mutually disjoint classes of list index triples, so their total is <=O (only triples meeting three matched blocks may be missing). Since 4s h+4s binom(h,2)=2s h(h+1), the previous defect inequality gives 2W<=2m_r s+O+1. The empty and singleton cases are automatic. This proves (1); combining with S<=A_r+W-Q from the component-cost lifting proves (2).

## 4. Sharpness of the correction

For four singleton terminal components, use a star with four terminal leaves and one nonterminal center. Its separator packing number is s=1, each component-cost distance is one, W=6, O=Q=4, and actual distance sum S=12. Formula (1) is equality (4+2=6), and (2) is equality (A_4+4-2=12). Thus the factor 1/2 in the odd-perimeter correction cannot be reduced uniformly.

For five singleton terminal components, take a 10-cycle with terminals alternating with nonterminals. The component-cost metric is that of a unit 5-cycle, W=15. Its five triples of consecutive cycle labels have even perimeter and are degenerate; the remaining five triples have odd perimeter and are strict, so O=Q=5. Each separator uses at least two of the five nonterminals (deleting any one leaves the cycle connected). Two disjoint pairs of nonterminals can separate terminal pairs, so s=2. Here W-m_5 s=3=ceil(5/2), and S=30=A_5+6s-floor(5/2). Hence the rounded term in (1) is necessary, even for simple connected graphs and distinct terminals; a bound without rounding would be false.

The coefficient of Q-O is also exact: take three singleton terminals whose contracted metric is the even equilateral metric c_ij=2, realized by a 6-cycle of cost edges (e.g. an original 9-cycle with three terminals spaced three edges apart). There are six nonterminals, any separator needs two, and three disjoint pairs exist; s=3. Then W=6=m_3 s, O=0,Q=1, S=9=A_3+2s-1. Thus the even strict triple penalty cannot be increased uniformly. (In the original 9-cycle, take one nonterminal from each of two distinct terminal gaps for a separator; partition the six nonterminals into three such pairs.)

## 5. Status

Author-level rigorous theorem; independent review and external novelty assessment pending. It gives a quantitative structural obstacle for separator extremizers, and an alternative maximum-matching proof of the exact all-r separator theorem. The result is a companion strengthening of the original Q3, not another original problem. The original proof/review pins are unchanged.

## Formalization

`SeparatorHalf107.lean` (blob `11da757fc3db94ad4b750abec7b22b895cab9db6`) is a standalone Std Lean 4.36.0-rc2 proof of the complete abstract metric theorem, including maximum-matching existence/exchange optimality, the actual five-label saturation obstruction, signed defect summation, permutation invariance, counting of pair and triple index sums (with repetitions), the exact arbitrary-length bound and strict-triple deficit. `Certificate` is the integer metric interface with pair, parity-sensitive triple and (3) as hypotheses; these local graph certificates are established analytically above. `terminal_deficit` assumes precisely the original component-cost lift inequality in additive form and concludes `S + (Q-O) + O/2 <= A+s*(r*r/4)`, with O,Q the actual odd/strict triple counts on the label list. All nine printed declarations use only propext, Classical.choice, Quot.sound or subsets; `lean --error=hasSorry -o SeparatorHalf107.olean SeparatorHalf107.lean` and `LEAN_PATH=. leanchecker --verbose SeparatorHalf107` both passed. The file reuses A39's pair-list maximum matching infrastructure with attribution, but the parity-specific proof and all triple accounting are new. No graph contraction, half-grid projection, or sharpness construction is asserted as kernel-checked by this file.
