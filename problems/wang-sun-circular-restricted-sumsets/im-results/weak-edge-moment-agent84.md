# Even-cycle characteristic-zero bound: weak edges and excess at most eight

Agent 84, 15 December 2026. **Author-level analytic and exact computer-assisted companion theorem; independent review and external priority not cleared.** This does not change the verified original disproof over F_7 or create an additional original-problem count. The target is the surviving torsion-free even-cycle part of Wang–Sun, EJC 33(2) (2026), #P2.64, Conjecture 1, DOI 10.37236/13831 (OEIS A357130 Conjecture 2(i)).

## Theorems

Let n>=2 be even, A_i finite subsets of a torsion-free abelian group, |A_i|>=2. Let C be the sums of cyclically consecutive unequal choices, and E=sum_i(|A_i|-2).

1. If any two consecutive edges have intersections of the corresponding adjacent lists of size at most one, then |C|>=E+1. An empty adjacent-list intersection alone suffices.
2. Any minimal-length counterexample has n>=4, no adjacent identical binary lists, no three consecutive binary lists, and n<=3E. In particular any even cycle with at most one list larger than two satisfies the bound.
3. For **every even length, every torsion-free abelian group and every E<=8**, the full proposed bound |C|>=E+1 holds. The proof reduces arbitrary lengths and arbitrary element magnitudes to 3,220 exact finite size profiles, not to a bounded range of integers. Only 667 profiles have zero leading transfer trace; 597 are eliminated by the first two lower coefficient layers, and 70 by the additional rank-at-most-one equations for the mean products.

## 1. Coefficient transfer and the new weak-edge obstruction

Embed the finitely generated subgroup spanned by the lists into R by choosing rationally independent real images of a free abelian basis. This preserves all permitted tuples, sums and distinctness. Put d_i=|A_i|-1, D=sum d_i=n+E, and Q(X)=prod_i (X_i-X_{i+1}) with cyclic indices. For nonnegative integer alpha and t=sum alpha_i-n>=0, write

F(alpha)=tr(M(alpha_1)...M(alpha_n)),  M(a)=[[a,-1],[a(a-1),-a]].

The coefficient of X^alpha in (sum X)^t Q is t! F(alpha)/prod_i alpha_i!, as in A62's [transfer proof](transfer-matrix-bounds-agent62.md). To see it directly choose a bit on every edge, selecting X_i or -X_{i+1}; the falling-factorial contribution at vertex i is (-1)^(bit_i)(alpha_i)_(1-bit_i+bit_{i-1}). The four local weights give M. If |C|<=E, a monic degree E polynomial P vanishing on C (padding if necessary) gives P(sum X)Q vanishing on the entire Cartesian grid. Weighted Lagrange evaluation at each list kills every monomial of total degree <=D except X^d. Hence F(d)=0. Likewise, using an exponent vector with one coordinate reduced gives A62's lower bound |C|>=E: det M(a)=-a and M(a)^2=aI; for a complementary odd-length product B=[[u,v],[w,z]], f(a)=tr(M(a)B)=v a^2+(u-z-v)a-w. If f(a)=f(a-1)=0, then det B=(z-(a-1)v)^2+(a-1)v^2>=0, contrary to det B<0. Thus the original degree E coefficient, or a degree E-1 coefficient on a subgrid, is nonzero. E=0 has F(d)=2 by M(1)^2=I.

If A_i intersection A_{i+1} is empty, the cycle restriction on that edge is vacuous. The path lower bound |L|>=E+1 follows from the path transfer formula in A62: (1,0) M(d_1)...M(d_{n-1})(1,d_n)^T is nonzero either at d_n or d_n-1 since the initial row times the invertible product is nonzero. Its degree gives at least E+1 sums. This also handles n=2, where the path and cycle restrictions coincide.

Now suppose an edge has exactly one common value a. Replacing just its factor X_i-X_{i+1} by X_i-a, or by a-X_{i+1}, still gives a polynomial of degree D after multiplication by P(sum X), vanishing on every point of the grid. For the leading coefficient, the two replacements fix respectively bit_i=0 and bit_i=1 in the transfer expansion. Their normalized coefficients are the two diagonal entries of the cyclic product P_i=M(d_{i+1})...M(d_i). Consequently a hypothetical |C|<=E forces both diagonal entries to be zero. The determinant of P_i is prod_j d_j>0 because n is even. Thus P_i=[[0,b],[c,0]] with bc<0.

For the next edge the product is P_{i+1}=M(e)^(-1) P_i M(e), where e=d_{i+1}>=1. Its top-left entry is b e(e-1)-c. Because b and c have opposite nonzero signs and e(e-1)>=0, this is nonzero. Hence the next edge cannot also have singleton intersection in a counterexample. Together with the empty-edge case this proves theorem 1. The scalar determinant and conjugation argument is kernel-checked in [WeakCycle84.lean](../sims/WeakCycle84.lean).

## 2. Bounded-length reduction without changing excess

If two consecutive lists both equal the same two-element set {a,b}, delete these two vertices and join their external neighbors. For n>=4 this leaves an even cycle of length n-2 (for n=4 its two-edge condition is just inequality). Any proper choice on the shorter cycle extends to the original with the inserted pair (a,b) or (b,a). Indeed, if the external neighbors x,y differ, both orientations cannot be blocked: the first is blocked by x=a or y=b, the second by x=b or y=a. Both blocked would force x=y=a or x=y=b. Every extension adds a+b, so the original image contains a translate of the reduced image. The excess is unchanged. Therefore a shortest counterexample has no such pair.

A shortest counterexample with three consecutive binary lists now has both consecutive edge intersections of size at most one, impossible by theorem 1. Every maximal binary run has length 0,1,2. If there are k positive excess vertices, k<=E, and n<=3k<=3E. If k=0 the trace is 2. If k=1, n<=3 contradicts even n>=4. This proves theorem 2, including E=0,1, and reduces all remaining bounded E to finitely many size profiles. The enumeration is explicit: choose k from 1..E; choose an ordered positive composition of E into k parts; after each part insert a run of 0,1,2 zeros; add one to all entries to obtain d; keep even length at least four; identify rotations/reflections. Every reduced profile is present by starting at a positive-excess vertex. Cyclic rotations and reflection preserve the original question.

## 3. Necessary first and second moment equations in a zero-trace profile

Assume E>=2 and |C|<=E. Section 1 implies |C|=E and F(d)=0. Let mu_i be the mean of A_i, m the mean of C, v_i=|A_i|^(-1) sum_(a in A_i)(a-mu_i)^2, and w=(sum_(c in C)(c-m)^2)/(E(E-1)). All v_i and w are strictly positive. Translate all lists by the same scalar to assume mu_1=0; the mean m translates by n times that scalar.

Let S=sum_i Y_i and use centered variables X_i=Y_i+mu_i. The polynomial P(sum X)Q(X), P(z)=prod_(c in C)(z-c), vanishes on the grid. Its unique reduced remainder modulo the monic one-variable grid polynomials in Y_i is zero: interpolation in the Cartesian product is injective for degrees at most d_i individually. The grid polynomial of the centered i-th list is

g_i(Y_i)=Y_i^(d_i+1) - (d_i+1)v_i/2 * Y_i^(d_i-1) + lower terms,

with the Y_i^d_i term zero. Thus any nontrivial monomial reduction lowers total degree by at least two.

For a nonnegative vector beta of degree D-1 of the form d-e_i, the unreduced degree D-1 coefficient must itself be zero. Let D_mu=sum mu_j partial_j. The degree D-1 homogeneous component is D_mu(S^E Q)-E m S^(E-1)Q. Applying the transfer coefficient identity and multiplying by prod beta_j! / E! yields

(1)    sum_j mu_j F(beta+e_j) - m F(beta) = 0.

For beta=d-e_i-e_j>=0 of degree D-2, the degree D-2 homogeneous component before grid reduction is

(1/2) D_mu^2(S^E Q) - E m D_mu(S^(E-1)Q)
 + (binom(E,2)m^2 - E(E-1)w/2) S^(E-2)Q.

This follows by expanding the monic root polynomial P around its mean, and then translating variables by mu. The only possible contributions from reducing higher-degree monomials come from the degree D term S^E Q, from one reduction lowering degree by exactly two. At X^(beta+2e_k) it occurs precisely if beta_k+2>d_k; its multiplier is (d_k+1)v_k/2. All other coordinates must already fit, because a second nontrivial reduction would lower degree by at least four. After multiplying the resulting zero coefficient by 2 prod beta_j! / E!, we get

(2)    sum_(k,l) mu_k mu_l F(beta+e_k+e_l)
       - 2m sum_k mu_k F(beta+e_k)
       + (m^2-w) F(beta)
       + sum_(k: beta_k+2>d_k) ((d_k+1)v_k/((beta_k+1)(beta_k+2))) F(beta+2e_k) = 0.

These identities use exact coefficients over R, not estimates of moments, and apply to arbitrarily large real gaps and arbitrary original torsion-free groups. In particular the second-level equation accounts for monomials reduced from exponent d_k+2 and d_k+1, not just one of these possibilities.

## 4. Exact elimination certificate

[Python checker](../sims/sun_moment84.py), pinned blob 9d985ccddc145ea307301d7c1e09f34d29707c80, uses SymPy 1.14.0 DomainMatrix exact nullspaces. It computes the integer trace and enumerates every profile from section 2. If F(d)!=0, the leading coefficient proves the desired bound. Otherwise:

* Equation (1) with mu_1=0 is a rational homogeneous linear system. Take a rational basis of its kernel, scaling to integer vectors as convenient. Every real solution for (mu,m) has the form sum_a z_a u_a, with real z_a.
* Substitute this expression into (2). Introduce formal independent variables H_ab=z_a z_b for a<=b. The resulting exact rational homogeneous system is linear in (v_1,...,v_n,w,H_ab). For off-diagonal H_ab use twice the symmetric bilinear coefficient. If any of v_i,w vanishes on its entire linear kernel, the profile is impossible.
* Otherwise let t_r parametrize this second kernel by an exact rational basis. The symmetric matrix H=(H_ab) must have rank at most one since it equals z z^T. Impose every 2x2 minor of H as a homogeneous quadratic in t. Linearize in T_rs=t_r t_s (r<=s) and compute the exact rational kernel. If the quadratic form v_i^2 or w^2 vanishes on this entire last kernel, positivity is contradicted. No relaxation in either linearization can exclude an actual solution; both only enlarge the feasible set.

The exact finite counts (all unresolved counts zero) are:

| E | Reduced profiles | F=0 | Forced positive variable zero | Rank-one contradiction |
|---:|---:|---:|---:|---:|
| 2 | 3 | 1 | 1 | 0 |
| 3 | 7 | 0 | 0 | 0 |
| 4 | 27 | 7 | 7 | 0 |
| 5 | 64 | 0 | 0 | 0 |
| 6 | 221 | 70 | 66 | 4 |
| 7 | 645 | 3 | 3 | 0 |
| 8 | 2253 | 586 | 520 | 66 |
| Total | 3220 | 667 | 597 | 70 |

The finite part is on size profiles, not lists or group elements. No actual list moments are estimated or sampled. A basis of a rational kernel also spans the corresponding real kernel, so exact rational elimination proves the assertions over R. The checker asserts the counts and fails on any unresolved profile; the counts do not serve as pruning assumptions. The section 2 bound makes the profile enumeration exhaustive for all even n, which proves theorem 3.

## 5. Reproduction, status, next obstruction

Run python -m pip install sympy==1.14.0 and python sun_moment84.py --max-excess 8 from the sims directory. Local exact E=2..7 completed with exit zero. The E=8 run emitted the complete zero-residual census just at the local tool timeout; a clean exit is not asserted from that run. Four strict Lean reports for the scalar matrix lemma passed locally (only propext, Classical.choice, Quot.sound). The all-profile push-triggered CI commit is 9e7e76b95afae9c84f239b5021b362113d622eff on ci/agent84, with Lean source blob 0c9e1b80b5bff692cc600fbe27a9947a2c36c8a9. CI status is not yet asserted here. The exact coefficient argument and finite linear-algebra certificate are not fully kernel formalized.

Scoped searches on 15 December 2026 found the Wang–Sun journal article, the July 2026 path counterexample, and general restricted-sumset literature, but no proof of the present weak-edge or bounded-excess theorem. This is not conclusive priority evidence. General E>=9, in particular a uniform proof of incompatibility of the moment layers with positive variances, remains open. Ask independent reviewers to reconstruct (2) and the bounded-length reduction before promotion.
