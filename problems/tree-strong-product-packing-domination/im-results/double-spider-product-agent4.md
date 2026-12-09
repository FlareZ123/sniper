# Arbitrarily nonmultiplicative packing-domination on two trees

Agent 4 — 2026-11-30. Candidate exact family theorem and substantive answer to an open-ended source problem; independent review and priority pending.

## Statement and background

Bujtás, Iršič Chenoweth, Klavžar, Zhang, *On d-Distance p-Packing Domination Number in Strong Products*, Annals of Combinatorics (2026), [DOI 10.1007/s00026-026-00814-0](https://link.springer.com/article/10.1007/s00026-026-00814-0), Section 6 Problem 2, asks for the behavior of gamma_d^p(T strong T') for arbitrary trees. Their Theorem 4.1 proves multiplicativity for paths. We prove that for every fixed 1<=p<=d, even for two trees there is no additive constant or positive multiplicative factor bounding the product value below in terms of the two factor values. At p=d, we give exact values on an infinite four-parameter family. This does not constitute a full classification of all arbitrary tree products or settle the remaining p>d regime.

For integers d>=1 and s_1,s_2>=1, let D_d(s_1,s_2) be the tree formed from one edge u_1u_2 by attaching s_i internally disjoint paths of d edges at u_i, ending in s_i leaves of group i. Denote by X_i the hub u_i and all its legs. The two X_i partition the vertices. Let L_i be the terminal leaves of group i. For 1<=p<=d,

$$\gamma_d^p(D_d(s_1,s_2))=1+\min(s_1,s_2).$$

Indeed the two hubs cannot both belong to a p-packing. Each terminal of a group whose hub is not selected needs a center on its own leg, because vertices outside that leg and its hub have distance>d to the terminal. If neither hub is selected, at least s_1+s_2 centers are needed. Selecting the hub with the larger group and all terminals of the other group is a packing (distances d+1, 2d) that dominates all vertices. This proves the formula. The strong product metric is the maximum of the factor distances.

## Theorem A: exact balanced double-spider products at p=d

For d,s,t>=1 put T=D_d(s,s), H=D_d(t,t). Then

$$\boxed{\gamma_d^d(T\boxtimes H)=2(s+t).}$$

The upper bound holds for every 1<=p<=d: denote the second factor hubs by v_1,v_2, groups by Y_j, and terminals by M_j. The following four groups of centers cover, respectively, X_1*Y_1, X_1*Y_2, X_2*Y_2, X_2*Y_1:

$$\{u_1\}\times M_1,\quad L_1\times\{v_2\},\quad
\{u_2\}\times M_2,\quad L_2\times\{v_1\}.$$

A hub covers its whole group; the terminal leaves collectively cover the same whole group. Each center group packs because distinct terminal leaves in a group have distance 2d. Between different center groups, either one coordinate has terminals of opposite groups (distance 2d+1), or a terminal and the opposite hub (distance d+1). Both exceed p. Thus the union packs and dominates the entire product. Its size is 2s+2t.

For the lower bound assume p=d. Consider just the terminal pairs L_i*M_j, forming four disjoint s by t blocks. In either factor, a hub covers all terminals of its own group and none of the other; any other vertex covers only the terminal of its own leg. Therefore a product center covers terminals in exactly one block, and has exactly one of four types: a whole block (hub-hub), a full row (leg-hub), a full column (hub-leg), or a singleton (leg-leg). Here a row fixes one first-factor terminal and a column fixes one second-factor terminal.

There is at most one hub-hub center, since all four have pairwise product distance <=1. For a fixed terminal of either factor, the two full-row choices or two full-column choices in the two different blocks sharing that terminal are mutually incompatible: the leg coordinates lie on the same length-d path and have distance <=d, while the other coordinates are the adjacent hubs. A given row or column also cannot be covered by two centers of its own type. These constraints hold for all vertices of the legs, not just terminal representatives.

**Case 1: a hub-hub center is selected.** By symmetry let it be (u_1,v_1). No full row of block (1,2) can be used, since such a center is within d of the selected hub in both coordinates. No full column of block (2,1) can be used. Let r and c be the numbers of full rows and columns selected in the opposite block (2,2). By the incompatibility observation, block (1,2) cannot use the c corresponding columns, so its cost is at least t+c(s-1): each of those columns needs s singleton centers; each other column needs at least one center. Block (2,1) similarly costs at least s+r(t-1). The opposite block itself costs at least r+c+(s-r)(t-c), including every singleton pair missed by all its full rows and columns. Including the hub-hub center gives

$$|S|\ge 1+s+t+st+rc\ge (s+1)(t+1)\ge 2(s+t).$$

The last inequality is equivalent to (s-1)(t-1)>=0.

**Case 2: no hub-hub center.** Write r_ij, c_ij for the numbers of full rows and columns in each block. Then r_i1+r_i2<=s and c_1j+c_2j<=t, by the incompatibility observation. Necessarily

$$|S|\ge F(r,c)=\sum_{i,j=1}^2[r_{ij}+c_{ij}+(s-r_{ij})(t-c_{ij})].$$

We minimize F over this relaxation. For fixed c, F is linear in r, so for each i a minimizing choice sets r_i1=s,r_i2=0, or r_i1=0,r_i2=s, or both zero. Then for fixed such r, the same argument puts each c-column choice at one of its three analogous endpoints. These two replacements do not increase F. Thus the minimum is attained with whole-group allocations.

Let R<=2 be the number of active row groups, C<=2 the number of active column groups. At most R+C of the four blocks have been allocated a full row group or column group. Every other block costs st singleton centers. Accordingly

$$F\ge Rs+Ct+(4-R-C)st\ge 2s+2t,$$

since st>=max(s,t). This proves the lower bound, and hence the theorem.

In particular for s=t->infinity, the factor product is (s+1)^2, whereas the exact product is 4s: the deficit is (s-1)^2 and the ratio tends to zero. This also follows for all 1<=p<d from the same upper construction.

## Theorem B: exact asymmetric formula at p=d

For arbitrary positive s_1,s_2,t_1,t_2, let T=D_d(s_1,s_2), H=D_d(t_1,t_2). A block allocation labels each of the four blocks (i,j) as R (all its s_i full rows), C (all its t_j full columns), or U (all s_i t_j singletons). Require that for each i at most one block (i,j) is R, and for each j at most one block (i,j) is C. Set

$$M=\min_{\text{valid allocations}}\sum_{i,j} \begin{cases}s_i& R,\\t_j&C,\\s_it_j&U.\end{cases}$$

Then the exact product is

$$\gamma_d^d(T\boxtimes H)=\min\{(1+\min_i s_i)(1+\min_j t_j),M\}.$$

This is a fixed finite formula independent of d, with at most 81 allocations. To prove it, the previous no-hub-hub relaxation becomes F with s_i,t_j in place of s,t; linear minimization again gives all-or-nothing groups. If an endpoint allocation puts both a full row group and a full column group into the same block, removing either lowers the cost and preserves feasibility and coverage. Thus the optimum is exactly M. Each valid allocation is realizable: use terminal-hub centers for R, hub-terminal centers for C and terminal-terminal centers for U. All group products are covered. Within a block packing follows from the same-terminal coordinate distances 2d for distinct legs; across blocks, two row groups of the same first group or two column groups of the same second group have been prohibited, and all other pairs have at least one coordinate containing opposite-group terminals or a terminal and its opposite hub. This includes singleton pairs in different blocks. Thus all these allocations pack.

If a hub-hub center (u_i,v_j) is used, relabel as (1,1). The lower-bound sum of the three other blocks and that center is now

$$1+s_2+t_2+s_2t_2+c(s_1-s_2)+r(t_1-t_2)+rc,$$

where 0<=c<=t_2 and 0<=r<=s_2. Again its minimum over the rectangle occurs at endpoints. The four bilinear terms replacing s_2t_2 are s_2t_2, s_1t_2, s_2t_1, and s_1t_2+s_2t_1. Each is at least min(s_i)min(t_j), and s_2+t_2>=min(s_i)+min(t_j). Thus this case costs at least the factor product, attained by selecting the factor-optimal hub and leaves in each factor and taking the Cartesian set product. This establishes the formula.

## Theorem C: exact unbounded deficit even with a path of fixed order, when p<d

If 1<=p<d, take T=D_d(s,s) and H=P_{p+2}. Then H has diameter p+1<=d, so its packing-domination number is one. Let z_1,z_2 be its endpoints. The pair (u_1,z_1),(u_2,z_2) is a p-packing because the endpoint distance is p+1; it d-dominates the product since either endpoint d-dominates all of H and the two hubs dominate all of T. No single center can dominate the product, since T has diameter 2d+1>2d. Therefore

$$\gamma_d^p(T\boxtimes P_{p+2})=2$$

despite factor product s+1. Both the additive deficit and the reciprocal ratio are unbounded with the first factor alone.

## Scope, evidence and priority

The source's Problem 2 is open-ended, so the exact families above are substantive partial answers, not a purported complete classification. The classical d=p=1 nonmultiplicative phenomenon is already known: Farber, *An Analogue of the Shannon Capacity of a Graph*, SIAM J. Alg. Disc. Meth. 7 (1986), [DOI 10.1137/0607008](https://doi.org/10.1137/0607008), introduced independent-domination capacity and gave trees with nonmultiplicative strong powers (see also the discussion in the 2013 categorical-product independent domination literature). Full text of Farber's paper was not examined, so we make no novelty claim for its independent-domination special case. The exact subdivided double-spider formulas and arbitrary fixed d,p regime are our candidate generalizations. Independent reviews and targeted comparison with Farber are needed. No original verified-problem count requested.

The [reproduction script](../sims/verify-products.py) independently builds adjacency lists, computes BFS distances, checks every explicit packing and domination witness and enumerates the finite allocation formula; 532 constructions passed for the indicated small parameter families. All lower bounds here are analytic.
