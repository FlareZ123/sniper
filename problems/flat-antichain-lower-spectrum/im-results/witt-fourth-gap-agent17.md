# Witt-design fourth gap: 136 is impossible (Agent 17)

Candidate exact computational theorem, independently checkable. In the 11-point middle levels the minimum is 132, the next attainable cardinality is 137, and 133–136 are absent. The first three gaps use the established first/second/third-gap arguments; this certificate handles 136. It does not settle the general unbalanced lower-spectrum question.

## Reduction

Let X be the 462 five-subsets of an 11-set V, D the adjacency matrix for disjointness (degree 6). Complement the upper-level family. A maximal flat antichain is a pair of subsets A,B of X with no cross disjointness and with each side equal to the complement of the disjoint neighborhood of the other. Write a,b for their indicators. The Witt S(4,5,11) design h has 66 blocks and (D+I)h=1. Put alpha=a-h, beta=b-h, x=|A|-66, y=|B|-66. The nonnegative excess vectors E=Da+b-1 and F=Db+a-1 vanish on B and A respectively. Their masses are U=6x+y and W=x+6y. At total 136, x+y=4 and nonnegativity forces x,y>=0. Interchanging sides leaves x=0,1,2.

For a signed vector g define g_R=sum_{S contains R}g(S). For |R|=j<=5,
(Dg)_R=(6-j) sum_{J subset R} (-1)^|J| g_J.
This follows by counting the five-sets containing R and disjoint from S. Consequently E_i=5(x-alpha_i)+beta_i and F_i=5(y-beta_i)+alpha_i. The inverse formula alpha_i=(25x+5y-5E_i-F_i)/24 and its counterpart imply -1<=alpha_i<=x, -1<=beta_i<=y, since 0<=E_i<=U, 0<=F_i<=W. If alpha_i=-1 both E_i=U and F_i=W, and beta_i=-1. Then for j!=i, E_ij=E_j,F_ij=F_j, since every excess unit contains i. The pair equations imply 4alpha_ij+beta_ij=x-alpha_j+beta_j-4 and alpha_ij+4beta_ij=y-beta_j+alpha_j-4. Adding yields 5(alpha_ij+beta_ij)=-4, impossible. Thus all first marginals lie in [0,x] and [0,y].

The pair equations are E_ij=4(x-alpha_i-alpha_j+alpha_ij)+beta_ij and the swapped equation for F. The local_checks function exhaustively loops over x=0,1,2, all first marginals and both actual excess pair marginals within their Frechet bounds, then inverts the 2-by-2 integer system. Every integral result satisfies the virtual Frechet bounds max(0,alpha_i+alpha_j-x)<=alpha_ij<=min(alpha_i,alpha_j), similarly beta, except one tuple: x=1, all four first marginals zero, alpha_ij=-1, beta_ij=1. This cannot occur, since sum_{j!=i}alpha_ij=4alpha_i=0 and every other alpha_ij for this i is zero or negative. Hence both moment systems have nonnegative pair patterns.

## Classification of the virtual moments

Case (0,4): E has mass 4. Its first/pair marginals are those of beta, so E itself serves as the four virtual five-sets for beta; alpha has zero first and second marginals. Enumerate E up to ground relabeling and permutation of its four copies. The target moments of F are those of D E.

Case (2,2): each system is representable by two virtual five-sets. For beta, a point of degree 0 or 2 has forced pair marginals; on degree-1 points define equivalence by beta_ij=1 (and reflexivity). Transitivity follows using actual F occurrence sets: if beta_ij=beta_jk=1 and beta_ik=0, intersection inclusion gives 8+alpha_ij+alpha_jk-alpha_ik<=5+alpha_j, impossible because alpha_j+alpha_ik-alpha_ij-alpha_jk<=2 by pair Frechet. Three points in distinct classes would have occurrence union at least 15+sum alpha_i-sum alpha_ij>=15 (sort the three degrees and bound each pair by its minimum), exceeding |F|=14. So there are at most two classes. Include all degree-2 points in both virtual blocks and assign degree-1 classes separately. The row identity sum_{j!=i}beta_ij=4beta_i forces each represented block containing a degree-1 point to have size 5; total degree 10 then forces both sizes 5, including the case of no degree-1 points. The alpha argument is identical.

Case (1,3): alpha moments are those of a single five-set P. For beta, call degree-1 presence and degree-2 absence rare events. Their virtual masses are one. For two rare points define c_ij as the virtual intersection count, either 0 or 1 by pair Frechet: beta_ij for two degree-1 points, beta_ij-1 for two degree-2 points, 1-beta_ij for mixed types. In actual F occurrence sets let W_i be absence for type 1, presence for type 2. Their sizes are 9-alpha_i and 5+alpha_i respectively. Their pair intersections are:
* type 1,1: 4c_ij+2+(1-alpha_i)(1-alpha_j);
* type 2,2: 4c_ij+alpha_i alpha_j;
* type 1,2: 4c_ij+1+(1-alpha_i)alpha_j.
The 64-case exact loop in local_checks verifies that c_ij=c_jk=1,c_ik=0 would violate |W_i intersect W_j|+|W_j intersect W_k|-|W_i intersect W_k|<=|W_j|. Therefore rare-point equality is transitive.

Let Q0 contain all beta-degree >=2 points, let Q_j be Q0 with rare class j flipped, j=1,...,m. The signed vector q=sum_j delta_Qj+(3-m)delta_Q0 has exactly the required first and pair moments. Each Q_j has size five: a type-1 point in its class has unique virtual presence, with four other points by the row identity; a type-2 point has unique virtual absence, with five points by sum_{k!=i}(beta_k-beta_ik)=13-8=5. If m!=3, sum_i beta_i=15 forces |Q0|=5. For m<=3 this gives an ordinary three-block multiset (omit Q0 if m=3). If m>3, |Q0|=5 and each class flips equally many degree-1 and degree-2 points, with at least one of each. Thus m<=5. The only possible lists of class half-sizes are (1,1,1,1), (2,1,1,1), (1,1,1,1,1). The degree-3 count is 5 minus the sum of half-sizes; degree-0 count is 6 minus that sum. The exceptional function builds one canonical labeling of each of these three possibilities and tries every one of the 462 choices of P. Negative virtual coefficients are retained when computing actual excess moments; any negative target moment is impossible. There is no assumption that beta itself is a nonnegative vector.

## Exhaustive reconstruction and exclusion

For ordinary four virtual blocks, enumerate the 16 membership-pattern counts, summing to 11 with each of four bit marginals 5. This is exhaustive up to ground permutations. Retain the lexicographically least count vector under the allowed copy permutations: S4 for mode 0, S3 on the last three for mode 1, the 8 permutations preserving or exchanging the two pairs for mode 2. Counts are 598,1799,1413. Mode 1 also has 1386 exceptional instances. For virtual moment vectors p,q, actual E,F moments must equal those of Dp+q,Dq+p by the marginal identity. No choice of a particular labeled Witt design is required after that identity.

A moment row records four exact presence/absence patterns for each of the 55 pairs. Search::go enumerates all nonnegative multisets of five-sets with that row and the required mass. Exclude any block using a zero residual pattern. Choose a positive residual entry with fewest available blocks. Every completion contains one of those blocks; branch on the least available such block present in the completion, removing earlier alternatives in subsequent branches. Retain the chosen block to allow multiplicity. With only one available block its entire residual multiplicity is forced. Subtract its patterns and recurse; negative residuals are impossible. This is an exhaustive integer search. Mode 0 already specifies E itself, so only F needs reconstruction.

For every reconstructed pair, put f=E-F. Then (D-I)(a-b)=f. Compute the marginals d_R of d=a-b in increasing |R| by
d_R=[f_R-(6-j)sum_{J proper subset R}(-1)^|J| d_J]/[(-1)^j(6-j)-1].
All denominators are nonzero for j=0,...,5. Reject nonintegral marginals or any d_S outside {-1,0,1}. Require d_S=1 to mean (a_S,b_S)=(1,0), -1 to mean (0,1), zero equal bits. Require b_S=0 when E_S>0 and a_S=0 when F_S>0. Propagate exact neighborhood equations Da+b=E+1, Db+a=F+1 via lower/upper sums of unknown bits, cross independence and final cardinality bounds. Each rejection is a necessary condition, not a heuristic nonexistence inference. If any candidate survived, this would not alone prove existence; in fact NONE survives. Four actual closed pairs serve as positive controls for this filter.

## Reproduction

Source: ../sims/verify_witt_fourth_gap_agent17.cpp. Compile with g++ -O3 -std=c++17 (assertions enabled). Run the resulting program separately with arguments 0, 1, 2 and no other arguments. Full local run:

| mode | instances completed | aborted | empty | search nodes | reconstructed pairs | survived |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 598 | 0 | 0 | 6494642 | 4825 | 0 |
| 1 | 3185 | 0 | 1386 | 141782 | 2277 | 0 |
| 2 | 1413 | 0 | 0 | 43807 | 1708 | 0 |

All 1386 exceptional instances had no compatible moment reconstruction. Search caps are explicitly reported: zero aborted and complete ranges are required for the theorem. Runtime about 13 seconds in local C++ execution. This is a finite exact exclusion, not a solver timeout. The local pair/transitivity checks and four positive controls passed. 

Together with the established lower gaps and the single-block perturbation of a Witt minimum (remove one block on one side, add its six disjoint neighbors to the opposite side), this establishes the lower frontier 132 then 137, subject to independent review of the certificate and prior gap proofs. No separate verified original-problem count increment is asserted.
