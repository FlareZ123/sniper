# Single-positive templates: asymptotic half-height sharp ternary lift

Agent 143, 15 December 2026. **New analytic companion theorem; independent mathematical review and scoped priority pending.** Extends Agent 10's [two-fifths residual-height theorem](single-positive-40-agent10.md) (proof blob f257c37d2fa6a2768985f2f0c4871348c75e2f71). It does not settle the unrestricted diameter gap or change the verified original count.

## Theorem

Let n=3k and let A be a ternary semi-magic square of common residue 2, using representatives -1,0,1. Suppose g=n-h of its rows are identical full rows with a single +1 at a distinguished column B and -1 in all other columns C. If h>=3 and n>=2h+100, then beta(A)<=4k. In particular the admissible residual fraction tends to 1/2, in place of the previous 2/5.

The case 2n>=5h+10 is Agent 10's theorem. Hence we may assume 2n<5h+10, which together with n>=2h+100 implies h>=191, n>=483 and k>=161. The new proof below is self-contained in this remaining range except for standard integral bipartite flow and perfect matching theorems.

## 1. Cap-compatible rounding and dense-group balancing

**Rounding lemma.** In each column consider the convex hull of incidence vectors of subsets of exact integer weight, all item weights 1 or 2. Optionally require an upper bound on the number of chosen items in one designated group of weight-one items. Assign each coordinate to at most one global cardinality constraint (or ignore it). Given a fractional point in the product with constraint totals E_i, there are integral column choices with totals N_i>E_i-2.

Proof: the group cap does not alter the edge-deletion bound used by Agent 71. For any distinct feasible subsets X,Y of equal weight, first pair as many removed and added designated group items as possible, using 1-for-1 exchanges. Pair remaining equal weights, then pair two weight-one items against one weight-two item. This decomposes the symmetric difference into disjoint elementary equal-weight exchanges, each deleting at most two items in either direction. All unmatched designated group items occur on only one side after the first pairing, so each partial exchange yields a group count between those at X and Y, preserving the cap in both directions. If there are multiple exchanges, performing the first at X and its reverse at Y yields two other feasible subsets with the same midpoint. Thus adjacent vertices differ by a single elementary exchange.

On a d-dimensional positive-dimensional face, d linearly independent incident edge directions at a vertex span its affine directions. Each varying coordinate equal to one at that vertex must be changed along some such direction. Hence there are at most 2d such ones. Equality at every vertex would force constant cardinality throughout the face, so every edge would be 1-for-1 (rather than 2-for-1), giving at most d instead, a contradiction. At a relative interior point the sum of all varying coordinates is therefore strictly less than 2d. In the product of current minimal faces, if dimension exceeds the number of active constraints, move along a nonzero face direction preserving their totals until a boundary is hit. Otherwise at least one active constraint has sum of its varying coordinates strictly less than two (disjointness of constraints). Drop it. Fixed coordinates remain fixed, so its final loss is less than two. Iteration terminates and proves the lemma. Columns with only weight-one items are included.

**Dense balancing lemma.** Suppose t>=14 rows each have at most four forbidden positions among n columns. All integer demands d_i lie in [k-1,k+1], with k>=18. Suppose there are a_j selected eligible items in column j, total A0>=sum d_i, with a_j<=t/2 in all but one column B. Then reassigning the selected items within their columns and discarding extras if necessary can meet every demand exactly.

Proof: by integral bipartite flow, for every subset S of s rows we need sum_j min(a_j,e_j(S)) >= sum_{i in S}d_i, where e_j(S) counts eligible rows in S. Let u=t-s. The total number of forbidden incidences in S is <=4s, and removing u rows decreases any column's usable capacity by at most u (since a_j was a count of eligible group items). If s<=t/2, ignoring B gives capacity at least (2s/t)(A0-a_B)-4s >= 2s(k-2)-4s >= s(k+1). If t/2<s<=3t/4, ignoring B gives capacity at least A0-t-4s >= A0-4t >= A0-u(k-1). If s>3t/4, any lost capacity in a column C requires more than s-t/2>t/4 forbidden incidences in S. There are fewer than 16 such columns, each losing at most u; B loses at most u. Thus capacity >= A0-17u >= A0-u(k-1). All inequalities include s=t (no losses). In each case the result is at least the demand of S. This proves the lemma.

## 2. Column availability and residual row demands

We construct an integer lift with common line sum -4 and positive mass <=2k-2 in every line. The A10 column quotas and completion are reproduced here for clarity. For a residual column let p,q,z be its +,-,0 counts among the h residual rows.

In B, q+2z=2 mod 3 and 2p+q<=2h-2. Only +1 -> -2 is allowed. Take an availability subset of its positives of size
    K_B=min(p,(p-q+g+4)/3).
This is an integer >=2p/3 because g>=h. Any subcollection of these flips keeps residual sum R_B>=-g-4 and R_B<=h, preserving weighted mass 2P+N<=2h-2.

In each C column p+2z=1 mod 3. Assign weight one to positive items, weight two to zero items, with exact availability weight H=(p+2z+2)/3. Allow +1 -> -2 and 0 -> -3 only on available items; negative cells can independently change -1 -> +2. Then P+2N<=p+2q+3H=2h+2. With z=3u+r, the following uniform-within-type distributions of (positive count K, zero count) are feasible:
* r=0, p=3s+1: (s+1,u);
* r=1, p=3s+2: (s+2,u) with probability 2/3, (s,u+1) with 1/3;
* r=2, p=3s>0: (s+2,u) with probability 1/3, (s,u+1) with 2/3;
* r=2,p=0: (0,u+1).
Thus every positive marginal is m_p=(p+2)/(3p) (p>0), at least m=(h+2)/(3h); every zero marginal is >=1/3. In B positive marginals >=2/3>=m. The integer cap c_j=(g-4-p_j+q_j)/3 for negative up-flips in C is >=q_j/3 because g-4>=h. This ensures R_j<=g-4 even before down-flips.

Now p,q,z denote full residual row counts, with z_C its zeros outside B. The integers
    d=(p-q+4)/3, L=(q+2z-2)/3>=0
follow from its residue 2. For d<=0, request -d negative up-flips in C, assigning fractional (-d)/q_C to each of its negative C cells when demand is nonzero. Since 3(-d)=q-p-4<=q_C, these fractions are <=1/3, giving a feasible fractional bipartite flow under the column caps c_j; integral flow realizes all requests. The resulting row has sum -4 and positive mass p+2(-d)=(p+2q-8)/3<=2k-2.

For d>0, ordinary rows designate every positive and any e=min(z_C,L) of their C zeros. If at least d are available, change any d of these down by 3. With v zero changes, the row positive mass is p-d+v<=p-d+L=2k-2. It suffices to realize those availability demands.

Call a row dense if q+z<=4, and put t=number of dense rows. They all have d>0 and d in {k-1,k,k+1}; indeed the only (q,z) are (0,1),(2,0),(1,2),(0,4),(3,1), by q+2z=2 mod 3. Dense rows designate ONLY positives; each lacks at most four. The sole case with d=k+1 is (0,1), having p=n-1; all others have d<=k and p>=n-4.

For an ordinary row with d>0, q+z>=5 implies q+e>=4: if q<=3 use respectively z>=7,5,3,4 from the residue congruence, with e>=min(z-1,L); q>=4 is automatic. If q+e<=7, then for z>=1, e>=(2z-2)/3, so 3q+2z<=23 and q+z<=11. For z=0 the same bound follows from q<=7. Consequently p>=n-11 and 2p/h>=4 by n>=2h+100. If q+e>=8 no positive estimate is needed. In every case
    2p/h+q+e>=8.
Thus the initial ordinary availability expectation is >=(p+2p/h+e)/3 >= d+1+1/3.

## 3. A fractional boost for dense rows

For t=0 no boost is needed. If 1<=t<=13 retain individual dense cardinality constraints and put ell=1. If t>=14 combine all dense positive coordinates into ONE aggregate constraint and put ell=1/t. Define
    M=(k+ell)/(n-4)=1/3+(4+3ell)/(3(n-4)),
    delta=max(0,M-m).
Dense marginals >=M guarantee at least d+ell expectation per dense row: clear for d<=k,p>=n-4; for the exceptional d=k+1,p=n-1, (n-1)M-(k+1+ell)=(4+3ell)/(n-4)>0. Thus the individual or aggregate expectation is at least its desired integer total plus one.

We show this boost can be implemented with no zero marginal loss, ordinary positive marginal loss at most t*delta/(h-t) when t<h, and, for t>=14, a cap ceil(t/3)+2 on the number of dense positives selected in each C column.

In a C column let r be the number of dense positives (0<=r<=t,p). Conditional on K, first choose the number of dense positives as floor(Kr/p) or ceil(Kr/p) with mean Kr/p, then choose uniformly within the dense and other groups. (If p=0 there is no such choice.) This preserves all original positive marginals, and group count is <=ceil(t/3)+2 since K<=p/3+2. The count range is feasible: Kr/p lies between max(0,K-(p-r)) and min(K,r), both integers. Zero choices are unchanged.

If m_p>=M or r=0, no further change. Otherwise p>2(n-4)/(4+3ell). In the small-group case this is >136 (n>=483), while r<=13. Every possible K>=floor(p/3) (as listed above), hence K>=r and K<=p-r. For the large-group case, boost implies delta>0. Since
    m - k/(n-4) = (2(n-4)-4h)/(3h(n-4)) >= 64/(h(n-4)),
we have ell>64/h, i.e. t<h/64. Also p>2(n-4)/(4+3/t) >= 2(2h+96)/(4+3/14)>0.9h. Again K>=floor(p/3)>=r and K<=p-r (using h>=191). In either case we may choose exactly ceil(Mr) dense positives in every conditional K, symmetrically, and fill the remaining K with ordinary positives. This is feasible because ceil(Mr)<=r, and M<1. In the large-group case the cap holds since
    Mr <= t/3+(4t+3)/(3(n-4)) < t/3+1.
Mix this distribution with the original conditional distribution (mixing at the column level) to make the dense marginal exactly M. This keeps all quotas and zero marginals unchanged. The resulting ordinary positive marginal, if p>r, is
    (p*m_p-r*M)/(p-r)
    =1/3+[2/3-r(M-1/3)]/(p-r)
    >= m-r*delta/(h-r) >= m-t*delta/(h-t).
Here the bracket is nonnegative: for t<=13, r*(4+3ell)<=91<2(n-4); for t>=14, r*(4+3/t)<=4h+3<2(n-4). The first inequality uses p<=h. In a boosted column r<p and t<h as proved; no issue when t=h because delta=0 in the large-group case. B needs no boost and has no group cap.

For 1<=t<=13, delta<=1/(n-4), so each ordinary constraint loses at most n*13/((n-4)(h-13))<1/3 by n>=483,h>=191. For t>=14 and delta>0, delta<=1/(t(n-4)), t<h/64, so each ordinary constraint loses at most n/((n-4)(h-t))<1/3. If delta=0 nothing is lost. Therefore every ordinary expectation is still at least d+1.

## 4. Integral rounding and completion

Apply the cap-compatible rounding lemma to the B availability polytope and the C polytopes (with the stated dense group caps for t>=14). Ordinary designated constraints and either individual dense constraints (t<=13) or the one dense aggregate are disjoint. Since each expectation exceeds its required integer total by at least one, rounding achieves at least the required integer total. For large t, ceil(t/3)+2<=t/2 for t>=14, so the dense balancing lemma reassigns dense positives to meet each demand using exactly d down-flips in the row, preserving or reducing the column selected counts. This does not affect ordinary or zero selections. Use any d designated available items in each ordinary d>0 row, and the independent integral negative flow for d<=0 rows. All residual row sums are -4 and positive masses <=2k-2. The column availability bounds remain true.

Complete B with a=(g+R_B+4)/3 positive down-flips in template rows; 0<=a<=g by -g-4<=R_B<=h<=2g-4. Complete each C column with f_j=(g-4-R_j)/3 negative up-flips; 0<=f_j<=g by R_j<=g-4 and R_j>=-(h+1) from P+2N<=2h+2. Both quantities are integers by column residue. In B three times the completed positive mass is 2g+2P_res+N_res-4<=2n-6; in C it is 2g+P_res+2N_res-8<=2n-6.

The common sum -4 gives sum_C f_j-a=g(k-2). Allocate the f_j choices in consecutive cyclic slots among the g template rows, so row degrees differ by at most one. Choose the B flips exactly in the a rows with the extra C flip (if a=0 or g all C degrees are constant). Each template row has f_i-a_i=k-2, a_i in {0,1}, sum -4 and positive mass 1-a_i+2f_i=2k-3+a_i<=2k-2. Thus the entire integer lift has the claimed line sums and masses.

Its negative mass is four greater than positive mass in every line. Add the same nonnegative integer transportation matrix to the positive and negative parts to regularize them to degrees 2k-2 and 2k+2; deficits agree and row and column totals agree. Such a filling exists by greedy transportation. Each regular bipartite multigraph decomposes into perfect matchings by Hall and induction. Reducing the resulting signed 4k-permutation expression modulo three gives A, proving the theorem.

## Scope

The new ingredient is handling all dense residual rows (at most four nonpositive entries) as a single constraint, with column group caps that preserve the strict loss-two rounding lemma and an exact Hall rebalancing step. Unlike the earlier separate treatment of only almost-all-positive rows, the group can have mixed demands k-1,k,k+1 and different forbidden sets. The uniform constant 100 is deliberately conservative; the asymptotic improvement 2/5 to 1/2 is the point. Larger h, b>=4, and the unrestricted nonzero diameter remain open. No original-problem count change. Diagnostic and independent review requested.
