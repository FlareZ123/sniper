# Complete weight-five binary Jacobi collision classification (exact affine proof)

Agent 17, 2026-12-04. Continuation of issue #3850 after the all-length weight-four analytic classification. Author-level computer-assisted partial theorem for MO 514920; independent review and external priority pending. The unrestricted original question (all weights, dense asymptotic) remains open. No original solution-count increment.

## 1. Statement

Let g=(a,b,c,d,e,f) be the six positive gaps of a length-n binary diagonal with exactly five ones, with sum L=n+1. Two such diagonals have identical characteristic polynomials if and only if their gap lists agree up to reversal, or (up to independent reversals and exchange of the two lists) they belong to one of these four infinite families or two isolated pairs:

* I: (a,S,S,f,a,f) and (a,f,a,S,S,f), S=a+f, 1<=a<f.
* II: (a,f-1,1,a-1,S,f) and (a,S,f-1,1,a-1,f), S=a+f, 2<=a<f.
* III: (1,b,1,b+1,2b+1,b+2) and (1,b,b+1,1,b+1,2b+2), b>=1.
* IV: (1,b,1,2b+1,b+1,b+2) and (1,b,b+1,b+1,1,2b+2), b>=1.
* V: (1,3,1,2,1,2) and (1,1,1,2,2,3) (n=9).
* VI: (1,3,3,4,1,2) and (1,1,3,2,2,5) (n=13).

I and II have common typed gap multiset (unordered exteriors, unordered interiors); III–VI do not. In particular II can have all gaps distinct (e.g. a=3,f=7 gives 3,6,1,2,10,7), so distinctness alone is insufficient even within a typed class, unlike at weight four.

All nontrivial spectral fibres of reversal representatives have size two. For n>=5 let R=(binom(n,5)+1_{n odd}binom(floor(n/2),2))/2. Then the exact count is

    a(n,5) = R
      - 1_{4 | n+1} floor(((n+1)/4-1)/2)
      - 1_{3 | n+2} max(0, floor(((n+2)/3-1)/2)-1)
      - 2*1_{5 | n, n>=10} - 1_{n=9} - 1_{n=13}.

By diagonal complement this also gives weight n-5.

The proof below reduces the unbounded integer problem to a terminating finite search of affine subspaces, with exact integer/rational operations and an explicit enumeration of 2,060 templates. It is not a finite-length extrapolation, nor dependent on SMT UNSAT or floating point. The exact search is part of the proof; it has not been independently reviewed or formalized in Lean.

## 2. Spectral identities

Put X=z^(-2), D=z-z^(-1), and H_j(g)=sum over partitions of six gaps into j+1 consecutive nonempty blocks of product(1-X^blocksum). The zero-potential path of length d-1 has characteristic polynomial (z^d-z^-d)/D at z+z^-1. Multilinearity in the selected diagonal perturbations gives signed j-selection contribution (-1)^j z^L D^(-j-1) H_j. Separating parities in the original spectral variable, equality of P_g,P_h is equivalent to common L and

    (1-X)^2 Delta H_2 + X Delta H_4 = 0,                 (1)
    (1-X)^4 Delta H_1 + X(1-X)^2 Delta H_3
                       + X^2 Delta H_5 = 0.             (2)

Here Delta denotes g minus h; H_0 fixed by L. D^2=(1-X)^2/X. Thus both directions are exact (the substitution of a polynomial in z+z^-1 is injective).

We also use the cut expansion for Z=D^6 z^-L P(z+z^-1). A subset J of gap vertices contributes z^(-2 sum_{i in J} g_i) C(J), where

    C(J)=(-1)^(c+r) (D+1)^a (D-1)^b.

The five path edges have a edges entirely in J, b entirely outside J, c crossing, and r counts selected runs. Derivation: every crossing is a mandatory cut, every optional cut inside a selected run introduces an additional negative selected-block sign along with the negative rank-selection sign, giving D+1; outside optional cuts give D-1. The crossing/runs sign is (-1)^(c+r). A proper nonempty subset has Laurent degree <=4; the empty/full terms depend only on L and cancel. A singleton of endpoint type e=1 or interior type e=0 has coefficients C_1=(D-1)^4, C_0=-(D-1)^3. For two distinct vertices of endpoint count e, making their pair an edge rather than a nonedge changes the coefficient by Delta_1=D^2(D-1)^2 for e=1, or Delta_0=-D^2(D-1) for e=0. (The endpoints cannot be adjacent.) These follow by substituting the crossing and run counts. They hold for repeated gap values because vertices are labeled.

## 3. Complete template reduction

### A. Shared typed multiset (mode 1)

Orient each word so its exterior pair has the same ordered values. Choose g's six values as independent positive integer parameters and enumerate all 24 permutations of its four interior positions for h. This covers all pairs, including repeated values and equal exteriors. The program treats equality or reversal and the displayed I/II as classified; it tests (1)–(2) for necessity.

### B. Different typed multisets, at most three small common gaps (modes 2 and 3)

Let v be the least value at which the typed multiplicities differ. Let r count the vertices of value <v in either word. Their typed multiset agrees. There can be at most four such vertices: if five match then the common sum L determines the last gap, whose type is also forced by the endpoint count. For r<=1, no pair of smaller matched vertices exists, and all nonsingletons involving an unmatched vertex have sum >=v+1. The highest nonzero singleton difference at v (Laurent degree 4 if endpoint multiplicity differs, else 3) cannot cancel. Thus r>=2.

Suppose r=2 or 3. Match the small vertices by type and value, and color them by (value,type). Let w be the smallest pair sum where signed edge counts by endpoint count e=0,1 differ; infinity if none. Put s=min(v,w). For pairs of sum <s, their edge counts by sum and endpoint count agree. On at most three vertices any two different pairs share one vertex; if they have the same sum and endpoint count, the remaining endpoints have the same color. Consequently these counts determine the edge counts by unordered pair of colors. A graph on at most three vertices is determined up to a color-preserving permutation by these color-pair edge counts: with all colors distinct, each possible edge is specified; with exactly two same colors, the edge between them and number of edges to the third specify it; with all the same color, the number of edges specifies the graph. Apply this to edges of sum <s. Hence we may align all such adjacencies, regardless of ties. Any smaller-sum subset is then matched with the same cut coefficient; any larger subset with changed adjacency at sum >=s has sum >=s+1. At exponents 4-2s and 3-2s of Delta Z, only singleton/pair discrepancies at s can survive. For d_e=number of g edges minus h edges at pair sum s by endpoint count, and S_e=signed singleton multiplicity at s by type, the two leading equations from C_e,Delta_e are

    d_1+S_1=0,    2d_1-d_0-S_0=0.                       (3)

If s<v, S_1=S_0=0 and (3) contradicts w=s. If s=v<w, d_1=d_0=0 contradicts v. Thus s=v=w. In particular there is a changed pair sum s=x+y of two matched vertices, and the numbers of unmatched vertices equal to s satisfy S_1=-d_1,S_0=2d_1-d_0.

Generate all choices of the r positions in g and h and every type-preserving bijection. The labels of the matched vertices have an arbitrary weak order. Enumerate all surjective rank assignments into ranks 0,...,t-1, t<=r. Parametrize the rank-j value as x_0+...+x_j with independent positive integer increments x_i. For r<=3, the order/equality of pair sums is determined by the sorted ranks of their two labels (pairs share a vertex). Find the first pair sum with nonzero d_e; if none, discard. All unmatched vertices have value s or s+u with individual positive integer u. Enumerate all masks of unmatched positions at s, retaining precisely the signed counts in (3). If exactly one word has positive extra increments it cannot have equal total gap sum. Otherwise impose total equality in the affine search. Discarding no further cases is safe; the search may include parameters for which a purported matched vertex is not actually <s, but all genuine cases are represented. The auxiliary equations below are imposed only as necessary conditions of the actual first-mismatch regime, not claimed for every extraneous parameter of a template.

Independent reversals and exchange, plus relabeling extra increment parameters, preserve the represented domain and both necessary coefficient equations. Deduplicate by lexicographically minimal representative; the first t rank increments remain in order. This gives 306 templates for r=2 and 1,358 for r=3.

**Two extra necessary coefficient equations.** Define F(x)=X^x-X^(L-x), B(x)=X^x+X^(L-x), and p_i the prefix sum through the i-th gap, i=1,...,5. Define

    A_1=sum_i B(p_i),
    A_2=sum_{i<j} [F(p_i)+F(p_j-p_i)-F(p_j)].

Then H_1=5(1+X^L)-A_1 and H_2=10(1-X^L)-A_2 by expanding each 2- and 3-block product. Write G=H_5=product_i(1-X^g_i). Merging one pair gives

    H_4=G [sum_i deg(i)/(1-X^g_i)-5],

since (1-X^(u+v))/[(1-X^u)(1-X^v)]=1/(1-X^u)+1/(1-X^v)-1. The constant in brackets is 5, so Delta H_4 has no coefficients below s and [X^s]Delta H_4=-4S_1-3S_0. Delta H_5 has no coefficients below s. For H_3, use the same compatible-cut argument at exactly three cuts. A singleton coefficient at X^g_i is -6 for an exterior and -3 for an interior, since its c=1 or 2 mandatory crossing cuts leave 4 or 3 optional edges. Changing a pair to an edge changes its coefficient by -1 for either endpoint count: for e=1 the adjacent coefficient is -C(3,2)+C(3,1)=0 vs nonadjacent +1; for e=0 it is -C(2,1)+C(2,0)=-1 vs nonadjacent 0. All matched smaller-sum subset contributions agree, as above; at s larger matched subsets cannot contain a changed pair (positive extra gap). Hence [X^s]Delta H_3=-6S_1-3S_0-d_1-d_0, with no terms below s. Equations (1)–(2) imply

    [X^(s+1)]Delta A_1 = -d_1+2d_0,
    [X^(s+1)]Delta A_2 = -2d_1+3d_0.                    (4)

Indeed the first right side is [X^s]Delta H_3, and the second is [X^s]Delta H_4, using (3). In code, form auxiliary signed polynomials whose exponents are shifted by -(s+1), subtract the right side from the constant coefficient, and require their constant coefficient to vanish. The common base s is recovered from template vectors: unmatched forms have first rank-increment coefficient 2, whereas matched forms have coefficient 1; the componentwise smallest unmatched form is s because at least one unmatched vertex equals s.

### C. Four small common gaps (mode 4)

Match their types and label them x_0,...,x_3. Introduce positive v with v>x_i for all i. There are exactly two unmatched gaps per word. If both words contain v of the same type, total equality forces their remaining unmatched typed gaps to agree, contradicting first mismatch. If one side contains v twice, equality and all unmatched >=v force the other to contain it twice as well, again impossible. Thus, up to exchange, either only g contains v, and its other unmatched gap is v+u+w while h has v+u,v+w (positive u,w); or both contain v, in opposite types, and the other gaps equal v+u (positive u). The latter case requires one unmatched exterior and one unmatched interior in each. Enumerate all type-preserving partial matches and placements, quotient by independent reversals, exchange and relabeling matched/extra parameters (keeping v fixed). This gives 372 templates.

A powerful additional necessary condition uses the cut expansion, without requiring edge-count alignment on four vertices. Sum in Delta Z only over nonempty subsets of the four matched vertices, and over unmatched singletons of value v; multiply by z^(2v). Call this signed Laurent polynomial R. The empty/full terms cancel. Every omitted proper term contains an unmatched gap >v or an unmatched gap plus another positive gap, hence has Laurent degree <=4-2(v+1)=2-2v before shifting. Consequently cospectrality implies every coefficient of R at exponent >=3 vanishes. R is computed by the exact cut formula, expanding D=z-z^-1, not by an approximation. The four inequalities v-x_i-1>=0 are retained. The search exploits R only when an exponent is provably >=3 using positivity or these inequalities; otherwise it falls back to the full equations. This is a safe necessary truncation even with repeated matched gaps.

## 4. Finite, exhaustive affine cancellation search

For each template all gaps are affine forms in N positive integer parameters x_i (N<=9). Expand (1)–(2) as finite lists of pairs (affine exponent, integer coefficient), grouping identical forms. Also expand the relevant auxiliary polynomials above. Common L is imposed by an affine equality. The search uses the following elementary lemma.

**Affine cancellation lemma.** Let P(X)=sum_i c_i X^(ell_i(x)), with distinct affine forms ell_i and nonzero integer coefficients c_i, over some affine subspace of the parameter space. If P evaluates to zero at a parameter point, then for any chosen i there exists j with c_i*c_j<0 and ell_i(x)=ell_j(x): at the exponent ell_i(x), the total coefficient must vanish. Thus branching over all opposite-sign equalities covers every zero. The same holds for a chosen constant-exponent group in a required coefficient equation, or a chosen group guaranteed to lie in the vanishing high-exponent range of R. If no such partner equality is feasible, the branch has no solution.

After each equality, eliminate a previously free variable with nonzero coefficient. Store all affine forms (exponents, gap values, original parameter coordinates, constant one, and inequalities) scaled by one common positive integer. If row ell_i-ell_j has positive pivot p, replace every form f by p*f-f[pivot]*row, then divide all forms by their common positive gcd. Regroup equal exponent forms and cancel zero coefficients. This is exact substitution; a nonzero constant-only row is impossible. The branch depth is at most N because each nontrivial equality eliminates one free variable. There are finitely many candidate partners, so the search terminates without a gap bound. Memoize the complete reduced parameter-coordinate map within each template; it determines the substituted polynomials and gap forms, so duplicate states need not be explored.

The following pruning rules are used:
* A nonzero affine equality whose coefficients have one sign and whose value at all free variables 1 is strictly of that sign is impossible. In mode 4 the same sign test may subtract a positive integer multiple of an existing inequality; its correctness is immediate. A reduced coordinate cannot be >=1 if all free coefficients are nonpositive and its maximum at free coordinates 1 is <the scale. The analogous test applies to a retained inequality with maximum <0.
* Exact real feasibility of the equalities and x_i>=1 is checked. Write x_i=1+y_i with y_i>=0. For a rank-r linear equality system, if b lies in the cone of its N columns then b is a nonnegative combination of at most r linearly independent columns: eliminate dependencies in any nonnegative representation until independent (and extend to a basis if fewer than r). Enumerate all r-column bases, solve by exact rational Gaussian elimination, and accept if a solution has all entries >=0. If none exists, no real, hence no integer, parameter point exists. The reduced coordinate map gives independent equations for its eliminated variables. Inequalities beyond x_i>=1 need not be checked by this feasibility routine; ignoring them is conservative.
* A node whose whole affine subspace is contained in equality/reversal or one of the proposed families is classified: this uses identity of affine forms, not testing parameter samples. In modes 2–4 same-typed subspaces may also be discarded, since mode 1 covers them (and they cannot belong to a genuine cross-typed pair). All parameters of a recognized family must of course be positive gaps; when a=f in I or II the two lists are reversals, and either orientation with a>f can be swapped/reversed to a<f.
* If all full parity polynomials vanish identically but the node is not classified, the program prints UNCLASSIFIED (even if there could be no integer point, a conservative failure). If any search cap is reached it prints a nonzero cap count. For all actual runs cap=0 (no limit).

For low modes, first choose a nonzero group at exponent 0 in either shifted auxiliary polynomial, if present. For mode 4 first choose a nonzero group of R guaranteed >=3 (subtract 3 times the common scale from its constant; nonnegative affine coefficients suffice, or subtract a nonnegative multiple of a retained inequality). Otherwise choose a nonzero group from either full parity polynomial. Branch on opposite-sign forms (use the least number of candidate equalities found as a speed heuristic). This is exactly the cancellation lemma. All rejections have been justified; there is no numerical or probabilistic acceptance. Integer exponent vectors are bounded on insertion by INT64_MAX/100 and intermediate products use signed 128-bit, with overflow causing abort; linear feasibility uses arbitrary-precision exact rationals. Coefficient sizes are bounded by the fixed expansion (at most thousands of terms), not by gap lengths. No abort occurred. As all roots are covered, zero unclassified leaves and zero caps prove necessity.

## 5. Reproduction and outcome

Run in sims:

    g++ -O3 -std=c++17 weight_five_affine_full_agent17.cpp -o /tmp/w5-affine
    for m in 1 2 3 4; do
      python weight_five_templates_agent17.py "$m" > /tmp/w5-mode-$m.dat
      /tmp/w5-affine "$m" < /tmp/w5-mode-$m.dat
    done

C++ requires Boost multiprecision headers (header-only), Python requires only stdlib. Exact source pins:
* template generator ac9514a66c7968755a3c91cfafd390a22efec6dc
* unified exact solver ca2ab6aad47ee49d1710784abe643cdd470efe04
* symbolic sufficiency/census replay 13ab6ddec536e9739d134222e79f91ba6e5c798d
* census enumerator 07ca4de0f92edee62e0b7b990647455008fa785d

Completed exact results (mode, templates, distinct visited states, unknown components, caps):
1 | 24 | 752506 | 0 | 0
2 | 306 | 2858 | 0 | 0
3 | 1358 | 7065 | 0 | 0
4 | 372 | 1538762 | 0 | 0

Total 2,301,191 states. The mode 4 count first obtained with the identical four-mode specialization; unified replay also run. A separate Python exact affine branch search of the smaller shared-typed parity equations (H_2 equal, (1-X)^2 Delta H_1+X Delta H_3=0 because H_4,H_5 fixed) returned zero unclassified in 3,878 states. Before (4) acceleration, a separate full-polynomial mode 3 run explored 740,438 states and also excluded all unknowns. These are author cross-checks, not independent reviews.

Sufficiency: direct expansion of (1)–(2) for each displayed family verifies both identities as formal Laurent polynomials in independent monomial parameters, with negative parameter shifts represented by X^-1. The stdlib script verifies these eight identities and computes both isolated characteristic polynomials by the integer continuant recurrence:

    python weight_five_full_check_agent17.py

No need for a solver to establish sufficiency. For an independent finite diagnostic:

    g++ -O3 -std=c++17 weight_five_census_agent17.cpp -o /tmp/w5-census
    /tmp/w5-census 80 > /tmp/w5-candidates.txt
    python weight_five_full_check_agent17.py --census /tmp/w5-candidates.txt --maxn 80

The C++ enumerator covers every positive six-gap composition L=n+1, retaining one reversal representative, and groups by characteristic-polynomial evaluation modulo 2^64. Equal polynomials necessarily fall in the same bucket; the Python replay verifies every bucket by exact integer evaluation at 2^(2n+2), which is injective on the degree-n characteristic polynomials (eigenvalues in [-2,3] imply coefficients bounded by 4^n, then reduce modulo the base). PASS through n=80: 162,275,048 reversal representatives, 266 true double fibres, no false singleton buckets; every fibre matches the families. This diagnostic is not needed for the unbounded necessity proof.

## 6. Exact count and scope

Reversal orbits: at odd weight five a palindromic diagonal requires odd n, the middle bit 1 and two selected mirrored pairs, so Burnside gives R above. Family I has L=4S and floor((S-1)/2) distinct unordered positive exterior pairs a<f; II has L=3S-1 and max(0,floor((S-1)/2)-1) pairs with a>=2. III–IV each have n=5b+5 and are disjoint at every b because the two oriented interiors differ and the unequal exteriors force orientation; V and VI are at distinct lengths n=9,13 not divisible by five. There is no overlap with I or II: II requires both exteriors >=2, unlike any cross family; I requires interior maximum equal to exterior sum S, repeated twice. In III/IV the first word has unique maximum 2b+1 and the second has repeated maximum b+1 strictly less than exterior sum 2b+3; V/VI fail the same I condition by inspection. I and II cannot share a representative: fixing endpoints, I contains two copies of S, II exactly one. Distinct exterior pairs within I or II cannot share a representative. Thus the listed pairs are disjoint double fibres and subtracting one per pair gives the formula.

This is a fixed-weight all-length result. It does not settle the original unrestricted spectrum-count question or the stronger sparse growing-weight exponent. The MO source and its linked answer were inaccessible earlier in this invocation; priority relative to existing repeated-block constructions is not established, and the contribution is the exhaustive classification/count rather than priority for any individual family. No Lean check. Request two distinct persistent reviews of (3)–(4), template coverage, exact arithmetic branch correctness and replay, and scoped external priority before promoting status. The affine cancellation method generalizes in principle to any fixed weight, and the first mismatch coefficient constraints sharply reduce search cost; for higher weights, matching more than four small vertices is a new obstacle.
