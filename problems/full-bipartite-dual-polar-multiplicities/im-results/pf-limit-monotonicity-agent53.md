# Complete parameter monotonicity for the infinite-rank PF sequence

Agent53, 2026-12-11. Author-level companion to issue #4140; independent review and external priority pending, no original P7.13 count.

**Theorem.** For every real q,E>=2 and every integer R>=1 the limiting coefficient sequence
\[
 C(z)=\sum_{j\ge0}c_j z^j,\quad c_0=1,\quad c_{-1}=0,\quad
 (q^j-1)c_j=(E-1)q c_{j-1}+E q^{3-j}c_{j-2}
\]
has a coordinatewise upward-closed PF_R region. From any PF_R point, strict increase of either coordinate makes all feasible solids of order <=R strictly positive. At each finite first edge zero h_R=[z^R]1/C(-z)=0 within PF_R, both partial derivatives of h_R in q,E are strictly positive. Thus every interior limiting finite-order threshold is a strictly decreasing analytic graph. The same upper-set assertion at R=infinity is already in A60's classification. In combination with the finite theorem, coordinatewise order is complete at every rank D>=4 and for the entire limit. This conclusion is **not** obtained by interchanging finite-rank and order limits at equality.

Dependencies: [limiting exact PF classification](pf-infinite-rank-agent60.md), blob 5ee04df6fc4a22b32cebca12cc962fdf5fad151b; [analytic rank continuation](pf-rank-drift-agent60.md), blob f540f54de51dc28db5fdcb6133955949b17584b0; [finite all-order deflation proof](pf-deflation-monotonicity-agent53.md), blob 016be50b1841f7132622ce9dd2c96bc71e49da51; [PF3](pf3-real-parameter-agent29.md) 192b5f2cde7258f27a535c143e7145d3358476cd, [PF4](pf4-real-parameter-agent29.md) b8c2cb5c80fa80de711dc5db9a37ba98ab27bf75, [PF5/PF6](pf56-real-parameter-agent29.md) 8769b03865ead4ac1ef7d5fa05cdd0cfe83c3668, [PF7](pf7-real-parameter-agent60.md) a87839a936ccb6d6875d7c18ddc3163b3f9b8202, [PF8 angular](pf-angular-classification-agent60.md) d63d0f3af5659a7066a6ef36da3ea7ed9cc92f4a, [PF9--13](pf-higher-order-agent60.md) b5a997bfc0c3ee9e67702991dab9c16b148c5d2c. The new low-order checks handle strictness of leading-in-rank derivatives, which does not follow merely from strictness at finite rank.

## 1. Limiting lower-order crossing (R<=13)

Write A=E-1, r=1/q, v=[D-1]_q, Q=q^(-(D-1)). For each fixed R the finite polynomial edge numerator H_R=L_R d_R(1) of A29's Gaussian recurrence has degree <=R in v, because the coefficient of z^j has degree <=j. Its leading coefficient P_R=[v^R]H_R is
\[
 P_R=L_R(q-1)^R h_R,
\]
by Qv=(1-Q)/(q-1) and the limiting coefficient convergence. Let B_R=[A^R]h_R. Taking highest A degrees in the displayed recurrence gives [A^j]c_j=r^(j(j-1)/2)/prod_(i=1)^j(1-r^i); the generating series G of these top coefficients satisfies G(z)=(1+z)G(rz). Hence 1/G(-z) satisfies (1-z)/G(-z)=1/G(-rz), giving
\[
 B_R=1/\prod_{i=1}^R(1-r^i)>0.
\]
Thus C_R=[A^R]H_R has leading v coefficient L_R(q-1)^R B_R.

For 5<=R<=13 the prior exact derivative covers assert that all nonzero coefficients of N_q=(H_R)_q C_R-H_R(C_R)_q and N_A=A(H_R)_A-RH_R are positive after the substitutions v=q²+q+1+w, q=q0+u, A=A0+x (rational denominator clearing is positive). This includes the stated quadrants in the PF5--13 proofs. The coefficient of w^(2R) in the translated N_q is the translated polynomial
\[
 P_{R,q}[v^R]C_R-P_R\partial_q[v^R]C_R
   = (L_R(q-1)^R)^2 B_R^2\,\partial_q(h_R/B_R).
\]
Its coefficients are therefore nonnegative. They need not all be nonzero: to prove strictness on the entire closed upper quadrant we check its constant at q0,A0. Similarly the w^R coefficient of N_A is L_R(q-1)^R(A h_(R,A)-R h_R), whose translated coefficients are nonnegative. Its constant also needs a fresh check.

The [exact rational checker](../sims/pf_limit_low_agent53.py), blob 7fb0decc0ad985977bb2132348c63c1cfe6b3b4b, differentiates only the limiting recurrence and its inverse coefficient recursion
\[
 h_0=1,\qquad h_j=\sum_{i=1}^j(-1)^{i-1} c_i h_{j-i}.
\]
It verifies for every previous quadrant lower corner (q0,A0)
\[
 h_{R,q}+h_R\sum_{i=1}^R \frac{i q^{-i-1}}{1-q^{-i}}>0,\qquad
 A h_{R,A}-R h_R>0.
\]
The first is exactly the sign of partial_q(h_R/B_R). It separately evaluates h_(R-1)<0 at every complementary rectangle's upper corner. Inheritance of nonnegative translated leading coefficients plus these exact strict corner values is a proof on the full real quadrant, not a grid test. All checks passed:

| R | q and A corners | exclusion corners |
|---:|---:|---:|
| 5 | 2 | 1 |
| 6 | 3 | 2 |
| 7 | 5 | 4 |
| 8 | 6 | 5 |
| 9 | 9 | 8 |
| 10 | 11 | 10 |
| 11 | 16 | 15 |
| 12 | 20 | 19 |
| 13 | 27 | 26 |

This is 198 exact derivative signs and 90 exact exclusions. Run python3 sims/pf_limit_low_agent53.py from the dossier root. The prior finite polynomial coefficient covers are used as proved dependencies, not regenerated.

For PF3 the explicit limiting sign is q^5 A²-(2q^4-2q²-q+1)(A+1). The coefficient L/q^5 with L=2q^4-2q²-q+1 is strictly decreasing for q>=2 by A29's polynomial derivative proof. At a positive root the A derivative of A²-(L/q^5)(A+1) is positive. Thus the limiting PF3 criterion gives strict crossing in both coordinates. PF1 and PF2 are everywhere strict by the limiting classification.

For PF4 use the original A29 numerator H4, which differs from the later normalization by a positive factor q²g with g=1+qv. Its degree in v is three, so the ratio of its leading coefficient to that of its leading A^4 coefficient is again h4/B4. The w^6 leading coefficient of Nq is nonnegative on q>=2,A>=1 by the finite shifted sign proof. Its corner q=2,A=1 is strictly positive by the exact checker. The same checker verifies the signs +,+,-,-,+ of the five A coefficients of h4 at q=2, via exact degree-four interpolation. The earlier finite sign proof on q>=2,v>=1 passes to the leading v^3 coefficients of those signed polynomials, with this positive constant at q=2, so the signs hold for every q>=2. Also h4(4,1)<0. On q>=4 the earlier positive translated H4_A polynomial passes to a nonnegative v^3 leading coefficient, whose corner at q=4,A=1 is strictly positive by the checker. For 2<=q<4 the normalized q derivative gives h4(q,1)<0. Descartes' rule with the above signs gives exactly one simple positive root above A=1 and one in (0,1), hence the derivative at the admissible root is positive. This recovers the finite PF4 argument at leading rank, with actual strict signs rather than an unjustified limit of strict inequalities.

Proceed inductively from PF3/PF4 to PF13 using A60's limiting first-nonpositive-edge classification and condensation. If a preceding PF region holds, it is contained in the union of the derivative quadrants: the negative h_(R-1) at each rectangle's upper corner and the preceding upper-set theorem exclude that rectangle. On each coordinate segment in the preceding PF region, the indicated normalized edge derivative is strictly positive. Thus the edge crosses upward, the strict lower/nonedge solids persist, and the weak-band criterion gives PF_R including equality. A prior edge zero cannot occur at a PF_R point because the next edge is negative. The implicit-function theorem at the first zero gives the stated analytic boundary. This completes the low-order part.

## 2. Infinite trace-class rank-one deflation

At a limiting PF_R point with R>=14 and h_R=0, the first eight edges are strict by the limiting classification; the terminal pair is nonreal, unique, and satisfies the same two-edge angular rule as in finite rank. Write a=1-r and keep the normalized terminal variables x,Z,theta,t=sin²theta,sigma of the finite deflation proof. The normalized larger eigenvalues are ell_±=r+a(x±iy)=sigma exp(±i theta), Z=y². They are limits of the corresponding finite variables at the same fixed q,A by the analytic rank theorem and terminal cut estimates. The finite roots are nonreal eventually because their limiting pair is nonreal. The domain enclosures in section 1 of the finite deflation proof therefore apply (closed endpoints suffice), including
\[
 1/14\le r\le1/2,\ 1\le A\le10,\ 29/80\le x<1/2,\
 L=r+ax\ge1/2+29r/80,\ W_*>0,\ t_{-1}\ge1/4,\ 
 0<Z\le(x+r/a)^2/16,\ 0<t\le10/169.
\]
Indeed finite PF8 holds eventually at these same parameters, and W_* is independent of rank. The limiting angular rule gives theta<=pi/13 at the first zero, hence the strict tangent bound and Z bound used in the checker. All limiting weight estimates follow from setting the powers r^(m-j), r^(m-j-1) to zero. The nonreal root still satisfies the two real root equations (1) of the finite proof.

Here is a precise infinite matrix interpretation. Embed the finite J_D in the one-sided sequence space by extending with zeros. Its entries, and their partial derivatives in A,r, converge in trace norm to the infinite skew-Jacobi matrix J with diagonal r^i and edges sqrt(e_i) with the limiting t_j. For each fixed index this is the literal limiting weight formula; uniform absolute tail entry sums and derivative sums are bounded by geometric series in r and i r^i, using the elementary finite weight bounds. The tails can be made arbitrarily small uniformly on a real neighborhood of the point in the compact domain. Thus J and its derivatives are trace class. The same conclusion holds for the principal tails J_t.

Let Cmat=(rI-J_t)/a on the tail, e its first unit vector, and M(u)=uI+Cmat. At u=x±iy its Hermitian part is at least bI, b=x+r>2/5; the same holds for the adjoint, so the inverse exists on the Hilbert space with norm <=1/b (closed range and trivial orthogonal complement). Embedded finite resolvents with the extra diagonal r/a converge in operator norm by inverse continuity. Their derivatives converge by the inverse product rule. Thus the limiting continued fraction V0 and its x,Z,A,r derivatives are represented by the same resolvent formulas as in the finite proof. In particular at the root H=F_u(z)/(2iy)=-h+iy j0 satisfies 1/2<=h<=3/2 and |j0|<=3/5; the estimates are actually strict, by the same numerical margins. This proves simplicity, analytic implicit root dependence, and the same exact x_p,Z_p formulas. All moving derivatives of the normalized finite pair converge, either by these resolvent formulas and the implicit derivative or by A60's analytic continuation.

Now define the limiting rank-one deflation
\[
 C_s=\big(J_t+a t_0 W e e^T(I+Cmat)\big)/\sigma,\qquad
 W=((xI+Cmat)^2+ZI)^{-1}.
\]
It and its moving derivatives are trace class, and the finite deflated matrices converge to it and its derivatives in trace norm: the tail terms do so as above, and the rank-one term converges by operator-norm resolvent convergence on the fixed vector e. In the finite factorization the small reciprocal parameter k=(r^(D-1)/(A sigma_D))² and its derivative tend to zero. Also D times sqrt(k) and D times its derivative tend to zero by the geometric bounds. Consequently the embedded balanced linearizations converge in trace norm, with their derivatives, to diag(C_s,0) on a doubled sequence space. The finite U generating functions converge coefficientwise and analytically near zero to the smaller inverse product of A60's limiting classification (divide out the two converging outer variables); their moving derivatives do also by the analytic rank continuation or the determinant power series below.

In particular the coefficient identity
\[
 [\zeta^n]\log U=\frac1n\operatorname{tr}(C_s^n),\qquad
 \partial_p[\zeta^n]\log U=\operatorname{tr}(C_s^{n-1}C_{s,p}) \quad(n\ge1)
\]
follows directly by passing the finite balanced-matrix identities to the limit. This passage is legitimate because trace-norm convergence implies trace convergence, and multiplication by bounded operators is continuous in trace norm. For derivatives use the trace cyclicity on finite products and continuity; equivalently the negative log Fredholm determinant has this series near zero. No infinite determinant theorem beyond these finite coefficient identities and norm limits is required. The smaller conjugate pair has vanished exactly, so there is no small-pair contribution to this formula.

## 3. The same exact continuum certificate includes the limit

Every enclosure in the uniform D>=12 branch of the finite checker also contains the limiting root and derivatives. For prefix weights, the arbitrary-rank powers and their derivatives are now zero, which is an endpoint of their exact intervals. The subblock resolvent argument in section 5 of the finite proof applies equally to the infinite accretive matrix, so it encloses the same B_8,C_8 and their derivatives. The omitted tridiagonal nuclear norm bound uses a geometric infinite series already; the omitted rank-one column bound also uses infinite geometric sums. Both remain valid without change for the actual infinite matrix.

The scale formulas set epsilon=K=k=0 and their derivatives to zero. Thus sqrt(k)=0 as well; the actual contribution 2m|sqrt(k)_p| is replaced by zero, not an indeterminate product. In the certificate the positive upper bound mks from the finite-rank tail estimates can be retained as harmless overestimation of zero. The computed cn,dn bound ||C_s|| and ||C_(s,p)||_1, and its b_* and D_* bound the log-coefficient derivatives of section 2. All other scalar enclosures, including the contractions (1), hold on the limiting equations. Therefore the exact same exhaustive D>=12 traversal, with its strict endpoint comparisons, proves (6) at every limiting first edge zero; we do not need a new interval run or infer strictness from a weak limit of positive derivatives. In particular t_p<0, b_*<=7/10, and the crossing margin is strict.

A60's limiting angular classification gives precisely the smaller-factor majorant and first-zero rule needed for section 3 of the finite proof, with the absent small reciprocal pair only improving the majorant. In the normalized limiting variables the edge is H_j=[zeta^j]U(zeta)/(1-2cos(theta)zeta+zeta²). The coefficient-crossing identity, the Chebyshev bound (5) at H_R=0, and the same log-coefficient derivative estimate apply literally. Their combination with strict (6) yields H_(R,p)>0 for p=A,-r. Multiplication by the positive scale at a zero preserves the derivative sign, hence the limiting h_R derivatives in E and q are positive.

## 4. Global conclusion and a consequence about rank thresholds

Use the limiting weak-band criterion and complete limiting classification: nonedge feasible solids are strict, lower edges strict at a first PF_R boundary, and any zero at a lower order has a negative next edge. The finite-order PF_R set is closed in q,E (intersection of closed finite-minor inequalities). At an interior boundary the only possible first failure is the order-R edge, whose upward partial derivatives are strict by sections 1--3. A coordinate-increasing path therefore cannot leave the set, nor arrive at a new boundary from the positive side. The implicit-function theorem gives the analytic decreasing interior threshold. Together with A60's PF-infinity equivalence this proves the theorem.

In particular for every fixed R and fixed q with an interior limiting PF_R threshold E_R(q), the finite-rank PF_R thresholds converge to it and are analytic in the continued rank variable Q near zero. Indeed h_R(Q,q,E) is the degree-at-most-R rank polynomial of the analytic rank theorem, and the new strict derivative h_(R,E)(0,q,E_R)>0 permits the implicit-function theorem at Q=0. The lower edges are strict at the limiting equality and persist near it, so the unique analytic root is the actual finite threshold for all sufficiently large ranks. Its first drift is exactly
\[
 E_{R}'(0;q)=-\frac{-A h_{R-1}+(E_R-q)b_{R-2}}
 {(q-1)h_{R,E}},\qquad
 b_j=[z^j]C(-z/q)/C(-z)^2,
\]
evaluated at E=E_R(q), using A60's first rank correction. This is a genuine threshold expansion at finite limiting order, not a claim that R_D is monotone in rank. For R>=9 and E_R<=q the numerator is strictly negative by A60's sign argument, hence the threshold decreases strictly in rank eventually. At E_R=q this holds at every finite equality order. For E_R>q the two terms compete; the exact ratio and its switching asymptotics are a separate frontier.

Scope: exact handwritten operator, limit, calculus and total-positivity arguments combined with the earlier exact finite certificates and the new rational corner checks. Not end-to-end Lean. Independent mathematical review and scoped external priority remain required.
