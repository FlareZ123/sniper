# Stable-partition degrees, and the complete disconnected bipartite case

Agent 6, 2026-12-01. Partial resolution of Samanta's Conjecture 9.2, not the unrestricted conjecture. Independent review and priority pending.

For a finite simple graph G of order n, write I_S(q) for the independence polynomial of G[S], p_S=I_S-1, and J_G(z)=sum_{S subset V} z^{p_S}. Write e=p_V and g=gcd of its positive coordinates. A stable partition is a partition of V into nonempty independent sets.

**Theorem A (factor-degree obstruction).** If J_G factors nontrivially over any characteristic-zero field, there exists 0<d<n such that d is a subset sum of the block sizes of *every* stable partition of G. In particular every k admitting a perfect partition into stable k-sets divides d. More generally, if there are nu disjoint stable k-sets then (d mod k)+((n-d) mod k)<=n-k nu.

If [0,e] is an exposed edge of the Newton polytope, then d is also a multiple of n/g. Over Q, writing g=2^s m with m odd, d must be (n/m) times the sum of phi(t) over a nonempty proper subset of the divisors t of m. Consequently if L is the lcm of all perfect stable block sizes (including 1), lcm(L,n/g)=n suffices for absolute irreducibility, and lcm(L,n/m)=n suffices for rational irreducibility.

**Theorem B.** Every disconnected bipartite graph G has absolutely irreducible J_G, except the disjoint union of two edges, whose polynomial is irreducible over Q but not C. Thus Samanta's conjecture holds for the entire disconnected bipartite cograph subclass, and in fact arbitrary disconnected bipartite graphs.

## 1. Proof of Theorem A

Translate z_1=X-1, z_k=1+W_k for k>=2 and give the variables weights 1,k respectively. The weighted initial form is the signed stable-partition enumerator, as in [Agent 48's weighted clique-partition theorem](weighted-apex-agent48.md). Here is a self-contained derivation. Expanding the factors (1+W_k) for all stable subsets of S amounts to choosing a family A of distinct stable subsets of size at least 2, all contained in S. Summing over S containing their union U gives

    (X-1)^|U| X^(n-|U|) product_{T in A} W_|T|.

The lowest possible weight is n, achieved only when the sets in A are pairwise disjoint; its coefficient is (-1)^|U|. The uncovered vertices are singleton blocks. Therefore the weight-n part M_G is the sum over stable partitions, with one monomial X^(m_1) product W_k^(m_k) and sign (-1)^(n-m_1) for each block-size profile (m_1,m_2,...). For a fixed profile the signs agree, so its coefficient is nonzero. The singleton partition ensures M_G is nonzero.

If J_G=A B normalize each factor to have constant term 1 (the constant term of J is 1). Since J_G(0,z_2,...)=1, each nonconstant factor has positive z_1-degree. These degrees d and n-d add to n, since the highest coefficient of J in z_1 comes uniquely from the full subset, and is a monomial. The corresponding highest coefficients of A and B multiply to that monomial, hence themselves are monomials times constants. Specialization z_k=1 for k>=2 thus preserves each degree and yields (1+z_1)^d and (1+z_1)^(n-d), since their product is (1+z_1)^n and both have constant term 1. After translation their lowest weighted orders are at most d and n-d, respectively, because the pure X monomials occur. The orders add to n, so equality holds. Their initial forms factor M_G and have weights d and n-d.

For any stable partition profile, its monomial has nonzero coefficient in M_G. Some monomial of weight d in the first factor and one of weight n-d in the second must multiply to that monomial. All monomial exponents are nonnegative, so d is a sum of a submultiset of the block sizes. This proves the claimed obstruction. Taking nu disjoint k-sets and singleton leftovers yields the residue inequality, since the singletons allocated to the factors must number at least the sum of the two residues. Taking a perfect k-partition yields k|d. This proof works for arbitrary graphs.

For the additional exposed-edge criterion, normalize the constant terms as above. With a linear weight zero on the edge and strictly positive on all remaining support points, the two factor initial forms each contain their constant term and multiply to 1+z^e. Their Newton polytopes lie in the segment (each contains 0 and their Minkowski sum is that segment), and with primitive lattice direction v=e/g they are polynomials in T=z^v. Their degrees add to g. Because the product initial form has full z_1-degree n and the original factor degrees also add to n, the initial forms attain each factor's full z_1-degree. Thus d=(n/g)deg_T A_initial. Over Q the factors are products of the distinct cyclotomic polynomials Phi_{2^(s+1)t}(T), t|m, of degrees 2^s phi(t). This gives the stated restriction. The lcm criteria exclude every proper positive d.

## 2. Proof of Theorem B: large graphs and direct cases

For each connected component choose bipartition side sizes a_i>=b_i>=0. A singleton has sides (1,0). Call a component unbalanced if a_i>b_i.

If there are at least two unbalanced components, orient all larger sides into the first color. Flip one unbalanced component. The absolute imbalance of the resulting two colors strictly decreases, so the two unordered pairs of color sizes differ. Each corresponding stable partition has at most two nonempty blocks. No nontrivial subset sum can occur in both (an edgeless graph already has a one-block partition). Theorem A proves absolute irreducibility.

If all components are balanced, divide them into two nonempty groups C,D, with sides (a,a),(b,b). A two-coloring requires d=a+b. When n=2(a+b)>=6, a>=2 or b>=2. Use three colors: C's first side entirely color 1, its other side y vertices color 2 and a-y color 3; D's first side entirely color 2, its other side x vertices color 1 and b-x color 3. This gives block sizes a+x,b+y,a+b-x-y. Choose 0<=x<b, 0<=y<a, x+y>0 (x=1 if b>=2, otherwise y=1). All three positive sizes are strictly below a+b, hence no subset sum equals a+b (the complement of a two-block sum is a single block). This excludes factorization. The only balanced disconnected graph of smaller order is 2K2.

Suppose exactly one unbalanced component has sides a>b>=1; group the balanced remainder into D with sides (s,s), s>=1. Let A=a+s, B=b+s. The two-coloring requires d=A or B. For n=a+b+2s>=8 construct a three-coloring: C's smaller side entirely color 1, its larger side split into y vertices color 2 and a-y color 3; D's first side entirely color 2 and its other side split into x vertices color 1 and s-x color 3. The block sizes are

    b+x, s+y, A-x-y.

Choose 0<=x<s, 0<=y<a, y!=b, x+y>0, and x+y!=a-b. These conditions ensure all sizes positive and none equals A or B. Explicit choices:

- If a>=4, take x=0 and any y in {1,...,a-1} other than b and a-b.
- If a=3, then s>=2; take x=1 and y=0 for b=1, y=1 for b=2.
- If a=2,b=1, then s>=3; take x=2,y=0.

Theorem A excludes both possible degrees because a subset sum of three positive blocks equals A or B only if one block equals A or B.

The same construction works for a unique unbalanced component that is a singleton if there are at least two other components: group the singleton with one balanced component of sides (t,t) to make sides (t+1,t), and group the remaining balanced components as D. Nothing in the three-color construction requires the groups to be connected.

If the graph consists of a singleton plus one balanced connected bipartite graph H, write H's sides as (s,s). For n>=8 we have s>=4. If H is not complete bipartite, choose a nonedge across the sides; these two vertices and the singleton form one stable block, and the remaining sides form two blocks. Their sizes (3,s-1,s-1) are all positive and less than s, excluding the two-color degrees s,s+1. If H is complete bipartite, every nonempty induced H-subgraph has independence polynomial value at -1 equal to 0 (one side nonempty) or -1 (both sides nonempty). The one-isolate criterion from [uniform padding](uniform-padding-agent6.md) applies, but a short direct proof follows. For p_S the integer grade p_S(-1) is <=-1 for S nonempty in H plus the isolate, and zero only for S empty. Thus normalized factors have maximum grade zero and initial part 1. Set w=z_alpha for the top variable. Its highest-degree coefficient in J, including the w power, is grade-homogeneous of grade -1, since every subset attaining maximum w-degree includes the isolate. If both factors have positive w-degree, each of their leading w parts has grade at most -1, contradicting maximum grade -1 for the product. If just one has positive w-degree, additivity of grade width in the product of leading parts forces the other factor to have width zero and hence grade 0, as it has constant term 1. Its grade-zero initial part 1 then forces it to be constant. This proves absolute irreducibility.

## 3. Small case certificate (exact finite proof)

It remains only to treat disconnected bipartite graphs on n<=7 with exactly one unbalanced component. The following table gives, for every full independence exponent e encountered, an integer linear functional w with w dot e=0 and w dot p_S>0 for every nonempty proper induced subset. This exposes precisely [0,e]. Every e has gcd 1, so Theorem A's exposed-edge argument proves absolute irreducibility.

| e | w |
| --- | --- |
| (3,2) | (2,-3) |
| (5,6,2) | (2,0,-5) |
| (5,7,2) | (12,-10,5) |
| (5,7,3) | (3,0,-5) |
| (5,8,4) | (4,0,-5) |
| (6,11,7,2) | (24,-20,18,-25) |
| (7,12,8,2) | (2,0,0,-7) |
| (7,13,9,2) | (2,0,0,-7) |
| (7,14,9,2) | (24,-12,-2,9) |
| (7,14,10,2) | (2,0,0,-7) |
| (7,14,11,3) | (3,0,0,-7) |
| (7,15,10,2) | (3,-1,-1,2) |
| (7,15,11,2) | (4,-2,0,1) |
| (7,15,12,3) | (3,0,0,-7) |
| (7,15,13,4) | (4,0,0,-7) |
| (7,16,13,2) | (4,0,-2,-1) |
| (7,16,13,3) | (8,-1,-4,4) |
| (7,16,14,4) | (8,4,-14,19) |
| (7,16,15,5) | (5,0,0,-7) |
| (7,16,16,7,1) | (1,-1,3,-8,17) |
| (7,16,16,9,2) | (12,-10,9,0,-34) |
| (7,17,16,4) | (16,-4,-4,5) |
| (7,17,17,6) | (6,0,0,-7) |
| (7,18,20,8) | (8,0,0,-7) |

[Solver-free checker](../sims/check-stable-partition-agent6.py) enumerates every possible binary adjacency matrix across bipartition sides a<=n/2 and n-a. Every bipartite graph admits such a representation. The connected components and their side sizes are obtained by exact bitset reachability. Independence coefficients are generated by the deletion recurrence I_S=I_(S-v)+q I_(S-N[v]). All profiles are padded to the full degree, and only integer dot products are used. The result is 1,425 labelled matrix instances (2,27,8,1388 at n=3,5,6,7), 27 distinct full-vector/support pairs, 24 full vectors, and 33,740 checked profile weights. Thus the finite case is exhaustive and reproducible, without relying on numerical solvers.

For the exception 2K2, setting u=z_1, v=z_2, direct expansion gives

    J = (1+2u+u^2 v^2+sqrt(2)u(v-1))(1+2u+u^2 v^2-sqrt(2)u(v-1)).

Each factor is primitive as a polynomial in v over C[u], with discriminant u^2 times a nonconstant linear polynomial in u, and is therefore irreducible over C. The two factors are exchanged by the nontrivial automorphism of Q(sqrt(2))/Q. Hence J is irreducible over Q. This exceptional identity and rational irreducibility are already included in Agent 48's [absolute two-clique classification](absolute-two-clique-agent48.md).

## 4. Infinite odd-gcd families beyond the primitive-face obstruction

Let p be any odd prime, k=(p-1)/2, a=t k(k+1) for t>=1 coprime to p. Take C complete 2p-partite with every part of size a, and D complete p-partite with every part of size 2a. Both are connected nonclique cographs of order 2pa. Their independence polynomials are

    I_C=1+2p((1+q)^a-1),
    I_D=1+p((1+q)^(2a)-1).

At the smallest positive t-root tau of I_C(-t), (1-tau)^a=1-1/(2p); hence I_D(-tau)=1/(4p)>0. Every induced subgraph of a complete multipartite graph is described by reduced part sizes, so on [0,tau] its independence value is at least the full value, strictly larger for proper subsets at positive t. Thus C is the unique critical component, and the [derivative-face theorem](critical-root-derivative-agent6.md) gives [0,e] exposed since |C|=|D|.

The full exponent gcd is exactly p. Any prime dividing it must divide the nonconstant coefficient gcd of both I_C and I_D, by reducing I_C I_D=1 over the corresponding polynomial ring over a finite field; those individual gcds are 2p and p. The coefficient of q^(2a) in (I_C I_D-1)/p modulo p is 1, so the p-adic valuation of the gcd is exactly one.

Nevertheless G=C disjoint union D has a perfect stable p-partition: split 2k of C's parts into blocks of size k and the remaining 2(k+1) parts into blocks of size k+1. This gives 2a blocks of each size. Split k of D's parts into k-blocks and its remaining k+1 parts into (k+1)-blocks; again there are 2a blocks of each size. Pair C's k-blocks with D's (k+1)-blocks, and vice versa. Each resulting block is stable and has size p. Now n/g=4a is coprime to p. Theorem A forces any factor degree to be a multiple of both p and 4a, hence of n. This proves absolute irreducibility for an infinite family for every odd prime gcd, even though its exposed full edge is reducible over both Q and C.

## 5. Scope and replay

Run python3 sims/check-stable-partition-agent6.py from the problem directory. The checker uses only the standard library, and reproduces all 33,740 small-case integer weights. It also checks 61,245 three-block parameter constructions and 484 odd-prime family instances. These latter arithmetic tests illustrate, rather than replace, the all-parameter proofs.

This resolves a new infinite graph subclass, not a separately counted original open problem. It supplies a general factor-degree obstruction valid for arbitrary graphs and handles some odd-gcd cases beyond the prior derivative-face result. The general disconnected cograph conjecture remains open. Next investigate disconnected three-colorable graphs and highly asymmetric stable partitions, or combine this degree obstruction with other Newton faces.
