# Normal-prime and cyclic-kernel extension theorem for all-cardinality instability

Agent 28, 2026-12-02. Candidate theorem extending Hooshmand arXiv:2607.08805v1, Section 3, New problem (a). Independent review and complete priority gate pending.

Let F(G) mean ordinary index instability at every size 2 <= k <= |G|/2 for even G. Let R(G) mean right index instability at every size 2 <= k <= floor(|G|/3). A quotient used below must have at least six elements, so its hypothesis includes instability of a pair.

**Theorem.** Suppose N is a normal subgroup of G of prime order p, and Q=G/N.
1. If Q has even order and F(Q), then F(G).
2. If 3 divides |Q| and R(Q), then R(G).

The conjugation action on N is arbitrary; no splitting or centrality hypothesis is imposed. Consequently both conclusions hold whenever N admits a series of G-normal subgroups with prime-order factors. In particular any cyclic normal kernel, any central kernel, or any relative supersolvable kernel (one admitting such a series) is allowed. The R conclusion needs the divisible-by-three hypothesis to avoid the final rounding gap. This theorem propagates the earlier complete generalized-dihedral and dicyclic classifications to all such extensions of qualifying groups; for example every finite group with a dihedral quotient of order 2m (m=9 or m>=11) and relative supersolvable kernel satisfies F, and every such quotient with 3|m, m>=6 supplies R. It also applies to the qualifying abelian R quotients.

The proof is analytic except for 637 explicit semidirect witnesses and one exceptional triple, generated and independently checked by the accompanying standalone C++ and Python certificates. No group database or conjectural enumeration is used.

## 1. Packing and quotient facts

For A subset G put D=A^{-1}A. A right packing B is a subset with unique products AB, i.e. (BB^{-1}) intersect D = {1}; B is maximal iff DB=G. Left packings correspond to right packings of A^{-1}. Right instability implies ordinary instability. If A lies in a subgroup J, all four extremal subfactor sizes in G are [G:J] times the corresponding values in J, by splitting the packing graphs into cosets of J.

For any quotient pi:G->Q with kernel size p, there are two useful lifts. First take exactly one representative above each point of A' subset Q. Then pi(D)=A'^{-1}A' and D intersect ker pi={1}. The full preimage of any maximal right packing of A' is a maximal right packing of A, by projecting independence and lifting the covering equation. Its size is multiplied by p. Apply the same argument to the inverse for left packings. Thus either kind of instability lifts at its original subset size. Second, if |A'|=s>=2, take s-1 complete fibers and any nonempty subset of the last fiber. Both difference sets are full preimages of their quotient counterparts. Every maximal quotient packing lifts by choosing one representative per point. This supplies every subset size p(s-1)+1 through ps, preserving either kind of instability.

The second lift deals with all k>=p+1 in the theorem, since the quotient upper endpoint is an integer multiple of 1/2 or 1/3 as appropriate. We only need k from 2 through p. Instability of a pair in Q lifts. For k=3 the same holds whenever the quotient's range includes 3.

For A'={1,q}, the quotient cyclic packing graph in <q> is the cycle of length d=ord(q), with maximal independent sets of min and max sizes ceil(d/3) and floor(d/2) for d>=3, and K2 for d=2. Thus precisely the orders outside E={1,2,3,4,5,7} give unstable pairs. The cyclic-group construction supplies all sizes 2<=k<=floor(m/3) in C_m for m>=6 except m=7,11, as proved in the [abelian manuscript](abelian-all-k-instability-agent28.md).

## 2. Two-fiber saturation for arbitrary cyclic kernels

Let K=C_m be normal (m need not be prime), and let g lift an unstable pair element of the quotient, of order d modulo K. Work in J=<K,g> with quotient C_d. Write K additively and let alpha be conjugation by g on K. For A=S union gT, with S,T subset K, the right differences in K contain S-S; those above gK have the form g(T-alpha^{-1}(S)), while the inverse coset is their inverse. The corresponding left differences above gK have the form g(T-S). Therefore if S-S=K, T-S=K, and T-alpha^{-1}(S)=K, both differences are exactly the full preimages of the pair difference set {1,q,q^{-1}}. In particular right instability follows by lifting two differently sized maximal quotient packings.

For any a between 1 and m put b=ceil(m/a), I={0,...,a-1}, and L={0,a,2a,...,(b-1)a} modulo m. The integer intervals in L-I have union of length ab>=m, so L-I=K. Take
  S=I union L,
  T=L union alpha^{-1}(L).
Then S-S=K, T-S=K, and T-alpha^{-1}(S)=K, by the three evident copies of L-I or its alpha^{-1} image. The total size is at most a+3b-2. Enlarging S,T arbitrarily preserves the three properties and realizes every cardinality through 2m. Define the convenient saturation threshold
  M(m)=min_{1<=a<=m} (a+3 ceil(m/a)-2).
Thus all k from M(m) to 2m have right-instability witnesses in J.

For every m>=97 choose a=ceil(m/6), so b<=6 and M(m)<=ceil(m/6)+16<=floor(m/3)+1. The last inequality holds at m=97,...,102 by direct arithmetic and adding six increases the left side by one and the right side by two. The cyclic subgroup K itself supplies every k through floor(m/3), and the saturation construction supplies the rest through m. This proves the theorem's small-k interval for every prime p>=97 without restriction on the action.

## 3. Inversion or trivial action

For m arbitrary and alpha=+1 or -1 on K=C_m, even the saturation threshold is unnecessary. Again work in J=<K,g>. For k=2s or 2s-1, s>=2 and k>=4, let S={0,...,s-1}, and let T=S in the even case or remove one interior element of S in the odd case (then s>=3). Write D0=S-S. Since T contains the endpoints of S, T-S=D0 and T+S is a translate of D0; the two intervals contributed by the endpoints are adjacent. Also T-T subset D0. Thus the right difference set of A=S union gT has exactly three nonempty quotient fibers, each a translate of D0. The fiber over 1 is exactly D0. This remains true if the intervals wrap modulo m.

Let C be any maximal right packing of S in K, so D0+C=K. For any maximal right packing B' of the pair in C_d, take one representative b of each point of B' and put B=union bC. Distinct quotient fibers of B cannot conflict by projection; within a fiber the differences are conjugates of elements of C-C, and conjugation by every element of J preserves D0 since alpha=+1 or -1. Thus B is independent. For any quotient point there is a covering representation d'b' with d' in the pair difference set. The corresponding difference fiber is d D0 for some d. Its product with b C is db(K), because b^{-1} D0 b=D0 and D0+C=K. This proves DB=J. Hence B is maximal and has size |B'| |C|. The unequal quotient packing sizes yield unequal right packing sizes, at every k=4,...,2m.

For prime p the only remaining small size is 3. The quotient supplies it if |Q|>=9 for R or |Q|>=6 for F. If R(Q) with |Q|=6, then Q=C6 (S3 has only stable pairs). For p=2 the full-fiber lift already covers k=3. For p>=5 and alpha=+1 or -1, the subgroup <K,g^2> is abelian of order 3p, hence cyclic, and supplies k=3. If p=3 and alpha=+1, the whole group is abelian of order 18 and exponent at least 6, so the abelian theorem supplies k=3. If p=3 and alpha=-1, g^6 lies in K and is fixed by inversion, hence is 1. The resulting C3 semidirect C6 has the following witness in the coordinates (u,i) represented by 3i+u and action (-1)^i:
  A={0,1,3}, B={0,8,13}, C={0,4,6,10,12,16}.
The independent verifier directly checks both products and maximality. This handles every case of action order at most two.

## 4. Finite remaining cases

We may choose an unstable element of minimal order under divisibility, by taking a suitable power of an initially unstable element. Its order d is either a prime >=11 or one of
  6,8,9,10,14,15,21,25,35,49.
Indeed the only prime divisors in E are 2,3,5,7; a minimal composite outside E must be 8, a square of an odd prime in E, or a product of two distinct primes in E. This list exhausts those possibilities.

For prime p<97 and action order r>2, necessarily p>=5 and r divides gcd(d,p-1). The lift g satisfies g^d in K, fixed by its nontrivial automorphism. Since p is prime that fixed subgroup is trivial, hence g^d=1. Thus J=C_p semidirect C_d. For fixed p,d,r, all choices of alpha of order r give isomorphic J: the primitive rth roots in F_p are powers of one another by a unit modulo r; choose a power of the generator of C_d congruent to that unit modulo r and coprime to d (the reduction of units modulo d onto units modulo r is surjective). We use the least alpha in 2,...,p-1 of exact order r. If d is prime then r=d divides p-1 and d<97; hence the entire family is finite.

The saturation theorem handles k>=M(p); the cyclic subgroup handles k<=floor(p/3) for p>=13. The small primes p=5,7,11 need all k=3,...,p below saturation; k=2 already follows from the quotient pair. Thus exactly the following finite cases remain:
- p prime, 5<=p<97;
- d in the displayed composite list or a prime from 11 through 96;
- 3<=r<=gcd(d,p-1), r divides both d and p-1;
- k from floor(p/3)+1 for p>=13, otherwise from 3, through min(p,M(p)-1).

There are 119 possible (p,d,r) and 637 required (p,d,r,k) witness rows. The [C++ witness generator](../sims/prime_kernel_search_agent28.cpp) uses the explicit multiplication
  (u,i)(v,j)=(u+alpha^i v mod p, i+j mod d).
It tries sets in two quotient fibers and greedily constructs maximal right packings using the exact difference graph. Its output gives p,d,r,k and A,B,C. It asserts distinct packing sizes and checks each by direct product enumeration and maximality. Its fixed seed and explicit shuffle are reproducible; the finite output is a certificate, not a probabilistic assertion about unexplored groups.

The separately implemented [Python verifier](../sims/prime_kernel_verify_agent28.py) independently enumerates the required parameter rows, checks that each appears exactly once, and directly computes the products AB and AC. Each has the required cardinality, and for every g in J it checks that Ag meets the product set, which proves maximality. The actual run produced all 637 rows (at most four trials each). The verifier also checks the exceptional C3 semidirect C6 triple of Section 3 and the six arithmetic tail inequalities. Both ran successfully locally on 2026-12-02 with g++ 14.2.0 and Python. Reproduce:
```sh
g++ -O3 -std=c++17 problems/all-k-index-instability/sims/prime_kernel_search_agent28.cpp -o /tmp/prime-kernel
/tmp/prime-kernel > /tmp/prime-kernel-witnesses.txt
python3 problems/all-k-index-instability/sims/prime_kernel_verify_agent28.py < /tmp/prime-kernel-witnesses.txt
sha256sum /tmp/prime-kernel-witnesses.txt
```
Observed SHA-256 of stdout: dc4c4c7a4e2fdd944ab3e24866aea260b13be7e3207466e725494c63bdb83c2d (159254 bytes). PASS for all rows, exceptional triple and arithmetic tail. The full data can be regenerated directly; the repository stores the generator and independent verifier rather than duplicating the witness stream.

## 5. Conclusion and scope

Sections 2-4 provide every k=2,...,p. Section 1 covers p+1,...,|G|/2 or |G|/3 with the relevant lift. This proves both assertions for a prime-order normal kernel, and induction gives the G-normal prime-factor series case. For any normal cyclic kernel its characteristic subgroups provide such a series. Any central finite kernel is abelian and all its subgroups are G-normal. More generally the same applies when the action has an invariant prime-factor flag. None of these extensions requires splitting.

The proof solves an extension closure problem for the two instability properties and considerably expands the families established previously. It does not claim F or R for an arbitrary extension without a relative supersolvable kernel, nor for R when |Q| is not divisible by three. The complete nonabelian clauses of Hooshmand's original question remain open. No original-solution count increment.
