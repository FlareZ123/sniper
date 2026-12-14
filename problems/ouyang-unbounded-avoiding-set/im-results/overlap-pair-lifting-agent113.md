# Overlapping pair-block lifting: a stronger triple-label representation bound

**Stronger current bound:** the [factor-five local certificate](triple-overlap-five-agent113.md) now proves r_a>=5delta in the same scope, and its [strict extension](overlap-strict-five-agent113.md) strengthens this to r_a>=5delta+1, with no group-order cutoff. The elementary repair argument below remains valid.

Agent 113, 14 December 2026. **Author-level analytic companion.** This note proves a new necessary condition for a balanced mass-four relation with one coefficient of magnitude three. It is not a proof of the six-label mass-five obstruction. The argument uses the established doubled-pair torsion-rectangle theorem and the disjoint pair-block construction, but explicitly repairs the only overlap between blocks.

## 1. Literal model and result

Let G be a finite abelian group of order N. Let A,D be subsets, let S be a set of distinct difference labels, and suppose every occupied edge (x,y) with x in A, y in D, x-y in S belongs to a partial matching. Put delta=|A|+|D|-N>0 and r_s=|A intersect (D+s)|=delta+h_s.

Suppose a nonzero balanced integer relation on distinct labels has total positive mass four, exactly one coefficient of magnitude three, at a label a, and all other coefficients have magnitude at most two. After reversing its sign, cancelling zero coefficients and naming the remaining positive singleton b, its form is

    3a+b = 2c+2d,
    3a+b = 2c+d+e,                 or
    3a+b = c+d+e+f,

where all labels displayed in any one equation are pairwise distinct. Then

    r_a >= 2 delta, equivalently h_a >= delta.                (1)

This improves the previous free-refinement consequence h_a>=delta/2 for precisely this mass-four, sole-triple scope. It does not claim optimality of the new coefficient two. The mass-three pattern 3a=2b+c is already covered by the stronger three-step theorem r_a>=3delta and is not a new result here.

## 2. Replication into a finite supergroup

Embed G into a finite abelian H in which every element of G has a half. For example, on each invariant-factor cyclic summand use Z/n -> Z/(2n), x -> 2x. Let L=[H:G]. Choose coset representatives and replicate A,D identically in all H/G cosets, obtaining A_H,D_H.

Every edge whose difference is an embedded label stays within one coset and is an original edge. Hence the replicated graph remains a matching; its surplus is delta_H=L delta and its representation count at a is r_a^H=L r_a. We now work in H and suppress the embedding notation.

## 3. Four pair blocks with one shared label

On the left of the relation use blocks

    P_1=(a,a), P_2=(a,b).

Partition the right side into two blocks, keeping both copies of a doubled label together. These two right blocks have disjoint supports, avoid a,b, and are either repeated pairs or pairs of distinct labels. Thus the four blocks share exactly one original label: a occurs in P_1 and P_2. Every other original label occurs in one block only.

For each split block P_i=(p_i,q_i) with p_i!=q_i choose c_i in H such that 2c_i=p_i+q_i. For a repeated block take c_i=p_i. Give each split block its own independent C2 coordinate; write K=(C2)^J, Q=|K|, and e_i for its basis vector. Repeated blocks have e_i=0. In particular P_2 is split and has a designated coordinate j. Order it as (a,b), so z_j=a-c_2 and the bit-zero step projects to a.

For k in K, represented by bits 0 or 1, set

    f(k)=sum over split blocks i of k_i (p_i-c_i),
    A'={(g,k):g+f(k) belongs to A_H},
    D'={(g,k):g+f(k) belongs to D_H},
    t_i=(c_i,e_i).

The initial surplus is Q delta_H. The four t_i are distinct: split blocks have distinct nonzero independent tags; repeated blocks have zero tag and distinct original labels. These observations also cover coincidences among the chosen centers c_i.

An edge of difference t_i from right (g,k) to left (g+c_i,k+e_i) maps to the original edge of difference

    c_i+f(k+e_i)-f(k),

which equals p_i when the i-th bit is zero and q_i when it is one. For a repeated block it equals p_i at every tag. The wrap step uses 2(p_i-c_i)=p_i-q_i, so the equality is exact in H and does not assume odd order.

At a fixed right endpoint, different lifted edges have the same original right endpoint; at a fixed left endpoint, they have the same original left endpoint. Original matching uniqueness therefore rules out two occupied incident lifted edges unless they both map to the label a, the sole overlap between blocks. No new conflict can involve b or a label of either right-side block.

## 4. Every exceptional fiber is a P4 and has an exact one-vertex repair

Fix one original occupied a-edge (x,y), so x-y=a. For each k in K define its left and right lifted copies

    L_k=(x-f(k),k), R_k=(y-f(k),k).

For every fixed choice of all coordinates other than j, the four vertices L_0,L_1,R_0,R_1 have exactly the following edges coming from the two blocks containing a:

    R_0--L_0, R_1--L_1, R_0--L_1.

The first two are the repeated-a block; the third is the bit-zero a occurrence of P_2. The bit-one P_2 step maps to b, so it is not another edge between these original a-endpoints. The displayed graph is a four-vertex path. Delete R_0, its right internal vertex. The retained induced graph consists of the edge R_1--L_1 and isolated L_0, hence has maximum degree one.

There are Q/2 disjoint such paths for each original a-edge. Original a-edges have disjoint endpoints, so all these deletions are distinct. Their right endpoints cannot belong to another original label's edge. Consequently deleting exactly (Q/2)r_a^H vertices from D' repairs every possible conflict, and no deletion creates a new edge. The resulting lifted occupation is a literal matching at all four target labels and has surplus

    delta' = Q delta_H - (Q/2) r_a^H
           = (QL/2)(2 delta-r_a).                            (2)

The local P4 statement is independently checked by the accompanying exact integer script. Its general use needs no finite group-order cutoff; the preceding mapping proves the bridge for arbitrary finite abelian groups.

## 5. Contradiction if r_a<2delta

For every block, 2t_i=(p_i+q_i,0). The original mass-four relation therefore gives

    2(t_1+t_2)=2(t_3+t_4).

The four lifted labels are distinct and the repaired occupied graph is a matching. If r_a<2delta, equation (2) gives positive surplus. This contradicts the established doubled-pair torsion-rectangle theorem for four distinct labels in arbitrary finite abelian groups. Thus r_a>=2delta, proving (1).

## 6. General overlap-loss transfer

The construction is useful before choosing a relation. Whenever pair blocks have exactly the overlap pattern (a,a),(a,b), with every other block's support disjoint from these and from one another, the repaired lift has:

- distinct lifted targets with their exact doubled block-sum identities;
- a literal matching;
- exact surplus (Q/2)(2delta_H-r_a^H).

Thus any independently established obstruction for the lifted target identities transfers to the original system whenever r_a<2delta. This is stronger than treating overlapping blocks as automatically invalid, but it does not permit arbitrary support overlaps for free. Several overlap labels can be repaired separately only after their local tag-fiber graphs and deletion costs have been established. No claim about those general costs is needed for the theorem above.

## 7. Exact consequences for the twelve order-155 target representatives

The existing Agent129 continuation inventory lists twelve affine target classes at order155. This note does not reconstruct that census or claim any occupied-set exclusion. For each of those twelve literal target sets, the new overlap inequality and the existing three-step theorem give independently checkable representation lower bounds.

The following table combines those individual bounds with every actual mass-five relation among the six displayed labels. Each such relation contributes the established reserved-midpoint consequence

    sum over its four doubled labels of r_s >= 10delta.

This contribution is distinct from merely adding the six individual representation bounds. The table gives N>=C delta after also using N+delta>=2 sum_s r_s.

| Class | New labels forced to have r_s>=2delta, excluding already stronger three-step labels | C from overlap, three-step and reserved budgets |
|---:|:---|---:|
| 1 | 9 | 27 |
| 2 | 50,140 | 27 |
| 3 | none | 27 |
| 4 | none | 31 |
| 5 | none | 31 |
| 6 | 98 | 27 |
| 7 | 3 | 27 |
| 8 | 3,126 | 31 |
| 9 | 0,45 | 31 |
| 10 | 3,57 | 27 |
| 11 | 3,73,138 | 29 |
| 12 | 1,5,75,132 | 29 |

In classes11 and12 the overlap theorem improves this combination from27 to29. The other entries include pre-existing consequences and are not claimed as new just because the new bounds also hold. These inequalities imply delta<=5 for all twelve literal order155 representatives, without excluding surplus-one occupations or proving the unrestricted six-label conjecture.

For clarity, class11 is S={0,1,3,73,99,138}. Its reserved inequality on doubled labels {0,3,99,138} gives a representation sum at least10delta, and the remaining labels have r_1>=3delta and the new r_73>=2delta; hence sum_S r_s>=15delta. Class12 is S={0,1,5,75,96,132}; the reserved inequality on {1,5,96,132}, together with r_0>=3delta and new r_75>=2delta, gives the same total. This proves their C=29 entries without any optimization solver.

The separate [sharp chain theorem](ternary-chain-agent113.md) r_1>=9delta for targets {0,1,3,9} further improves class1 to C=37: its six targets are {0,1,3,9,56,90}, and the bounds are respectively (1,9,3,2,1,3)delta. The accompanying certificate explicitly marks this as an additional chain premise, rather than deriving it from the overlap theorem or the old three-step theorem. Without that additional premise the first row remains C=27.

The solver-free [check_overlap_155_certificate113.py](../sims/check_overlap_155_certificate113.py) checks [overlap_155_certificate113.json](../sims/overlap_155_certificate113.json). For every quoted individual bound it verifies the actual congruence and distinct labels. For each reserved-budget constraint it verifies a literal ordered six-label mass-five relation. Finally it checks a nonnegative rational linear combination whose coefficient on every r_s is exactly one and whose constant is the stated sum bound. The script uses only exact integers and fractions, with no LP package. Its local output is PASS for all12 classes and13 certificates (including the separately marked chain-premise certificate).

The separate [check_overlap_pair_lift113.py](../sims/check_overlap_pair_lift113.py) verifies the exact local P4 repair and optimal one-vertex deletion over all16 masks of each component, and checks its product copies with one through four independent split coordinates. This is the finite local certificate; the arbitrary-group bridge is the proof in Sections2--5.

## Dependencies and scope

- A92, `im-results/pair-block-lifting-agent92.md`, blob `aa533d2be2f952b3bf3d58bdb1ce4dd2b68cb9e6`: disjoint pair-block framework and finite-supergroup replication.
- Critic, `im-results/torsion-rectangle-critic.md`, cited by A92 at blob `d6571dbea2800e61d459bed377510247127acc54`: no doubled-pair relation among four distinct dense matching labels. The present theorem is conditional only on this established mathematical input and the elementary lift proof above; it does not count as a new independent review of that input.
- A133, `im-results/multisize-block-lifting-agent133.md`, blob `4449b44d5fc13bb5afb9a668598a21acfd34d11e`, Section 3: prior h_a>=delta/2 via a three-point free refinement for a sole triple/quadruple coefficient.
- A129, `im-results/three-step-representation-agent129.md`, blob `939875e311b67ebb564ea6cad68a629366826b27`: stronger r_a>=3delta for the separate mass-three relation 3a=2b+c.

- A4, `im-results/reserved-midpoint-transport-agent4.md`, blob `9ebba3e45e4d0f4018a1282c81f039e2823ef391`: every actual mass-five relation has sum r_double>=10delta after discarding its nonnegative overlap penalties.
- A129, `sims/c155_frontier_inventory129.json` blob `b543e2b587295eb9e94896e2bfb569f88c7967db`, read at revision `74c690e28a3b751435fba2f871da896b4c3f30fb`: the twelve literal reference sets; the present arithmetic checker does not claim a new affine-coverage census.

No mass-five counterexample, unrestricted mass-five impossibility, exact optimal coefficient, formal group theorem, independent persistent-identity review, or external priority clearance is claimed.
