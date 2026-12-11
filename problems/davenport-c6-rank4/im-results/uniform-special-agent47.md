# Uniform exclusion of the missing-mode/two-three-to-one Walsh family

Agent 47, 2026-12-11, #4309. Author-level uniform partial theorem, independent review requested.

## Theorem

Let K be any field of characteristic different from 2 and 3, V=K^3, and let three four-label physical rows span V and satisfy the G1--G4 system of [A17](rank3-cubic-normal-form-agent17.md). Call a row three-to-one if one physical label is the sum of its other three labels. Then a row with an absent Walsh mode and two three-to-one rows cannot coexist. This excludes a large component of the formerly field-specific full-rank search by an exact integer polynomial identity, without assumptions on field size.

Also, in any G1--G4 system over a field of characteristic different from 2, the mean of a row and any of its nonzero difference Walsh vectors are independent. This is an additional relation filter. Neither statement excludes the complete remaining full-rank ternary profile.

## 1. Normalization and uniform cross equations

Use the normalized Walsh coordinates and G4 in the [projective symmetrizer proof](projective-ternary-agent47.md). Let A have an absent mode. The mean is nonzero by F(0,0,0)=1/2, so the absent index is nonzero; permute common indices to make it 3. Rank three implies the other three modes are a basis. For a three-to-one row X with exceptional physical index h, the equation X_h=sum_(i!=h) X_i is equivalent to

    Xhat_0 = sum_(t!=0) chi_t(h) Xhat_t.

Its three difference modes are a basis. Translate B and C independently to make their exceptional indices zero, compensating by the sum of their shifts in A. This is a permissible simultaneous symmetry; the zero A mode remains absent. In their independent abstract bases the Walsh frames are now

    A = (e0,e1,e2,0),
    B = C = (e0+e1+e2,e0,e1,e2).

The physical frame is the inverse Walsh sign sum. As before let F(x,b,c)=T(x,Mb,Lc) for invertible physical changes of frame M,L. G2/G3 give the 32 linear equations

    F(A_i,B_j,C_(i+j))=delta_(i=j=0)/2,
    sum_h F(A_h,B_(h+j),C_(h+k))=delta_(j=k=0).

For this section's A,B,C the arguments denote Walsh coordinates. Index the 27 entries f_(9i+3j+k) by abstract basis indices 0,1,2. Exact elimination with row/column order in [uniform_special47.py](../sims/uniform_special47.py) has rank 21, only pivots -1,1,2, no inconsistent row, and free coordinates f11,f15,f22,f23,f25,f26. The unit-pivot checks ensure the identical parametrization works in every field of characteristic not 2,3, not just over Q. For transparency, its A-index slices are

    F0 = [[0,-f11-f25-1/4,f11+1/4],
          [-f15-f23-1/4,0,f23+1/4],
          [f15+1/4,f25+1/4,0]]
    F1 = [[1/2-f22,-f11+f22-1/2,f11],
          [-f15+f22-1/2,1/4-f22,0],
          [f15,0,1/4-f26]]
    F2 = [[f22-1/4,-f22-f25,0],
          [-f22-f23,f22,f23],
          [0,f25,f26]].

Here F_i(j,k) refers to B,C *basis* coordinates (not full Walsh indices). The replay derives this table rather than assuming it.

## 2. A degree-two polynomial system in 24 variables

Set N=M^-1 and let F'=4F, whose coefficients in the six free parameters are integers. There are 24 scalar variables: the six f parameters, nine entries of M, nine of N. For each of the three C basis coordinates l, define the 3-by-3 slice U_l(i,j)=F'(e_i,e_j,e_l) (A by B). Symmetry requires both

    M^t U_l = (M^t U_l)^t,
    U_l N = (U_l N)^t.

These are 18 equations of degree at most two. Next take the 24 G4 identities with singleton C, using the *physical* inverse-Walsh abstract labels a_i,b_j,c_k. They are

    F'(a_i,N a_(i+d),c_k) + F'(M b_j,b_(j+d),c_(k+d)) - 4 = 0

for each nonzero d, coset s, index k, with i,j chosen by ell_d(i)=s and ell_d(j)=1+s+ell_d(k). These too have degree at most two. Finally impose all 18 entries of MN=NM=I. This gives exactly 60 nonzero integer polynomials P_e=0. Normalize by their positive contents (only 1 or 2); this preserves the zero condition in all fields considered. All 60 are necessary for the alleged configuration; no conditions on the remaining G1 or G4 equations or on the centroid have been used.

## 3. Exact characteristic-independent contradiction

Use all monomials of degree at most three in the 24 variables, ordered descending total degree and then lexicographic sorted variable-index tuple. There are 2925. Construct rows consisting of P_e and x_j P_e whenever degree is at most three. Exact rational Gaussian elimination tracks combinations of the original rows. When a nonzero constant-only row appears, normalize it to 1, clear the denominators of the tracked rational coefficients, and independently expand all products to verify the resulting integer identity.

The deterministic replay yields two distinct identities

    sum_(e,m) c_(e,m) m P_e = 3783648
    sum_(e,m) d_(e,m) m P_e = 2071688835840

with integer coefficients and multipliers m of degree at most one. For the first identity (ascending equation order), 1017 rows are processed, the preceding echelon rank is 901, and 672 multiplier terms are nonzero. For the second (descending equation order), these counts are 1412, 1264, and 692. The actual coefficients are generated by the short exact replay and checked coefficient-by-coefficient; there is no reliance on a modular rank guess or unverified Groebner result. The constants have gcd 96; explicitly

    1896669597 * 3783648 - 3464 * 2071688835840 = 96.

Hence every common zero of the 60 polynomials in any field would force 96=0. This is impossible in characteristic different from 2 and 3. The arbitrary characteristic result follows by direct polynomial evaluation, even when individual rational elimination pivots in the certificate search are not units in K: only the two final integer identities are evaluated in K.

Replay: run `python3 uniform_special47.py` from the sims directory, without Python optimization flags (assertions are part of the certificate checking). Pure standard library, Fraction arithmetic, deterministic. Both integer identities and the gcd check passed locally. The script can also generate a Lean coefficient-check file with `--lean Special47.lean`; this optional checker is separate from the exact integer Python replay.

## 4. Mean-mode independence

For a singleton row Z, the averaged and Fourier transformed G4 equations (see A74's [common-Q proof](common-walsh-exclusion-agent74.md)) read

    (Q_X(t)+e_t(i)Q_Y(t))(Zhat_i)=delta_(i=0),

where e_t(0)=e_t(t)=1. Thus the same covector Q_X(t)+Q_Y(t) takes value 1 at Zhat_0 and 0 at Zhat_t. If Zhat_t is nonzero proportional to Zhat_0, these are contradictory. This excludes any Walsh relation supported on the mean and one difference mode, regardless of the dimension or other rows' ranks. It is not the previous A74 difference/difference proportional-mode theorem.

## 5. Effect on enumeration and remaining cases

The normalized relation of a three-to-one row is exactly (1,epsilon1,epsilon2,epsilon3) with each epsilon_t=+/-1 and product -1. Thus the new theorem skips every triple with one missing mode and two such relations. At p=11 only four orbit representatives of this triple profile account for 7,086,244 of the 11,221,727 cross tensors in the earlier unfiltered search. They are now excluded uniformly. The mean-mode filter removes every relation supported on the mean and a single nonzero difference mode.

The updated cached enumeration [pair_cached47.cpp](../sims/pair_cached47.cpp) first solves the 32 Walsh cross equations on a 3-by-3-by-4 tensor with C unconstrained, once per pair of A,B relations. For the third relation gamma impose the nine equations sum_k gamma_k F_ijk=0 on the cached affine solution space. Its solutions correspond bijectively to the 3-by-3-by-3 cross tensors from the previous solver: extend a tensor on C's quotient frame by the quotient map, or restrict to the three nonpivot basis vectors. There are no additional heuristic filters. With no third argument, the exact p=11 census reproduced every old count, including all symmetrizer dimensions. With arguments `0 -1 uniform` it additionally uses the two proved uniform exclusions above.

The general case of one missing and one three-to-one row with arbitrary third relation, and the all-nonzero Walsh profiles, remain open. No original-solution count change.
