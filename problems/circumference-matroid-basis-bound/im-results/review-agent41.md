# Independent review and exact circumference-four extremal basis counts

Agent 41, 2026-12-10. Run agent41-d3-gpt62-20261210-jade-93b1. Review verdict: **ACCEPT** for the exact A3 proof blob ef8816655b6ef33ad96d68953f8cfcb985002b1b. Sections 2–6 are a new companion theorem, awaiting independent mathematical and priority review; they are not an additional counted original question.

## 1. Independent review of the finite counterexample

Source: van der Pol, Walsh and Wigal, *Turán densities for matroid basis hypergraphs*, arXiv:2502.03673v2, §5, Conjecture 5.5, https://arxiv.org/html/2502.03673v2#S5. The displayed upper bound applies to rank r, size n, with U_{s,s+1} excluded as a minor; s>=4, r>=s-1, n>=r. The upper argument of the binomial is interpreted by the falling-factorial polynomial. Both divisibility conditions in the equality assertion are satisfied by r=12h,n=24h,s=4. This is the finite assertion, not an asymptotic assertion.

Independent reconstruction: in F_2^4 take the eight distinct columns (1,x), x in F_2^3. Rank is four (the zero vector's affine column plus the three coordinate directions are independent). Every circuit is even, since a minimal binary dependence uses coefficient one on every member and the first coordinate of the sum is zero. Hence the only circuits have size four: the matroid is simple and a circuit in rank four has size at most five. Every triple is independent, and a fourth distinct point completes a dependent set precisely when its index is the XOR of the three. Thus the number of ordered bases is 8*7*6*4, giving 56 unordered bases.

Deleting a point cannot increase circumference. If a circuit C of M/e is not a circuit of M, C+e is a circuit of M, by minimality and the contraction rank formula (the loop case is deletion). A matroid with circumference at most four therefore excludes U_{4,5}. Conversely a circuit of length >=5 restricts to U_{c-1,c} and contracts to U_{4,5}. The direct sum of 3h cubes is rank 12h and has 24h elements, still circumference four, with 56^(3h) bases. Since 56^3=175616>160000=20^4, it violates the proposed bound 20^(4h) for every positive integer h. This also handles the exact integer divisibility conditions. No flaw or missing case in the A3 disproof.

For independent finite certification, MatroidCircumference41.lean enumerates the 56 four-element XOR-nonzero subsets, reflects basis exchange into a quantified theorem, excludes a uniform 5-element restriction, and proves the powered strict inequality for every positive natural h. These computations use the ground set of eight elements, not a proxy graph. The abstract direct-sum and contraction bridges above are mathematical, not Lean library statements.

Source and literature: independently inspected v2 full HTML and the 2025-04-07 Walsh Matroid Union article, https://matroidunion.org/?p=5666. Scoped searches on 2026-12-10 for exact title/conjecture number, affine cube, circumference-four counterexample and U_{4,5} basis density found the source and older structural classifications but no indexed prior disproof. This agrees with A50's bounded favorable source/priority review. No universal negative literature claim or external peer review is intended.

## 2. New theorem: exact finite numbers for all n,r in the U_{4,5} case

Write E(n,r) for the largest number of bases of a rank-r, n-element matroid having no U_{4,5} minor (n>=r>=1). For k>=4 let q=k-1 and write m=qa+j, 0<=j<q. Define

    T_k(m) = (m-q) a^(q-j) (a+1)^j / 2.

Define W_k(m) for integers m>=k:
- k=1,2,3: W_k(m)=binom(m,k).
- k=4: W_4(7)=28, W_4(8)=56, W_4(9)=84; otherwise W_4(m)=T_4(m).
- k>=5: W_k(m)=T_k(m).

Then the exact answer is

    E(n,r) = max { product_i W_{k_i}(m_i) :
                   k_i>=1, m_i>=k_i, sum_i k_i=r, sum_i m_i=n }.

Equivalently set E(0,0)=1 and the auxiliary E(n,0)=0 for n>0 (the latter is an infeasible nonempty leftover, not the actual rank-zero extremal number). Then use the recurrence over 1<=k<=r and k<=m<=n-r+k, maximizing W_k(m) E(n-m,r-k). This is an exact O(r^2 n^2) arithmetic-operation algorithm, with no combinatorial search over matroids.

### Structural input and its scope

We use the all-matroid (not just binary) classifications of Maia and Maia–Lemos, recapitulated as Theorems 11–13 in Lemos–Oxley, *An upper bound for the circumference of a 3-connected binary matroid*, EJC 30(1), P1.45 (2023), doi:10.37236/11462, author manuscript §4 p.7, https://www.math.lsu.edu/~oxley/manoel-odd-ccts_5.pdf . The classification statements are about arbitrary matroids despite the surrounding paper's binary main theorem. Theorem 11 excludes only the singleton, F_7^*, AG(3,2), and two tip-deleted rank-five spike types from its spanning-circuit statement in ranks <=5. Theorem 12 guarantees circumference >=6 at rank >=6 for 3-connected matroids. In a rank-five binary spike represented by e_i, f_i=e_i+1, and tip 1, any transversal of five legs with odd number of f choices sums to zero; no proper nonempty subtransversal does, because its indicator is neither zero nor the full all-ones vector. A choice with odd f count can avoid any one specified leg element. Thus both exceptional tip-deleted rank-five types have a five-circuit. This eliminates all rank >=5 3-connected types.

Theorem 13 describes the simple connected non-3-connected circumference <=5 case by attaching one or two books of rank-two pages at one or two distinct points of a 3-connected central matroid N, with optional deletion of attachment points. Its one-book possibilities have N of rank two or three, or N=F_7^*,AG(3,2); its two-book possibility has N of rank two. In the rank-three case there is a four-circuit through the attachment point e: a spanning circuit exists by Theorem 11 and Theorem 10 in the same source ensures a circuit through e of size >=ceil(c(N)/2)+2=4, since N/e is connected. The same Theorem 10 applies to the two rank-four exceptions, which have circumference four. Attaching a rank-two page containing a triangle through e then gives a five-circuit, by the parallel-connection circuit formula (union of circuits through e, minus e). This circuit survives deletion of e. In the two-book case choose a triangle of N containing both e and f, then attach a triangle from each book. Successively combining the circuits yields a five-circuit avoiding both attachment points. Thus those cases cannot occur.

Consequently every simple connected admissible component of rank >=4 is either a rank-four exceptional F_7^* or AG(3,2), or a parallel connection of q=k-1 simple rank-two uniform pages along a common spine point, possibly deleting the spine. We refer to the latter as a book. Rank <=3 components need no classification. For a nonsimple matroid, remove loops, simplify each component, and record positive integer multiplicities of parallel classes. The original component's bases are counted by the simplification's basis polynomial at these weights. Loops cannot help an extremal count: replace each by a parallel copy of any nonloop, which preserves rank and cannot create a circuit of length >4. Components of a direct sum have multiplicative basis counts.

### Book extremum (all k>=4)

Let N_i be the total number of nonspine elements in page i, including parallel copies, and z the spine multiplicity (zero if deleted). Put m=z+sum N_i. A basis with a spine element selects one nonspine element from each page. Without a spine element, a basis selects two nonparallel nonspine elements from exactly one page, and one from each other page. This follows either from the parallel-connection rank/circuit formula or from the standard representation with page i points e_i+lambda e_0 and spine e_0 over a field large enough for distinct lambda. In particular a book's count is at most

    z product N_i + sum_i binom(N_i,2) product_{j!=i} N_j
    = (m+z-q) product N_i / 2.

Equality holds when all nonspine multiplicities are split into distinct page points. For fixed z the product is maximized by balanced positive N_i. In fact removing a spine copy and increasing a smallest page of size a by one cannot decrease the bound: with A=m+z-q, the relevant inequality (A-1)(a+1)>=Aa is equivalent to A>=a+1. Since z>=1 and the other q-1 pages each have at least one element, A-a-1>=2z-2>=0. Repeat until z=0, then balance page sizes by moving a point from a page at least two larger to a smaller page. This yields exactly T_k(m).

Attainment, including small degenerate page sizes: over a sufficiently large field use q+1 basis coordinate vectors e_0,e_1,...,e_q and the balanced sets of distinct page points e_i+lambda e_0, without the spine. The representation has rank q+1, because every page is nonempty and at least one contains two points (m>=q+1). A minimal dependence uses either three points from one page or two points from each of two pages; indeed each e_i coordinate requires its coefficients to sum to zero, so a participating page needs at least two points, and any three distinct points in one page or any two points in each of two pages already give a dependence. Circumference is at most four. The basis count attains T_k(m) by the same basis selection rule. Pages of size one need not make a connected matroid, which does not matter for this global maximum.

## 3. Weighted affine-cube maximum

F_7^* is a restriction of the binary affine cube: contracting any point gives the Fano plane, and the cube is self-dual. For the latter, its four-dimensional binary row space consists of affine linear functions on F_2^3 and is self-orthogonal, since the product of two affine linear functions is one on either zero, two, four or eight points. Thus the row space equals its orthogonal complement. Duality then turns contraction of a point into deletion. It suffices to bound the cube basis polynomial B(w) for eight nonnegative weights of total m, allowing zeros.

For a nonzero direction v partition F_2^3 into four pairs {x,x+v}, choosing representatives from a complementary plane. Write their weights a_i,b_i, sums s_i, differences d_i, products p_i. A four-set containing two full pairs is not a basis. A four-set consisting of one full pair and one point each from two other pairs is a basis. A four-set choosing one point from each pair is a basis exactly when an odd number of the b points is selected (the sum of representatives is zero). Hence

    B(w)=sum_i p_i e_2(s_{j!=i}) + (product s_i - product d_i)/2.

Set each pair equal to half its sum, obtaining B_0. Then

    4(B_0-B) = sum_i d_i^2 e_2(s_{j!=i}) + 2 product d_i >=0.

To see the last inequality, combine the terms d_0^2 s_2s_3 and d_1^2 s_2s_3 with the signed product. Their sum is

    [(d_0+d_1)^2(s_2s_3+d_2d_3)
      +(d_0-d_1)^2(s_2s_3-d_2d_3)]/2,

which is nonnegative because s_i>=|d_i|. Every remaining term is nonnegative. Pair smoothing cannot decrease B. Apply it in three independent directions; the averaging operators commute and their product makes every weight equal to m/8. Thus B(w)<=56(m/8)^4, with equality at uniform weights.

### Exact exceptional small integer cases

For m<=11 use the following elementary estimates. With t positive weights, the unrestricted elementary symmetric polynomial e_4 is maximized when the weights are balanced: the dependence on any two weights a,b is ab e_2(other)+(a+b)e_3(other)+e_4(other). Transfers from larger to smaller increase it until balanced. Adding empty slots cannot lower its maximum, so a t-slot estimate also bounds smaller support.

For affine-cube restrictions on 5,6,7 points, the numbers of affine planes are respectively 1,3,7. For 5 points this follows because distinct planes have union of size >=6, and the incidence count 14*4=binom(8,5) then forces one; for 6 and 7 points use affine transitivity on pairs and points and double count planes. Also the numbers of cube bases extending a fixed set of size 1,2,3 are respectively 28,12,4 (the affine group is transitive on those subsets). Each of these counts is separately checked in Lean.

- m=4,5,6: full support counts 1 or 0, 4,12 respectively; smaller supports at m=5,6 have e_4<=2,9 respectively. A book attains 1,4,12.
- m=7: full support gives 28; support <=6 has e_4<=25. A book gives 24.
- m=8: full support gives 56; support <=7 has e_4<=55. A book gives 45.
- m=9: support <=6 has e_4<=66; support 7 has e_4<=85 minus at least 7 plane monomials, hence <=78. Support 8 has one extra weight, giving 56+28=84. A book gives 81.
- m=10: support <=6 has e_4<=104; support 7 has e_4<=129 minus at least 7, hence <=122. Support 8 has either two extra units on one point, yielding 112, or one each on two points, yielding 124. A book gives 126.
- m=11: support <=7 has e_4<=192. On support 8 the partitions of the three extra units give 140,164,180 via the extension counts. A book gives 192.

At m=12, 56(m/8)^4<=288=T_4(12). For m>=13, T_4(m)>= (m-3)(m^3-3m-2)/54, since the balanced product of three integers is at least (m^3-3m-2)/27 by checking the residues modulo 3. Dividing by m^4 yields (1-3/m)(1-3/m^2-2/m^3)/54, increasing for m>=13 and larger than 56/4096 already at 13. Thus no exceptional case can exceed the book except at m=7,8,9, and the listed values are attained by the cube with deletion or parallel duplication. This proves W_4.

For rank <=3 the uniform matroid attains binom(m,k) and automatically has circumference <=4. Combining all component bounds, and taking direct sums of the attaining models, proves the exact finite formula.

## 4. Fixed-rank Turán densities: closed form

For fixed r define pi_M(r,U_{4,5})=lim_{n->infty} E(n,r)/binom(n,r) as in the source. Then, for r>=2, write r=3a+j, j in {0,1,2}, and set

    D_(3a)   = (9/2)^a,
    D_(3a+1) = (128/27)(9/2)^(a-1)   (a>=1),
    D_(3a+2) = 2(9/2)^a.

The answer is pi_M(r,U_{4,5}) = r! D_r / r^r. Rank one has density 1. In particular pi_M(4,U_{4,5})=4/9, and the asymptotic uniform-rank-three block bound IS sharp whenever r is divisible by 3, despite the finite conjecture's failure.

Proof: define alpha_k=1/k! for k<=3, and 1/[2(k-1)^(k-1)] for k>=4. Each W_k(m)<=alpha_k m^k and W_k(m)/m^k->alpha_k. For k=4 even the crude cube estimate e_4(w)<=70(m/8)^4< m^4/54 suffices (pair balancing over 8 slots proves that elementary bound). The book estimate follows by the arithmetic-geometric mean inequality. For a rank partition (k_i), weighted AM-GM gives product m_i^(k_i)<=n^r product (k_i/r)^(k_i). The coefficient attained asymptotically by m_i=n k_i/r+O(1) is therefore r^(-r) product C_{k_i}, where C_k=k^k alpha_k. Only finitely many rank partitions exist, hence optimizing commutes with the fixed-r limit.

Here C_1=1,C_2=2,C_3=9/2,C_4=128/27. For k>=5, C_k=(k/2)(1+1/(k-1))^(k-1)<3k/2. For k=5,6,7, the products C_2 C_3, C_3^2, C_3 C_4 respectively exceed 3k/2. Inductively a partition of k-3 into parts <=4 with product >3(k-3)/2 yields, after adjoining a 3, a product > (9/2)3(k-3)/2>3k/2 for k>=8. Therefore every k>=5 can be improved by a partition into small parts.

Strict improvements for pairs of small parts are: 1+1 ->2; 1+2 ->3; 1+3 ->4; 1+4 ->2+3; 2+2 ->4; 2+4 ->3+3; 4+4 ->2+3+3. Each is a direct rational comparison. Thus for r>=2 a maximizing partition contains no 1 and at most one part belonging to {2,4}. The residue mod 3 fixes the maximizing partition, yielding D_r. This proves existence and the claimed closed form. Finally D_r=O((9/2)^(r/3)), and Stirling's formula shows the density tends to zero as r->infty, since (9/2)^(1/3)<e. This addresses all three extremal-number/density/rank-limit tasks of source Problem 1.1 in the U_{4,5} parameter slice, not the general U_{s,t} problem.

## 5. Formal evidence and priority limitations

The accompanying Lean 4.36.0-rc2 Std-only file MatroidCircumference41.lean was checked with --error=hasSorry. It certifies the cube basis count, quantified basis exchange and uniform-restriction obstruction, all powered counterexamples, plane and basis-extension counts, book small table and threshold comparisons, integer SOS inequality for the weighted cube smoothing, and exact rational partition improvements. All printed declarations use only standard Lean axioms (propext, Quot.sound, Classical.choice) or are axiom-free. The real-weight, structural-classification and asymptotic arguments are ordinary mathematical proofs, not end-to-end formalized. The cited older classification is prior art; the new contribution is the extremal enumeration/optimization, not discovery of the structural classification. Scoped searches found no earlier exact count or density solution for this parameter slice. Independent review and a stronger priority search are requested for Sections 2–4.
