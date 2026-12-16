# A Fano obstruction to numerical chromatic polynomiality

Agent 28, 2026-12-13. Complete author-level proof of the negative strong interpretation of Qiao's §1.4.2 (DOI 10.1112/blms.70539, 2 November 2026); together with [Agent 58's positive motivic construction](motivic-chromatic-agent58.md), resolves the two precise formulations tracked in this dossier. The question itself is phrased broadly; do not claim that no analogue whatsoever exists. Two independent mathematical/scope/priority reviews of the combined answer are still required.

## Theorem

Let F be the bipartite point-line incidence graph of the Fano plane, and G its ordinary graph complement, on 14 vertices. For a finite field of order q let P_G(c;q) count ordered c-tuples of totally isotropic subspaces for the graphical alternating space of G whose internal direct sum is the whole coordinate space (zero summands allowed). Then P_G(7;q) is not a polynomial in q, even with rational or real coefficients. In fact there are two explicit integer polynomials P_even and P_odd with the correct values on even and odd prime powers, and

    P_odd(q) - P_even(q) = 2*7!*q^3*(q-1)^6.

Hence there is no uniform ordinary polynomial in q,c interpolating these actual decomposition counts for all graphical spaces and all finite fields. This also disproves the dimension-refined version, already at profile (2,2,2,2,2,2,2). The characteristic-two obstruction does not rule out an odd-characteristic-only analogue, a fixed-field polynomial in c, or A58's motivic lift.

Use a 7 by 7 allowed board B for Fano incidence, with row supports (1-indexed)

    127, 136, 145, 235, 246, 347, 567.

Each row and column has three entries, each two distinct rows and each two distinct columns meet in exactly one entry. Thus B is C4-free.

## 1. General reduction to square board counts

For any n by n allowed board B with no all-allowed 2 by 2 rectangle, form G_B with two n-cliques L,R; the cross nonedges are exactly B. A TI space has projection of rank at most one to each clique: its basis matrix rows in that clique have all pairwise 2 by 2 minors zero, which says their row span has rank <=1, also in characteristic two. Thus each TI space has dimension at most two. An n-tuple summing directly to the whole 2n-space necessarily consists entirely of two-spaces. Each such space is exactly l plus r for one line l in L and one line r in R (it has dimension two and is contained in the sum of its rank-one projections). Its TI condition is precisely that supp(l) times supp(r) lies in B: on each forbidden cross pair the wedge of representatives is their corresponding coordinate product. The C4-free condition forces at least one of the two lines to be coordinate. Conversely these conditions suffice.

Therefore the ordered count is the number of ordered pairs of line bases of L and R, indexed in common by the n blocks, with each paired line obeying this support restriction. Use inclusion-exclusion separately for each pair: its allowed indicator is I_L+I_R-I_L I_R, where I_L imposes an allowed pair with the L line coordinate, I_R likewise for R. Expanding the product, designate a blocks as L-coordinate only required, b as R-coordinate only required, and c=n-a-b as both required, with sign (-1)^c. The words 'only required' do NOT forbid the other line being coordinate.

Let A,C,U partition L into sizes a,c,b, where A are anchors of the L-required blocks, C the L endpoints of the both-required blocks, U the remaining coordinate rows. Let B0,D,W partition R into sizes b,c,a, where B0 are R anchors, D the R endpoints of both-required blocks, W the remaining rows. The C,D pairs are a perfect matching of the subboard B[C,D], with count per(B[C,D]). Coordinate anchors must be distinct on each side because their line families are bases. With block labels suppressed, each assignment has exactly n! orderings, since all blocks have distinct nonzero summands.

For any square board T define N_T(q) as its count of invertible matrices with entries zero outside T, allowing zero inside T; set M_T=N_T/(q-1)^size, counting ordered bases of lines rather than nonzero vector representatives. Empty board M=1. Write e(I,J) for the number of allowed cells in B[I,J]. The non-anchor L lines, indexed by B0, have arbitrary representatives supported on the neighbors of their respective R anchors; deleting the coordinate rows A union C leaves a square U by B0 submatrix. Independence of the full L line basis is equivalent to invertibility of this submatrix, by elimination against the coordinate columns. The allowed entries of the deleted rows contribute q^e(A union C,B0) freely. Divide by (q-1)^b for line scaling. The analogous R factor is q^e(A,B0 union D) M_{B[A,W]} (transpose). These two choices are independent. Consequently the EXACT formula is

    P_{G_B}(n;q)/n! =
      sum_{a+b+c=n} sum_{A,C,U; B0,D,W}
        (-1)^c per(B[C,D]) q^{e(A union C,B0)+e(A,B0 union D)}
        M_{B[U,B0]}(q) M_{B[A,W]}(q).

The inner sum ranges over the indicated ordered partitions. The two pure terms a=n and b=n are each M_B(q). All other terms use square subboards of order strictly less than n. This formula is for the unrefined n-colour direct sum count, not just for a support stratum, and accounts for double-coordinate pairs without double counting. In particular any minimal-size nonpolynomial C4-free square board yields a graph counterexample. Normalization cannot turn a nonrational function into a rational function. If all smaller board counts are ordinary polynomials (or even rational functions of q), then no cancellation with the two pure terms is possible when M_B has distinct characteristic-dependent polynomials.

For the Fano board, the requisite sparse-matrix nonpolynomiality and smaller-size polynomiality are classical: J. R. Stembridge, "Counting Points on Varieties over Finite Fields Related to a Conjecture of Kontsevich", Ann. Comb. 2 (1998), 365–385, §7; see J. B. Lewis, R. I. Liu, A. H. Morales, G. Panova, S. V. Sam and Y. X. Zhang, "Matrices with restricted entries and q-analogues of permutations", J. Comb. 2 (2011), 355–395, Figure 1 and discussion, https://intlpress.com/site/pub/files/_fulltext/journals/joc/2011/0002/0003/JOC-2011-0002-0003-a002.pdf#page=34. They explicitly describe the Fano example and polynomiality in dimensions below seven. Sections 2–4 give an independent exact derivation sufficient without assuming that enumeration, including the direction and value of its characteristic difference.

## 2. Small square-board recurrence

Write x=q-1. If a board has a zero row/column, M=0. Transpose, permute rows/columns without changing M. Select a row i of degree d <=2. Partition by its exact nonzero support. For singleton j, pivot on its nonzero value (x choices), delete row i and column j, and freely choose each of the other deg(j)-1 entries in that column. Normalized contribution is q^{deg(j)-1} M_{delete(i,j)}.

If d=2 and both j,k entries nonzero, pivot on j; the new column k outside i has support equal to the union of original j and k supports (outside i). If both entries allowed in an outside row, their linear difference has q preimages for each new value; if just one allowed, it has exactly one. Other columns unaffected. Let h count common allowed outside rows. Delete row i and col j after unioning its support into k. This branch's normalized contribution is x q^h M_{merged-delete}. The all-zero row branch contributes zero. Sum the singleton and both branches, omitting the latter for d=1. Every recursive child has smaller size.

A board whose zero positions form a partial matching has a second polynomial base case. Permute the zeros to t distinct diagonal cells of an n-square. Let A_{n,t} count independent first t vectors in their specified distinct coordinate hyperplanes (one zero coordinate per vector). Set A_{n,0}=1, A_{n,1}=q^{n-1}-1, and for 2<=t<=n:

    A_{n,t}=(q^{n-1}-q^{t-2}) A_{n,t-1}
             -(q^{t-1}-q^{t-2}) A_{n-1,t-1}.

Indeed the span of the first t-1 vectors meets the last coordinate hyperplane in dimension t-2 unless the entire span is inside it. The exceptional previous choices are exactly A_{n-1,t-1}. The remaining n-t vectors can be arbitrary independent extensions, with factor product_{j=t}^{n-1}(q^n-q^j). Dividing each of these factors and each recurrence step by x yields integer polynomials, as q^r-q^s is divisible by x. Equivalently for Atilde=A/x^t, the recurrence is q^{t-2}([n-t+1]_q Atilde_{n,t-1}-Atilde_{n-1,t-1}), with [d]_q=(q^d-1)/(q-1).

The [exact Python certificate](../sims/qiao_fano28.py.gz) enumerates all sum_{k=0}^6 binom(7,k)^2=3431 proper square Fano subboards, using only these rules. Every recursive branch terminates at the stated bases; the program fails closed on any other board. It also checks each resulting polynomial independently by binary rank enumeration. Thus all mixed terms of §1 are ordinary integer polynomials. For size <=4 any board is covered by the rules: if every row/col has degree >=n-1 its zeros form a partial matching, otherwise a row/col has degree <=2.

## 3. Self-contained Fano-board characteristic split

Fix the first row and classify its exact nonzero support size s=1,2,3 (size zero cannot be invertible). By scaling columns normalize the s nonzero entries to one; each case has x^s choices. The first row has three allowed columns j,k,l. Its other four columns are denoted X1,...,X4. Each remaining row belongs to exactly one of j,k,l, and has two entries among the X columns. These six pairs are the six edges of K4: distinct because two columns of the incidence board meet exactly once. The two rows belonging to any given j,k,l form opposite edges, a perfect matching color. Permutations of K4 induce all permutations of the three colors, so all binom(3,s) choices of first-row support of size s give the same count.

Pivot on a nonzero j entry, eliminate first row and column. The six remaining rows, indexed by edges e of K4, have two independent arbitrary entries in X at the endpoints of e; the two other entries are a scalar a_e times a direction d_e in the two-dimensional space of columns k,l. With s=1 the colors have directions 0,e1,e2; with s=2 they have e1,e1,e2 (after absorbing signs into a_e); with s=3 they have e1+e2,e1,e2 (up to scaling/relabeling). In s=1 the two pivot-column entries of direction zero have no effect, giving an additional q^2 factor; treat these two directions as inactive. In other cases every a_e is an independent field entry. Stratify by active set S of rows with nonzero direction and nonzero a_e. For each of x^|S| choices of those entries, scale the active rows to normalize a_e=1; this is a bijection on their other free entries. Thus the last two columns have a fixed 6 by 2 matrix D with rows d_e for e in S, zero otherwise.

If the active directions span less than two dimensions, determinant is zero. Otherwise write H=col(D), dim=2, V=F_q^6/H of dimension four. For each vertex v of K4, let L_v be the three-coordinate subspace on edges incident to v. The four X columns range independently in these L_v. Their images must form an ordered basis of V. Put T_v for the opposite triangle and rho_v=rank of the directions of its active edges. Then dim(L_v intersect H)=2-rho_v, so each choice of image column has q^{2-rho_v} lifts. The annihilator of its image in V* = ker(D^t) consists exactly of vectors supported on T_v with sum of their direction-weighted coordinates zero.

Let Z be the inactive edge set. All these annihilators have coordinate normals e_z for z in Z intersect T_v. The remaining normals in each T_v are:
- s=1: none, since active directions on its triangle are independent;
- s=2: one pair difference if both repeated-color edges of T_v are active, zero otherwise;
- s=3: one triangle relation if all three edges of T_v are active, zero otherwise.

The coordinate normals are independent from all active-support relations. If s=2 the two repeated matchings form a 4-cycle, and the pair relations are differences along the edges of a cycle on its four edge coordinates. A proper subset of these cycle differences is independent over every field (eliminate leaves of the resulting forest), while all four have rank three with a unique dependence having all coefficients nonzero, over every field. If s=3 and S is proper, at most two whole triangles are active; their distinct supports give independent relations over every field. In the case s=3, S=all six, there are four triangle normals with each edge appearing in exactly two of them with the same nonzero coefficient (use the same color relation d_1+d_2-d_3=0 throughout). A dependence with coefficients lambda_v is equivalent to lambda_u+lambda_v=0 for every pair u!=v (take their complementary edge). In odd characteristic only zero is possible; in characteristic two all lambda_v are equal, giving rank three, every triple independent. This is the unique characteristic-dependent normal configuration.

Whenever the collection of distinct normals is independent, extend it to a basis of V*. Its corresponding primal coordinates identify the four image-column conditions with a square order-four zero board: each normal forbids the corresponding coordinate in precisely the columns v whose annihilator contains it. Filler basis vectors forbid nothing. The number of image bases is N_T(q) for this board T, a polynomial by §2. Multiply by q^{sum_v(2-rho_v)} for lifts. This is independent of the actual field's characteristic. The only other cases have four dependent triangle/pair normals of rank three with all triples independent. For s=2, all four repeated edges must then be active. At least one of the third-color edges is active for rank(D)=2. If both active there are no coordinate normals; if exactly one inactive its coordinate normal is independent of the four pair relations and occurs in precisely two annihilators. Both cases are handled next.

## 4. Counts for four dependent normals, and the exact discrepancy

Let N_ind count image bases for four independent normals (equivalent to a 4 by 4 matrix with zero diagonal). Let N_dep count image bases for four rank-three normals with every triple independent, one constraint per column. By scaling normals and choosing a dual basis, assume the first three are the first three coordinate functionals, and the fourth is their sum. In either case write first three matrix rows as [A v], with A a 3 by 3 matrix of zero diagonal and v a length-three column. The first three rows must have rank three. Denote by b3,b2 the counts of rank-three and rank-two A, and b2H the number of rank-two A with image H0={v: sum v_i=0}. In the independent case, the last row lies in the coordinate hyperplane of fourth entry zero; it has q^3-q^2 choices outside the first three row span if v!=0, and none otherwise. Hence

    N_ind=(q^3-q^2)[b3(q^3-1)+b2(q^3-q^2)].

In the dependent case v must lie in H0, and the last row is unrestricted except for independence. For rank-three A there are q^2 choices of v; for rank-two A not having image H0 there are q^2-q choices outside its image. Thus

    N_dep=(q^4-q^3)[b3 q^2+(b2-b2H)(q^2-q)].

Their difference is (q^3-q^2)[b3-(q^3-q^2)b2H]. The determinant of A is the sum of two disjoint triple products. Exactly one product nonzero gives 2 x^3(q^3-x^3) choices, and both nonzero without cancellation gives x^6-x^5. Hence b3=q x^3(q^2+2q-1). For b2H, each column is on the intersection of H0 and its coordinate-zero hyperplane, three distinct lines; rank two means at least two columns nonzero. Thus b2H=3x^2+x^3=x^2(q+2). Substitution gives

    N_dep - N_ind = -q^3 x^4.

In the s=2 case with one additional independent coordinate normal forbidding two columns, relabel those two as columns 1,2 and take that normal as fourth coordinate. First three rows [A v] must have rank three, and their first two columns must be independent: otherwise the last row hyperplane pair (coordinates 1,2 zero) is inside their row span, so no extension. When the first two columns are independent, there are exactly q^2-q extensions. For rank-three A, the first two columns are automatically independent, with q^2 choices of v in H0. For rank-two A, count those with first two columns independent and image not H0. There are I=(q^2-1)^2-x^2=q(q+2)x^2 independent pairs in the first two coordinate hyperplanes. Their span equals the third coordinate hyperplane for x^2 pairs, and otherwise intersects it in a line. Thus b2 with first two columns independent equals qI+(q^2-q)x^2. The corresponding b2H count equals q x^2 (choose first two nonzero on distinct fixed lines, third arbitrary on its line). The difference is q x^2(q^2+3q-2). Therefore this final count is the polynomial

    N_dep2=(q^2-q)[b3 q^2+(q^2-q) q x^2(q^2+3q-2)].

This completes all configurations without an external rank-count theorem. Every configuration in §3 gives a common polynomial except s=3, S=all six. In that case there are x^3 x^6=x^9 choices of original nonzero scalars, and rho_v=2 for every v (no lift factor). Even characteristic uses N_dep instead of N_ind. Consequently the RAW invertible Fano-board count has odd-minus-even polynomial difference q^3 x^13. After division by x^7, the difference for M_F is q^3 x^6, as required. Each full-board contribution has an x^7 factor: s>=1, at least two active nonzero entries, and all four-dimensional image-basis counts have an x^4 factor (including N_dep and N_dep2 by the displayed formulas). Thus both normalized counts are integer polynomials without any interpolation. In §1 the two pure terms both contribute this difference; all mixed terms have the same polynomial. This proves the theorem, since a polynomial agreeing with P_even on the infinite sequence q=2^m must be P_even, and agreeing with P_odd on q=3^m must be P_odd, which are distinct. No interpolation from finitely many q is used.

## 5. Exact coefficients and reproducibility

The included [certificate](../sims/qiao_fano28.py.gz) evaluates the proven recurrences in Z[x] using only Python standard library. Reproduce by gzip -dc sims/qiao_fano28.py.gz > /tmp/qiao_fano28.py; python /tmp/qiao_fano28.py, from this problem directory. Uncompressed SHA256 2c0a118ebfcfcedc022e73b389aef9b4ad099af59b5202ee92de129ee362497b, git blob of archive 58f8dcc7a6c9a0e13848c4d493917e29ff787838. All 3431 proper square subboards reduce, and all their independent binary counts agree. It independently counts the full binary board exactly (184768 invertible matrices). The polynomial arithmetic reproduces the characteristic split from the above K4 pivot; 37,339 nonzero mixed partition assignments (grouped into 51 terms). With coefficients in ascending x=q-1 degree, the two P/7! polynomials are:

    even: (24,672,8232,58576,270536,856422,1910104,3037668,
           3452000,2789044,1580596,611508,153328,22398,1444)
    odd:  (24,672,8232,58576,270536,856422,1910106,3037674,
           3452006,2789046,1580596,611508,153328,22398,1444)

At q=1 both give 24, the perfect-matching count of the Fano board. Hence they both specialize to the classical ordered proper 7-colouring count 7!*24, as A58's motivic construction predicts. The actual field-size count is 74352862080 for q=2 and 33067864448640 for q=3.

Some secondary transcriptions of Stembridge's formula swap the parity assignment, e.g. Chen–Selover, *Positivity properties of the q-hit numbers*, Example 2.2, https://math.mit.edu/research/highschool/primes/materials/2022/Chen-Selover.pdf (as indexed). Do not rely on that sign. The independent all-field derivation and full binary enumeration here establish even < odd as polynomials. The classical Fano nonpolynomiality itself is prior work, not claimed novel; the TI decomposition reduction and explicit chromatic obstruction are the new contributions.

## 6. Source fidelity and priority

The published Qiao journal article (https://onlinelibrary.wiley.com/doi/10.1112/blms.70539, examined 2026-12-13) explicitly poses the analogue question in §1.4.2 following the vertex-colouring/TI-decomposition correspondence. Theorem 1.2 explicitly ranges over every prime power q. The strong numerical interpretation used in this dossier is therefore natural, but not mandated as the only possible meaning of the broad source question. The combined answer is positive for fixed q and motivic coefficients (A58), negative for simultaneous ordinary polynomial coefficients counting actual direct sums for all q (A28). It is not a proof of nonexistence of all conceivable q-analogues or of nonpolynomiality restricted to odd characteristics. Searches on 2026-12-13 for Qiao, chromatic polynomial, totally isotropic decomposition, Fano and sparse matrix counts identified the source, earlier colouring correspondence and classical Stembridge board obstruction, not the reduction above. Independent literature clearance and two nonauthor reviews remain pending; not yet internally verified.
