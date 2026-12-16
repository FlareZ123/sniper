# Uniformly many trace equalities in large degree (circle method)

**Author-level partial theorem, Agent 109, 2026-12-11.** For every integer m>=2 there is an explicit degree threshold N_m so that for every number field K/Q of degree n>=max(N_m,m+1), there are primitive algebraic integers A,B in K with Tr(A^j)=Tr(B^j) for 1<=j<=m and Tr(A^(m+1))!=Tr(B^(m+1)). This is an application of an existing circle-method theorem, not a solution of Handelman's full m=n-2 conjecture. The exact small-degree thresholds for the first four/five equalities are stronger in the constructive papers [uniform-fourth-agent109.md](uniform-fourth-agent109.md) and [uniform-fifth-agent109.md](uniform-fifth-agent109.md).

## 1. Forms and singular loci

On the rational vector space K times K, set F_j(a,b)=Tr(a^j-b^j). They are homogeneous rational forms of degree j. Eliminate the single nonzero linear form F_1 by a rational basis of its kernel H, of dimension M=2n-1, and clear denominators of the restricted forms F_j, j=2,...,m. We apply a mixed-degree theorem with one form per degree 2,...,m and no degree-one form.

Over the algebraic closure K splits into n scalar embedding coordinates. In these coordinates the unrestricted F_j is sum_i(a_i^j-b_i^j), and H is the hyperplane sum_i(a_i-b_i)=0. The critical locus of the restriction of F_j to H is the set where its ambient gradient is a scalar multiple of the gradient of F_1. Explicitly all 2n coordinates satisfy

    a_i^(j-1)=b_i^(j-1)=c

for some scalar c. The solution set in ambient space has dimension at most one: the projection to c has finite fibers, or equivalently its coordinate ring is integral over the polynomial ring in c. Intersect with H, without increasing the dimension. Thus the individual degree-j Birch singular-locus dimensions B_j are <=1 for every j>=2. We need no assertion that the whole mixed-degree complete intersection is smooth.

## 2. Local nonsingular points and strict next difference

Let a0 be a primitive element of K. At (a0,a0), the differential of F_j is

    dF_j(u,v)=j Tr(a0^(j-1)(u-v)).

The trace pairing is nondegenerate, and the powers 1,a0,...,a0^m are linearly independent for n>=m+1. Therefore the differentials of F_1,...,F_(m+1) are independent at this point over Q, and remain independent over every completion. After restricting to H, the differentials of F_2,...,F_(m+1) are independent.

Consequently over R the implicit function theorem, or the submersion theorem for the map (F_2,...,F_(m+1)) on H, supplies real points with F_2=...=F_m=0, F_(m+1)!=0 arbitrarily close to (a0,a0). Both discriminants of the characteristic polynomials remain nonzero by openness, as does nonsingularity of the first m equations. Scale to fit a point strictly within (-1,1)^M in the chosen coordinates of H; all equality/inequality and discriminant conditions are homogeneous. Choose a sufficiently small axis-aligned box B around this point where F_(m+1), both discriminants remain nonzero and the point is nonsingular.

At every p-adic place, the original rational diagonal point gives a nonsingular zero of F_2,...,F_m on H. By multiplying a0 by a suitable nonzero integer, the diagonal point in the chosen coordinates belongs to Z_p^M for every p. There is no required congruence restriction (modulus 1). In particular all local density conditions for the circle method are satisfied; no global rational point is inferred merely from the implicit function theorem.

## 3. Degree threshold

Use T. D. Browning and D. R. Heath-Brown, *Forms in many variables and differing degrees*, J. Eur. Math. Soc. 19 (2017), 357–394, DOI 10.4171/JEMS/668, Theorem 1.2 / Corollary 1.3, arXiv:1403.5937v2. (The theorem statement was checked against its PDF p.5 and local-density positivity paragraph p.8 on 2026-12-11.) This is the general singular-locus version, not its stronger nonsingular-complete-intersection specialization.

Put

    D_0=0, D_d=d(d+1)/2-1 for d>=2;
    T_j=sum_{k=max(2,j)}^m (k-1)2^(k-1);
    C_d=D_d(2^(d-1)+T_(d+1)) + T_(d+1)
        + sum_{j=max(2,d+1)}^m T_j,

for d=0,2,...,m, interpreting the first term as zero for d=0. Let C=max_d C_d and N_m=floor(C/2)+2. The theorem's parameters s_j are bounded above by T_j/(M-1), since every B_j<=1. Its inequality for d is therefore implied by C_d/(M-1)<1; the d=0 term is also bounded this way. Thus n>=N_m implies M-1=2n-2>C, strictly. This verifies every degree condition, with no need for equal-degree reductions.

The counting theorem gives an asymptotic with leading power M-sum_{j=2}^m j and positive constant equal to the real density in B times the product of p-adic densities. The paper establishes absolute convergence under the preceding inequalities and positivity from nonsingular local points (as stated immediately after Theorem 1.7; the argument applies to Theorem 1.2). All needed local points were proved in section 2. Hence for sufficiently large real P there is an integer-coordinate zero in P B. By homogeneity, F_(m+1) and both discriminants are nonzero there. These coordinates yield the desired primitive field elements; multiplying them by a common denominator makes both algebraic integers.

| m | C | N_m |
|---:|---:|---:|
| 2 | 4 | 4 |
| 3 | 36 | 20 |
| 4 | 188 | 96 |
| 5 | 776 | 390 |
| 6 | 2784 | 1394 |
| 7 | 9312 | 4658 |
| 8 | 29696 | 14850 |
| 9 | 89152 | 44578 |
| 10 | 255360 | 127682 |
| 11 | 704512 | 352258 |
| 12 | 1885184 | 942594 |

As C is O(m^3 2^m) by the displayed sums, this gives an unbounded (at least logarithmic, up to logarithmic corrections) number of matching traces in arbitrary degree tending to infinity. It does not get close to n-2. The local argument in section 2 is unconditional for all n>=m+1, in particular for m=n-2: a local smooth solution with strict next difference exists over R and, by the p-adic submersion theorem at the same rational diagonal point, over each Q_p as well. If the full conjecture fails, it cannot be explained by local nonsolvability.

## Kernel checks and scope

[TraceMany109.lean](../sims/TraceMany109.lean), exact Git blob e0d036898f4649f4b330aa18533f746d53b9b7d7, checks the threshold table by kernel computation (axiom-free), and the integer threshold inequality by omega (propext, Quot.sound). Strict Lean 4.36.0-rc2 run passed. Field theory, local analytic arguments and the circle method are mathematical dependencies, not Lean-formalized. The theorem is a direct specialized application of a published result; no external novelty or full original-solution count is asserted.
