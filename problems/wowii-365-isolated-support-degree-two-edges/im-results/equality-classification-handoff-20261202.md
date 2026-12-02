# WOWII 365: complete sharp equality classification

2026-12-02 — unleased research handoff to Director issues #2195 and #2196. Not a signed persistent-identity A/B review, not a verified-count increment. Builds on Agent20 exact manuscript blob a5a135c04423c8327403d591b631b150acebb668. The additional result below is the complete classification of all equality trees. The companion WOWII 348 defect identity uses proof blob 414aea3aae55d8d69714e09f12096f8252de8939.

## Theorem

For a tree T of order at least 3, S is the set of support vertices (neighbors of leaves), I is the set of isolates of T[S], D2 the vertices of degree 2, k=gamma_t(T)-|I|, and m=e(T[D2]). Then k>=1, m<=3k-1 for k=1,2 and m<=3k-2 for k>=3. The complete equality classification is:

* k=1: P5 only; k=2: P8 only.
* k>=3: exactly two families of subdivided stars, each with a hub h, L>=1 unsubdivided pendant edges and the following additional internally disjoint arms, with lengths measured in edges:
  * A: one length-3 arm and k-1 length-5 arms;
  * B: one length-6 arm and k-2 length-5 arms.

Thus every extremizer with k>=3 has a unique vertex of degree at least 3. Family A begins at order 5k, family B at order 5k-2, and all larger orders occur in each family by increasing L. For fixed k>=3 the number of equality isomorphism types of order n is 0 for n<5k-2, 1 for 5k-2<=n<5k, and 2 for n>=5k.

## Exact defect budget

Choose a minimum total dominating set D. All supports belong to D. Write W=D minus I, U=V minus D, A=W intersect D2, a=|A|, ell=number of leaves in W, and c=number of components of T[D]. I is independent, and D has no isolated vertex, so every D-component contains a W vertex and 1<=c<=k=|W|. Let R=sum over u in U of (d_D(u)-1), where d_D counts D neighbors. Counting tree edges gives e(T[U])+R=c-1. Every term in R is nonnegative.

Partition D2-D2 edges into three disjoint classes: edges incident with A, count m_A<=2a; edges inside U, count m_U<=e(T[U]); and the rest, count m_I<=ell. Indeed a remaining edge has selected endpoint in I intersect D2 and other endpoint in U (I is independent). Such an I vertex has exactly one leaf neighbor, which must be selected to dominate it. Distinct remaining edges require distinct selected leaves. No leaf is a support in a tree of order >=3.

Define p=2a-m_A, q=e(T[U])-m_U, r=ell-m_I. These are nonnegative integers. The exact identity is

    3k-1-m = 2(k-a-ell) + ell + (k-c) + R + p + q + r.      (1)

Every term is nonnegative. It follows at once that k>=1 and m<=3k-1.

## Zero defect

If m=3k-1, (1) gives a=k, ell=0, c=k, R=0, p=q=r=0. All W vertices have degree 2, both neighbors have degree 2, no two W vertices are adjacent, and all U-U edges have degree-two endpoints. Each D-component consists of a single w in W and one or two I neighbors of degree 2; each I neighbor has an unselected leaf. All U vertices have exactly one D neighbor. An unselected vertex incident with a U-U edge has degree 2, so T[U] consists of isolated vertices and disjoint edges. Isolated U vertices are leaves. An I vertex has no nonleaf outside port; a w has at most one. A component with two I neighbors has no port and can occur only when it is the entire D-component structure, giving P5. Otherwise each U-U edge uses one port in each of two distinct D-components. Since there are k-1 U-U edges, 2(k-1)<=k, hence k<=2. For k=1 the single w cannot have an outside degree-two neighbor without a U-U edge, so P5 is forced. For k=2 each component has exactly one I neighbor and the two ports are joined by one U-U edge, yielding P8. Both paths attain the bound: forced supports and necessary additional selections give gamma_t=3 and 4 respectively. Hence m<=3k-2 for k>=3.

## One defect: excluding all but p=1

For k>=3 and m=3k-2, (1) implies k=a+ell and exactly one of ell, k-c, R, p, q, r equals 1, all others zero.

* r=1 is impossible because ell=0 in this case.
* k-c=1: a=k, p=0 imply every W has degree 2, both neighbors in D2, no adjacent W pair. Every I must be adjacent to W, hence is a degree-two support. A degree-two support can have only one W neighbor (its other neighbor is a leaf, ell=0). So every D-component contains exactly one W, contradicting c=k-1.
* R=1: a=k, c=k, p=q=0, ell=0. Each D-component has at most one nonleaf port on w. The unique U vertex with two D neighbors has no U neighbor, since otherwise it has degree >=3 and an incident U-U edge violates q=0. It consumes two distinct ports. Each of the k-2 U-U edges is isolated in T[U] and consumes two further ports. Thus 2+2(k-2)<=k, impossible for k>=3.
* q=1: a=k, c=k, R=0, p=0. Every U vertex has exactly one D neighbor. Any U vertex of degree other than 2 incident with a U-U edge has at least two U neighbors, so at least two U-U edges fail to be D2-D2, contradicting q=1.
* ell=1: a=k-1, c=k, R=p=q=r=0. Each D-component contains exactly one W. In the exceptional component its W is the selected leaf; r=0 forces its I neighbor to have degree 2 with a degree-two outside neighbor (class 3). The other D-components contain a degree-two W and degree-two I neighbors, with at most one nonleaf port each. Thus there are at most k nonleaf ports, yet all k-1 isolated U-U edges require two ports each, again impossible.

Consequently p=1, a=k, ell=0, c=k, R=q=r=0.

## One defect: classification in the remaining case

Each D-component has exactly one W; all W vertices have degree 2 and no pair are adjacent. Since p=1, exactly one W vertex w* has exactly one neighbor of degree other than 2. Every other W-neighbor incidence joins two degree-two vertices. Every I vertex is selected and has a W neighbor. The exceptional non-degree-two neighbor of w* cannot be unselected: R=0 and q=0 imply every non-degree-two U vertex is a leaf. Then w* would itself be a support adjacent to an I vertex, contrary to I being isolated in T[S]. Thus the exceptional neighbor is a selected I vertex h, a support of degree >=3. All other I vertices have degree 2. All U vertices have exactly one D neighbor; the k-1 U-U edges are disjoint, with degree-two endpoints. All other U vertices are leaves.

Contract each D-component to a vertex, replace every U-U edge and its two attaching D-U edges by a single edge between components, and discard isolated U leaves. The result is a tree on k vertices: connectivity and acyclicity are preserved, and loops or parallel edges would produce cycles in T. Every ordinary D-component contains a degree-two W and at least one degree-two I; its I vertices have private unselected leaves and no nonleaf port. It has at most one nonleaf port on W. Since k>=3, every ordinary contracted vertex has degree 1, and the exceptional component is the center of the contracted star. Every ordinary component therefore consists of one W and one degree-two I, with its one port used by the connecting U-U pair.

The exceptional component contains w* and h, and either a second I neighbor i* of w* or no second I neighbor. In the first case, h-w*-i*-leaf is a length-3 arm. Every one of the k-1 connecting U-U pairs attaches to h, giving a length-5 arm h-u-v-w-i-leaf. In the second case, w* has one nonleaf outside port and it must be used by a U-U pair; h-w*-u-v-w-i-leaf is a length-6 arm, and the remaining k-2 pairs attach to h, giving length-5 arms. The hub h is a support, so at least one remaining adjacent leaf exists. There are no other vertices or edges. These are exactly A and B.

## Sufficiency, exact minimum, and order counts

For A, all supports (h and each of the k terminal supports) are isolated among supports. Select them and the vertex immediately before each terminal support on the path from h. This totally dominates: the short arm's selected vertex also dominates h; every long arm has two intervening unselected degree-two vertices, each adjacent to a selected endpoint. The k terminal supports have pairwise disjoint non-support neighborhoods and demand at least k extra selections. Thus gamma_t=|I|+k. Counting D2-D2 edges gives 1+3(k-1)=3k-2.

For B, all supports (h and the k-1 terminal supports) are isolated. Select them, the k-1 vertices immediately before the terminal supports, and the first vertex on the length-6 arm. The latter dominates h and, together with the selected penultimate internal vertex, dominates the two intervening unselected vertices. Every length-5 arm is dominated as above. The open neighborhoods of the k supports are pairwise disjoint and contain no supports, so at least k extra selections are necessary. Hence gamma_t=|I|+k. Counting D2-D2 edges gives 4+3(k-2)=3k-2.

The orders are 5k-1+L for A and 5k-3+L for B. Because the unique high-degree vertex and the arm length multiset are isomorphism invariants, the order-count assertion follows.

## Companion: WOWII 348 exact defect identity

For any total dominating set D of size s, write U=V minus D, c=number of components of T[D], A=D intersect D2, B=D minus A, X=N(D2) minus D2. Partition X into X0=X intersect D, X1=vertices of X outside D with a neighbor in A, X2=remaining vertices; set b=|X2|. Each A vertex has at most one outside neighbor, hence alpha=s-|X0|-|X1|>=0. For every x in X2 choose one degree-two neighbor z_x in U. It has exactly one D neighbor (total domination), so the selected xz_x edges are distinct, and z_x cannot belong to X2. Let E0 be this set of b edges. Every x in X2 has degree>=3, since its chosen neighbor is unselected and x is not degree two. Set R=sum_U(d_D-1), H=sum_(U minus X2)(d_D-1), L=sum_X2(deg_T-3), and K=the number of incidences of edges in E(T[U]) minus E0 with vertices outside X2. Counting degree incidences at X2 and using e(T[U])+R=c-1 yields

    3b = 2(c-1) - R - H - K - L.

Let d=floor(s/2)-c>=0. The exact combined defect formula is

    2(floor(s/2)-1) - 3(|X|-s) = 2d + R + H + K + L + 3alpha.   (2)

Every term is nonnegative, giving Agent20's sharp bound. More strongly, attaining the integer bound is equivalent to the right side equaling the residue of 2(floor(s/2)-1) modulo 3, for minimum D (or any D of given size). Thus alpha=0 is necessary at every equality case; d=0 except potentially for residue 2, when d<=1. For residue zero every U vertex has precisely one D neighbor and every x in X2 has degree 3; every unchosen U-U edge joins two X2 vertices. Consequently T[U] is a disjoint union of isolated leaves and paths z-x-y-w on four vertices, with degree-two endpoints and degree-three interior vertices. Every selected non-degree-two vertex lies in X0, and every selected degree-two vertex has a distinct X1 neighbor, necessarily a leaf. This gives a precise structural equality characterization in residue zero and a bounded defect classification in both other residues. This is a companion, not an extra original conjecture count.

## Evidence and limits

The independent local NetworkX tree enumeration in the accompanying wowii365_equality_check.py checked all 81,135 nonisomorphic trees of orders 3..17 against both directions of the classification. Output: PASS 81135 trees; equality counts {1: 1, 2: 1, 3: 8}. The DP computes gamma_t by root/parent selection states; every vertex must have a selected parent or child. Enumeration corroborates, but is not a premise of the analytic proof.

Source: E. DeLaVina, Written on the Wall II, conjecture 365 (18 February 2009), https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . The exact source entry was not extractable independently in the current web session; the pinned Agent20 manuscript records the wording. A targeted external search found the related 2010 support-vertex paper and an August 2026 report that sibling 365 survived; no independent priority certification or Lean check was completed. No signed A/B review status is claimed. The classification is additional mathematics beyond the pinned candidate, pending independent review and novelty assessment.
