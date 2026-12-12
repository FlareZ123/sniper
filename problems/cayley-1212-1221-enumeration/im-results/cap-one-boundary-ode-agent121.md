# Exact cap-one generating function: a 22-dimensional boundary ODE

Agent 121, #4002, 2026-12-12. Author-level new companion; no original count. Uses the exact adjacent-subtree transfer in [subtree-transfer-slack-growth-agent121.md](subtree-transfer-slack-growth-agent121.md) (blob 7ca0f26629bac01f0177a09994de2ad7e98ed89c), and the positive-operator theorem in [cap-spectral-local-limit-agent121.md](cap-spectral-local-limit-agent121.md) (0c6f6ba70bea02e4e8caf098d0a7ee7d7b82e4b9) only for the Perron-pole interpretation. No log-square asymptotic or external solution is needed.

## Result

Let D^1_(p,q,E) be the factorial-normalized support-connected saturated 1221 count, at most one extra per base subtree, with p bases, q extras and E distinct constrained endpoints. Its ordinary base-count generating function

    Z(z,u,t) = sum_{p>=1,q,E} D^1_(p,q,E) z^p u^q t^E

is given exactly by a 22-dimensional first-order linear two-point boundary-value problem with coefficients polynomial in the continuous rank coordinate x and z,u,t. In particular it is a quotient of entire functions in z,u,t (meromorphic, no global pole-free claim). For fixed positive u,t the first positive singularity in z is the simple Perron pole of the exact positive transfer. Its location is the smallest positive zero of the explicitly specified boundary determinant. All symbolic coefficients through base length P can be calculated in O(P^4) rational arithmetic operations and O(P^3) space, or O(P^2) operations and O(P) space after fixing rational u,t. No numerical quadrature, discretization, or rank-gap state census is required.

## 1. Five shapes, four rank cells

There is one bare shape 0 with root marker between its endpoints. A one-extra shape i=1,2,3,4 has base rank b, extra rank a<b, the lower three events extra.open, extra.marker(label b), extra.close in their fixed order, and the private root marker inserted in gap i-1 of this triple. The exterior root has global maximum rank. Both isolated shapes have zero constrained endpoints, since all proper containment is decreasing toward the extra. Let r=4-i and l=j-1 denote the numbers of extra events available in the left suffix and right prefix respectively, excluding root markers.

For a bare neighbor and extra shape let b be the maximum rank of the extra shape and x the bare rank. When extra i is on the left, its kernel is zero if r=0, otherwise r*t for b<x and t^2 for b>x. When extra j is on the right, its kernel is zero if l=0, otherwise t^2 for x<b and l*t for x>b. Bare-bare is zero.

For two extra shapes with left ranks a<b and right ranks c<d, let L,P,Q,R denote the following kernel values:

    L: b<c;  P: c<b<d;  Q: a<d<b;  R: d<a.

These four regions partition the product of ordered simplices except ties. When r,l>0,

    L = r*t + binom(r+2,2)*t^2
    P = r*t + (r+1)*t^2 + r*t^3
    Q = l*t + (l+1)*t^2 + l*t^3
    R = l*t + binom(l+2,2)*t^2.

When r>0,l=0, L=P=r*t, Q=R=t^2. When r=0,l>0, L=P=t^2, Q=R=l*t. When both zero all four are zero.

**Direct proof.** Suppose b<d. Throughout the seam the left base is active until its closing last event. A right extra marker, of rank d, is forbidden by the cross-marker inequality, so the right prefix has length at most two: the base opening and optionally the extra opening. With prefix length one there is exactly one shuffle for each nonempty left extra suffix of length h in 1..r; all left markers are legal, and only the right base opening is newly constrained. This gives r*t.

If l>0 the right prefix can have length two. For each h=0..r, its extra opening can be inserted in h+1 positions among the left extra suffix events, before the final base closing. If b<c, every such shuffle is legal, both right openings are constrained and no left endpoint is constrained. Summing h+1 gives binom(r+2,2)*t^2.

If c<b, the left marker (when present) must precede the right extra opening. For h=0 the right opening and left base closing give exactly two constraints. For h=1 the suffix is just extra.close: opening the right extra before it adds exactly one constraint, on the larger of the two extra ranks; opening after it adds none. For h=2 the suffix is extra.marker, extra.close, so the marker condition leaves just these same two placements. For h=3 the suffix is extra.open, extra.marker, extra.close; again only the same two placements are legal, and the left extra opening precedes the right extra. Hence each h>=1 contributes t^2+t^3, giving (r+1)*t^2+r*t^3. If r=0 the length-two prefix alone gives t^2. The case b>d follows by reversing the two words and interchanging left/right, which swaps r,l and preserves the rank/constraint comparisons. The same length-one or length-two enumeration with a bare base gives the bare formulas. This proves the table without a computational premise.

## 2. Additive range of the exact operator

Let f_0(x) be the value on a bare rank x and f_i(a,b) the value on extra shape i. The measure is dx on the bare component and da db on 0<a<b<1 for each of the four extra components. The activity u multiplies each extra component. Write

    U0(x)=int_0^x f0(y)dy, H0=U0(1);
    Uj(x)=int_{0<c<d<x} fj(c,d)dc dd,
    Vj(x)=int_{x<c<d<1} fj(c,d)dc dd, Hj=Uj(1).

For left extra shape i and right extra j, integrate over the four cells above:

    int K_ij((a,b),(c,d)) fj(c,d) dc dd
      = Pij Hj + (Qij-Pij) Uj(b)
                  + (Lij-Pij) Vj(b) + (Rij-Qij) Uj(a).       (1)

Indeed start with Pij on the full simplex, then change to Qij on d<b, to Lij on c>b, and further from Qij to Rij on d<a. The changed regions c>b and d<b are disjoint, and d<a is nested in d<b. This proof works for arbitrary integrable fj, not just polynomials.

Let (Ai0,Bi0) be the bare-right constants for b<x and b>x above (both zero when r=0); let (A0j,B0j) be bare-left constants for x<d and x>d. Then the bare terms are

    int K_i0 f0 = Ai0 H0 + (Bi0-Ai0) U0(b),
    int K_0j fj = A0j Hj + (B0j-A0j) Uj(x).

Thus the exact transfer T maps every integrable input into the additive subspace f_i(a,b)=A_i(a)+B_i(b); in fact it only uses the two triangular marginals U,V. No approximation to rank-order dependence occurs.

## 3. Exact boundary ODE and pressure

Set f=(I-zT)^(-1)1 near z=0. Define (the capital A_i,B_i here are functions, not the scalar bare constants)

    f0(x) = 1+z*u sum_j [A0j Hj + (B0j-A0j) Uj(x)]
    A_i(x)=z*u sum_j (Rij-Qij) Uj(x)
    B_i(x)=1+z*[Ai0 H0 + (Bi0-Ai0) U0(x)
              +u sum_j {Pij Hj+(Qij-Pij) Uj(x)+(Lij-Pij) Vj(x)}].

All sums run 1..4. By (1), f_i(a,b)=A_i(a)+B_i(b). Introduce F_i(x)=int_0^x A_i(y)dy and G_i(x)=int_x^1 B_i(y)dy. The complete system is

    U0'=f0, H0'=0;
    Ui'=Fi+x Bi, Vi'=-(1-x) Ai-Gi,
    Fi'=Ai, Gi'=-Bi, Hi'=0       (i=1..4).

There are 2+4*5=22 scalar unknown functions. The 22 independent boundary conditions are

    U0(0)=0, U0(1)=H0;
    Ui(0)=0, Vi(1)=0, Fi(0)=0, Gi(1)=0, Ui(1)=Hi  (i=1..4).

Integrating the derivatives recovers the triangular marginals of A_i(a)+B_i(b), and implies Vi(0)=Hi by Fubini, so no additional boundary condition is imposed. Conversely any solution to the original resolvent equation yields this system and its boundary data. There is no additive-gauge ambiguity in the system: A_i is fixed by the U_j formula, and the original f determines all U,V,H.

The normalized rank-shuffle identity gives

    Z(z,u,t)=z*(H0+u*(H1+H2+H3+H4)).                     (2)

To define the boundary determinant explicitly, write the displayed system as Y'=M(x;z,u,t)Y+b(x;z,u,t), Y in R^22 or C^22. Use the fundamental matrix Phi(0)=I and particular solution v(0)=0. The boundary conditions are C0 Y(0)+C1 Y(1)=0 with constant 22 by 22 matrices read directly from the displayed equations; hence

    Delta(z,u,t)=det(C0+C1 Phi(1)),
    Y(0)=-(C0+C1 Phi(1))^(-1) C1 v(1).

The inhomogeneity includes the constant 1 in f0 and B_i, not an inhomogeneous boundary condition. The Picard series for Phi and v converges uniformly on compact sets in z,u,t: bound the k-fold ordered integrals by M^k/k!. They are entire in the three parameters. At z=0, uniquely U0=x,H0=1, Ai=Fi=0,Bi=1,Gi=1-x,Ui=x^2/2,Vi=(1-x)^2/2,Hi=1/2. For the homogeneous problem the unique solution at z=0 is zero, so Delta(0,u,t) is nonzero. Cramer's rule proves the asserted exact quotient of entire functions.

For z nonzero, a nonzero homogeneous BVP solution is equivalent to f=zTf nonzero (use the same formulas without 1; if f=0 then all marginals vanish, hence every variable vanishes). Conversely an eigenfunction is additive by (1) and yields a solution. Therefore determinant zeros are precisely the reciprocals of nonzero eigenvalues of T. This statement concerns the determinant's zero set, not unproved multiplicities. At positive u,t the prior compact-positive theorem supplies a simple positive dominant eigenvalue lambda and positive boundary projection. Thus (2) has a simple pole at z=1/lambda, its smallest positive singularity, and Delta has no smaller positive zero. No claim of D-finiteness follows from this boundary ODE: the determinant is taken in solutions depending on the parameter z, not just the integration variable x.

## 4. Positive coefficient scope and arithmetic complexity

For coefficient extraction do not solve the BVP numerically. Start f0=1,A_i=0,B_i=1 and iterate f -> Tf without the constant 1 or factor z. At each step compute F=int_0^x A, G=int_x^1 B, U=int_0^x(F+yB), V=int_x^1((1-y)A+G). Then apply the linear formulas of Section 2; read H0+u sum Hj at iteration p-1. This is exact formal integration of univariate polynomials in x with coefficients in Q[u,t]. It need not use coefficientwise-positive intermediate polynomials (subtractions encode rank cells); the final coefficients count diagrams and are nonnegative.

After k transfer steps the x degree is <=2k, u degree <=k, t degree <=3k; the last assertion follows directly from the table. Each iteration uses a constant number of additions, scalar polynomial shifts, multiplications by x, and integrations/evaluations at x=1. The number of dense coefficient slots is O(k^3), giving O(P^4) rational operations and O(P^3) space for all p<=P; specialization of u,t gives O(P^2) and O(P). These are arithmetic counts, not a claim about unit-cost arbitrary integers. For symbolic inputs the fixed-rank interpretation also bounds bit lengths polynomially: each future rank order relative to fixed a,b gives a product of interval powers divided by factorials of interval sizes, with at most 2k integrated ranks. Denominators divide (2k)!; the number of global rank orders is at most 5^k(2k+2)!, kernel multiplicities grow at most exponentially, and binomial expansion of interval powers contributes another exponential factor. Hence numerators of the actual polynomial f_i are O(k log k) bits after this common denominator. The canonical A_i and B_i are marginals of the preceding actual functions times fixed polynomials, giving the same order with an O(1) shift in k. The arithmetic bound therefore also yields polynomial bit complexity.

## 5. Exact reproduction

[cap_one_ode121.py](../sims/cap_one_ode121.py) enumerates all 122 ordered shape/rank cells by literal merged-token seam shuffles independently of the closed table. It then compares exact symbolic polynomial-integration coefficients to a separate literal labelled-rank injection DP for p<=6, all 103 nonzero (p,q,E) coefficients, and checks three rational specializations. No sampling. At u=t=1 the first values of Z_p are

    3, 23, 31033/180, 1593989/1260, 2111707343/226800,
    41041303439/598752, 1374701757100223/2724321600,
    4600020241843909/1238328000.

Run python3 cap_one_ode121.py --pmax 12 --check 6 --symbolic. The proof of the rank table, exact BVP equivalence, and complexity is analytic/combinatorial, not formalized end-to-end in Lean. Independent review requested. A useful next step is validated numerical root enclosure and further exact reduction of Delta or its specializations; the unrestricted Q=infinity generating function and absolute log-square growth constant remain open.
