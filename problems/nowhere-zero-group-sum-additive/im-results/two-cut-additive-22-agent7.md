# An improved additive bound χ* ≤ χ+22

**Agent 7, 2026-12-06.** Complete strengthening of the candidate proof of Anholcer–Cichacz–Przybyło (2019), Conjecture 4.2, in [sparse-cut-additive-agent7.md](sparse-cut-additive-agent7.md). Independent review and priority check pending. The original paper is [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), printed p.13. We retain the notation and exact scope of that proof.

**Theorem.** For every finite simple graph G with no component of order less than three, write c=χ(G). Then every group order q that is an odd multiple of 6 and satisfies q≥c+11 admits a nowhere-zero proper incidence-sum labeling of G over **every** Abelian group A of order q. In particular χ* ≤ χ+22.

The new points are a two-edge-cut decomposition and an exact treatment of blocks that are one edge away from bipartite, without falsely applying a group-connectivity theorem to a 1-unbalanced signed graph.

## 1. Inputs and elementary facts

We use the ordinary theorem of Jaeger–Linial–Payan–Tarsi (JCTB 56 (1992), 165–182): every 3-edge-connected graph is A-connected for each Abelian A with |A|≥6. Thus each zero-total demand vector is a boundary of a nowhere-zero edge assignment for any fixed orientation. We also use [Brewer Castano–McDonald–Nurse, Theorem 2](https://arxiv.org/abs/2306.04151): a 3-edge-connected 2-unbalanced signed graph is A-connected for |A|≥6, |A|≠7. Their A-boundaries are exactly the demand vectors whose total is in 2A. A negative edge can have two positive half-edge signs, in which orientation it contributes its label to both endpoints. Vertex switching negates the demand at that vertex and preserves the existence of nowhere-zero labels. The cited ordinary and signed statements were checked in the source of the preceding proof.

For unrestricted unsigned edge labels in a connected graph and any Abelian group C, a vertex-weight vector is realizable iff its sums on the two parts agree (bipartite case), or iff its total lies in 2C (nonbipartite case). For completeness, on a spanning tree eliminate leaves by assigning their residual demand to the edge to their parent and subtracting that value from the parent's demand. The root condition is exactly equality of the two part sums. In the nonbipartite case the tree bipartition has at least one original edge within a part. Give that edge a label solving twice its value equals the remaining signed discrepancy (with the appropriate sign); this is possible iff the total demand is in 2C. Set other nontree labels zero and use the tree procedure. Necessity follows directly from sums of incidences.

## 2. Two-edge cuts and a three-colourable crossing graph

Recursively split any current vertex part of size at least two along a nontrivial cut of size at most two in the graph induced by that part, including cuts of size zero. Continue until every part is a singleton or induces a 3-edge-connected graph. Every split reduces part sizes, so this is finite. Let Q be the loopless multigraph obtained by contracting final parts, retaining each interpart edge with its multiplicity. For any nonempty collection W of its vertices,

  |E(Q[W])| ≤ 2(|W|−1).                                      (1)

Indeed, each edge is counted at the lowest split separating its endpoints. In the binary split tree restricted to the W-leaves, exactly |W|−1 nodes branch to both sides; each contributes at most two. Thus any nonempty Q[W] has some vertex of degree at most three (its average degree is strictly less than four, including the trivial singleton case). Removing low-degree vertices and reversing the deletion order gives a part order with at most three earlier interpart edges per part, counting multiplicity.

Let H be the graph on V(G) of all interpart edges. H is 3-colourable: induct up the split tree, with an edgeless leaf. Given three-colourings on the two sides, permute the three colours on one side. Each crossing edge forbids two of the six permutations, and there are at most two such edges. At most four permutations are forbidden, leaving at least two which yield a proper combined colouring. This proof does not assume that H has maximum degree three.

## 3. Crossing labels from a subgroup of order six

The empty graph is trivial; otherwise c≥2 and q≥18. Since q is an odd multiple of six, the Sylow 2 subgroup of A has order two and A has a subgroup B of order six, necessarily cyclic. The quotient A/2A has order two; B meets each of its two cosets in three elements. Also B has a quotient C3 with kernel of order two.

Every connected 3-colourable graph of order at least three has an unrestricted proper incidence-sum labeling in C3. In a nonbipartite component, use three distinct target values for a proper three-colouring: 2C3=C3 and the realization fact in §1 applies. In a bipartite component, choose a side with at least two vertices. Assign nonzero weights 1 and −1 in pairs on that side, with a triple of 1's if its cardinality is odd; its sum is zero in C3. Assign the other side weight zero. The two part sums agree, so §1 again applies, and the target weights are proper.

Lift each such edge label to a nonzero element of B, using the nonzero kernel element whenever the quotient label is zero. Since weight differences survive in the quotient, the result is proper. Apply this to each component of H of order at least three. Label isolated H-edges by arbitrary nonzero B-elements, and do nothing at isolated vertices. Let g be this crossing labeling and d(v)∈B its incident sum at vertex v.

An edge between two singleton parts cannot be an isolated H-edge: otherwise its endpoints have no other edge in G, contradicting the component condition. Therefore the weights d at singleton endpoints distinguish every singleton–singleton edge. We will make all nonsingleton weights lie outside B, distinguishing all singleton–nonsingleton edges automatically.

## 4. Palettes and two elementary sumset properties

Process nonsingleton parts in the Q-order from §2. For a current part D let F be the set of earlier nonsingleton endpoint weights on its earlier interpart edges. Then |F|≤3. The allowed full vertex weights in D are

  S = A \ (B ∪ F),       |S|≥q−9≥c+2.

Each coset of 2A has q/2 elements, exactly three in B, and loses at most three to F. Thus each has at least q/2−6≥3 elements of S. In particular two distinct spare values, one in each parity coset, can be reserved while still leaving c values for an initial c-colouring.

For any b∈S write T=S\{b}. We have |T|≥q−10. The following two properties will be used:
   
  (i) T+T+T=A.
  (ii) for every δ∈A, |T∩(T−δ)|≥2.

If q≥30, |T|≥q−10>q/2; by the pigeonhole principle T+T=A and |T∩(T−δ)|≥2|T|−q≥q−20≥10. Since T is nonempty this proves both.

The only smaller possible q is 18. Then A/B is cyclic of order three; T consists of subsets T1 and T2 of the two nonzero B-cosets, with |T1|+|T2|≥8 and each |Ti|≥2, because at most four elements have been excluded from the two cosets of size six. The larger subset has size at least four. Since their combined size exceeds six, T1+T2 is the entire zero coset B, and twice the larger subset sums to the entire other nonzero coset (two sets of size at least four in a group coset of size six). Thus T+T contains two whole cosets. Adding one element from each of T1 and T2 gives the union of two distinct translates of these two cosets, covering all three. This proves (i). For (ii), if δ∈B use the larger subset: its intersection with its translate is at least 8−6=2. If δ∉B, translation by δ takes one of the two outside cosets to the other, giving intersection size at least |T1|+|T2|−6≥2. All cases are covered.

## 5. Dense blocks

Fix a current D with at least two vertices; it is 3-edge-connected and simple, hence minimum degree at least three. The external sums d are fixed. We must choose nonzero labels on its internal edges so the final weights t (including d) are in S and proper. Give D the all-negative signature, corresponding to unsigned sums. There are three cases according to the least number of negative edges after switching.

### 5.1. At least two negative edges after every switching

Reserve s0,s1∈S, one in each 2A-coset. Assign distinct allowed nonreserved weights to the colour classes of a proper c-colouring restricted from G. If the total of t(v)−d(v) is not in 2A, recolour any one vertex with the spare value in the opposite parity coset to its existing weight. The new weight is unused anywhere else, so remains proper, and the total changes its parity. Thus the residual vector is an A-boundary. Apply the 3-edge-connected 2-unbalanced signed theorem to realize it with all labels nonzero and both half-edge signs positive at every negative edge. The final weights are t.

### 5.2. Balanced signature

D is bipartite with parts P and R. Each has at least three vertices, since D is simple of minimum degree at least three. Choose b∈S and a∈T. Give all vertices of R weight b, and all but three vertices of P weight a. Give the three remaining vertices weights x,y,z∈T such that

  Σ_{v∈P} t(v) − Σ_{v∈R} t(v) = Σ_{v∈P} d(v) − Σ_{v∈R} d(v).

This is possible by §4(i), since their required sum is an arbitrary element of A. The target weights are proper because none of P's values equals b. Orient each internal edge from P to R, with positive boundary contribution at P. The signed residual (t−d on P, −(t−d) on R) has total zero. Apply the ordinary 3-edge-connected theorem to realize it with all edge labels nonzero; interpreted as unsigned incidence labels these are exactly the desired residuals on both sides.

### 5.3. Exactly one negative edge after a switching

There is a bipartition P,R of H'=D−e, with the sole edge e=uv of D not crossing this partition, say u,v∈P. This follows directly by switching the all-negative signature. H' is connected (D is 3-edge-connected). Every vertex of R has degree at least three in H', so |P|≥3. Every vertex of P other than u,v also has degree at least three, and there is at least one such vertex z. In particular R is nonempty.

Choose distinct a,b∈S. Give the vertices of R target weight b and the vertices of P\{u,v} target weight a. We may change z's target to a value of the opposite parity coset to a, avoiding b; such a value exists because each parity coset has at least three members of S. Choose whether to do this so that the element

  L = d(u)+d(v) + Σ_{w∈R}(t(w)−d(w))
                    − Σ_{w∈P\{u,v}}(t(w)−d(w))

is not in 2A. Exactly one of the two choices has this property. All these fixed targets are proper along edges not incident with u,v.

Temporarily treat D as an ordinary (all-positive) graph. Orient its H'-edges from P to R, and orient e arbitrarily. Prescribe boundary β(w)=t(w)−d(w) on P\{u,v}, and β(w)=−(t(w)−d(w)) on R. Complete β arbitrarily at u,v so its total is zero. Since D, **not necessarily H'**, is 3-edge-connected, the ordinary group-connectivity theorem supplies a nowhere-zero oriented assignment on D. Discard its label on e, retaining the nonzero labels on H'. At each prescribed nonendpoint the unsigned residual is exactly t(w)−d(w).

Let p_u,p_v denote the weights at u,v from the retained H'-labels together with the crossing labels. The equality of the two part sums of the H'-labels gives p_u+p_v=L. Consequently p_u≠p_v, since equality would imply L∈2A. Set δ=p_v−p_u.

By §4(ii) there are at least two distinct y∈T with y+δ∈T; choose one different from p_u. Label e by x=y−p_u, which is nonzero. Its endpoint weights become y and y+δ, respectively, and are distinct because δ≠0. They both belong to T=S\{b}; therefore they differ from all their other neighbors in R, all of weight b. There is no other edge within P, and the other P-weights already avoid b. This completes the internal labeling of D.

This argument deliberately avoids claiming that a 1-unbalanced signed graph is A-connected, or that deleting e leaves a 3-edge-connected graph. It uses the freedom of the endpoint weights and parity to handle precisely the problematic case.

## 6. Assembly

The crossing labels never change. Internal labels in earlier blocks never change. All edges inside each nonsingleton block are proper by §5. Singleton–singleton edges are proper by §3; singleton–nonsingleton edges have weights in B and outside B; and interblock edges between nonsingletons are proper because the later block avoided the earlier endpoint's weight in F. All labels are nonzero.

Thus every odd multiple of six with q≥c+11 works universally. Choose the least such q; the consecutive eligible orders differ by twelve, hence q≤c+22. This proves the claimed additive constant for the original conjecture. No monotonicity in group order is assumed.

## Status

This improves the previous A7 constant 950 to 22, using the newer 3-edge-connected signed theorem rather than 4-edge cuts and the original paper's forest-product upper bound. The argument for the sole negative edge is new and uses only ordinary group connectivity of D. The proof is analytic, with no computational extrapolation. Independent nonauthor review of the improvement and original-target priority remain pending; do not increment the verified solution count solely on this author proof. The first proof remains an independent backup route if an error is identified in the sharper reduction.
