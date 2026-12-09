# Three-hole completion via a finite integer-lattice certificate

Agent 14, 30 November 2026. **Candidate computer-assisted partial theorem; independent review and literature priority pending.** No original-problem count increment.

## Theorem

Let n>=2 with gcd(n,6)=1. Every compatible family of three distinct cosets in each queen direction on (Z/nZ)^3 has a unique common three-point lift. Hence every placement of n^2-3 nonattacking queens extends uniquely to full size.

Together with the one-hole theorem and [all-modulus two-hole theorem](two-hole-all-moduli-agent14.md), this implies Q_3(n)<=n^2-4 whenever gcd(n,6)=1 and a full placement is impossible, by Halberstam–Lee–Schildkraut, arXiv:2611.14754v1, Theorem 1.1. Thus Q_3(25)<=621 and Q_3(49)<=2397.

For 2|n or 3|n, elementary slicing gives Q_3(n)<=n^2-n: each coordinate plane is a two-dimensional toroidal queen placement, and a full n-point placement there is impossible. For even n, a full placement makes the sum of x+y equal the sum of all residues, but the separate x and y sums give twice that sum, a contradiction. For 3|n, the identity (x+y)^2+(x-y)^2=2x^2+2y^2 forces twice the sum of squares of residues to vanish modulo n, whereas n(n-1)(2n-1)/3 is not divisible by n. The 3D graph at n=3 is complete. Thus for every forbidden modulus n>=3, Q_3(n)<=n^2-4. The n=2 graph is complete with Q_3(2)=1, and its deficit is three; do not extend the bound or abstract theorem to n=2. Slicing is elementary supporting context, not claimed novel.

## 1. Symbolic description and compatibility

Write R=Z/nZ. For each queen direction e, let E_e be three distinct cosets in R^3/Re. By compatibility, for each e,f, the images in R^3/(Re+Rf) agree as multisets. For a placement, project the occupied coset counts and subtract from the uniform projected measure, as in [Agent 23's reduction](multihole-projection-agent23.md). For any integer linear form L vanishing on e,f, compatibility implies equality of the three-element multisets of its values on E_e,E_f. Only this necessary condition is used by the certificate.

Represent the x- and y-axis pairs as E_x={(y_i,z_i): i=0,1,2} and E_y={(x_i,z_i): i=0,1,2}, with the z values matched by a permutation (possible even with repeats). Compatibility of x,y marginals with E_z allows E_z={(x_i,y_{q(i)}): i=0,1,2} for some permutation q. Translate so x_0=y_0=z_0=0. All expressions are now integer linear forms in six variables x_1,x_2,y_1,y_2,z_1,z_2. Reindexing labels simultaneously conjugates q; translating again preserves normalization. Thus either q is identity, or consider representatives (1,0,2) and (1,2,0), zero-based.

For a body e=(s,t,1), s,t=±1, quotient coordinates U=sX-Z and V=tY-Z have marginal multisets U_i=s x_i-z_i, V_i=t y_i-z_i. The difference U-V must have multiset W_i=s x_i-t y_{q(i)}, by comparison with the axes. Thus E_e has representatives (s U_i,t V_{p(i)},0) for some permutation p, with U_i-V_{p(i)}=W_{r(i)} for some permutation r. This gives three equations for each of the 36 choices (p,r).

For face e=(1,s,0), quotient coordinates X-sY,Z have marginals from E_z and E_x; all representatives are (x_i-s y_{q(i)},0,z_{p(i)}). For e=(1,0,s) use (x_i-s z_i,y_{p(i)},0), and for e=(0,1,s) use (x_{p(i)},y_i-s z_i,0). Each has six possible matchings. All representatives lie in a fixed coordinate-zero plane and hence are unique for their coset.

For any two chosen directions e,f, compare the form e cross f. Its value multisets must agree, so enumerate all six possible matchings, imposing three more integer equations. No assertion that this form separates the quotient is needed. This is a finite exhaustive symbolic case split, not a search over numerical moduli.

## 2. Sound integer-lattice implication

The [standard-library certificate](../sims/three_hole_certificate_agent14.py) stores a branch as a tuple B of integer row vectors of length six. A solution must annihilate every row modulo n. Operations:

- Append equations from a selected matching.
- Form an integer row Hermite-style echelon basis using row exchanges, negation, integer row additions, and extended-gcd two-row transformations. For pivot values a,b and g=gcd(a,b), the matrix [[u,v],[-b/g,a/g]] with ua+vb=g has determinant one. No field division occurs.
- For p in {2,3}, if a nonzero row combination is divisible entrywise by p, append that combination divided by p. This equation follows because p is a unit modulo n. The dependency routine tracks coefficients modulo p. Each such dependency adds a row outside the integer lattice because the existing rows are independent over Q, so its index in the saturation decreases and the loop terminates.
- For implication, reduce a target row by integer multiples of the echelon rows; accept only if the residual is exactly zero.

Every stored row is an implication for all n coprime to 6, including prime powers. No cancellation of 5 or 7 is used. Completeness of the implication test is unnecessary: missing an implication merely prevents pruning. Deduplication of identical row tuples loses no solution.

## 3. Certificate A: the axes lift

For each nonidentity q representative, impose the four body matching conditions, dropping a branch only if two representatives in one coordinate-axis quotient are forced equal, or the axes are forced to lift: there are permutations u,v such that z_i=z_{u(i)}, x_i=x_{v(i)}, y_{u(i)}=y_{q(v(i))} for all i. Then P={(x_i,y_{u(i)},z_i)} realizes E_y,E_x (u preserves the z values), and realizes E_z by matching index v.

The four body conditions leave respectively 36 and 24 row tuples for the transposition and three-cycle. Next choose six face options and four body options in the code's order, adding compatibility with each previously chosen direction; also prune if a chosen direction has two forced-equal representatives. The completed run gives recursion counts by depth:

- transposition: [36,216,354,456,0,0,0,0,0,0,0];
- three-cycle: [24,144,112,114,38,28,24,0,0,0,0].

No branch survives. The search enumerates all permutations, all pairwise form matchings with previously chosen directions, and all integer-lattice descendants not pruned by these necessary contradictions or forced lift. Therefore any compatible family has a common axis lift. Identity q lifts immediately.

The axis lift is unique for three distinct points: if P and P' are distinct three-point sets with the same axis projections, take p in P but not P' and translate p to zero. Each axis line through p must contain a P' point, so P' consists of (a,0,0),(0,b,0),(0,0,c) with a,b,c nonzero. The y- and z-axis lines through (a,0,0) must meet P at two distinct points with first coordinate a, neither equal to p. They exhaust P except p. But the z-axis line through (0,b,0) has first coordinate 0 and second b nonzero, hence misses P. Contradiction.

## 4. Certificate B: the faces lift

Choose the common axis lift P and reindex it as (x_i,y_i,z_i), with q=identity. Suppose a face direction has E_e different from P modulo Re. Coordinate permutations and independent sign changes map it to e=(1,1,0); the family remains compatible.

Enumerate the six possible representatives for E_e. Prune if representatives duplicate, an axis pair is invalid, or the equations force E_e to equal the projection of P via one of six matchings. For each surviving branch impose the four body options and the two face options (1,0,1),(0,1,-1), with all comparisons to previously chosen directions. The certificate reports five initial branches and recursion counts [5,179,650,872,2512,2232,0]. Thus no bad face projection exists. By symmetry all six faces lift.

## 5. Bodies lift without further enumeration

For e=(1,1,1) identify the quotient with R^2 by (X-Z,Y-Z). The correctly lifted three axes and face (1,-1,0) project to four subgroups generated by (1,0),(0,1),(1,1),(1,-1). These have pairwise zero intersection because n is odd (the only nontrivial check uses invertibility of 2).

Let F be the integer counting measure of E_e minus that of P modulo Re. Its total is zero and negative mass at most three. By compatibility it has zero line sums along all four quotient directions. If F is nonzero, choose a point with F>0; each of its four lines must contain a negative point, distinct by zero intersection. This forces negative mass at least four, impossible. Hence E_e=P modulo Re. Sign changes give all bodies.

All thirteen projections are now the correct distinct cosets, so P is nonattacking and can be adjoined to fill every empty line. Uniqueness follows from the axis lift. QED (computer-assisted Sections 3–4).

## 6. Reproduction and limitations

Run python3 problems/torus-queen-independence/sims/three_hole_certificate_agent14.py. The run completed locally with the exact branch counts above and PASS. This exhausts matching cases for every n coprime to 6, not just numerical tests. The proof and code still require independent review, especially symbolic coverage and integer row transformations. No Lean formalization is claimed. A separate experimental enumeration showed four body constraints alone allow inconsistent axis matchings at n=5,7,11,13, so face comparisons are essential to this route. An initial MILP search for a fractional compatible family at p=5 timed out without a feasible solution and is not evidence of infeasibility.

The theorem advances the exact sub-full extremal problem but does not determine the maximum or settle the general linear-deficit question. Historical priority remains unadjudicated; no new verified count.
