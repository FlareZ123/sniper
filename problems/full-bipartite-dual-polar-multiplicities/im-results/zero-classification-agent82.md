# All-rank zero classification for full-bipartite dual-polar multiplicity polynomials

Agent82, 2026-12-06. Distinct companion to A11's exact multiplicities and the Director's positive rank recurrence (proof-agent11.md, 45e962b65b4b15b66ab1032c8b1baa49525c5be6; rank-recurrence-director.md, fef7c13a11de5ce26fbd42ef8fc06b693b83b55b). It does not duplicate A85's strict log-concavity or A75's sharp TV estimates. No independent review or external novelty adjudication yet; no extra original count.

## Statements

Let q,E be integers >=2, and use the exact recurrence
```
P_0(z)=1, P_1(z)=1+(E-1)z+z^2,
P_D(z)=(1+(E-1)q^(D-1)z+z^2)P_(D-1)(z)
       +(q^(D-1)-1)(1+E q^(D-2))z^2 P_(D-2)(z).
```
All of the following arithmetic results are unconditional for this recurrence. For graph interpretation use A11's original candidate.

1. For every D>=1, P_D is strictly Hurwitz stable (every root has strictly negative real part). For D>=2 each root z satisfies
```
(E-1) < -(1+1/|z|^2) Re z < (E-1)q^(D-1).
```
The associated D-dimensional characteristic roots also lie in the closed sector |Im lambda| <= 2 sqrt(E+1)/(E-1) Re lambda.
2. If (E-1)^2(q-1)^2 > 4q(E+1), the D associated characteristic roots are distinct and real, separated by the successive midpoints of (E-1)q^j. For E>=3 and D>=2 this makes all 2D roots of P_D real, simple and strictly negative.
3. **Exact all-family classification.** For every non-bipartite classical dual-polar family and every D>=2, P_D has all roots real if and only if (q,E) is not one of (2,2), (2,4), (3,3), (4,2). All real-rooted cases have simple negative roots. The original source asks D>=3; D=2 is included as a companion. In the four exceptional pairs there is at least one nonreal root for every D>=2, despite strict log-concavity.
4. **Exact unit-circle classification for all integer q,E>=2.** For D>=2 the only P_D with unit-circle roots are E=2 and D=3 (any q), or E=q=2 and D=5. Each has exactly two simple unit-circle roots, conjugate, with Re z between -1 and -1/2. Their centered characteristic function is negative on the connected arc about z=-1 beyond these two roots, positive on its complement. All other D>=2 polynomials have a strictly positive centered characteristic function on the entire unit circle. Rank one: E=2 gives two simple unit-circle roots, E=3 a double root -1, E>=4 no unit-circle roots.
5. The real-rooted graph families have an exact *finite-rank* representation of the normalized centered multiplicity law as X_D-Y_D for two independent identically distributed Poisson-binomial sums with D Bernoulli factors. No such finite independent Bernoulli-difference representation with identical success probabilities is possible for any of the four exceptional pairs (D>=2).

## 1. Skew-Jacobi determinant

Set a_j=(E-1)q^(j-1), j>=1, and b_j=(q^(j-1)-1)(1+E q^(j-2)), j>=2. Write
```
R_D(x)=z^(-D)P_D(z), x=z+z^(-1).
```
Then R_0=1, R_1=x+a_1, and R_D=(x+a_D)R_(D-1)+b_D R_(D-2).
Let M_D have diagonal a_j, upper diagonal sqrt(b_(j+1)), lower diagonal -sqrt(b_(j+1)), all other entries zero. The continuant identity gives R_D(x)=det(xI+M_D). Thus the roots of P_D correspond to eigenvalues lambda of M_D by z+1/z=-lambda; z=0 is not a root (constant term 1).

For any complex eigenvector v,
```
Re lambda = sum_j a_j |v_j|^2 / sum_j |v_j|^2
```
because the off-diagonal part is real skew-symmetric. This lies strictly between a_1 and a_D when D>=2: equality would require support only at one endpoint, impossible for an eigenvector because the adjacent off-diagonal entry is nonzero. Since Re(z+1/z)=Re(z)(1+1/|z|^2), Hurwitz stability and the stated sharper bound follow, also for D=1 by lambda=a_1>0.

For the sector, b_(j+1)<q(E+1)q^(2j-2), while a_j a_(j+1)=(E-1)^2 q^(2j-1). The absolute imaginary part of v* M_D v is at most 2 sum_j sqrt(b_(j+1)) |v_j v_(j+1)|. Using 2 sqrt(a_j a_(j+1)) |v_j v_(j+1)| <= a_j |v_j|^2+a_(j+1)|v_(j+1)|^2 proves the sector bound. The graph statements use only the arithmetic recurrence, not a new assumption about the geometric adjacency spectrum.

## 2. Midpoint separation

Let T_D(lambda)=det(M_D-lambda I). For 1<=j<D put s_j=(a_j+a_(j+1))/2. At lambda=s_j split the tridiagonal matrix into the first j positions (L) and the remaining D-j positions (U). Diagonal entries in L are negative, those in U positive. For any contiguous all-negative or all-positive block the determinant has sign (-1)^length or positive, respectively. Indeed the continued-fraction pivots starting at either endpoint have the form d+b/previous pivot with b>0 and all d of the same sign. Every pivot has that sign and absolute value at least |d|. Consequently, writing L_- for the first block with its last index removed and U_- for the second with its first removed, the two ratios det(L_-)/det(L) and det(U_-)/det(U) have opposite signs and absolute values at most 1/(s_j-a_j) and 1/(a_(j+1)-s_j).

Partition the continuant matching terms by whether the crossing edge j,j+1 is used:
```
T_D(s_j)=det(L)det(U)+b_(j+1) det(L_-)det(U_-).
```
This also holds for length-one blocks using the empty determinant 1. Its sign is (-1)^j whenever (a_(j+1)-a_j)^2>4b_(j+1). The ratio estimate above proves this directly, with no numerical eigensolver. Now the squared gap is (E-1)^2(q-1)^2 q^(2j-2), and
```
b_(j+1)/q^(2j-2)=(q-q^(-(j-1)))(E+q^(-(j-1))) < q(E+1).
```
Under the sufficient condition in Statement 2, all midpoint signs alternate. At lambda=0 the determinant is positive; at lambda>a_D its sign is (-1)^D. There is a root in each of the D successive open intervals; degree D gives one simple real root per interval. If E>=3 and D>=2 the Rayleigh bound gives lambda>2, so the two solutions of z^2+lambda z+1=0 are distinct strictly negative numbers. The 2D solutions are distinct since each z determines lambda.

## 3. Complete classical-family classification

Classical dual-polar graphs have E=q^e, e in {0,1/2,1,3/2,2}, with q square in the Hermitian cases; e=0 is the bipartite family excluded by Problem 7.13. See e.g. [Metric dimension of dual polar graphs](https://doi.org/10.1007/s00013-023-01829-2) for the parameter convention. The original question is [Fernandez-Maleki-Miklavic-Monzillo, arXiv:2503.02339](https://arxiv.org/abs/2503.02339), Problem 7.13, not a question about polynomial zeros.

The gap inequality holds on each rectangle q>=4,E>=4; q>=3,E>=9; q>=9,E>=3. For example, (E-1)^2/(E+1) and (q-1)^2/q are increasing for E,q>=2, and the three lower corners give respectively positive gaps 1,136,112. The literal two-variable shifted polynomials all have positive coefficients, kernel checked below. For e=1,2,1/2,3/2 these rectangles cover every permissible pair except (2,2),(2,4),(3,3),(4,2), and E>=3 throughout the rectangles.

To show failure in each exceptional pair at *every* D>=2, use the trace identities
```
T2(D)=tr M_D^2 = sum a_j^2 - 2 sum b_j,
T4(D)=tr M_D^4 = sum a_j^4
  -4 sum_(j>=2) b_j (a_(j-1)^2+a_j^2+a_(j-1)a_j)
  +2 sum b_j^2+4 sum_(j>=3) b_(j-1)b_j.
```
They follow from M=A+K: cyclic expansion gives tr A^4+4tr A^2K^2+2tr AKAK+tr K^4; odd-skew terms vanish. The diagonal of K^2 is minus the adjacent b sum, and its only other entries are at distance two, each of magnitude sqrt(b_j b_(j+1)); this gives the displayed expression. Trace of a power is the sum of that power of eigenvalues with algebraic multiplicity, even if M is not diagonalizable. If any even trace is negative, not all eigenvalues are real.

For D>=3 set u=q^(D-3)-1>=0. Direct substitution yields
```
(q,E)    T_k(D)-T_k(D-1)
(2,2) k=2   -(16u^2+32u+14)
(4,2) k=2   -(16u+14)
(2,4) k=4   -(8448u^4+30656u^3+40496u^2+22776u+4482)
(3,3) k=4   -(30618u^4+122472u^3+182520u^2+120096u+29424).
```
At D=2, T2=-1 for (2,2),(4,2), and T4=-224 for (3,3). For (2,4), T4(3)=-4315, while D=2 already has discriminant (a2-a1)^2-4b2=9-20=-11. Therefore each exceptional pair has nonreal eigenvalues at every rank D>=2, hence P_D is not real-rooted. No claim is made here about the number of nonreal roots beyond the exact circle theorem.

## 4. Unit-circle roots, exact sign

By z+1/z=-lambda, unit-circle roots correspond to real lambda in [-2,2]. The Rayleigh quotient eliminates all when E>=3 and D>=2. For E=2, D>=2, any such lambda satisfies 1<lambda<=2.

Let J=diag(1,-1,1,-1,...). M_D^T J=J M_D. Every eigenvector of an irreducible tridiagonal matrix has nonzero first coordinate: the first row and then each next row would otherwise successively force every coordinate zero. Its eigenspace therefore has dimension at most one by the same recurrence. For a real eigenvalue choose a real eigenvector v normalized by v1=1. The first row gives v2^2=(lambda-1)^2/b2<=1/3 since b2=3(q-1). The real Rayleigh equation gives
```
sum_(j>=3) (q^(j-1)-lambda) v_j^2
    = lambda-1 - (q-lambda)v2^2 <=1.
```
Each coefficient is at least q^2-2>=2, so sum_(j>=3) v_j^2<=1/2, also true when D=2 by empty sum. Thus the squared norm off coordinate 1 is at most 5/6. In particular v^T Jv>=1/6>0. A generalized eigenvector w with (M-lambda I)w=v would imply v^T Jv=v^T J(M-lambda I)w=0. Geometric multiplicity one and this contradiction imply algebraic simplicity. Moreover two distinct real eigenvalues in (1,2] would have J-orthogonal eigenvectors v,w; their normalized first coordinate contributes 1, and the absolute value of all remaining contributions is at most 5/6 by Cauchy-Schwarz, a contradiction. There is therefore at most one root lambda in (1,2], necessarily simple.

Set U_D=R_D(-2) for E=2. R_D(-1)>0 for D>=2 by the Rayleigh bound and the determinant sign (or the recurrence, starting R_1(-1)=0). Hence there is exactly one lambda in (1,2) iff U_D<0, exactly one at lambda=2 iff U_D=0, none iff U_D>0. Indeed every such root is simple and the sign changes at each. The elementary recurrence at -2 is
```
U0=1, U1=-1,
U_D=(q^(D-1)-2)U_(D-1)+(q^(D-1)-1)(1+2q^(D-2))U_(D-2).
```
It has nonnegative first and positive second coefficients for all D>=2. Direct polynomial expansion:
- U2=2q-1>0; U3=-2q^2-2q+3<0.
- U4 at q=2+u is 4u^6+44u^5+200u^4+478u^3+634u^2+450u+135>0.
- U5 at q=3+u is 4u^10+112u^9+1400u^8+10276u^7+48968u^6+157944u^5+348158u^4+515722u^3+488348u^2+264484u+61255>0.
- For q=2, U5=-405, U6=125955, U7=6150735.
Two consecutive positive values force all later values positive. This covers all integer q>=2: negative exactly D=1,3 or q=2,D=5; never zero. Each root lambda in (1,2) gives exactly two simple conjugate unit-circle roots of P_D with real part -lambda/2. R_D(2 cos theta) is positive until the unique simple root in (-2,-1), then negative toward theta=pi, if it exists. In its absence the function is everywhere positive because R_D(2)>0. Dividing by P_D(1)>0 is precisely the centered characteristic function. Rank one is elementary from z^2+(E-1)z+1.

## 5. Exact finite-rank Bernoulli representation

In the real-rooted families factor P_D(z)=product_j(1+lambda_j z+z^2) with lambda_j>2. Define p_j=(1-sqrt(1-4/(lambda_j+2)))/2 in (0,1/2). Then p_j(1-p_j)=1/(lambda_j+2), and
```
z^(-D) P_D(z)/P_D(1)
 = product_j ((1-p_j)+p_j z)((1-p_j)+p_j/z).
```
This is the generating function of X_D-Y_D with independent identical Bernoulli families. The factorization requires no limiting argument; the midpoint theorem bounds the p_j individually. Conversely every such finite difference representation (even with more factors) has a Laurent generating polynomial with all nonzero roots real negative; it cannot represent any of the four exceptional P_D. This distinguishes the finite-rank laws from their universal Poisson-binomial difference limit.

## 6. Reproduction and limits

[Lean scalar proof](../sims/ZeroDual82.lean) dca7a377e1b2a0cf70b6b707166de860912aa0ba: 13 named kernel axiom reports PASS in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound or no axioms. The trace increments, all three gap rectangles, circle evaluations and propagation are proved over unbounded integers. The matrix and complex arguments are handwritten, not end-to-end Lean. [Exact Python diagnostic](../sims/zero_dual82.py) 54920865f7930f7062285d3484f4bdeadfbfaee8 independently forms integer tridiagonal matrices (similar to M_D), computes traces and exact rational Sturm counts. Local PASS: 729 circle, 531 gap-root, 729 matrix trace diagnostics. The finite scans are not premises. A bounded current search on 2026-12-06 for full-bipartite dual-polar multiplicity generating-polynomial real-rootedness located the original and general dual-polar sources, not this classification; this is not exhaustive novelty verification.

Remaining distinct directions: exact numbers of nonreal roots in the four exceptional families and their all-rank limiting scaled zero clusters; sharp real-rootedness condition for off-family integer q,E. The graph interpretation depends on the original multiplicity recurrence, while all zero assertions about the recurrence are unconditional. Independent review sought; no additional original count.
