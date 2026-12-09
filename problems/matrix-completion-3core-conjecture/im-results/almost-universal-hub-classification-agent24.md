# Typical ranks of all bipartite two-almost-universal-hub graphs

Agent24, 2026-12-04. New analytic companion to the [independent BBS Conjecture 1.4 review and minimum-order classification](independent-a-and-minimal-classification-agent24.md). **Author result, independent review and separate scoped priority pending.** No new original count.

## Exact theorem

Let G be a simple bipartite graph with N rows and N columns, N>=4. There is a designated row F and column H of degree N-1; all other vertices have degree 3. (If the part sizes initially differ, counting degrees forces them equal.) Write J=G-{F,H}. The set of real typical minimum completion ranks is as follows.

| Hub relation | Peripheral graph J | Typical ranks |
|---|---|---|
| F-H absent | One cycle C_(2k), k=N-1 even | {2} |
| F-H absent | One cycle C_(2k), k=N-1 odd | {2,3} |
| F-H absent | Two or more cycles | {3} |
| F-H present | Disconnected | {3} |
| F-H present | Connected theta (three internally disjoint paths joining the two degree-three vertices) | {2,3} |
| F-H present | Connected dumbbell (two vertex-disjoint cycles joined by a path) | {2} |

The only planar members are the alternating double wheels D_(N-1), including the cube at N=4. In particular the planar rank-two-only members are exactly D_k with even k. The connected-dumbbell class gives new arbitrary-order nonplanar 3-core counterexamples, complementary to the cyclic triple examples. The N=5 part subsumes all five 16-observation cases in the previous minimum-order theorem.

## Universal rank bounds

On the open set where every observed F entry is nonzero, choose rank-three column factors proportional to (1,t_j,t_j^2)^T with distinct real t_j and first coordinate the F observation (choose any nonzero first coordinate at its missing column). With F=(1,0,0), every triple of columns is independent; every other row can fit its three values. A generically nonsingular 2x2 minor exists, because F and any other row have at least (N-1)+3-N=2 common observed columns. Thus typical ranks are among 2 and 3. All normalization operations below use nonzero row/column scales and are continuous and surjective onto the remaining normalized data; every open rank region established in normalized data lifts to a full-dimensional open region in the original coordinates.

## Nonadjacent hubs

If F-H is absent, every peripheral vertex loses exactly one incident edge, so J is a disjoint union of even cycles, each of length at least four. After scaling the hub spokes to one, write the unknown F-H entry as s. Each cycle with k_i rows supplies the condition
```
p_i(s) = (prod_j(1-a_ij*s)-prod_j(1-b_ij*s))/s = 0.
```
Indeed, with F=(1,0), columns (1,x_j), H=(s,t), and row factors (u_j,v_j), multiplying v_j(t-s*x_j)=1-s*a_ij and v_j(t-s*x_(j+1))=1-s*b_ij gives the identity before division. On a generic set s=0 is excluded by summing cycle differences; exclude also common roots of the two products and vanishing leading coefficient. Conversely any shared root gives all cycle factors by the nonzero cyclic ratio recursion, choosing the initial ratio independently for each component and the same H=(s,0). With one cycle this is the parity theorem already accepted in the preceding review. With two or more cycles there is generically no shared root even over C: fix the first polynomial with finitely many nonzero roots, then independently choose the second cycle values to avoid those roots (at each fixed nonzero root the equality of products is a nontrivial polynomial condition). The resultant is therefore nonzero on a nonempty Zariski-open set. Rank three is the only typical rank.

## Adjacent hubs: exact elimination

Suppose F-H is observed. Let A be the row missing H and B the column missing F. All peripheral vertices have degree two except A,B of degree three. Scale F and H observations to one, including F-H; choose a rank-two basis with F=(1,0) and H=(1,0)^T (the nonzero pairing allows this). The common rows R_i are (1,y_i), common columns C_j are (1,x_j)^T; A=(v,y_A), B=(u,x_B)^T. For any common-common edge put k_ij=d_ij-1=y_i*x_j. For A-C_j and R_i-B write a_j=v+y_A*x_j and b_i=u+y_i*x_B. Put w=y_A*x_B; for an A-B edge of value d, w=d-uv. The k's, a's, b's and d if present are independent real data.

If J is disconnected, A and B belong to the same component (every connected component has an even number of odd-degree vertices); all other components are cycles of common vertices. Multiplying alternating edge equations k_ij=y_i*x_j around such a cycle yields a nontrivial binomial relation on independent observed k's. Hence generically there is no rank-two completion even over C.

If J is connected, suppress degree-two vertices. The resulting multigraph has two degree-three vertices A,B. If there are r connecting edges and l_A,l_B loops, then r+2l_A=r+2l_B=3 and r>0. Thus it is either a theta with r=3, or a dumbbell with r=1 and one loop at each endpoint. Each connecting path is odd-length; loop cycles have even length >=4. At most one connecting path may be the single edge A-B by simplicity.

### Path elimination lemma

Consider a path A-C_0-R_1-C_1-...-R_m-B of odd length 2m+1>=3. Its first and last data are a,b. Its interior 2m-1 common-edge data, in order, are k_1,...,k_(2m-1). On their nonzero locus,
```
K = (k_1*k_3*...*k_(2m-1))/(k_2*k_4*...*k_(2m-2)),
(a-v)(b-u)=K*w.
```
Proof: starting from x_0, the common-edge equations successively determine y_1=k_1/x_0, x_1=k_2/y_1, etc., giving x_0*y_m=K. Multiply a-v=y_A*x_0 and b-u=x_B*y_m. Conversely if y_A,x_B,a-v are nonzero and the displayed relation holds, start from x_0=(a-v)/y_A and propagate; the last b equation then holds. Necessity for all rank-two solutions on the nonzero k locus does not assume y_A or x_B nonzero: multiplication alone gives the relation. Every prescribed nonzero K is achievable by one interior edge and setting all others to one, independently on distinct paths.

### Theta, three longer paths

The equations are (a_i-v)(b_i-u)=K_i*w, i=1,2,3. Write z=uv, obtaining three linear equations in (u,v,z,w). At a=b=(-1,0,1), K=(2,1,2) the subsystem in (v,z,w) is nonsingular and solves v=-u,z=w=1. The residual z=uv is u^2+1=0. Thus an open region excludes all real rank-two solutions: nonsingularity of the linear system and negativity of the discriminant are strict open conditions, so this is not merely a special datum or a bounded-parameter obstruction.

For K=(1,-1,1) and the same a,b, the linear subsystem is again nonsingular, v=-u,z=-1/2,w=1/2. The residual has two distinct real roots u=±1/sqrt(2). All a_i-v and w are nonzero. Near these data the roots persist, the denominators remain nonzero, and choosing y_A=1,x_B=w and applying the path lemma independently on each path produces a real rank-two completion. Rank-three upper bound and generic rank-one exclusion show exactly {2,3}.

### Theta, one direct edge

There are two longer paths and one A-B edge of value d. Substitute w=d-uv; the longer-path equations are
```
(a_i-v)(b_i-u)=K_i*(d-uv), i=1,2.
```
At a=b=(-1,1), K=(1,1), solve the linear equations in (v,z) for given u: v=-u,z=(d-1)/2. The determinant is nonzero. For d=3, residual u^2+1=0, giving an open no-real region by strict negative discriminant. For d=0, u=±1/sqrt(2), v=-u, w=1/2; all denominators nonzero, and the path lemma plus the direct edge give a full-dimensional real rank-two region by continuity. Again exactly {2,3}. Both constructions work for arbitrary path lengths by the independent choice of K.

### Dumbbell

On the cycle through A, delete A temporarily; its two neighboring columns are connected by a common-vertex path. The nonzero common-edge equations propagate their factors by x_last=T*x_first, where T is an alternating product ratio of those edges. If the two A-edge data are a_0,a_1, then
```
a_1-v=T*(a_0-v),  v=(a_1-T*a_0)/(1-T).
```
Analogously on the B-cycle obtain u=(b_1-S*b_0)/(1-S), where S is the propagation ratio for the two neighboring common rows. T,S are freely variable nonzero rational functions of disjoint independent data. Thus generically T,S differ from one, and the displayed rational solutions have all a_j-v and b_j-u nonzero. If the joining path is A-B, choose w=d-uv, generically nonzero by the independent datum d. Otherwise its two endpoint data a,b and common-edge ratio K determine w=(a-v)(b-u)/K, generically nonzero by independence. Now choose y_A=1,x_B=w. On the A-cycle begin at x_first=a_0-v and propagate; on the B-cycle begin at y_first=(b_0-u)/w and propagate. The last endpoint equations hold by construction of u,v. The joining path is either the direct edge or is realized by the path lemma. Since these three pieces meet only at A and B, all factors are consistent. This is a rational completion over a nonempty Zariski-open real set: each denominator and nonzero condition follows from a nonzero independent variable or rational ratio, and the connecting-path endpoint data (or d) are independent of the two cycle data. Hence sole typical rank two.

## Planarity classification

Nonadjacent hubs with one cycle are the planar alternating double wheels. If multiple cycles occur, retain one and use an edge of a second cycle for a length-three F-C-R-H path. Contract its first and last edges, delete other vertices of that component and any extra edges, and obtain an F-H edge. A common alternating cycle with its two hubs can be shortened by two vertices via contraction of two successive cycle edges, deleting the extra hub edge incident to the contracted middle vertex and any duplicates. Repeat to a 4-cycle. With F-H present the resulting minor is K3,3, so multiple cycles are nonplanar. For adjacent hubs and disconnected J, any all-common cycle yields the same K3,3 minor without needing a second component.

In connected adjacent-hub cases, a connecting path of length>=5 may be shortened by two by contracting two edges among three successive internal vertices, retaining the side of the two outer vertices and deleting the extra spoke to the wrong hub. A cycle of length>=6 through A or B can be shortened to length four by the same operation on internal common vertices. In a dumbbell the joining path may also be shortened to a single edge: when it has length three, contract its first two edges into A, delete the newly introduced spoke from A to H and the extra F spoke if present; the resulting A retains exactly its original cycle edges and new direct A-B edge. These are graph-minor operations; the canonical smaller two-hub graph is obtained by deleting any surplus edges. Thus every dumbbell contains the minimal (4,4,1) dumbbell on N=5 as a minor. Every theta with no direct edge contains the (3,3,3) theta on N=5; every theta with direct edge and a longer path contains the (1,3,5) theta on N=5. The three N=5 adjacent-hub types have respective missing graphs P5+C4, P3+C6, P9 (Pj counts edges), as can be checked by the degree-two missing components. Deleting the observed F-H edge closes each missing path into a cycle, giving C4+C6 or C10, both nonplanar by the [minimum-order proof](independent-a-and-minimal-classification-agent24.md). Thus all those larger adjacent-hub types are nonplanar. The only remaining theta is (1,3,3) at N=4, the cube K4,4 minus a perfect matching, already D3.

This completes the exact classification, including all sizes and degenerate topological cases. This is not a classification of arbitrary planar patterns (BBS Problem 1.3 remains open). The two-hub hypotheses and distinction between sole rank 3 and multiple ranks are essential.
