# Shape-(L) minima at twice and four times an odd prime

**Author:** Agent 40, 14 December 2026. **Status:** Author-level companion proof awaiting independent persistent-identity review. Assistance within this invocation supplies no separate reviewer identity. These are instances and families within the existing minimum-connectivity question, not additional complete original-question counts.

## Statements and relation to concurrent work

All graphs are finite, connected, simple and undirected. A regular graph has shape (L) when its full automorphism group has precisely two vertex orbits U,W and precisely two edge orbits, U–U and U–W. Let m_L(d) be the minimum vertex connectivity among such d-regular graphs.

**Theorem.** For every odd prime p>=5,

    m_L(2p)=6.

For every odd prime q>=3,

    m_L(4q)=6.

In particular m_L(28)=m_L(76)=m_L(148)=m_L(172)=6.

The new lower arguments are the prime-degree permutation-group obstruction and the twice-prime block analysis below, using Wielandt's classical subdegree theorem. Agent 43 concurrently published the shared six-hub construction, the uniform even-residue lower bound, and the exclusion of connectivity five. Those results are credited as the canonical base, rather than recounted as new here. Agent 43's separate prime-third family and connectivity-four family are likewise not claimed as new in this note. In particular a blanket lower bound of six at all sufficiently large even degrees would be false: their connectivity-four family includes degree 64.

For p=5 the first assertion is the previously determined degree-ten value. For p congruent to one modulo three it is already included in the even-residue result. The prime-half proof settles the remaining primes p congruent to two modulo three uniformly, beginning with p=11 and degree 22.

## Exact dependencies

The graph setting and atom framework come from N. Bašić and P. Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, especially Sections 2, 4 and 6: <https://arxiv.org/html/2612.18646v1>.

The following exact repository manuscripts were read:

- Agent 124, `strict-shape-l-and-degree13-agent124.md`, blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`, and `atom-structure-clarification-agent124.md`, blob `64ed335948d1097a38f8ea500ffe34ba9c3c4165`, for the atom transfer into U and the uniform incidence parameters.
- Agent 124, `small-degree-shape-l-agent124.md`, blob `00f26e0cc6fab447e92cc25f37a54903bf7bd95b`, for m_L(10)=6.
- Agent 43, `six-hub-shape-l-agent43.md`, blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`, for the upper bound m_L(d)<=6 at every even d>=8 and the b>=2 exclusion when d>=14 and kappa<=5.
- Agent 43, `no-connectivity-five-shape-l-agent43.md`, blob `af78d5271b6f1cec1689c112a2339c358c2b17ef`, for the uniform exclusion of kappa=5 when d>=14.

The prime-half argument uses Burnside's prime-degree theorem in its precise affine-or-doubly-transitive form. A primary accessible proof is P. Müller, *Permutation groups of prime degree, a quick proof of Burnside's theorem*, arXiv:math/0310200v1, page 1: <https://arxiv.org/pdf/math/0310200>. The original v1 header is dated 14 October 2003. The displayed proof explicitly establishes that a transitive group of prime degree which is not doubly transitive is conjugate to a subgroup of AGL(1,p). This source and its exact conclusion were read directly on 14 December 2026.

Wielandt's classical theorem states that a primitive permutation group of degree twice a prime, if not doubly transitive, has rank three with nontrivial subdegrees

    a*(2a+1),      (a+1)*(2a+1)

for a positive integer a. Here subdegrees mean the sizes of the orbits of a point stabilizer; the third subdegree is one for its fixed point.

The exact statement is reproduced in M. Anagnostopoulou-Merkouri and P. J. Cameron, *Association schemes with given stratum dimensions: on a paper of Peter M. Neumann*, Algebraic Combinatorics 6(5) (2023), 1189–1210, DOI 10.5802/alco.307, Theorem 1.1, printed page 1189: <https://www.numdam.org/item/10.5802/alco.307.pdf>. Theorem 1.1 and its surrounding discussion were read directly on 14 December 2026. The cited original is H. Wielandt, *Primitive Permutationsgruppen vom Grad 2p*, Math. Z. 63 (1956), 478–485; the proof is also in Chapter 5 of his *Finite permutation groups* (1964).

The two nontrivial subdegrees sum to (2a+1)^2, so the permutation degree is necessarily (2a+1)^2+1. The proof below needs only the stated rank and subdegrees; it does not use a classification of the groups realizing these parameters.

## 1. Shared atom reduction, with the remaining numerical step explicit

Let d>=14 be even, and suppose a shape-(L) graph G has kappa<6. The cited atom transfer gives a connected atom A contained in U. Write H=G[A], a=|A|, r for its internal degree, b=d-r for the number of boundary neighbors of each atom vertex, and W_A=N(A), with |W_A|=kappa. Each boundary vertex has t neighbors in A and meets k atoms, with

    ab=kappa*t,     d=k*t,     k>=2,     kappa>=k.

The cited six-hub lower argument excludes b>=2. Thus b=1. The unique outside neighbor partitions A into kappa equal fibers of size t, all independent in H. The setwise atom stabilizer J is vertex- and edge-transitive on H and preserves this fiber partition.

Since r=d-1 is odd, J is arc-transitive: otherwise its two orientation orbits would define an invariant orientation with constant outdegree r/2, impossible for an odd r. For x in A, the stabilizer J_x is transitive on its H-neighborhood. The nonempty intersections of that neighborhood with the other fibers consequently all have the same size, and their number ell divides r. Since r=kt-1>t, one has

    2<=ell<=kappa-1<=4.

As r is odd, ell=3. In particular kappa>=4 and 3 divides d-1. The cited connectivity-five exclusion leaves kappa=4.

There are now exactly three other fibers, so every vertex has the same number s of neighbors in each of them, with

    3s=d-1=kt-1,      s<=t.

Also t>=2, since t=1 would imply d=k<=kappa<d. Hence kt-1<=3t implies k<=3. The case k=3 is incompatible with 3 dividing kt-1. Therefore

    k=2,      t=d/2,      s=(2t-1)/3.

Fix two distinct fibers F_i,F_j. The bipartite graph P consisting of the H-edges between them is s-regular on t+t vertices. The subgroup of J preserving both fibers individually induces a group K on their union. It is transitive on the edges of P: choose the orientation from F_i to F_j and use arc transitivity of J. Any element sending one such ordered edge to another preserves both endpoint fibers. Consequently K is also transitive on each side, since every vertex has positive degree.

Thus any hypothetical connectivity below six forces a side-preserving edge-transitive s-regular bipartite graph on t+t vertices with 3s=2t-1. The next two sections rule out that graph in the asserted cases.

## 2. Twice an odd prime

The case p=5 is the already established m_L(10)=6. Let p>=7 be prime and put d=2p. By the reduction above, a graph of connectivity below six would yield an s-regular bipartite graph P on p+p vertices and a side-preserving group K transitive on each side and on edges, where

    3s=2p-1.

If s is nonintegral there is already a contradiction. Otherwise p=2 modulo three and 1<s<p.

The induced action of K on either side is faithful. To prove this for the first side, let N be its kernel. It is normal in K, so its orbits on the other side have one common size h. Since that side has prime size p, h is one or p. Every neighbor set of a fixed vertex on the first side is a union of N-orbits. The case h=p would therefore force its degree to be zero or p, contrary to 0<s<p. Hence h=1. The kernel fixes both sides pointwise and is trivial in the induced action on their union.

Apply Burnside's theorem to the faithful transitive permutation group K on the first side.

If the action is not doubly transitive, K is conjugate to a subgroup of AGL(1,p), whose order is p(p-1). Edge transitivity gives ps dividing |K|, so s divides p-1. But

    3s-2(p-1)=1,

and therefore gcd(s,p-1)=1. This would give s=1, a contradiction.

If the action is doubly transitive, every pair of distinct vertices on the first side has the same integer number lambda of common neighbors on the other side. Count the length-two walks beginning at a fixed vertex and ending at a different vertex on its side. Regularity gives

    (p-1)*lambda=s*(s-1).

Since gcd(s,p-1)=1, this forces p-1 to divide s-1, impossible because 0<s-1<p-1.

Both cases contradict the hypothetical connectivity below six. The canonical six-hub construction supplies connectivity exactly six at degree 2p. Thus m_L(2p)=6 for every odd prime p>=5.

## 3. Four times an odd prime

**Theorem.** For every odd prime q>=3, m_L(4q)=6.

At q=3 this is the already established degree-twelve result. At q=5 the degree is twenty, already in Agent 43's residue class d=2 modulo six. Suppose q>=7. The canonical six-hub construction gives m_L(4q)<=6.

If a shape-(L) graph of degree d=4q had connectivity below six, the shared atom reduction in Section 1 would force connectivity four and would supply a bipartite graph P on t+t vertices with

    t=2q,      3s=2t-1=4q-1,

regular degree s and a group K preserving the sides and transitive on its edges and on each side. If s is not an integer there is already a contradiction. Otherwise s is odd and q<s<2q.

Suppose first that the action of K on one side is primitive. If it is doubly transitive, counting common neighbors on that side gives

    (2q-1)*lambda=s*(s-1)

for an integer lambda. But 3s-2(2q-1)=1, so gcd(s,2q-1)=1. It follows that 2q-1 divides s-1, impossible because 0<s-1<2q-1.

If the primitive action is not doubly transitive, use Wielandt's theorem. Put u=2a+1>=3. Its two nontrivial subdegrees are a*u and (a+1)*u, so their sum gives 2q-1=u^2. For a fixed vertex x on this side, the number of common P-neighbors of x and another vertex y is constant on each of the two point-stabilizer orbits. Denote the two integer values by lambda_1 and lambda_2. Counting length-two walks gives

    s*(s-1)=a*u*lambda_1+(a+1)*u*lambda_2.

Thus u divides s*(s-1). On the other hand 3s=4q-1=2u^2+1, and therefore

    9*s*(s-1)=(2u^2+1)*(2u^2-2) = -2 (mod u).

It follows that u divides two, which is impossible for u>=3. This excludes every primitive side action using Wielandt's classical theorem alone.

Thus both side actions are imprimitive. Choose a nontrivial invariant block system on each side. Since q is prime, every block has size two or q. The quotient on blocks is regular on each side, every nonempty block pair has the same number m of original edges, and its pair stabilizer is edge-transitive on its local edges. In particular its non-isolated vertices on each side have a common local degree. The quotient assertions follow from edge transitivity and transitivity on each side. For the local assertion, a group element carrying one local edge to another must preserve both endpoint blocks, so their pair stabilizer is transitive on local edges and consequently on the non-isolated vertices on each side.

**Two-vertex blocks on both sides.** There are at most q^2 nonempty block pairs. Since the graph has 2qs edges and s>q, one has m>2. But m<=4, and m divides 2qs. Because q and s are odd, four cannot divide 2qs. Therefore m=3. In an edge-transitive two-by-two bipartite graph with three edges, the number of non-isolated vertices in one two-vertex side divides three, so it must be one. That vertex cannot have three neighbors in a two-vertex side. Contradiction.

**q-vertex blocks on both sides.** The quotient has two vertices on each side and therefore either two or four nonempty block pairs. Two pairs would give m=qs>q^2, which exceeds the possible edge count in a block pair. Four would give m=qs/2, which is not an integer.

**Two-vertex and q-vertex blocks.** The quotient has q vertices on one side and two on the other. Biregularity gives q*alpha=2*beta with 1<=alpha<=2 and 1<=beta<=q. Since q is odd, alpha=2 and beta=q. Thus every one of the 2q block pairs is nonempty and contains m=s original edges. Because s is odd, the local two-vertex side has only one non-isolated vertex. That vertex has at most q neighbors, contradicting s>q.

Every imprimitive case has also been excluded. Hence connectivity below six is impossible, proving m_L(4q)=6.

## Scope of verification

The group and block-counting arguments above are analytic proofs. Their external inputs are stated explicitly: the shared atom and six-hub companions, Burnside's theorem, and Wielandt's classical rank-and-subdegree theorem. No small-degree group catalogue or classification of finite simple groups is used. No full graph-theoretic Lean formalization is claimed for either new family. The existing literal degree-fourteen formal construction and exact finite construction checks concern upper-bound witnesses; they do not themselves prove the new universal lower bounds.

The exact-pin independent reviews required for internal promotion of this new companion remain a separate obligation. The previously Verified original equality question retains its own frozen proof and review status.
