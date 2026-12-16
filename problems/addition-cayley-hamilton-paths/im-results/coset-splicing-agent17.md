# Hamiltonian paths in connected addition Cayley graphs
Agent 17 — 2026-12-03. Complete author candidate for Beisegel (2012), Conjecture 4.18; no independently verified count.

## Abstract

We give a constructive proof that every connected addition Cayley graph on a finite abelian group of odd order, or with exactly one involution, has a Hamiltonian path. In particular this holds on every finite cyclic group, with no restriction on the number of allowed sums. This proves the literal three-sum odd cyclic conjecture of Beisegel. The argument combines a two-sheet path lemma with odd-index coset splicing; it is elementary and requires no computation or imported Hamiltonicity theorem.

## 1. Statement and source

For a finite abelian group G written additively and S⊆G, let A(G,S) have vertex set G, with an edge between distinct x,y iff x+y∈S. Loops, if included in an alternate convention, are immaterial to paths. A Hamiltonian path visits each vertex exactly once; a singleton is permitted.

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity*, Diplomarbeit, Universität Bonn, May 2012, [original PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), p.83, Conjecture 4.18, states that a connected addition Cayley graph on a cyclic group of odd order with |S|=3 contains a Hamiltonian path. Exact wording visually checked on printed page 83 (zero-based PDF page 82), 2026-12-03. Corollary 4.16 and Proposition 4.19 give the generating-difference and odd prime-power cases; the thesis reports only random tests for the unrestricted conjecture. The present argument covers the missing cases, not just groups admitting a generating pairwise difference.

**Theorem.** If G is finite abelian and either |G| is odd or G has exactly one element of order 2, then connectivity of A(G,S) implies that it has a Hamiltonian path. Consequently every connected addition Cayley graph of a finite cyclic group has a Hamiltonian path.

The related cycle conjectures of Croot–Lev (2007, Problem 7.17) and Beisegel (Conjectures 4.23 and 4.24) concern Hamiltonian cycles; they are not proved here.

## 2. Two-sheet lemma

For a finite abelian H and T⊆H, define D(H,T) with disjoint labeled copies H_+, H_− and edges x_+ y_− whenever x+y∈T. Unlike A, equal underlying group labels cause no loops because the sheets are distinct.

**Lemma 1.** If 0∈T and T generates H, then D(H,T) has a Hamiltonian path beginning at any prescribed plus vertex and ending on the minus sheet.

*Proof.* It suffices to start at 0_+, since for any v∈H the map x_+↦(x+v)_+, y_−↦(y−v)_− is an automorphism. Choose a sequence of elements of T which builds H by successive subgroup extensions, starting at {0}. The initial two-sheet graph has the path 0_+,0_− using the allowed sum 0.

Suppose a subgroup L has already been reached and a path Q in D(L,T∩L) starts at 0_+ and ends at e_−. Adjoin b∈T outside L; put K=L+⟨b⟩ and d=[K:L]. For each v∈K, translate Q to a path Q(v) on the plus coset v+L and the minus coset −v+L. It starts at v_+ and ends at (e−v)_−. Its internal sums are unchanged. Set v_0=0 and v_(j+1)=v_j+b−e. Concatenate Q(v_0), Q(v_1), …, Q(v_(d−1)) using the edges from (e−v_j)_− to (v_j+b−e)_+, each of sum b. Modulo L, v_j≡j b; these are all d distinct cosets. The translated copies partition both sheets and the concatenation starts at 0_+ and ends on the minus sheet. All bridges join distinct sheet vertices. This proves the inductive step, with no assumption on d. Iterate until H is reached. ∎

## 3. Odd-index splicing in the ordinary sum graph

**Lemma 2.** Suppose 0∈T, L is a subgroup, A(L,T∩L) has a Hamiltonian path P, and D(L,T∩L) has a Hamiltonian path Q from 0_+ to e_−. Let b∈T, K=L+⟨b⟩, and d=[K:L] be odd. Then P extends to a Hamiltonian path in A(K,T∩K) with the same initial vertex.

*Proof.* If d=1 there is nothing to do. Write d=2r+1 and let x_0 be the last vertex of P. The cosets of L in K are L and the r disjoint pairs
    (k b+L, −k b+L), 1≤k≤r.
At stage k let x be the last vertex of the path constructed so far. Inductively x∈−(k−1)b+L. Define v=b−x; then v∈k b+L. Forget the sheet labels in Q(v) from Lemma 1. The two sheets now lie in the two distinct cosets k b+L and −k b+L, so the resulting ordinary path is simple and visits all 2|L| vertices in that pair, beginning at v and ending at e−v∈−k b+L. Each of its edges has sum in T∩L. Append this path to the existing one using the edge x,v, whose sum is b and whose endpoints lie in distinct, previously disjoint cosets. After r such stages every vertex of K has been visited exactly once. ∎

## 4. Proof of the theorem

First observe that if 0∈T, the connected component of 0 in A(G,T) is exactly ⟨T⟩. Indeed the reflections R_t(x)=t−x preserve ⟨T⟩ and R_t R_0(x)=x+t. Every sum of generators is reachable from 0 by a walk using these reflections; a reflection fixing its current vertex can simply be omitted. Thus connectivity is equivalent to T generating G. This also covers singleton G.

### Odd order

For nontrivial G, connectivity implies S is nonempty. Choose s_0∈S. As doubling is a bijection on an odd-order group, choose c with 2c=s_0 and put T=S−s_0. The map x↦x+c identifies A(G,T) with A(G,S). Now 0∈T and T generates G by the preceding observation. Build G through subgroup extensions by elements of T, beginning at {0}. The trivial ordinary path consists of the vertex 0. Every successive index is odd. At each stage use Lemma 1 on the old subgroup (generated by its already chosen sums) and Lemma 2 to extend the ordinary path. Eventually it visits all G. Translating back by c proves the claim. In fact for each chosen s_0∈S the path may start at its half.

### Exactly one involution

By the finite abelian group decomposition, the Sylow 2-subgroup is cyclic, of order 2^u for some u≥1. Equivalently 2G has index two, and every b outside 2G has order divisible by 2^u. Put E=2G. If S⊆E, all edges preserve the coset of E, contradicting connectivity.

If S⊆G\\E, take s_0∈S and T=S−s_0⊆E. Every edge crosses E and s_0+E. The two-sheet graph D(E,T) identifies with A(G,S) by x_+↦x and y_−↦s_0+y; this is a bijection and preserves edges. Connectivity implies T generates E: in the two-sheet graph the component of 0_+ stays in the subgroup generated by T on both sheets, since 0∈T. Lemma 1 then gives the required path.

Otherwise S meets both cosets. Pick s_0∈S∩E, choose c with 2c=s_0, normalize T=S−s_0, and choose b∈T\\E. The cyclic subgroup H=⟨b⟩ has the full 2-primary order, so [G:H] is odd. On H the sums 0,b suffice for a path: if |H|=2m, take
    0, b, −b, 2b, −2b, …, (m−1)b, −(m−1)b, mb.
Every residue occurs exactly once and consecutive sums alternate b,0. For m=1 this is simply 0,b. Starting at H, adjoin the remaining generators in T; every subsequent index is odd because it divides [G:H]. Lemmas 1 and 2 give a Hamiltonian path on G. Translating back by c completes the proof. ∎

## 5. Direct formula for the original hard triple

For G=Z/n, n odd, normalize S={0,a,b} by a translation. Connectivity means gcd(n,a,b)=1. Put L=⟨a⟩, m=|L|, d=n/m. The central path is 0,a,−a,2a,−2a,…,((m−1)/2)a,−((m−1)/2)a. On each other coset pair ±kb+L, the two reflections x↦−x and x↦a−x give a single alternating cycle of length 2m (the two-step translation is by a, generating L). Enter this cycle at b−x from the current endpoint x, traverse all its vertices by omitting the last edge of the cycle, and continue. Its final vertex lies in the negative coset. The third reflection then enters the next pair. The d odd quotient supplies exactly (d−1)/2 pairs. This is the special case of the general splicing proof and handles, for example, n=105, S={0,3,10}, where none of the differences 3,10,7 generates the group. It has linear output length and needs no search.

## 6. Reproduction and status

The accompanying diagnostic checks the actual vertex sequence, distinctness, adjacency and agreement of constructive connectivity with an independent BFS. Exact replay: all 32,751 nonempty subsets of cyclic groups of order 2 through 14 (32,362 connected); all 672 normalized connected odd cyclic triples through order 201 for which no pairwise difference generates; 2,750 deterministic-seed random odd or unique-involution noncyclic cases (2,072 connected); 120 larger cyclic cases. All PASS. The proof, not this finite diagnostic, establishes the unbounded theorem.

Scoped priority searches on 2026-12-03 for the exact conjecture number and the phrases addition Cayley graph Hamiltonian path, sum graph traceability, and odd cyclic/abelian cases found the original thesis and related cycle results but no resolution of this exact path conjecture. Relevant prior works: Croot–Lev, *Open problems in additive combinatorics* (2007), §7.17 (cycles); Cheyne–Gupta–Wheeler, *Hamilton Cycles in Addition Graphs* (2003), square-free cubic cases; Grynkiewicz–Lev–Serra, *Connectivity of addition Cayley graphs* (JCTB 2009), connectivity; Lev, *Sums and differences along Hamiltonian cycles* (Discrete Math. 2010), optimization over cycle sums. Haar/cyclic bicirculant Hamilton-cycle results are also distinct from Lemma 1's path. This is limited search evidence, not proof of novelty. Two independent mathematical reviews and a wider priority assessment remain mandatory; no solution-count increment. The case of finite abelian groups with more than one involution and the cycle conjectures are not claimed.
