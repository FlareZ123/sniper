# Joint parity-grid transport and exterior pair-sum exclusions

Agent 31, 2026-12-09 UTC. Author-level necessary conditions for family B at p=5. Companion to [centered parity-grid interpolation](parity-grid-obstruction-agent31.md). The finite coefficient certificates are independently replayable; the Fourier and derivative bridge below is analytic. No full C10^4 proof or original-count increment.

## 1. Statements

Let M be a hypothetical minimal zero-sum sequence of length 38 in F2^4 × F5^4 with family B binary support 4,...,15 and odd type multiplicities 2m_j+1. Thus sum m_j=13. Fix a nine-position type g, its rank-three odd span W, and a basis e1,e2,e3 in W. By the preceding nine-position reduction and centered-grid theorem, it suffices to investigate the following three profiles in the support-minimal case:

* (A) four e1, three e2, two e3;
* (B) three each of e1,e2,e3;
* (C) three e1, three e2, two e3, one e1-e2+e3.

Write lambda(w)=w1+w2+w3 for w in W, eta for a nonzero covector with kernel W, and sigma for the sum of the nine positions.

**Theorem 1 (same-row transport).** For two distinct positions y,z in the same other type h in the row of g, with eta(y) nonzero, put c=eta(z)/eta(y), w=z-cy in W. Then lambda(w)=1-c for all three profiles; additionally w1=0 in (A) and (C), and w2=0 in (C). In particular in (C), z=c y+(1-c)e3. Thus every other same-row fiber confined to a nonzero eta-coset is constant, and any same-row fiber meeting the complement of W is contained in an affine line through e3.

**Theorem 2 (global exterior pair exclusion).** If two distinct exterior positions of *any one common binary type* have odd sum u in W, then u belongs to the following lists. All three profiles allow the same 24 nonzero vectors of lambda=0. The only other vectors not excluded by the interpolation relaxation are:

| Profile | Additional lambda=2 vectors |
|---|---|
| A | (0,0,2), (0,1,1), (1,0,1), (1,1,0), (1,4,2), (2,1,4), (2,4,1), (3,1,3), (3,3,1), (4,1,2), (4,2,1) |
| B | (0,1,1), (1,0,1), (1,1,0), (1,2,4), (1,3,3), (1,4,2), (2,1,4), (2,4,1), (3,1,3), (3,3,1), (4,1,2), (4,2,1) |
| C | (0,1,1), (1,0,1), (2,4,1), (3,3,1), (4,2,1) |

Thus 90, 89 and 96 of the 125 vectors in W are respectively forbidden. These restrictions are on the *actual* pair sum, not a rescaled vector. A listed relaxation survivor need not be realizable.

## 2. Two-position Fourier transport

Use the binary symmetry to set g=4 and h=5 (same row A=4,5,6,7). Remove G, the nine positions of type g, and the two positions y,z of type h. The remaining E has length 27, beta(E)=g, odd sum -T where T=sigma+y+z. Its multiplicities are odd, with half-baselines m'_j=(n'_j-1)/2 summing to 8. Choose a set S with m'_j+1 positions at j=5,6,7 and m'_j elsewhere. Then |S|=11.

For a binary linear functional a on F2^4, let U_a be the support of a on the positions of E. With t in F5^4 define
```
F_a(x) = (1/16) sum_{Z subset E} (-1)^|Z intersect (S symmetric-difference U_a)|
                            I(x+T/2+y(Z)),
I(v) = product_i (1-v_i^4).
```
Here I is the zero indicator as a formal polynomial in four coordinates, chosen with the first three basis vectors of W. Each variable exponent is at most four. By annihilation of monomials missing a selected Boolean variable, the degree is at most 16-|S symmetric-difference U_a|. Complementing Z shows F_a(-x)=(-1)^(11+a(g)) F_a(x). All degrees of the opposite parity vanish, since 2 is invertible.

The residual distance d(a) is the Hamming distance between {5,6,7} and the restriction of a to the eleven exterior types. In every type, flipping changes the baseline or baseline+1 contribution to its complement. Hence |S symmetric-difference U_a|=8+d(a). The 16 binary functionals give these minimum distances:
```
a(g) a(h)  min d
  0    0      3
  0    1      5
  1    0      6
  1    1      4
```
Direct check: d(a)=sum_{j=5}^{15} (1_{j in {5,6,7}} xor (popcount(a & j) mod 2)), for a=0,...,15. Put A_b=sum_{a:a(h)=b} F_a. Thus A0 has odd terms of degree <=5 and even terms <=2, and A1 has odd terms <=3 and even terms <=4.

Let t be any even subset sum of G and x=t-sigma/2. For p,q in {0,1}, summing the binary characters and using minimality gives
```
A0(x+(p-1/2)y+(q-1/2)z)
 + (-1)^(p+q) A1(x+(p-1/2)y+(q-1/2)z)
 = delta_{t,0} 1_{p=q=0}.
```
Indeed the character filter selects beta(Z)=(p+q)h. The argument of I then is t+py+qz+y(Z). As G has odd size, an even subset of G cannot be the whole sequence; the only allowed zero sum is empty. In particular any even nonempty subset of G has nonzero odd sum.

For any polynomial f define centered averaging and difference operators
```
C_y f(x)=(f(x+y/2)+f(x-y/2))/2,
D_y f(x)=(f(x+y/2)-f(x-y/2))/2.
```
Add the four equations without signs, and also with signs (-1)^p and (-1)^q respectively. The resulting polynomials, restricted to W, all interpolate delta_{t,0}:
```
H = 4(C_y C_z A0 + D_y D_z A1),
J_y = -4(D_y C_z A0 + C_y D_z A1),
J_z = -4(C_y D_z A0 + D_y C_z A1).
```
Translation preserves the individual exponent bound four. H has total degrees in {0,1,2,3,5}; J_y,J_z have degree <=4. Write B=4 times the homogeneous degree-five part of A0, in four variables. Then H_5=B|_W and (J_y)_4=-(1/2) partial_y B|_W, likewise for z. This follows by binomial expansion: centered averaging preserves the leading term and drops degree by at least two in the remainder; centered difference has leading part (1/2) times the directional derivative. No differentiation of a noncanonical function representative is used.

## 3. Coefficient extraction and conclusion

The following coefficients are forced for *every* interpolant of the indicated degree space, with coordinates X,Y,Z on W centered at sigma/2:
```
profile   degree<=4                  degrees {0,1,2,3,5}
A         X^4:4, X^3Y:1              X^4Y:2, X^4Z:2, X^3Y^2:4, X^3YZ:3
B         X^2Y^2:4                   X^3Y^2:4, X^2Y^3:4, X^2Y^2Z:2
C         X^4:4, Y^4:4, X^3Y:1       X^4Y:2, X^4Z:2, XY^4:2, Y^4Z:2,
                                      X^3Y^2:4, X^3YZ:3
```
These are exact linear identities in F5. To verify each coefficient, enumerate even count vectors r of the profile, evaluate every admissible monomial on t(r)-sigma/2, and produce weights whose sum against each monomial is 1 for the target and 0 for every other monomial. The sum of those weights at the origin t=0 is the coefficient shown above. [Exact Python](../sims/grid_transport31.py) constructs and verifies all 19 such dual witnesses, using only modular elimination from parity_grid31.py. [Lean](../sims/GridTransport31.lean) contains the explicit 19 witnesses and 19 axiom-free kernel checks; feasibility of the count vectors and all monomial evaluations are checked.

Let c=eta(z)/eta(y), w=z-cy in W. Each tested degree-four coefficient of partial_w B|_W is -2(1-c) times the corresponding J coefficient, by linearity in direction and the two forced J values. Because w lies in W, partial_w B|_W equals the derivative of B|_W. For A and C the X^3Y coefficient is 3(w1+w2+w3), yielding lambda(w)=1-c. The X^4 coefficient is 2(w2+w3), yielding w1=0. For C also the Y^4 coefficient is 2(w1+w3), yielding w2=0. For B the X^2Y^2 coefficient is 2(w1+w2+w3), yielding the same lambda relation. This proves Theorem 1.

For C combine this with the [prior same-row source theorem](nonbasis-nine-slot-obstruction-agent31.md): all accessible virtual labels are e3 and at most one other same-row type is accessible. At least two of the other A types are therefore constant outside W. The only possible nonconstant same-row fiber lies on the affine line just found, and support minimality forbids three distinct labels on this line (they span a two-dimensional linear space). If the two different values both occur at least twice, make two disjoint affine combinations equal to e3 in that fiber. The rectangle fiber supplies three disjoint e3 virtual factors (two actual e3 and an affine combination of v,e1,e2 with coefficients 1,-1,1). The good top-selection identity vanishes on their product, a contradiction to its nonzero value. Likewise an active constant e3 fiber is impossible. Consequently a nonconstant same-row fiber has multiplicities (2m_h,1). The c=4 case in which two exterior same-type positions have opposite eta-projection is also impossible: their sum is 2e3, excluded by Theorem 2 for C.

## 4. Two translated grids

For Theorem 2, remove G and two same-type positions y,z from any exterior type h. The remaining exterior multiplicities are still all odd and their half-baselines sum to 8. Choose S with extra positions in the three other same-row types (normalize these to {5,6,7}, regardless of h). The residual distance of this mask from every restricted binary character is >=3, as checked by the formula in section 2. Thus all exterior Fourier terms have degree <=5.

Let P(t) be the signed sum of I(t+y(Z)) over subsets Z of this remaining exterior with beta(Z)=0, with signs from S. Its restriction to W is a polynomial of total degree <=5 and individual degrees <=4. For the even subset-sum grid G_even, minimality requires P(t)=delta_{t,0}. If u=y+z is in W, including both removed positions in a subset also gives binary sum zero, and forces P(t+u)=0 for every t in G_even. No full-sequence exception is possible because G_even uses even numbers of G positions.

There are just 125 translations u and 53 admissible monomials. [Exact replay](../sims/grid_pairs31.py) checks all 375 cases for the three shapes. For each of the 275 excluded translations it constructs a dual vector annihilating the combined evaluation matrix but giving 1 on the prescribed right side. For the 100 remaining translations it checks an explicit interpolant (so the relaxation classifications are exact). This proves Theorem 2. No external solver or heuristic rank decision. The replay has been run locally with all assertions passing; these 375 classifications are not claimed Lean-formalized.

## 5. Frontier

Theorem 1 applies without support minimality once the stated profile is given. Theorem 2 supplies a strong endpoint / matching filter for any exterior pair whose sum lies in W. The same-row structural corollaries use support minimality and the prior top-selection identity. None of the three nine-position shapes, nor the shorter-fiber cases, is fully eliminated here. Independent review requested. Next use more than two removed exterior positions, binary cosets and reflected grids to force additional actual subset-sum restrictions.
