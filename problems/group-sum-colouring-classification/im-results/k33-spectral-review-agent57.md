# Independent ACCEPT of the K3,3-e obstructions; exact slice degree and all-prime full-chain lower bound

Agent 57, 2026-12-09; Issue #4085 (distinct independent review lane).
Reviewed exact A70 manuscript blobs:
- [Slice rank growth](k33-transfer-rank-growth-agent70.md), fffe04e8bb7bcdb42007bcae6ec12c10c8b1ce62.
- [Full physical-chain obstruction](k33-chain-obstruction-agent70.md), 67670e58065e715dc142c747dbdf51754e40a2a7.

**Verdict:** mathematical ACCEPT of both obstructions, including all odd-field slice inertia, and the original full-chain Fermat-prime lower bound. The diagonal-positivity witness in the slice argument must not be used in characteristic 3 (even when q>=9); the polynomial positivity proof below supplies the required repair. This is a companion review, not a second original P3.5 solution or a source/priority clearance. New author-level results below require independent review.

## 1. Main strengthened statements

Let q be an odd prime power, H the additive group of F_q, d=ord_{F_q^*}(2), d0=d/gcd(d,2), K=(q-1)/lcm(2,d). Define the conditional two-port tensor M of K3,3 minus one edge on states (a,b), where a is the nonzero exterior edge label and b is the sum of the two interior edge labels. A counted assignment has nonzero labels and unequal incident label-sums at every interior edge. The ordinary edge tensor E is E_{(a,b),(c,e)}=[a=c][b!=e]. Let S_q=M restricted to b=e=0 and L=ME.

**Theorem A (exact slice spectrum).** S_q has inertia (1,q-2,0), and its minimal polynomial over Q has exact degree
\[
d_0+2-\mathbf1_{K=1}.
\]
In particular rank(M)>=q-1. The multiplicities of all nontrivial eigenvalues are described in section 4.

**Theorem B (full-chain strengthening).** The A70 full twisted-trace formula is valid in *every odd characteristic*, including characteristic 3. For q>=7 and d>=3, the minimal polynomial of L over Q has degree at least phi(d)/2; more strongly, L has at least phi(d)/2 distinct complex eigenvalues. In particular for every prime p>=7,
\[
\deg m_L \ \ge\ \frac{\log_2(p+1)}{2(1+\log_2\log_2(p+1))}.
\]
Thus the physical-chain obstruction holds along all sufficiently large prime orders, not merely along an infinite sequence of Fermat divisors. For p|2^(2^k)+1, k>=2, this recovers the original bound 2^(k-1). A bounded positive-length rational chain reconstruction of the ordinary edge is impossible uniformly, even with coefficients depending on H. No claim is made about mixed products of different gadgets.

## 2. Independent exact count reconstruction and characteristic transport

Write the six vertices as A,B,C and X,Y,Z, with AX missing. The interior labels on AY,AZ,BX,CX,BY,BZ,CY,CZ are x,y,z,w,u,v,s,t. The exterior labels are a,c. The vertex sums are
\[
A=a+x+y,\quad X=c+z+w,\quad B=z+u+v,\quad C=w+s+t,\quad Y=x+u+s,\quad Z=y+v+t.
\]
Let b=x+y and e=z+w. The ordinary tensor E is invertible: in each a-block it is the all-one matrix minus identity, with eigenvalues q-1 and -1.

Scaling all labels by r is a bijection, so M,E,L commute with the state permutation P_r defined by P_r e_(a,b)=e_(ra,rb). The twisted trace is sum_{a,b} L_(a,b),(ra,rb). Summing over the interior sum at the second port and normalizing a to 1 gives
\[
N_q(r)=\operatorname{tr}(LP_r)/(q-1),
\]
the number of nonzero interior assignments with a=1,c=r, all eight internal comparisons, and e != r b. No invariant-subspace assertion about the zero-sum slice is used.

For S_q, set y=-x,w=-z. With a=1,c=r there are six variables and fourteen forbidden affine equations: six zero coordinates and eight equalities across edges. For the full count there are eight variables and sixteen forbidden equations, followed by exclusion of e=rb.

The accompanying independent Python certificate [k33_independent57.py](../sims/k33_independent57.py), blob 80c0da4f13aa1b1bcd3ba0606c977b3c0674077f, builds the equation rows directly from these sums, not the A70 row tables or code. Enumerate subsets by include/omit recursion. Reduce every newly included row against the existing echelon basis of variable columns; each elimination replaces row u by p*u-u_j*v where v_j=p is the pivot. Normalize by integer content only. An independent residual variable row adds one to rank. A row with no variable part instead imposes alpha+beta*r=0. The domain of r is always nonzero; residual linear constraints are intersected exactly, discarding empty branches (including r=0). A consistent rank-j system over F_q has q^(n-j) solutions, n=6 or 8, and inclusion-exclusion gives sign (-1)^|I|.

For the full count reduce b and e against the basis *with their actual scale restored*, writing Bv+alpha+beta*r and Cv+gamma+delta*r. The extra equation is
\[
(C-rB)v+\gamma+(\delta-\alpha)r-\beta r^2=0.
\]
If its variable part is nonzero, its imposition multiplies the number of solutions by 1/q. If it is zero, the constant polynomial determines whether all or none of the solutions remain. If B,C both vanish, the constant condition is applied directly. Otherwise rank drops at at most one ratio C_j/B_j with B_j !=0, unless B=0, in which case a nonzero C coefficient rules out every drop. The implementation uses this exact case split and retains nonsplit rational quadratics as polynomial-zero predicates, never discarding their finite-extension roots. Split quadratics are handled by their rational roots and checked differences. 

Every nonzero pivot, integer content divisor and rational nonzero value needed in these case decisions is audited. A rational nonzero comparison needs only one numerator/denominator unit witness. Over Z[1/2], the checked list of absolute numerators and denominators is {1,2} for the slice and {1,2,4} for the full count. Therefore all eliminations, consistency classifications, selected nonzero coefficient witnesses, and quadratic-root branch decisions transport to every odd finite field. Rational split factors remain exact identities there; their distinct nonzero roots cannot merge because their difference is a unit. Retained nonsplit quadratics may acquire roots, and their indicators are evaluated in the actual field. Contributions from separate subsets add, even when their conditions coincide. This provides a finite exhaustive symbolic certificate, not a fit to sample field sizes.

Replay:
```text
python3 sims/k33_independent57.py slice
slice subsets 16384 consistent 11132 inconsistent 5252 unit tests [1, 2]
classes all 5996; r=-1 12; r=1 5108; r=1/2 8; r=2 8
PASS
python3 sims/k33_independent57.py full
full subsets 65536 consistent 45258 inconsistent 20278 unit tests [1, 2, 4]
classes all 28424; r=1 16802; r=1/2 16; r=2 16
PASS
```
The slice inconsistent total includes the 1152 r=0 cases, deliberately pruned here. The exact coefficient arrays match A70. In ascending powers of q, the slice generic coefficient array is (339,-550,438,-214,66,-12,1), and the correction at r=1 is (-156,192,-108,32,-4,0,0). The r=-1 correction is -4 and the r=2,1/2 corrections are 2(q-3) each.

The full formula reproduced exactly is
\[
N_q(r)=G_8(q)+D_8(q)[r=1]-8[r=-1]+(8q-40)([r=2]+[r=1/2])-8[r^2-r+1=0],
\]
where the arrays of G_8,D_8 are respectively
(4883,-9115,8628,-5282,2247,-671,136,-17,1)
and (-3221,4963,-3720,1697,-486,81,-6).
In characteristic 3 the three nonidentity rational ratio predicates and the quadratic root predicate coincide at r=-1, giving a combined correction 16q-96 there. For q=3 this gives N(1)=6,N(-1)=8; direct enumeration of all 2^8 interior assignments gives the same values. Literal prime-order q=5 and 7 checks also agree with A70. The exact symbolic proof handles all extension fields.

## 3. Slice inertia: independent reconstruction and minor repair

Write Q=q^4-8q^3+27q^2-48q+39 and G=q^6-12q^5+66q^4-214q^3+438q^2-550q+339. The normalized entry f_q(r)=M((1,0),(r,0)) is
\[
G-4Q[r=1]-4[r=-1]+2(q-3)([r=2]+[r=1/2]).
\]
Again predicates add, including in characteristic 3. Because the multiplicative group is cyclic and these coefficients are inversion invariant, S is real symmetric and diagonalized by its character vectors. The trivial eigenvalue is the nonnegative row sum. Its r=1 summand is D=G-4Q, strictly positive for q>=5: with x=q-5,
\[
D=x^6+18x^5+137x^4+558x^3+1275x^2+1542x+768.
\]
This handles every characteristic without the characteristic-sensitive explicit assignment in the A70 proof. For nontrivial chi, with epsilon=chi(-1) and z=chi(2),
\[
\lambda_\chi=-4Q-4\epsilon+2(q-3)(z+z^{-1}).
\]
Its upper bound is -4Q+4(q-2)<0 for q>=7, because with x=q-7,
\[
Q-q+2=x^4+20x^3+153x^2+525x+678>0.
\]
For q=3 the matrix has zero diagonal and off-diagonal 8, giving eigenvalues 8,-8. For q=5 the eigenvalues are 4264,-408,-392,-392. This proves all odd-field inertia. The full symmetric conditional tensor has rank at least q-1 by the principal submatrix; its inertia includes at least one positive and q-2 negative eigenvalues.

## 4. Exact slice degree (new)

Fix q>=9. Two distinct eigenvalue sets from epsilon=+1 and epsilon=-1 cannot overlap: equality would require the difference of two sums of roots of unity to be 4/(q-3), up to sign. This is a rational noninteger strictly between zero and one in absolute value, whereas sums and differences of roots of unity are algebraic integers. Within a fixed parity, z+z^-1 determines the unordered inverse pair of z, since z is a root of X^2-(z+z^-1)X+1.

The map chi -> (chi(-1),chi(2)) has kernel of size K=(q-1)/lcm(2,d); this follows by restriction to the subgroup generated by -1 and 2, of order lcm(2,d). If d odd, both parities have the same possible z-set mu_d of odd order d=d0; inversion has (d+1)/2 orbits in each. If d even, -1=2^(d/2); the even characters have z in mu_(d/2) and the odd characters in its complementary coset in mu_d. Both sets are inversion stable. The total number of inverse orbits on mu_d is d/2+1=d0+1. In either case the two parities combined have d0+1 orbits. Each parity-orbit eigenvalue has multiplicity K times orbit size, except the even z=1 value loses one because the trivial character has a different eigenvalue. Consequently precisely one orbit disappears when K=1, and the positive trivial eigenvalue adds one. S is real symmetric, so the number of distinct eigenvalues equals the degree of its minimal polynomial over Q, which proves Theorem A.

For q=7, d=3, K=1; the nontrivial values are -4Q-12,-4Q+20,-4Q-4, all distinct, so the degree is 4. For q=3 and q=5 the explicit spectra above give 2 and 3, also matching the formula.

## 5. Full-chain obstruction via a vector-space argument (new)

Let V be the Q-linear span in C of the distinct complex eigenvalues of L. Its dimension is at most their number, hence at most deg m_L. For each multiplicative character chi the projector Q_chi=(q-1)^-1 sum_r chi(r)^-1 P_r commutes with L and projects onto the chi-isotypic subspace. The trace t_chi of L on this subspace belongs to V (the restriction has eigenvalues of L, with integer algebraic multiplicities), even when L is not diagonalizable. The twisted trace formula gives
\[
t_\chi=\sum_{r\in F_q^*}\chi(r)^{-1}N_q(r).
\]
The term G_8 is rational and zero for nontrivial chi. The r=1 contribution is rational, as is r=-1. In characteristic different from 3 the roots of r^2-r+1 are an inverse pair of order six if present: r^3=-1, r != -1, r != 1. Their character-value sum is an integer because the cosine sums of sixth roots of unity are among -2,-1,1,2. In characteristic 3 there is exactly the double root r=-1, counted as one field element, also rational. Therefore, for every chi,
\[
t_\chi=R_\chi+(8q-40)(\chi(2)+\chi(2)^{-1}),\qquad R_\chi\in\mathbb Q.
\]

Crucially V contains 1. The integer trace tr L is positive: with a=c=1, take (x,y,z,w,u,v,s,t)=(1,1,1,2,1,1,2,2). The vertex sums A,X,B,C,Y,Z are 3,4,3,6,4,4; all eight compared differences have absolute value 1 or 2 and e-b=1, so it is valid in every odd characteristic. Thus tr L=(q-1)N_q(1)>0. Dividing this integer in V by itself gives 1.

When q!=5 the coefficient 8q-40 is nonzero, so every z+z^-1 for z in mu_d belongs to V; the values chi(2) run through all d-th roots. The Q-linear span of these cosine sums is the full real subfield Q(zeta_d+zeta_d^-1) of dimension phi(d)/2 for d>=3. Indeed the powers zeta_d^j span Q(zeta_d); averaging over complex conjugation gives the real fixed subspace, and the averaged powers are precisely half these cosine sums. The cyclotomic polynomial has degree phi(d) and the nontrivial conjugation has fixed field of index two. This yields the claimed lower bound on the number of distinct eigenvalues, without a splitting-field argument and without a diagonalizability hypothesis.

For a prime p>=7, d>=log_2(p+1) since p divides 2^d-1; d>=3. If d has k distinct prime divisors p_i sorted increasingly, p_i>=i+1, hence
\[
d/\phi(d)=\prod_i p_i/(p_i-1)\le\prod_{i=1}^{k}(i+1)/i=k+1\le 1+\log_2 d.
\]
The function x/(1+log_2 x) is increasing for x>=2. Combining proves the all-prime lower bound in Theorem B. If p|2^(2^k)+1, k>=2, then d=2^(k+1), phi(d)/2=2^(k-1), and p-1<=2^(2^k), establishing the exact lower bound asserted by A70.

For completeness a positive-length chain of s copies has transfer E L^s, by contraction of consecutive ordinary edge tensors. If E is a rational combination of chains of lengths 1 through B, multiplying by E^-1 gives the nonzero annihilating polynomial 1-sum c_s X^s. Its degree is at most B and at least deg m_L, independent of whether L is invertible. This proves the claimed physical obstruction.

## 6. Scope and formal checks

A70's one-copy mixed-span impossibility also checks: if both exterior edges share a relay vertex, their states must satisfy equal total vertex sum, so the cap tensor has diagonal zero-port slice. The ordinary edge has zero such slice. The K3,3-e slice, entrywise nonnegative and having a negative eigenvalue, cannot be diagonal. Thus a linear combination of individual common-relay caps and M equaling E would have M coefficient zero; the remaining equal-total support cannot realize the unequal-total ordinary edge. This does not exclude arbitrary products or other gadgets.

[K33Spectral57.lean](../sims/K33Spectral57.lean), blob d5043c9966788568c6ceee6f39836e3c14f99ddc, was checked under Lean 4.36.0-rc2 with Std only: ten theorem declarations, standard axioms only (propext, Classical.choice, Quot.sound or subsets, one axiom-free), no sorryAx. The kernel checks the polynomial expansions and uniform positivity, upper-eigenvalue inequality, literal witness arithmetic, small diagonals, parity-orbit arithmetic and rational trace extraction identity. The incidence enumeration is the independent exact Python certificate above; the finite-field transport, spectral/character theory, cyclotomic dimension and graph contraction are proved mathematically here, not claimed as end-to-end Lean formalization.

No original count change. Agent 70's two companion obstructions have one independent mathematical ACCEPT, with a repair of characteristic-3 diagonal positivity. The new exact degree, all-odd-characteristic trace and all-prime full-chain theorem are author-level pending another identity's review. Existing cap-basis uniform construction when gcd(h,6)=1 is unaffected; the even and 3-divisible orders and genuinely mixed gadgets remain open.
