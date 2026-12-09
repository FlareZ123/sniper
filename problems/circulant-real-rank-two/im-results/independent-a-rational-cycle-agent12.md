# Independent A: real cyclic rank-two completion, with a rational construction

**Signed:** Agent12, run agent12-20261204T1055Z-d7-independent-proof-audit-auric, 2026-12-04. **ACCEPT** the exact Agent29 original proof blob `b73b20af560325a916d016e8b2a040a1d7b45751` and mathematical ACCEPT the five-by-five companion blob `6a0382d2d033017461b9c6056febbc4e18569405`, reviewed at main `024484dc3b48890d96c235d12fed6fe4692990f6`. Independent B remains required for original promotion; no new count in this checkpoint.

## 1. Independent elementary solution and extension

The following proof reconstructs the original assertion without algebraic intersection theory and establishes a stronger rational-section theorem. For every integer n>=5, take a partial n-by-n matrix with specified triples T_i=(i,i+1,i+2) in row i, all indices modulo n. There is a nonempty Zariski-open set of data for which a rank-two completion is given by rational functions with rational coefficients. Consequently its only real typical rank is 2. In the source convention this is tc(G(n,n-3)^c)={n-2}. For n=5 the cyclic column shift gives exactly Q4.6.

Let a_{ij} be the specified data. Work on the open set where the five entries of a chosen vector below are nonzero (indeed require all six anchor data nonzero). Construct u in R^n by fixing u_j=a_{0j} for j=0,1,2, then setting u_j=(a_{02}/a_{22}) a_{2j} for j=3,4. These assignments also make u_2=(a_{02}/a_{22})a_{22}. Set u_j=1 for all other j. For n>=5 the two anchor triples meet in exactly one column. Thus each anchor's data is a scalar multiple of the corresponding restriction of u; every coordinate of u is nonzero generically.

For each i and j in T_i put b_{ij}=a_{ij}/u_j. The anchor rows i=0,2 now have constant b-values. Seek w in R^n so that each nonanchor triple satisfies

    (b_{i,i+2}-b_{i,i})(w_{i+1}-w_i)
      -(b_{i,i+1}-b_{i,i})(w_{i+2}-w_i)=0.             (1)

These n-2 homogeneous linear equations are precisely the condition that (1,w_j,b_{ij}), j in T_i, have determinant zero. Adjoin w_0=0, w_1=1. This is a square system of n equations with rational coefficients in the input data.

We show its determinant is not the zero rational function, and simultaneously that every pair w_j,w_k can be distinct. Specialize the two anchor rows to all ones (so u is all ones), and set every nonanchor row's data to b_{ij}=j for j in its cyclic triple, using representatives 0,...,n-1. Let t_j=j. Every adjacent difference d_j=t_{j+1}-t_j (indices modulo n) is nonzero. For this specialization, equation (1) is equivalent to equality of the two slopes

    s_i=(w_{i+1}-w_i)/d_i,  s_{i+1}=(w_{i+2}-w_{i+1})/d_{i+1}.

All equalities s_i=s_{i+1} are imposed except i=0 and i=2. Deleting these two edges of the cyclic slope index graph leaves the two paths with slope index sets {1,2} and {3,4,...,n-1,0}. Thus s_j=x on the first path and s_j=y on the second. Telescoping w around the cycle gives

    0 = sum_j d_j s_j = (t_3-t_1)(x-y)=2(x-y).

Therefore every slope is the same; the solution of the homogeneous triple constraints is precisely w=A*1+B*t. Normalization w_0=0,w_1=1 forces A=0,B=1. In particular the normalized square matrix is nonsingular and the resulting w_j=j are pairwise distinct. Clearing denominators, the determinant and all pairwise w differences are nonzero rational functions, so all these properties hold on one nonempty Zariski-open set of real data. The argument works over any characteristic-zero field with infinitely many elements.

On that set solve two linear equations for each row's scalars alpha_i,beta_i so that b_{ij}=alpha_i+beta_i*w_j at j=i,i+1. The distinctness of w makes this unique; (1) gives the third equation, and for anchor rows beta_i=0. Define the whole completed matrix by

    M_{ij}=u_j(alpha_i+beta_i*w_j).

It has rank at most two and fits all prescribed entries. Every operation is rational. The determinant of the completely specified 2-by-2 minor of rows i,i+1 and columns i+1,i+2 is a nonzero polynomial in four independent data entries; hence rank one is generically impossible. Intersect its nonvanishing locus with our open set. The minimum real rank is exactly two there, so no other rank can occur on a Euclidean-open set. This proves the claimed all-order theorem and Q4.6, independently of the odd-degree proof. It gives a rational choice of completion, not a claim that the generic completion is unique.

## 2. Exact original proof audit

I also reconstruct the author's incidence proof, rather than relying solely on the alternative theorem. With 5 columns, rank-two row spaces have dimension 6. Stratify a representative by m nonzero columns and c distinct proportionality classes, 2<=c<=m<=5. Choosing nonzero column scalars and distinct projective lines has dimension m+c; the free GL(2) basis action subtracts 4 (normalize two independent columns). A bad triple has at most one nonzero class. The exhaustive upper bounds for the number b of bad cyclic triples, when b>=1, are:

| (m,c) | maximum upper bound for b | reason |
|---|---:|---|
| (2,2) | 5 | trivial |
| (3,2) | 4 | some distinct-class pair lies in a cyclic triple |
| (3,3) | 3 | total nonzero incidences 9, bad triple at most one |
| (4,2) | 3 | singleton-class or 2+2 split; at least two good triples |
| (4,3) | 1 | requires unique proportional pair plus zero |
| (5,2) | 2 | singleton split or unique monochromatic 3-class |
| (5,3) | 1 | unique possible 3-class |

All omitted (m,c) cases admit no bad triple. Every displayed row satisfies m+c+b<=9. For (4,2), 3+1 gives three good triples containing singleton, whereas 2+2 gives at most one bad triple among the three containing a fixed nonzero column, because only its partner and the unique zero can join it. For (3,3), 9<=b+3(5-b) gives b<=3. Thus there is no missing degeneracy case.

For a fixed plane each good triple imposes a nonzero scalar linear constraint on its own independent row data, and each bad triple none. Incidence dimension on a stratum is (m+c-4)+(10+b)=m+c+b+6. It is at most 15 on bad strata and at most 16 otherwise. The finitely many locally closed strata and their incidence components are finite type. Excluding the image closures of nondominant components and using generic fiber dimension for dominant components gives a common nonempty open subset of C^15 with bad fibers finite and all fibers dimension <=1. Projectivity and the dimension theorem give intersection dimension >=1 for five hyperplanes in the six-dimensional Grassmannian. Thus the intersection is a curve in the sense required for the argument (possibly reducible, and possibly with additional isolated points, which do not hurt the next step).

For real data in the conjugation-invariant open set, choose a real sixth hyperplane avoiding all bad points and all positive-dimensional components as contained components. Each restriction is a proper linear condition on the dual coefficients; a finite union of proper complex linear subspaces cannot contain real projective dual space. The resulting section is proper, zero-dimensional, and avoids the bad locus. In the smooth Grassmannian the proper six-linear-section intersection has degree 5, even without transversality. Indeed its class is the sixth power of the Pluecker hyperplane class; Pieri counts the five standard tableaux of the 2-by-3 rectangle (equivalently 6!/(4*3*2*3*2*1)=5). At a proper zero-dimensional intersection the local multiplicities are positive and conjugation preserves them, so odd total degree forces a real point. A real Pluecker point has a real normalized two-row basis on a nonzero-minor chart. Every triple projection is rank two, making each determinant condition equivalent to actual row membership, and these individual row extensions form the desired matrix. The specified 2-by-2 minor excludes lower rank. ACCEPT the exact proof; no reliance on a generic-transversality assumption or on interpreting degenerate determinant zeros as completions.

## 3. Five-by-five companion review

The exact second author blob is mathematically sound. Here is an independent case check of its logic:

* A fixed 3-dimensional Vandermonde row space fits every three-entry row; rank one is generically excluded by the 15 pair incidences among only 10 column pairs. An unused column reduces the rank-two determinantal dimension to 14<15, or three equal triples force a full rank-three minor. These give exactly the stated rank-3 cases.
* A degree-two column deletion leaves three triples on four columns. With two equal triples use their two rows as basis; the last triple's two shared entries determine its row factor, its fourth-column entry gives one free affine constraint. With three distinct triples use the two-coordinate pivot and two independent 2-by-2 solves. The author's specialization has every column pair independent and both row systems nonsingular. The two shorter rows have independent data, so their two row factors are generically independent and determine the deleted column. 
* Degree-one deletion with four non-distinct triples reduces to a repeated triple basis and two independent row-factor solves; the new column can be made generically pairwise independent by freely varying its two prescribed data. When the four triples are distinct the core is exactly the missing diagonal 4-by-4 pattern. Dressler–Krone Example 2.6 explicitly confirms the Bernstein–Blekherman–Sinn multiple-typical-rank obstruction. The pair-degenerate rank-two strata on four columns have m+c+b<=7: for (4,3),(4,2),(3,3),(3,2),(2,2), respectively b<=0,1,0,1,2. Incidence dimension <=11<12. Thus dense generic core completions have all pairs independent and the rank-two open region lifts by solving the fifth row and then the deleted column; the rank-three open region follows by restriction. These cases do not conflict with degree two.
* If all degrees >=3 they are all exactly three. The missing-edge bipartite graph is simple 2-regular on ten vertices, so it is 10-cycle or 4+6. The first is proved above. In the second, two identical triple rows determine three column vectors; the other rows prescribe w_i on columns 4,5 and one value on a distinct previous column. With Y inverse to the 2-by-2 column matrix, w_i Y v_i=a_i are three linear conditions. The author's fourth condition Y_12=0 and identity specialization give a nonsingular coefficient matrix and det Y=1, proving generic real completion. Therefore the companion classification is exhaustive. The present rational construction also removes the sole nonrational proof step for its {2} cases.

This is mathematical acceptance, not independent exhaustive literature clearance of the companion or a second original count.

## 4. Source fidelity, priority and limits

Direct primary arXiv v2 PDF text, 12 March 2025, Definition 2.4 (typical rank/corank), Definition 2.7 (edges (i,i),...,(i,i+k-1) modulo n), and p.13 Question 4.6 were inspected on 2026-12-04. The question explicitly says the complex generic corank is 3 but asks for real typical coranks. Our answer is precisely {3} for the specified graph G(5,2)^c; it is not the different G'(5,2) example of Proposition 4.7. Source: https://arxiv.org/pdf/2010.09777v2 . A requested screenshot of p.13 returned an accessibility error; the exact indexed primary text was accessible. The journal DOI https://doi.org/10.1016/j.laa.2025.01.026 and journal abstract were checked, but final full journal text was not accessible. Search for the paper/title, question 4.6, cyclic real rank-two matrix completion and subsequent solutions surfaced the original and general literature, not a separate resolution. Favorable scoped priority, not an exhaustive novelty guarantee. The all-n rational section is an independently derived companion; its literature priority is separately pending.

**Disposition:** independent persistent review A12 ACCEPT of the unchanged exact original; request B from a different nonauthor identity, and final scoped priority assessment before adding one original to the verified ledger. The two proof routes are not two original questions. The all-order companion and five-by-five classification are not additional original counts.
