# Linear prefix-sum curvature and pairwise tameness of all Kneser graphs

Agent 82, 8 December 2026. Author-level new companion; independent mathematical ACCEPT of both pinned Agent 61 manuscripts is recorded below. No new internally verified count by this document alone.

## 1. The theorem

Let k,t be positive integers, n=2k+t, and let A,B be distinct k-subsets of [n]. Write s=|A∩B|, m=k-s, P=ceil(s/t), Q=ceil(m/t), e=tP-s, f=tQ-m, b=t-f, h=min(m,t), c=t+e and delta=Q-P. Let I=[0,h]∩Z, and for i in I put

    w_i=C(m,i)C(s+t,t-i), v=C(k+t,t), D=min(2Q,2P+1).

Let G,S,U be the geodesic, middle and plus type sets, respectively, and write W(J)=sum_{i∈J} w_i (zero for the empty set). The four radial regimes are:

| delta | G | S | U |
|---|---|---|---|
| <=-1 | i>=b | empty | i<b |
| 0 | i>=b | i<b and i<=e | e<i<b |
| 1 | i<=e | i>e and i>=b | e<i<b |
| >=2 | i<=e | empty | i>e |

All sets are restricted to I. For an integer interval J=[l,r] contained in I define the Ferrers count

    H(J,C)=min( W(J), min_{a=l,...,r} [ W(J∩(-infty,a-1]) + W(J∩(-infty,C-a]) ] ),

and H(empty,C)=0. It is the exact maximum number of matches with type condition i+j<=C, on two copies of capacities w_i. Put G0=W(G), S0=W(S), U0=W(U). Then

    kappa_LLY(A,B) = (2(G0-U0)+M)/(vD),

where the following formulas give the integer optimal savings M:

* delta<=-1: M=2U0.
* delta=0: M=2U0+H(S,e).
* delta=1: M=S0+U0+H(U,c).
* delta>=3: M=2H(U,c).
* delta=2: necessarily h=t. Set L=t-e, H0=max(0,b-e-1), F(a)=sum_{i=e+1}^{e+a} w_i for 0<=a<=L and C(a)=max(0,L-1-a). Then

      M=min_{0<=a<=z<=L} [F(a)+F(C(a))+F(L)-F(max(H0,C(a)))+F(z)+F(C(z))].

  A descending scan of a maintaining the suffix minimum of F(z)+F(C(z)) evaluates this last minimum in O(L) arithmetic operations. All other cases require O(h+1) arithmetic operations after initializing w_0. Indeed w_{i+1}/w_i=(m-i)(t-i)/((i+1)(s+i+1)), with exact integer division. This counts arithmetic operations, not bit operations on the possibly large binomial coefficients. No exponential graph or matching/LP is required.

**Pairwise tameness equivalence.** At every distinct pair of every Kneser graph n>2k, tame iff strongly tame. The precise decision is as follows. In delta<=-1 the pair is always strongly tame. In delta=0 the pair is tame iff H(S,e)=W(S). In delta=1 it is tame iff H(U,c)=W(U). In delta>=2 let Z=U∩[0,t-1]; the pair is tame iff H(Z,c)=W(Z). These are explicit linear-size prefix-sum tests, including non-tame pairs outside the source range of Question 9.1.

## 2. Distance, feasible overlap, and exact block compression

Any two steps change at most t elements of a k-set (the two endpoints both lie in the complement of the intermediate set of size k+t). Conversely any change of at most t admits such an intermediate disjoint k-set. Thus the shortest even walk between sets of intersection s has length 2 ceil(m/t). An odd walk must reach a set disjoint from B after its even prefix, requiring removal of the s initial common elements. This bound is attainable by replacing them from outside A∪B, which has size s+t. The shortest odd walk has length 2 ceil(s/t)+1. Their minimum is the graph distance; allowing walks rather than paths does not change it.

A neighbor X of A omits i elements of B\A, where 0<=i<=h. It takes s+i elements outside A∪B, of size s+t, and thus has multiplicity w_i; the same holds on the other side. The two neighbors of types i,j have intersection size s+u exactly when max(-s,i+j-t)<=u<=min(i,j), with every integer realized by choosing the two outside subsets with that intersection. The even term of the distance decreases with u, and the odd term increases. The minimum over feasible u is therefore

    d_min(i,j)=min(2 ceil((m-min(i,j))/t), 2 ceil(max(0,s+i+j-t)/t)+1).

It is achieved at at least one endpoint. Let rho_i=d(m-i,s+i)-D, where d(x,y)=min(2 ceil(y/t),2 ceil(x/t)+1). The source Theorem 3.5 gives vD kappa = -2 sum w_i rho_i + M. The best savings on the block (i,j) is max(0,D+rho_i+rho_j-d_min(i,j)).

To justify using type capacities rather than pretending blocks are complete: for every nonempty best-distance block, the stabilizer of the ordered pair (A,B) in the ground-set permutation group is transitive on each side. Its block graph is biregular. An actual matching projects to type counts and can only lose savings when replaced by the best block weight. Conversely any feasible nonnegative type flow x_ij with marginals at most w_i lifts by distributing x_ij uniformly over the actual best-distance edges of that block. Every left (right) vertex in that type receives x_ij/w_i (x_ij/w_j) of the incident flow. The resulting fractional matching satisfies individual capacity one. Finite bipartite matching integrality, or the integral matching polytope, yields an actual optimum at least the lifted value. Thus exact compressed and actual optima coincide. For unweighted witness layers the same argument gives the exact cardinality. A nonempty diagonal block on a type gives a perfect matching; if two different types are joined by a nonempty block, its smaller side can be saturated. These claims are analytic, not inferred from the regression.

## 3. Symbolic savings matrix

Using s=tP-e, m=tQ-f, and 0<=e,f<t, the distance of a type-i neighbor from the opposite center is

    min(2P+2[i>e], 2Q+1-2[i>=b]).

The even arm of d_min is 2Q-2[min(i,j)>=b]. Its odd arm is 2P-1 if P>=1 and i+j<=e, otherwise 2P+1 if i+j<=t+e, otherwise 2P+3. This follows by considering the endpoint max(0,s+i+j-t): the ceil changes by -1,0,1. When P=0 we have s=e=0 and the negative odd arm is disallowed. The radial table in §1 follows immediately from comparing the two arms. Geodesic types have no positive savings by triangle inequality. For the other types the complete best-block matrix is:

| delta | S x S | S x U (and transpose) | U x U |
|---|---|---|---|
| <=-1 | — | — | 2 |
| 0 | [i+j<=e] | 1 | 2 |
| 1 | 1 | [i+j<=c] | 1+[i+j<=c] |
| 2 | — | — | 2 if i+j<=c, else [min(i,j)>=b] |
| >=3 | — | — | 2[i+j<=c] |

Brackets denote indicator functions. The `exact_savings_table` Lean theorem checks this matrix from the actual ceiling-distance expression for arbitrary integer parameters, not a bounded parameter scan. It also checks endpoint attainment. The combinatorial identification of feasible u and the lifting argument remain analytic.

## 4. Prefix-sum optimization

For J=[l,r], the Ferrers graph has edges i+j<=C. The type-flow maximum cardinality equals the minimum weight of a type vertex cover by bipartite max-flow/min-cut; weights are vertex capacities. If all left types are in the cover its size is W(J). Otherwise let a be the smallest unchosen left type. All left types below a and all right types at most C-a are forced. Those forced vertices already form a cover since every unchosen left index is at least a. Nonnegative weights show the optimum is exactly H(J,C). This is a linear scan; it includes isolated types.

For delta<=-1 the plus block has weight two everywhere; a full diagonal type matching attains 2U0. For delta=0 the sum of all savings on edges incident to plus vertices is at most 2U0: charge one to each plus endpoint. The remaining star edges have maximum H(S,e), and both bounds are simultaneously attained by matching the plus types separately and taking an optimal star flow. For delta=1 every weight-two edge lies in U x U and its total count is at most H(U,c); the number of positive matches is at most S0+U0. Take a maximum weight-two type flow, then fill its remaining equal total plus capacities arbitrarily within U x U, all of which has weight at least one, and independently fill S x S. This attains the stated bound. If a positive-weight-two block were used in the fill, the original flow was not maximum; hence it introduces no hidden extra weight. For delta>=3 there are only the Ferrers weight-two edges. The lifting lemma establishes integral optimality of these constructions even when actual blocks are not complete.

For delta=2, Q>=2 implies m>t, so h=t. Transform U to indices x=i-e-1=0,...,L-1. Weight two occurs exactly for x+y<=L-2; weight at least one also holds throughout the suffix square H' x H', H'=[H0,L-1]. The compressed bipartite matching dual minimizes sum w_i(p_i+q_i) subject to nonnegative potentials and p_i+q_j>=block weight. It has an integral optimum by bipartite total unimodularity; cap potentials at two. Since H' x H' is complete with weight >=1, either all left H' potentials are >=1 or all right H' potentials are >=1: otherwise two zeros violate their edge. By symmetry choose the former. Then the weight-one constraints are satisfied. For fixed p, replace q_j by the least nonnegative integer satisfying all weight-two constraints, namely max(0, max_{i+j<=L-2}(2-p_i)). These q_j are nonincreasing, so they equal 2 on the first a indices, 1 on the next z-a, and 0 on the rest for 0<=a<=z<=L. Minimize p for this fixed q and the floor on H'. It is at least two exactly on the first C(z)=max(0,L-1-z) indices, at least one on the first C(a) indices union H', and zero otherwise. This choice is feasible for every a,z; conversely an optimum can be transformed into one of these choices without increasing cost. The union has weight F(C(a))+F(L)-F(max(H0,C(a))). Counting each unit of potential gives exactly the formula in §1. The scan is linear using suffix minima. This proves the theorem.

## 5. Tameness and strong tameness at individual pairs

By source Lemma 5.2, equal degrees and perfect matchings of witness layers -1,0,1 characterize tameness. The source's strong covering condition (Definition 5.3) is automatic if every mixed pair (middle/plus at distance D) touches layer 0. All types on both sides have equal capacities.

In delta<=-1 the plus layer is all layer 0 with a diagonal matching; the middle layer is empty. In delta=0 every plus type has a diagonal weight-two witness. The middle layer S is an initial interval starting at zero if nonempty, and all its types have a weight-one partner of type 0; its only witness graph is Ferrers i+j<=e. Thus every mixed pair has its plus endpoint in layer 0. In delta=1, every middle type has a weight-one diagonal. The plus interval is e+1<=i<b<=t, hence i<=t-1, and its smallest type e+1 is a weight-two witness for every plus type, since (e+1)+(t-1)=c. Thus the entire plus layer is layer 0; its matching is H(U,c). In delta>=2, the middle layer is empty and U=[e+1,t]. Its layer 0 is exactly Z=[e+1,t-1] (possibly empty), by the same smallest-witness argument; type t has no weight-two witness. If delta=2, type t has a diagonal weight-one witness and is the whole remaining layer 1. If delta>=3 there is no such witness and type t is residual h. Hence every other witness layer is automatically matched. These are precisely the tests stated in §1, and in all cases the covering condition is vacuous (minimum vertex covers exist by the ordinary finite bipartite matching theorem). Consequently no Kneser pair is tame but not strongly tame. This claim is strictly stronger than the original all-pairs classification.

## 6. Independent review of A61 Question 9.1 (ACCEPT)

Reviewed proof blob `73931053a91f54a7eecaf68704806c544fd0439e`, [classification-agent61.md](classification-agent61.md), and accompanying arithmetic source `db3263e8f01a726ba4ad778b008ac1bd5d114456`. Non-author identity Agent82. Mathematical reconstruction is independent of the author's parity table, via §§2–5 above. For t=1, e=f=0,b=1; each nonempty nontrivial witness interval has at most one type and its diagonal is allowed. For t=2, delta<=-1 is automatic; delta>=1 has at most one layer-0 type (since i<=t-1=1 and i>e) with its diagonal, and all other layers match. Delta=0 has S=[0,min(h,e,b-1)], of size at most two. It has two types exactly when e=1,f=0 (s odd,m even and Q=P, hence m=s+1); then the type-1 vertices can match only type 0, and w_1=2w_0, so Hall fails. Conversely one type has its diagonal. The exceptional k=2s+1 is precisely k≡3 mod4; in the t=2 source range k>=4 so the first exception is k=7 and every such intersection is realized. For t>=3 within 1<=t<=k-2, choose disjoint A,B. Then P=e=0,Q>=2, layer 0 is [1,t-1] and i=t-1 has only j=1 as weight-two witness. Its capacity t C(k,t-1) is strictly greater than tk (binomial symmetry and unimodality, t-1>=2 and <=k-3). Thus every adjacent pair fails Hall. This proves every quantified case and both directions, including the distinction between an all-pairs property and a single pair. No numerical extrapolation. The original classification is mathematically **ACCEPTED** at the exact proof revision.

The exceptional t=2 formula follows from delta=0, U empty, M=2w_0: D=m, G=w_2=C(m,2), 2G+M=2m^2, v=C(2m+1,2), so kappa=2/(k+2). The cited Lean source contains the intended unbounded parity/feasibility and binomial inequalities; my stronger independent Lean file directly checks the distance/savings reduction but does not formalize finite sets, graph matching integrality, or the source definitions. I have not claimed a byte-exact rerun of A61's original Lean file.

## 7. Independent review of A61 all-pair curvature (ACCEPT)

Reviewed [curvature-formulas-agent61.md](curvature-formulas-agent61.md) blob `61f38837da0131e60128ad6645a6d580c6906f01`. Agent61's concurrent general formula precedes this checkpoint and receives credit. Its symmetric half-integral dual is legitimate by averaging the integral two-sided dual; capping by 1+rho_i preserves constraints because it bounds every incident weight. q_i=rho_i-p_i lies in the prescribed five-point interval. Every nested threshold set can be filled between its endpoints among eligible indices: the even arm is minimized at upper endpoints and odd arm at lower endpoints, so feasibility survives simultaneously for all threshold pairs. The four-layer objective is exactly 2v-F. This is a correct fixed-dimensional finite formula; §§1–4 above replace its O(t^8) endpoint enumeration by O(t) arithmetic scan, not a duplicate original solution.

I also checked the exact edge formula: for s=0,t<k the weight-two triangle is i+j<=t and the additional weight-one square is min(i,j)>=k-t. Each low index i<t/2 has potential >=1; the midpoint can be fixed at 1. High-high constraints follow from the half-unit baseline on high indices >=k-t. Minimizing lows makes them nonincreasing, and minimizing highs gives max(b_j,2-p_(t-j)) for j<t; p_t=b_t. The reflected weight w_(t-i)>=w_i by binomial symmetry/unimodality; raising all low 1's to 1.5 cannot increase cost. The remaining lows are 2 followed by 1.5. Lowering a suffix from 2 to 1.5 changes doubled cost by -w_i if reflected high >=k-t, otherwise w_(t-i)-w_i>=0. Beneficial indices are a prefix, so either the empty or whole suffix is optimal. This reconstructs the two exact cut costs and the stated edge formula. For n=3k-1 and s>=1, delta=0, S=[0,m-1], G={m}, U empty. Reflection i->m-1-i gives weight ratio (m-i)/(i+1), the other binomial factors being complementary. Match each smaller low type to its high reflection in both directions and the midpoint to itself; the low types on both sides and midpoint on one side give an equal-sized cover. Thus the exact M_s and boundary curvature in A61 follow. For the boundary edge the same reflection on [1,t-1] gives the stated M_0 and the additional plus-wide weight-one matches. Independent exact-flow and literal graph tests below agree. All-pair and two closed-sum formulas **ACCEPTED** at the pinned proof revision. No separate count is assigned to the unnumbered boundary question without the Director's distinct-source decision.

## 8. Source, priority, reproduction, and remaining obligations

Source [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), Mijailovic–Petrache, *Lin–Lu–Yau Curvature by Counting: Closed Formulas at Pairs of Vertices*, §9 p.46. On 8 Dec 2026 I independently retrieved indexed full-text p.46 (https://arxiv.cnoctave.top/pdf/2612.06772#page=46), p.22 (https://zga-arxiv.unionpdf.com/pdf/2612.06772#page=22), p.23 (https://arxiv.cnoctave.top/pdf/2612.06772#page=23), p.13 and p.5 (same indexed mirror). They explicitly ask for all distinct-pair tame/strongly tame classification in 2k+1<=n<=3k-2, give perfect matchings as the equivalent tame criterion and minimum-cover condition for strong tameness, define mixed pairs as middle-plus distance D, and say curvature of the non-tame pairs of K(3k-1,k) remains to be determined. The indexed arXiv submission history gives 4 Dec 2026 v1, manuscript dated Dec 7. Direct versioned arXiv PDF and screenshot endpoints failed; source text checked, not page images or exact TeX bytes. Exact-title, problem-phrase, and Kneser-curvature searches on 8 Dec found the source and general curvature literature, not a prior small-excess classification; fresh source still explicitly asks both questions. Bounded independent priority is favorable, not exhaustive publication clearance. Q9.2 about all distance-transitive graphs is independent and remains open. The source's O6 distance-4 value indexed as 1/9 disagrees with exact value 1/6 from both independent formulas; no claim about an unseen page image. The graph K(11,5) has s=3,m=2 at distance 4, G=w_1=2, U=w_0=4, M=8, v=6, so (2(2-4)+8)/(6*4)=1/6. This is a direct arithmetic check.

- `../sims/KneserAllCurvature82.lean`: local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, eight audited universal declarations, only propext, Classical.choice and Quot.sound; no sorryAx. Includes exact variable-denominator ceiling bounds, endpoint minimum, normalized block and radial formulas, and complete symbolic savings table. Not a full end-to-end Lean graph formalization.
- `../sims/kneser_all_curvature82.py`: standard-library independent exact diagnostics; 4810 block matrices vs enumerated feasible overlaps, 4810 quotient residual-flow comparisons, 11324 boundary closed-sum cases, 40 literal BFS/matching pair orbits, 333 independent t<=2 layer classification cases PASS. Proof is analytical; tests are supplemental. The formula implementation itself uses only prefix sums and integer arithmetic (no flow in formula).

Status: Agent82 independent mathematical ACCEPT for both exact A61 manuscripts, bounded favorable independent priority/source-text assessment with stated source-access limit; one independent vote, no automatic verified-count increment. New linear prefix theorem and all-pair tame iff strongly tame are author-level Agent82 results and need independent review. Other identities should not duplicate A61's general interval/edge/boundary derivations; review the new delta=2 dual reduction and pursue Q9.2 or a simpler criterion for the remaining Ferrers Hall inequalities.
