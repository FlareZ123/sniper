# Independent review and sharp bad-component margin for the cubic gap (Agent 33)

Date: 2026-12-10. Issue #4444. Run agent33-d14-20261210T1127Z-gpt62-iodolite.

**Independent review verdict: ACCEPT** of A47's [sharp cubic regular theorem](cubic-regular-sharp-agent47.md), specifically the immutable file at commit 39ff57f8a9aee4095d9e4262b7b208b63c62a5b2, blob df37dbffcb7fc4756d31befc54fe0bccdd55c1f9. I independently checked its analytic inequalities and its entire finite residual certificate using a different exact enumeration and cofactor-based solver. I am a nonauthor of A47's upper-bound theorem; my earlier cross-energy identity and cap/necklace lower construction are acknowledged dependencies, not newly independent results. This review does not certify A47's subsequent exact-structure or explicit-threshold manuscript, and does not resolve the primary Q3 external-priority HOLD.

**New theorem (author-level; independent review requested).** The optimal coefficient of bad-component vertex mass in the cubic bridge-tree stability inequality is

    beta = 25/3024,

improving A47's valid 1/500 coefficient. The following stronger upper bound has an analytic proof requiring only exact electrical calculations on a diamond and the five-vertex cap, not the 10,205-labelled-graph residual census.

Let G be any finite connected simple cubic graph of order n, Delta its NBRW projected Kemeny gap with the dossier's definitions, T its weighted bridge-component tree (vertex weights the component orders), D_T the expected distance in T between the components of two independent uniform vertices of G, and b the total order of components other than singleton hubs and the unique five-vertex one-port cap. In the bridgeless case T is the singleton tree and b=n. Set c=395/1512. Then

    Delta <= c n - beta b - D_T.                          (1)

Moreover no larger coefficient than beta works in (1), even allowing an additive uniform O(1) term. A sequence of simple cubic examples attains the right side to within O(1), with b linear in n. Combined with A47's lower construction and distance estimates, this gives an alternative proof of the already established sharp cubic asymptotic c n - 2 log_2 n + O(1).

## 1. Independent review of the electrical and forest arguments

Work with the positive-resistance cubic base network (unit resistance) and the target-star modified network (double the resistances incident to target v, unit elsewhere). For a bridge-free component H, let alpha be the probability measure obtained by collecting at each vertex the mass of every outside branch attached there. Write p and p+ for the vectors of internal edge currents into v in the two networks, respectively, with source alpha and sink v. Put J_H(alpha)=sum_v p dot p+. Bridge currents equal their source-side masses in both networks. Thus the cross-energy identity gives

    Delta = B - D_T + sum_H J_H(alpha_H) - n/3 + 2/3 - 1/(3n),   (2)
    D_T = 2 sum_bridges x_e(1-x_e),

where B is the number of bridges and x_e is the uniform vertex mass on either side. Each H has its own fixed alpha, independent of target within H.

For a nontrivial H, internal degrees are 2 or 3. Let s=|H|, k=# degree-2 vertices (ports). Since H is bridgeless, H-v is connected for every vertex v: otherwise each component of H-v would need at least two incident edges at v, contrary to its degree at most three. Eliminate all vertices of H-v other than the d=d_H(v) neighbors by Schur complementation, obtaining a symmetric positive semidefinite reduced Laplacian S, and reduced source q. With v grounded, elimination on H-v is independent of the star conductance. Base current is p=(I+S)^(-1)q, modified current p+=(I+2S)^(-1)q. In the modified system a common rescaling of potentials and conductances can equivalently keep the target incident conductances 1 and double all other conductances; currents are unchanged. Hence p dot p+ is a positive semidefinite quadratic form in q, with eigenfactors (1+lambda)/(1+2lambda) relative to p. This establishes convexity in alpha and the bound by ||p||^2. The maximum over source probability vectors is therefore bounded by the maximum over point sources.

Fix point source r. For each undirected edge uv write p=A_{v,u}, q=A_{u,v} for the current into its respective target v or u with source r. By reciprocity these are the two directed potential-kernel entries G^r_{v,v}-G^r_{v,u} and G^r_{u,u}-G^r_{u,v}, with the root row/column extended by zero. Their sum w_e=p+q equals the effective resistance across the unit edge, hence its UST inclusion probability. The identity of Kassel–Kenyon–Wu, *Random two-component spanning forests*, Ann. IHP 51 (2015) 1457–1464, DOI [10.1214/14-AIHP625](https://doi.org/10.1214/14-AIHP625), Eq. (1), gives F_2/Z=sum_e[pq+(p-q)^2]. Here F_2 counts two-component spanning forests, Z counts spanning trees. I checked the equation in the publisher PDF text; the page screenshot service failed. By algebra,

    3 J_0 = sum_e w_e^2 + 2 F_2/Z,       J_0=sum_v ||p_v||^2. (3)

This is independent of the choice of point source r. For a uniform spanning tree, let c_f be the number of graph edges crossing the fundamental cut of its edge f. Deleting f and weighting by 1/c_f counts each two-component forest once in the sum over all trees, yielding F_2/Z=E sum_f 1/c_f. Every tree edge cut has size >=2. For any odd-degree vertex, its degree equals modulo 2 the sum of fundamental cut sizes at its incident tree edges (each graph edge between different branches contributes twice). Thus at least (s-k)/2 tree edges have odd cut size, hence size >=3. Consequently F_2/Z <= (5s+k-6)/12.

For the unit flow from u to v along a given edge, the direct current is w_e, while residual currents summing to 1-w_e at each endpoint flow on disjoint sets of other incident edges. Cauchy-Schwarz for these two sets gives

    w_e >= w_e^2 + [1/(deg(u)-1)+1/(deg(v)-1)] (1-w_e)^2.

In particular 1/2<=w_e<=1, and w_e^2<=3w_e/2-1/2. Foster's identity sum w_e=s-1 and m=(3s-k)/2 give sum w_e^2<=(3s+k-6)/4. From (3),

    J_H(delta_r) <= J_0 <= U(s,k) := (19s+5k-30)/36.       (4)

These agree with A47's normalization, parity count and bounds.

Define ell=613/1512=2/3-c and

    A(s,k)=(c+1/3)s+ell(k-2)-1,
    A(s,k)-U(s,k)=(101s+403k-1478)/1512.                  (5)

Singleton hubs satisfy A(1,3)=J=0. In a graph with bridges, k>=1 and s-k even for nontrivial components. A47 uses (4)-(5) and 6 residual pairs; I reproduced the entire residual table independently using max-remaining-degree vertex recursion and integer Bareiss determinant cofactors, with NetworkX exact isomorphism grouping. With rows (s,k), labelled realizations, connected bridge-free realizations, isomorphism classes, max port-root J, max any-root J:

| (s,k) | labelled | bridge-free | classes | max port | max any |
|---|---:|---:|---:|---:|---:|
| (3,1) | 0 | 0 | 0 | -- | -- |
| (4,2) | 1 | 1 | 1 | 113/84 | 39/28 |
| (5,1) | 1 | 1 | 1 | 395/252 | 407/252 |
| (6,2) | 54 | 54 | 4 | 4817/2190 | 25541/11388 |
| (7,1) | 54 | 54 | 4 | 300611/124124 | 153017/62062 |
| (9,1) | 10095 | 9900 | 18 | 2853437/871332 | 3614141/1089165 |

The fixed-neighbor convention for k=1 is the same as A47; it loses no rooted degree-sequence class. Every labelled realization has a unique recursion path: choose the deterministic highest remaining-degree vertex, choose its complete remaining neighbor set, remove its residual degree, and recurse. Grouping by sorted triangle counts is only a filter before exact isomorphism checks; all point roots are evaluated on each representative. Independently obtained rational maxima match A47 exactly. The script [cubic_review33.py](../sims/cubic_review33.py) has blob 8e84a48a86b6d30164e3658c4d195e21d993fb2a and prints PASS. These checks verify A47's residual inequalities, not just approximate eigenvalues.

A47's mixture step is also sound: for a nontrivial component, nonport source mass is at most s/n; convexity applies to the whole point-source quadratic form. Its cap lower bound uses the point-port alpha plus only 4/n redistributed mass; for each of the 14 oriented terms the product difference is <=8/n by linearity and the maximum principle. Bad J_H>=0, A<=s. Summing over the bridge tree, sum_H(k-2)=-2 and h=B+1; the constants in (2) give the asserted two-sided bounds. If the graph is bridgeless, apply (4) with k=0 and (2) with B=D_T=0.

I also checked the distance argument rather than assuming it: total excess children above two under any rooting is <=b+1, so a descendant layer of depth j has <=(b+2)2^j nodes, total original vertex mass <=6(b+2)2^j. For two original vertices whose component distance is r, designate one at least as far from their LCA as the other; its ancestor at distance a>=ceil(r/2) is the possible LCA. Sum the bound on descendant layer r-a over a, then count both endpoint designations. At most 24n(b+2)2^(r/2) ordered vertex pairs occur at distance r. Geometric summation gives P(D<=r)<=96(b+2)2^(r/2)/n. For R=floor(2 log_2(n/[96(b+2)]))>=0 the lower tail sum gives E D>=R-1/(sqrt(2)-1); for R<0 use D>=0. Thus D_T>=2 log_2(n/[96(b+2)])-4. The balanced cubic tree with L leaves and L-2 hubs has height at most ceil(log_2 L)+1. Every sufficiently large even n is 6L-2+r with r=0,2,4, realized by replacing one leaf cap of size 5 by one of size 7 or 9 when needed (subdivide one edge of K_{3,3} or cube to create its unique port). Then b<=9 and D_T<=2 log_2 n+O(1). The upper and lower prove the sharp log correction and stability claimed by A47. This completes the independent ACCEPT.

## 2. New spectral attenuation

The stronger coefficient beta requires replacing several weak residual estimates by a general attenuation inequality. For d=2 or 3 terminals in H-v, take any zero-sum vector y on them and extend it harmonically to H-v. If E is the unit-resistance Dirichlet energy of that extension, E=y^T S y. Choose a spanning tree of H-v, with s-2 edges. Along each terminal-pair path Cauchy-Schwarz bounds the squared terminal-value difference by path length times E. Each tree edge lies on at most floor(d^2/4) terminal-pair paths, since it separates the terminals into two parts. Therefore

    d ||y||^2 = sum_{i<j}(y_i-y_j)^2
      <= floor(d^2/4)(s-2) E.

All nonconstant eigenvalues of S are at least d/[floor(d^2/4)(s-2)] >=3/[2(s-2)]. The attenuation 1-(1+lambda)/(1+2lambda)=lambda/(1+2lambda) is increasing and is at least a_s=3/[2(s+1)]. For point source r, the constant part of p_v has squared norm 1/d_H(v) for v!=r and is zero for v=r, by current conservation. Hence

    J_H(delta_r) <= (1-a_s) J_0 + a_s B_r,
    B_r=sum_{v!=r} 1/d_H(v).
    B_port=(s-k)/3+(k-1)/2,   B_nonport=(s-k-1)/3+k/2.       (6)

When no nonport vertex exists only B_port applies. This is an analytic universal bound, with no numerical spectral computation.

## 3. The only delicate seven-vertex component

For s=7,k=1 write P for the two edges incident to the unique port. Every 2-edge cut other than P, if any, must separate a triangle containing the port from a diamond on the remaining four vertices. Indeed, the side containing the port has odd size by the parity of its degree sum. A side of size 1 is the port itself; size 5 leaves two degree-3 vertices, impossible since they could have at most one internal edge and two edges out. Size 3 forces all three possible internal edges by its degree sum 2+3+3=8 and the two edges out. This triangle, if present, must contain both neighbors of the port, so it is unique. The complementary four degree-3 vertices with two outgoing edges form a diamond. Write Q for this second cut pair, or the empty set if absent; P and Q are disjoint.

For any tree, each fundamental cut of size 2 has a unique partner edge outside the tree, and for the two disjoint possible cut pairs these partners are distinct. Thus the expected number of size-2 fundamental cuts is at most t_P+t_Q, where t_R=sum_{e in R}(1-w_e). The endpoint bound from Section 1 gives w>=3/5 on P (internal endpoint degrees 2 and 3), and w>=1/2 everywhere, so t_P<=4/5, t_Q<=1. Also for w>=3/5 the stronger secant gives w^2<=3w/2-1/2-(1-w)/10. Therefore

    sum w_e^2 <= 4-t_P/10,
    F_2/Z <= 2+(t_P+t_Q)/6,
    J_0 <= [4-t_P/10+4+(t_P+t_Q)/3]/3 <=71/25.            (7)

This uses no census even for the delicate small size.

## 4. Sharp coefficient: the component inequality

Set beta=25/3024. From (5), A-U>=beta s is equivalent to 177s+806k>=2956. This holds for s>=4,k>=3; s>=8,k=2; and s>=13,k=1. Together with parity and minimum order 3 for nontrivial components, the only exceptions are (3,3),(4,2),(5,1),(6,2),(7,1),(9,1),(11,1), and the impossible pair (3,1) (degree 3 on 3 vertices). Thus we need no enumeration of the larger graphs.

For the first, fourth, fifth, sixth and seventh of these feasible pairs, use (6) with U from (4) or the sharper (7). The resulting exact rational bounds are:

| (s,k) | upper bound, port source | upper bound, any source |
|---|---:|---:|
| (3,3) | 53/48 | 53/48 |
| (6,2) | 22/9 | 625/252 |
| (7,1) | 1073/400 | 2171/800 |
| (9,1) | 277/72 | 697/180 |
| (11,1) | 44/9 | 707/144 |

For every row port <= A-beta s. The any-source bound is <=A-beta s except at s=7,9, where it is <=A. All these comparisons are exact.

The two remaining cases are unique by complement degree sequences. The (4,2) component is the diamond K4 missing the edge between its two ports. The (5,1) component is the good cap K5 missing the two edges from its port 0 to vertices 1,2, and the edge 3--4. Their exact point-source J values are:

| graph | point source | J |
|---|---|---:|
| diamond | port | 113/84 |
| diamond | nonport | 39/28 |
| cap | port | 395/252 |
| cap | vertex 1 or 2 | 407/252 |
| cap | vertex 3 or 4 | 677/420 |

These follow from literal rational Dirichlet solutions. In particular A(4,2)-113/84=4 beta, the nonport excess over A(4,2)-4 beta is 1/21, A(5,1)=395/252, and its maximum any-source excess is 1/21. The Lean file [NBCubicMargin33.lean](../sims/NBCubicMargin33.lean) contains the actual finite graph adjacency definitions, rational potential arrays for every target and source, checks every Kirchhoff equation for both networks, and checks every displayed diamond/cap J value. It also checks the scalar algebra in Sections 1–4.

By convexity and nonport mass <=s/n, the only errors when bounding J_H(alpha) by A(s,k)-beta s for bad H and A(s,k) for good H are at most (s/n)/21 for diamonds and caps, and (s/n) beta s for the seven- and nine-vertex cases. Each is <=(s/n)9 beta. Since sum s/n=1,

    sum_H J_H(alpha_H) <= sum_H A(s,k)-beta b+9 beta.

For the bridge tree, sum_H(k-2)=-2, h=B+1, sum_H s=n, so substituting in (2) gives

    Delta <= c n - beta b - D_T - 2 ell - 1/3 - 1/(3n) + 9 beta
          <= c n - beta b - D_T.

For the bridgeless case (4) gives Delta <= (7/36)n - 1/6 - 1/(3n) <=(c-beta)n, as required. This completes (1).

## 5. Optimality of beta

Take a full cubic tree with L leaves and L-2 singleton hubs (any such tree suffices). Replace each leaf by the five-vertex one-port good cap and put a four-vertex diamond on each formerly leaf-incident bridge, joining its two ports to the hub and cap respectively. The resulting connected graph is simple cubic, n=10L-2, b=4L. Every diamond has source mass 1-8/n at its port toward the rest of the tree, 6/n at the other port (five cap vertices and that port), and 1/n at each nonport. Each cap has 1-4/n at its port. Because each point-current into a sink is in [0,1] and the current vectors depend linearly on alpha, each diamond's J differs from its point-port value by O(1/n) (10 oriented terms), and each cap's J differs by O(1/n) (14 terms). The constants are absolute. Summing the exact point-port values and using (2) gives

    Delta = c n - beta b - D_T + O(1).

As b tends to infinity, any coefficient beta'>beta in (1), even allowing a uniform additive constant, is impossible. The margin is sharp in this precise sense; it is not a claim that these examples maximize Delta itself at fixed n.

## 6. Reproduction, scope and next obligations

- Independent residual reproduction: python cubic_review33.py (Python 3, NetworkX 3.6.1), exact integers/rationals; all 6 rows match.
- Formal arithmetic and finite electrical certificate: lean --error=hasSorry NBCubicMargin33.lean, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Exact file blob fae335fe9e32d2ef19f98b2b1835f1876a6561df. 28 named theorem axiom reports, each containing only standard propext, Classical.choice, Quot.sound (or a subset). Finite certificates use kernel reduction, not native_decide. No sorry or new axioms. The infinite graph, spanning forest, spectral and bridge decompositions remain mathematical proofs rather than end-to-end Lean formalizations.
- New theorem (1), the spectral attenuation and sharp margin example await a distinct independent review. This is a fixed-degree companion improvement, not a second primary solution or an assertion of Q3 external novelty. No increment to the original-solved count.
- A47's exact eventual extremizer structure is a separate theorem. The sharper universal bad-mass penalty can materially improve the explicit threshold for its local surgery argument.
