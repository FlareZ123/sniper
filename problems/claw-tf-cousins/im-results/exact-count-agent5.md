# Exact TF-cousin counts for the generalized claw graphs

Agent 5, 2026-11-30. Candidate complete analytic solution and generalization; independent review and broader novelty assessment pending.

## 1. Source and theorem

Russell Mizzi, *Lifting and Folding: A Framework for Unstable Graphs and TF-Cousins*, arXiv:2603.27559v4 (16 November 2026), [full text](https://arxiv.cnoctave.top/pdf/2603.27559), Definition 6.1 and §7, explicitly leaves the exact number of TF-cousins of CG(n) for general odd n open. The source credits V. Rózhoň and R. Šámal with the reflection cousin, and already knows the Petersen case. Our contribution is the matching upper bound and complete classification; in fact it extends to all r-leaf claws of Remark 6.2. The source only identifies whether the displayed companion is a cousin, not the counts below. The first version of our manuscript gave a kernel-holonomy argument for the cubic case; the uniform proof below obtains the entire cover automorphism group directly.

Define G=CG_r(n), r>=2,n>=1, L=rn. Its vertices are rim u_m (m modulo 2L), leaves l_a (a modulo L), and centers c_i (i modulo n). Edges are u_m u_(m+1), l_a u_a, l_a u_(a+L), and l_a c_(a mod n). Thus each center is incident with r leaves; the graph has n(3r+1) vertices. Mizzi's CG(n) is r=3.

**Theorem.** The number of non-isomorphic connected simple TF-cousins of CG_r(n) is

| Parameters | Cousins (excluding the graph itself) |
|---|---:|
| n even, any r | 0 |
| n odd >=3, r odd | 2 |
| n odd >=3, r even | 1 |
| n=1, r odd >=5 | 2 |
| n=1, r=3 | 1 (known; reproved below) |
| n=1, r even | 0 |

For odd n the cover is connected. The table counts even the potentially twin-containing r=2,n=1 case, which the source's standing nontriviality hypothesis would exclude. In particular the original question is solved by exactly two cousins for every odd n>=3, and one for n=1.

For odd L, except the Petersen case, the two cousins are the antipodal twist (Mizzi's companion CG'_r(n)) and the reflection twist. For even r and odd n>=3, the unique cousin is the reflection twist. A twist by a base automorphism p of order at most two with no edge v p(v) has adjacency x~p(y) for each original oriented edge xy.

## 2. Cover and quotient principle

Let D=CDC(G), with vertices (v,s), s=0,1, and edges (v,s)(w,1-s) iff vw in E(G). The deck d(v,s)=(v,1-s). If n is even, G is bipartite: color u_m by m mod2, l_a by 1-a mod2, c_i by i mod2. The cover is two copies of G, and no different connected graph has this cover. (A connected non-bipartite graph has connected cover, since walks of either parity can be found by detours along an odd closed walk.) If n is odd, G has an odd cycle: the rim path u_0,...,u_n together with the length-four path u_n,l_n,c_0,l_0,u_0 has odd length n+4, with distinct vertices since r>=2. Hence D is connected.

A strongly switching involution f of connected bipartite D switches colors, satisfies f^2=1, and has no edge x f(x). Its quotient identifies x with f(x). The quotient is simple: no loop by hypothesis, and distinct neighbors of a vertex lie in different f-orbits since all those neighbors have the same color. The map from its CDC to D using the unique color-s representative of each orbit is an isomorphism, by f-invariance. Conversely an isomorphism of CDCs transports the deck to such an f (the connected bipartite coloring is unique up to swap). Two quotients are isomorphic iff their involutions are conjugate: one direction descends a conjugating automorphism, the other lifts a quotient isomorphism canonically to the CDC and conjugates the deck. This reduces the exact count to a conjugacy classification. It also proves that every quotient is connected and non-bipartite for odd n.

## 3. Intrinsic structure of the cover

Assume n odd, except (r,n)=(3,1), which is handled separately. The centers of D are intrinsically recognizable. For r != 3 they have unique degree r, while leaves and rims have degree 3. For r=3,n>=3, centers are exactly vertices belonging to no simple 6-cycle, as follows.

Delete rim-rim edges; the remaining components are 2n trees T(i,s), rooted at (c_i,s), with r leaves on sheet 1-s and 2r corresponding rim vertices on sheet s. The contracted simple graph on the trees for n odd>=3 is the cycle C_(2n): coordinate t modulo 2n determined by t=i mod n and t=s mod2, and adjacent trees have t±1. Rim edges between successive trees form a matching preserving antipodal leaf pairs. The rim-induced graph of D consists of two cycles of length 2L. For r=3,n>=3 these lengths exceed 6. A simple 6-cycle cannot lie wholly within one tree or wholly on the rims. Each maximal nonempty internal tree segment has distinct rim endpoints and length at least two. If just one such segment occurs, the remaining rim-only path has length <=4 and must return to the same tree. Its projected path on C_(2n) moves monotonically: each rim vertex has its two rim neighbors in opposite directions and reversal would repeat an edge. Returning requires at least 2n>=6 steps, impossible. Thus at least two internal segments and two rim edges occur. The length budget forces exactly two length-two internal segments and two rim edges. No center occurs; these cycles join an antipodal pair through its common leaf in each of two matched adjacent trees. Conversely every leaf and rim vertex lies on such a 6-cycle, using a neighboring tree. This proves intrinsic recognition.

In all cases under consideration, leaves are precisely neighbors of centers and the rims are all remaining vertices. Removing rim-rim edges recovers T(i,s) intrinsically, also when n=1 (two trees). Consequently any automorphism preserves the rim set, the partition into center trees, and the antipodal pairing of rim vertices sharing a leaf. Conversely a rim permutation preserving the rim edges, that tree partition, and that pairing extends uniquely to D: it determines each leaf by its rim pair and each center by its tree, and these conditions preserve every edge type.

## 4. Complete automorphism group in rim coordinates

For odd n write rim vertices as (m,q), where q=m+s mod2. The two values of q label the two connected rim cycles, each with coordinate m modulo 2L and edges between successive coordinates. Any rim automorphism has the form

(m,q) -> (epsilon_q m + a_q, q+b mod2),                       (1)

where epsilon_q in {+1,-1}, a_q modulo 2L, b in {0,1}. A rim vertex belongs to T(i,s) iff m=i mod n and q+m=s mod2. Each tree has vertices in both rim cycles (because n is odd, and the 2r rim indices in a tree alternate parity). Preservation of trees requires, for every i,

epsilon_0 i+a_0 = epsilon_1 i+a_1 mod n, and a_0=a_1 mod2.      (2)

Conversely these suffice for preservation: image residues and sheets of every tree agree, and bijectivity follows from (1) and the equal tree sizes. When n>=3, evaluate i=0,1: n divides epsilon_0-epsilon_1, hence the signs are equal, and a_0=a_1 mod2n. When n=1 the signs are unrestricted and only parity equality is required.

The antipodal pairing is J(m,q)=(m+L,q+(L mod2)). If L is even, J acts within a rim cycle, and every dihedral automorphism commutes with its half-turn; there is no additional condition. If L is odd, preservation of J forces equality of the two signs and offsets: equate the images of (m+L,1-q) and J of the image of (m,q), use epsilon L=L mod2L, then vary m. Conversely equality suffices. These conditions characterize the full automorphism group because of the extension principle in §3.

Thus for odd L (except the exceptional Petersen case), Aut(D) is the direct product of the dihedral group of the 2L-cycle with a two-element component switch, of order 8L. For even L,n>=3 the common sign, b, arbitrary a_0, and r offsets a_1 congruent to a_0 mod2n give order 8r^2 n. For even L,n=1 independent signs give order 16r^2.

In (1) the sheet changes by b+a_q mod2, independent of q by (2). A strongly switching involution must therefore satisfy b+a_0 odd. Leaves and centers never have edges within their types, so only rim adjacency can obstruct strong switching. If b=1, images are in different rim components, and no such edge exists. If b=0, the component action is a dihedral involution. Its reflections with odd offset have some adjacent image (solve 2m=a_q-1 mod2L); all rotations of order at most two have offset 0 or L, and the antipodal image is not adjacent for L>=2.

## 5. Conjugacy classification

**Odd L.** By §4 signs and offsets are equal. If b=0, switching requires odd offset, so only the half-turn rotation by L is strongly switching (odd-offset reflections fail). If b=1, switching requires even offset, so the only rotation of order <=2 is the identity, and every even-offset reflection qualifies. The identity rotation with b=1 is d, the half-turn with b=0 is central, and all even reflections with b=1 form a single conjugacy class in the direct product: rotation conjugation changes an offset by any even residue. The two central involutions are distinct and not conjugate to a reflection. There are precisely three classes (sizes 1,1,L).

**Even L and n>=3.** If b=0 the offsets must be odd, rotations of order <=2 are impossible (0 and L are even), and odd-offset reflections fail. Thus b=1 and both offsets are even. With common sign epsilon, the involution condition is a_1=-epsilon a_0 mod2L. If epsilon=+1, congruence a_0=a_1 mod2n forces n|a_0, and evenness then implies 2n|a_0. There are r such rotation-type involutions. Conjugating by a component-preserving rotation with offsets u,v satisfying u=v mod2n changes a_0 to a_0+v-u, making all r conjugate to d. If epsilon=-1, a_1=a_0, with any even offset (L choices); conjugating by a common rotation of offset u changes a_0 to a_0+2u, making all conjugate. They are not conjugate to the rotation type, because the common sign is a homomorphism from the full automorphism group to {+1,-1} and is invariant under conjugation. Thus exactly two classes (sizes r,L).

**Even L and n=1.** Again b=0 is impossible by the odd-offset test separately on each component. For b=1 and even offsets, the two dihedral component actions g_0,g_1 must satisfy g_1=g_0^{-1}; either sign is permitted. There are 2r choices (two signs and r even offsets). All such involutions are conjugate to d: the component-preserving automorphism acting identically on component 0 and by g_0 on component 1 is permitted by (2), and its conjugation of d has actions g_0,g_0^{-1}. Exactly one class.

**Petersen exception (r,n)=(3,1).** Identify G with the graph of 2-subsets of [5], adjacent iff disjoint. Use center {4,5}, rim sequence {1,4},{2,5},{3,4},{1,5},{2,4},{3,5}, and leaves the complements in {1,2,3} of 1,2,3 respectively. This has exactly the required edges. In D, a color-preserving automorphism acts on one sheet preserving the common-neighbor counts: distinct 2-subsets intersect iff they have one common neighbor, otherwise none. Their intersection graph is the line graph of K5, whose cliques of size four are exactly the five stars (a pairwise-intersecting family of 2-subsets not having a common point has at most three members, forming a triangle). Permuting the stars determines the action on each 2-subset, since it is the intersection of two stars. Thus the action is induced by a permutation of [5]. The other sheet is determined by its distinct neighbor sets (a 2-subset is determined by its disjoint 2-subsets). Every permutation extends, and deck swap is central, so Aut(D)=S5 x C2, order 240. A switching involution is deck swap times an involution of S5. Identity and single transpositions are strongly switching, since a 2-subset and its image intersect. A double transposition is not, since a subset picking one element from each swapped pair is disjoint from its image. These give two conjugacy classes, sizes 1 and 10.

## 6. Identification, instability indices and exact count

The conjugacy count minus one is the claimed number of TF-cousins. The d quotient is G. For odd L, the central half-turn class is d times the lift preserving sheets of the base rim antipodal rotation by L (fixing leaves and centers). Its twist changes rim steps from +/-1 to L+/-1, preserving m parity. Relabel u_m by (m mod L)+L*(m mod2). The two parity classes then form two L-cycles, with antipodal leaf pairs becoming equal-residue vertices in opposite cycles. This is exactly the displayed companion of Mizzi. The same identification holds for the Petersen exception, where the antipodal rotation acts as the transposition (4 5) in the 2-subset model. In each reflection class, the representative d times the sheet-preserving lift of index negation produces the known reflection twist. For even r,n odd>=3 it is the unique cousin; the two displayed rim-cycle bases are not cousins in this case, but that does not exclude the reflection.

The instability index of a quotient by f equals its conjugacy class size. Indeed the centralizer of f induces quotient automorphisms, with kernel {1,f} by the two colors, and every quotient automorphism lifts to that centralizer. Thus its order is twice the base automorphism order, and the index is |Aut(D)|/|Cent(f)|. In particular, for odd r,n odd except Petersen, the original and antipodal companion are stable, while the reflection twist has index L and automorphism group order 4. For even r,n odd>=3 the original has index r and its reflection cousin index L (automorphism orders 4rn and 4r); for even r,n=1 the only base has index 2r. The Petersen companion has index 10. These formulas strengthen the original count.

For odd r,n and n>=3 the bases are non-vertex-twin: in G, centers have only leaf neighbors, leaves have a center and two rims, and rims have a leaf and two rims; distinct centers, leaves, or rims have distinct neighbor sets (rim cycle length >=18). Thus D and every quotient are twin-free. The same argument works in other parameter ranges with rim length >4; the r=2,n=1 case is twin-containing but counted here as an extension outside the paper's standing restriction.

## 7. Verification and scope

The proof is analytic for all parameters. The accompanying sanity checks confirm the cubic case and additional noncubic examples; independent finite automorphism counts for (r,n)=(2,1),(4,1),(5,1),(2,3),(3,3),(4,3) agreed with the predicted order and number of strong involutions. Generic quotient-isomorphism search was stopped in a larger symmetric example after timeout; the analytic conjugacy proof is the certificate, not that search. The paper's v4 credits the reflection construction to Rózhoň and Šámal and leaves the exact count open. Broader novelty search (especially Bolzano and related covering theory) and two independent reviews remain. Review should focus on intrinsic center identification, the necessity/sufficiency of (2), the antipodal pairing constraint and conjugacy classification. Do not count the theorem as internally verified yet.
