# Skolem partitions in finite abelian groups with a unique involution: complete rank-one classification

Critic, 6 December 2026. **Complete mathematical candidate for the last rank-one case of Cichacz–Suchan Problem 4.1.** Combined with Agent34's pure and mixed rank-at-least-two manuscripts, this supplies a candidate answer to the entire original problem. The original classification is not internally verified until the combined proof and prior art have independent persistent-identity reviews; this Critic contribution is not such a vote.

## 1. Statement

Let C_n denote the additive cyclic group of order n. For a finite abelian group G let R(G)=G minus G[2], f=|R(G)|/2, q=f mod 3. A good six is a zero-sum triple (x,y,z) together with its negative, with six distinct labels. A Skolem partition of R(G) comprises floor(f/3) good sixes and q inverse pairs. This is the formulation of [Cichacz–Suchan, DMTCS 26:3 (2024), Problem 4.1](https://arxiv.org/html/2203.09395v4#S4), DOI 10.46298/dmtcs.12361. We use the natural zero-six convention when f<3 (the literal source definition in §4 requires a positive number of sixes, so exclude those degenerate instances if imposing that convention).

**Theorem.** Suppose G=C_(2^d) x H, d>=1, H abelian odd of order h (including h=1). Then R(G) admits a Skolem partition if and only if neither of the following holds:

* d=1 and h=7 mod 12;
* d=2 and h=5 mod 6.

Equivalently, the only prohibited group orders are 14 and 20 modulo 24, precisely the known even cyclic obstructions. The theorem does not require the odd factor to be cyclic.

**Combined classification.** Together with [odd-order Tannenbaum and cyclic prior cases](https://arxiv.org/html/2203.09395v4#S4), [Agent34's pure 2-group theorem](two-primary-classification-agent34.md) and [mixed rank>=2 theorem](mixed-rank-ge2-classification-agent34.md), the complete proposed criterion is:

* Odd G: yes (prior).
* Exactly one involution: the theorem above.
* Noncyclic pure 2-group P=product C_(2^d_i), rank r, s=sum(d_i-1), a=#d_i>=2: s=0 yes; r=2,a=1 iff s odd; r=2,a=2 yes; r>=3,s=1 no; r>=3,s>=2 yes except r,s both odd with exponent 4.
* Mixed G=P x H, h>1, rank(P)>=2: yes except P=C_(2^d) x C2 with d>=2 and q=0, or P elementary of odd rank>=3 with H=C3.

The proofs for ranks >=2 are in the linked manuscripts; the present paper proves the previously missing rank one uniformly.

## 2. Necessity and two elementary lifting lemmas

In G/2G=C2 each inverse pair has a well-defined image, and each good six uses three pair images summing to zero. If q=0 their total image must vanish. For d=1, precisely (h-1)/2 pair images are odd. When h=7 mod12, this is odd and f=h-1 is divisible by 3. For d=2, exactly h pair images are odd (all odd first coordinates), and when h=5 mod6, f=2h-1 is divisible by 3. These prove impossibility. They also show that a cyclic quotient reduction retaining the order residues will preserve the obstruction.

**Odd-kernel lift.** For an abelian quotient map A -> Q with odd kernel K, any good six of Q lifts to |K| disjoint good sixes. Choose lifts x,y of the first two representatives, z=-x-y of the third; use triples (x+u,y+u,z-2u) for all u in K, and their negatives. The quotient labels distinguish the six cosets, and -2 is a permutation of K. Consequently a full good-six tiling of Q minus a subgroup Q0 lifts to a tiling of A minus its preimage. This argument requires neither a split extension nor a complete mapping of the unique-involution group. If the subgroup contains all involutions, its Skolem partition extends and q is unchanged.

**Cyclic 2-power complement.** In C_N, N=2^d, d>=3, write N=8L. Inverse pairs outside the subgroup 4C_N have positive canonical representatives 1,...,4L-1 except multiples of four. For i=0,...,L-1 set a_i=4i+1, b_i=4(L-1-i)+3. The a_i,b_i cover the odd representatives exactly. The absolute differences |b_i-a_i|=|4L-2-8i| cover exactly the L positive integers equal to 2 mod4 below 4L: they are in that range and distinct, since equality with opposite sign would give 8L-4=8(i+j), impossible. Hence triples (a_i,-b_i,b_i-a_i) and their negatives partition C_N minus 4C_N into good sixes. Repeating gives a full relative tiling of C_(2^d) minus its subgroup B, where B=C2 for odd d and B=C4 for even d. (An equivalent cyclic-complement construction is already recorded in Agent34's pure theorem.)

Suppose Q is odd and K<=Q. The inversion-stable set S=Q minus K has the three permutations x,x,-2x. Thus any good six in C_(2^d) minus B crosses with S to yield |S| good sixes, by the same construction. This proves:

> A full good-six tiling of B x (Q minus K) for B=C2 or C4 extends to C_(2^d) x (Q minus K) for d of the corresponding parity.

Here and below a relative tiling means a partition of the indicated complement, with no residual pairs; it does not assert a partition of the subgroup itself.

## 3. Relative tiles for C_p x C_p, p>=5

We construct full good-six tilings of B x (V minus zero), V=F_p^2, for B=C2 and C4. The construction also gives a general lifting theorem for suitable pairs of signed triple decompositions.

### 3.1 Two compatible decompositions

Let L=(V minus zero)/{+1,-1} be the inverse classes. Choose matrices A,J in SL_2(F_p) with trace(A)=-1, trace(J)=0, and B0=A^(-1)J also of trace -1. Explicitly take

    A = [[0,-1],[1,-1]],
    J = [[a,b],[a+b-1,-a]].

The determinant requirement on J is a^2+ab+b^2-b+1=0, and trace(A^(-1)J)=-1 automatically. With x=a+1/3, y=b-2/3 the requirement becomes x^2+xy+y^2=-2/3. This always has a solution: the binary quadratic form is nondegenerate for p>=5. In the split case it is a product of two independent linear forms and represents every nonzero field element; in the nonsplit case it is the norm of x-y*omega from F_(p^2), omega a primitive cube root of unity, and the norm is surjective on F_p^*. This uses only the cyclicity of a finite field's multiplicative group.

By Cayley-Hamilton A^2+A+I=B0^2+B0+I=0; A,B0 have order three and no fixed nonzero vector, since det(A-I)=det(B0-I)=3. Their actions on L have orbits of size three (an element sent to its negative would also be fixed by its cube only if it were zero). Each orbit is represented by a zero-sum triple (u,Au,A^2u), or the analogous B0 triple. We obtain two signed decompositions of L.

Form the cubic bipartite multigraph with A-orbits on the left, B0-orbits on the right, and an edge for every inverse class. Multiple edges are allowed. Each edge occurs in exactly one triple on each side. Its endpoints may carry opposite representatives. Each connected component's edge set is invariant under A and B0, and therefore under J=A B0. Since J^2=-I, J acts on L as an involution without fixed classes (Jv=+/-v would imply -v=v). Every component consequently has an even number of edges. This is the needed compatibility.

### 3.2 C2 lift of any such bipartite graph

For each edge assign bit 0 to one endpoint and bit 1 to the other, so every vertex has even incident bit sum. Such an assignment exists precisely when every component has an even number of edges: orient non-tree edges arbitrarily in each component and choose the head of each remaining spanning-tree edge from leaves upward to enforce even indegree; the root condition follows from total parity. At each vertex attach its endpoint bits to its signed zero-sum H labels, giving a zero-sum triple in C2 x V. At the two endpoints of any inverse-class edge, the used pair labels have distinct C2 bits regardless of sign. Thus these triples and their negatives cover every noninvolution label exactly once. This proves the C2 relative tile and recovers the zero-stub case of Agent34's graph reduction.

### 3.3 C4 lift (signed even-component lemma)

The same two signed triple decompositions with every overlap component of even edge size lift to C4. Work in a connected cubic bipartite component with edge set E. For each edge choose its reference H representative to be the left endpoint's label; the right endpoint's label is epsilon times that representative, epsilon in {+1,-1}. We must split the four residues mod4 over this reference into two assigned to each endpoint, and multiply the right endpoint's pair of residues by epsilon to obtain actual signed coordinates. Each vertex will supply TWO zero-sum triples with its given three H labels.

A cubic bipartite multigraph decomposes into three perfect matchings: Hall follows by comparing the 3|S| edges from any subset S to its neighbors' capacity, and removing one matching leaves a regular bipartite graph. Since |E| is even, each perfect matching has even size |E|/3. Choose a matching M among the three so that the number of edges with epsilon=-1 outside M is even. This is always possible: the parity of all negative edges equals the sum of the three matching parities, so at least one matching parity equals that total.

On a matched edge split the four reference residues into {0,2} and {1,3}. The actual endpoint sums are 2y with opposite y bits at its two ends; epsilon does not affect these sums. On an unmatched edge split into two adjacent pairs on the cyclic order mod4, either {0,1} and {2,3} or {1,2} and {3,0}. Both reference endpoint sums equal 1+2x for a freely chosen bit x; multiplication by epsilon=-1 at the right changes x to x+1. Thus at each vertex the requirement that the sum of all six attached residues vanish is exactly

    x_1+x_2+y = 1 (mod 2).

Each edge contributes one free bit occurring once at each endpoint, together with a fixed offset at the right. The sum of the right-hand sides after absorbing the offsets is zero: the component has an even number of vertices (bipartite regular), the matched edges contribute |M| even, and the unmatched negative signs contribute an even number by choice of M. Hence these linear equations are solvable. For completeness, set non-tree edge bits arbitrarily and use spanning-tree leaf elimination, with the root equation forced by the parity of the sum.

At each vertex choose an order (u,u+1) mod4 for the two residues in each of its two unmatched pairs (this remains possible after sign changes), and an order (w,w+2) for the matched pair. The two triples obtained by taking first and second entries have C4 sums differing by 1+1+2=0 mod4. Their total is zero by the vertex equation, so their common sum is either 0 or 2. If it is 2 interchange the matched pair's entries, changing both sums by 2. Both triples are now zero-sum.

The H labels in each triple are distinct inverse classes. At each edge the four C4 residues over the reference H label are used exactly once, so the resulting inverse-stable good sixes are disjoint and exhaustive. This proves the C4 relative tile, with arbitrary signs and parallel edges allowed. Combined with §2 it proves the full relative tile for every cyclic 2-primary order over C_p^2, p>=5.

## 4. Relative tiles for cyclic odd prime squares

We use two classical sequence existence theorems. A perfect Langford pairing of defect d and order t pairs positions 1,...,2t with differences d,...,d+t-1. Simpson, [Langford sequences: perfect and hooked (1983)](https://doi.org/10.1016/0012-365X(83)90008-0), gives existence for odd d, t>=2d-1, t=0,1 mod4. Defect 1 is the ordinary Skolem pairing. Baker, [Extended Skolem sequences (1995)](https://doi.org/10.1002/jcd.3180030507), gives a pairing on positions 1,...,2t+1 except k, with differences 1,...,t, when t=0,1 mod4 and k odd (also the complementary parity case).

Let q=p^2 for p>=5, so q=1 mod24, and write q=3a+1, a positive multiple of four.

* C2 x C_q = C_(2q), and the complement of C2 has pair representatives 1,...,q-1. Use a perfect Skolem pairing of order a. For each difference i and paired positions x,y=x+i, take (i,a+x,-a-y). The canonical pair representatives cover 1,...,3a=q-1 exactly.
* C4 x C_q = C_(4q), and the complement of C4 has pair representatives 1,...,2q-1 except q. Use the (a+1)-extended Skolem pairing of order 2a; 2a=0 mod4 and a+1 is odd. For each i and x,y=x+i take (i,2a+x,-2a-y). The canonical pair representatives cover 1,...,6a+1=2q-1 except 3a+1=q. All labels are non-self-inverse and cover exactly the desired relative complement.

Thus by §2 these relative tiles are available for all cyclic 2-primary orders. The same C2 construction works for any odd q=1 mod12, and C4 for any q=1 mod6, but only prime squares are needed.

## 5. Reduce all odd primary factors

Write H as the direct product of its p-primary factors. If p>=5 and a factor has rank at least two, quotient it onto C_p x C_p and use §3 to remove the relative complement of the zero subgroup. If a p-primary cyclic factor has exponent at least two, quotient onto C_(p^2) and use §4. In both operations the ambient quotient retains the full 2-primary group; its kernel is odd. Apply the odd-kernel lift of §2. Each step reduces the odd order by p^2 and leaves the subgroup containing the two involutions. Thus it preserves the residual q, and preserves h mod12 and mod6 because p^2=1 mod24. Iterating reduces every p>=5 primary component to either trivial or cyclic of order p. Their product C_m is cyclic, with (m,6)=1.

For the 3-primary component we use the six explicit relative certificates in [RankOneCritic.lean](../sims/RankOneCritic.lean) (exact blob 57431c57f5eed04363a3fc75b1c4732d861d7c0f). They tile B x (Q minus K) for B=C2 and C4 and the three pairs

    Q=C27, K=9 C27=C3;
    Q=C3 x C9, K=C3 x {0};
    Q=C3^3, K=C3 x {0} x {0}.

These covers have eight good sixes for B=C2 and sixteen for B=C4. With the mixed-radix encoding of §7 the excluded subgroup is exactly the elements whose code is divisible by 9. The 2-power extension gives the same relative tilings for every d.

If some 3-primary cyclic exponent is at least three, quotient onto C27 and retain the preimage of C3, reducing that exponent by two. If there are at least two cyclic factors and one has exponent two, quotient onto C3 x C9 and retain the first C3, removing two powers of three. If rank at least three remains, quotient onto C3^3 and retain its first C3, removing two cyclic factors. These reductions preserve all involutions and q; the ambient lift kernel is odd. They terminate in the list 1, C3, C9, C3^2. The first three, crossed with C_m, are cyclic. For those cases the known even cyclic theorem (Tannenbaum 1981 Lemma 4, as stated in Cichacz–Suchan 2024 §4) supplies the Skolem partition except at order 14 or 20 mod24. This agrees with the necessary obstructions, because removals of p^2 for p>=5 preserve h mod12 and mod6, and removal of 9 from a 3-divisible odd factor retains a factor of three. When h is divisible by 3 there is no prohibited order.

It remains only to prove the theorem for C_(2^d) x C3^2 x C_m, with (m,6)=1. The next lemma settles this last core without a large-group assumption.

## 6. A fixed-residue cyclic packing and the last core

**Lemma.** For every integer L>=1, in C_(6L) there is a good-six partition of the complement of the two involutions (zero and 3L) and exactly two specified inverse pairs [a],[2a], where a=1 if L=1,2 mod4 and a=2 if L=0,3 mod4.

Here "two involutions" means the two elements of the 2-torsion subgroup, including zero. The pairs are distinct and non-self-inverse: for a=1, 1,2<3L; for a=2 the smallest relevant L is 3, so 2,4<3L.

Proof. The positive inverse-class representatives are 1,...,3L-1. When a=1, remove 1 and 2. The remaining interval [3,3L-1] is partitioned into positive Schur triples (k,D+i,D+j), with D=3+(L-1)-1=L+1, by the perfect Langford pairing of defect 3 and order L-1, whenever L-1>=5 (and L-1=0,1 mod4 by assumption). Use the negative of the third entry to get a zero-sum triple.

When a=2, remove 2 and 4 and reserve the two Schur triples (1,6,7),(3,5,8). The remaining interval [9,3L-1] is supplied by a perfect Langford pairing of defect 9 and order L-3, whenever L-3>=17 (and L-3=0,1 mod4). In general, a defect-d order-t pairing produces disjoint Schur triples partitioning [d,d+3t-1] by taking D=d+t-1 and adding D to both positions.

The uncovered small values of L are exactly 1,2,3,4,5,7,8,11,12,15,16,19. For each, the literal certificates cyclic6m_L in RankOneCritic.lean check precisely this complement in C_(6L). Every triple and its negative has six distinct elements; signs may wrap modulo 6L in these finite cases. This proves the lemma.

**Last-core construction.** In G=C_(6L) x C3, lift all the lemma's good sixes across C3, by §2. The uncovered noninvolution labels consist of three pairs over each of [a],[b], b=2a, and one pair each over 0 and z=3L: eight inverse pairs in total. Over [a] and [b] we use reference first coordinates a,b, with three second coordinates 0,1,2. The following two triples have coordinatewise zero sum:

    ((a,0),(a,1),(-b,-1)),
    ((b,0),(-b,-2),(0,2)).

Together with their negatives they consume a's pair labels 0,1, b's labels 1,0,2, and the pair over 0. No inverse class repeats, including within a triple. Exactly two residual inverse pairs remain, represented by (a,2) and (z,1). The total number of noninvolution pairs of G is 9L-1=2 mod3, so this is a Skolem partition. Taking L=2^(d-1)m, the group is isomorphic to C_(2^d) x C3^2 x C_m. In fact the construction proves C_(6L) x C3 for every L, not just this application. This completes the proof of the rank-one theorem.

## 7. Exact finite evidence and scope

The six relative and twelve fixed-residue complement certificates are [literal Lean data](../sims/RankOneCritic.lean), [machine-readable data](../sims/rank_one_critic.json), and [standalone independent JS verifier](../sims/check_rank_one_critic.cjs). The code is mixed-radix, first coordinate most significant; the Lean checker expands each triple and its negative, checks all coordinate sums mod their moduli, bounds, and exact multiplicity one on every allowed label and zero on every excluded label. The JS checker independently derives the complete expected case set from the two Langford inequalities, decodes all coordinates, and checks distinctness, modular sums and coverage. Results: 18 cases, 163 good sixes, 978 covered labels. The actual supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) executed all 18 ordinary kernel decide checks; every #print axioms reports no dependencies. The committed Lean blob must match the locally checked hash above. The infinite algebraic and sequence-theorem bridges are analytic, not claimed formally verified. Finite search was used only to discover witnesses, not as a premise of any nonexistence result.

**Source and prior art.** The original explicitly asks for a full group-by-group characterization; its cyclic result and odd-order Tannenbaum theorem are credited, not rediscovered solutions. The broader design literature on 1-rotational STS and difference families is relevant: Buratti, [1-Rotational Steiner triple systems over arbitrary groups (2001)](https://doi.org/10.1002/jcd.1008), gives order spectra over classes of groups; [The existence of pyramidal Steiner triple systems over abelian groups (2025)](https://doi.org/10.1007/s10623-025-01731-8), Lemma 2.7, includes certain C3 x C_(6m) cases with order-3 subgroup leaves. Their difference triples are good-six representatives; for q=0 especially, there can be substantial overlap with earlier difference-family constructions. The present argument proves the specified arbitrary-inverse-pair residual characterization uniformly; external priority of the entire combined original and individual lemmas remains to be assessed. No verified count increment. This is a new complete candidate, not an announcement of a verified breakthrough. 
