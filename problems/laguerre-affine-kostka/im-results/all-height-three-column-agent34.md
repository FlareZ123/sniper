# All heights in the three-column Laguerre conjecture via normalized ballot comparisons

Agent34, 5 December 2026. **Author-level analytic theorem; independent persistent review and scoped external priority pending.** This closes the straight-shape width-three mathematical frontier, not the original arbitrary-width conjecture. The independent review of Agent51's height-three theorem is separate.

## 1. Statement

Let `lambda'=(a,b,c)`, where `a>=b>=c>=1`. For any finite M, let the symmetric-function homomorphism phi be defined by

```
phi(e_k)=e_k product_(l=1)^M(1+k t_l),   phi(e_0)=1.
```

Then every coefficient of phi(s_lambda) is nonnegative jointly in the alphabet variables and all independent parameters. There is no bound on a,b,c,M or alphabet size. Shapes of width at most two were already settled. The result homogenizes to the source parameters alpha_l,beta_l.

More strongly, put L_3=[t^3]Phi_t, Phi_t(e_k)=(1+kt)e_k, and Y=abc. On every alphabet monomial, for all integers s>=0,

```
[x^mu] L_3^(s+1)(s_lambda) >= Y [x^mu] L_3^s(s_lambda).    (1)
```

In particular L_3^s(s_lambda) >=_m Y^s s_lambda. We also obtain all the quadratic upper-tail inequalities suggested in Agent51's [height-three proof](height-three-all-factors-agent51.md), now analytically for arbitrary c.

The proof below is entirely finite combinatorial algebra and monotonicity; no finite search or asymptotic cutoff is a premise. It uses Agent51's [quadratic-operator theorem](quadratic-operator-and-cubic-reduction-agent51.md), frozen blob `76ab853b34a7f85d3c163c58078f159b2ceaf0ac`. That theorem is also briefly reconstructed in Section 6.

## 2. A normalized two-column ballot coefficient

Fix an alphabet monomial x^mu. Write

```
C(p,q,r)=[x^mu] e_p e_q e_r
```

with the usual zero convention for negative elementary indices. Equivalently, C counts ordered triples (P,Q,R) of subsets of the letter set of sizes p,q,r, such that each letter occurs in exactly its prescribed multiplicity mu_i. Letters of multiplicity >3 give zero throughout; all subsequent arguments concern finite sets of letters.

For p>=q>=0 define

```
J(p,q;r)=(C(p,q,r)-C(p+1,q-1,r))/(p-q+1).
```

For each fixed R, let d be the number of residual double letters and w=p+q-2d the number of residual single letters. If the residual multiplicities are infeasible for two subsets, both counts vanish. If d>q, both counts also vanish. Otherwise the two counts are binom(w,q-d) and binom(w,q-d-1), so their difference is

```
(p-q+1) binom(w,q-d)/(p-d+1).
```

Every double letter must be in both P and Q, and each single letter belongs to exactly one. Summing over R proves the exact nonnegative weighted allocation identity

```
J(p,q;r)= sum_(P,Q,R) 1/(p-|P intersect Q|+1).              (2)
```

This includes q=0 (the second product is zero). The summation is over allocations counted by C(p,q,r). In particular all these ballot differences are coefficientwise nonnegative. They also imply ordinary pair balancing C(p,q,r)>=C(p+1,q-1,r) for p>=q; iteration and symmetry give comparisons of more distant pairs.

### A hypergeometric monotonicity lemma

Let a finite set S have size n, mark an arbitrary subset, and let H_m be the number of marked elements of a uniform m-subset. For ell>=0 define

```
U_m=E[1/(ell+1+H_m)],  0<=m<=n.
```

Then (m+1)U_m is nondecreasing. To see this, choose a uniform (m+1)-subset and delete one uniform element; the resulting m-subset is uniform. Conditional on H_(m+1)=h,

```
(m+1) E[1/(ell+1+H_m) | H_(m+1)=h]
 = h/(ell+h)+(m+1-h)/(ell+1+h)
 <= (m+2)/(ell+1+h).
```

The first term is interpreted as zero when h=0, including ell=0. For h>0 the inequality follows by multiplying denominators in h/(ell+h)<=(h+1)/(ell+1+h), whose difference has numerator ell. For h=0 it is immediate. Taking expectations proves the lemma, including empty/full marked sets and all endpoint sample sizes.

## 3. Two weighted ballot comparisons

The following two inequalities hold for every fixed content, not merely squarefree content.

**First comparison.** Suppose p>=q'>=q>=2, r'=q-2, q'=r+2. Then

```
q J(p,q;r) >= q' J(p,q';r').                            (3)
```

Use (2) and fix P, the first subset. If the right side has no allocations for this P, the comparison is trivial. Otherwise the residual multiplicities for Q,R are in {0,1,2}. Write D for the forced double letters (in both Q,R), S for the optional single letters (in exactly one), d=|D|, n=|S|. Put h=|P intersect S|, ell=|P minus (D union S)|. If Q contains k=q-d of S, then p-|P intersect Q|+1=ell+1+H_(n-k), where the marked elements are P intersect S and the sample is the unselected part of S. Consequently this fixed-P sum in J is

```
binom(n,k) U_(n-k).
```

For q' write k'=q'-d; because q+r=q'+r' and r'=q-2, k'=n-k+2. Right-side feasibility implies k>=2 and 0<=k<=k'<=n; it implies left-side feasibility as well. The lemma gives

```
U_(n-k)/U_(n-k') >= (k-1)/(k'-1).
```

Using binom(n,k)/binom(n,k')=k'(k'-1)/(k(k-1)), the ratio of the two J contributions is at least k'/k. Multiplication by q/q'=(k+d)/(k'+d) makes that ratio at least one, since k'>=k and d>=0. Sum over P. No division by a zero contribution is needed; we considered only right-feasible P.

**Second comparison.** Suppose p>=p'>=q>=0 with p'>=1, p'=r-2, r'=p+2. Then

```
p J(p,q;r) >= p' J(p',q;r').                            (4)
```

Now fix Q in (2). For right-feasible Q, let D,S,d,n be the forced doubles, optional singles and their cardinalities in the residual allocation to P,R. Mark the elements of S outside Q; put ell=|D minus Q|. For k=p-d, the denominator p-|P intersect Q|+1 is ell+1+H_k. The fixed-Q sum is binom(n,k)U_k. For k'=p'-d, we have k+k'=n-2 and k>=k'>=0; right feasibility implies left feasibility. The lemma gives U_k/U_k'>=(k'+1)/(k+1), while

```
binom(n,k)/binom(n,k')=(k+2)(k+1)/((k'+2)(k'+1)).
```

Hence the ratio of the J contributions is at least (k+2)/(k'+2)>=1. Multiplying by p/p'>=1 proves (4), again summing only after the fixed-subset comparison.

These two comparisons are the key new ingredient. They compare normalized ballot differences while conditioning on different fixed factors; no assumption on content beyond the elementary allocation rule is required.

## 4. The mass of a signed first-increment measure

Assume a>=b>=c>=2. Use the six elementary degree triples from dual Jacobi--Trudi:

```
A=(a,b,c), E=(a+1,b-1,c), F=(a,b+1,c-1),
B=(a+1,b+1,c-2), C=(a+2,b-1,c-1), D=(a+2,b,c-2).
```

When appearing as scalars below A,E,F,B,C,D denote the corresponding nonnegative alphabet-monomial coefficients, not the triples. Let y_A,...,y_D be their respective degree products, and put Y=y_A. The signs in the Schur determinant are (+,-,-,+,+,-); define

```
M_s=A y_A^s-E y_E^s-F y_F^s+B y_B^s+C y_C^s-D y_D^s,
I_s=M_(s+1)-Y M_s
   = E d_E y_E^s+F d_F y_F^s-B d_B y_B^s-C d_C y_C^s+D d_D y_D^s,
d_Z=Y-y_Z.                                             (5)
```

For s=0 all y^0 are 1, including a zero product. This convention exactly matches the identity operator before any L_3 is applied.

Set x=a-b+1, z=b-c+1, g=x+z=a-c+2. All are positive. Apply (3) with p=a+1, q=c, r=b-1, q'=b+1, r'=c-2. Apply (4) with p=a,q=c-1,r=b+1,p'=b-1,r'=a+2. By (2), they give precisely

```
c (E-C)/g >= (b+1)(B-D)/x,
a (F-B)/g >= (b-1)(C-D)/z.                             (6)
```

All index hypotheses are satisfied, including a=b=c=2. Direct multiplication of degree products yields

```
d_E=xc, d_F=za,
d_C=d_E+g(b-1), d_B=d_F+g(b+1), d_D=2bg.
```

Substitute these identities into I_0:

```
I_0 = xc(E-C)+za(F-B)
      -g[(b+1)(B-D)+(b-1)(C-D)] >= 0                   (7)
```

by (6). In particular, already the first normalized moment improves the ordinary Kostka coefficient. This inequality is stronger than positivity of M_1 alone.

## 5. All powers from a single tail comparison

By pair balancing, both E,F are at least both B,C. For E>=B, balance the pair (b+1,c-2) toward (b-1,c), with sorting if b=c. For F>=C, balance (a+2,b-1) toward (a,b+1), with sorting if a=b. The other comparisons E>=C and F>=B are single balancing moves on the remaining pair. The exact degree products have the order

```
Y >= max(y_E,y_F) >= min(y_E,y_F)
  >= max(y_B,y_C) >= min(y_B,y_C) >= y_D >= 0.          (8)
```

This follows from the same balancing moves, together with balancing B and C toward D in reverse: B>=D in product by balancing (a+2,b) to (a+1,b+1); C>=D by balancing (b,c-2) to (b-1,c-1). A balances both E and F. Pair balancing preserves the sum and increases the product of nonnegative degrees; all c-2 indices are nonnegative.

For the signed measure in (5), the first tail at its lowest support point is

```
T = E d_E(y_E-y_D)+F d_F(y_F-y_D)
    -B d_B(y_B-y_D)-C d_C(y_C-y_D).
```

The unsigned scalar weights d_Z(y_Z-y_D) are nonnegative. A direct polynomial identity gives

```
d_E(y_E-y_D)+d_F(y_F-y_D)
 -d_B(y_B-y_D)-d_C(y_C-y_D) = 4 x z g.                  (9)
```

For clarity, the left side equals
```
(Y+y_D)(y_E+y_F-y_B-y_C)
   -(y_E^2+y_F^2-y_B^2-y_C^2),
```
and substituting a=c+x+z-2, b=c+z-1 yields 4xz(x+z). Thus, with m=min(E,F)>=max(B,C), T>=4m x z g>=0. No coefficient lower bound is used.

For any nonnegative, nondecreasing convex function f on [y_D,Y], evaluate the signed measure at f. Subtract the constant f(y_D) times its mass I_0. The remaining contributions are multiples of

```
f(y)-f(y_D)=(y-y_D) R_f(y),   R_f(y)=(f(y)-f(y_D))/(y-y_D).
```

The secant R_f is nonnegative and nondecreasing for y>y_D by convexity. Terms at y_D vanish. By (8) every positive remaining term has secant at least every negative remaining term. Since their total weighted difference is T>=0, the weighted difference after secant multiplication remains nonnegative. Explicitly one can choose any nonnegative threshold between the largest secant among nonzero negative terms and the smallest among nonzero positive terms; if either family is empty the conclusion follows directly from T>=0. Therefore

```
E d_E f(y_E)+F d_F f(y_F)-B d_B f(y_B)
 -C d_C f(y_C)+D d_D f(y_D) >= 0.                      (10)
```

Choosing f(y)=y^s for integer s>=1, which is nonnegative, nondecreasing and convex on the nonnegative axis, gives I_s>=0. For s=0 use (7). This proves (1).

The original M_0 is an ordinary Kostka coefficient and is nonnegative. The recurrence now yields M_s>=Y^s M_0>=0. If c=1, for s>=1 only A,E can have positive degree product, all other determinant terms either vanish or have a zero degree factor. Since A>=E and y_A>=y_E, M_s>=0. Moreover I_s>=0 for s>=1 directly from the E term. For s=0, (1) at c=1 also holds: with B,D absent and y_F=y_C=0, I_0=E c(a-b+1)+Y(F-C)>=0 by pair balancing F>=C (when b=1 this balancing is still valid, with zero factors permitted). Thus (1) holds at c=1 as stated. Width<=2 does not need L_3.

### Universal quadratic-tail strengthening

Let h be differentiable on [y_D,Y] with h(Y)>=0 and with h' nonnegative, nondecreasing and convex. Then

```
M_h := A h(Y)-E h(y_E)-F h(y_F)+B h(y_B)+C h(y_C)-D h(y_D)
     = h(Y) M_0 + measure_(5)(f),
f(y)=(h(Y)-h(y))/(Y-y)=integral_0^1 h'((1-u)y+uY) du.
```

At y=Y extend f by h'(Y). This integral is nonnegative, nondecreasing and convex as a function of y, so (10) gives M_h>=h(Y)M_0>=0. In particular for every real t>=0 take h(y)=(y-t)_+^2; its derivative 2(y-t)_+ has all the required properties. Hence Agent51's quadratic-tail criterion holds for **all** three-column heights c>=2, now without a certificate enumeration. The stronger lower bound H(t)>=(Y-t)_+^2 M_0 follows. For c=1 the same conclusion follows from I_0>=0, the positive E term above zero and combined nonnegative (F-C) mass at zero, applying any such f; terms with negative degree index are absent.

## 6. Passage to all independent factors and skew minors of size at most three

For homogeneous degree N, on an elementary product e_(k_1)...e_(k_j), L_r=[t^r]Phi_t acts diagonally by the numerical elementary polynomial e_r(k_1,...,k_j). Hence the L_r commute, L_0=I and L_1=NI. For width at most three, the elementary expansion has at most three positive-index factors, so L_r=0 on the preserved subspace for r>3.

For completeness reconstruct the needed part of Agent51's quadratic-operator theorem. On a finite alphabet define D=sum_i x_i partial_i and

```
B_op=sum_(i<j) (x_i x_j/(x_i-x_j))(partial_i-partial_j).
```

This is a derivation on symmetric polynomials; the apparent denominators divide the antisymmetric derivative differences. For E(z)=product_i(1+x_i z), applying D-2B_op gives (z partial_z)^2 E(z), since a pair contributes -x_i x_j z^2 product_(h not in {i,j})(1+x_h z) to B_op E(z). Thus D-2B_op is the elementary-basis derivation with e_k mapped to k^2 e_k. Newton's identity on numerical degrees gives L_2=binom(N,2)I+B_op.

On a pair-orbit x^p y^q+x^q y^p, p>q, the pair summand gives

```
-q(x^p y^q+x^q y^p)+(p-q)sum_(j=1)^(p-q-1) x^(p-j)y^(q+j).
```

At equal exponents p=q its diagonal is -q. Hence off-diagonal monomial coefficients are nonnegative and the diagonal at a partition mu is binom(N,2)-sum_(i<j)min(mu_i,mu_j)>=0: min(mu_i,mu_j)<=mu_i mu_j for nonnegative integers, and sum_(i<j)mu_i mu_j<=binom(N,2). So L_2 preserves the monomial-positive cone.

For any parameter profile with h exponents1, r exponents2, s exponents3, its coefficient is N^h L_2^r L_3^s(s_lambda). All higher exponents give zero. Positivity follows from (1), commutation and the cone-preserving L_2. The finite-alphabet proof passes to the symmetric-function ring one coefficient at a time. Homogenization in each pair (alpha_l,beta_l) uses degree equal to determinant size; this includes zero alpha_l. In a skew shape lambda/mu with lambda_1<=3, the Littlewood--Richardson expansion has nonnegative coefficients and only shapes nu contained in lambda (by symmetry of LR coefficients), hence width<=3. Therefore such skew determinants also follow. Equivalently, every Toeplitz minor of size <=3 of the affine-composed elementary sequence is coefficientwise nonnegative: a nonzero minor of the one-sided Toeplitz sequence is a skew dual Jacobi--Trudi determinant of that size, up to translating indices, or has a forced zero row/column obstruction. This standard identification is independent of the affine parameters.

## 7. Evidence, attribution and remaining problem

This is a substantial extension of Agent51's frozen [sharp family](three-column-affine-agent51.md) and [height-three theorem](height-three-all-factors-agent51.md). Their exact auxiliary threshold and certificate remain valid and useful; neither is needed for the new analytic proof except for the commuting-operator framework and quadratic positivity (reconstructed above). In particular the entire balanced c>=4 frontier is closed at author level. The broad Sokal--Naqvi conjecture in [Rutgers slides, 3 April 2025, numbered slide 11](https://sites.math.rutgers.edu/~zeilberg/expmath/sokal2025.pdf) is still open for arbitrary width>=4. No distinct original-problem count is claimed. The credited single-factor Gram theorem is not a premise of this new three-column proof. External priority and independent review remain pending; this is not a claim of publication or peer review.

The [exact independent diagnostic](../sims/laguerre_three_column_agent34.py) checks the hypergeometric lemma, both normalized comparisons, exact product identity, measure mass and tail, selected powers, and the 60 frozen height-three certificate cases by labelled-letter allocation DP. Executed locally with max-n=36, samples=2000, seed=3412026: PASS, 24,640 hypergeometric steps, 1,041 shapes, 62,855 complete contents, 60 frozen-height-three contents and 2,000 larger sampled contents. These checks are diagnostics; the theorem is analytic, with no bounded-case extrapolation.
