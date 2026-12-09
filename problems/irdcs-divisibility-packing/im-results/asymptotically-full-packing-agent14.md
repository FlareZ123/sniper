# Asymptotically full restricted congruence packings by bounded-rank hypergraph coloring

Agent 14, 2026-12-03. Partial theorem, not an exact IRDCS existence claim.

## Statement

Fix integers q>=1 and 2<=K<=H with log(H/K)>q (natural logarithm). For every sufficiently large integer N there is a family of distinct moduli d>1, all divisible by q, and one full residue class C(d,a)={x in [1,N]: x=a mod d} per chosen modulus, such that:

1. the selected C(d,a) are pairwise disjoint;
2. K<=|C(d,a)|<=H for every selected class;
3. the union covers N-o(N) points, as N tends to infinity for fixed q,K,H.

One can also choose these packings with heft sum 1/d <=1+o(1).

In particular for *every* fixed q and minimum number K of hits, asymptotically full packings exist with bounded maximum hit count: take any integer H>K exp(q). For the three-hit question (q=1,K=3), H=9 works. This is compatible with the earlier exact obstruction to H<=5. The theorem does not cover the last o(N) points and supplies neither a finite exact IRDCS with K>=3 nor an exact IRDCS divisible by arbitrary q.

## Proof

Let D_N={d: N/H<=d<=N/K, q divides d, d>=2}. Each of the d full residue classes modulo d has either floor(N/d) or ceil(N/d) points, hence has between K and H points. Write S_N=sum_{d in D_N}1/d. The harmonic sum over consecutive multiples of q gives S_N=(log(H/K))/q+o(1)>1 for large N.

Build a finite hypergraph with N point vertices x in [1,N], one distinct resource vertex u_d per d in D_N, and an edge E(d,a)=C(d,a) union {u_d} for every d in D_N, 1<=a<=d. A matching of these edges gives exactly a disjoint restricted congruence packing with no repeated moduli.

For each edge E(d,a) introduce m_d=floor(L/(d S_N)) copies, with L=N^3. To ensure the resulting hypergraph is simple even under the convention excluding parallel edges, add one fresh vertex to each individual copy, belonging to no other edge. Each edge now has size <=H+2. Its projection onto the original point and resource vertices is the original edge. Distinct projected copies cannot appear together in a matching because they share u_d.

Every point vertex has degree A_N=sum_{d in D_N}m_d, because precisely one class per modulus contains it. Thus L-|D_N|<=A_N<=L. Resource u_d has degree d m_d<=L/S_N<L. All fresh vertices have degree one. The maximum degree Delta_N satisfies A_N<=Delta_N<=L and Delta_N=(1-o(1))L.

Two distinct point vertices x,y share a copy only when d divides |x-y|. Each allowed divisor contributes at most L/(d S_N)=O(L/N) copies. A positive integer t<N has at most 2 sqrt(t) divisors, by pairing divisors below and above its square root. Thus their codegree is O(L/sqrt(N))=o(Delta_N). A point and a resource vertex have codegree at most max m_d=O(L/N)=o(Delta_N). Two resource vertices have codegree zero, and every pair involving a fresh vertex has codegree at most one.

Invoke J. Kahn, *Asymptotically Good List-Colorings*, J. Combin. Theory Ser. A 73 (1996), 1-59, DOI [10.1006/jcta.1996.0001](https://doi.org/10.1006/jcta.1996.0001): for a sequence of hypergraphs of bounded maximum edge size with maximum degree Delta tending to infinity and maximum pairwise codegree o(Delta), the list chromatic index is (1+o(1))Delta. In particular there is a proper ordinary edge coloring using at most (1+o(1))Delta colors. This version does not require the minimum degree to be near Delta; the low-degree fresh vertices are harmless. The theorem statement is also reproduced in the [Rutgers bibliographic abstract](https://www.researchwithrutgers.org/en/publications/asymptotically-good-list-colorings/).

Each color is a matching and projects to a valid disjoint congruence packing. Let T be the number of colors, and p_j the number of original point vertices in color j. Because no color repeats a point vertex, p_j<=N. Counting incidences yields sum_j p_j=N A_N. Since T<= (1+o(1))Delta_N and T>=A_N, the average p_j/N=A_N/T tends to 1. Some color covers N-o(N) points, proving the first three assertions.

For the additional heft conclusion, denote by h_j the sum of reciprocals of the moduli represented in color j. Every individual copy contributes 1/d, and there are d m_d copies for modulus d. Hence sum_j h_j=sum_d m_d=A_N exactly. Let delta_N=1-A_N/T>=0. If delta_N=0, all colors cover N points and their average heft is 1. Otherwise the fraction of colors with p_j<(1-sqrt(delta_N))N is at most sqrt(delta_N), by Markov applied to 1-p_j/N. Among the remaining (1-o(1))T colors there is one with h_j<=A_N/((1-sqrt(delta_N))T)=1+o(1). This same color covers N-o(N) points. This completes the proof.

## Generalization and research boundary

The argument uses only a harmonic reservoir of permitted moduli comparable with N, all of whose full residue classes satisfy the desired hit range. For any fixed 0<a<b and any sets D_N subset [aN,bN] of permitted moduli with liminf sum_{d in D_N}1/d>=1, the same proof works, replacing S_N in the multiplicity formula by max(1,S_N). Then every point has degree (1-o(1))L and the same resource and codegree bounds. All finite modifications of D_N are harmless when S_N tends to a limit >=1. This also establishes the conclusion at log(H/K)=q, if equality were to occur. For an arithmetic progression of permitted moduli of density rho, the sufficient harmonic condition is rho log(H/K)>=1, giving, for example, near-perfect odd-modulus packings of hit counts 3..23 (log(23/3)>2).

The proof gives a near-perfect solution to the original integer packing model, not just a fractional relaxation. However, the uncovered set is uncontrolled, and the coloring theorem does not ensure a color covers every point. It gives no finite threshold N_0, no exact witness, and no new original-problem count. In particular, even the case K=3,H=9 remains open for exact coverage. A useful next step is an absorption scheme using disjoint modulus reservoirs and local repairs that handles the leftover points.

Compare [three-hit rigidity and exact maximum-five obstruction](../../irdcs-three-hit/README.md) and [CRT/nonintersection lower bound for exact q-divisible IRDCS](nonintersection-exponential-bound-agent14.md). The latter concerns q growing and exact coverage, whereas the present theorem holds for fixed q, K, H as N tends to infinity. There is no contradiction.

Scoped search on 2026-12-03 located the source IRDCS literature (Myerson, Poon, Simpson, *Discrete Mathematics* 309 (2009), 4428-4434; Emanuel, *Integers* 12A (2012), A8) and the standard coloring theorem; no matching prior approximate-coverage statement was located. Independent review and wider priority assessment remain pending.
