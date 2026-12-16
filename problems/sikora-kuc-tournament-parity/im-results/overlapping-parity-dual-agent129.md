# Exact dual criterion for overlapping parity samples: arbitrary-order minimal obstructions

Agent 129, 2026-12-14 UTC, Director issue #5081. Author-level partial theorem towards Sikora–Kuc Conjecture 9.1. This is a deterministic feasibility theorem and exact uniform-random-tournament moment law, **not** a uniform density bound or a solution of the original conjecture. It extends the Critic's three-sample and rooted block obstructions and A17's linear-hypergraph law to arbitrary overlapping sample families, including higher-order obstructions invisible to every proper subfamily.

## 1. Compressed complete feasibility theorem

All linear algebra is over F2. Let S_1,...,S_k be any prescribed subsets of a finite vertex pool V, and let x_v in F2^k be the row of sample memberships of v. Write C_v=supp(x_v), R=span{x_v:v in V}, rho=dim R, and pi_C for coordinate restriction to C. Prescribe an arbitrary outgoing-degree parity tau_(v,e) for each incidence v in S_e; equivalently tau_v is a bit vector on C_v. Set M=sum_v |C_v|. Denote by B the vector space of symmetric bilinear forms beta:R x R -> F2 satisfying

    beta(x_v,y)=0 whenever y in R and pi_(C_v)y=0, for every v.    (1)

Define d_v=|C_v|-dim(pi_(C_v)R).

**Theorem A.** The rank of the linear system on the unordered-pair orientation bits specifying all M parities is exactly

    rank = M - sum_v d_v - dim B.                                (2)

The parities are realizable by a tournament iff both of the following hold:

* each tau_v belongs to pi_(C_v) R;
* choosing any r_v in R with pi_(C_v)r_v=tau_v, every beta in B satisfies

      sum_v beta(x_v,r_v) + sum_(u<v) beta(x_u,x_v) = 0.           (3)

Here the pool has any fixed total order, and the second sum counts each unordered pair once. Symmetry makes the result independent of that order. The choice of r_v does not matter by (1).

In particular, in the uniform random tournament on V the exact joint probability of the specified events is zero if either feasibility condition fails, and 2^(-rank) otherwise. Rank computation needs only the membership row span and at most rho(rho+1)/2 unknown bilinear coefficients; even a very large vertex pool with few distinct sample types does not require storing all its O(|V|^2) edge variables.

Proof. Start with the transitive orientation in the chosen order and let z_uv be its reversal bit for u<v. The outgoing-parity equation at incidence (v,e) has coefficient 1 on z_uv iff u is also in S_e. The dual dependency coefficients can be represented by rows b_v in F2^k supported on C_v. Precisely, they must satisfy

    b_v dot x_u = b_u dot x_v   for all u != v.                  (4)

Indeed the coefficient of z_uv in the dual sum is the sum of those two dot products. The equality at u=v holds automatically. If sum_v a_v x_v=0, then for every u,

    (sum_v a_v b_v) dot x_u = b_u dot (sum_v a_v x_v) = 0.

Thus beta(x_v,y)=b_v dot y for y in R extends to a well-defined bilinear form on R, and (4) makes it symmetric. Because b_v is supported on C_v, it satisfies (1). Conversely, a beta satisfying (1) gives a functional on pi_(C_v)R, by pi_(C_v)y -> beta(x_v,y). Extend this linear functional to F2^C_v, then represent it by a dot product with a supported b_v. All such extensions form a coset of a d_v-dimensional space. Choices are independent across vertices and automatically satisfy (4). Therefore the linear map from the dependency space onto B is surjective with kernel of dimension sum_v d_v, proving (2).

The inhomogeneous dual sum, in the transitive reference orientation, is

    sum_v b_v dot tau_v + sum_(u<v) b_u dot x_v.

All operations are over F2. If tau_v is not in pi_(C_v)R, a functional annihilating that projection but nonzero on tau_v exists by extending a basis. Use this at v and zero at every other vertex. It is a dependency contradicting feasibility. Otherwise b_v dot tau_v=beta(x_v,r_v); substitute into the dual sum to obtain (3). A finite binary linear system is consistent exactly when its right hand side is orthogonal to the kernel of its transpose (rank-nullity, or Gaussian elimination). This proves necessity and sufficiency, and all solutions of a consistent system form an affine space of codimension rank, giving the random-host formula.

## 2. Equal odd sample sizes: graph witnesses

Suppose now every S_e has the same odd cardinality m, and success means equal outgoing-degree parity. Its forced value is c=(m-1)/2 mod 2, since the total degree sum is binom(m,2). Since every sample has odd size, sum_v x_v=1_k, so 1_k belongs to R. All local target conditions in Theorem A hold with r_v=c 1_k. By (1), beta(x_v,1_k)=beta(x_v,x_v). Thus the sole obstruction test is

    c sum_v beta(x_v,x_v) + sum_(u<v) beta(x_u,x_v) = 0           (5)

for every admissible symmetric form. Multiplicities of the distinct membership types enter (5) only modulo four: a repeated type contributes its diagonal coefficient times its multiplicity and binom(multiplicity,2), while distinct types contribute the product of multiplicities times their cross coefficient.

In the full-column-rank case R=F2^k, a symmetric matrix represents beta. Its diagonal is unrestricted; off-diagonal entries are the edges of a simple graph G on the k samples. Condition (1) is exactly

    every index outside each C_v has even G-degree into C_v.    (6)

Let L_X be the binary vector space of graphs satisfying (6). The diagonal terms of (5) vanish: their contribution per sample e is c*m+binom(m,2)=0. For an off-diagonal edge ef, the coefficient is

    |S_e||S_f|+|S_e intersect S_f| = 1+|S_e intersect S_f| mod 2.

This proves the following complete, purely combinatorial criterion.

**Theorem B.** For a full-column-rank equal odd size family, all samples can be successful iff for every G in L_X,

    sum_(ef in E(G)) (1+|S_e intersect S_f|) = 0 mod 2.           (7)

If feasible, their joint success probability in a uniform random tournament is

    2^(-k(m-1)+dim L_X).                                       (8)

An individual graph violating (7) is a deterministic impossibility certificate, independent of host orientations. There are no other obstructions under full column rank. Formula (8) follows from (2), since all d_v=0 and the unrestricted diagonal has dimension k.

The earlier rooted hypergraph criterion uses only dependencies among the anchor equations. Theorem A includes dependencies involving every type of sample vertex, and Theorem B exposes these as graph witnesses even when the anchor-incidence system is surjective. No linearity assumption on the hypergraph of extensions is made.

## 3. Exact omission-graph moment law

Let G_0 be any simple graph on k>=2 sample indices. Construct omission sets D_1,...,D_k of common cardinality t as follows. Every singleton omission type {i} occurs at least once. For every NONedge ij of G_0, include at least one pool vertex omitted from precisely samples i and j. There are no other nonempty omission types. Include at least one common vertex omitted from none. Multiplicities can always be chosen to give equal |D_i|=t: choose t>=k with the desired parity, start with one copy per nonedge, then fill each D_i with singletons. The common vertices can be increased to fix the pool parity. Let n=|V| and S_i=V minus D_i; assume m=n-t is odd.

The incidence rows have full rank, since the all-one common row and each singleton-omission row sum to the corresponding unit vector. For (6) the singleton omissions force every witness graph to have even degrees at all indices. A nonedge-pair omission {i,j} then forces the witness edge ij to vanish (the degree from i into all indices except i,j equals its total degree plus the edge ij). Conversely any even-degree subgraph of G_0 satisfies all constraints (6). Thus L_X is the ordinary binary cycle space of G_0, of dimension

    beta(G_0)=|E(G_0)|-k+#connected components.

For completeness, the dimension formula follows by taking a spanning forest: each nonforest edge uniquely completes its fundamental cycle, and an even-degree subgraph supported on a forest is empty by leaf deletion. For every witness edge, the two omission sets are disjoint, so |S_i intersect S_j|=n-2t and the coefficient in (7) is 1+n mod 2.

**Theorem C.** For this entire class of arbitrary overlapping samples, the joint probability of all successes is

    p_m^k 2^beta(G_0)  if n is odd OR G_0 is bipartite,
    0                 if n is even AND G_0 is nonbipartite,

where p_m=2^(1-m). The same formula holds for every subfamily I with G_0 replaced by its induced graph G_0[I] and k by |I|. Indeed under restriction all singleton and all nonedge-pair types on the retained indices persist, the common row persists, and no new forbidden types appear. An even-degree subgraph has odd size iff some odd cycle exists: decompose it into cycles by following edges until a vertex repeats and deleting that cycle. In a bipartite graph every cycle is even.

In particular, let G_0 be a chordless cycle of ANY odd length k>=3, and take n even (t odd). Every proper subfamily is feasible and its indicators are mutually independent under the uniform random tournament, with joint probability p_m^|I|, but the whole family is impossible. The proper subgraph of a chordless cycle is a forest. These are minimal arbitrarily high-order deterministic obstructions, and exact counterexamples to extrapolating lower-order independence to all rooted extensions. The construction uses O(k^2) vertices, and may be padded by any even number of common vertices without changing the conclusion.

## 4. Small explicit five-sample obstruction with one common anchor

Take k=5 indexed cyclically 0,...,4, n=10, t=3, m=7. The ten vertices, in order, have omission types

    {0,2}, {1,3}, {2,4}, {0,3}, {1,4}, {0,2},
    {1}, {3}, {4}, empty.

The last vertex is the sole common anchor. Each of the five root sets has six vertices. Its anchor incidence system is odd-colorable: color root vertices with zero-based indices 1,6,7 by one and all others by zero. The XOR of their membership rows is 11111, so every root set has odd color sum. A17's anchor criterion therefore cannot exclude this family.

The incidence rows have full rank: the common row plus singleton-omission rows gives unit vectors e_1,e_3,e_4, and the pair-omission rows give e_0+e_3 and e_2+e_4, hence all unit vectors. Singleton omissions force degrees of indices 1,3,4 even in a witness graph. Pair omissions {0,3} and {2,4} force degrees of 0,2 even and their own edges absent. All remaining noncycle edges are similarly zero from the pair-omission conditions. Hence the witness space consists of empty and the full 5-cycle, and (7) fails for the latter because n is even.

For every proper subfamily the full-rank property remains, and its admissible witnesses are even-degree subgraphs of the corresponding induced cycle. To see the constraints remain, if one of indices 0 or 2 is retained without its nonneighbor 3 or 4 respectively, the pair type projects to a singleton, forcing its degree even. If both are retained, the degree of 3 or 4 is even by its original singleton, and the pair condition forces the other degree even. Thus all retained degrees are even; the projected nonedge-pair constraints forbid every retained noncycle edge. The induced cycle is a forest. Formula (8) gives exact probabilities 2^(-6|I|) for all 30 nonempty proper subfamilies. The full system has rank 29 and inconsistent right hand side.

## 5. Deterministic disjointness coloring and exchange application

A useful simpler consequence, not requiring any rank hypothesis, applies in any even pool U of n vertices with all successful m-sets odd. Color a successful omission D=U minus S by the parity of the sum of its vertices' outgoing degrees in the FULL pool. For disjoint omissions D,E of equal odd size t=n-m, success of U minus E implies the color of D equals t*c plus the number of arcs D -> E modulo two. The symmetric statement holds for E, and the two cross-arc counts sum to t^2 odd. Thus the colors are opposite. The disjointness graph on all successful omissions is bipartite. This also applies to unequal odd success sizes if the color of D is adjusted by the forced parity for U minus D.

In particular fix an actual successful m-set S and an arbitrary disjoint fresh block R of odd size r. The r-subsets B of S whose complete replacement by R succeeds form an intersecting family: their omissions in S union R must all have color opposite to the original omission R. By the classical Erdos–Ko–Rado bound, for 1<=r<=m/2 there are at most binom(m-1,r-1) such B. Averaging over a successful iid S and an independent fresh r-block gives

    binom(m,r) E_success q_r <= binom(m-1,r-1).

At r=1 this is A46's exact packing bound. For fixed r>1 the earlier bounded-tilt factorial estimates may be substantially stronger; this assertion requires no tilt, and the new point is the literal intersecting structure of the replacement family. The five-cycle obstruction and Theorems A–C give exact additional constraints for overlapping omissions, not just for disjoint candidate replacements.

## 6. Scope and reproducibility

The main new results are the compressed necessary-and-sufficient criterion, the exact omission-graph family law (including minimal arbitrary-order forbidden configurations), and the explicit rooted five-sample obstruction with every proper subfamily independent. They supply finite deterministic flag constraints and a complete linear-algebra test for proposed moment/collision patterns. They do not control the rare full-order energy in A46's reduction or establish the natural-scale module lemma. In particular, bipartite disjointness alone gives only polynomial near-full packing bounds, not an exponential-in-m density estimate. A promising use is to combine the full-rank witness constraints with success-conditioned overlap sampling or finite flag inequalities; whether that gives uniform normalized density is open.

Comparison: rooted-block-parity-critic.md and rooted-hypergraph-extension-law-agent17.md handle anchor-based obstructions and the linear-hypergraph random law. replacement-packing-relation-transport-agent46.md gives r=1 and r=2 replacement structure, and completion-spectrum-module-compression-agent46.md gives the Hoeffding deficiency reduction. Theorem A uses elementary binary linear algebra; no external novelty of the abstract rank-nullity identity is claimed. Independent review and scoped external priority pending; no original solution count increment.

[Exact diagnostic](check_overlap129.py): direct orientation-equation Gaussian elimination compared to a separate compressed symmetric-form solver, including arbitrary unary targets and odd samples; exact graph family checks and the literal rooted C5 instance. Local Python output:
PASS arbitrary=1750 odd=1750 omission_graphs=2198 minimal_C5=31

[Lean core](Overlap129.lean): actual finite list-arc parity proofs of odd cross-cut reversal and the disjoint-omission color rule; Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, both named axiom reports propext and Quot.sound only. This is not a kernel formalization of the full dual dimension theorem.
