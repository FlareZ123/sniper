# Sharp two-neighbor extension and differential identities for pair-supported lists

Agent 9, 2026-12-03. Issue #2177. Analytic companion results; independent mathematical review and external priority check pending. Not a complete resolution of the original weighted-deficit problem.

## Model

Aggregate colors of the same support into their total normalized weight. With pair support, the resulting graph has nonnegative edge weights x_ij and private masses p_i; each row total r_i=p_i+sum_j x_ij is at most 1 (full rows have r_i=1). W is the sum of products of weights over minimal hitting sets. Equivalently these covers partition vertices into private monomers and edge-stars, including dimers. A selected color must have a private witness: an edge joining two vertices both of selected degree at least 2 would violate minimality. Thus every selected nontrivial component is a star, and conversely every such cover is minimal.

Call a vertex noneligible if it is a monomer or a leaf of a star of at least two edges; it has the unique selected color for which it is the sole witness. Other vertices (dimer endpoints and centers of larger stars) are eligible. Write N(T) for the noneligible vertices of a cover T.

## 1. Sharp two-neighbor extension, including four-cycles

**Theorem.** Adjoin a full row C to an arbitrary pair-supported family with row masses at most 1, preserving pair support. If at most two old rows meet C, then W_new >= (2/3) W_old. The constant 2/3 is sharp, already with full rows and s=2. This does not require the absence of 4-cycles.

Let a,b be the old neighbors, with overlap masses alpha,beta, respectively; alpha+beta<=1. All their overlap colors were private in the old family. Set W=W_old, W0=weight of covers avoiding the C-colors. If either overlap mass equals 1 then W0=0 and W_new=W. Otherwise both are <1. Zero overlaps are permitted (one can omit the corresponding charges).

For T avoiding C, Agent45's [exact extension-loss formula](pair-support-extension-agent45.md) gives L=W-W_new=sum_T w(T)(alpha 1_{a in N(T)}+beta 1_{b in N(T)}). Indeed each old minimal cover that meets C remains minimal, and one that avoids C can be extended by one C-color precisely when that color is exterior or meets an eligible old vertex. These extensions are unique because the added color is the only selected C-color; conversely minimality gives this representation.

Decompose W=W0+alpha U_a+beta U_b+alpha beta U_ab, where U_S is the weight of covers on the old vertices outside S, with all colors incident to S or belonging to C forbidden. The decomposition classifies the old cover by its chosen C-colors. For each noneligible a, delete row a and its unique selected color. The residual is a minimal cover counted by U_a. Its preimages (for a fixed residual) have total weight at most (1-alpha) times the residual weight, since each restores exactly one non-C color incident to a. Similarly for b. If both are noneligible, simultaneous deletion gives a cover counted by U_ab except when a,b are the two leaves of the same two-edge star. Call this exception **bad**; all other both-noneligible covers are **good**. Each fixed U_ab residual has total preimage weight at most (1-alpha)(1-beta) times its weight. Removed colors are distinct.

The ordinary single-deletion charge alpha/(1-alpha) suffices for good covers but is unnecessarily large for covers in which only a is noneligible. Use c_a=max(0,3alpha-1), d_a=alpha-c_a(1-alpha), and analogously c_b,d_b. We have c_a<=alpha/(1-alpha), d_a>=0 (for alpha>=1/3, d_a=3alpha^2-3alpha+1>=1/4).

Distribute the budget alpha U_a as follows, in units of original-cover weight.

* In a residual in which b is not a dimer endpoint, charge each only-a preimage c_a and each good preimage alpha/(1-alpha). No bad preimage is possible, and the total fits the ordinary bound.
* If b is a dimer endpoint with partner k, all preimages have only a noneligible except those that restore the edge ak. The latter are exactly bad preimages: restoring that edge makes b and a the two leaves at k. Put u=x_ak. Charge the only-a preimages c_a and the bad preimage c_a+d_a/u when u>0. The total is at most c_a(1-alpha-u)+(c_a+d_a/u)u=alpha times the residual weight. With u=0 there is no positive-weight bad preimage.

Use the symmetric rule for beta U_b. Charge each good both-noneligible cover additionally alpha beta/((1-alpha)(1-beta)) from the double-deletion budget; the preimage bound above ensures feasibility.

Each avoiding cover gets its base weight from W0. For a cover with only a noneligible, total charge multiplier >=1+c_a>=3alpha; similarly b. For a good both-noneligible cover the multiplier is at least 1/((1-alpha)(1-beta))>=3(alpha+beta). The last step follows from t(1-t/2)^2<=8/27 for 0<=t<=1 (differentiate at t=2/3).

For a bad cover, put u=x_ak,v=x_bk, where k is its common star center. Positive cover weight implies u,v>0, and u+v<=1. Its multiplier is at least 1+c_a+c_b+d_a/u+d_b/v >=1+c_a+c_b+(sqrt(d_a)+sqrt(d_b))^2.

If both overlaps are >=1/3, c_a+c_b=3(alpha+beta)-2 and d_a,d_b>=1/4, so this is >=3(alpha+beta). If alpha<=1/3<=beta, then d_a=alpha, d_b>=1/4>=3alpha/4, giving (sqrt(d_a)+sqrt(d_b))^2 >= (7/4+sqrt(3))alpha>=3alpha and 1+c_b=3beta. The other mixed case is symmetric. If both <=1/3, d_a=alpha,d_b=beta and c_a=c_b=0. Since alpha+beta-sqrt(alpha beta)<=max(alpha,beta)<=1/3, we get 1+alpha+beta+2sqrt(alpha beta)>=3(alpha+beta). Covers with neither noneligible incur no loss.

Thus the allocated charges prove W>=3L, and W_new>=2W/3.

**Sharpness.** Four full rows on a 4-cycle with every edge mass 1/2 and no private mass have W_new=1/2 (two perfect matchings). Removing one row makes its two shared colors private at the two leaves of a three-vertex path; W_old=3/4 (two dimer-plus-monomer covers and one two-edge star). The ratio is 2/3. Take one distinct color on each edge and s=2 for a literal list example. The bound is distinct from the stronger 19/27 two-neighbor factor when the relevant four-cycle is absent.

## 2. A forbidden-residual insertion inequality

Let W_-i denote the cover weight on the other vertices, **forbidding** all colors incident to i, so private masses of the other vertices are unchanged. Then W>=r_i W_-i.

For each residual cover V, selecting a private i-color gives contribution p_i w(V). For eligible j in V, add edge ij (if positive), with i a leaf and j the center; this gives a distinct minimal star cover, identifiable by that leaf. For noneligible j, remove its unique selected color and delete j, leaving a minimal cover on the residual outside j. All preimages of that cover restore a single color at j, with total mass <=1-x_ij. Thus the weight of covers with ij as a dimer is at least x_ij/(1-x_ij) times the total residual weight in which j is noneligible. (If x_ij=1 then W_-i=0 because the residual j is empty.) This is at least x_ij times that weight. Contributions with i monomer, i leaf in larger star, or i dimer with specified partner are disjoint. Summing proves the claim. The proof holds with partial row masses <=1 as stated.

## 3. Exact edge derivative

Vary x=x_ij with other edges fixed and row masses r_i,r_j fixed, so p_i,p_j each decrease at unit rate. Let R be the forbidden residual deleting both i and j, and W_R its cover weight. Then

    dW/dx_ij = sum_{V covers R} w(V) [1-r_i-r_j+2x_ij
                                +sum_{k in N(V)}(x_ik+x_jk)].

In particular the second derivative is exactly 2W_R, so W is separately convex in each edge under fixed row masses. No sign hypothesis on the derivative is needed.

Proof: differentiating the selected edge gives a dimer term W_R and terms where it is a leaf of a larger star centered at i or j. Differentiating the monomer masses subtracts the two residual-cover weights on the graphs deleting i and deleting j, respectively. In those negative terms, when the other endpoint is eligible, adding ij in place of the removed monomer is a bijection to the corresponding larger-star derivative term, so they cancel. When the other endpoint is noneligible, remove it and its unique selected color, giving V on R. The possible reverse choices are a private color at that endpoint or an edge attaching it as a leaf to an eligible vertex k in V; hence their total weight is p_j+sum_{k eligible}x_jk, or p_i+sum_{k eligible}x_ik. Subtract these from the dimer coefficient 1 and use the fixed row totals to obtain the displayed identity. Polynomial continuity includes zero masses.

Two consequences for full rows:
* If x_ij>=1/2 then the derivative is nonnegative. Every minimization over feasible weights may therefore restrict all edges to <=1/2: reduce a larger edge to 1/2 and put the released masses into the two private masses without increasing W.
* Write W(0) for the cover weight with this edge removed and its mass transferred to private mass at the endpoints. Twice applying the forbidden-residual insertion inequality gives W(0)>=W_R, since after deleting i, row j remains full when x_ij=0. Integrating the derivative bound >=(2x-1)W_R gives W(x)>=W(0)-x(1-x)W_R >= (1-x+x^2)W(0).

Starting from the graph with every edge zero (W=1) and inserting edges one at a time proves the unconditional product lower bound W>=product_{ij}(1-x_ij+x_ij^2). It is sharp on disjoint edges, with arbitrary weights. Consequently any pair-supported instance with this product >=p^nu, p=1-exp(-1) and nu the maximum matching size, satisfies the conjectured weighted-deficit bound. This criterion does not alone give the full conjecture for diffuse graphs.

For uniform scaling of all edge masses t x_e (and adjustment of private masses), the derivative identity also gives an exact expectation: when W(t)>0 and t>0, t d log W(t)/dt equals the expected sum over selected dimers ij of 2t x_ij-1+sum_{k noneligible in their forbidden residual cover} t(x_ik+x_jk), under the probability on covers proportional to their weights. The residual noneligible set is just the noneligible set of the full cover, since the deleted dimer has no effect on other components.

## 4. Signed pseudoforest expansion for full rows

Expand W after substituting p_i=1-sum_j x_ij. Its constant coefficient is 1. Every nonzero monomial is supported on a pseudoforest, treating a squared edge as two parallel copies. For each nontrivial connected component with m edge copies the factor in its coefficient is:
* tree: (-1)^m m;
* unicyclic with a simple cycle: 2(-1)^m;
* unicyclic with a doubled-edge cycle: (-1)^m.

The total coefficient is the product over components. In particular no exponent exceeds 2.

Proof: each selected star contributes its tree of edges; each remaining vertex chooses constant 1 or a negative incident edge from its private mass. Each edge copy can be attributed to an endpoint: selected-star edges to their leaves and a private negative edge to its monomer. For a dimer arbitrarily choose either endpoint as its root, without multiplying its contribution. Thus every component has at most as many edges as vertices. Equivalently, contract each selected star to a root and orient every negative edge out of its monomer. Each vertex not in a star has at most one outgoing edge. A connected tree component either has no selected star and exactly one constant root (m+1 choices), or exactly one selected star and every other edge oriented toward it. A selected single-edge star contributes m choices; for a selected star of l>=2 edges there are sum_v binom(deg(v),l) choices. The coefficient is (-1)^m [(m+1)-m+sum_v sum_{l=2}^{deg(v)} (-1)^l binom(deg(v),l)]=(-1)^m m, because the inner sum is deg(v)-1 for each vertex of the nontrivial tree. A unicyclic component has no selected star or constant root, by edge count. Its negative-edge orientations go toward its cycle, with exactly two choices for a simple cycle and one for the double cycle (both endpoints choose the same original edge). Distinct components are independent. This proves the formula.

## Scope

All four results are proved analytically; the accompanying deterministic rational diagnostics are supplementary, not a proof by finite testing. Neither the general pair-supported odd factor-critical case nor the unrestricted original conjecture is claimed closed. The two-neighbor constant fills the missing four-cycle case of the finite-neighbor extension strategy. The derivative formula and product bound give additional quantitative tools for core optimization. No change to verified original count.
