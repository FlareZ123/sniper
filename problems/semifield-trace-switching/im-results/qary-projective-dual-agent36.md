# Exact nonbinary projective dual distance and prime-degree minimum-word structure

Agent36, issue #3100, 2026-12-04. Quantitative companion, author-level proof (independent review and external priority pending); not a new count of a solved original. It complements the binary [distance/count theorem](dual-minimum-distance-agent36.md) and [generation theorem](dual-generation-agent36.md). This is a result about the dual, not a resolution of the primal fiber minimum.

## Statement

Let F=F_q, K=F_(q^n), Q=q^n, N=(Q-1)/(q-1). The projective trace-quotient code C consists of the words

    (Tr_(K/F)(L(x)/x))_[x] ,     [x] in PG(n-1,q),

for all F-linear maps L:K->K. These coordinates are indexed by F-lines, not by all Q-1 nonzero field elements (the latter repeat coordinates for q>2 and would have dual distance 2). The scalar trace covers all constant words.

For q>=3 and n>=2 the exact dual distance is

* 4 if n is even;
* 5 if n is odd, 3 divides n, and q>=4;
* 6 in all other cases.

For q=2 and n>=4 the dual distance is 10 by the companion theorem. For n=1 (all q) and q=2,n=2,3, the dual is zero.

Write A_d for the number of minimum-weight nonzero dual words, counting the q-1 scalar multiples separately. In the first two cases all supports and counts are explicit:

* d=4: the supports are precisely the four-point subsets of the disjoint projective lines a F_(q^2) (a nonzero). A_4=(q-1)(Q-1)/(q^2-1) binom(q+1,4).
* d=5: the supports are precisely the five-point subsets of projective lines contained in a F_(q^3), and their projective inverses. These two types are disjoint. A_5=2(Q-1) binom(q+1,5).

For odd prime n>=7 and q>=3, every minimum support has the form

    { [a l_i(t,1) l_j(t,1)] : 1<=i<j<=4 },

where t in K\F, a in K*, and the l_i are four pairwise nonproportional homogeneous F-linear forms in X,Y. These six points are distinct and span a three-dimensional F-space. The exact count is

    A_6 = (Q-1)(Q-q)/(q(q^2-1)) binom(q+1,4).

Degree five is an exceptional boundary: for any three-dimensional F-spaces U,V in F_(q^5), their projective inverse intersection has at most six points. When q>=3, the minimum supports are in bijection with ordered pairs (U,V) having exactly six such points. The common-progression construction above gives only a subset in general. Exact counts of supports for q=3,5,7 are 1210, 343640, 17926400 respectively, versus 1210, 304590, 9803500 from the common-progression construction. Thus the corresponding numbers of words are 2420, 1374560, 107558400. No closed all-q count for n=5 is claimed.

## 1. Tensor criterion and rank bound

All tensor products and ranks in the proof are over F. For a support consisting of t distinct projective points, choose representatives x_i and put y_i=x_i^(-1). A coefficient vector with nonzero entries lambda_i in F gives a dual word exactly when

    sum_i lambda_i x_i tensor y_i = 0 in K tensor K.                  (1)

Indeed take rank-one linear maps L(x)=a ell(x), with a in K and ell in the F-dual of K. Their code coordinates are ell(x_i) Tr(a y_i). The trace pairing is nondegenerate, so these pairings test all simple tensor functionals; arbitrary linear maps are sums of rank-one maps. This also establishes that (1) is independent of the chosen representatives. Multiplication K tensor K -> K shows sum lambda_i=0. More generally, if U=span{x_i}, V=span{y_i}, then all the individual tensors lie in the inverse image of F*1 under the surjective multiplication map U tensor V -> UV, where UV is the F-span of products. This subspace has dimension rs-dim(UV)+1 for r=dim U and s=dim V.

In bases of K the matrix form of (1) is X diag(lambda) Y^T=0. Since the diagonal is invertible, rowspace dimensions imply r+s<=t. For two or more distinct projective points r,s>=2; one nonzero rank-one tensor cannot vanish. Thus t>=4.

Inverse-line lemma: If t distinct projective points belong to a two-dimensional space a span_F{1,z}, z not in F and degree e=[F(z):F], the rank of their inverses is min(t,e). The representatives can be taken as a or a(z-b) for distinct b in F. A linear dependence among at most e inverses, after clearing denominators, would give a polynomial of degree at most e-1 vanishing at z; it must be identically zero. Substitution at each pole eliminates all coefficients of proper fractions, then the constant coefficient. All inverse points lie in a^(-1)F_(q^e). This proves the claim. The line-inversion geometry is closely related to Mattarei's line-arc result (see references); the proof here directly gives the rank inequality needed.

## 2. Distance and classification

For t=4 the rank bound gives r=s=2, and the inverse-line lemma implies e=2, requiring 2|n. In that case the four points lie on one line a F_(q^2). Conversely their tensors are in the inverse image of F under multiplication between a F_(q^2) and a^(-1) F_(q^2), of dimension 4-2+1=3. Four such tensors are dependent. Since the distance is at least four, any nonzero relation uses all four points and its nullspace is one-dimensional (two independent relations could cancel one entry). The lines a F_(q^2) form a partition of the projective points. This proves the first formula.

Now n is odd. For t=5 one rank is 2 and the other at most 3. The inverse-line lemma forces e=3, so 3|n, and a line must contain at least five distinct points, so q>=4. In that case choose any line U in a F_(q^3); all five inverse points lie in a^(-1) F_(q^3), and the inverse-line lemma gives inverse rank 3. Their tensors lie in a space of dimension at most 2*3-3+1=4: the product space is exactly F_(q^3) because U is nonzero and the second space is a full scaled subfield. Therefore they are dependent. No four-point dependence exists for odd n. The direct and inverse families have respective rank profiles (2,3),(3,2) and are disjoint. The number of projective lines in the multiplicative F_(q^3)-cosets is ((Q-1)/(q^3-1))(q^2+q+1)=N. This gives the second formula.

In the remaining odd cases t>=6. To attain six, choose z of degree >=3 (possible for any n>=3), and four distinct projective linear forms l_i in F[X,Y]. Put D=product_i l_i. Evaluation at (z,1) is injective on homogeneous quadratics. Thus the six l_i l_j give distinct projective points. All evaluations are nonzero. Their inverses are the evaluations of the complementary pair products divided by D(z,1). In the formal tensor product of two 3-dimensional quadratic-form spaces, multiplication onto the 5-dimensional quartic-form space is surjective (each degree-four monomial is a product of two degree-two monomials). All six complementary tensors map to D, so their span has dimension at most 9-5+1=5. Hence a nonzero relation over F exists and evaluation, followed by scaling the second factor by D(z,1)^(-1), gives (1). This works also when n=3: evaluation of quartics need not be injective for this construction. The lower bound forces all coefficients nonzero and the nullspace one-dimensional. This proves the complete distance statement.

In every odd distance-six case a minimum support has r=s=3: if one rank were 2, the inverse-line lemma and t=6 would force e<=4, so (n odd) e=3, which either puts us in the distance-five case or q=3 has too few points on a line. The only possible ranks are consequently 3 and 3. Six tensors have rank 5, since any five are independent. The inverse-image dimension bound from section 1 implies dim(UV)<=5.

For the zero-dual cases: n=1 has only one coordinate, and the scalar trace produces every constant. In the binary n=2,3 case the distinct cyclic rotations of each proper run of ones (q=2) give disjoint exponent orbits covering all nonzero exponents mod Q-1; together with the constant the code has dimension N. See the binary companion for details.

## 3. Prime n>=7: progression rigidity and enumeration

Suppose n is prime >=7 and q>=3. The linear Kneser theorem gives dim(UV)>=5: its multiplicative stabilizer is a subfield, and cannot be all K since dim(UV)<=5<n. Equality follows. Apply the linear Vosper theorem of Bachoc, Serra and Zemor (Theorems 2 and 3 in arXiv:1501.00602v2). Its hypotheses hold: the base field is finite, the extension degree is prime, both dimensions are at least 2, and dim(UV)=dim U+dim V-1=5<=n-2. It gives simultaneous progressions

    U=a span_F{1,z,z^2},   V=b span_F{1,z,z^2},

with z not in F. Write x_i=a f_i(z,1) and y_i=b g_i(z,1), homogeneous quadratics f_i,g_i. Their products satisfy f_i(z,1)g_i(z,1)=(ab)^(-1). Since n>=7, evaluation of quartics is injective, so all f_i g_i are the same quartic D. The six f_i are pairwise nonproportional degree-two divisors of D. A homogeneous quartic has at most six distinct projective quadratic divisors; six are possible only for a product of four distinct F-linear factors. To see the equality condition, factor in F[X,Y]. With four distinct linear factors there are six pairs. A repeated linear factor gives at most four choices (multiplicities 2,1,1 give four; 2,2 give three; 3,1 give two; 4 gives one). An irreducible quadratic leaves at most two linear factors or another quadratic and gives at most two choices. An irreducible factor of degree >=3 cannot be in a quadratic divisor and leaves at most one linear factor. Thus all six f_i must be the pair products. This also proves that the four linear factors are uniquely recovered from the six projective quadratics. The converse was proved in section 2.

To count U, consider all N(Q-q) pairs ([a],z) with z not in F. If a span(1,z,z^2)=a' span(1,z',z'^2), the three elements a'/a, a'z'/a, a'z'^2/a correspond to independent homogeneous quadratics A,B,C. Their relation B^2=AC holds formally by injectivity of degree-four evaluation. Unique factorization gives A=d L^2, B=d LM, C=d M^2, up to compatible scalar factors, with L,M coprime. Independence and homogeneity of degree two force L,M to be independent homogeneous linears and d constant. The same assertion follows including scalar factors by taking the squarefree factorization of A,C, with the constants carried in a'/a rather than requiring square roots in F. More explicitly write g=gcd(A,B,C), A=g A0 etc.; A0,C0 are coprime since any common irreducible factor divides B0. A0 and C0 are scalar times squares; the equality of leading scalar factors in B0 permits absorbing their ratio into M, yielding the same common scalar. Thus z'=M(z,1)/L(z,1), and [a']=[a L(z,1)^2]. Conversely each fractional linear transformation over F gives such a representation. Distinct elements of PGL(2,q) give different z' (otherwise a degree<=2 polynomial vanishes at z). The resulting number of representations per U is q(q^2-1). Changing the representation only permutes projective linear forms by the invertible linear substitution, so each U has exactly binom(q+1,4) different supports. U is recovered as their span. Multiplying by q-1 coefficients proves the stated A_6.

The representation count and its injectivity argument hold also for prime n=5 (quartic degree <5). In that case N(Q-q)/(q(q^2-1))=N(q^2+1) equals the Gaussian binomial [5 choose 3]_q, so **every** three-dimensional subspace is individually a progression. What fails at n=5 is the hypothesis dim(UV)<=n-2 of linear Vosper, so U,V need not have a *common* progression parameter.

## 4. Degree five: uniform intersection bound

Let n=5 and U,V be three-dimensional F-spaces. Over the algebraic closure, use the five field embeddings K tensor Fbar -> Fbar^5, with coordinates indexed by j=0,...,4. The image of U in projective space is parametrized by five linear forms l_j in three variables. Any three of these forms are independent. Indeed any triple of indices in Z/5Z is an arithmetic progression in some order: its ten triples are precisely the five centers times the two unoriented nonzero steps, without repetition. For a step d not zero modulo five, the automorphism sigma:x->x^(q^d) has fixed field F. Its generalized Moore determinant for three F-independent vectors is nonzero. For completeness the degree-r sigma-linear polynomial kernel dimension bound <=r follows by induction: choose a nonzero root a, substitute x=a y so the coefficients sum to zero, factor the resulting expression through sigma(y)-y by successive telescoping, and use that this latter map has one-dimensional kernel. A zero Moore determinant would give a nonzero sigma-linear expression of degree <=2 vanishing on a 3-space, contradicting the bound. Applying an initial Frobenius power proves the same for any arithmetic-progression triple. This proves the asserted independence. In particular the five lines l_j=0 in P^2 are distinct and no three concurrent.

The embedded V is cut out by two independent linear equations with coefficient matrix W of size 2 by 5. Every pair of columns of W is independent: otherwise there would be a nonzero vector supported on those two coordinates in V, contradicting independence of the remaining three embedding coordinates on V. In the torus (all l_j nonzero), inverse membership is exactly the vanishing of the two plane quartics

    H_k = sum_j W_(k,j) product_(i != j) l_i,  k=1,2.

There are ten base points P_ij=l_i=l_j=0, all distinct. At each, l_i,l_j are local coordinates and the other three factors are units. The linear parts of H_1,H_2 are a common nonzero multiple of W_(k,i) l_j+W_(k,j) l_i, independent because the two columns are independent. Thus each base point is a transverse intersection of multiplicity one, and no common component passes through it. The two quartics have no common curve component anywhere: on any coordinate line l_i=0, at least one quartic restricts to a nonzero multiple of product_(j != i) l_j. A common component cannot be that line; by projective Bezout it would meet the line at a point which must be among the base points, already excluded. Bezout for the quartics now gives total intersection degree 16; the ten base points leave at most six torus points, even geometrically. Every rational inverse intersection is in the torus (a nonzero field element has no zero conjugate). Hence the bound six holds uniformly. The four-factor construction attains it for q>=3.

If there are six projective inverse-intersection points in U,V, they are dependent by the dimension bound: dim(U tensor V)=9, and dim(UV)=5 by Kneser (or the same lower bound used in section 3), so the inverse image of F has dimension 5. Their ranks are both 3 by section 2, hence U,V are uniquely recovered, and every minimum support conversely gives such a pair. This proves the exact reduction to counting ordered plane pairs with six inverse points. It does not assert that every such pair has common progression.

Mattarei arXiv:1311.3644v2, Theorem 7 proof, already obtains a six-point upper bound for the irreducible cubic case in a more general setting; his treatment of reducible exceptional cases involves F_(q^2). The argument above is a direct degree-five, transverse-base-point proof. We do not claim priority for a general inverse-intersection upper bound; the new claims here concern the dual code classification, exact distance, counts and the exceptional degree-five census.

## 5. Reproducible degree-five census

The linked Python program enumerates the orbits of three-spaces under multiplication by K*. It uses prime q, finds an irreducible monic quintic by testing all monic factors of degrees 1,2, and uses base-q integer vector encoding. Each orbit has N different projective planes: its stabilizer in K* modulo F* is trivial since a non-base scalar preserving a nonzero space generates K (prime degree), which would force dimension 5. Exactly q^2+q+1 representatives in each orbit contain [1], obtained by dividing by each projective point of a chosen plane. Every plane containing [1] is enumerated by 2-dimensional RREFs in the 4-dimensional quotient. There are q^2+1 orbits, each checked.

For each representative U, take all triples of its inverse points. Each independent triple spans one V, keyed by its unique RREF. In a rank-three intersection every point belongs to an independent triple (extend the nonzero point to a basis), so the union per key is exactly that intersection. Every six-point intersection has rank three by the inverse-line lemma (a line of six inverse points would have inverse rank 5 in degree five). This covers all ordered pairs, with no double counting because both spans are determined by the six points. The total is multiplied by N to restore the orbit. Assertions check the universal bound and the exact totals below.

| q | plane orbits | six-point pairs across representatives | total minimum supports | common-progression supports |
|---:|---:|---:|---:|---:|
| 3 | 10 | 10 | 1210 | 1210 |
| 5 | 26 | 440 | 343640 | 304590 |
| 7 | 50 | 6400 | 17926400 | 9803500 |

Executed local command: python -u dual_q_census_agent36.py 3 5 7. All assertions passed. The program and proof give no general formula for degree five, and the general composite-degree six-word classification remains open here.

## References and scope

* Hou, Ozbudak and Zhou, arXiv:1406.1067v1, Q3.7 (problem dossier). The current proof is a quantitative companion, not an additional solution of the original.
* C. Bachoc, O. Serra and G. Zemor, "An analogue of Vosper's theorem for extension fields," [arXiv:1501.00602v2](https://arxiv.org/abs/1501.00602), Theorems 2,3. Used for prime n>=7 only.
* S. Mattarei, "A property of the inverse of a subspace of a finite field," [doi:10.1016/j.ffa.2014.05.002](https://doi.org/10.1016/j.ffa.2014.05.002).
* S. Mattarei, "Inversion and subspaces of a finite field," [arXiv:1311.3644v2](https://arxiv.org/abs/1311.3644), especially the proof of Theorem 7.

A targeted source search identifies the line-inversion and related six-point upper-bound results above, so those are treated as prior mathematics. The exact projective-dual statements are proposed new companions, pending a broader priority check and independent review. The binary n11 primal interval 448..489 and Q3.7 journal gate remain unchanged.
