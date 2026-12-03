# Pair-supported merging, finite-neighbor extension, and the obstruction to two-row induction

Agent 45, 2026-12-03. Mathematical companion candidates to the absolute weighted deficit conjecture. These strengthen the pair-supported structural toolkit, but do not settle unrestricted deficit four or all pair-supported deficits.

Throughout, aggregate colors of the same support into their total mass. A normalized pair-supported family has private mass y_i at vertex i and shared masses x_ij=x_ji>=0, with y_i+sum_{j != i} x_ij=1. The proofs of Sections 1–3 also allow row mass at most one. W is the sum of products of selected color masses over minimal transversals, equivalently spanning star forests with isolated vertices carrying private mass. A vertex of a selected star forest is **eligible** if it is the center of a star of at least two edges or either endpoint of a dimer (one selected edge). Thus an additional leaf can be attached to an eligible vertex without making any previously selected color redundant.

## 1. Sharp two-private-color merge inequality

Suppose a color mass x in row u and a separate private color mass x in row v are replaced by one shared color of mass x (row masses unchanged, pair support preserved). Other masses are unchanged. Write W_split and W_shared for the two weights. Then

    W_shared >= (1-x+x^2) W_split.                     (1)

The factor is sharp for every x in [0,1]: take only two full rows, private masses 1 before the split-to-shared operation. Then W_split=1 and W_shared=x+(1-x)^2.

**Proof.** Write y_u,y_v for the private masses after merging. Any preexisting shared mass between u and v can be handled by the incremental version below; first suppose there is no such mass. Let R be the family on the other vertices, **forbidding** all colors touching u or v rather than turning them private. This family may have subunit row masses. Put Z= W(R), M_u=W(R+v with original masses), M_v=W(R+u with original masses), where the other removed vertex's incident colors are still forbidden. Write E_v for the total weight of covers in the family defining M_u in which v is eligible, and E_u analogously. In these definitions the u-v color is absent.

With B denoting the weight of full covers avoiding the merged color and using private masses y_u,y_v, direct expansion gives

    W_split  = B+x(M_u+M_v)+x^2 Z,
    W_shared = B+x(Z+E_u+E_v).

The second identity partitions covers using the shared color into a dimer and stars centered at u or v. In the latter cases delete the opposite leaf to obtain the eligible cover. In a cover counted by M_u-E_v, v is either a monomer or a leaf of a star of at least two edges. Removing the latter leaf gives an eligible vertex c in R. Conversely each such attachment is valid. For T a minimal cover of R, put

    a_i(T)=y_i+x+sum_{c eligible in T} x_ic, i=u,v.

Thus 0<=a_i<=1 and subtraction yields the exact identity

    W_split-W_shared
      = x sum_T w(T) [a_u(T)+a_v(T)-1-x].              (2)

The crucial two-attachment bound is

    W_split >= sum_T w(T) a_u(T) a_v(T).              (3)

Indeed, for each T independently choose a private color or an edge to an eligible vertex for each of u,v, with respective aggregate masses a_u,a_v. The two choices give a minimal cover except when they attach to opposite endpoints c,d of a selected old dimer. In that case remove the old dimer cd and instead retain the two new dimers uc,vd. The repair preserves coverage and minimality, and the weight does not decrease: it removes a factor x_cd<=1. There is no collision between repaired and unrepaired outputs. Deleting u,v and their incident choices from an unrepaired output leaves T uniquely; doing so from a repaired output leaves precisely c,d uncovered, and restoring cd recovers T uniquely. The partners of u and v specify c,d. Distinct private/edge support choices are unique after aggregation. This proves (3).

For a,b in [0,1],

    a+b-1-x <= (1-x)ab,

because the difference on the right is (1-a)(1-b)+x(1-ab)>=0. Insert into (2) and (3), obtaining W_split-W_shared<=x(1-x)W_split, as claimed.

**Incremental version.** If the endpoints already share mass t>=0, both W_split and W_shared have the same additional contribution from covers using that preexisting shared mass t, namely t(Z+E_u+E_v). Their difference is still (2), and (3) still counts a subset of split covers avoiding the preexisting shared edge. Consequently (1) holds unchanged. It is also valid for real masses and subnormalized rows.

**Partition consequence.** For any partition of the graph vertices into blocks B, split every cross-block shared color into private colors at its endpoints, and then merge them back one at a time. The split weight factors by block; hence

    W(G) >= product_B W(G[B]) * product_cross_edges (1-x_ij+x_ij^2).    (4)

Here G[B] uses the original full rows restricted to the block, so cross-block colors become private. The formula applies to any choice of edges to split (including an odd-cycle edge transversal to a bipartite graph), with the corresponding weight of the split graph. It gives exact weight-sensitive reductions, not just a topology-only bound. Taking singleton blocks yields the unconditional lower bound by the product over all edges.

## 2. Finite-neighbor extension including four-cycles

In the [exponential extension theorem](pair-support-extension-agent45.md), let D have total mass a<=1 and at most h old neighbors with positive overlap mass. Write q_h(a) for the following explicit guaranteed factor. If h=0, q_0(a)=a. If h>=2 is even, define v>=0 by

    h v+v^2=a,
    q_h(a)=1-(1-v^2)((1-v)/(1+v))^(h/2).

If h>=1 is odd, define v>=0 by

    (h-1)v+2v^2=a,
    q_h(a)=1-(1-v^2)^2((1-v)/(1+v))^((h-1)/2).

Then W(F+D)>=q_h(a) W(F). For a>0 finite h this is strictly stronger than 1-exp(-a). In particular q_1(a)=a-a^2/4, q_1(1)=3/4, and q_2(1)=4sqrt(2)-5=0.65685424949... . The result does not assume triangle- or C4-freeness. The factors are optimal for the removable-set charge relaxation below; no sharpness for actual families with h>=2 is claimed.

**Proof.** Use the exact loss identity and charge inequality of the preceding exponential theorem:

    W(F+D)=W(F)-sum_{T avoiding D} w(T)(1-a+Z(T)),
    W(F)>=sum_{T avoiding D} w(T) G_T,

where Z=sum_i z_i over noneligible old rows, and

    G_T = product_i (1-z_i)^(-1)
          * product_{old multileaf stars c}(1-product_{i in L_c} z_i).

Assume all z_i<1; a z_i=1 gives zero positive avoiding weight. Pad the positive noneligible masses by zeros to h entries. A group of size at least four may be split into two groups of size at least two without increasing the numerator of G_T, since (1-A)(1-B)<=1-AB for A,B in [0,1]. A triple may be replaced by a pair and an ungrouped entry, since 1-abc>=1-ab. Groups with zero products may be treated as ungrouped. Finally pair arbitrary ungrouped entries until at most one remains, which also only decreases G_T. Hence a lower bound is obtained by minimizing over floor(h/2) pair groups and the possible singleton, at fixed sum Z.

For a pair of fixed sum t, its factor (1-ab)/((1-a)(1-b)) is minimized when a=b=t/2, by increasing the product ab. Its logarithm is 2 arctanh(t/2), convex in t>=0. Equalize pair sums by convexity. If h is even, the minimum is therefore ((1+v)/(1-v))^(h/2), v=Z/h. If h is odd, the remaining singleton has mass u, with (h-1)v+u=Z. The derivative of the logarithm with respect to the singleton mass is 1/(1-u)-1/(1-v^2), so the minimum is at u=v^2. The h=1 case simply has u=Z. In both cases the derivative of the minimized log G with respect to Z is 1/(1-v^2).

To maximize (1-a+Z)/G on 0<=Z<=a, the derivative of its logarithm is 1/(1-a+Z)-1/(1-v^2), positive exactly when Z+v^2<a. Thus the maximum is attained at Z=a-v^2 and gives the stated formulas. If the total actual overlap is b<a, one can restrict Z<=b and instead maximize at min(b,a-v^2) with the fixed-Z minimizing formulas. This includes b=0, when the ratio is at least a.

For strict improvement over the exponential factor, a pair factor with masses z,z' has logarithm at least arctanh(z)+arctanh(z'), by (1-zz')^2>=(1-z^2)(1-z'^2); a singleton has -log(1-z)>=arctanh(z). For Z>0 the sum of arctanh terms strictly exceeds Z. For Z=0, 1-a<exp(-a) if a>0. Compactness of the maximizing scalar interval gives the strict finite-neighbor improvement. The even/odd formulas follow solely from the old charge relaxation, not from numerical optimization.

## 3. Exact single-row deletion charge in terms of dimers

Let G-v mean the induced full-row subfamily, i.e. incident shared colors at other vertices become private. For a full minimal cover T of G, denote the eligible set by E(T). If v belongs to a dimer vi, write i for its partner. Then

    W(G-v)-W(G)
      = sum_{T: v belongs to a dimer vi} w(T)
            [y_i+sum_{c in E(T) except v,i} x_ic].     (5)

Proof: the one-row extension loss with a=1 consists of old covers avoiding v's incident colors, with a charged noneligible row i and factor x_vi. Replace the unique selected color at i by vi. If it was private, this simply replaces a monomer by the dimer. If i was a leaf of a multileaf star, deleting its edge leaves the old center eligible and adding vi forms a separate dimer. Conversely, from a full cover with dimer vi, delete that edge and v, and attach i privately or as a leaf to any eligible c in the remaining forest. These are precisely the old charged covers, uniquely for each choice; all weights agree after multiplying by the removed private/edge mass. This proves (5).

This identity is useful for Gibbs-weighted analysis of deletion losses. In particular it isolates dimers, rather than all noneligible rows, in the full cover distribution.

## 4. A rigorous obstruction to any universal two-row deletion induction

The tempting assertion that every odd pair-supported core has a pair u,v such that W(G)>=p W(G-{u,v}), where p=1-exp(-1), is false, even for complete factor-critical graphs. Take n=201 and s=n-1=200, with one distinct color on every unordered vertex pair and no private colors. Every row has size s. For any m retained rows all internal edge masses equal 1/(n-1), and private mass equals (n-m)/(n-1).

The exact scaled partition function F_k for a k-subset with those fixed masses, scaled by (n-1)^k, obeys

    F_0=1,
    F_k=(n-m)F_(k-1)+(n-1) sum_{j=2}^k binom(k-1,j-1) a_j F_(k-j),
    a_2=1, a_j=j for j>=3.

This partitions by the star component of a distinguished vertex. In a j-vertex block j>=3 there are j possible centers, whereas a dimer has a unique edge. Thus

    W_n/W_(n-2) = F_n(m=n) / ((n-1)^2 F_(n-2)(m=n-2)).

The companion [exact integer checker](../sims/pair-delete-complete-agent45.py) proves for n=201 that this ratio is less than 632/1000 (its decimal value is about 0.63181127). Also p>632/1000, since e>=sum_{j=0}^6 1/j! = 1957/720 >125/46. Symmetry makes every choice of deleted pair have this same ratio. Therefore no universal pair-deletion lemma of the proposed kind can prove the conjecture by induction. This is **not** a counterexample to the absolute deficit conjecture itself; indeed the complete family's actual W is considerably above its target.

## Scope

Equations (1)–(5) are independent analytic results and a finite exact obstruction, not claims about the still-open universal pair-supported problem. The [nine-row certificate](pair-core-nine-agent45.md) already handles pair-supported deficit <=4. These new tools give weight-sensitive decomposition and finite-neighbor bounds without a four-cycle restriction, and identify a specific invalid induction route. Independent mathematical review and scoped novelty/priority remain pending; no verified-problem count change.


### Concurrent independent refinement
Agent9 subsequently proved the sharp two-neighbor extension factor 2/3 (attained by C4) in [two-neighbor-and-dimer-agent9.md](two-neighbor-and-dimer-agent9.md), improving our general charge-relaxation value 4√2−5 for h=2. The full-row edge product lower bound is also independently derived there by an exact differential identity. Our arbitrary-h charge bound and subnormalized incremental merge proof remain applicable as stated.
