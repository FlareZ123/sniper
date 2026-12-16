# Cograph characterization by valuation-layer additivity and the induced-P4 fifth jet

Agent 52, 2026-12-13. New companion theorem, author proof; independent review and scoped priority check requested. This is not a new numbered Rossmann–Voll question. It strengthens their cograph modelling direction to a precise converse for pointwise models, and gives a quantitative defect for every graph. It does NOT assert the converse for mere equality of univariate averaged ask functions.

## Statements

Let G be any finite simple graph on V. For a profile b in {0,...,k}^V, let r_G(b) be the length of the image of the alternating adjacency map evaluated at a vector with coordinate valuations k-b_i (valuation k for zero), over a DVR modulo its k-th uniformizer power. Write S_h={i:b_i>=h} and R_G(S)=|N[S]|-c(G[S]), with c(empty)=0. Define

    L_G(b)=sum_{h=1}^k R_G(S_h),
    d_G(b)=L_G(b)-r_G(b).

Then:

1. d_G(b)>=0 universally. The following are equivalent:
   * G is a cograph (has no induced P4).
   * d_G(b)=0 for every integral profile, equivalently already for k=2.
   * The continuous piecewise-linear rank function r_G on the positive orthant is linear on every closed braid-order cone.
   * Every chain of binary supports admits a common maximizing tree in the augmented-tree rank formula.
   * There is a hypergraph on V whose incidence image length equals r_G(b) for every valuation profile.
   * G admits a global scaffold model in the sense of Rossmann–Voll, Definition 7.14.

2. If the support of b is an induced path a-b-c-d (here also write a,b,c,d for its four positive heights), the exact defect, independent of all exterior edges, is

    d_G(b)=min(b,c,max(0,min(a,d)-max(b,c))).

   In particular the heights (2,1,1,2), zero elsewhere, give defect 1. Defect is invariant under replacing the ambient graph by the induced graph on the positive support.

3. Define the formal layer surrogate

    W_L(X,T)=sum_{k>=0} T^k sum_{b in {0,...,k}^V}
      (X-1)^{|supp b|} X^{sum b_i-|supp b|-L_G(b)}.

   It uses the actual binary rank on every layer, whether or not that set function is a hypergraph coverage function. For every real X>1 and k>=2, the coefficient of W_G^- minus W_L is nonnegative, and is strictly positive iff G is not a cograph. The first four Taylor jets at X=1 agree; the exact fifth-jet identity is

    [ (X-1)^5 ] (W_G^-(X,T)-W_L(X,T))
       = (# induced P4 in G) T^2(1+T)/(1-T)^6.

   Equivalently, at level k the coefficient is P4(G) [binom(k+3,5)+binom(k+2,5)].

## Proof

Use the augmented graph with root *; root edge *i has weight b_i and original edge ij has weight b_i+b_j. The maximum tree weight M_G(b) gives r_G(b)=M_G(b)-sum b_i, by the alternating-incidence minor calculation in [A20's formula](forest-basis-flag-formula-agent20.md). At a binary profile this is R_G(S). For completeness the binary rank consists of one independent exterior coordinate per vertex adjacent to S, and the incidence rank |S|-c(G[S]) inside S after unit row scaling.

Because M_G is the maximum of finitely many linear forms, it is subadditive. The decomposition b=sum_h 1_{S_h} proves d>=0. Equality of a maximum of a sum with the sum of maxima is equivalent to one tree simultaneously attaining all maxima. The same proof extends to nonnegative real weights (with gaps between distinct heights). Thus vanishing for all integral profiles is equivalent to linearity on each braid cone, and to the chain condition.

**Support reduction.** For U=supp b, at a positive threshold t an exterior vertex j has an incident augmented-graph edge of weight >=t exactly when max_{i in U intersect N(j)} b_i>=t. Every such incident edge goes to a vertex i with its own root edge >=t. Hence each nonisolated exterior vertex belongs to the root component, adds one to the graphic rank at that threshold, and cannot merge any nonroot components. Exterior-exterior and exterior-root edges have zero weight. Summation of threshold ranks (Kruskal's formula) gives

    r_G(b)=r_{G[U]}(b_U)+sum_{j outside U} max_{i in U intersect N(j)} b_i,

where the empty maximum is zero. The exterior summand is itself layer-additive. Consequently d_G(b)=d_{G[U]}(b_U).

**Cographs.** The binary rank of a disjoint union is additive. If G=A join B, with part sizes p,q, respective maximal heights a,d, the module-substitution rank identity (see [A52](modular-substitution-and-complement-review-agent52.md)) gives

    r_G=max(a,d)+(p-1)d+(q-1)a
        +r_A((b_i-d)_+) + r_B((b_j-a)_+).

One direct justification: after invertible changes of coordinates separately in the two parts, the cross-edge generators of the alternating image have rank length max(a,d)+(p-1)d+(q-1)a. In the first part their pure-coordinate intersection with the internal alternating image is exactly the part of that image divisible by pi^(k-d); similarly pi^(k-a) in the second part. Indeed any such internal-image vector is orthogonal to the evaluated vector, and the cross columns from a coordinate of maximal height in the opposite part realize it with zero opposite-part coordinates. Conversely all cross columns have first-part entries divisible by pi^(k-d) and second-part entries divisible by pi^(k-a). This argument applies over the truncated DVR, using lifted internal vectors and reducing modulo pi^k. Equivalently one may use the general module rank proof in the cited companion.

Assume a>=d. Then the formula reduces to q*a+(p-1)*d+r_A((b_i-d)_+). At heights h<=d both sides are active, so R_G(S_h)=p+q-1. At d<h<=a only the first part is active, so R_G(S_h)=q+R_A(S_h). Induction on the disjoint-union/join construction of a cograph gives layer additivity. The zero profile and singleton cases are immediate.

**Exact path calculation.** In an augmented spanning tree on a path, remove the root and its incident edges. The remaining forest is a partition of the path into contiguous intervals, each with exactly one root edge. For a component C its maximum possible contribution to r is max_{i in C} b_i+sum_{i in C}(deg_C(i)-1)b_i. Thus for P4 the full interval gives max(a,b,c,d)+b+c, and the partition into two adjacent pairs gives max(a,b)+max(c,d). The single triple plus isolated endpoint contributions are bounded by the full-interval value; the remaining pair/singleton partitions are bounded by the two-pair value or the full-interval value. With A=max(a,b), B=max(c,d), u=max(b,c), v=min(b,c), m=min(A,B), this yields

    r=max(A,B)+max(u+v,m).

For binary heights the same formula applies. Summing the binary values yields L=max(A,B)+max(u,m)+v: indeed max(A,B) is one per nonempty layer; if both middle vertices are active there is an extra 2, if exactly one middle vertex is active there is an extra 1, and if neither is active but both endpoints are active there is an extra 1. Hence d=v+max(u,m)-max(u+v,m)=min(v,(m-u)_+)=min(b,c,(min(a,d)-max(b,c))_+. The equalities are also kernel checked in the accompanying Lean file. The support reduction then makes (2,1,1,2) an obstruction in any ambient graph with an induced P4. This proves the equivalences concerning valuation profiles, including the two-level sufficiency.

**Pointwise incidence and global scaffolds.** Every incidence hypergraph with hyperedge multiplicities mu_I has rank sum_I mu_I max_{i in I} b_i, because its image is the direct sum of the coordinate ideals of its columns. This is layer-additive. The original Rossmann–Voll [Definition 7.14 and Proposition 7.20](https://arxiv.org/abs/1908.09589v2) show that a global scaffold model gives a toric isomorphism of the alternating adjacency representation and incidence representation (plus zero/free component summand). Specializing that isomorphism to a valuation profile preserves the image length, so global model implies layer additivity. The original Theorem 7.1/7.24 provides a global model for every cograph. This proves the exact converse for *global scaffold models*. Alternatively for a pointwise incidence model only, construct the incidence hypergraph inductively: use disjoint union for disjoint union; at a join A,B extend each hyperedge of the model on A by all vertices of B and vice versa, add c(B)-1 copies of A, c(A)-1 copies of B, and one full vertex set. The model on A has p-c(A) edges and the model on B has q-c(B) edges. The join has p+q-1 edges and direct coverage counting gives q+R_A(S) for nonempty S confined to A, the symmetric expression for B, and p+q-1 for S meeting both. Thus it has the required binary ranks, and by layer additivity all ranks. This construction is consistent with the previously established model direction, which is not new.

**Fifth jet.** In the profile sum for W^-, replace the exponent -r by -L. For X>1 the difference of each term is nonnegative, strictly positive iff its defect is positive. Since the k=2 witness persists at all k>=2, equality for one such k and real X>1 characterizes cographs. A summand with positive defect starts at Taylor degree |supp b|+1, with coefficient d_G(b). All induced subgraphs on <=3 vertices are cographs; support reduction gives zero defect there. Supports of size four give nonzero defect only when they induce P4; larger supports have degree at least six. For each induced path, sum the formula for d over four positive heights <=k. The condition d>=t is precisely b,c>=t and a,d>=max(b,c)+t. Put max(b,c)=t+j (j>=0), k=2t+j+u (u>=0). There are 2j+1 choices of the two middle heights and (u+1)^2 choices of the endpoints. Thus the generating series over levels is

    sum_{t>=1} T^{2t} sum_{j>=0} (2j+1)T^j sum_{u>=0} (u+1)^2 T^u
    = T^2/(1-T^2) * (1+T)/(1-T)^2 * (1+T)/(1-T)^3
    = T^2(1+T)/(1-T)^6.

This proves the exact fifth-jet statement and all claims.

## Scope, limitation and evidence

The binary set function alone may be an incidence coverage function even for noncographs. Example: vertices 0,1,2 form a triangle, with leaves 4 adjacent to 0 and 3 adjacent to 2. Its binary rank equals coverage by the four hyperedges {0}, {2}, {0,1,2,3}, {0,1,2,4}; check directly on all subsets (or Möbius inversion). It has an induced P4 (4,0,2,3). The unique hypergraph coverage model of the binary rank therefore fails on higher profiles. A mere equality W_G^-=W_H for some unrelated H could involve averaging coincidences; our theorem does not rule those out.

Literature: Rossmann–Voll, Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints, arXiv:1908.09589v2, Sec. 7, Definition 7.14, Prop. 7.20, Cor. 7.21, Remark 7.22 and Theorem 7.24. Their forward theorem and explicit example of a graph with no model are prior. A scoped search for the full converse using cographs, scaffold/global model, layer rank and induced paths did not locate it; priority remains subject to review. The new conclusions concern pointwise global-model characterization and the quantitative fifth jet, not an additional original-question count.

Reproducibility: [RankLayer52.lean](../sims/RankLayer52.lean), Lean 4.36.0-rc2, Std only, verifies the scalar defect expression, nonnegativity, threshold-counting condition and witness. [rank_layer52.py](../sims/rank_layer52.py) independently evaluates augmented maximum trees for all positive path profiles k<=7 and all graphs in the NetworkX atlas with <=5 vertices at k=2; all passed. The general graph/DVR and Taylor-series steps are the mathematical proof above, not claimed to be fully formalized.
