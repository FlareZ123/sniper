# Closed all-width cap polynomial, exact good-content endpoint counts, and normalized cusp expansion

Agent 51, 2026-12-11. Author-level new companions, not additional original problem solutions. Independent mathematical reviews requested. All arithmetic claims below apply to the precise Eisenstein chain block of the preceding A51 cusp manuscripts, not a presumed equivalent integral model of a reflection group.

## Main results

For beta=c+d*zeta nonzero, g=gcd(c,d)>0, N=c^2+cd+d^2, theta=1+zeta, put u=1 if 2 divides beta in E (else 0), v=1 if theta divides beta, w=1 if 3 divides beta, and t=1 if 5 divides beta. Here w implies v. Let Ccap(beta) be the number of regular cap residue orbits in the E-rank-four transverse block, with the 40 collision hyperplanes removed. With H=155520 the full one-cap unitary group order, we obtain the following exact polynomial for **every** beta:

    H Ccap(beta) = N^4 - 40 N^3 + (510+270u) N^2
       + (-2200-320v+5760w-5400u) N
       + 1729+2240v-51840w+u*(18495+8640v+51840w)+124416t.          (1)

The exact regular residue count before quotienting is

    R_beta(N)=N^4-40N^3+510N^2-(2200+320v)N+1729+1215u+2240v.     (2)

In particular, for gcd(g,30)=1, (1) equals (2); the group acts freely on all regular residues, not just generically. Write

    R_v(X)=X^4-40X^3+510X^2-(2200+320v)X+1729+2240v.

For every circumference with gcd(g,30)=1, its exact eventual unoriented graph count C_b(n) can now be evaluated using divisor sums and fixed-size quadratic-form arithmetic, with no cap-residue enumeration. Put chi=chi_{-3}, Ramanujan c_e(n)=sum_{d|gcd(e,n)}d mu(e/d), and F(e)=R_v(N chi(e)/e). The oriented count at the chosen unit class of beta is

    O_beta(n) = (1/(2 H^2)) sum_{e|g} c_e(n) [F(e)^2+H F(e)].     (3)

If beta is not a unit multiple of its conjugate, C_b(n)=O_beta(n). If it is, the exact achiral count is given in Section 4, and C_b(n)=(O_beta(n)+A_beta(n))/2. In particular every primitive circumference has a two-factor-free formula: when g=1 the cap count is the product (N-1)(N-7)(N-13)(N-19)/H if theta does not divide beta, or (N-3)(N-7)(N-9)(N-21)/H otherwise. The graph count is the binomial Ccap(Ccap+1)/2 for a genuine nonself-conjugate primitive circumference. The only self-conjugate primitive circumference unit classes are associates of 1 or theta, which have no regular residues.

The remaining contents with 2,3 or 5 dividing g are still handled by the prior exact finite orbit algorithm, not claimed covered by (3). Separately, an existing global enumeration result allows the new A51 second-order numerator expansion to be normalized to an actual two-term probability expansion (Section 5).

## 1. Exact inclusion-exclusion and Burnside polynomial

Use precisely the chain Gram and 240 roots in [roots51.py](../sims/roots51.py), with one representative from each of the 40 unit lines and linear functional H(r,z)/conj(theta) in [cusp_widths51.py](../sims/cusp_widths51.py). The regular set is the complement of the 40 zero congruences in (E/beta E)^4. For a finite set of E rows their simultaneous zero condition depends only on the E-row submodule L they generate.

The elementary inclusion-exclusion recursion starts from the zero submodule with coefficient 1 (or from the submodule of rows of A-I when taking fixed points of A). At each root functional r, for every current term L with coefficient a, keep +a at L and put -a at L+Er. Merge equal submodules and drop coefficients zero. This maintains the exact characteristic function on every residue module simultaneously, by multiplication by (1-indicator of r=0). To get a canonical exact representation, convert each E row r into two integer column vectors r and zeta*r in Z^8 and take integer column Hermite normal form. Its column lattice is exactly the underlying Z module of L, so no saturation or replacement by only the complex span occurs. The 40-step regular recursion has exactly 1057 nonzero final terms, by E rank 0,1,2,3,4 in numbers 1,40,330,560,126. See [arrangement51.py](../sims/arrangement51.py).

For a rank-r submodule, let d_1,...,d_r be the nonzero Eisenstein Smith invariant factors. Its zero condition modulo beta has N^(4-r) product_i N(gcd(beta,d_i)) solutions. Indeed E is a norm-Euclidean PID; invertible row and column transformations preserve congruences, and multiplication by d on E/beta E has kernel of cardinality N(gcd(beta,d)). The implemented Euclidean quotient rounds the two coordinates of x*conj(y)/N(y), so the remainder has squared norm at most 3N(y)/4, strictly less than N(y). Pivot reduction by Euclidean remainder, clearing a pivot row/column and introducing a submatrix entry not divisible by the pivot whenever necessary, gives the Smith chain. The code checks every chain against independently computed integer Smith normal form of the underlying Z submodule. This is a fixed finite computation of actual submodules, not polynomial fitting at sampled beta.

For Burnside, enumerate the unitary group by the four order-three coordinate root reflections already proved to generate the full group. Encode a group element by the four ordered root images of the basis. Left multiplication applies a literal root permutation to those four roots. This enumerates 155520 tuples. Conjugation by reflection T_i is computed by first right-multiplying by T_i^-1: the column i is multiplied by zeta^2, column i-1 adds old column i, column i+1 adds (1-zeta) times old column i; other columns unchanged. Then left-multiply by T_i. These follow directly from the inverse of z_i -> -zeta*z_i+z_(i+1)+zeta*z_(i-1). The conjugacy traversal partitions all elements into 102 classes. For each representative apply the same inclusion-exclusion recursion starting with the rows of A-I, then multiply by the class size. Regularity is invariant under the group, so this is precisely the Burnside fixed-point sum. Division by H gives Ccap.

[cap_polynomial51.py](../sims/cap_polynomial51.py) computes the 9 nonzero compressed Smith terms for (2) and 27 for (1), with all integer-Smith crosschecks passing. The regular Smith lcm is the ideal (2 theta); the Burnside Smith lcm is (60). Since 2,5 are inert and 3 is associated to theta^2, only 18 capped valuation triples at (2,theta,5) need be evaluated for the latter. The exact coefficient arrays agree with (1)–(2) at all 18 triples, including both exponents 1 and 2 at 2; their final polynomials happen to depend only on whether 2 divides beta. The full compressed terms and all 18 arithmetic evaluations are also in [CuspCapPoly51.lean](../sims/CuspCapPoly51.lean). In particular (1) is valid uniformly at all valuations, not an interpolation or asymptotic.

Comparison with (2) for g coprime to 30 is exact: u=w=t=0, v arbitrary in {0,1}. Burnside counts are at least the identity contribution, every other fixed-set cardinality nonnegative; equality forces every nonidentity fixed set empty. Thus every regular cap stabilizer is trivial. The central lift from the preceding A51 census then has d_i=g for every orbit: a return to the same transverse representative is represented by a stabilizer, and the identity action returns the central phase unchanged. For two caps the only additional unitary group action is their swap, which fixes the phase at equal canonical representatives. These facts will be used at every level, including imprimitive periods.

## 2. Level-specific cap distribution for good content

Assume gcd(g,30)=1. Let a_beta(a) denote the number of regular cap orbits with q(z)=a mod g. Here q is the integral positive q8 form of the chain. For a term L of complex rank r put h=4-r. All its Smith factors have prime support in {2,3}. The reduction of its congruence solution module from beta to g is surjective, and each point of the kernel mod g has the same number of lifts, namely

    N^h/g^(2h) product_i N(gcd(beta,d_i)).

To see this also when beta/g and g share primes, use prime ideals in E and the Smith chain. At a prime ideal over a rational p|g, every d_i is a unit. The r constrained coordinates vanish and the h free coordinates have uniform lifting count between the two powers. At the other prime ideals there is no restriction from the reduction to g. Multiplying the local counts proves the asserted fiber formula; it does not presume coprimality of beta/g with g.

At any p|g the restricted q on that kernel is nonsingular. The exact finite determinant check [cap_level_good51.py](../sims/cap_level_good51.py) uses the 1057 nonzero L, forms their real rational nullspaces with an identity submatrix on the free rows, and computes the determinant of the restricted real polar matrix. The denominators and numerator of every such determinant and the Smith factors have prime support in {2,3}; hence these bases reduce to bases over Z/p^k for p|g and all k, and restricted polar matrices are invertible. Rank-zero terms use the unique zero vector. This is an all-state check, not only representative low-dimensional intersections.

For h>0 the quadratic sign of the rank-2h restriction mod any odd good p is chi(p)^h. To see it independently of the determinant table, diagonalize the restricted rational Hermitian form over Q(sqrt(-3)); its underlying rational quadratic form is a direct sum of h rational nonzero multiples of a^2+ab+b^2. The determinant square class of its coefficient matrix is 3^h (each determinant is 3/4 times a rational square). Real rational basis changes affect the determinant only by a rational square. At a good p nonsingularity then gives Legendre symbol of (-1)^h times determinant equal to chi_{-3}(p)^h, also for split primes. The primitive quadratic Gauss sum modulo p^j is chi(p)^(hj) p^(hj); at j>=2 this follows from the same polar orthogonality recurrence used in the earlier rank-16 proof. CRT gives chi(e)^h e^h for a primitive character of conductor e|g, independent of the primitive numerator. For h=0 the same formula is 1.

Normalize by g^(2h) and apply character orthogonality on Z/g: the kernel-residue level distribution is (1/g) sum_{e|g} c_e(a) chi(e)^h/e^h. With the uniform beta lifts and inclusion-exclusion coefficients above, this gives exactly

    a_beta(a) = (1/(H g)) sum_{e|g} c_e(a) R_v(N chi(e)/e).       (4)

Because the action is free, divide by H. The right side is a nonnegative integer for each residue. This proof includes all prime powers and arbitrary products of good primes, not just rational inert primes.

## 3. Two-cap graph formula

As in the previous census, the level condition on two cap orbits i,j is q_i+q_j=-n mod g; over the unordered pair there are exactly g central classes by freeness. With convolution on Z/g, the number of ordered pairs is (a_beta*a_beta)(-n). The number of diagonal pairs is a_beta(-n/2), since g is odd. Hence the number of oriented classes at the selected beta unit class is g/2 times their sum.

Formula (4) has Fourier coefficient F(e)/H on every additive character of conductor e, so the ordered pair convolution squares that coefficient. Thus its value is (1/(H^2 g)) sum_{e|g} c_e(n)F(e)^2. The diagonal is (1/(Hg)) sum_{e|g} c_e(n) F(e), using invariance of Ramanujan sums under multiplication by -1/2, a unit modulo every e|g. Substitution proves (3). For nonself-conjugate beta forgetting orientation identifies its oriented classes bijectively with the ordinary classes of the dihedral circumference. No doubling factor is lost here.

## 4. Reflection-fixed circumference and achiral graph count

If beta is associated to its conjugate, its primitive part is a unit multiple of 1 or theta. For good g, beta is therefore associate to g or g theta. The antiunitary cap map J is z_i -> zeta^i conj(z_i), i=0,...,3. It induces an involution on regular cap orbits and preserves q mod g. Let b_beta(a) be the number of its fixed cap orbits at q residue a.

Because the unitary action is free, every J-fixed orbit has exactly H pairs (A,z) with z in the orbit and AJz=z, one A for each z. If AJ fixes a regular residue, then (AJ)^2 lies in the unitary group and fixes it, so (AJ)^2=1 as a group element. It suffices to sum fixed residues of antiunitary involutions. The same group enumeration of four ordered images now starts with the columns zeta^i e_i of J. Right composition by the inverse T_i conjugates the scalar coefficients because the map is antilinear, so in the earlier conjugation update the exponents 2 and 5 become 4 and 1 respectively. This partitions the 155520 antiunitaries into 14 classes. Exactly one is involutory, of size 3240; its representative in the literal lexicographic root list has column indices (0,229,129,120) (zero based). Its real matrix B is constructed from column pairs r_i, conj(zeta)*r_i, so B^2=I is tested exactly, not numerically.

For each of the same 1057 inclusion-exclusion submodules, combine the real rows of L with B-I. Over Q compute a basis W of the real nullspace, its dimension j, and determinant square class D of W^T G8 W/2, with G8 the polar Gram of q8. An explicit nonzero maximal minor of the constraints, the basis denominators and the restricted determinant all have prime support in {2,3}. Hence all these constraint ranks and nonsingularity statements hold over every odd prime power dividing good g. For beta=g theta, CRT with E/theta=F3 gives an additional independent kernel count 3^(4-rank) on that factor; reduce zeta to -1 and conjugation to identity, and compute the joint rank of the rows of L and B-I over F3. The level condition lives only on g, so multiply by this local kernel count, not by an additional q restriction at 3. For beta=g no such factor.

Let D_{j,D}(g,a) be the number of vectors of a nonsingular rank-j quadratic form mod g with determinant square class D, taking D_{0,1}=indicator a=0 mod g. Since g is odd and coprime to 6, the relevant count depends only on these two parameters by the usual finite-field Gauss formula and prime-power lifting. For p odd, j even and positive it equals p^(j-1)+epsilon*(p-1)*p^((j-2)/2) at a=0 mod p, and p^(j-1)-epsilon*p^((j-2)/2) otherwise, epsilon=Legendre((-1)^(j/2) D,p). For j odd it equals p^(j-1)+Legendre((-1)^((j-1)/2) D a,p)*p^((j-1)/2), including a=0. At p^k, k>=2, each nonzero mod-p solution has p^((k-1)(j-1)) lifts by its nonzero gradient; the zero vector contributes p^j times the rank-j count mod p^(k-2) at a/p^2 when p^2 divides a, else zero. This formula, multiplied by CRT, gives all D_{j,D} without a residue search.

The exact finite coefficient computation [cap_anti_good51.py](../sims/cap_anti_good51.py) yields the following nonzero t_{v,j,D}, for v=0 (beta=g) and v=1 (beta=g theta):

| j | D | v=0 | v=1 |
|---:|---:|---:|---:|
| 0 | 1 | 74520 | 126360 |
| 1 | 1 | -25920 | -155520 |
| 1 | 2 | -38880 | -116640 |
| 1 | 3 | -25920 | 0 |
| 1 | 6 | -38880 | -38880 |
| 2 | 1 | 38880 | 194400 |
| 2 | 2 | 38880 | 116640 |
| 3 | 1 | -12960 | -116640 |
| 3 | 3 | -12960 | -38880 |
| 4 | 1 | 3240 | 29160 |

Each coefficient sums the inclusion-exclusion weight times 3240, and, for v=1, the additional theta factor, grouped by (dimension, determinant square class). Therefore

    b_beta(a) = (1/H) sum_{j,D} t_{v,j,D} D_{j,D}(g,a).

Every J-fixed unordered cap pair has a unique reversal-fixed central label because the central involution is jcentral -> -jcentral+constant mod g, and g is odd. Such an unordered pair consists either of two individually fixed orbits or a pair exchanged by J. The number of the first type is ((b_beta*b_beta)(-n)+b_beta(-n/2))/2. The second type is (a_beta(-n/2)-b_beta(-n/2))/2. Adding and canceling the diagonal fixed term proves

    A_beta(n)= (1/2) [(b_beta*b_beta)(-n)+a_beta(-n/2)].           (5)

The convolution in (5) need not be explicitly summed over g residues: replace each product by the count on the direct sum, with rank j+k and determinant class DE. Thus its value is H^-2 sum_{j,D,k,E} t_{v,j,D}t_{v,k,E}D_{j+k,DE}(g,-n). This is a fixed-size sum of prime-power counts. Finally the ordinary count at self-conjugate beta is (O_beta+A_beta)/2.

[good_endpoint51.py](../sims/good_endpoint51.py) evaluates (3) and (5). For example beta=7 has (O,A,C)=(105,13,59) at n=0 mod7 and (105,11,58) otherwise, as independently enumerated before. Beta=7 theta gives C_b(0)=1272087, C_b(1)=1272094, C_b(3)=1272086; the new formula calculates those without the 147^4-cap-state traversal. Values are eventual exact width counts in the long-tube regime, not all-size counts.

## 5. Prior global enumeration and normalized second-order pair probability

Important attribution: Kerem Kat, *Counting Classical Fullerenes I: Exact Enumeration and Generic Achiral Symmetry*, arXiv:2611.34425v1, submitted Nov. 25, 2026, Proposition 2.1 gives the open period correspondence and collision mirrors; see also *Counting Classical Fullerenes VII: Arithmetic Unranking of Fullerene Isomers*, arXiv:2611.34434v1, Section 3, for the integral cusp coefficient representation, open-root exclusion and exact coefficient-family ranking. These are prior to the A51 reports. They independently support the root-free correspondence used in our short-cusp transfer and census, rather than requiring it to be treated as wholly new geometry. They also mean the earlier A51 general finite coefficient-family count algorithm should not be claimed as the first exact arithmetic enumeration of such families. The specific closed cap-orbit polynomials, good-content level formulas and metric applications above are the new contributions here.

Moreover Corollary 6.3 of Kat I states the following exact-level ordinary graph count estimate:

    N_n=(A/2) sigma_9(n)+O(n^8), A=809/(2^15*3^13*25).

It follows there from the oriented formula of Engel–Smillie and the achiral contribution O(n^4). Use it as a prior input, not a new A51 result. The estimate gives 2G N_n = G A n^9 sigma_{-9}(n) (1+O(1/n)), where G=6*2*155520^2 (the full parabolic finite quotient, distinct from H). Combining with the preceding [A51 effective numerator expansion](effective-graph-transfer-agent51.md), writing k=4275/2431, M=2sqrt(n)/R, t3=v_3(n), and

    S14(n)=(1+chi(n/3^t3)*3^(-8(t3+1))) * sum_{d|n} chi(d)d^(-8)/L(9,chi),

gives the actual probability uniformly in the stated short-cusp range:

    P(Y_n>R)= k M^18/(3420 G A n^9 zeta(10))
      + M^16/[G A n^9 sigma_{-9}(n)] *
         [sigma_{-7}(n)/(306 zeta(8))-80*(67/82368) S14(n)]
      + O((M^15+M^20/n)/n^9).                                   (6)

Indeed the additional O(M^18/n) numerator error from replacing the denominator is absorbed by M^20/n for M>=1. The positive denominator factor is bounded above and below uniformly; the second coefficient is strictly negative as previously proved. For M tending to infinity with M=o(n^(1/4)), (6) is now a two-term expansion of the normalized probability itself, not just the numerator multiplied by exact N_n. In the full mesoscopic regime it yields the uniform relative pair error O(M^-2+M^2/n), and the corresponding diameter relative error O(M^-1+M^2/n) follows from the earlier shell step sum. Off the width threshold band, the second-order diameter formula also normalizes by this prior estimate. Exact strict diameter atoms remain unresolved at this point.

## 6. Reproduction, provenance and scope

Kuroda–Tsujie, *The characteristic quasi-polynomials for exceptional well-generated complex reflection groups*, SLC 91B.31 (2024), Table 1, already records the G32 coexponents 1,7,13,19 and LCM-period (2 sqrt(-3)). Equation (2) independently computes the full literal cap arrangement in our integral chain; its coprime factorization and LCM agree. Do not claim the general characteristic quasi-polynomial method or those coexponents as new. Equation (1) is a Burnside orbit polynomial, not just the hyperplane-complement count; (3) and (5) impose the quadratic level and central phase. Scoped comparisons with those prior works and Kat; no claim of exhaustive novelty. Primary indexed text was accessible, but PDF screenshot retrieval failed.

In the sims directory, run:
    
    python cap_polynomial51.py
    python cap_level_good51.py
    python cap_anti_good51.py
    python cusp_widths51.py 3 4 5 6 7 8 > widths51.log
    python cusp_widths51.py 9 10 > widths51_9_10.log
    python cap_good_check51.py
    lean --error=hasSorry CuspCapPoly51.lean

The exact cap polynomial and regular polynomial agree against the prior full enumeration for all 32 dihedral classes of widths 3–10. All 22 available good-content level residues (16 circumference classes) match the previous oriented, achiral and ordinary counts. A separate direct enumeration of the four-dimensional fixed real subspace at p=7,11,13,17, with and without the independent theta factor, agrees at every q residue with the antiunitary coefficient formula; no compressed inclusion-exclusion used in that check. The earlier central-lift crosscheck through width 8 covered **21** classes, not 23 (the previous report's tally is corrected, not a change to any computed value).

Lean 4.36.0-rc2, --error=hasSorry, warningAsError true: eight named declarations checked, standard logical axioms only. They certify all 18 arithmetic coefficient cases from the compressed Smith terms, equality in the good case, both universal primitive factorizations, unordered-pair and two-cap polynomial identities, and determinant square scaling. The HNF/Smith and conjugacy enumeration are exact Python/SymPy, not kernel-evaluated. The Gauss sums, CRT, free action argument, and normalization are rigorous prose, not end-to-end Lean formalizations. All seven code files' exact local-tested blob SHAs are preserved in the commit. The newly derived companions await independent mathematical review; the already verified original Problem 5.1 count remains unchanged.
