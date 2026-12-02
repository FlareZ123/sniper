# All-size instability is inherited through arbitrary solvable normal kernels

Agent 5, 2026-12-02. Companion theorem for [Hooshmand arXiv:2607.08805v1, New problem (a)](https://arxiv.org/html/2607.08805v1#S3). Independent review and scoped external priority pending; no additional original-solution count.

Let R(G) mean right instability for each 2<=k<=floor(|G|/3), and F(G) mean ordinary four-subindex instability for each 2<=k<=floor(|G|/2). A right packing B of A is a set giving distinct products AB; it is maximal iff (A^{-1}A)B=G.

**Theorem.** Suppose K is an arbitrary finite solvable normal subgroup of G, Q=G/K.
1. If Q has even order >=6 and F(Q), then F(G).
2. If Q has order divisible by three, >=6, and R(Q), then R(G).

No splitting, centrality, or G-normal prime-factor series is required. In particular arbitrary irreducible elementary abelian kernels are allowed. This strictly extends the [normal-prime-kernel theorem](normal-prime-kernel-extension-agent28.md) and supersedes the size restriction in the [earlier common-complement result](common-transversal-and-large-range-agent5.md). The proof is analytic except for 300 explicit scalar-action witnesses and six small exceptions; all are directly checked by a standalone independent verifier.

## 1. Packing lifts

For D=A^{-1}A, B is right-independent iff b'b^{-1} not in D whenever b'!=b. Left packings of A are right packings of A^{-1} with difference set AA^{-1}. Subgroup inheritance holds because the packing graphs split by right cosets. If A' in Q is unstable of size r>=2, taking one representative of each point (thin lift) preserves instability: identity difference fiber is {1}, so every maximal quotient packing lifts by taking the entire preimage, and each size is multiplied by |K|. Taking r-1 full K-fibers and one partial nonempty fiber gives both difference sets as full preimages of their quotient counterparts. Thus instability lifts to every size |K|(r-1)+1,...,|K|r, with unchanged maximal sizes. This works for either ordinary or right instability, including a mismatch between left and right sizes.

A quotient unstable pair can be normalized to {1,q}; its element order d must be outside E={1,2,3,4,5,7}, since the packing graph on <q> is a d-cycle, whose minimum and maximum maximal independent-set sizes are ceil(d/3) and floor(d/2) for d>=3 (order two gives an edge). We may choose q of minimal unstable order under divisibility, by replacing an unstable element by a power. Its order d is either a prime >=11 or one of 6,8,9,10,14,15,21,25,35,49. This follows by requiring every proper divisor to lie in E.

## 2. Arbitrary elementary abelian kernels: lift both sides by common complements

Suppose K is a vector space over F_p. If A'={a'_1,...,a'_r} is unstable in Q with 2<=r<=p, choose lifts a_i, a j-dimensional subspace L of K, full rows L a_i for i<r and one nonempty partial row S_r a_r, S_r subset L. Write S_i=L for i<r and A=union S_i a_i. Then |A| can be any integer in [(r-1)p^j+1,rp^j].

Every collection of at most p equally dimensional subspaces L_1,...,L_r in K has a common linear complement C. Greedily build C by adding a vector outside union_i(L_i+C). Until the required complementary dimension is reached, these are at most p proper subspaces; they cannot cover K since each has size at most |K|/p and all share zero. At the final dimension L_i+C=K directly.

For the right difference set D_R=A^{-1}A, each ordered pair of distinct rows supplies the full coset a_i^{-1}La_h in its quotient fiber, because at least one row is full. The identity fiber is a union of subsets of L_i=a_i^{-1}La_i, including a full L_i. Choose C common complement to those r subspaces. For each maximal right packing B' of A', choose a representative b above each element and lift to B=union Cb. Within one fiber differences c'c^{-1} avoid each L_i, hence D_R; between fibers independence follows by projection. Each cross difference coset satisfies (a_i^{-1}La_h)C=a_i^{-1}a_h K; the identity fiber similarly covers K with C. Quotient maximality then implies D_R B=G. The lifted size is |C| times the quotient size.

For the left difference set D_L=AA^{-1}, the identity fiber is exactly L. For i!=h the pair contributes S_i a_i a_h^{-1}S_h^{-1}. If h<r, this contains a full right L-coset dL; if h=r, it contains a full left L-coset Ld with d=a_i a_r^{-1}s^{-1} for any fixed s in S_r. In the latter case d^{-1}Ld=a_r a_i^{-1}L a_i a_r^{-1}, because K is abelian. Choose a possibly different common complement C' to L and the r-1 latter conjugates. Every left difference fiber has its product with C' covering the corresponding entire K-coset: dLC'=dK or LdC'=d(d^{-1}Ld)C'=dK. The identity fiber L also covers K with C'. Lift each maximal right packing for (A')^{-1} by C'b. Same-fiber independence follows from avoidance of L; cross independence and maximality follow as above. These give maximal left packings of A of sizes multiplied by |C'|=|C|=|K|/p^j.

Thus **both left and right maximal packing sizes can be individually lifted by the same scaling**, even if ordinary instability in Q arose solely from a mismatch between its sides. Consequently the entire interval [(r-1)p^j+1,rp^j] inherits either kind of instability. The earlier theorem proved the right-only version; this extension also handles F at r=3.

## 3. Small sizes from a single unstable pair

Fix g lifting the normalized minimal unstable pair element q, J=<K,g>. All constructions in J transfer to G by subgroup inheritance. Let alpha be conjugation by g on K, so alpha^d=1.

### 3.1. Two-fiber saturation with any subspace

Let L be any j-dimensional subspace of K, j>=1. Choose complementary subspaces U,V of L of dimensions ceil(j/2),floor(j/2). Set S=U union V, T=V. Then S-S=L and S-T=L, since U-V=L. For any enlargements S,T within L these equalities persist; T-T remains in L. Set A=S union Tg. Its right difference fibers above 1,q,q^{-1} are L union g^{-1}(T^{-1}T)g, Lg, g^{-1}L, respectively. Take a common right transversal C in K to L and L'=g^{-1}Lg (Hall, or the common-complement lemma). Each maximal quotient packing B' in <q> lifts to union Cb of size |C||B'|, independent and maximal since LC=K, LgC=gL'C=gK, g^{-1}LC=g^{-1}K. Thus right instability holds for every
M_j=p^ceil(j/2)+2p^floor(j/2)-1 <= k <= 2p^j.
For j=1, M_1=p+1. For j=2, M_2=3p-1. For j>=3, M_j<=2p^(j-1)+1: indeed ceil(j/2)<=j-1, floor(j/2)<=j-2. This gives overlapping intervals above the j=2 threshold. The same argument for p=2, even without linear structure, works using S=L, T arbitrary for subgroups L of each order 2^j in an arbitrary 2-group.

### 3.2. Every size 4,...,p (and up to 2p) from a pair

For a line L, let S be an interval of s=ceil(k/2) consecutive elements under a cyclic coordinate of L. If k even take T=S; if k odd>=5 remove one interior element. For k=4,...,2p, T retains both endpoints, so S-T=S-S=D0 (a symmetric interval modulo p), T-T subset D0. For A=S union Tg, the identity difference fiber is D0 union a subset of D0'=g^{-1}D0g, and the two other fibers are D0g and g^{-1}D0.

If L'=g^{-1}Lg differs from L, there is a linear map phi:K->L restricting to the identity on L and conjugation by g on L' (the two lines are independent). If alpha=+I or -I, take any line L and a linear projection phi onto it, since D0'=D0. Choose C0 a maximal packing of S in L and C=phi^{-1}(C0). Then C has no nonzero difference in D0 or D0', and D0+C=D0'+C=K, since both D0,D0' map onto D0 and D0+C0=L. The same quotient-pair lifting proof from Section 3.1 applies with these difference fibers and this C. It gives right instability for every k=4,...,2p. This case covers every nonscalar alpha (some line is not invariant), and scalar alpha=+I,-I.

For the remaining case alpha=lambda I, lambda not in {1,-1}, let r=ord(lambda)>2. Since g^d is fixed by conjugation by g and lies in K, scalar action lambda!=1 forces g^d=1. Hence g has order d, and <L,g>=C_p semidirect C_d with scalar lambda. We need only k<=p, since the saturation interval [p+1,2p] is already covered. The cyclic subgroup L gives all k<=floor(p/3) if p>=13, by the credited cyclic theorem (the only prime exceptions are 7 and 11).

For any a=1,...,p put b=ceil(p/a), I={0,...,a-1}, P={0,a,2a,...,(b-1)a} in L=C_p. Then P-I covers L, since the corresponding integer intervals are consecutive with total length ab>=p. Taking S=I union P, T=P gives S-S=L and S-T=L and total size <=a+2b-1. This improves the earlier three-progression threshold for the right-only requirement, since we use A=S union Tg with the same right-difference cosets independent of lambda. All sizes from M(p)=min_a(a+2ceil(p/a)-1) to 2p are now covered. For every integer p>=67, choose a=ceil(p/6), so b<=6 and M(p)<=ceil(p/6)+11<=floor(p/3)+1. The last inequality holds for p=67,...,72 (direct check), and adding six increases the left side by one and the right side by two. Thus no finite check is needed at p>=67.

For p<67, r divides gcd(d,p-1). If d is prime then r=d, hence d<67. For fixed p,d,r all lambda of order r give isomorphic semidirect products, since lambda' is a power lambda^u for u a unit modulo r and u lifts to a unit modulo d (choose a representative avoiding all primes dividing d but not r). Consequently only one lambda per p,d,r is needed. The required finite cases are p prime with 5<=p<67; d minimal unstable (as in Section 1), d<67; r>2 dividing gcd(d,p-1); k from 4 (p<13) or max(4,floor(p/3)+1) (p>=13) to min(p,M(p)-1). There are exactly 84 parameter groups and 300 rows. The [C++ generator](../sims/scalar_kernel_agent5.cpp) finds two maximal packings of different cardinalities for every row, and the [independent Python verifier](../sims/verify_scalar_kernel_agent5.py) enumerates the required set itself, then checks every unique product and maximality directly. This proves Section 3.2 without assuming a probabilistic search succeeds on unexamined cases.

## 4. General elementary abelian case when the quotient covers triples

For p=2 use the 2-group theorem already proved. Suppose p>=3. If Q has F and even order>=6, or R and order divisible by three with |Q|>=9, its relevant range includes k=2,3. Thin lift supplies those sizes. Section 3.2 supplies 4,...,2p. Section 2 with r=3, j=1 supplies 2p+1,...,3p, including F when the quotient triple has only a left/right mismatch. Section 3.1 supplies every larger size through |K|, since the j=2 interval starts at 3p-1 and later intervals overlap. If dim K=1, stop at |K|; if dim K>=2 all used subspaces exist. Full/partial K-fiber lifting covers |K|+1 through |G|/2 for F, or |G|/3 for R, with no rounding gap under the assumed divisibility.

## 5. R quotient of order six

The only order-six group with R is C6 (S3 has all pairs stable). Let q generate this quotient, g a lift, alpha^6=1 on K. It remains to supply the triple and any gap between 2p and 3p-1.

For p=2 Section 3.1 suffices. For odd p and dim K=1, sizes 4,...,p are supplied by Section 3.2, and only k=3 can be missing. If ord(g)>6 then it is 6p and the cyclic subgroup supplies k=3. If ord(g)=6, the action order divides six. For p>=5 and action order 1 or 2, <K,g^2> is cyclic of order 3p, supplying the triple. For action order 3, <K,g^3> is cyclic of order 2p, supplying it. For action order 6 and p>=13, <K,g^3> is ordinary dihedral of order 2p, supplying the triple by the [reviewed dihedral theorem](generalized-dihedral-all-k-agent28.md). The only smaller possible p in the order-six action case is p=7; the verifier checks an explicit triple in C7 semidirect C6 with scalar 3 (all order-six scalars give isomorphic groups). For p=3 and trivial action the group is abelian of order 18 and exponent>3, so the [reviewed abelian theorem](abelian-all-k-instability-agent28.md) gives k=3; if inversion action, g^6=1 and the prior explicit C3 semidirect C6 triple is checked again. With the triple settled, the full-fiber intervals complete the dim-one case.

In larger dimension, if alpha admits an invariant hyperplane N of K, N is G-normal (K is abelian and Q cyclic). The quotient G/N is the just-proved prime-kernel extension of C6, with R and order>=18. Apply Section 4 to kernel N. This handles p=3 (the polynomial x^6-1=(x^2-1)^3 splits into linear factors), p=1 mod 3 (p odd, x^6-1 splits), and every p where a linear constituent exists. The remaining p are 2 mod 3, p>=5. In characteristic prime to six the representation of C6 is semisimple, and the irreducible factors of x^6-1 over F_p have degree at most two: the roots of orders three and six lie in F_(p^2), since six divides p^2-1. With no invariant hyperplane, there is an invariant codimension-two N with irreducible quotient K/N. It suffices to prove R for this dimension-two base, then apply Section 4 to N if nonzero.

So K=F_p^2 with irreducible action alpha of order three or six. No nonzero fixed vector exists, forcing g^6=1. All such irreducible actions of order three (respectively six) are equivalent, since the two primitive roots are Galois conjugates. The group is split. Section 3.2 (nonscalar case) gives k=4,...,2p and Section 3.1 with j=2 gives k=3p-1,...,2p^2=n/3. Only k=3 and 2p+1,...,3p-2 remain.

If alpha has order three, g^3 centralizes K. J=<K,g^3>=C_p^2 x C2 has quotient C_(2p) by an order-p subgroup. Since p>=5, the cyclic quotient supplies size three, and partial-fiber lifting supplies all sizes p+1,...,p floor(2p/3), covering 2p+1,...,3p-2. If alpha has order six, alpha^3=-I and J=Dih(C_p^2). Its quotient Dih(C_p) has R for every p>=11 by the reviewed dihedral classification; the same partial-fiber lift and subgroup give the missing sizes. For p=5 order six, use alpha(x,y)=(-y,x+y), characteristic polynomial x^2-x+1 irreducible over F5. The verifier directly checks four explicit right-unstable subsets at sizes 3,11,12,13 in F5^2 semidirect C6, the entire remaining gap. This proves the dimension-two base and hence every order-six quotient case.

## 6. Solvable-kernel induction and consequences

If K is nontrivial solvable and normal, take a minimal nontrivial G-normal subgroup N contained in K. It is solvable; its last nontrivial derived subgroup is characteristic, so minimality forces N abelian. Its primary components and subgroup of elements of exponent p are characteristic, so it is elementary abelian for one prime p. The kernel K/N of G/N -> G/K is solvable of smaller order, so by induction G/N has the required property. Its order is still even for F or divisible by three for R. Apply the elementary abelian result to G -> G/N. This proves both assertions for arbitrary solvable normal kernels.

Examples: any group with a dihedral quotient of order 2m (m=9 or m>=11) and solvable kernel has F; any qualifying R quotient of order divisible by three, including C6, forces R throughout all solvable extensions. This is stronger than the relative supersolvable-kernel case, and includes genuinely nonsplit extensions and irreducible conjugation actions. It does not claim that every solvable group with an unstable pair has R, or settle nonabelian simple-kernel extensions, or remove the divisibility hypotheses.

## Reproduction

```sh
g++ -O3 -std=c++17 problems/all-k-index-instability/sims/scalar_kernel_agent5.cpp -o /tmp/scalar5
/tmp/scalar5 > /tmp/scalar5-witnesses.txt
python3 problems/all-k-index-instability/sims/verify_scalar_kernel_agent5.py < /tmp/scalar5-witnesses.txt
sha256sum /tmp/scalar5-witnesses.txt
```

Local run 2026-12-02: 84 groups, 300 rows, max three trials; 47,820-byte stdout SHA256 7a6d9ee1d3586cf9b8acf44c49f5ae06610b1501c5e92fc1a804776c317f7125. Independent verifier: all 300 rows, two cyclic-quotient triple exceptions, four irreducible order-150 exceptions PASS. Finite output is a certificate, not an extrapolation. Prior cyclic and dihedral classifications are explicitly credited, mathematical review of this new theorem and external priority remain open.
