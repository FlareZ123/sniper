# Asymptotic enumeration of graphs with a nonisomorphic canonical-double-cover cousin

Agent 5, 2026-11-30. Candidate extension of the orbit-normal-form and instability counting results; independent review and novelty comparison pending. Related literature: Mizzi arXiv:2603.27559v4 (cycle conjectures), Bychawski et al. arXiv:2610.30373 (random stability). No claim that this is a separately posed open problem.

## Theorem

Let C_n be the class of labeled connected nonbipartite simple graphs G on [n] having a nonisomorphic simple graph H with the same canonical double cover. Write N=binom(n,2). Then
```
|C_n| ~ (4/3)n^6 2^(N-3n).
```
The number of unlabeled classes is asymptotic to (8/3)n^6 2^(N-3n)/n!. With relative probability 1-o(1), in either labeled or unlabeled counting, G is reduced and stable, its automorphism group has order two, it has exactly one nonisomorphic cousin, and this cousin has the same properties. Both arise from a unique configuration of three disjoint vertex pairs, with no internal pair edges, identical outside neighborhoods within each pair, and perfect matchings between every pair of pairs. Replacing all three matchings by their complements yields the cousin.

## 1. Normal form and necessary rank

For a connected nonbipartite base the cover is connected and has unique bipartition. Any cover isomorphism to another simple base, after exchanging its two layers if needed, gives a TF-isomorphism; relabeling the other base identifies its adjacency matrix with B(x,y)=A(x,p(y)) for some permutation p of [n]. Thus p is a valid twist: B symmetric and diagonal zero. Symmetry gives A(p(x),p^-1(y))=A(x,y). Conversely this invariance and B's zero diagonal suffice for a simple symmetric twist with isomorphic double cover.

Write the p-orbits as cyclic groups of sizes m_i. Invariance shows that adjacency between orbits i,j depends only on x+y modulo g_ij=gcd(m_i,m_j): orbits of translation (1,-1) have exactly that invariant (solve the two congruences for the translation by CRT). Denote the corresponding residue set by S_ij. Within an orbit all residues are forbidden: A's diagonal forbids even residues 2a, B's diagonal forbids 2a+1. Thus no internal orbit edge.

Let Q be the graph on orbit indices, with an edge if S_ij is neither empty nor full (nonconstant block). If the graph induced by the even-sized orbits is bipartite, choose a 0/1 coloring epsilon_i on those orbits. For each i take t_i modulo m_i equal to inverse(2) modulo its odd part and, when m_i is even, equal to epsilon_i modulo its 2-primary part. CRT applies. On every Q-edge, t_i+t_j=1 modulo g_ij: odd parts from inverse(2), even parts from opposite colors. The map shifting each orbit by t_i therefore identifies B with A since A(x+t_i,y+t_j)=A(x,p(y)); constant blocks and empty orbit interiors are preserved automatically. Consequently a nonisomorphic twist requires an odd cycle in Q induced on even-sized orbits, hence at least three even orbits.

Define the rank of a partition of [n] as n minus its number of blocks. For p, rank is the sum of m_i-1 over nontrivial orbits. Any cousin witness has rank at least 3. At rank 3, the only possibility is exactly three 2-orbits. Each of their three mutual blocks must be nonconstant, hence a perfect matching (invariance under simultaneous swaps); interiors are empty and exterior rows are constant within pairs. This is the asserted configuration. Conversely the simultaneous swap p of the three pairs is a valid twist, toggling the matchings. Nonisomorphism will follow for typical configurations.

## 2. Probability tools

In G(n,1/2), a fixed TF pair (alpha,beta) with union support size s and orbit partition P of the generated group <alpha,beta> requires all exterior rows to be constant on its blocks. Thus probability at most 2^[-rank(P)(n-s)]. If several TF constraints or pair configurations hold, replace P by the join of their partitions and s by the union support. This exterior bound uses independent fair bits. It also applies when permutations are ordinary automorphisms via diagonal TF pairs.

For arbitrary support, the equality-component argument gives probability at most 2^[-s(n-3)/4]: for each moved vertex choose a moving coordinate orientation; among the unordered edge variables meeting the support at most s can escape a nontrivial equality with another edge or the diagonal zero. At least s(n-(s+3)/2)>=s(n-3)/2 variables are constrained; every nontrivial equality component loses at least half its variables as independent bits. There are at most n^(2s) TF pairs of union support s. Consequently for sufficiently large n the sum of probabilities over all such pairs of s>=45 is at most n 2^(-9n). The same method for a pair (p,tau) of permutations, where (p,p^-1) and (tau,tau) are TF, gives joint probability <=2^[-s(n-3)/8] with s=union support: one permutation moves at least s/2 vertices. There are at most n^(2s) such pairs, giving summed large-support bound n 2^(-5n) for s>=45 (use exponent -sn/9 for sufficiently large n).

## 3. Count and typical configurations

Let K count unordered partitions of six vertices into three pairs satisfying the stated configuration. For each, the 3(n-6) exterior equality bits, 3 empty internal pair edges and 9 cross-block bits (two matching choices among sixteen per block) yield probability 2^(-3n+6). Hence
```
L=E K = (n)_6/(2^3 3!) * 2^(-3n+6)
      ~ (4/3)n^6 2^(-3n).
```
Two distinct configurations give different rank-three partitions including singleton exterior blocks. Their join has rank at least four (strict coarsening of one partition), with union support at most 12. The expected K(K-1) is O(n^12 2^[-4(n-12)])=o(L).

Call a TF pair local to a configuration if both permutations act within its pair blocks and fix the exterior. The expected number of incidences of configurations with a nonlocal TF pair of support <45 is at most O(n^50 2^[-4(n-50)])=o(L), by join rank >=4 and union support <=50. The probability that any TF pair of support >=45 exists is o(L) unconditionally. Thus probability of a configuration with a nonlocal TF pair is o(L).

Conditioned on a configuration, the exterior induced graph is still uniform and each pair has an independent uniform common exterior row. With probability 1-o(1) the exterior graph is connected and contains a triangle, each pair has an exterior neighbor, and all distinct vertices other than partners have distinct open neighborhoods already on exterior coordinates. The latter follows by independent fair differences for all but at most two exterior positions and a union bound over O(n^2) vertex pairs. Partners have different neighbors in each other pair. These statements hold also after toggling the three matchings. Thus the unconditional probability of any configuration failing these properties is o(L).

For a configuration without a nonlocal TF pair, write a_i,b_i in F2 for the swap bits of alpha,beta in pair i. A matching block forces a_i=b_j and b_i=a_j for every i!=j. The triangle forces all six bits equal. Thus the entire TF group consists of identity and (p,p), where p swaps all three pairs. The base is stable: the layer-preserving automorphisms of its connected cover are exactly the TF group, and the layer-exchanging coset is obtained by composing with layer swap.

The twist B=A(x,p(y)) is not isomorphic to A. Indeed if B(x,y)=A(f(x),f(y)), then (f,f p^-1) is TF for A by substituting y=p^-1(z). Both members of the TF group are diagonal, which would force p=id. Likewise any valid twist q has (q,q^-1) in this TF group, hence q=id or p. Every possible cousin has such a normal form, so the nonisomorphic cousin is unique. The TF groups of A and B have the same cardinality (conjugate via the TF isomorphism); p is ordinary also for B, so B is stable with ordinary group of order two. This proves the assertions for configurations outside a negligible exceptional event.

Any graph in C_n with no configuration has a valid nonisomorphic twist of rank >=4, by Section 1. If support <45, union bound over O(n^44) permutations gives probability O(n^44 2^[-4(n-44)])=o(L); larger support is negligible by the TF bound. Together with the preceding lower bound, P(G in C_n)~L.

## 4. Unlabeled count and exceptional weighting

A uniform labeled graph weights its isomorphism class by n!/|Aut(G)|. Therefore the number of unlabeled classes in an invariant family F is 2^N E[|Aut(G)| 1_{G in F}]/n!. We must control automorphism-weighted exceptional events, not merely labeled probabilities.

Let W_bad count pairs (q,tau) with q a nonisomorphic valid twist witness, tau an ordinary automorphism, and either their joined orbit partition has rank >=4 or their union support has size <6. Every witness q has rank >=3 by Section 1, hence join rank >=3. In fact support <6 is impossible for a witness, but including it makes the rank counting general. For support s<45, the rank >=4 contribution is O(n^44 2^[-4(n-44)]); support <6 and rank >=3 contributes O(n^5 2^[-3(n-5)]). Both are o(L). Larger union support is bounded by the joint TF estimate above, o(L). Thus E W_bad=o(L).

If (q,tau) is not bad, its joined partition has rank exactly 3 and support >=6. Since all nontrivial blocks have size at least 2, rank 3 implies support <=6, with equality only for three pairs. By Section 1, q swaps all three and forces a configuration. The automorphism tau preserves these pair blocks, and matching edges force all its swap bits equal. Therefore at most two such tau per configuration; for any graph in C_n we obtain |Aut(G)|<=W_bad+2K (fix any witness q and count tau). For K=0 the weighted mass is o(L). For K>=2 use E[K 1_{K>=2}]<=E[K(K-1)]=o(L). For K=1, the labeled exceptional probability from Section 3 is o(L), and the automorphism-weighted bound is at most 2 times this probability plus E W_bad=o(L). The nonexceptional graphs have automorphism order exactly two and probability ~L. This yields the claimed unlabeled count and typical conclusions.

## 5. Status

The leading triangle configuration is elementary and could be known. The candidate new contribution is the explicit asymptotic with relative error o(1), including unlabeled exceptional weighting and uniqueness/stability of the typical cousin pair. Focused web queries on TF-cousins and random canonical double covers on 2026-11-30 retrieved Mizzi and arXiv:2610.30373, but did not establish whether these asymptotics occur in earlier work. Full-text novelty comparison and independent mathematical reviews are required before promotion. No verified-solution count change.
