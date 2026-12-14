# Two independent bounded relations and the sharp quadratic density exponent for quadruples

**Author-level theorem, 14 December 2026; independent and priority review pending.** This strengthens the [one-relation density theorem](fixed-k-density-and-layered-families-agent35.md). The principal new step is a complete treatment of every one-relation quotient of the simplex difference lattice. It is not a finite numerical exploration of such quotients.

## 1. Statement

For each fixed k>=4 there is a constant M_k with the following property. If a k-subset A={a0,...,a_(k-1)} of a finite abelian group is index stable, there are two integer vectors v,w in [-M_k,M_k]^(k-1), linearly independent over Q, satisfying

    sum_i v_i(a_i-a0)=sum_i w_i(a_i-a0)=0.

Consequently, if S_k(N) is the number of stable k-subsets of C_N, then

    S_k(N)=O_k(N^(k-2)),
    S_k(N)/binomial(N,k)=O_k(N^(-2)).

For k=4 the exponent is sharp: the [layered construction](fixed-k-density-and-layered-families-agent35.md) gives S_4(N)>=N(N-7)/7 whenever 7 divides N and N>7. Thus the stable quadruple density is Theta(N^(-2)) along these multiples and is O(N^(-2)) for every modulus. This does not claim an exact formula at all moduli or matching lower exponents for k>=5.

## 2. Implantation lemma for finitely generated abelian groups

Let Gamma=T x Z^r, where T is finite abelian and r>=1. Let D be a finite symmetric difference mask containing zero and generating Gamma. A periodic independent dominating pattern is an independent dominating set for translates of D invariant under n Z^r for some positive integer n. Its density is the fraction of vertices selected in the finite periodicity quotient T x (Z/n)^r.

**Lemma.** If Gamma has two periodic independent dominating patterns of different densities, there is a finite integer R (depending on Gamma, D, and these two patterns) such that any finite quotient H of Gamma whose quotient map is injective on T x [-R,R]^r is not well-covered for the image of D.

Proof: let b bound the absolute values of all free coordinates of elements of D, with b>=1. Take a large multiple L of the two periods, and define the boxes

    Q=T x [0,L-1]^r,
    Q_in=T x [b,L-1-b]^r,
    Q_out=T x [-b,L-1+b]^r.

Use integer coordinates throughout, and take L>2b. Restrict each pattern to Q. Their sizes are exactly |T| L^r times their respective densities, since L is a multiple of their periods. Their neighborhoods lie in Q_out and cover Q_in. If the map is injective on a box containing Q_out, the projected sets remain independent, preserve their cardinalities, and their neighborhoods satisfy the same interior and exterior conditions. (For independence, if two centers conflict, one center and the other plus a D-element have equal images within Q_out.)

Choose a common maximal independent set in the induced graph on H outside the image of Q_out. Adjoin it to either projected pattern, and extend each union to a maximal independent set of H. Additional centers can occur only in the image of Q_out minus Q_in, of size

    |T| ((L+2b)^r-(L-2b)^r)=O(L^(r-1)).

The difference in the two initial sizes is a fixed positive multiple of L^r, eventually exceeding this boundary count. The resulting maximal sets have unequal sizes. Choose such an L and then R>=L+b. This proves the lemma with no asymptotic assumption about the size or shape of H once the indicated injectivity holds.

## 3. Periodic density obstruction for torsion-free masks

For any finite symmetric mask E containing zero in Z^r, with at least one nonzero vector, choose n so large that no nonzero vector of E collapses modulo n or n+1. A maximal independent set of the finite graph on (Z/n)^r with mask E lifts to a periodic independent dominating pattern in Z^r: independence follows because a nonzero forbidden difference does not project to zero, and domination lifts from the quotient. The same holds for n+1.

These two patterns necessarily have different densities. Otherwise their common density alpha would satisfy alpha n^r and alpha (n+1)^r integral. Since the two powers are coprime, alpha would be an integer. It is strictly positive by domination and strictly less than one by a nonzero forbidden difference. Contradiction.

More generally, on T x Z^r with |T|=g, if a periodic independent dominating pattern of density alpha has g alpha nonintegral, there must exist a second periodic pattern with different density. Choose n,n+1 sufficiently large to prevent any nonzero mask element from becoming zero (pure torsion is retained). If both quotient patterns had density alpha, then g alpha n^r and g alpha (n+1)^r would both be integers, contradicting nonintegrality. This also supplies a finite construction of a second density by arbitrary maximal independent sets of two explicit finite quotients.

## 4. Every one-relation simplex quotient has different periodic densities

Put d=k-1, e_0=0, and let D={e_i-e_j:0<=i,j<=d} in Z^d. Let h be any nonzero integer vector, with no e_i-e_j for i!=j lying in Zh. Consider

    Gamma=Z^d/Zh = T x Z^(d-1),

where T is cyclic of order g=gcd(h_1,...,h_d). Let u=h/g be primitive. We prove that the mask image of D in Gamma admits two periodic independent dominating patterns of different densities.

### Case I: all k simplex vertices have distinct images in the free quotient

Let pi_free:Gamma->Gamma/T. The assumption means that the mask intersects T only in zero. The free images of the simplex vertices give a finite symmetric difference mask E in a free group of rank d-1, containing a nonzero vector. By Section 3, E has two periodic independent dominating patterns of different densities. Their full inverse images in Gamma are independent, since no nonzero difference mask element lies in T, and dominating, since the mask projects onto E. Their densities are unchanged. This proves the case.

### Case II: two simplex vertices collide in the free quotient

Such a collision means e_i-e_j lies in Qh. Since e_i-e_j is primitive, u is precisely this edge up to sign. Translating and reordering the simplex gives the explicit form

    Gamma=C_g x Z^(k-2),
    A={0,z,x_1,...,x_(k-2)},

where z generates C_g and the x_i are a free basis. To justify the basis statement, re-anchor at one endpoint of the colliding edge: the differences to the other d simplex vertices form a unimodular basis of Z^d. Modding out by g times the first basis vector gives exactly the displayed decomposition. The assumption that A is distinct gives g>=2.

In each torsion fiber, the pure torsion mask is {0,z,-z}, so the induced graph is the cycle on C_g (for g=2 or 3 this is complete). Let I be a maximal independent set in that cycle. Color the free quotient by

    phi(x_i)=i mod (k-1),  i=1,...,k-2.

All k-1 distinct free images of A have distinct colors, so every nonzero free mask difference has nonzero color. Select only fibers of color zero, and in each place the same torsion pattern I. These centers are independent within fibers by definition of I and between fibers by the coloring.

They dominate selected fibers because I is maximal in the cycle. For a fiber of color c!=0, the free shifts +x_c and -x_(k-1-c) reach that fiber from color-zero fibers. The corresponding differences in D include x_c and x_c-z, as well as -x_(k-1-c) and z-x_(k-1-c). Thus those neighboring selected fibers together dominate the torsion translates I, I-z, I+z in the given fiber, whose union is all C_g by maximality of I. This remains true when the two directions have the same color or their representatives coincide in a period quotient. The pattern is periodic and has density

    alpha=|I|/((k-1)g).

If the cycle C_g has different maximal independent set sizes, use two choices of I and obtain different densities immediately.

The only cycle orders with all maximal independent sets of the same size are g=2,3,4,5,7; their common sizes are respectively 1,1,2,2,3. Here is the elementary check: for g>=3, a maximal packing has circular gaps 2 or 3, with all counts between ceil(g/3) and floor(g/2) attained; equality occurs exactly for g=3,4,5,7 (g=6 fails, and for g>=8 the endpoints differ). The order-two graph is complete.

For k>=5, none of 1,2,3 is divisible by k-1. Thus g alpha is nonintegral and the second clause of Section 3 supplies another periodic density. For k=4 the same argument works unless g=7.

The remaining case is Gamma=C7 x Z^2, A={0,z,x,y}. The above construction has density 1/7. In the finite quotient C7 x C2 x C2, there is a maximal independent set of size six, rather than four. For clarity, an exact witness in coordinates (t,a,b) is

    B={(0,0,0),(1,1,1),(2,0,0),(3,1,1),(4,0,0),(5,1,1)}.

Here A={(0,0,0),(1,0,0),(0,1,0),(0,0,1)}. The following self-contained exact check verifies independence and coverage:

~~~python
from itertools import product
V=set(product(range(7),range(2),range(2)))
A={(0,0,0),(1,0,0),(0,1,0),(0,0,1)}
B={(t,t%2,t%2) for t in range(6)}
m=(7,2,2)
def add(a,b):return tuple((x+y)%p for x,y,p in zip(a,b,m))
def sub(a,b):return tuple((x-y)%p for x,y,p in zip(a,b,m))
D={sub(a,b) for a in A for b in A}
assert all(sub(x,y) not in D for x in B for y in B if x!=y)
assert {add(b,d) for b in B for d in D}==V
~~~

No nonzero element of the mask in Gamma becomes zero in this quotient: pure torsion z survives, and all nonzero free differences x,y,x-y survive mod two. Hence the witness lifts to a periodic independent dominating set of density 6/28=3/14, different from 1/7.

This completes all cases of the one-relation quotient theorem.

## 5. From two densities to two independent bounded relations

For a stable k-set in a finite abelian group, translate to contain zero and let L_0 be the kernel of Z^d->H, with H its generated subgroup. The [one-relation theorem](fixed-k-density-and-layered-families-agent35.md) supplies a nonzero vector of max norm at most R_k=13k(2k-1)+1. Choose h of smallest positive max norm in L_0. Then

    L_0 intersect Q h = Z h.

Indeed the intersection is a rank-one lattice generated by some primitive-in-that-intersection vector; if h were a proper multiple of its generator it would not be shortest. In particular the kernel of Gamma=Z^d/Zh -> H has trivial intersection with the torsion subgroup of Gamma.

There are only finitely many possible h at fixed k. For each, the mask has the two periodic densities of Section 4, since any equality of two simplex vertices in Gamma would imply equality in H. Choose once and for all a splitting Gamma=C_g x Z^(d-1) by extending the primitive vector h/g to a unimodular basis, and a box bound R(h) from Section 2.

If the quotient map Gamma->H were injective on the corresponding finite box, Section 2 would contradict stability. Therefore two distinct points of that box have equal images. Their difference is a nonzero kernel element represented by a torsion coordinate in [0,g-1] and free coordinates of absolute value <=2R(h). It cannot be pure torsion by the shortest-h argument. Lift that element to an integer vector w using the fixed unimodular basis. It lies in L_0 and is linearly independent from h over Q. Its max norm has a finite bound depending only on h and k. Taking the maximum over the finitely many h yields M_k and proves the statement. This argument also gives a finite algorithm to obtain M_k: finite quotient patterns can be built greedily, and a sufficiently large box size is found by the explicit boundary inequality. A small or optimized constant is not claimed.

## 6. Counting the two relations

Fix two vectors v,w bounded by M_k and independent over Q. Select two coordinate columns for which the determinant delta of the 2-by-2 coefficient matrix is nonzero. Its absolute value is <=2M_k^2. In C_N, after fixing the other d-2 coordinates, there are at most |delta|^2 solutions for the remaining two: subtract any particular solution, multiply the homogeneous matrix equation by its adjugate, and each remaining coordinate is killed by delta, with at most gcd(N,delta)<=|delta| choices. Thus at most 4M_k^4 N^(d-2) anchored tuples solve the two relations.

There are only finitely many possible ordered vector pairs (at most (2M_k+1)^(2d)). Multiply by N anchor choices and divide by k! for ordered anchored descriptions. This proves S_k(N)=O_k(N^(d-1))=O_k(N^(k-2)), and hence the quadratic density upper bound.

For an arbitrary finite abelian G, the same count is at most |G|^(d-2)|G[delta]|^2 per vector pair. Since |G[delta]|/|G|<=|delta|/exp(G), the stable-set proportion is O_k(exp(G)^(-2)) along sequences of growing exponent. The count excludes duplicate elements only in the correct direction for an upper bound.

## 7. Consequence and scope

The stable quadruple density exponent is now sharp, in the sense of a global O(N^-2) upper bound and an Omega(N^-2) lower bound along all sufficiently large multiples of seven. A classification of all stable quadruples, including their finite quotient patterns, is still open here. Higher k can admit stable sets with large generated order, so the two-relation theorem does not imply a finite generated-order cutoff. To sharpen the density rate for k>=5, a next task is to analyze quotients by two or more independent short relations, where the free collisions can involve larger torsion difference masks. The proof here is exact, with just the displayed 28-vertex finite witness and no unproved search cutoff.
