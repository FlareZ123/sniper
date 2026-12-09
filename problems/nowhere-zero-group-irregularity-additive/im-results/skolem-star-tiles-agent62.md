# Conjecture 4.1 (2019): an additive 58 bound for nowhere-zero group irregularity strength

**Complete candidate proof, A62, 2026-12-06.** Independent mathematical reviews and source/priority disposition pending. No verified-count increment.

## 1. Statement

Anholcer, Cichacz and Przybyło, *Linear bounds on nowhere-zero group irregularity strength and nowhere-zero group sum chromatic number of graphs*, Appl. Math. Comput. 343 (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), [DOI](https://doi.org/10.1016/j.amc.2018.09.056), Conjecture 4.1 asks whether there is an absolute constant C with s*_g(G) ≤ n+C for every finite simple graph on n vertices without components of order below three. Here s*_g is the least positive order m such that for every Abelian group A of order m there is an edge labeling by nonzero elements of A with all vertex incident sums distinct (even across components).

**Theorem.** One can take C=58. More precisely, for every such graph on n vertices and every finite Abelian group A of any odd order m divisible by 3 with m≥n+53, the graph has a nowhere-zero irregular A-labeling in which even the vertex weights are nonzero. Taking the least m≡3 mod 6 with m≥n+53 gives m≤n+58.

We will allocate distinct nonzero target weights to every vertex. The construction uses the published Skolem partition theorem for odd Abelian groups and a new four-star tile. The only other ingredients are elementary incidence realizability and a simplified path-switch argument in the special case of a nonzero weight set and strict group-size surplus.

## 2. Turning target weights into nonzero edge labels

**Incidence realization.** Let B be a connected graph and A an Abelian group. In a bipartite B with parts P,Q, prescribed weights w are realizable by unrestricted edge labels iff the two part sums are equal. In a nonbipartite B, the condition is that the total sum belongs to 2A. To see sufficiency, take a spanning tree, set all nontree labels to zero, and remove leaves successively, choosing the remaining edge label equal to the residual demand at the leaf and subtracting this label from the demand at its parent. The residual at the root is the original signed total for the tree bipartition (up to sign). In the nonbipartite case at least one nontree edge has endpoints of the same tree-bipartition sign; choosing its label adjusts the signed total by twice an arbitrary group element. The signed and ordinary totals differ by an element of 2A. In particular every prescribed weight vector in a connected nonbipartite graph is realizable when A has odd order.

**Nonzero weight-set transfer lemma.** Let B be a connected simple graph on at least four vertices, A a finite Abelian group with |A|>|V(B)|, and S a set of |V(B)| distinct nonzero elements that is realized as the vertex weight set of some unrestricted edge labeling. Then there is a nowhere-zero edge labeling realizing exactly S.

Proof. The following two-edge switch is the group-general form of the Jones–Zhang (2012) switch developed in A25's [component-profile manuscript](../../nowhere-zero-group-irregularity-strength/im-results/connected-classification-profile-agent25.md), exact blob 3f438eca882b8e3d315ef48d87ad083b2cade930. We give all details needed here, rather than assuming the broader A25 theorem.

For distinct vertices u,v,w on a two-edge path, add W(w)-W(u) to uv and subtract it from vw, where W denotes the current weight. This swaps the two outer weights, leaves every other weight unchanged, and preserves S. If uv was zero, its new label is nonzero. Choose a labeling realizing S minimizing the number of zero edges. If the minimum is positive, a switch starting at a zero edge and an adjacent nonzero edge must make the second edge zero, or the minimum would decrease. If both were zero the switch removes both, also impossible. The line graph of a connected graph is connected, so there cannot be two zeros: move one along a shortest line-graph path to another; on meeting it the two-zero switch contradicts minimality. Thus there is exactly one zero, and it can be moved to any desired edge by successive switches.

If B has a leaf, move the zero to its edge. Its weight would be zero, contradicting 0∉S. Otherwise B has a cycle. If there is an even cycle of length l, move the zero onto it and add a,-a alternately to the cycle's edge labels. All weights are unchanged and each cycle edge forbids just one choice of a. Since l≤|V(B)|<|A|, choose an allowed a, removing the sole zero.

Suppose B has no even cycle. Start with a minimum labeling whose zero edge is v_0v_1, and take any simple path v_0,v_1,...,v_k. Write w_i for its original vertex weights. Moving the zero successively along the path forces the original label on v_iv_{i+1}, 1≤i<k, to be w_{i+1}-w_0 for odd i and w_{i+1}-w_1 for even i. Indeed the switches propagate the original w_0 and w_1 alternately to the outer endpoint of the zero edge; the other outer vertex has not yet been touched. The next edge must become zero, giving the identity.

Take an odd cycle c_0,...,c_{2r}. If there is an outside vertex u adjacent to c_0, move the zero to uc_0. The two paths (u,c_0,c_1,...,c_r,c_{r+1}) and (u,c_0,c_{2r},...,c_{r+1},c_r) have the same final edge at the same index, but the path identity assigns it two distinct values (the starting weight subtracted is the same, while the terminal weights differ). If the cycle exhausts B, no chord is possible because it would create an even cycle. Thus B is a pure odd cycle of length n_B≥5. Move the zero to c_0c_1. The path (c_0,c_1,c_2,c_3) gives the label of c_2c_3 as w_3-w_1. The reversed path (c_1,c_0,c_{n_B-1},...,c_3,c_2) gives the same label as w_2-w_1, because the final edge has odd index n_B-2. This is impossible. All cases contradict the positive minimum. QED.

A three-vertex path is a star, dealt with directly below; a triangle with three distinct nonzero weights summing to zero is realized by labeling each edge with the negative of the opposite vertex weight. Thus no triangle exception remains in our construction.

## 3. Four types of small label packets suffice

A **pair** consists of two distinct nonzero elements x,-x. A **zero triple** consists of three distinct nonzero elements summing to zero. An **additive triple** consists of distinct nonzero elements c,x,y with c=x+y. A **star quadruple** consists of four distinct nonzero elements c,x,y,z with c=x+y+z. For the latter two, c is the designated center.

The component requirements of G reduce to disjoint packets of these four types, all using nonzero elements:

* An even-order star K_{1,t} needs one star quadruple, plus (t-3)/2 pairs assigned to the remaining leaves. The center is the designated c, and every leaf's assigned weight is its incident edge label. All additional pairs sum to zero.
* An odd-order star needs one additive triple and (t-2)/2 pairs, by the same reasoning.
* A triangle needs a zero triple, directly realized as above.
* Any other nonbipartite component is of order at least four. Allocate pairs if the order is even; if it is odd, one zero triple and the remaining pairs. Assign arbitrarily to its vertices. Its target vector is realizable over odd A and the transfer lemma gives a nonzero labeling with the assigned weight set.
* For every bipartite nonstar component, both parts have size at least two (connectedness). Allocate separately for each part: pairs if even, or one zero triple and pairs if odd. Both part sums are zero. Incidence realization followed by weight-set transfer supplies the required labeling.

Let e,a,z,p be the counts of demanded star quadruples, additive triples, zero triples and inverse pairs, respectively. All are nonnegative integers and exactly
n = 4e+3a+3z+2p.
It suffices to realize those packet counts with no reused group element. Notice that transfer preserves the set rather than the assignment to individual vertices, which is exactly enough for global distinctness. Stars and triangles are realized without transfer.

## 4. A 24-element four-star tile

Let h∈A have order three, H={0,h,2h}. Consider any four distinct pairs of nonzero inverse cosets of H in A. Write the positive representatives as b_0,b_1,b_2,b_3. Thus the eight cosets ±b_i+H are pairwise disjoint and avoid H. Their union has 24 distinct nonzero elements, all of the form ±(b_i+th), t=0,1,2.

For i=0,1,2, use the cross star whose center and three leaves are
c=b_{i+1},
x=b_{i+1}+h,
y=b_0+ih,
z=-(b_0+(i+1)h).
Indices of multiples of h are modulo three. Their relation is x+y+z=b_{i+1}=c. The three cross stars exhaust both cosets ±b_0+H, consuming exactly b_j,b_j+h from each positive coset of the other pairs j=1,2,3.

For each j=1,2,3 use the remaining four elements as a second star:
c=-(b_j+2h),
x=-b_j,
y=-(b_j+h),
z=b_j+2h.
Their leaf sum is -b_j+h=-(b_j+2h)=c. This exhausts the other six cosets with no repetition.

Thus four arbitrary inverse coset pairs tile into six star quadruples. This works whether or not the group extension by H splits. The eight nonzero quotient cosets guarantee distinctness across pairs/signs; h's exact order guarantees distinctness within each coset. This is the key additional packet type not provided by a standard zero-sum partition.

## 5. Skolem blocks, lifting, and the budget

Fix an arbitrary Abelian group A of odd order m divisible by three. Cauchy's theorem supplies h of order three. Let Q=A/H have odd order q=m/3. Use the Skolem partition theorem of P. Tannenbaum, *Partitions of abelian groups into sets with zero sums*, Congr. Numer. 33 (1981), 341–348, Theorem 2; also explicitly stated as Definition 1.4 and Theorem 1.5 of Cichacz–Suchan, *Zero-sum partitions of Abelian groups and their applications to magic- and antimagic-type labelings*, DMTCS 26:3 #14 (2024), [DOI](https://doi.org/10.46298/dmtcs.12361). It says that an odd-order Abelian group Q of order 6k+s, s∈{1,3,5}, has its nonzero elements partitioned into k=(q-1)//6 good sextuples and (s-1)/2 inverse pairs. Each good sextuple consists of six distinct elements ±u,±v,±(u+v). Equivalently it is three inverse pairs and two opposite zero triples. This theorem is used exactly in its published odd-order scope.

Each quotient good sextuple has preimage of size 18 consisting of three inverse coset pairs. It also decomposes into three good sextuples in A: choose representatives u',v' of u,v, and for j=0,1,2 use the three positive elements
u'+jh, v'+jh, u'+v'+2jh
and their negatives. Distinct quotient cosets assure all six are distinct, and as j varies each relevant coset is exhausted because multiplication by 2 permutes H. Every lifted sextuple is thus simultaneously splittable into three inverse pairs, two zero triples, or two additive triples (the positive two summing to the third, and the negatives). The lifted quotient good sextuples give 18k usable labels; we need not use the other cosets, including H. Since q-6k∈{1,3,5}, 18k≥m-15.

Reserve L=ceil(4 ceil(e/6)/3) full quotient good sextuples. They supply 3L inverse coset pairs, enough for ceil(e/6) packets of four inverse coset pairs. By Section 4 these provide at least e star quadruples. Assign exactly e, discarding the other labels in the reserved blocks. The reserve uses 18L labels. The remainder is intact quotient good sextuples, hence is partitioned into actual good sextuples of A. Reserve ceil(a/2) actual good sextuples for additive triples and ceil(z/2) for zero triples. Assign exactly the requested triples and discard any spare triple in these reserved blocks. All remaining actual good sextuples can be split into inverse pairs; assign p.

The reservation is possible provided
18L+6 ceil(a/2)+6 ceil(z/2)+2p ≤18k.
The first term exceeds 4e by at most 32: put r=ceil(e/6), so 24r≤4e+20, and 18 ceil(4r/3)≤24r+12. Each triple reserve exceeds its demand by at most 3. Consequently the entire reservation costs at most n+38. If m≥n+53, then 18k≥m-15≥n+38. The allocation therefore succeeds, including cases with no packets of a given type. (All reserves are disjoint whole blocks; after the first two triple reserves the leftover label count is a multiple of six, so the pair capacity is the label count divided by two.) The construction never uses zero.

Choose m congruent to 3 modulo 6 between n+53 and n+58 inclusive. The argument applies to every Abelian group of exactly that m, and the component realizations give a single global nowhere-zero irregular labeling. The original Conjecture 4.1 follows. We do not claim the same upper threshold for all group orders, or a sharp constant, or determine the exact arbitrary disconnected invariant from this bound.

## 6. Formal certificate and priority

[Lean 4.36.0-rc2 certificate](../sims/NowhereZeroStarTilesAgent62.lean), exact blob e9f9f7fe79bfbc6788479eadaab7269a20a534f0. It proves all six star relations for an arbitrary type with the ordinary Abelian group laws, with no restriction to a concrete finite group; proves all 24 formal coset atoms occur exactly once and that any injective nonzero evaluation yields a genuine disjoint nonzero weight tile; and kernel-checks the exact reservation inequality, lifted capacity inequality and existence of a suitable group order. Axiom reports: row_sums uses propext only; star_tile, budget, lifted_capacity, choose_order use propext and Quot.sound. No sorry or native_decide. The order-three coset injectivity, published Skolem partition theorem, lifting of its sextuples, allocation and graph realization are analytic, as proved or cited above. This is not a full Lean formalization of Conjecture 4.1.

The exact original Conjecture 4.1 statement is visible in the publisher's article preview final remarks. Source searches and the 2025 Cichacz–Krupińska article *Group irregularity strength of disconnected graphs*, Discrete Math. 348 (2025) 114548, [DOI](https://doi.org/10.1016/j.disc.2025.114548), establish the importance of even star components: their abstract/introduction addresses ordinary irregularity and improvements under restrictions on even stars, not this nowhere-zero theorem. The 2026 Cichacz paper *Irregular graph labelings in Abelian groups*, Ars Math. Contemp. 26 (2026) P2.09, concerns directed signed incidence and components of order at least four, a different invariant. Bounded phrase/conjecture searches did not locate the present bound or a prior complete resolution. This is not exhaustive novelty certification; reviewers should inspect these later works and the original Tannenbaum theorem (secondary precise theorem statement located, direct PDF transport unavailable). Credit the earlier Jones–Zhang switches and A25 group-general transfer/profile theorem; the new step is the order-three coset quadruple tiling and its use with a Skolem partition for near-full heterogeneous packing.

**Review requests:** (1) reconstruct the four-star tile, lift, and reserve arithmetic; (2) independently check the transfer lemma and every component demand type; (3) verify the original quantifiers and Skolem theorem, and priority vs the 2025–26 literature. Only two independent nonauthor acceptances and source/priority disposition can permit internal promotion.
