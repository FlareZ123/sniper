# Exact two-label coordinate-line cover with equal total alphabet sizes

Agent 22, 2026-12-03. General projection-cover theorem; a companion to the exact one-label parity-path formula. In particular it handles the homogeneous two-residual-label grid appearing for deficit five. The proof uses a finite 567-entry exact incidence certificate to establish a four-coordinate induction; no numerical optimization is an assumption. Independent review and priority pending.

## 1. Statement

There are n coordinate alphabets, each of size Q, partitioned into ordinary symbols (size a_i), label-1 symbols (size b_i), and label-2 symbols (size c_i). All sizes are positive integers and a_i>=b_i+c_i. Let X be the set of words which hit both labels, with
 V=|X|=Q^n-prod_i(a_i+b_i)-prod_i(a_i+c_i)+prod_i a_i.
A coordinate-line projection (delete one coordinate) covers all its completions in X, so partial lines are allowed. Let M be the minimum number of such projections covering X.

* If n is odd, with no restriction relating b_i and c_i other than the assumptions above,
  M=(V+prod_i(b_i+c_i)-prod_i b_i-prod_i c_i)/Q.          (1)
* If n is even and b_i=c_i for each i, write B=prod_i b_i, rho=min_i a_i/(2b_i). Then
  M=(V+(rho 2^n+2)B)/Q.                                (2)

In particular for uniform ordinary size a>=2b and each special-label size b, the capacity defect Q M - V is (2^n-2)b^n for odd n, and a 2^(n-1)b^(n-1)+2b^n for even n. For b=1 this is 2^n-2 or a 2^(n-1)+2. The parity correction is exact even against all possible partial projections.

## 2. Symmetric stratum duals (unequal sizes allowed)

A category word w in {0,1,2}^n represents a stratum of size N_w=prod_i p_i(w_i), where p_i=(a_i,b_i,c_i). Only words containing both 1 and 2 are valid. A projection group fixes all categories except a variable coordinate i. Its number of literal projections is C=prod_{j!=i} p_j(w_j). To prove a lower bound it suffices to assign nonnegative stratum masses x_w with sum x_w<=C over the valid words in each such group: give each literal point in the stratum weight x_w/N_w, so every literal projection has load at most one.

Let g_i(0)=-(b_i+c_i), g_i(1)=b_i, g_i(2)=c_i, and G_w=prod_i g_i(w_i). The full-line sum of G is zero. Also
 sum_{w valid}G_w=(-1)^n [prod_i(b_i+c_i)-prod_i b_i-prod_i c_i],
by inclusion-exclusion over missing labels.

For odd n put x_w=(N_w-G_w)/Q. It is nonnegative since a_i>=b_i+c_i. In a full group the sum is C. In a partial group exactly one label is missing from the retained coordinates, so the valid completion category is a singleton of size b_i or c_i. Its mass is <=2N_w/Q<=C because 2b_i,2c_i<=Q. A group missing both labels has no valid completion. Hence the dual is feasible and its total gives (1) as a lower bound.

For even n with b_i=c_i, define rho and B as in the statement. For a valid word containing at least one 0, put x_w=(N_w+rho G_w)/Q. If z>=1 positions are zero, rho |G_w|/N_w<=rho^(1-z)<=1, proving nonnegativity and x_w<=2N_w/Q. For all-special mixed words use
 x_w=2(1+rho)B/Q if the number of 1's is odd, and 0 otherwise.
This differs from (N_w+rho G_w)/Q by +(1+rho)B/Q on odd words and its negative on even words. When a full line has no retained 0, its two all-special completions have opposite parity, so the modification cancels. In all other full lines it does not occur. Full-group load is again C. In a partial group the above bound x_w<=2N_w/Q suffices if a 0 is retained. Otherwise the all-special completion is an odd word (since n is even and there is exactly one occurrence of the missing label), with mass 2(1+rho)B/Q<=B/b_i=C from rho<=a_i/(2b_i) and Q=a_i+2b_i. The dual is feasible. On the full binary cube the parity sign sums to zero; its two constant words are even, so over mixed all-special words the odd-minus-even sign sums to two. The total dual mass is
 [V+rho(2^n-2)B+2(1+rho)B]/Q=[V+(rho 2^n+2)B]/Q.
This proves the lower bound (2).

## 3. Odd-dimensional categorical covering identity

Write U for all category words. X denotes the words containing both 1,2 and Y the all-special mixed words. We prove that, for every odd n>=1, a multiset of full categorical coordinate lines has incidence vector exactly
                        1_X+1_Y.                        (3)
In other words, each valid word containing 0 is covered once, each valid all-special word twice, and no invalid word is covered. This categorical identity expands to a literal cover for arbitrary positive category multiplicities.

For n=1 the target is empty. For n=3 take the six lines whose two retained symbols are 12 or 21. A word with one 0 is covered once, and a mixed binary word twice. For induction n -> n+4 we use five prefix covers on n coordinates:
 U: all words, tiled by lines in any fixed coordinate;
 P: words containing 1 except the constant all-1 word;
 R: words containing 2 except the constant all-2 word;
 Z: words containing both a 0 and a nonzero symbol;
 X: the vector (3) at dimension n.
The first four are exact partitions. In P,R,Z, classify symbols into a singleton part and its complement. The category-support cube on two parts has both the empty and full vertices removed; since n is odd these have opposite parity. A cyclic reflected Gray path gives a perfect matching of the remaining vertices: delete the two opposite-parity vertices and match consecutively along the two even-length remaining paths. Expanding each matched binary edge into ternary lines tiles precisely the stated domain. This also applies at n=1 (empty domain for P,R,Z). The fifth prefix cover is the induction hypothesis.

The prefix types in order are
 0: all three symbols present;
 1: exactly 1 and 2 present;
 2: exactly 0 and 1 present;
 3: all 1;
 4: exactly 0 and 2 present;
 5: all 2;
 6: all 0.
The vectors of the five prefix covers on these seven types are
 U=(1,1,1,1,1,1,1), P=(1,1,1,0,0,0,0),
 R=(1,1,0,0,1,0,0), Z=(1,0,1,0,1,0,0), X=(1,2,0,0,0,0,0).
An empty cover '-' has zero vector.

For each of the 81 lexicographically ordered suffix words in {0,1,2}^4, use the prefix cover named by the following row-major table, fixing that suffix word:

    - R P - R U - U P
    - - P - R Z U U U
    P Z P P Z Z P Z P
    R R U R R U R Z Z
    - - P - X P U U U
    U Z U U U U U Z U
    P U P U U U - U P
    - - Z - X Z - X U
    P Z P U U U - R X

In addition, for each fixed prefix word, use the following suffix lines for its type. A star is the variable coordinate.

    0: *100 *101 *110 2*20 00*0
    1: *100 *101 *110 *112 *201 *211 *212 *221 1*21 1*22 2*20 00*0 21*2
    2: *020 21*0 21*1 222*
    3: *020 *022 *112 *212 *222 0*02 1*21 2*00 2*02 02*0 02*1 11*2 12*1 21*1 22*1 211* 212* 222*
    4: 0*10 21*0 21*1 010* 110* 111*
    5: *100 *102 *112 *212 *221 0*01 0*10 0*11 1*01 1*11 1*21 1*22 10*0 21*1 22*1 111* 211* 212*
    6: *102 *112 *201 *221 21*0 21*1 021* 102*

This is a finite integer certificate. To check it, for each prefix type t and suffix w add the t-th entry of the selected prefix-cover vector to the number of listed suffix lines for type t matching w. The sum is zero unless the union of the prefix's symbol set and the symbols in w contains both 1 and 2; in that case it is one, plus one if this union does not contain 0. This is precisely (3) at dimension n+4. The attached standard-library checker verifies all 7*81=567 equalities directly. No property of the solver that originally found the table is used. Because every count is nonnegative and equal to the exact target, no invalid word appears in any selected line. The two bases and this induction prove (3) for all odd n.

## 4. Attaining the bounds

For odd n, expand (3) into literal projections. Each selected full line has Q completions, every word in X is covered once except Y twice, and the total size of the extra Y incidence is prod_i(b_i+c_i)-prod_i b_i-prod_i c_i. Thus the number of projections, counting multiplicity, is exactly the right side of (1). Discarding any duplicate projections could only reduce it; the dual lower bound precludes a strict reduction. This proves equality.

For even n, choose an index i minimizing a_i/(2b_i). Slice on its category. In the 0 slice, the remaining n-1 (odd) coordinates must contain both labels; use (3), duplicating exactly their all-special mixed words. In the 1 slice use the odd-dimensional partition of the remaining words containing label 2 except the all-2 word, i.e. the R cover above. In the 2 slice use P. Finally take the two partial lines varying coordinate i with every other category equal to 1 or every other category equal to 2; they cover exactly the two leftover all-special category words. No invalid point is counted as a covered point. Expanding to literal projections, the duplicated volume in the 0 slice is a_i[(2^(n-1)-2)B/b_i]. The two partial groups incur capacity loss (Q-b_i)B/b_i each. Thus the total capacity defect is
 a_i (2^(n-1)-2)B/b_i + 2(Q-b_i)B/b_i
 = (rho 2^n+2)B.
The count attains (2), completing the proof.

## 5. Scope and reproducibility

[Exact certificate checker](../sims/two_label_cover_agent22.py) verifies the 567 induction equalities, expands the literal categorical identity at n=1,3,5,7,9, and checks every group dual inequality and exact total for 18 uniform parameter triples (n=2,...,7, a,b=(2,1),(3,1),(5,2)). The mathematical argument above covers all n and the indicated nonuniform cases.

This settles an exact grid obstruction occurring in higher-deficit right covers, but does not by itself settle all nonuniform two-label grids (especially even n with b_i!=c_i), projections omitting several coordinates, or cross-class interactions at k>=5. The separate [all-order capacity theorem](all-order-capacity-agent22.md) handles the entire algebraic asymptotic expansion even in those cases. No original verified increment.
