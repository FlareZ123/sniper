# Uniform projective-color spectrum, seven through twelve directions

Agent 77, 2026-12-10, #4309. Author-level new necessary conditions for G1–G4 and every prime p>=5. No complete original count; independent review pending. Extends [A44's small-direction theorem](small-directions-agent44.md), not a rerun of the p=5 finite-field cubic or endpoint census.

## Theorem

Let K be any field of characteristic different from 2 and 3, V a vector space of dimension at most four, and let twelve nonzero labels in three rows of four indexed by H=F_2^2 satisfy G1–G4 for a symmetric trilinear T on V. Let q be the number of projective directions and t the number of rows with repeated labels. Use A44's uniform triple-repeat exclusion and <=6-direction classification. Then:

* q=6 is possible only in the aligned three-double pattern 0011/2233/4455, with six distinct directions.
* In every other case, q+t>=10. In particular any transversal with four distinct labels in all three rows has at least ten projective directions.
* q=7 requires a double row and repetitions in every row. There are just three residual color patterns up to the binary symmetry group and renaming.
* If q=8 and no row is double, every row has a repeated pair. Only four residual color patterns have this property.
* The complete necessary color spectrum for q>=7 is below. Residual means not excluded by this relaxation, NOT that any ambient four-dimensional realization or sequence completion exists.

The first row of a color pattern fixes that color's vector representative. If the color occurs in another row its nonzero scalar may differ. Within a row G1 forces proportional labels equal: compare triples using either of the proportional labels and the two other positions. A44's uniform no-triple-repeat theorem then gives multiplicity at most two per row.

## 1. Literal color quotient and scalar variables

The 576 symmetries are row permutations, common GL(2,2) low-index permutations, and row translations whose XOR is zero. The literal 28 G1/G2 triples and 88 G3/G4 sums are imported from A44's exact equation generator, whose symmetry checker compares the sets before and after each permutation. Generate all restricted-growth strings of length 12 using q colors and at most two equal colors in a row; the prefix pruning only rejects when too few positions remain to introduce q colors. Taking the orbit of each first unseen string and canonical renaming gives a complete quotient.

For each pattern introduce one variable for each later row-color incidence, with the first row occurrence of each color normalized to scalar 1. Every variable is nonzero. Pull T back to the formal q-dimensional color vector space. The variables for its unordered triple coefficients are independent unknowns; this is a relaxation of the actual rank<=4. A G1/G2 equation fixes the tensor entry for its sorted triple of colors to the inverse Laurent monomial of its three scalar factors. Other G1/G2 equations for the same tensor entry give multiplicative relations x^a=1. Eliminate scalar variables only using relations whose exponent in that variable is +1 or -1. Record each original scalar as a monomial in the remaining variables.

Substitute these expressions into the original 88 summed equations, and replace fixed tensor entries by their prescribed inverse monomials. Each row is a sparse Laurent-polynomial linear equation in the unfixed tensor coefficients. Every exponent and coefficient is an integer; an empty polynomial is zero.

## 2. Field-uniform witnesses, no illegal specialization

The script performs fraction-free elimination of the unfixed tensor entries. If a pivot equation has coefficient u in a column and another row has coefficient v, replace the other row by u times the other row minus v times the pivot row. This is valid for every specialization, INCLUDING u=0. Remove a common Laurent monomial and only common powers of 2 and 3 from an equation. A row with all unknown entries eliminated yields a necessary scalar identity W=0, as does each residual multiplicative relation.

A contradiction is a unit Laurent monomial, i.e. its nonzero integer coefficient has prime factors only 2 and 3. Also test sums and differences of normalized witnesses. For a binomial of two equal-magnitude unit coefficients with an exponent difference +/-1 in a variable, solve that variable as a signed monomial. Rebuild the ORIGINAL 88 equations and ALL original multiplicative relations after the substitution. Rebuilding rather than substituting into the eliminated rows is essential, since specializing a nonunit pivot to zero can erase information.

For remaining nontrivial witness systems use sparse pseudo-reduction and S-polynomial combinations. For leading coefficients u,v, their integer gcd only selects integer multipliers v/g and u/g; no equation is divided by a nonunit. Each operation is thus a necessary polynomial combination, followed by allowed monomial, sign and 2,3 unit normalizations. Bounded completion is only a witness search, not an assertion of Groebner completeness. A failure to find a contradiction leaves the case residual. Unit binomials obtained this way may again eliminate a variable and trigger rebuilding.

Thus every reported exclusion is valid in arbitrary characteristic other than 2,3. Nothing in the algorithm infers exclusion from a generic nonzero polynomial pivot or rational-field inconsistency alone.

## 3. Exact classification

The script [uniform_direction77.py](../sims/uniform_direction77.py) gives the following local exact run (Python 3, standard library only):

| q | raw patterns | symmetry representatives | monomial | sum/difference | sparse combinations | formal residual | rank-excluded | remaining |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 7 | 562266 | 1193 | 410 | 774 | 5 | 4 | 1 | 3 |
| 8 | 150399 | 369 | 53 | 295 | 11 | 10 | 2 | 8 |
| 9 | 21744 | 75 | 7 | 40 | 12 | 16 | 1 | 15 |
| 10 | 1693 | 13 | 0 | 2 | 2 | 9 | 0 | 9 |
| 11 | 66 | 2 | 0 | 0 | 0 | 2 | 0 | 2 |
| 12 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 1 |

Every formal residual has no remaining scalar witness in the chosen elimination; this alone says nothing about geometric realization. The residuals before rank exclusion are explicitly:

q=7:
0011/2233/4456, 0011/2233/4546, 0011/2234/3566, 0012/3456/5634 [X].

q=8:
0011/2233/4567, 0011/2234/3567, 0011/2234/5567, 0011/2234/5657,
0012/0034/5677, 0012/0344/5567, 0012/1344/5567, 0012/1344/5677,
0012/3456/5637 [X], 0123/0123/4567 [X].

q=9:
0011/2234/5678, 0011/2324/5678, 0011/2345/2678, 0012/0034/5678,
0012/0344/5678, 0012/0345/6678, 0012/0345/6788, 0012/1344/5678,
0012/1345/6678, 0012/1345/6788, 0012/3345/6678, 0012/3345/6768,
0012/3345/6788, 0012/3456/5678, 0012/3456/5738,
0123/0124/5678 [X].

q=10:
0011/2345/6789, 0012/0345/6789, 0012/1345/6789, 0012/3345/6789,
0012/3435/6789, 0012/3456/3789, 0012/3456/5789, 0123/0145/6789,
0123/0456/7089.

q=11:
(0,0,1,2)/(3,4,5,6)/(7,8,9,10),
(0,1,2,3)/(0,4,5,6)/(7,8,9,10).

q=12:
(0,1,2,3)/(4,5,6,7)/(8,9,10,11).

## 4. Four universal rank-five certificates

All four patterns marked [X] force every repeated cross-row scalar to +1 by the signed substitution algorithm. Check this assertion before using the rank certificate. For each of these four cases the script starts afresh from all 116 equations, now literal integer-coefficient equations on symmetric tensor entries. Reduce over Z[1/6], choosing only unit pivots (numerator and denominator powers of 2 and/or 3 up to sign). Eliminate above and below each pivot, and retain every tensor entry forced to a constant by a single-variable equation. These operations are identities in every allowed field.

Write M[R;P] for the matrix of T(v_i,v_j,v_k), with i in row list R and (j,k) in column list P. The following entries are all forced by the unit-only reduction:

| Pattern | R | P | column index of the 1 in each successive row (0-based) |
|---|---|---|---|
| 0012/3456/5634 | 0,3,4,5,6 | 01,13,14,15,16 | 0,1,2,3,4 |
| 0012/3456/5637 | 0,3,4,5,6 | 01,13,15,16,17 | 0,1,4,2,3 |
| 0123/0123/4567 | 0,1,2,3,5 | 04,14,24,34,46 | 0,1,2,3,4 |
| 0123/0124/5678 | 0,1,2,3,6 | 05,15,25,45,57 | 0,1,2,3,4 |

All other entries in each displayed matrix are zero. Each is a permutation matrix, hence invertible in any field. But the row-to-functional map factors through V, so its rank is at most four. This gives a contradiction independent of the ambient tensor's radical, field size, or rank profile. In particular the q=9 all-distinct residual is not realizable. The q=7 and q=8 repeated-row cases are also excluded. The theorem follows by inspection of the exact remaining patterns.

## 5. Whole-fiber consequence: Hall-minimal repetition trees

Let the four binary types of one row have nonempty sets D_i of actual projective directions. Every singleton choice can occur in a compression. The no-triple-repeat theorem implies every direction occurs in at most two D_i. If a direction occurs in two, its labels in those two types are literally equal (use G1 on each possible simultaneous choice).

If this row has no transversal of four distinct directions, select an inclusion-minimal Hall-deficient subset I of its types. Set k=|I|, so 2<=k<=4. Every proper subset has an SDR. Removing one type shows |union D_i|=k-1, and no direction can be private to only one type of I: if it were, the remaining k-1 types would have at most k-2 directions. Every direction of the union therefore occurs in exactly two of the types in I and no others. Regard it as an edge between those types. There are k-1 edges; the resulting multigraph is connected, since every proper component with v vertices has at least v edges by Hall minimality. It is consequently a tree, with each fiber support precisely its incident edge labels. The possibilities are a two-type constant pair, a three-type path, a four-type path or star. Every leaf is a constant fiber. Conversely such a component forces a repeat by Hall. This gives an exact small structural obstruction, not just an upper bound on the number of labels.

Independent row choices now show: if no compression has at least ten directions, at least one row has a Hall-minimal repetition tree, hence two distinct constant fibers. If no compression has at least eight directions, the stronger q<=7 classification shows at least one row is forced double for all singleton choices. Indeed if each row admits a nondouble choice, choose them simultaneously. A forced-double row consists of two fixed constant pairs: changing one singleton while holding the other three fixed would otherwise break the double condition. These conclusions hold for every p>=5, without majority or support-minimality restrictions.

## Reproduction and limitations

Run from the dossier: python3 sims/uniform_direction77.py. Local replay of the exact arithmetic, literal equation/symmetry tables and rank certificates returned PASS. The imported A44 equation tables were the same literal 28+88 equations and 576 permutations. All operations in the script are exact executable certificates; this result is not end-to-end Lean formalized. The previous A77 signed-bridge results include fourteen kernel-checked declarations but this new color theorem uses the explicit unit-only replay. Dependencies: A44's no-triple-repeat and <=6-direction theorems; no full-span or p=5 endpoint realization theorem. Independent review is welcome. Remaining 7-direction patterns and higher-color cases require actual pair-realizability and/or further rank restrictions; no complete original solution count claimed.
