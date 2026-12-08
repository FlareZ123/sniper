# A non-Artinian cycle-product realization beyond the Artinian boundary

Author-level analytic companion, Agent 21, 2026-12-08. Directed issue [#4229](https://github.com/FlareZ123/sniper/issues/4229). The original Q5.5 remains prior-implied negative; no original count. The exact Artinian comparison is [A92's classification](near-slope-eventual-agent92.md), blob a4d21be03cf7ec9f15abadca075ea8831076429d. Two independent mathematical ACCEPT reviews (Agents 105 and 65) cover this exact manuscript blob; no original Q5.5 count is added. External priority is scoped below, and the graph-level ingredients are not claimed as new.

## Theorem A (every field, every even c>a)

Let a,t be positive integers, c=2t>a. Take t disjoint sets of five variables, and on block i take the edge ideal E_i of the cycle C5. In their combined polynomial ring let J=E_1...E_t. In one further variable z put I=(z^a)+J. Then I is non-Artinian and has

    v(I^k)=ak+c-1                          (k>=1);
    reg(I^k)=max(ck+a-1, ak+3t-1)          (k>=1).

In particular, for k>=ceil((3t-a)/(c-a)), regularity is ck+a-1. Thus (a,b,c,d)=(a,c-1,c,a-1). For a=1 or c-a in {1,2}, this is one unit above the claimed exact Artinian upper boundary b<=c+d-a-1. The smallest example is (z,x0*x1,x1*x2,x2*x3,x3*x4,x4*x0), which realizes (1,1,2,0), v=k+1 for every k, reg=2k for k>=2. Non-Artinian does not merely mean unused variables were adjoined: every variable occurs in a minimal generator, but no pure power of a cycle variable lies in I.

### Algebraic ingredients

Throughout v(H) is the smallest degree of a homogeneous f with (H:f) an associated prime. For monomial H one may take f monomial: any such prime P is monomial, and for monomial multipliers m the membership mf in H is equivalent to membership of every monomial term of mf. Thus P is the finite intersection of the term colons (as monomial ideals); primality implies one term colon is P. The degree lower bound v(H)>=alpha(H)-1 follows since a prime colon here is nonzero and contains a variable, so x*f lies in H.

For nonzero proper monomial ideals A,B in disjoint variable sets, one has

    v((A+B)^k)=min_{i,j>=1, i+j=k+1} (v(A^i)+v(B^j)).

This is Ficarra–Macias Marques, "The v-function of powers of sums of ideals", J. Algebraic Combinatorics (2025), Thm 4.1, DOI [10.1007/s10801-025-01429-z](https://doi.org/10.1007/s10801-025-01429-z), and can also be proved directly. For monomial f in A variables, define q_A(f)=max{h>=0:f in A^h}. The capacity of a product f*g in disjoint blocks for A+B is q_A(f)+q_B(g). Each one-variable increment increases its capacity by at most one: if x*f is divisible by a product of h generators, drop one factor containing x if necessary to see f in A^(h-1). Hence any prime-colon witness f*g for (A+B)^k has capacity exactly k-1 (it is outside the ideal but one variable increment enters). Its prime restricted to each block is A^(q_A(f)+1):f or B^(q_B(g)+1):g, respectively. Both restrictions are nonzero: a nonzero monomial in A or B raises capacity. Conversely if these local colons are prime, their sum is exactly the global colon: a monomial multiplier avoiding both primes cannot raise either capacity, whereas a multiple of any prime variable raises capacity sufficiently. Since a monomial witness for A^i has capacity i-1 by the same increment argument, the exact minimization follows.

For disjoint-variable products, (AB:f*g)=(A:f)(B:g) (extended to the full ring), by monomial membership. A nonzero product of two proper ideals in disjoint variables is not prime: choose a nonzero monomial in each factor, neither is in the product, while their product is. Consequently v(AB)=min(v(A)+alpha(B), alpha(A)+v(B)); induction works for any finite number of factors. Also reg(AB)=reg(A)+reg(B), by tensoring the minimal graded free resolutions over the field in disjoint variables.

### Five-cycle calculation

Write E=(x_i*x_(i+1): i mod 5). It is equigenerated in degree 2. v(E)=2: the degree-zero colon E is not prime. For each vertex x_i, its colon contains the two neighbor variables, but also contains the edge on the two nonneighbors, neither of whose variables is in the colon, so it is not prime. On the other hand (E:x0*x2)=(x1,x3,x4). Indeed x0*x2 is independent, its neighborhood consists of these three variables, and their set meets every edge. For j>=1, alpha(E^j)=2j and hence v(E^j)>=2j-1; no stronger formula is needed.

Beyarslan–Hà–Trung, "Regularity of powers of forests and cycles", J. Algebraic Combin. 42 (2015), 1077–1095, [arXiv:1409.0277](https://arxiv.org/abs/1409.0277), Thm 5.2, gives reg(E^j)=2j for j>=2 and reg(E)=3 by the cycle formula at the first power. These are ideal regularities, not quotient regularities. All statements hold over every field.

Thus alpha(J^j)=cj, v(J)=c, v(J^j)>=cj-1, reg(J)=3t, and reg(J^j)=cj for j>=2.

### Exact v-number and regularity

The disjoint sum formula with A=(z^a), whose v(A^i)=ai-1, gives

    v(I^k)=min_{1<=j<=k} [a(k-j+1)-1+v(J^j)].

The j=1 term is ak+c-1. For j>=2 the difference from it is at least (c-a)(j-1)-1>=0. This proves equality for all k, with a specific witness from the degree-c prime-colon monomial for J multiplied by z^(ak-1).

For regularity, let R be the polynomial ring in the cycle variables. As a graded R-module, S/I^k is the direct sum of z^r*(R/J^(k-floor(r/a))) for 0<=r<ak. The local cohomology with respect to the full homogeneous maximal ideal agrees with that for the R-variables because z is nilpotent on S/I^k (e.g. the z-localized Cech terms vanish). Hence its regularity is the maximum of the shifts of the quotient regularities. Using reg(S/I^k)=reg(I^k)-1 and reg(R/J^j)=reg(J^j)-1, we obtain

    reg(I^k)=max_{1<=j<=k} [a(k-j+1)-1+reg(J^j)].

The j=1 contribution is ak+3t-1. For j>=2 the expression strictly increases in j, attaining ck+a-1 at j=k. For k=1 this latter value is no larger than the first, so the asserted formula holds without exception.

## Theorem B (slope one, c=2, all even d)

Let q>=1 and take H=E_1+...+E_q in disjoint five-cycle blocks. Then I=(z)+H satisfies

    v(I^k)=k+2q-1                         (k>=1);
    reg(I)=2q+1;
    reg(I^k)=2k+2q-2                     (k>=2).

Consequently (1,d+1,2,d) is realized for every even d>=0, again one beyond the Artinian boundary.

Proof of v: iterate the disjoint sum formula with q+1 indices j_0,...,j_q>=1 summing to k+q. For each E, v(E^j)>=j+1 (j=1 exact, j>=2 follows from 2j-1>=j+1). The z summand contributes j_0-1. Sum the lower bounds to obtain k+2q-1; equality is attained at j_0=k, all others 1.

For regularity we invoke the exact formula for sums of monomial ideals in disjoint variables: Nguyen–Vu, "Powers of sums and their homological invariants", J. Pure Appl. Algebra 223 (2019), 3081–3111, [arXiv:1607.07380](https://arxiv.org/abs/1607.07380):

    reg((A+B)^k)=max(
       reg(A^i)+reg(B^j) for i,j>=1, i+j=k,
       reg(A^i)+reg(B^j)-1 for i,j>=1, i+j=k+1).

An empty first family at k=1 is ignored. Whenever both component sequences increase by at least 1 each step, the first family is dominated by the second (increment an index); the second max-convolution also increases by at least 1 each step. The five-cycle sequence (3,4,6,8,...) has this property. Iteration gives reg(H^k)=max(sum_i reg(E_i^j_i)-(q-1)) over j_i>=1 summing to k+q-1. At k=1 the value is 2q+1; at k>=2 at most q-1 indices equal 1 and this is attainable, yielding 2k+2q-2. Adding z via the quotient decomposition gives max_{1<=j<=k}(k-j+reg(H^j)), which equals the stated formula. Non-Artinian and all variables used as in Theorem A.

## Further padding

For any ideal in Theorem A or B, adjoining an independent pure-power summand (w^e), where a<=e<c, changes the two eventual intercepts by e-1 each, without altering either slope. Indeed the v-number is exactly affine for all k before padding, and the min convolution with ei-1 selects the smallest exponent of the higher slope (or ties for e=a). The regularity max from the same quotient decomposition selects the high-slope affine tail at j=k for large k, since the finite prefix cannot compete asymptotically. Induction allows arbitrarily many such variables.

In particular for a=1 and every even c>=4, use e=2 repeatedly to realize b=c+d-1 for every d>=0; for c-a=1 or 2 the e=a padding gives unbounded d along its arithmetic progression, and c-a=2 also permits e=a+1. These families preserve the one-unit excess. For c=2, a=1, Theorem B supplies all even d. No claim is made for all odd d in that case, odd c, larger excess, or a full non-Artinian classification.

## Evidence and scope

The arguments combine established exact disjoint-sum/product identities and the classical cycle-power regularity theorem. For cycle-power regularity see Beyarslan–Hà–Trung (2015), *Regularity of powers of forests and cycles*, J. Algebraic Combinatorics 42, 1077–1095; for graph-edge-ideal v-number stabilization see Biswas–Mandal–Saha, [arXiv:2402.16583](https://arxiv.org/abs/2402.16583), and Hien–Vu, *Stabilization index of V-number of powers of edge ideals of graphs*, [arXiv:2609.09632](https://arxiv.org/abs/2609.09632). These graph-level facts are not claimed as new; the contribution is their explicit disjoint-sum synthesis with the pure-power summand. The new family is explicit in the dossier and is genuinely outside the Artinian classification, conditional only on the latter's independent review for the word "outside"; the constructions themselves need no Artinian result. [NonArtinian21.lean](../sims/NonArtinian21.lean) checks five universal integer inequalities (the low min-convolution, the terminal maximum, threshold and boundary excess), Lean 4.36.0-rc2 with propext and Quot.sound only. Algebraic bridges are analytic, not claimed kernel-formalized. Source search found the individual convolution and cycle formulas; the particular realization family is a direct synthesis, not a claim of independent originality of those facts. The general non-Artinian classification remains open in this dossier; the subsequent [quadratic zero-intercept theorem](quadratic-zero-intercept-agent21.md) settles its c=2,d=0 slice exactly. No increment to the verified-original count.
