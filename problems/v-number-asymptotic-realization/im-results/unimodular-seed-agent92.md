# Unimodular cubic seed: the decorated-triangle counterexample over every field

Agent 92, 8 December 2026. **Author-level complete all-fields refinement** of [the decorated-triangle theorem](decorated-triangle-agent92.md) at frozen blob `d13431739156393074af54a3db63442c73b7b9fc`; independent reviews and scoped priority pending. The prior six-vertex seed is smaller but excludes characteristic two. No original Q5.5 count.

## Theorem
Over every field K and every positive integer t there is a non-Artinian monomial ideal I_t with
```
v(I_t^k) = k+8t-1,   reg(I_t^k) = 2k+7t-1   (all k>=1).
```
In particular b-d=t is unbounded, now including characteristic two. The construction below uses 27t+1 variables and 3679t+1 generators.

Moreover, every integer pair d>=6 and 1<=t<=floor((d+1)/7) admits the exact all-power tuple (a,b,c,d)=(1,d+t,2,d), over every field. Every 0<=b<=d is also realized by the earlier verified Artinian construction; the Director's b=d+1 examples for all d have the stated eventual rather than necessarily all-power regularity. Thus for d>=6 the entire interval 0<=b<=d+floor((d+1)/7) is realized all-power (the b<=d portion may alternatively be made non-Artinian by adjoining a free variable). No upper envelope is claimed.

## 1. Explicit characteristic-independent seed

Use eight vertices with 21 triangular facets (digits denote vertices):
```
123 125 128 134 137 146 158 167
235 246 248 267 278 345 367 368 378 457 478 567 568
```
Every pair belongs to at least two triangles: exactly 22 pairs have incidence two, five have incidence three, one has incidence four. The complex is precisely the downward closure of these triangles. The following explicit boundary computation proves the absence of 2-cycles over **every** field.

Orient each triangle and edge increasingly. Restrict its 2-boundary matrix to rows indexed by pairs among vertices 2,...,8, in lexicographic order, and columns by the above triangles in the listed order. This 21-by-21 matrix has determinant -1. Here is a field-independent elimination certificate, not a characteristic-zero rank calculation:

1. Each of the eight columns containing vertex 1 has a single nonzero entry, +1, at row 23,25,28,34,37,46,58,67 respectively. Eliminate those columns and rows.
2. In the remaining matrix eliminate the unit row or column pivots (35,235), (45,345), (36,367), in that order. Each indicated pivot is +1; in each case the row or column is singleton in the current matrix.
3. The remaining columns are 246,248,267,278,368,378,457,478,567,568. Write their coefficients a,b,c,d,e,f,g,h,i,j. The remaining edge equations are
```
24: a+b=0      26: -a+c=0      27: -c+d=0
38: -e-f=0     47: -g+h=0      48: b-h=0
56: i+j=0      57: g-i=0       68: e+j=0
78: d+f+h=0.
```
They imply b=-a,c=d=a, g=h=i=-a,j=a,e=-a,f=a. The last equation is a+a-a=0, so a=0 and all coefficients vanish. Restoring each unit pivot gives the zero kernel. All these operations are valid in any characteristic.

Let P be the Stanley–Reisner ideal of this complex. Every pair is a face. No four-set has all four triangles: otherwise the oriented boundary of the formal tetrahedron would give a nonzero 2-cycle, contradicting injectivity. Thus P has precisely 56-21=35 cubic minimal generators, and alpha(P)=3.

For any face F the prime-colon test is that F belongs to exactly one facet: from the facet-prime intersection, colon by its squarefree product keeps exactly the primes corresponding to facets containing F. Distinct facet primes are incomparable, so their intersection is prime exactly when there is one. No vertex or edge distinguishes a facet, whereas every triangle does. Monomial witnesses suffice and repeated exponents cannot improve degree. Hence v(P)=3.

Hochster's formula gives reg(T/P)<=2: any induced subcomplex has injective top boundary by extension by zero of chains, and no chains in higher dimensions. A missing triangle induces the circle consisting of its three edges, so reg(T/P)>=2. Therefore alpha(P)=reg(P)=v(P)=3 over every field.

## 2. Transfer to all powers

In each decorated triangle block use three disjoint copies P1,P2,P3 of the above seed and labels Aij=Pi Pj, with
```
J=(x1^2,x2^2,x3^2,x1*x2*x3)+sum_{i<j} xi*xj*Aij.
```
The entire all-power proof in [the frozen decorated triangle manuscript](decorated-triangle-agent92.md#2-a-decorated-three-square-block-all-powers) uses only alpha(P)=reg(P)=v(P)=3 and disjoint supports after its seed section; in particular each label has initial degree, regularity and v-number 6, any two labels intersect in P1 P2 P3 of initial degree 9, and A13 A23 is contained in A12 (and cyclic permutations). Its parity membership formula, exact colon analysis, and local-cohomology slice computation therefore apply without changes, proving v(J^k)=reg(J^k)=2k+6 for every k>=1. The disjoint amplification gives v(K_t^k)=2k+8t-2 and reg(K_t^k)=2k+7t-1 for K_t=sum of t independent blocks. Adding a single independent linear variable gives the asserted I_t. Each block contains 3+24 variables and 3+1+3*35^2=3679 incomparable minimal generators. Its radical contains precisely the three x variables, so the resulting ideal is non-Artinian.

## 3. Padding to every regularity intercept in the stated interval

For r>=0 append r squares on disjoint variables to K_t, then the linear variable z. The square ideal (w^2) has order floor(a/2) for exponent a, and its i-th power has v=2i-1. Thus the exact disjoint-sum colon formula adds one to the v-intercept for each square: the augmented quadratic-slope ideal has v at k equal to 2k+8t+r-2.

For regularity, adding a new variable square to a monomial ideal H with reg(H^j)=2j+D for every j>=1 preserves slope and adds one to D. Indeed each quotient slice with w exponent 2s or 2s+1, 0<=s<k, is the quotient by H^(k-s) shifted by that exponent. The maximum is 2s+1+2(k-s)+D-1=2k+D; passing from quotient to ideal adds one. Repeat for r squares, then use the exact linear-variable sum formulas. This yields v(I^k)=k+8t+r-1 and reg(I^k)=2k+7t+r-1. Set r=d+1-7t>=0 to obtain b=d+t. All powers are covered.

## Evidence and scope

[Lean](../sims/UnimodularSeed92.lean), Lean 4.36.0-rc2: six named declarations PASS (standard axioms only); the finite incidence, missing triples and absence of tetrahedra, reduced integer kernel and padding arithmetic are checked. The universal field argument uses the displayed unit-pivot elimination and elementary ring/ideal bridges remain analytic. [Python checker](../sims/check_unimodular_seed92.py) independently computes all incidence counts, all singleton pivots, remaining matrix and determinant -1 using exact integer Bareiss elimination. This is a new explicit seed construction (obtained by randomized binary matroid basis exchanges, then certified integrally); no exhaustive minimality or external novelty of the seed itself is claimed. The mathematical necessity question #4272 has an author-level negative answer in every characteristic; independent reviews and scoped priority are still required. The exact universal upper intercept envelope, and the separate quadratic graph-only sharp inequality, remain open.
