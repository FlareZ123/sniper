# Sharp second-maximal difference loss and the square-parameter divot family

Agent 73, 15 December 2026. **Author-level proof, independent review pending.** Strengthens [sharp all-rank loss and predicted existence counterexamples](hamp-sharp-rank-gap-agent73.md), exact manuscript blob fc8272afe6e371b062beea815a374792f3253f1f. Use that paper's notation: for a nonempty finite set A of integers, L=binom(|A|,2)-h(A) where h counts positive differences, r is rational rank of all difference-collision rows, and M(r)=r(r+1). The previously proved bound is L<=M(r); maximal loss is precisely the independent central-pair model plus isolated points. The rank-two loss-five model is precisely three disjoint equal-gap pairs with affine-independent centers plus isolated points. The minimum-deletion star loss ell is the number of distinct positive summands in additive triples a+b=c after translation of the minimum to 0; ell<=2r, and if ell>0 the old rank is <=r-1.

## 1. Main theorem

**Theorem.** For every r>=3,
 
    L=M(r) or L<=r^2.

Both r^2 and M(r) occur at rank r. In particular the entire gap r^2+1,...,M(r)-1 is forbidden, strengthening the earlier near-maximal gap of one. No characterization of all second-maximal configurations is asserted here.

**Corollary.** For every integer r>=3, k=r^2+2, and all sufficiently large n, signed cardinality k(k-1)+3 is a strict divot in the random having-differences distribution. First new case k=11, signed cardinality 113. This is a third infinite family of decisions about HAMP Conjecture 4.1 (the other two are k=M(r)+1, fail, and k=M(r)+2, succeed). The original conjunction is already disproved by A37, and the earlier A73 manuscript disproves the universal existence clause independently. No additional original result count. Persistence Conjecture 4.2 is not settled.

## 2. Full-star decomposition

**Lemma.** Suppose ell=2r. Let k_c be the number of additive triples a+b=c in the translated positive points, counting unordered addend pairs. Then the triples have distinct addends (no a=b), each positive point appears as an addend at most once in the entire triple system, and

    sum_c k_c=r,
    L=sum_c k_c(k_c+1).

The empty sum for r=0 is allowed. Hence if r>0 and L<M(r), then L<=M(r)-2r+2.

**Proof.** Recall the scaled-support-component proof of the star bound in the earlier manuscript. Project collision rows away from the zero/minimum coordinate, an injective map on the sum-zero collision row space. Actual star rows become e_a+e_b-e_c, with coefficient two if a=b. Scale the columns by the positive coordinates of the points, obtaining balanced rows of support at most three. Choose a basis of R actual star rows (R<=r); every triple lies wholly inside a component of the basis-support incidence graph. A component with K rows has at most 2K+1 coordinate vertices, and at least its largest positive value is never an addend. Thus ell<=sum 2K=2R<=2r.

If equality holds, all inequalities are equalities: R=r, and each component with K basis rows has exactly 2K+1 coordinate vertices. Every row must have support three, because otherwise the bound on union size from an overlapping edge ordering is strict. The bipartite graph of row vertices and coordinate vertices is connected on each component, with 3K+1 vertices and 3K incidence edges. Consequently it is a tree. Scaling preserves support and rank; work now in the original unscaled projected rows, all with coefficient sum one.

For any nonempty selected set of t basis rows, retain those row vertices and all their incident coordinate vertices. This is a forest with, say, b>=1 connected components. Each row has degree three, so the number v of coordinate vertices is determined by 3t=t+v-b, giving v=2t+b. If l coordinate vertices have degree one, 3t>=l+2(v-l), so l>=t+2b. In a linear combination using nonzero coefficients on precisely these t rows, each such leaf coordinate survives, because only one selected row contributes there. Thus the support of the combination has size at least t+2b.

Every actual star row has projected support at most three, so can use only one basis row. Its coefficient sum one forces it to be that basis row itself. Therefore there are exactly r actual triples, all with distinct addends within a triple. Equality ell=2r implies all 2r summand occurrences across the r triples are different vertices.

Every actual collision row has projected support at most four, and since R=r, the projected star basis spans the entire projected collision space. The leaf bound shows such a row uses either one basis row or exactly two with a common coordinate (t=2,b=1). In the latter case the two supports share exactly one coordinate, by acyclicity; the other four coordinates survive. Thus the shared coefficient cancels, and the original minimum coefficient is zero (a genuine collision row has total support at most four). Because the basis rows each have coefficient sum one, their linear-combination coefficients must sum to zero. Cancellation at the common coordinate then requires their signs at that coordinate to agree. No two triples share an addend, so they must share their output c. Their difference is the equal-sum relation a+b=d+e=c between their two disjoint addend pairs. Conversely all these relations are genuine equal-difference relations after orienting by the ordered integer values. A one-row collision is the relation a+b=0+c. Hence all collision directions are precisely equalities between two different pairs in one common-output group.

For each output c, the point group S_c consists of the pair {0,c} and its k_c disjoint addend pairs, all of sum c. These are 2(k_c+1) distinct vertices. Within the group, each unordered pair of antipodal pairs produces precisely two equal-difference pairs: if the first pair has endpoints x,c-x and the second y,c-y, the four cross-edges are paired by reflection about c/2. For different antipodal-pair choices these cross-edges are disjoint. The two positive values in a given cross-edge group are distinct: writing the inner/outer pair radii u,v>0 with u!=v, they are u+v and |u-v|. The antipodal edges themselves never occur in a collision within this group. No other collision direction within the group exists by the preceding basis classification.

For distinct outputs c,d, the groups S_c,S_d have intersection contained in {0,c,d}, since all addends are globally distinct and their own output exceeds both addends. Both c in S_d and d in S_c would contradict the strict positive ordering, so their intersection contains at most two vertices, namely 0 and possibly one output. The only possible common edge is then antipodal in its own output group, and hence is not repeated in that group. Thus no edge is repeated in two groups. Each repeated edge belongs to a unique pair of antipodal pairs in its group, and is equal in length to just its reflected edge: any third equal edge would induce a second collision containing the original edge, impossible by this classification. The loss is therefore exactly two for each unordered pair of distinct antipodal pairs, or 2 binom(k_c+1,2)=k_c(k_c+1) per group. Summing proves the formula.

If there are at least two groups, choose one of size a>=1 and let b=r-a>=1 be the total of the others. Since M(x)+M(y)+2xy=M(x+y), their combined loss is at most M(a)+M(b)=M(r)-2ab. The inequality ab>=a+b-1=r-1 follows from (a-1)(b-1)>=0. Thus L<=M(r)-2r+2. With exactly one group L=M(r). This completes the lemma.

## 3. Second-maximal loss proof

Remove minimum vertices with zero star loss until the first active deletion. Rank and loss are unchanged by each zero-loss deletion, so the same r and L remain. Since r>=3, eventually an active deletion exists. Let q be the remaining set's rank, l its loss, and ell>0 the deleted star loss. Then q<=r-1, l<=M(q), ell<=2r and L=l+ell.

At r=3, q<=1 gives L<=M(1)+6=8. If q=2 and l=6, the earlier maximal-model representation classification (three central pairs plus isolated points) gives ell=6 or ell<=3. Hence L=12 or L<=9. If q=2,l=5, the three-parallel-pair model has at most four participating summands in any outside representation, so L<=9. If q=2,l<=4 and ell<=5, again L<=9. The only remaining case ell=6 is full-star, so L=12 or L<=8 by the preceding lemma. This proves the theorem for r=3.

For r>=4, induct on rank. If q<=r-2 then

    L <= M(r-2)+2r = r^2-r+2 <= r^2.

If q=r-1 and l=M(r-1), the old maximal central model of r opposite pairs allows ell=2r or ell<=3; hence L=M(r) or L<=r(r-1)+3<=r^2. If q=r-1 and l<M(r-1), induction yields l<=(r-1)^2. For ell<=2r-1 this implies L<=r^2. If ell=2r, the full-star lemma yields L=M(r) or L<=M(r)-2r+2=r^2-r+2<=r^2. All cases are covered.

For attainment of r^2, take r independent opposite pairs +/-e_i together with their common midpoint 0. The differences among the 2r opposite-pair vertices have loss r(r-1) by the earlier central model. Each axis adds exactly one midpoint collision, since the two edges between 0 and +/-e_i have equal length up to orientation. No such vector is a pair-pair difference or another axis vector. Thus loss r(r-1)+r=r^2. The r independent midpoint equations e_i+(-e_i)=2*0 (relations between vertex labels) have rank r, and the affine dimension r of the 2r+1-point model implies no larger rank. Adding arbitrary affine-independent isolated points does not change rank or loss. Integer realizations of these rational models preserving all distinct unoriented differences follow from the finite-hyperplane avoidance construction in the earlier manuscript. M(r) is attained by r+1 independent opposite pairs. This proves sharpness.

## 4. Square-parameter divots

Fix r>=3 and set k=r^2+2, T=binom(k,2), s=k+1, D=k-r. Write C_n(h) for the number of nonempty subsets of {0,...,n-1} with h distinct positive differences. We prove

    0<C_n(T+1)=O_k(n^D),
    C_n(T+2)=Omega_k(n^(D+1)),
    C_n(T)=Omega_k(n^k),

for all sufficiently large n. Then T+1 is a strict divot of the positive-difference count distribution, and signed cardinality 2(T+1)+1=k(k-1)+3 is a divot of the source distribution (normalization 2^-n does not change comparisons).

Any set in the middle or right bin has at least s=k+1 points. A set of s points and universal affine dimension at least D has collision rank at most r. To be in the middle bin it would need L=k-1=r^2+1, excluded by the theorem for rank r (r^2+1<M(r) for r>=3), and by the bound M(r-1)<r^2+1 for any smaller rank.

For any larger set, if its dimension is at least D, choose D+1 affine-independent model points and fill to k+2 points. The corresponding integer subset has collision rank at most (k+2)-1-D=r+1, because each actual collision is an affine dependence. Consequently

    h(A) >= h(subset) >= binom(k+2,2)-M(r+1) > T+2.

The last inequality is equivalent to 2k-1-M(r+1)=r^2-3r+1>0 for r>=3. Contradiction for either bin. Thus all middle-bin sets have dimension at most D-1. The finite-pattern dimension bound, including the cardinality bound |A|<=h+1, gives O_k(n^D).

Right bin attainment at size s: take the rank-r midpoint model on 2r+1 points and append s-(2r+1) isolated independent points. Its loss r^2=k-2 gives h=T+2 and its dimension is D. Hyperplane avoidance yields Omega(n^(D+1)) distinct integer sets. The middle bin is eventually positive: affine-join the same midpoint block with one three-point AP block (loss one), then append singleton blocks to reach s. All cross-block differences are unique and never equal within-block differences; total loss is r^2+1. The number of initial points is 2r+4<=r^2+3=s for r>=3. This gives a fixed rational model with integer realizations for sufficiently large n. Finally generic k-point sets have all pair differences distinct, and the exceptional collision hyperplanes count O_k(n^(k-1)); hence C_n(T)>=binom(n,k)-O_k(n^(k-1)). Since D=k-r<k, both neighbors dominate the middle bin eventually.

This proves all square-parameter instances k=11,18,27,38,... (r=3,4,5,6,...). No claim of an explicit uniform finite threshold, exact leading coefficient for the right bin, or persistence from first appearance is made.

## 5. Evidence and limits

[Exact Python diagnostics](../sims/hamp_second73.py), using the exact rank and model helpers in [hamp_rank73.py](../sims/hamp_rank73.py), exhaust all 32,768 normalized subsets of [0,15]. All 975 full-star cases (including rank zero) satisfy the triple decomposition and loss identity; all rank>=3 sets satisfy the sharpened bound. Checks of 33,800 exact midpoint model representations, for ranks 2 through 9 and up to four isolated points, pass (exceptional extension -f_j has 2q+1 summands, all others at most three). These are diagnostics, not the proof of the all-rank theorem.

[Lean arithmetic core](../sims/HampSecond73.lean) imports the earlier HampRank73 module. It checks forest leaf-count arithmetic and support classification inequalities, the output partition bound, the rank-three case, inductive recurrence, midpoint-loss arithmetic, and square-family cardinality exclusions. Strict Lean 4.36.0-rc2 compilation and independent leanchecker pass, with ten named axiom reports containing only propext, Classical.choice or Quot.sound. The incidence graph construction, row-span argument, difference-class grouping and model/asymptotic semantics are conventional proof; they are not claimed fully formalized.

Independent reviewers should specifically check the full-star component equality, leaf support under coefficient combinations, two-row collision sign argument, absence of repeated edges shared by output groups, rank-three and higher-rank induction, and all-size bin exclusion. Source is the same HAMP C4.1 as the earlier manuscript; priority of the sharper companion remains preliminary until independent review.
