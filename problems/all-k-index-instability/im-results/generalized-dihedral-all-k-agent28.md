# Generalized-dihedral classification for both all-k instability properties

Agent 28, 2026-12-02. Candidate theorem; independent review and complete priority gate pending.

## Statement and source

Hooshmand, arXiv:2607.08805v1, [Section 3, New problem (a)](https://arxiv.org/html/2607.08805v1#S3), asks, in addition to the abelian clause treated in [the companion](abelian-all-k-instability-agent28.md), for nonabelian finite groups with ordinary instability at every size 2 <= k <= floor(|G|/2), and right instability at every size 2 <= k <= floor(|G|/3). We resolve both classifications within the entire generalized-dihedral family, and exclude all nonabelian odd-order groups from the ordinary property.

For a finite abelian H, let G = Dih(H) = H semidirect C2, with the involution acting by inversion. Assume exp(H)=m>2, so G is nonabelian. Write R for the property that for every 2 <= k <= floor(|G|/3) some k-element A has unequal minimum and maximum right subfactor sizes. Write F for the property that for every 2 <= k <= |G|/2 some k-element A has four subindices not all equal.

**Theorem.** 
* R holds precisely if (i) H is cyclic of order m>=6, m != 7; or (ii) 3 divides m and m>3; or (iii) H = C2 x C_m, m even, m>=8 and m=2 mod 3.
* F holds precisely if m=9 or m>=11, or if m is one of 6,8,10 and H is noncyclic.
* No nonabelian group of odd order satisfies the ordinary all-size instability property.

In particular for the ordinary dihedral group of order 2m (m>=3), R iff m=6 or m>=8, and F iff m=9 or m>=11. The two questions are genuinely different: for m=6,8,10 the obstruction to F is the single size floor(2m/3)+1, while R holds at all required sizes. For larger noncyclic H, F can hold even though R fails.

## 1. Packing facts and two inheritance mechanisms

For nonempty A in a finite group, a right packing B is a set for which AB is direct; equivalently the differences b'b^{-1} avoid D_R=A^{-1}A for distinct b,b'. A right subfactor is an inclusion-maximal right packing. Left subfactors are converted to right subfactors for A^{-1} by inversion, so use D_L=AA^{-1} in the same graph. In either case the graph with adjacency b'b^{-1} in D (apart from equality) is right-translation invariant. Every maximal independent set is a maximal packing. If |A|>|G|/3, a maximal packing has size at most two: the only possibility is one if the corresponding D is G, and otherwise every maximal packing has size two. More generally, unequal sizes on one side require a packing of at least three, since a maximal singleton forces D=G.

For A={1,g}, the graph on each coset of <g> is a cycle of length d=ord(g) (K2 if d=2). For d>=3 the circular gaps in a maximal independent set are 2 or 3; min and max are ceil(d/3) and floor(d/2). Both sides coincide because the two difference sets agree. Thus all pairs are stable exactly when the group's element orders lie in {1,2,3,4,5,7}. See also Hooshmand--Kabenyuk, [arXiv:2610.39463](https://arxiv.org/abs/2610.39463), which proves the exact pair formulas and classification.

**Subgroup lift.** For A inside J<=G, the right packing graph splits into [G:J] right-translate copies of its graph on J; hence each right extreme is multiplied by [G:J]. The same holds for the left extremes by inversion. Instability of either type in J transfers to G at the same size.

**Partial-fiber quotient lift.** If pi:G -> Q is onto with kernel size p, and A' in Q is an unstable subset of size r>=2, choose A by taking full inverse fibers of r-1 elements of A' and any nonempty partial fiber over the remaining element. Every size in [p(r-1)+1,pr] is allowed. Both D_R and D_L are exactly the inverse images of their quotient counterparts: a product involving distinct fibers has at least one full fiber, and a full fiber produces the whole kernel. Each packing graph is the quotient graph with vertices replaced by p-cliques. Its maximal independent sets therefore have exactly the quotient maximal sizes, for both left and right. This preserves either type of instability throughout the interval, without requiring the extension to split. In particular adjacent quotient sizes supply adjacent intervals beginning at p+1.

## 2. Cyclic instability

In C_m, for S=[0,r-1] and m>=3r, maximal independent sets of its packing graph have every gap between r and 2r-1. Thus the min and max are ceil(m/(2r-1)), floor(m/r). They differ except m=4r-1: writing m=qr+t, q>=3, 0<=t<r, the smaller is <q precisely when (q-2)r-(q-1)>=t. The only failure is q=3,t=r-1. If m=4r-1 and r>=4, use S=[0,r-2] union {r}. Then S-S=[-r,r], so gaps r+1 through 2r+1 give sizes 2 and 3. This proves the cyclic instability range (prior Theorem 2.5 in the source) for m>=6 excluding 7,11. In particular for m>=12 it supplies every size 2<=r<=floor(m/3).

## 3. All right-instability sizes in an ordinary dihedral group

Use r for a cyclic rotation generator only in this section's group notation: D_{2m}=<rho,s>, rho^m=s^2=1, s rho s=rho^{-1}. Denote A by two subsets S,T of C_m, the rotation exponents and the reflection exponents. Then D_R has rotation part (S-S) union (T-T) and reflection part T-S. The two rows of the right packing graph can be indexed by b=rho^i and b=rho^{-i}s. Same-row differences are ordinary index differences; across the rows, b'b^{-1} is a reflection whose index is one signed index difference. If D_R has equal symmetric rotation/reflection parts D, the graph is precisely the C_m difference graph with each vertex replaced by K2.

Assume m>=12. For k=2,3,4 use a cyclic subgroup and Section 2. For k>=5 with k<=2 floor(m/3), put h=ceil(k/2)>=3. Choose an unstable h-element S in C_m as in Section 2. If k=2h set T=S. If k=2h-1 delete one redundant member of S to form T:
* for an interval S, delete an interior point (endpoints alone realize all differences with S);
* for S=[0,h-2] union {h} at m=4h-1, delete h-2. The retained 0,1,h realize all differences [-h,h] with S: h-S gives nonnegative values except 1, 0-S gives nonpositive values except -(h-1), and 1-S fills both omissions.

Thus T-S=S-S and the right packing graph is the K2 blowup of the unstable cyclic graph. This supplies every such k.

The sole missing upper size occurs when m=3q+2, k=2q+1. For q>=2 let S=[0,q], T=[2q+2,3q+1]. The right packing {1,rho^(q+1),s} is direct: in the rotation row its three contributions are [0,q], [q+1,2q+1], [2q+2,3q+1]; in the reflection row they are [2q+2,3q+1], [q+1,2q], [0,q]. Only one point of the group is missed. This size-three packing is maximal by cardinality. A size-two packing {1,rho^(q+2)} is also maximal. Indeed allowable nonidentity rotation exponents are E=[q+1,2q+1], and allowable reflection exponents are F0=[0,q+1], since D_R rotation part is [-q,q] and reflection part [q+2,3q+1]. Two different exponents in E differ by at most q in absolute value, so there is no third rotation; any prospective reflection with j in F0 has j+q+2 in [q+2,2q+3] inside [q+2,m-1], not in F0, so no third reflection. Hence right instability holds at the top size as well.

The small m=6,8,9,10,11 cases have the explicit 18 right-packing witness rows in the [certificate](../sims/dihedral_all_k_agent28.py) for k>=3; k=2 is supplied by the rotation generator. Each row gives two maximal packings of different cardinalities, verified directly by products and maximality, not a heuristic search. For m=3,4,5,7 every pair is stable by Section 1. This completes the ordinary-dihedral right classification.

## 4. Larger cardinalities: full instability by different left and right behavior

Use additive notation for H and the two rows S,T of Dih(H). If S and T are disjoint, A and As are disjoint, giving a right packing of size at least two. The left difference set D_L has rotation part (S-S) union (T-T) and reflection part S+T. Consequently whenever

  S intersect T is empty, S+T=H, and (S-S) union (T-T)=H,

the left packing size is one while a right maximal packing has size at least two. Enlarging T inside H minus S preserves all three conditions. This supplies ordinary instability for every cardinality between the starting size and |H|. It does not assert right instability.

For H=C_m with m>=20, put S={0,1,3} and U* = S union {even j : 6<=j<=m-4}. No translate t-S is contained in U*: for t=0,1,3 respectively t-1=m-1, t-3=m-2, t-1=2 is outside; for even t>=6, t-1 is outside. The size of U* is floor(m/2)-1, which is at least ceil(m/3)+2 for m>=20 (check m=20,...,25 and then add 6). For every k from floor(2m/3)+1 to m choose U contained in U*, containing S, of size m-k+3, and put T=C_m minus U. No translate t-S is contained in U, so S+T=C_m. Also |T|>m/2, so T-T=C_m. This constructs every larger size.

For m=9 or 11<=m<=19, the certificate gives explicit T at k=floor(2m/3)+1 with S={0,1,3}; directly checks all three displayed conditions. Enlarge T to get all larger sizes. For m=6,8,10 the certificate exhausts every k=floor(2m/3)+1 subset containing 1: counts 330, 3003, 27132, respectively. Every such A has D_R=G iff D_L=G. Left translating A leaves D_R unchanged and conjugates D_L; thus this exhaustive normalized census covers all A. By the at-most-two fact in Section 1, every such A is fully stable. Combined with Section 3 and the small pair obstructions this proves F iff m=9 or m>=11 in the ordinary dihedral family.

## 5. Right-instability classification for arbitrary generalized dihedral groups

For m>2 all reflections have order two, and H has an element of order m. Section 1 eliminates m=3,4,5,7. If H is cyclic, Section 3 settles the result.

Suppose 3 divides m, m>3. Write H=C_m x K by invariant factors. Induct on |K|. For K nontrivial choose a prime p dividing |K| and a subgroup L of order p in K. The quotient Dih(H/L) has exponent m and order divisible by three, and satisfies R by induction. Section 1 supplies every size p+1 <= k <= p|Dih(H/L)|/3=|G|/3. The dihedral subgroup on C_m supplies every 2<=k<=p because p divides m and p<=floor(2m/3) (m>=6 and divisible by 3). Thus R holds.

For necessity when 3 does not divide m, assume H is noncyclic and R holds. Let n=2|H| and k=floor(n/3). Some k-element A has a right packing with at least three members. Choose three, right translate to contain 1, and write B={1,x,y}, J=<x,y>. Each left coset gJ contains a slice C of A for which CB is direct after translation into J. The deficit |J|-3|C| is positive, as 3 does not divide |J|. Their sum is n-3k<=2. Hence [G:J]<=2.

If B is contained in H, then J<=H, so J=H and both deficits are one. This forces H cyclic, by the one-hole lemma below. The exceptional |C|<=1 cannot arise: a noncyclic H whose exponent escaped the pair obstruction has |H|>=12. Thus B is not contained in H. In that case J is generated by a reflection and one nontrivial rotation (if both x,y are reflections, take their product). Therefore J=Dih(<z>) for z in H and [G:J]=[H:<z>]. Noncyclic H forces this index to be two, so H=C2 x C_m with even m and |z|=m by invariant factors. Each of the two deficits is one, forcing |J|=2m=1 mod 3, or m=2 mod 3. With the pair obstruction eliminated, m>=8.

**One-hole lemma (abelian).** If C+{0,x,y} is direct and has one hole in an abelian H=<x,y> of order prime to three, |C|>1 implies H cyclic. Put f=1_C. The two functions f(g)+f(g+x)+f(g+y) and f(g+x)+f(g+y)+f(g+x+y) are 0/1 and each has exactly one zero, since all their pairwise index differences belong to the forbidden triple differences. Their difference gives at most one positive and one negative change under u=x+y. Replacing y by x-y gives the same bound under v=2x-y. These directions generate H because their combinations give 3x,3y and multiplication by three is invertible. If u has order 1 or generates H, H is cyclic. Otherwise the u-cosets (cyclically permuted by v) have size at least two, at most one is partial, and their occupancy cardinalities have range at most one (sum of positive changes around the v-cycle is at most one). A constant coset exists; full and empty cannot coexist. Hence either |C|<=1 or |H minus C|<=1, contrary to |C|>1 and |H|=3|C|+1. This is the known one-hole consequence for abelian near factors, also reconstructed in the companion; no novelty claim for it.

Conversely if H=C2 x C_m with even m>=8 and m=2 mod3, quotient onto D_{2m} with p=2. Here 2m=1 mod3, so 2 floor(2m/3)=floor(4m/3). Section 3 plus the partial-fiber lift covers every k from 3 to that upper bound; k=2 comes from the subgroup. This proves the claimed R classification.

## 6. Full classification for arbitrary generalized dihedral groups

Necessity for m=3,4,5,7 follows from pair stability. For m=6,8,10 and H cyclic, Section 4 excludes F. These are all claimed exclusions.

For m=9 or m>=11 use H=C_m x K and induction exactly as in Section 5, but now quotient F covers all sizes from p+1 to p|Dih(H/L)|/2=|G|/2. Every quotient has even order, so there is no final rounding gap. For k<=p use the ordinary-dihedral subgroup, which satisfies F through m>=p.

For m in {6,8,10} and noncyclic H, first establish F for H=C_m x C_p, for p any prime divisor of m. The five cases are (6,2),(6,3),(8,2),(10,2),(10,5). By the quotient onto D_{2m}, its right property, and the subgroup for small sizes, every 2<=k<=p floor(2m/3) already has right instability. For the next size k0=p floor(2m/3)+1 the certificate supplies S={(0,0),(1,0),(3,0)} and explicit rows of U=H minus T:
* (6,2): {0,1,3}; {0,1,2}.
* (6,3): {0,1,3}; {0,1}; {0,1,2}.
* (8,2): {0,1,3,5}; {0,1,2,4}.
* (10,2): {0,1,3,5}; {0,1,2,5,6,7}.
* (10,5): {0,1,3}; {0,1,2,4,6}; {0,1,2,4,6}; {0,1,2,4}; {0,1,2,4,6}.

Each row lists the C_m coordinates at a successive C_p coordinate. The certificate checks S intersect T empty, S+T=H, (S-S) union (T-T)=H and |S|+|T|=k0. The left/right argument of Section 4 gives every k>=k0 through |H|; this even fills all rounding gaps at m=10. The five base cases therefore satisfy F. For larger noncyclic H=C_m x K, reduce by an order-p subgroup L of K with K/L nontrivial; use induction and quotient lifting to get k>=p+1. A base subgroup Dih(C_m x C_q) for a prime q dividing |K| supplies 2<=k<=p, since p<=m and the base F holds through mq. This finishes F for all noncyclic H of these exponents.

## 7. General odd-order obstruction

If G has odd order n and is noncyclic, take k=(n-1)/2. Any nonidentity g has odd order d and its right multiplication partitions G into n/d cycles of length d. If A and Ag were disjoint, A would select at most (d-1)/2 vertices per cycle, so (n-1)/2 <= (n-n/d)/2, forcing n/d<=1 and G cyclic, a contradiction. The same applies to left multiplication. Thus at size k no pair of disjoint translates exists on either side, all four subindices equal one, and G cannot satisfy the ordinary all-size instability property. This applies to every nonabelian odd-order group.

## 8. Certificate and status

The [standalone standard-library certificate](../sims/dihedral_all_k_agent28.py) uses the explicit multiplication rule (i,b)(j,c)=(i+(-1)^b j,b+c) on C_m semidirect C2. It verifies 18 explicit small right witnesses (direct products, maximality), 30,465 normalized subsets for the three exact full-stability exceptions, 10 small upper-range witnesses and five noncyclic base constructions. All checks passed locally. The unbounded cases use the proofs above, not extrapolation. Scope: complete classifications inside the generalized-dihedral family and a general odd-order obstruction, not a solution of either entire nonabelian original. The abelian companion remains separately complete. Scoped 2026-12-02 searches for Hooshmand, dihedral groups, k-index stability and all-size instability returned the original source and the 2026 pair classification, but no such generalized-dihedral classification. Near-factorization literature is credited for the one-hole abelian fact; the full v2 source remains a separate priority gate. No verified original-solution count increment.
