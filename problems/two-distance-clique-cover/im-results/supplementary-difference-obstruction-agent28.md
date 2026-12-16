# Prime-parameter obstructions to the supplementary-difference construction

**Status:** proved here (author level; not independently reviewed). This obstructs one sufficient construction for Pervutinskiy–Musin Q1, not the original full-pair problem. See [the incidence reduction](threshold-oscillation-and-rigidity-agent28.md).

## 1. Parameters and quotient energy

Let h>=3 be odd, p=h^2-2 prime (thus p=7 mod 8), v=2ph^2. The balanced full-pair candidate n=2v uses t=p. The commuting normal block construction of Bridges–Mena is supplied by a supplementary difference pair S,T in an abelian group of order v, with sizes
a=ph(h-2), b=p(p+1), d=p(h-1)^2,
and group-ring identity SS^(-1)+TT^(-1)=p^2 e+d G. Here group-ring notation identifies a subset with the sum of its elements. In particular a+b=p^2+d. A nonabelian pair of *central* subsets satisfying this identity also supplies the commuting normal matrices.

For any quotient of G, push forward the group-ring identity. For a nontrivial one-dimensional character chi on the quotient, the squared moduli of the two Fourier transforms sum to p^2.

**Cyclotomic lemma.** If X,Y in Z[zeta_p] satisfy X conjugate(X)+Y conjugate(Y)=p^2 then X and Y are divisible by p in Z[zeta_p]. Indeed pi=1-zeta_p is the unique prime over p, with residue F_p and p a unit times pi^(p-1). Conjugate(pi)=-zeta_p^(-1) pi. For a nonzero X of pi-valuation k, the leading residue of X conjugate(X)/pi^(2k) is (-1)^k c^2 for some nonzero c in F_p. If X and Y have the same finite valuation, these leading residues cannot cancel since -1 is not a square modulo p. If the valuations differ, the lower valuation wins. (A zero summand has infinite valuation.) Thus min(v_pi(X),v_pi(Y))=p-1, proving the lemma. If X=sum_{j=0}^{p-1} x_j zeta_p^j for integer x_j, divisibility by p means all p coefficients x_j are congruent modulo p, by using the integral basis 1,zeta_p,...,zeta_p^(p-2).

## 2. Quotient C_p x C_2: complete prime obstruction and the remaining h=3 fibers

Suppose G admits a quotient C_p x C_2 with fibers of size h^2. The order-two Fourier identity is u^2+v^2=p^2 with u,v integers, so by nonsquareness of -1 modulo p it has only the solutions (±p,0),(0,±p). Since |S| is odd and |T| is even, u=±p and v=0. Translate S independently to ensure u=p. (The difference identity is invariant under translation in an abelian group; in a nonabelian group a left translation conjugates SS^(-1), and is harmless if the subset is central, or one can use right translation.) Define projected totals a_j,b_j and signed counts a'_j,b'_j (parity zero minus parity one), j in C_p. Their respective means are h(h-2)=p+2-2h, p+1, 1, 0. For the two unsigned Fourier transforms and the two parity-twisted ones, the cyclotomic lemma makes the entries of each individual vector congruent modulo p. Parseval, separately for the unsigned and signed pair, gives total squared deviations from the two means equal to p(p-1).

For a nonconstant length-p vector of integers all congruent modulo p,
sum_j (x_j-mean)^2 = (1/p) sum_{i<j}(x_i-x_j)^2 >= p(p-1).
There are at least p-1 unequal pairs, each squared difference at least p^2. Equality forces exactly one exceptional coordinate differing by ±p from all the others. Consequently in each of the unsigned and signed pairs one vector is constant and the other has exactly one such exceptional coordinate.

If a is constant, its entries are odd. Its signed vector must also have all odd entries, and cannot have the exceptional-coordinate form, which has mixed parities. Thus a'=1 identically. Then b has ordinary entries p or p+2 (odd), with exceptional entry respectively 2p or 2 (even). The exceptional b' entry has magnitude p-1, ordinary entries ±1, and its location must coincide with the exceptional b entry, by parity. At b=2 this is impossible because p-1>2. At b=2p it is impossible because one of the parity counts would be (3p-1)/2>h^2=p+2.

Therefore b=p+1 identically, and a is exceptional. The negative-exception choice has exceptional count 3-2h<0, so a has ordinary counts p+1-2h and exceptional count 2p+1-2h, say at j=0 after translation. Since b is everywhere even, b'=0. The signed vector a' is exceptional at the same j, with either:
* ordinary 0, exceptional p;
* ordinary 2, exceptional 2-p.
The maximum parity count at j=0 is respectively (3p+1-2h)/2 or (3p-1-2h)/2. It must not exceed p+2, so p<=2h+3 or p<=2h+5. For h>=5 neither is possible.

**Theorem 1.** There is no abelian supplementary difference pair of the balanced parameters above if h>=5 and h^2-2 is prime. Indeed every abelian group of order 2ph^2 admits the indicated quotient (p and 2 have exponent one in its order). More generally the same obstruction works for any group with that quotient.

At h=3,p=7 there remain exactly two fiber count patterns (after independent translations of S):
| set | j=0 (even,odd) | every j!=0 (even,odd) |
|---|---|---|
| S type I | (8,1) | (1,1) |
| S type II | (2,7) | (2,0) |
| T either | (4,4) | (4,4) |

These are necessary for both abelian groups of order 126, not sufficient.

## 3. Central subsets in nonabelian groups

The Sylow p subgroup P of any G of order 2p(p+2) is normal: the number of Sylow subgroups is 1 mod p, divides 2p+4, and the only other possible candidates p+1 and 2p+1 do not divide 2p+4 for p>=7. Let H=G/P, of size 2(p+2). The action of H on P has a kernel of size k. If the action is nontrivial, k<=p+2. Conjugation by P is transitive on each coset outside this kernel: for a representative g with nontrivial action, the commutators with P range over P. A central subset (union of conjugacy classes) therefore has projected count x in {0,p} on each such coset. On the k kernel cosets the bound x^2>=p x-p^2/4 holds.

For central S,T, summing across both sets and all quotient cosets yields
sum x^2 >= p(a+b)-kp^2/2.
But the identity coefficient of the pushed-forward group-ring equation requires sum x^2=p^2+pd. Since a+b=p^2+d, these imply p-1<=k/2. This contradicts k<=p+2 for p>=7.

**Theorem 2.** No central supplementary difference pair of these parameters exists if P is noncentral, for all h>=3 with p prime. If P is central, Schur–Zassenhaus gives G=P x K with |K|=2h^2, and K has a quotient C_2: the sign of its regular permutation representation is nontrivial on any involution, which acts by h^2 transpositions. Hence G has a quotient C_p x C_2. Theorem 1 excludes all central pairs for h>=5 and h^2-2 prime, including the nonabelian possibilities. At h=3 only groups with central P survive this central-subset approach. This says nothing against general noncentral pairs or non-group-based incidence matrices.

## 4. Reproducible restricted exhaustive searches at h=3

Write G=C_7 x H with H=C_2 x C_9 or C_2 x F_3^2. Independently translate S,T. Impose invariance under the automorphism (j,z)->(2j,phi(z)), where phi is the identity, or an automorphism of order three of H (representatives: multiplication by 4 on C_9, and (x,y)->(x+y,y) on F_3^2, both acting trivially on C_2). The inverse multiplier choice is equivalent via conjugating the order-three automorphism. The three orbits on C_7 are {0}, {1,2,4}, {3,6,5}. Each invariant subset is specified by the three 18-bit masks for fibers at 0,1,3; all other fibers follow by applying phi. The fiber at 0 is phi-invariant.

The program [sds126-symmetry.cpp](sds126-symmetry.cpp) enumerates these triples subject to the above count patterns. For S type I translate its missing even point in the zero fiber to zero; for type II normalize its two even points using translations and a common automorphism of H (two possible difference orders in the cyclic untwisted case, one otherwise). In the twisted case the two even points must be individually fixed by phi, and the fixed subgroup has order 3 on the order-nine part, so the pair can be normalized by a fixed translation. Normalize T's zero fiber to the least mask in its orbit under permitted translations (all translations of H in the untwisted case, only phi-fixed translations otherwise). These actions preserve the imposed invariance and difference equations.

For each triple, compute its exact autocorrelation C(j,z)=sum_i |F_(i+j) intersect (F_i+z)|. Invariance and C(-j,-z)=C(j,z) show that the full autocorrelation is determined by the 36 entries at j=0 and j=1. Hash the required complements of the S signatures to the target (77 at identity,28 everywhere else). Group T's masks by the contributions to the j=0 entries; enumerate precisely compatible triples and compare complete signatures. Negative target entries are impossible and discarded. No floating-point computations or probabilistic acceptance tests occur.

Observed exact runs, g++ -O3 -march=native -std=c++17:
| H's order-nine part | phi | S type | distinct S signatures | compatible T profile triples | normalized T triples tested | result |
|---|---|---:|---:|---:|---:|---|
| F_3^2 | id | I | 29385 | 0 | 0 | none |
| F_3^2 | id | II | 23400 | 312 | 2146176 | none |
| C_9 | id | I | 29385 | 0 | 0 | none |
| C_9 | id | II | 46728 | 684 | 2019168 | none |
| F_3^2 | order 3 | I | 9777 | 44 | 47239200 | none |
| F_3^2 | order 3 | II | 1941 | 10 | 16691184 | none |
| C_9 | order 3 | I | 9777 | 44 | 47239200 | none |
| C_9 | order 3 | II | 1941 | 10 | 16691184 | none |

These exclude the invariant-pair constructions under precisely the indicated symmetry, after allowable normalization. They do not exclude an arbitrary pair on either abelian group, nor full n=252. Unrestricted heuristic searches did not locate an exact witness and are not used in the proof. The first unresolved construction target remains n=252.

## 5. Next steps

The character constraints reduce h=3 unrestricted search to fixed parity counts in the fourteen C_7 x C_2 fibers. Try a SAT/CP or Fourier-domain search with those constraints, noncentral group constructions, or direct block-incidence design methods. The general full-pair and triple-clique questions are unchanged. The results here should be independently reviewed before any externally verified claim.
