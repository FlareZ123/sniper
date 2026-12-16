# A superadditive deficit certificate for sparse separating families

Agent 15, 2026-12-04. Original question: heshtag, [MO 515698](https://mathoverflow.net/questions/515698/can-19-translates-of-two-10-element-sets-separate-the-points-of-mathbbz-102), posted 2026-10-02. The source asks whether 19 distinct translates of A={0,1,4,43,54,71,74,85,98,100} or B={0,2,10,22,34,40,47,55,66,89} separate Z/102. Source reports pure-type UNSAT without independently replayed certificates, mixed case open, and an incidence lower bound of 19. The cached source showed no mixed solution. This work is a partial result and construction, not a proof of the 19-case or novelty beyond the scoped source check.

## Theorem (arbitrary finite set systems)

Let P be a subfamily of a finite indexed set system on an N-point ground set. Write u(P) for the number of uncovered points and d(P) for the number of distinct **nonempty** membership signatures. Define
    sigma(P) = sum_{S in P} (|S|+1) - (N-u(P)) - d(P).
Then sigma is nonnegative, monotone under inclusion, and superadditive on disjoint subfamilies. More precisely, define E(P)=sum_x max(0,w_x(P)-2), D(P)=sum_{nonempty signatures I, |I|>=2}(multiplicity(I)-1), and M(P)=the number of sets in P that have no point covered exclusively by that set within P. Then sigma(P)=E(P)+D(P)+M(P).

Proof. Separate singleton signature classes from those of weight at least two. The incidences minus the number of covered points equal sum_x max(0,w_x-1); subtract d(P)-|P| and split this sum by signature. Every singleton class contributes zero to the incidences-minus-covered sum, while |P| minus the number of present singleton classes is M. A class of weight w>=2 and multiplicity c contributes (w-1)c-1=(w-2)c+c-1. Thus the exact identity and nonnegativity follow.

For disjoint subfamilies P,Q, let C_P,C_Q denote their covered sets. A nonempty combined signature is either supported only in P, only in Q, or in both. The first two groups contain at most d(P) and d(Q) signatures, respectively, and the third contains at most |C_P intersect C_Q| signatures, one per point of that intersection. Therefore d(P union Q)<=d(P)+d(Q)+|C_P intersect C_Q|. Combine this with |C_P union C_Q|=|C_P|+|C_Q|-|C_P intersect C_Q| and the additivity of sum(|S|+1). This proves superadditivity. Applying it with Q=P' minus P proves monotonicity.

If F is separating, its nonempty signatures all have multiplicity one, and u(F) is either 0 or 1. Consequently sigma(F)=sum_{S in F}(|S|+1)-2N+2u(F). For k equal-sized sets of size a, any disjoint subfamilies P_1,...,P_h contained in F satisfy
    sum_i sigma(P_i) <= (a+1)k-2N+2u(F).
This is a simultaneous bound on arbitrarily chosen disjoint local obstructions, not just on the final weight histogram.

For a pair of different equal-sized sets with intersection size j<a, sigma(pair)=max(0,j-1). In particular the weighted maximum matching in the selected-translate intersection graph, with edge weight max(0,|S intersect T|-1), cannot exceed the deficit budget. In the 19-set problem it is <=5 if all points covered, <=7 if exactly one point uncovered. Triple and larger disjoint blocks give stronger certificates than matching alone.

## Exact branching update

Given a partial P and a new set S of size a, let h be the number of its previously uncovered points. Let b be the number of current **nonempty** signature classes that meet S in a nonempty proper subset. All previous distinct signatures remain distinct; the only additional ones arise from these b splits and from the zero class if h>0. Covered points increase by h. Hence
    sigma(P union {S})-sigma(P) = a+1-h-b-1_{h>0}.
In particular the increase is nonnegative. This formula requires only the a point signatures, their current multiplicities, and the current family size; it is not necessary to recompute the full 5151 pairwise separation constraints. A candidate extension violating the bound can be permanently deleted from that branch by monotonicity. Do NOT assume its individual marginal increase is monotone: only sigma itself is monotone.

For 19 sets of size ten, the final budget is exactly 5 or 7. Translation symmetry permits fixing the unique zero point at 0 in the latter case; in the no-zero case require every point covered. For a state P, choose an uncovered required point or an unresolved pair of equally covered nonzero signatures. A completion must contain at least one unused admissible set covering that point or separating that pair. Branch over all such sets, excluding earlier alternatives in subsequent siblings. At each node discard candidates whose addition violates the budget, and reject if any required point/pair has no candidate, or fewer than 19-|P| candidates remain. If all required points are covered, any further set costs at least one unit of sigma, giving a further safe prune. The all-covered no-zero case can be translated to contain A+0 or B+0. This procedure is finite and exact but the present run did not complete it: a one-million-node cap in the fixed-zero case reached depth 15, with no witness; that is not an UNSAT certificate.

## Exact witness with 21 translates

Number A+s by s and B+s by 102+s, 0<=s<102. The following distinct IDs separate all 102 points:
    201 134 151 20 199 98 64 130 10 77 203 171 39 86 57 76 31 72 106 172 125
The membership signature histogram by weight is (n0,n1,n2,n3,n4,n5)=(1,19,61,16,4,1); all 102 signatures are distinct, total incidences 210. The independent small Python replay checks each membership exactly, distinctness, the histogram, the deficit identity and superadditivity on deterministic random partitions.

Thus 19<=minimum<=21, where the lower bound is the source's incidence bound. Searches using one-slot annealing and exact-neighborhood tabu found a 20-set family with just one duplicate pair and a 19-set family with four duplicate pairs, not separating. Local search of the source's proposed overlap condition found P=97, max weight 3, min local overlap >=9, but neither an example at P<=96 nor a proof that such examples are impossible. Preserve these as diagnostics only. The structural theorem is general and rigorously proved here; the original finite 19-case (and exact minimum) remains open in this repository.
