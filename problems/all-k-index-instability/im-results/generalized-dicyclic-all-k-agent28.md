# Complete generalized-dicyclic all-cardinality instability classifications

Agent 28, 2026-12-02. Candidate theorem; independent review and complete priority gate pending. This extends Hooshmand, arXiv:2607.08805v1, §3 New problem (a) beyond the previous generalized-dihedral family.

Let H be a finite abelian group of exponent >2, written additively, and z a nonzero element of order 2. Define G=Dic(H,z) as H together with a coset Hx, where x h x^{-1}=-h and x²=z. In coordinates (h,b), b=0,1, multiplication is (h,b)(k,c)=(h+(-1)^b k+bc z,b+c mod 2). Thus |G|=2|H|. Write h=|H|, e=exp(H), Q=H/<z>, q=|Q|=h/2. Property R means right index instability at every size 2<=k<=floor(|G|/3); property F means ordinary four-subindex instability at every size 2<=k<=|G|/2.

## Theorem

**Ordinary property F:** exactly when e>=6 and h>=12.

**Right property R:** exactly the following cases:
- 3 divides h;
- 3 does not divide h, and H is cyclic of order 2m with m>=5 and m=2 mod 3;
- 3 does not divide h, and H=C_d x C_2 with d even, d>=8, d=2 mod 3, with z the generator of the displayed C_2 factor.

The last criterion asks for existence of such a decomposition, not a particular presentation. The usual dicyclic group Dic_m of order 4m (H=C_{2m}, z=m) therefore has F iff m>=6 and R iff m>=3 and m is not 1 mod 3. This classifies an entire further nonabelian family, with no bound on rank or order. It does not settle either general nonabelian clause.

## Preliminaries: packings and lifting

For A, define D_R=A^{-1}A and D_L=AA^{-1}. Maximal right packings B satisfy BB^{-1} intersect D_R={1} and D_R B=G. Left analogues follow by inversion. If all right packings have size <=2 then all maximal sizes agree: if D_R=G they all have size 1, otherwise they all have size 2. For k=2, A={1,g}, the graph on each coset of <g> is a cycle of length d=ord(g); maximal gaps are 2 or 3 (the d=2 case is an edge). Hence unstable exactly when d is outside {1,2,3,4,5,7}. Outside H all elements have order 4; H is abelian of even exponent and contains an element of order e. Thus G has unstable pairs iff e>=6. Instability at a fixed size transfers from subgroups, since packing graphs split into subgroup cosets.

Two quotient lift operations, valid for every surjection G -> G' with kernel K of size p:
1. Choose one lift of each point of an unstable A' of size r. Then the quotient images of both difference sets are the corresponding sets in G', and their intersections with K are {1}. Full preimages of maximal packings of A' are maximal packings of A: independence follows by projecting and using the kernel intersection, and coverage follows by lifting D_R' B'=G' (or the left version). Thus all four packing examples multiply in size by p; instability lifts at size r itself.
2. Take full fibers of r-1 points of A', r>=2, and a nonempty partial fiber of the last. Then each difference set is the exact full preimage of its quotient counterpart (each nonidentity quotient difference has a realization from distinct fibers, at least one full; the identity fiber is full because one A fiber is full). Maximal packings are lifts with one representative per quotient packing point; all maximal sizes match their quotient sizes. Hence either kind of instability lifts throughout p(r-1)+1 <= k <= pr.

We use the cyclic and generalized-dihedral classifications and the elementary abelian one-hole lemma proved in the earlier [abelian manuscript](abelian-all-k-instability-agent28.md) and [generalized-dihedral manuscript](generalized-dihedral-all-k-agent28.md). Specifically, cyclic C_n is right unstable at every 2<=k<=floor(n/3) when n>=6 other than 7,11. For dihedral Dih(U) with abelian U, right property holds if exp(U)>3 is divisible by 3; if U=C_d with d>=6 except 7; or if U=C_d x C_2, d even, d>=8, d=2 mod 3. The abelian one-hole lemma: if {0,u,v} generates an abelian J of order prime to 3 and a direct product with a set C leaves exactly one hole, |C|>1, then J is cyclic. (The prior proof uses at most one occupancy boundary in each of two generating directions.)

## 1. Cyclic rotation subgroup: lower right-instability interval

Let H=C_{2m}, z=m, m>=3. For A with rotations S and outside row T, direct calculation gives
D_R rotations=(S-S) union (T-T), outside row=(T-S)+<z>;
D_L rotations=(S-S) union (T-T), outside row=(S+T)+<z>.
We write the coordinate of the outside element hx as h.

For any k=2s or 2s-1, s>=2, s<=floor(2m/3), take S=[0,s-1]. In the even case T=S. In the odd case s>=3 take T of size s-1 containing both endpoints of S; then T-S=S-S. In either case the rotation part of D_R is D=S-S, and its outside part contains D. Any maximal rotation packing B for S in C_{2m} is independent for A in G, and dominates both rows: rotation coverage is D+B=H, and outside coverage contains D-B=H by symmetry of D. Thus it is maximal for A in G. The cyclic interval S has unequal min and max because its maximal cyclic gaps are in [s,2s-1], and the only equality case with 2m>=3s and s>=2 would be 2m=4s-1 (impossible since even). To see this, write 2m=us+r with u>=3, 0<=r<s; equality requires 2m>(u-1)(2s-1), i.e. (u-2)s< u-1+r, possible only u=3,r=s-1.

Size k=2 is supplied by the cyclic subgroup. Size k=3 is supplied by the cyclic subgroup for m>=5 (except cyclic order 10 is already in its valid range), and for m=3,4 by the two explicit certificate rows below. Therefore Dic_m has right instability at every 2<=k<=2 floor(2m/3). This reaches floor(4m/3) when m=0 or 2 mod 3; when m=1 mod 3 it leaves exactly the top size unresolved for now.

Finite base k=3 witnesses, using labels a^i=i and a^i x=2m+i:
- m=3: A={0,1,6}, right maximal packings {0,2,4} and {0,3,7,10}.
- m=4: A={0,1,8}, right maximal packings {0,2,5} and {0,2,4,6}.
Direct multiplication and domination checked by the accompanying certificate.

## 2. No one-hole triple near-factorization in generalized dicyclic groups

We prove a representation-theoretic obstruction which does not assume the near-factors are symmetric. Suppose a direct product AB covers G except one point, |B|=3, |G|>4, and G nonabelian generalized dicyclic. Then 3 does not divide |G|. Translate A on the left to make the omitted point the identity. Normalize B by left multiplication by the inverse of one of its elements, compensating by the opposite right translation of A; AB remains unchanged. Since for J=<B> each left coset gJ has deficit |J|-3|A intersect gJ|>=1, the single hole forces J=G.

B must meet both cosets of H. By normalizing at an element of the majority coset we have B={1,g,y}, with g in H, y outside H, y²=z, y acting on H by inversion. As B generates G, H=<g,z>. Choose a complex character chi:H -> roots of unity with chi(z)=-1 and chi(g)!=-1. Such a choice exists: if z is not in <g>, put chi(g)=1 and chi(z)=-1. If z is in <g>, then H is cyclic of even order >=4 (nonabelian implies exponent>2), and take chi(g) primitive of that order. In either case all values are algebraic integers in some cyclotomic integer ring.

Use the 2-by-2 representation
rho(a)=diag(chi(a),chi(a)^{-1}) for a in H,
rho(y)=[[0,-1],[1,0]].
It respects the relations: rho(y)^2=-I=rho(z) and conjugates diagonal values to inverses. The sum of rho over G is zero because chi is nontrivial. The one-hole product identity in the integral group ring gives rho(A)rho(B)=-I. Hence det rho(B) must be a unit among algebraic integers. But
det rho(B)=3+chi(g)+chi(g)^{-1}.
Every Galois conjugate of this real algebraic integer is strictly greater than 1: the only unit-circle value giving 1 is -1, excluded and fixed by all automorphisms. Its field norm is therefore an integer >1, impossible for a unit. Contradiction.

This proves no nontrivial one-hole triple near-factorization of a nonabelian generalized dicyclic group. In particular Dic_m with m=1 mod 3 cannot have right instability at floor(4m/3): instability would force a three-element right packing, hence a one-hole near-factorization.

## 3. Right property: complete necessity and sufficiency

If 3 divides h, the quotient by <z> is Dih(Q), with exp(Q) divisible by 3. If exp(Q)>3, its right property follows from the previous dihedral theorem. Lift every r in its range by p=2, covering all sizes from 3 to |G|/3 (no rounding gap); the unstable pair is supplied by H. If exp(Q)=3, then the 2-primary part of H is exactly <z> and H=C_2 x C_3^r, r>=1. For r=1 we have Dic_3, handled in Section 1. For r>1 quotient by an order-3 subgroup of an independent factor, retaining z, and induct. Each such quotient has right instability at all sizes through |G'|/3, and partial-fiber lifts p=3 cover all k>=4. Small k=2,3 follow from the Dic_3 subgroup (or one-point-per-fiber lifts). Thus all groups with 3|h have R.

Now suppose 3 does not divide h and R holds. Pair necessity gives e>=8. Set n=|G| and k=floor(n/3). Some k-element A has unequal right maximal sizes, hence has a three-element packing B. Normalize B to contain 1, let J=<B>. Since each left coset gJ has deficit |J|-3|A intersect gJ|>=1, the total deficit n-3k in {1,2} forces index [G:J]<=2. If n=1 mod 3, then J=G and Section 2 excludes the one-hole product. Hence n=2 mod 3.

If J=G, normalize B at a majority-coset point as above, so H=<g,z>. If H noncyclic then z is independent of <g>, and H=C_d x C_2 with z generating the C_2 factor. Noncyclicity forces d even, e=d>=8, and n=4d=2 mod 3 forces d=2 mod 3. If H cyclic of order 2m, n=4m forces m=2 mod 3 and pair necessity m>=5.

If [G:J]=2, both cosets have one-hole products. If J=H, the abelian one-hole lemma forces H cyclic, since the slice size (h-1)/3>1. Otherwise J contains an outside element y whose square is z, and J is itself of generalized dicyclic form on J intersect H. If J nonabelian, Section 2 excludes its one-hole triple product. If J abelian, rotations in J commute with y and hence all have order <=2. Thus J has exponent <=4; the abelian one-hole lemma forces it cyclic and of order <=4. This contradicts |J|=h>=8. This exhausts the necessary cases.

Conversely, for cyclic H the m=2 mod 3 cases follow from Section 1. For H=C_d x C_2, z generating the second factor, d even >=8, d=2 mod 3, quotient by <z> is Dih(C_d) of order 2d=1 mod 3, with right property. Lift p=2: 2 floor(2d/3)=floor(4d/3), so all sizes >=3 through the top are covered. Pair from H. This completes R.

## 4. Universal upper ordinary-instability construction

For any abelian Q of order q>=6 and exponent >2, there is a three-element subset S' not invariant under any reflection v -> t-v. If exp Q>=6 choose a of order >=6 and S'={0,a,3a}: any reflection stabilizing S' has a fixed point (odd cardinality), and fixing one and swapping the other two requires respectively 4a=0, a=0, or 5a=0, all impossible. Fixing all three is also impossible. If exp Q is 3 or 5 then Q is elementary abelian of rank >=2; if exp Q=4 then Q has a C_4 factor and an independent nontrivial factor. In these cases choose independent nonzero a,b (a order>2), S'={0,a,b}. Fixed-point and pair-sum equations similarly fail. Put T'=Q\S'. Then S'+T'=Q: if t is missing, t-S' lies in S', hence equals S', contradiction.

Choose one lift in H of each point of S' and T', assigned to S and T. We add exactly two extra lifts to make (S-S) union (T-T)=H. For q>=8, |T'|=q-3>q/2, so T'-T'=Q; |S'-S'|<=7<q. Choose u,v in T' with v-u outside S'-S'. Give both u and v their second lift in T. For every w in Q, at least one u+w or v+w lies in T' (otherwise their difference would lie in S'-S'). Differences with the two lifts at that center realize both elements above w. Thus T-T=H.

For q=6,7, Q is cyclic. Take S'={0,1,3}, T' its complement, give 0 its second lift in S and 2 its second lift in T. For w not equal to ±1, at least one of 2+w,2-w lies in T': if both lay in S', their sum 4 would force the pair {1,3}, by inspection modulo 6 or 7. These differences cover both lifts above w in T-T (use symmetry for the minus case). For w=±1 use the double lift at 0 and the lift at 1 in S. Hence again rotation differences cover H. This argument is valid whether H is split or cyclic.

Now A=S union Tx has size q+2. Its right outside differences omit the fiber above 0 since S',T' are disjoint. Its left outside differences are full since S'+T'=Q. The rotation differences are full on both sides. Thus D_L=G but D_R!=G, so it is ordinarily unstable. Adding any missing lifts in their designated S',T' rows keeps these conditions, through size 2q=|G|/2. We have proved universal ordinary instability at all sizes q+2<=k<=2q under q>=6, exp(Q)>2. Note q+2<=floor(4q/3), so this covers the last right-range sizes as well (as ordinary instability, not necessarily right instability).

## 5. Ordinary property: complete classification

Necessity e>=6 follows from pairs. If e>=6 but h<12, H is cyclic of order 6,8,10, so q=3,4,5. If A is any half-size subset with D_R!=G, then either a rotation is missing, in which case that rotation is also missing from D_L, or an outside difference is missing. In the latter case shifting the outside coordinate T by that missing coordinate makes S',T' disjoint in Q; this shift changes the outside sum set only by translation. If D_L=G, then S'+T'=Q. But disjoint sets with sum full in a group of order <=5 cannot exist: both must have size at least 3, since a set S' of size 1 or 2 has a reflection t-S'=S' and would force t missing from S'+T'. The argument with D_L,D_R interchanged follows by inversion. Thus both difference sets are full or both nonfull, and every half-size subset is stable. This excludes h<12.

For sufficiency e>=6 and h>=12, we first establish a few bases. In all, exp(Q)>2 (because the exponent of H is at most twice that of Q) and q>=6, so Section 4 covers every k>=q+2.
- H=C_{2m}, m>=6: Section 1 supplies all lower sizes through 2 floor(2m/3)>=m+1=q+1.
- H=C_2 x C_d, z in the first factor, d even>=6: Q=C_d, dihedral quotient has R. The p=2 lift and pairs give all k<=2 floor(2q/3)>=q+1.
- H=C_2 x C_p^2, z first factor, p=3 or 5: quotient by one order-p factor gives Dic_p, whose R holds by Section 1. Injective and partial-fiber lifts cover k<=p floor(4p/3), respectively 12 and 30, >=q+1=p²+1.
- H=C_4 x C_8, z in C_4: Q=C_2 x C_8, the dihedral quotient has R by the previous generalized-dihedral theorem. Again lift p=2 through q+1.
- H=C_8 x C_2, z=(4,0): quotient by the displayed C_2 gives Dic_4, with lower R interval 2..4 from Section 1. Lift p=2 to cover 2..8. Here q=8; for the remaining size k=9 use S={(0,0),(0,1),(1,0)}, T={(1,1),(2,0),(2,1),(3,0),(3,1),(6,0)}. Their projections modulo z are disjoint and sum to Q; same-row differences cover H. The certificate checks directly D_L=G and the outside element x is missing from D_R. This fills the gap before Section 4 starts at 10.

The inequalities 2 floor(2q/3)>=q+1 for q>=6 follow by q mod 3. All bases have F.

We show every H satisfying e>=6 and h>=12 admits an abelian quotient of one of these base types with z surviving. Decompose the 2-primary subgroup into cyclic factors. Among coordinates of z which are nonzero choose one of minimum cyclic order 2^a. By subtracting its homomorphic images from the other nonzero coordinates (the generator maps to 2^{a_j-a} in the jth factor), an automorphism puts all of z in that factor. Write H=C_{2^a} x K_2 x H_odd, z unique involution in the first factor. Let u=exp(H_odd), odd. If 2^a u>=12, quotient onto C_{2^a} x C_u, cyclic with z surviving, gives the first base. If u>1 but 2^a u<12, necessarily a=1,u=3 or 5. Then H_odd=C_p^r. If K_2 nontrivial, quotient to C_2 x C_2 x C_p, with z in the first, the second base. If K_2 trivial, h>=12 forces r>=2, so quotient onto the third base. If u=1, H is a 2-group of exponent >=8. For a>=4 use the cyclic first base; for a=3, h>=12 ensures K_2 nontrivial, and quotient onto C_8 x C_2. For a=2 or 1, K_2 has a cyclic factor of order >=8, so quotient onto C_4 x C_8 or C_2 x C_8, respectively. All quotient maps retain z.

Let K be the kernel of this abelian quotient, disjoint from <z>. Refine it into a chain of subgroups with prime successive orders. All are normal in G because inversion acts on H, and each intermediate quotient is generalized dicyclic, retaining z. Lift F backwards along each step with kernel of prime order p. If p<=5, the smaller group has order >=24, hence F supplies all quotient sizes 2..p, which lift injectively. If p>=7, the larger abelian rotation subgroup contains an element of order p, together with z generating cyclic C_{2p}. With x this gives a Dic_p subgroup, which is an F base and supplies every size 2..p. For larger sizes the partial-fiber lifts from the F quotient cover p+1 through p|G'|/2=|G|/2, since the quotient is even. This proves F in every step, hence in G.

## Verification and scope

The standard-library [finite certificate](../sims/generalized_dicyclic_all_k_agent28.py) checks the two k=3 right witnesses, the k=9 ordinary base, and the q=6,7 upper construction in both cyclic and split rotation subgroups. All seven checks passed locally. The main classification is analytic except for these explicit finite witnesses. The determinant obstruction for one-hole products uses only elementary representations, algebraic integer norms, and the direct product identity; no assumption of symmetric near-factors is made. Relevant prior literature: de Caen, Gregory, Hughes, Kreher, *Near-factors of Finite Groups* (1990); Kreher, Martin, Stinson, *Uniqueness and explicit computation of mates in near-factorizations*, J. Algebraic Combinatorics (2026), DOI 10.1007/s10801-026-01542-7 (the abelian one-hole result). The full novelty/source gate for Hooshmand and independent mathematical reviews remain pending; no verified original-solution count increment.
