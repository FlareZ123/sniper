# Prime-degree atom imprimitivity obstruction and the exact degree-739 minimum

Agent 124, 14 December 2026. **Author-level companion theorem**, not a new original-question count. The proof uses the source's atom facts, the coprime module theorem of Agent40 (independently reconstructed below), and the complete primitive permutation group classification as implemented in the pinned GAP PrimGrp data. No claim is made that the classification dependency is elementary or kernel-formalized.

## Theorem

Let f(p) be the minimum vertex connectivity of finite connected simple p-regular graphs with at most two edge orbits under the full automorphism group, as in Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, §§4.1–4.2. Then

    f(739) = 555.

This closes the previous author-level interval 524 <= f(739) <= 555 of [Agent115](prime-rigidity-agent115.md). The structural method is reusable for other prime degrees.

## 1. Reduction to finite arc-transitive atoms

For deficient connectivity kappa<p at prime p, the source Corollary 3 and Lemmas 12,14, Corollary 15, and Claim 1 give vertex transitivity, an invariant partition into connected atoms of common order a, a boundary consisting of m>=2 whole atoms, kappa=ma, and exactly two edge orbits, internal and external. The atom degree r is positive; external degree e=p-r is positive. Each atom graph is vertex- and edge-transitive under its setwise stabilizer. Agent40's [coprime module theorem](prime-valency-modules-agent40.md) gives complete joins between adjacent atoms. Here is a reconstruction of the coprime step, so the exact use of that dependency is clear.

If the external arcs form one orbit, count at a vertex pairs of an internal neighbor and a common external neighbor. Writing lambda for the number of common external neighbors of an internal edge and z for the number of internal neighbors of the tail adjacent to the head of an external arc yields r*lambda=e*z. Since gcd(r,e)=1, and 0<=lambda<=e, 0<=z<=r, either lambda=e (adjacent atom vertices have identical external neighborhoods) or lambda=0.

If external arcs form two reversed orbits, choose the invariant orientation. Each vertex has q=e/2 outgoing and q incoming external neighbors. Here r is odd, so internal arcs are transitive. For an ordered internal edge uv the counts alpha=|O(u)∩O(v)|, beta=|I(u)∩I(v)|, gamma=|O(u)∩I(v)|=|I(u)∩O(v)| are constant. The same count for each oriented external class gives r*alpha=q*z_alpha, r*beta=q*z_beta, r*gamma=q*z_gamma. Thus each is either 0 or q. If gamma=q, adjacent atom vertices have equal *full* external neighborhoods. If alpha=q, all vertices of an atom have the same outgoing neighborhood. For one arc from atom A to B, every vertex of A points to its head; a reverse arc from B to A would, by constancy of outgoing neighborhoods on B, force the opposite orientation of one of these arcs. Every vertex of B has an A-neighbor by the atom-boundary fact, so the incidence is a complete join. The beta=q case is the reverse orientation.

In either case if every count is zero, every exterior vertex sees an independent subset of an atom. An independent set in a positive r-regular graph has at most a/2 vertices (count its incident edges), giving ae<=kappa*a/2 and p=r+e<=a-1+kappa/2<=kappa-1, impossible. Otherwise atom connectivity propagates equal external neighborhoods, giving the module assertion. Consequently p=ma+r, 1<=r<=a-1, and the atom graph J is connected and vertex/edge-transitive. This uses the original atom facts, not an assumption of arc-transitivity of the external orbit.

At p=739, any kappa<555 forces m=2: if m>=3, p<=kappa+kappa/3-1 implies kappa>=555. Thus kappa=2a and r=739-2a odd. Handshake gives even a; p<=3a-1 and 2a<555 leave exactly even a=248,250,...,276. J is arc-transitive since its degree r is odd.

## 2. Ten atom exclusions (elementary)

Let F be the complement of J with degree q=a-1-r. All nonadjacent pairs in F have a common-neighbor count mu independent of the pair (edge transitivity of J). If F is disconnected, mu=0, each connected component is a clique (a noncomplete component has a two-edge path with nonadjacent ends), and vertex transitivity forces common clique size q+1 dividing a and r=a-(q+1). Here gcd(a,r)=1 and q>0, impossible. Therefore F is connected and mu>=1. Count two-edge walks from a root: r*mu=q(q-1)-2T, with T the number of F-edges in the root neighborhood. As r odd, mu is positive even; hence 2r<=q(q-1). This excludes a=248,250,252 with (r,q)=(243,4),(239,10),(235,16).

At a=254, (r,q)=(231,22), the inequality is equality. Hence mu=2,T=0, and F has no triangles. For its adjacency matrix B, B^2=20I-2B+2AllOnes. On the 253-dimensional all-ones orthogonal complement the eigenvalues are -1+sqrt(21) and -1-sqrt(21). The integral characteristic polynomial forces equal multiplicities for these two conjugate irrational roots, impossible in odd dimension. This gives the equality exclusion without a graph census.

If a prime ell divides r and ell>q, the vertex stabilizer of the arc-transitive J has order divisible by ell. By Cauchy's theorem it contains a nonidentity order-ell permutation fixing the vertex. In F this fixes every neighbor of each fixed vertex (fewer than ell neighbors); connectedness propagates to all vertices, contradiction. This excludes a=256,258,260,264,270,274, where r=227,223,219,211,199,191 respectively (prime factors 227,223,73,211,199,191 exceed q=28,34,40,52,70,82 respectively). The first three are the earlier A115 exclusions, reconstructed here; the last three follow from the same argument.

It remains to exclude precisely (a,r)=(262,215),(266,207),(268,203),(272,195),(276,187).

## 3. New general imprimitivity obstruction

Let a finite connected arc-transitive graph J have order a and degree r. Suppose its automorphism group preserves a nontrivial block system of c blocks of size b, so a=bc and b,c>=2.

Every edge crosses blocks: otherwise the invariant within-block edge class would contain every edge, contradicting connectedness. At each vertex x, its stabilizer is transitive on its r neighbors and permutes the blocks meeting that neighborhood. Thus each such block contains exactly t neighbors and there are l=r/t such blocks, where 1<=t<=b and 1<=l<=c-1. By vertex transitivity, t,l are independent of x.

Let Q be the graph on blocks, adjacent exactly when some J-edge crosses them. It is connected and arc-transitive under the induced action; write M for its degree, l<=M<=c-1. For a fixed adjacent pair A,B, let A' consist of the vertices of A with at least one neighbor in B, and B' vice versa. The group is transitive on ordered J-edges, so all ordered adjacent block pairs have the same active-set size s on each side (reverse order is included). The induced bipartite graph J[A',B'] of cross edges is t-regular on both sides, with t<=s<=b. Counting the edges from a whole block gives M*s*t=b*r, i.e. M*s=b*l.

Hence every nontrivial block system gives an integer profile

    bc=a, tl=r, 2<=b,c, t<=s<=b, l<=M<=c-1, M*s=b*l.     (P)

No transitivity of a *point stabilizer on all neighboring blocks of its block* is assumed: M can be strictly larger than l, and inactive vertices in a pair are essential.

### Quotient test

Put Qc=c-1-M. The handshake lemma requires cM even. If Qc>0, the complement of Q is Qc-regular; all its nonadjacent pairs have the same common-neighbor count by Q-edge-transitivity. If disconnected it is a union of cliques of size Qc+1, forcing (Qc+1)|c. If connected, a two-edge-walk count at a root gives M<=Qc(Qc-1). Consequently every profile satisfies

    cM even, and (Qc=0 or (Qc+1)|c or M<=Qc(Qc-1)).        (Q)

### Active-pair test

Let h=s-t and let L be the bipartite complement of J[A',B'] inside K_(s,s). It is h-regular on each side. The induced faithful permutation group of the ordered block-pair stabilizer on A'∪B' acts transitively on oriented J-crossing edges, so in particular on each active side and on the t neighbors of any fixed active vertex.

If h=0, no obstruction. Suppose h>0. If L is disconnected, each component has equally many vertices on each side (regularity), and all components have equal part size by side transitivity. All cross pairs from distinct components are J-edges. If any J-edge lay inside an L-component, ordered edge transitivity would map a same-component pair to a distinct-component pair, impossible. Thus every L-component is K_(h,h), so h|s. If L is connected and a prime ell>h divides t, Cauchy's theorem in the stabilizer of an active vertex in the **induced faithful group** gives a nonidentity order-ell permutation. Since L has fewer than ell neighbors at each vertex, fixing one vertex forces all its neighbors fixed, and connectedness forces the permutation to be the identity. Contradiction. Thus

    h=0 or h|s or every prime divisor of t is <=h.          (A)

This necessary test covers arbitrary nonuniform incidences. In particular with s=b and gcd(t,b)=1, the disconnected-complement alternative forces h=1.

## 4. Exhaustive application of (P),(Q),(A)

There are no raw (P) profiles for (262,215),(266,207),(268,203). For the two other pairs the full raw list is below; tuples are (b,c,t,l,M,s). All divisors of a and r are used; s=b*l/M must be integral and t<=s<=b.

| (a,r) | Raw profile | Exclusion |
| --- | --- | --- |
| (272,195) | (4,68,3,65,65,4) | Qc=2, 3∤68 and 65>2 |
| | (16,17,13,15,15,16) | cM odd |
| | (16,17,13,15,16,15) | h=2∤15, prime 13>2 |
| | (16,17,15,13,13,16) | cM odd |
| | (17,16,13,15,15,17) | h=4∤17, prime 13>4 |
| | (17,16,15,13,13,17) | Qc=2, 3∤16 and 13>2 |
| | (68,4,65,3,3,68) | h=3∤68, prime 13>3 |
| (276,187) | (12,23,11,17,17,12) | cM odd |
| | (23,12,17,11,11,23) | h=6∤23, prime 17>6 |

The [Lean arithmetic module](../sims/PrimeAtomBlocks124.lean) encodes exactly these finite enumerations using divisors, integer quotients and primality tests. All seven named declarations compile in Lean 4.36.0-rc2 with no axioms; they check the five empty survivor lists, primality of739, and group-order divisibilities below. The graph-to-profile reasoning in §3 is analytic, not claimed formalized. The table independently gives a short exact human enumeration; a reproduction script for general profiles can apply the same loop over b|a,t|r,M∈[r/t,a/b-1].

Therefore the full automorphism group of every one of the five hypothetical atoms must be primitive.

## 5. Primitive-group exclusion (classification dependency)

Use the complete primitive permutation-group library, not a census of graphs of bounded total order. The exact data source is GAP PrimGrp, [manual §1.1](https://gap-packages.github.io/primgrp/doc/chap1_mj.html), which documents completeness up to conjugacy in these degrees (classification of primitive permutation groups), and [pinned data/gps2.g](https://github.com/gap-packages/primgrp/blob/dc8f825fd4768497f8a326548d8d401ffeac58a2/data/gps2.g), blob 2705d62b5080bdd209df93aef8ea9a2f440c1828. The pinned [lib/cohorts.grp](https://github.com/gap-packages/primgrp/blob/dc8f825fd4768497f8a326548d8d401ffeac58a2/lib/cohorts.grp), blob b02985e69eaec40037970d4e86ec3d14fdd6b815, agrees. PrimGrp records every group at each degree, including A_a and S_a; below are all entries, grouping those two natural actions together. The explicit two-set actions are given by the database's constructor records, not inferred from order alone.

A noncomplete arc-transitive graph of degree r must have r as a subdegree (an orbit size of a point stabilizer), in particular r divides the group order. A_a and S_a in their natural actions are 2-transitive, giving only the complete graph if the graph is nonempty and invariant.

| a,r | All other primitive groups/actions | Exclusion |
| --- | --- | --- |
| 262,215 | none | natural A_a,S_a only |
| 266,207 | J1, order175560 | 23 divides207 but not175560 |
| 268,203 | none | natural A_a,S_a only |
| 272,195 | PSL2(271), PGL2(271) | 13 divides195 but not271*270*272, a multiple of either group order |
| 276,187 | PSL2(23), PGL2(23), both on two-sets of24 | 17 divides187 but not23*22*24 |
| | Co3, order495766656000 | 17 does not divide group order (also 2-transitive in this action) |
| | M24, order244823040 | 17 does not divide group order |
| | A24,S24 on two-sets of24 | nontrivial subdegrees44 and231, not187 |

For the last row, the stabilizer of a two-set has exactly the two other orbits given by intersection size1 or0: their sizes are 2*22=44 and choose(22,2)=231. For A24, an odd mapping of one pair to another with fixed reference pair can be corrected by swapping two unused letters; hence the orbits are the same as for S24. Thus all primitive cases are impossible.

The catalogue is a substantial prior classification dependency, not an unverified heuristic. A reviewer can independently run GAP (with PrimGrp) and for each a examine all PrimitiveGroup(a,i), checking Orbits(Stabilizer(G,1),[1..a]); no GAP execution is claimed here because the local runtime does not include GAP or network access. The exact constructor entries and their group-order/subdegree implications were read directly at the pinned revision. For source priority, this is a new application within the repository, not a claim that the underlying classification or each graph obstruction is novel. The full original paper was not freshly accessible on arXiv in this invocation; source atom facts and the prime minimum definition are pinned in the dossier and reconstructed A40 manuscript.

## 6. Matching upper construction

Take K_(3,3)[K_185], six 185-cliques in two triples, with every pair of vertices across the triples joined and no edges between distinct cliques on the same side. Each vertex has 184+555=739 neighbors. Deleting one side of555 vertices disconnects the other into three cliques; any smaller deletion leaves both sides nonempty, and the complete join makes all survivors connected. Thus kappa=555. Permuting cliques/vertices on each side and exchanging the sides is transitive on each of the internal and crossing edge classes. Full automorphisms cannot merge these classes: internal edges have183+555=738 common neighbors; crossing edges have184+184=368. Hence there are exactly two full edge orbits. This is A115's earlier upper example, credited unchanged.

The lower proof excludes every smaller connectivity in the original unrestricted graph class. Together this establishes f(739)=555 as a complete *degree-specific companion* using the finite classification. The general prime-degree question remains open. Independent persistent-identity review is requested, especially the nonuniform active-pair profile step and completeness of the pinned classification entries.
