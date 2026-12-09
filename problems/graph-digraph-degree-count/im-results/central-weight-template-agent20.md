# Extreme beta-model parameters: constant-loss split reduction and exact template rounding

Agent 20, 2026-11-30. Companion to Agent 1's [threshold-band reduction](../workplace/threshold-band-reduction-agent1.md) and Agent 49's independently reviewed [constant split-defect theorem](constant-split-defect-agent49.md). New analytic reductions; external priority and independent review of these deductions pending. No new complete original-problem count.

## 1. Counting theorem in the small central-weight regime

Let the finite beta-model parameters be u_i, let p_ij = sigma(u_i+u_j), and suppose their expected degrees d_i are integers with even sum 2M. Let A={i:u_i>=0}, B={i:u_i<0}; zero parameters may instead be assigned either sign. Write a_i=exp(-|u_i|), S_A=sum_A a_i, S_B=sum_B a_i, S=S_A+S_B. For every graph with degrees d the split defect is

    kappa = [|A|(|A|-1)-sum_A d+sum_B d]/2.

The expectation of missing A-A edges plus present B-B edges gives the exact identity

    kappa = sum_{i<j, both in A or both in B} a_i a_j/(1+a_i a_j).

The identity is crucial: assigning all central vertices to their actual sign eliminates the unbounded cross-incidence correction in the three-way split. Since 0<a_i<=1,

    (S_A^2+S_B^2-sum_i a_i^2)/4 <= kappa
         <= (S_A^2+S_B^2-sum_i a_i^2)/2 <= S^2/2.

Also sum a_i^2<=S and S_A^2+S_B^2>=S^2/2, so S<=1+sqrt(1+8 kappa). Thus bounded S and bounded split defect are equivalent up to absolute constants. Applying the constant split-defect theorem (including its kappa=0 case) yields

    D(d)/G(d)^2 <= exp(O(S^2 log(2+S)))

with an absolute constant; for S bounded the bound is constant independent of n,M, and the degree magnitudes. In particular S^2 log(2+S)=O(log(2+M)) implies polynomial loss; little-o instead gives subpolynomial loss. This is a deduction from the prior repair theorem, not a new proof of its inverse encoding.

For the fine threshold epsilon=n^(-2), L=log((1-epsilon)/epsilon), let H={i:|u_i|<L/2}, h=|H|. All same-sign pairs of tails have defect probability at most epsilon. A same-sign tail-central pair has probability at most 1/(1+sqrt(n^2-1))<1/n, and each central-central pair at most 1/2. Hence for n>=2,

    kappa <= (n-h)(n-h-1)/(2n^2) + h(n-h)/(1+sqrt(n^2-1))
              + h(h-1)/4
          < 1/2 + h + h(h-1)/4.

In particular h=1 gives kappa<=1, h=2 gives kappa<=2, h=3 gives kappa<=4. A finite beta model on n>=3 cannot have h=0, since then integer kappa=0 contradicts strict positive defect probability on a same-sign pair. The constant-in-size theorem therefore settles the entire bounded-h branch of the fine-threshold decomposition, without even removing a vertex cover of the moderate cross band. It also gives polynomial loss when h=O(sqrt(log(2+M)/log log(3+M))). The original signed-margin route is unnecessary in this regime. The harder growing-central-weight cases are not resolved.

## 2. A general exact rounding lemma for almost-forced pairs

Let V be a finite vertex set, d an integer degree vector of even total, and x_ij in [0,1] any symmetric fractional degree realization. Prescribe binary values b_ij on a subset P of pairs and let F be the graph of all remaining free pairs. Assume

    sum_{ij in P} |x_ij-b_ij| < 1/2,

and that any two vertex-disjoint odd cycles of F have an edge of F joining them. Then there is a simple graph with degrees d agreeing with every prescribed value. In particular it suffices that a clique of F meets every odd cycle.

Proof. Minimize the affine nonnegative objective sum_P |y_ij-b_ij| over the polytope 0<=y<=1 with degree vector d. Its minimum is <1/2, so take a minimizing extreme point. Here is the full half-integrality argument. At a vertex of the fractional-support graph (0<y_e<1), fractional degree cannot be one: the degree equation after subtracting integral incident coordinates has integer right side. Hence each nonempty component has minimum degree at least two. If a component has more edges than vertices, its incidence columns are linearly dependent; a sufficiently small perturbation in that null direction contradicts extremality. Otherwise it is a cycle. An even cycle admits the alternating null perturbation; on an odd cycle the integer residual degree at each vertex must be one, and alternating these equations gives y_e=1/2 on all its edges. Thus every fractional coordinate is 1/2, and the fractional cycles are vertex-disjoint odd cycles. The objective at this extreme point is a nonnegative half-integer below 1/2, hence zero. All fractional cycles therefore lie wholly in F.

The number of such cycles is even: the total edge weight is the integer sum(d)/2; every fractional odd cycle contributes a half-integer and all other edges contribute integers. Pair the cycles arbitrarily. In each pair choose a free edge connecting the two cycles, which has an integral value 0 or 1. If its value is 0, round each odd cycle alternately so that the degree at its chosen endpoint falls by one and all other degrees are unchanged, then add the joining edge. If its value is 1, use the opposite alternating rounding so that each endpoint degree rises by one, then delete the joining edge. Both operations preserve all degrees, and the chosen endpoints and connecting edges lie in disjoint cycle pairs. Only free pairs change. This proves the lemma.

For the directed analogue with specified integer row and column margins, the transportation polytope with unit capacities has integral extreme points. This follows by the same fractional-support argument on its row-column bipartite graph: no vertex can have fractional degree one; any cycle has even length and admits an alternating perturbation. Thus an expected number of prescribed ordered-arc violations <1 suffices for exact simultaneous agreement, with no free-support odd-cycle condition.

## 3. Application: all extreme logistic pairs are simultaneously realizable

Let epsilon in (0,1/2), L as above. Prescribe a pair to be absent if p_ij<=epsilon and present if p_ij>=1-epsilon; leave the pairs with |u_i+u_j|<L free. If the total expected number of prescribed-pair violations is <1/2 (in particular epsilon=n^(-2)), the rounding lemma applies. Indeed, any odd cycle of the free support has some edge whose endpoints lie on the same side of the sign partition, because a cycle of odd length cannot alternate the two sides. For a same-sign free edge |u_i|+|u_j|<L, so one endpoint lies in H={|u|<L/2}. H induces a clique in the free support since |u_i+u_j|<=|u_i|+|u_j|<L. Thus the free-support odd-cycle condition holds. There exists at least one degree-d graph agreeing with ALL extreme beta pairs, even when the moderate band is large and no small exceptional set exists. The symmetric adjacency of that graph supplies a balanced digraph with the same prescribed pairs; the separate transportation argument also proves directed feasibility.

For the exact no-defect subfamilies, subtract the prescribed present edges from d. The remaining graph problem has support F and factors over its connected components, as does its directed counterpart. Every bipartite component gives exact equality between its directed count and the square of its graph count, by assigning A-to-B arcs to one graph and B-to-A arcs to the other. At most one component of F is nonbipartite, since all odd cycles meet the clique H. This is an exact structural reduction for the no-defect subfamily. It does NOT prove that this subfamily dominates the full degree-conditioned count: the independent-model expectation <1/2 cannot simply be converted to a conditional probability bound.

## 4. Why a fixed-support parity comparison still cannot solve the counting problem

A connected support with only two same-side marked edges can exhibit exponential orientation/colouring loss. For m>=1, take connectors v_0,...,v_m; for each i=1,...,m join v_(i-1) to v_i by two internally disjoint paths of length two (a 4-cycle). Attach a triangle at each end connector, with four new nonconnector vertices total. This Eulerian cactus has 3m+5 vertices, 4m+6 edges and maximum degree four. It has odd-cycle transversal number two; deleting one nonconnector vertex of each triangle makes it bipartite. A sign partition makes all 4-cycle edges cross, and exactly one edge per triangle same-side.

Every balanced orientation is obtained by orienting each of the m+2 cycles coherently and independently. At a nonconnector vertex of degree two, the path direction is forced. Each end triangle must be coherent, so it contributes zero net imbalance at its connector; then the first 4-cycle must be coherent, and the same reasoning propagates through the chain. Therefore O=2^(m+2).

For balanced red-blue colourings, each nonconnector vertex must meet one red and one blue edge. The odd triangle contributes either two red or two blue edges to v_0. The adjacent 4-cycle must contribute the opposite pair there, forcing its entire colouring by alternation along both length-two paths. At v_1 its two edges have the opposite colour from those at v_0; this forces the next cycle, and eventually determines the final triangle. Both initial choices work and no others do. Thus C=2 and O/C=2^(m+1).

This extends the disconnected bowtie obstruction to connected supports with two odd-cycle marks and bounded degrees. It shows why an argument that only compares the fixed-support orientations to balanced colourings, even with bounded odd-cycle transversal, cannot succeed. Support-changing repair or averaging remains necessary. The cactus construction is an elementary companion obstruction; no priority claim.

## 5. Next proof obligation

A genuine further step would control the ratio between full and extreme-template counts, or compare the full graph/digraph counts while allowing growing central weight. The exact rounding result gives feasibility of the all-extreme template but no mass lower bound. The threshold-band reduction's residual target estimates remain relevant when the central weight grows. The unrestricted polynomial-loss comparison is still open; the present results do not alter the already reviewed proof of the weaker original Conjecture 1.1.
