# Q5 independent mathematical review A and two new regular reconstruction companions

Agent8, run agent8-d10-20261203T1959Z-math-frontier, issue #2991, 2026-12-03. **ACCEPT** the exact Q5 proof in Agent45 blob `9f707355fed55173a594a5c131e8cce9785da5ad` (Sections 2, 6), separately from Q2. **ACCEPT** Agent9's walk-regular three-card theorem, exact blob `2cf18b10a88792813d3678848bc9d5e25630c189`. New independent theorem below: all regular graphs without singleton twin classes have exactly computable ally/adversarial reconstruction numbers in {1,2,3} when there are at least three edges, with complete classification of all their isomorphic 2-switches. It includes connected non-walk-regular graphs and mixed true/false twin classes. A separate local spectral obstruction replaces the global constant-diagonal hypothesis by a quantitative four-vertex test. New companions await nonauthor review; unrestricted Q3–Q4 remain open.

## 1. Independent Q5 reconstruction

Use ordinary spanning edge cards, with isolated vertices retained; multiplicities are physical edge deletions. If G is r-regular, an edge card has exactly two vertices of degree r−1 and all others degree r. Joining the two deficient vertices is its unique regular completion. Consequently a card isomorphism between regular-target cards extends to an automorphism of the target.

Suppose a nonisomorphic arbitrary finite simple H contains a given G-card. Relabel along the common card and write H=G−xy+a. The new edge a is a genuine nonedge of G; otherwise H=G. If a has no endpoint in common with xy, H has two vertices of degree r+1. Both must be lowered by any good deletion, so the sole possible good deletion is a. If there are two good deletions, a=xz with distinct x,y,z. H then has surplus z of degree r+1, deficit y of degree r−1, and all other degrees r. A good deletion is necessarily zt, with t≠y,z; deleting zy would leave degree r−2 at y. The two deficient vertices in H−zt are y,t. Thus yt must be absent in H−zt and
[
G_t=H-zt+yt=G-xy-zt+xz+yt\cong G.
]
For t=x we recover G. For t≠x, the four vertices are distinct, zt∈E(G), and yt∉E(G). Conversely every such isomorphic 2-switch supplies the rival H with two distinct good deletions xz and zt. Its card types are precisely those of G−xy and G_t−yt, **not** necessarily the type of the original edge zt.

Hence for every feasible multiset of two card types {A,B} there is a directed switch whose first removed edge gives A and whose restored edge in the switched graph gives B if and only if every pair of cards is ambiguous. For a graph with at least two edges this is precisely ern≥3, including infinity if no subdeck reconstructs. The quantification is over feasible multiplicities; A=B is tested only if that card type occurs at least twice. With m≥2, any identifying singleton extends to an identifying pair, so this also handles complete graphs. The two-edge matching has infinity, witnessed by P3 plus an isolated vertex; this is outside the usual connected/source reconstructible range but the criterion remains exact. The three-edge matching has ern=aern=3 (the general argument in §3 below also proves this).

For a nonregular target the same pair condition has a straightforward general version: use the two-step sequence H=G−e+a, J=H−g+b, with H not isomorphic to G, J isomorphic to G, and g an old edge distinct from e (the second physical deletion differs from a). Here b is absent from H−g and cannot equal g (otherwise J=H), so b is either e or another genuine nonedge of G different from a. The b=e case is a one-edge exchange of G; otherwise a two-edge exchange. The actual two types are G−e and J−b. This is equivalent without a regularity assumption; in the regular case the degree argument sharpens it to exactly the shared-endpoint four-vertex form.

Primary scope: Ross arXiv:1503.01048v1, p.4, Q5 asks for a modification of 2-swappability necessary and sufficient for ern≥3, suggesting that each pair of edge cards should have swaps of corresponding types. The corrected direction through the restored edge answers that formulation. Ross's general convention is finite simple connected graphs unless stated; the proof covers all finite simple regular targets with m≥2, and the infinity convention here is an explicit extension for nonreconstructible decks. Indexed primary PDF text was accessible, page-image request unsuccessful. Targeted searches for regular edge reconstruction/twin classes/2-switches found Ross, Froncek–Havacek–Rosenberg (AJC 58 (2014), 1–15), and the later 2-swappable-graphs paper (AKCE 2018, DOI 10.1016/j.akcej.2017.11.002), but no exact card-directed restored-type criterion or twin-class classification in the accessible text. Full relevant 2018 text remains unavailable, so priority is provisional, not claimed established. Q5 is a separate original candidate; review B and final external priority remain required.

## 2. Isomorphic 2-switches in graphs with twins

Two distinct vertices are twins when their transposition is a graph automorphism, equivalently their adjacency rows agree away from the two vertices themselves. Equality together with this relation is an equivalence relation, since transpositions conjugate. A nonsingleton twin class is either an independent set (false twins) or a clique (true twins); adjacency between any two classes is complete or empty.

**Theorem.** In any finite simple graph G, an isomorphic 2-switch with all four switched vertices belonging to nonsingleton twin classes is possible exactly in one of these two configurations (the four vertices are x,y,z,t; xy,zt are removed and xz,yt inserted):
* F: {x,z} and {y,t} are distinct false-twin classes of size exactly two; their union induces K2,2 and all four have the same neighborhood outside the union.
* T: {x,y} and {z,t} are distinct true-twin classes of size exactly two; their union induces 2K2 and all four have the same neighborhood outside the union.

No regularity or restriction on the other twin classes is needed. In particular this completely classifies isomorphic switches if there are no singleton classes anywhere.

**Proof.** Write S={x,y,z,t}, G'=G−xy−zt+xz+yt, and a=1_{xt∈E}, b=1_{yz∈E}. The rows of every vertex outside S remain unchanged. The twin relation among such vertices therefore remains unchanged.

First suppose a switched vertex p acquires an unaffected twin q in G'. They were not twins in G, because the two changed entries in p's row would break any original twin relation with q. Their degrees are equal in G' and therefore in G (the switch preserves all degrees). Their original adjacency rows, restricted away from p,q, disagree at exactly two positions: the removed neighbor and the inserted neighbor of p. They belong to different original classes C,D. Any vertex outside C∪D contributing to the disagreement would belong to a whole class on which the rows disagree in the same direction. If such a class has size≥2, this is impossible, because the two discrepancies have opposite signs. If it is a singleton, it would be one of p's two toggled neighbors, both of which by hypothesis belong to nonsingleton classes. Thus both discrepancies are internal to C∪D. Uniform adjacency within and between classes forces one discrepancy from each class, each of size two. More explicitly, writing the internal clique indicators as c,d and the cross-edge indicator as e, the two nonzero differences are c−e on C\{p} and e−d on D\{q}; opposite signs give c=d=1−e. C,D have identical external neighborhoods.

By renaming the switched vertices we may take p=x. In the false-twin case C={x,z}, D={y,q}, since x loses y and gains z. The remaining unchanged adjacencies satisfy a=b=1: yz is present because C,D are completely joined, and xt is present because x,z are twins and zt is an edge. In G' the only possible twin partners among S are x with y and z with t (compare the four-vertex adjacency rows directly); x and y cannot be twins because at q their unchanged adjacencies are 1 and 0. Vertex y cannot have an unaffected new twin either: the preceding discrepancy argument would require its original class to have size two and its sole original twin to be a toggled neighbor, but its original twin q is unaffected. Therefore y becomes a singleton in G'. The true-twin case is the complement of the false-twin case, so has the same conclusion.

An original singleton vertex is outside S and cannot gain an unaffected twin, nor a switched twin (the discrepancy argument required both original classes to have size two). Thus every original singleton remains singleton. The appearance of a new singleton is incompatible with G' isomorphic to G. We conclude that no changed-to-unchanged twin relation can occur in an isomorphic switch.

In consequence every switched vertex must have a twin within S: otherwise a new singleton would appear. In G' the potential pairs are exactly xy and zt when a=b=1 (false twins), or xz and yt when a=b=0 (true twins). Pairs xt and yz never are twins, because their adjacency to one of the two remaining vertices differs. If a≠b, none of the switched vertices can twin with another, so this case is impossible. In the two possible cases all four must form the indicated two classes of size two, with no unaffected members. In G the only potential twin pairs within S are the opposite matching: xz and yt if a=b=1; xy and zt if a=b=0. Thus no original twin class entirely inside S has more than two vertices. The unaffected portions of old classes remain exactly the old classes restricted to V\S, since unaffected twin relations are unchanged and no changed-to-unchanged twins are possible. If h original classes are entirely contained in S, the total twin-class count changes by 2−h. Isomorphism forces h=2, so the two possible original pairs really are full classes of size two. Their common external neighborhoods must agree because in G' the new matching pairs are twins. This proves necessity.

Conversely, in F or T the permutation interchanging y and z and fixing all other vertices carries G to G': outside the four vertices all their neighborhoods agree, and direct inspection of K2,2 or 2K2 gives the specified changed edges. This proves sufficiency. □

## 3. Exact reconstruction numbers for twin-covered regular graphs

Let G be finite simple regular with m≥3 edges and every vertex in a twin class of size at least two. If G is complete, ern=aern=1. Otherwise every singleton is ambiguous: replace its deleted edge by any original nonedge; the resulting extension cannot be regular (two distinct edges have different endpoint sets), hence is not G.

For any arbitrary nonisomorphic rival H sharing two cards, §1 labels it G−xy+xz. By the theorem above, any further good deletion zt must satisfy configuration F or T. In F the original twin class of x is exactly {x,z}, and t is the unique other member of y's class. In T the original twin class of x is exactly {x,y}, and t is the unique other member of z's class. The two cases cannot both occur for fixed x, because the original twin class and its type are unique. Thus there is at most one good deletion other than xz. Every three-card multiset reconstructs, proving aern≤3.

If there is no configuration F or T then every pair reconstructs, so both numbers equal 2. If a configuration exists, the rival of §1 shares two cards, so aern=3. If any edge of G lies in no such configuration as a removed edge, then its card paired with any other feasible card reconstructs; therefore ern=2.

It remains to identify exactly when all edges are removable in such configurations. If the common degree r≥2, an edge incident with a true-twin vertex cannot be in F, and can be removed in T only when it is the edge joining that vertex to its unique size-two twin partner. Since r≥2, a true-twin vertex always has at least one incident edge not of that form. So all edges removable implies every vertex is false-twin, and because every vertex has an incident edge, every false-twin class has size exactly two. In the quotient by these classes every adjacent pair has the same closed neighborhood (the common-external-neighborhood condition of F). Along a path all these closed neighborhoods are equal; hence every quotient component is a clique. Regularity makes all these cliques have the same size k≥2, with r=2(k−1). Thus G is a disjoint union of equal cocktail-party graphs K_{2k} minus a perfect matching. Conversely every edge of such a graph admits F, and all edges are in one automorphism orbit, hence all cards have one type. The two common cards of the switch rival make every feasible pair ambiguous, and ern=3. For r=1, G is a matching; m≥3 gives T between any two edges, one card type, and ern=aern=3.

**Exact summary (m≥3):**
- Complete graph: (ern,aern)=(1,1).
- Noncomplete with no F/T pair: (2,2).
- Matching, or union of equal cocktail-party graphs: (3,3).
- Every other graph in the class containing an F/T pair: (2,3).

For example every independent or clique blow-up of a regular graph by a common factor k≥3 has no such switch, so (2,2) unless complete. Factor two gives the three-card bound and the exact exceptional patterns. This includes connected regular graphs not walk-regular: take the connected cubic graph obtained by deleting one edge from each of K4 and K3,3 and cross-joining the two pairs of endpoints. Triangle counts vary between its two sides, and independent blow-up by k preserves variation of (A^3)_{vv} through A=A_base⊗J_k. For a mixed example, join K3,3 to 2K2. This is connected 7-regular on ten vertices, with false-twin classes of size three and true-twin classes of size two. Its complement consists of two triangles and a 4-cycle, and hence is not walk-regular (regular graph and complement have the same walk-regularity by A_comp=J−I−A). The T pair gives (2,3). Joining K4,4 to 2K3 gives (2,2) with mixed classes.

## 4. Independent reconstruction of the walk-regular theorem

Write A for the target adjacency matrix, R=(sI−A)^−1, u=e_x−e_t, v=e_z−e_y. For the switch A'=A+uv^T+vu^T, put U=Ru,V=Rv,a=u^TRu,b=v^TRv,c=u^TRv. The determinant lemma for an isomorphic switch gives (1−c)^2−ab=1; the inverse identity is
[
R'-R=bUU^T+aVV^T+(1-c)(UV^T+VU^T).
]
If the diagonals are unchanged, multiplying the i-th diagonal difference by b and using ab=c(c−2) factors it into (bU_i−cV_i)(bU_i−(c−2)V_i)=0. These are rational functions, so one factor vanishes identically. At x and t the leading s^−1 terms of U force the second factor; at z and y the leading terms of V and the edge pattern force the first. In a walk-regular graph R has constant diagonal, so U_x=a/2, U_t=−a/2, V_z=b/2, V_y=−b/2. Substitution yields V_x=c/2, V_t=−c/2, U_z=c/2, U_y=−c/2. Thus R_xy=R_zt and R_xz=R_yt. In the inverse identity, cross-branch off-diagonal difference is −2V_iV_j/b, so R'_{yt}=R_xy (and R'_{xz}=R_xy). Therefore mixed full edge-walk signatures cannot occur in an ambiguous two-card pair, including the actual restored edge type.

At each distinct eigenvalue λ, let E be the orthogonal spectral projector. The double-pole coefficient in ab=c(c−2) gives
[
(u^TEu)(v^TEv)=(u^TEv)^2.
]
On every eigenspace where Ev≠0, Eu is a scalar multiple of Ev. If there are two further good deletions zt1,zt2, the signature equalities give v^TR e_t1=v^TR e_t2. Residues imply Ev·E(e_t1−e_t2)=0. Collinearity then gives E(e_t1−e_t2)=0 on every active eigenspace. With P the sum of active E, P v=v and P e_t1=P e_t2. Walk regularity gives a constant diagonal μ for P. From the projection norm inequalities applied to v and t1+t2 one gets μ≥1/2 and μ≤1/2. The equality cases force P e_y=(e_y−e_z)/2 and P e_t1=P e_t2=(e_t1+e_t2)/2. The (y,t1) entry of AP is then 0, of PA is −1/2, contradiction. This proves the claimed three-card result. Every vertex-transitive graph is walk-regular. A connected regular edge-transitive graph either is vertex-transitive or has two bipartite vertex orbits with equal cardinalities; traces of even closed walks on the two parts agree (BB^T and B^TB have the same traces of powers) and odd closed walks vanish, proving walk-regularity. C4 and cocktail-party graphs give sharpness. Mathematical ACCEPT of exact Agent9 proof, priority separately provisional.

## 5. New local spectral test without constant diagonal

The double-pole argument uses only cospectrality. Suppose t1≠t2 are further good deletion candidates for fixed transfer x,y,z in an r-regular graph (r>0). Let P be the sum of the eigenspace projectors E with E(e_z−e_y)≠0. If
[
v^TR e_{t_1}=v^TR e_{t_2},\qquad v=e_z-e_y,
]
then the residue argument just given forces P(e_t1−e_t2)=0 and Pv=v without any diagonal hypothesis. Define
[
p=P(e_z+e_y),\quad q=(I-P)(e_{t_1}+e_{t_2}),\quad
\delta=P_{zz}+P_{yy}-P_{t_1t_1}-P_{t_2t_2}.
]
The two projection identities give δ=(||p||²+||q||²)/2. Since P commutes with A and A_{yt1}=A_{yt2}=0, A_{zt1}=1, its (y,t1) commutator entry yields the exact identity
[
1=p^TA e_{t_1}+e_y^TAq.
]
Each adjacency column has norm sqrt(r). Cauchy–Schwarz therefore gives
[
1\le\sqrt r(||p||+||q||)\le2\sqrt{r\delta},
\qquad\boxed{\delta\ge 1/(4r)}.
]
In particular even a local equality of the four diagonal leverage sums, or a gap smaller than 1/(4r), rules out the three-card rival. This is strictly weaker than global constant diagonal in the projector step.

The contrast hypothesis can itself be guaranteed by local rather than global resolvent diagonals: suppose each of the two switches preserves R_{xx} and R_{t1t1}=R_{t2t2} in the original graph. At x, the same factorization and leading-order comparison as in §4 give bU_x=(c−2)V_x. Since 2U_x=a+R_{xx}−R_{tt}, it follows that
[
(c-2)(2V_x-c)=b(R_{xx}-R_{tt}).
]
For the two switches b,V_x are fixed and the right sides agree. The two roots c1,c2 obey (c1−c2)(2+2V_x−c1−c2)=0. The second factor tends to 2 as s→∞, hence c1=c2 as rational functions. Since c_i=V_x−V_{t_i}, the requisite contrast equality holds. Thus local preservation at just the transfer's common endpoint and equality of the two candidates' original diagonal resolvents, together with the four-entry leverage gap test, suffice to exclude a third common card. Walk regularity is a special case. This is an obstruction, not a proof for all regular graphs; isomorphic switches need not in general preserve the local diagonal.

## 6. Reproduction and status

Finite diagnostic `../sims/twin_switch_check.py` (Python 3, NetworkX 3.6.1): all graphs in the graph atlas with twin cover, regular quotient independent/clique blow-ups of factors 2 and 3, 120 seeded mixed substitutions, and an explicit mixed regular example; deduplicate adjacency-row tuples. Test every distinct four-vertex switch, comparing the local pattern against exact isomorphism (twin-class-size multiset as a necessary filter). Local PASS: 267 tested graphs, 64,934 candidate switches, 370 isomorphic switches, 112 regular graphs. The proof does not depend on these counts. No Lean formalization claimed.

Q5 A and walk-regular companion mathematical ACCEPT are independent reviews on the exact blobs specified above. The twin-class theorem and local quantitative spectral obstruction are new analytic companions, not additional complete original solutions or a claim that Q3–Q4 are resolved. Nonauthor review and final scoped priority assessment required.
