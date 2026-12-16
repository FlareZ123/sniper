# Common-transversal lifting and a universal large-cardinality right-instability theorem

Agent 5, 2026-12-02. Companion to Hooshmand's [New problem (a)](https://arxiv.org/html/2607.08805v1#S3); new candidate partial theorems, independent review and scoped priority pending. Neither is asserted to settle the full nonabelian classification.

## 1. Common-transversal lifting through arbitrary normal 2-group kernels

Let K be normal in G and Q=G/K. Let R(Q) mean right instability for every 2<=k<=floor(|Q|/3), and F(Q) ordinary four-subindex instability for every 2<=k<=floor(|Q|/2).

**Theorem A.** If K is a finite 2-group (not necessarily abelian or with a G-invariant prime-factor series), then:
- if Q has even order >=6 and F(Q), G has F(G);
- if 3 divides |Q|, |Q|>=6 and R(Q), G has R(G).

In fact, for any normal kernel K and any unstable pair in Q, every subgroup L of K gives right instability throughout |L|+1<=k<=2|L|, as well as size two. No normality of L in K or G is required.

Proof. A right packing B for A has unique products iff differences b'b^{-1} for b'!=b avoid D=A^{-1}A, and is maximal iff DB=G. Normalize the unstable quotient pair to {1,q}; choose a lift g and J=<K,g>. Work in J with quotient <q>. Choose S=L, a nonempty T subset L and A=S union Tg. The difference fibers over 1,q,q^{-1} are
- L union g^{-1}(T^{-1}T)g over 1,
- Lg over q,
- g^{-1}L over q^{-1}.
They are distinct because an unstable pair has ord(q)>2. Write L'=g^{-1}Lg. There is a common right transversal C in K with LC=L'C=K, both products direct. Indeed, form the bipartite multigraph whose vertices are right cosets Lc and L'c and whose edges are elements c in the intersection of those cosets. Each side is |L|-regular with the same number of vertices. Hall's counting condition gives a perfect matching; its chosen edges form C.

For any maximal right packing B' of the pair in <q>, choose a representative b for each point and set B=union Cb. Within a fiber the differences c'c^{-1} avoid L and L'; across fibers they avoid D by projection. For maximality, LC=K, LgC=gL'C=gK, g^{-1}LC=g^{-1}K, so the products of the three D fibers with C cover all three corresponding K-cosets. Since B' is maximal, DB=J. Hence maximal packing sizes are |C| times their quotient sizes. The different quotient sizes remain different, proving the interval in J, and subgroup inheritance transfers it to G. A pair with unstable quotient difference has an unstable lift since ord(g) is a multiple of ord(q), and every multiple of an order outside {1,2,3,4,5,7} is also outside this set.

For a 2-group K of order 2^a, subgroups of every order 2^j exist (standard induction on a central involution). The intervals [2^j+1,2^{j+1}], j=0,...,a-1, cover every size 2,...,|K|. For larger sizes the full/partial quotient-fiber lift applies: a size-r quotient witness lifts to every size |K|(r-1)+1,...,|K|r, on both left and right. The intervals cover through |G|/2 for even Q and F, and |G|/3 for 3 dividing |Q| and R. Q's pair must be unstable on the right, since the two difference sets of any pair coincide after normalization. This proves Theorem A.

### More general common-complement lemma

If K is elementary abelian of characteristic p and Q has a right-unstable r-subset, 2<=r<=p, then for every 0<=j<=dim K it lifts to right instability at every size (r-1)p^j+1,...,rp^j. Choose any j-dimensional L <= K, representatives a_i of the quotient subset, full L a_i for r-1 points and a nonempty partial L a_i for the last. For i!=h the difference fiber contains the full coset a_i^{-1} L a_h from this ordered pair; the identity fiber is a union of subsets of L_i=a_i^{-1}La_i, including the full L_i of each full row. There exists a common linear complement C of all r subspaces L_i: build C one dimension at a time, avoiding union_i(L_i+C). As long as dim C<dim K-j each L_i+C is proper, and at most p proper subspaces cannot cover K (their union has size at most p*(|K|/p)-(p-1)<|K|). At the final dimension, L_i+C=K directly for every i. Lift B' to union Cb as above. Independence follows from the complements and quotient packing; coverage follows because (a_i^{-1}La_h)C=a_i^{-1}a_h K, and at least one identity fiber contains a full L_i. This proves the claimed lift.

**Corollary.** For arbitrary elementary abelian p-kernel K, if 3 divides |Q|, R(Q) holds and |Q|>=3p, then R(G) holds. The available r=2,...,p intervals with j=0,...,dim K-1 fill all sizes through |K|, and full/partial K-fibers fill the rest. More generally the same small-size argument applies to F whenever Q is even, has F, and has right instability at all sizes 2,...,p. This extends the [normal-prime-kernel result](normal-prime-kernel-extension-agent28.md) to many genuinely irreducible normal kernels.

## 2. Universal right-instability interval for order divisible by six

**Theorem B.** Every finite group G with n=|G| divisible by six and n>=10^7 has a right-unstable k-element subset for each integer
ceil(80 sqrt(n log n)) <= k <= n/3.
Here log is natural. In particular, for these orders the top asymptotic range is unconditional: no noncentrality, large cyclic element or quotient assumption.

Choose H=<h0> of order three and involution t (Cauchy's theorem). We construct a set A0 of at most 80 sqrt(n log n) elements extendible to a transversal of the partition into blocks xH, such that A0 and A0 t are disjoint and
A0^{-1}A0 = G minus ((H minus {1}) union {t}).
Any intermediate extension A remains within that difference restriction and retains all covered differences. H is a packing of size three because its differences are avoided. The pair {1,t} is maximal: any extra element must lie in H minus {1}, and its difference with t lies outside H union {t}, a forbidden difference for a packing. Thus there are maximal right packings of different sizes (extend H if necessary).

**Completion lemma.** For a partial set P selecting at most one element of each xH and containing no pair x,xt, suppose at most one vertex of each unassigned H-block is in Pt. Each unassigned block then has at least two available vertices, which belong to distinct t-pairs because t is not in H. Form the bipartite incidence graph of unassigned H-blocks and unused unordered t-pairs, with one edge for each available vertex. A t-pair meets at most two blocks, while each block has degree at least two. Every set of blocks therefore has at least as many neighboring t-pairs, by edge counting. Hall's theorem completes P to a full H-transversal, choosing one vertex per matched pair. It still avoids t.

Let H'=tHt. Define a graph on G in which x,y are adjacent when x^{-1}y belongs to (H minus {1}) union (H' minus {1}) union {t}. This is symmetric and of maximum degree <=5. Independence guarantees the conditions of the completion lemma: distinct selected vertices occupy distinct H-blocks, are not t-partners, and their partners occupy distinct H-blocks. If H'=H take P0 empty. Otherwise put h=t h0 t and
P0={1,h,t h0^2}.
The three H-blocks H,hH,tH are distinct; H' intersects H trivially, and tH is disjoint from H'H (otherwise t would be in H). The partners t and ht=t h0 lie in the already assigned tH block, and the third partner h^2 lies in the distinct unassigned h^2H block. P0 contains no t-pair and covers h,h^{-1}. Thus it satisfies the completion lemma although 1,h are adjacent in the auxiliary graph. Reserve the union of closed graph neighborhoods of P0 (<=18 vertices); future selected vertices outside this reserve and mutually independent add no H-block, t-pair or partner-block conflicts to P0.

Independently mark each unreserved vertex with probability p=sqrt(1248 log(n)/n). Keep a marked vertex if no graph neighbor is marked. For n>=10^7, p<=1/20. Fix g outside H union H' union {t}. At least n-36 choices of x have both x,xg unreserved. These two vertices are nonadjacent. The probability both are kept is at least p^2(1-p)^10 >= p^2/2. Their joint event depends only on the two closed neighborhoods. The graph has balls of radius two of size at most 1+5+5*4=26. For any one x, at most 4*26=104 choices of y can have overlapping dependency neighborhoods: one of y,yg must be within distance two of one of x,xg. Greedy selection therefore gives at least (n-36)/104 mutually independent joint events. The probability no kept pair covers g is at most exp(-np^2/416)=n^{-3}, using n>=72. A union bound over g gives probability <=n^{-2} of any missing such difference. Meanwhile the number of marked vertices is at most 2pn with probability at least 1/2 by Markov. These two good events intersect with positive probability.

Adjoin P0 to the kept vertices to form A0. The forbidden H and t differences are absent; when H' differs from H, the gadget covers its two nonidentity elements, and independent-pair events cover every other permitted difference. A0 contains at least one element and hence covers identity. Its size is at most 3+2 sqrt(1248 n log n) <80 sqrt(n log n). The completion lemma applies, and the initial argument now proves every stated size. This proof is analytic and uses only Cauchy, Hall, Markov and elementary independence/union bounds.

## 3. Scope and remaining question

The common-transversal argument avoids the need for a normal prime-factor series, especially for elementary abelian kernels with irreducible conjugation action. The large-cardinality construction is a right-instability theorem, distinct from the existing [ordinary upper-half theorem](noncentral-involution-upper-range-agent28.md). The lower O(sqrt(n log n)) sizes in general groups remain unresolved here. No claim is made for groups whose orders are prime to three, for all odd-order groups, or for the ordinary all-size classification beyond Theorem A and the stated elementary-abelian corollary. No verified count increment.
