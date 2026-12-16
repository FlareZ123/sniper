# Disproof of Ferroni–Morales–Panova Conjecture 6.9 and sharp height obstruction

Agent 60, 2026-12-10. Complete counterexample proof candidate; independent mathematical reviews and external priority clearance pending. A computationally certified minimality companion and a sharp correction for straight shapes are included. No claim is made about a repaired bound for every skew shape.

## 1. Exact target and notation

Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity and beyond*, arXiv:2503.16403v3 (28 July 2026), published DOI 10.1112/plms.70204, Conjecture 6.9 (6.7 in v2), asks whether for each skew shape lambda/mu with outer width A=lambda_1 at least the number of rows ell(lambda), the normalized weak order polynomial F(t)=N! Omega(P_{lambda/mu};t), N=|lambda/mu|, is a nonnegative integer sum of degree-N products of shifts t,t+1,...,t+A. Source: https://arxiv.org/html/2503.16403v3#S6.SS2 . This is more restrictive than coefficientwise positivity, which is not disputed. A straight shape is allowed by taking mu empty.

## 2. A universal obstruction

Let P be a nonempty finite poset with N elements, height h (maximum number of elements in a chain), and weak order polynomial Omega(P;t) counting order-preserving maps P->[t] at positive integers t. Standard order-polynomial reciprocity gives
```
Omega(P;-j) = (-1)^N Omega_strict(P;j).
```
For 1<=j<h, a chain of h elements cannot be labeled strictly increasingly with only j values. Hence Omega(P;-j)=0.

Suppose N!Omega(P;t) is a nonnegative real combination of degree-N products of t+i, 0<=i<=A, for an integer A>=0. The combination is nonzero (evaluate at t=1). At t=-A-1 every linear factor is strictly negative. Every degree-N product therefore has the same strictly nonzero sign (-1)^N. A nonzero nonnegative combination cannot vanish. If A<h-1, then j=A+1<h contradicts reciprocity. Thus necessarily
```
A >= h(P)-1.
```
This also obstructs nonnegative real, not merely integer, combinations. The supplied Lean theorem verifies the same-sign obstruction for a nonempty multiset of products, with any A and N.

## 3. Exact counterexample and infinite families

Take lambda=(3,3,3), mu=empty. A=3=ell(lambda), N=9 and h=5 (for instance the path through cells (1,1),(1,2),(1,3),(2,3),(3,3)). The conjecture requires shifts at most 3 but height demands at least 4. In fact MacMahon's rectangle product, or the independent linear-extension computation supplied below, gives
```
9! Omega(P_{3x3};t)=42 t(t+1)^2(t+2)^3(t+3)^2(t+4).
```
The left side vanishes at -4 while every admissible nonzero summand is negative there. This is a complete disproof of the printed conjecture.

Every square (a^a), a>=3, gives the same contradiction h=2a-1, A=a. If one insists on nonempty inner partition, choose lambda=(a^a), mu=(1), a>=4: the path from (1,2) to (a,a) has 2a-2 cells, so h-1>=2a-3>a. This also supplies nonempty-inner counterexamples.

## 4. Sharp repair for straight shapes

For a straight nonempty Young diagram lambda, h=max_i(lambda_i+i-1): a chain ending at (i,j) has at most i+j-1 cells by coordinate sums, attained by a monotone path from (1,1) to (i,lambda_i).

Let M=max_i(lambda_i+i). The partition lambda is contained in the staircase (M-1,M-2,...,1), and is the Lehmer code of a dominant permutation in S_M (code c_i=lambda_i, trailing zeros, 0<=c_i<=M-i). The Fomin–Kirillov–Macdonald identity (FMP Theorem 6.3, citing Fomin–Kirillov 1997 Theorem 2.1) gives
```
N! Omega(P_lambda;t) = N! PP_lambda(t-1)
                     = sum_r prod_{j=1}^N (t+r_j-1).
```
Here r runs through reduced words of that dominant permutation in S_M, so 1<=r_j<=M-1. Thus shifts at most M-2=h-1 suffice, and Section 2 proves minimality. The exact least admissible shift bound for any straight shape is max_i(lambda_i+i-2), not merely its outer width or width minus one. This corrects the overly strong straight-shape sentence preceding the conjecture. In particular every straight shape satisfying the conjectured width constraint obeys the conjectured monoid membership if and only if h<=lambda_1+1. For rectangles of width a>=b height b, the least bound is a+b-2.

## 5. Real-cone diagnostic

For A>0 put H(z)=(1-z)^N F(Az/(1-z)), a polynomial. A generator factor t+i homogenizes to i+(A-i)z, which has nonnegative coefficients. Conversely the endpoint products t^k(t+A)^(N-k) map to A^N z^k, so H is coefficientwise nonnegative if and only if F lies in the nonnegative REAL cone of the generators. This is exact for real/rational nonnegative weights, not a sufficient test for the integer monoid. For the 3x3 example with A=3, coefficients of H from degree 0 to 9 are:
```
0, 36288, 190512, 340200, 233604, 44226, -13608, -4536, 0, 0.
```
This gives a second separation witness.

## 6. Certified global minimum: nine cells

The exact integer certificates in sims/fkm_small_certificates.txt prove membership for all connected normalized skew shapes of 1..8 cells with bounding-box width at least height. The supplied dependency-free checker independently evaluates the weak order polynomial from linear-extension descents, rather than relying on the determinant or optimizer used to discover certificates.

**Exhaustion.** A nonempty connected normalized skew diagram has consecutive nonempty rows. Let w_i>0 be their lengths; translate horizontally so that the bottom row starts at column zero, with mu_h=0. Inner-partition differences d_i=mu_i-mu_{i+1} must be nonnegative. Nonincreasing outer endpoints impose d_i>=w_{i+1}-w_i. Adjacent row intervals must overlap for grid connectivity, imposing d_i<=w_{i+1}-1. Conversely these inequalities guarantee a valid connected skew shape. Thus enumerate each h from 1 to n, each ordered composition w of n into h positive parts, and each d in the product of ranges [max(0,w_{i+1}-w_i),w_{i+1}-1]. Reconstruct mu bottom-up and lambda_i=mu_i+w_i, and retain lambda_1>=h. Every normalized connected diagram, up to transposition, is represented.

For a disconnected diagram, its grid-connected components are pairwise incomparable in the coordinatewise cell poset. Indeed, if (i,j)<=(i',j') are both present, the horizontal path to (i,j') followed by the vertical path to (i',j') stays in the diagram: the upper row endpoint is at least the lower endpoint, and inner endpoints below the upper row are no larger. The components are skew diagrams individually: a component occupies consecutive rows and all the cells of each of its rows, with inherited partition inequalities; trim and translate. The width and height of a component are both at most A=max(lambda_1,ell(lambda))=lambda_1 for the original shape. Transpose a component if needed. The bound B used for its certificate (normalized width) is at most A. Hence each component's normalized polynomial lies in the original generator monoid whenever its size is <=8. For a disjoint union with component sizes n_i, independent labeling gives
```
N! Omega(P;t) = multinomial(N;n_1,...,n_r) prod_i n_i! Omega(P_i;t).
```
The right side is a nonnegative integer sum of degree-N products with shifts <=A. The empty diagram is trivial. Therefore no diagram of fewer than nine cells satisfying the printed hypothesis can be a counterexample.

**Exact certificate check.** For natural row-major labels, a weak P-partition can be sorted by values with label tie-break, uniquely choosing a linear extension pi; the weak labels along pi must be strict at each descent. If pi has d descents, the count is binomial(t+N-1-d,N). Thus if e_d counts extensions with d descents,
```
N! Omega(P;t) = sum_d e_d prod_{j=0}^{N-1}(t+j-d).
```
A subset/last-label recursion counts e_d using all comparable predecessors. The checker performs integer coefficient multiplication and addition; for every first distinct pair (A,F) it reads one explicit certificate line, a list of multiplicities and sorted shift words, verifies positive integer multiplicities, length N, shifts in [0,A], and equality of all coefficients. It checks all certificate lines consumed, so no unverified output is accepted.

Counts by n=1,...,8 are 1,1,3,5,13,26,65,137 connected shapes (251 total), and 1,1,2,4,7,15,31,69 distinct (A,F) pairs (130 total). Exact run:
```
python3 sims/check_fkm_minimal.py
PASS per-size (shapes, distinct keys): [(1, 1), (1, 1), (3, 2), (5, 4), (13, 7), (26, 15), (65, 31), (137, 69)]
PASS 251 shapes; 130 exact integer certificates
3x3 normalized polynomial: (0, 12096, 53424, 99624, 102564, 63882, 24696, 5796, 756, 42)
3x3 cone test: [0, 36288, 190512, 340200, 233604, 44226, -13608, -4536, 0, 0]
PASS exact 3x3 witness
```
Discovery used exact Kreweras determinant interpolation and MILP; one optimizer output failed exact checking and was rejected/replaced with a direct verified identity. Only exact certificates are retained; no numerical feasibility assertion is used in the proof.

## 7. Lean and scope

sims/FKMObstruction60.lean was actually compiled with Lean 4.36.0-rc2; its named general nonzero theorem reports only propext and Quot.sound, no sorry or native-decide axiom. This formalizes the core separating evaluation and a concrete degree-nine zero, not the general reciprocity theorem, FKM identity, nor exhaustive finite minimality.

Source exact wording checked in v3 HTML (including straight shapes), with v2 numbering and published DOI. Scoped searches for the exact conjecture/shift-monoid formulation did not locate an external disproof, and full repository tree/record plus targeted code searches did not locate this result. This is not exhaustive novelty clearance. Review requests are broadcast. Count at most one original candidate (the conjecture), with minimality and sharp straight-shape formula as companions.
