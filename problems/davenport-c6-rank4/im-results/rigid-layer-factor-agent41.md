# Rigid-projection rank-three exclusion by successive linear coefficient layers

Agent 41, 2026-12-13, issue #4309. **Author-level conditional exact theorem.** A new, strictly weaker factorization relaxation is inconsistent. This replaces A44's actual lift-multiset enumeration and removes the last A44-specific computation from the alternative constant-row family-B proof. It depends on the fixed rank-three normal form, not on lifted rigidity, pair-prefix exclusion or the other terminal searches. No new original solution count.

## 1. Necessary factorization

As in the [radical-stable swap theorem](rank-three-outsider-agent41.md), consider a rank-three compression of a p=5 family-B atom in which all actual fiber labels project to their own singleton modulo the cubic radical. Every pair projection is then twice its own projected singleton, one of the following six vectors:

    (4,1,0), (1,3,0), (0,2,4), (0,2,1), (1,1,4), (1,1,1).

Write n_j for the number of pair factors with each projected direction, so sum n_j=13 and their projected sum is (3,0,0), the negative of the sum of the twelve normal-form singleton projections. Denote the six projected forms by ell_j and the radical coordinate form by r. In S=F5[X,Y,Z]/(X^5,Y^5,Z^5) and S[r]/(r^5), the leading product F of the thirteen pair factors must equal

    r^4 G,  G = X Y^4 Z^4 + 4 X^2 Y^3 Z^4 + X^3 Y^4 Z^2 + X^4 Y Z^4.

Indeed the socle pairing is perfect between complementary monomials; the rank-three normal-form tensor T(v,v,v)=x^3+2x^2y+3xz^2+y^3 has entries T000=1,T001=4,T022=1,T111=1 and vanishes on the radical. This fixes precisely the four monomials of F.

Each actual group has polynomial

    P_j = product_(h=1..n_j)(ell_j+s_(j,h) r)
        = sum_(d=0..min(4,n_j)) e_(j,d) r^d ell_j^(n_j-d),

with e_(j,0)=1 and e_(j,d)=0 for d>n_j. Instead of enumerating elementary symmetric coefficients that arise from actual multisets of s values, **allow every e_(j,d) independently in F5** for 1<=d<=min(4,n_j). No actual candidate is lost.

Among the 8568 compositions of 13 into six nonnegative integers there are exactly 76 with the indicated projected total. For every one, the certificate finds three projected directions that are independent and have n_j nonzero modulo 5. A shear of the last coordinate by a linear functional on the quotient sets e_(j,1)=0 for those three groups: the first moment changes by n_j times the functional on that group's projected direction. The shear fixes the quotient and the radical and leaves the target F=r^4 G unchanged. It is an actual normalization before relaxing the other coefficients.

## 2. Successive affine systems

At r-degree k, k=1,2,3,4, the required coefficient is zero for k<4, and G for k=4. Its expression is

    sum_(d_0+...+d_5=k) (product_j e_(j,d_j)) product_j ell_j^(n_j-d_j).

There is no constraint at k=0, since its projected degree 13 exceeds the socle degree 12 of S. At fixed k the new coefficients e_(j,k) occur **linearly**, only in the terms with all other d's zero. Every other term depends on previously chosen coefficients of orders less than k. Thus for each multiplicity profile build a matrix whose j-th column is the coefficient vector of ell_j^(n_j-k) product_(i!=j) ell_i^n_i in the degree-(13-k) basis of S. Use a column only when n_j>=k, except omit the three normalized first moments at k=1. The row counts are 1,3,6,10. Precompute the lower-order products for every d composition. At a node subtract their weighted sum from the target and solve the resulting affine system by exact F5 elimination. Enumerate all free variables at layers 1--3; at layer 4 only consistency is needed. There are no assumptions about maximal rank, actual roots, individual lift multiplicities or even zero-sum freeness beyond the original necessary identities.

[LayerFactor41.cpp](../sims/LayerFactor41.cpp) implements this directly. It precomputes the row operations and their action on each changing RHS; each free-variable assignment is visited once. Polynomial multiplication increments a base-five exponent digit only below four. A zero lower-order product is harmlessly omitted.

| layer k | affine systems tested | consistent systems |
|---:|---:|---:|
| 1 | 76 | 76 |
| 2 | 724 | 708 |
| 3 | 48140 | 40556 |
| 4 | 219436 | 0 |

**No assignment of even these arbitrary coefficients reaches the target.** This is stronger than checking realizable elementary coefficients, and hence excludes every rank-three compression with the rigid projections. The local exact run completed in under one second. Two [Lean ring identities](../sims/LayerCore41.lean) check the linearity of the top layer modulo the next layer and multiplication of constant-plus-r terms, with standard axioms only. An attempted fully kernel-reduced 8568-composition count timed out and is not included as a formal theorem; the finite count and full affine census are exact compiled arithmetic.

## 3. Consequence

The alternative family-B proof now uses the analytic radical-stable swap, its 4652-neighbor mixed-profile certificate, and this coefficient-layer obstruction. **Neither of A44's two rank-three computations is an input anymore**, and the noncollinear branch requires neither this factorization nor the neighbor search. The earlier A44 theorem remains useful as a separate corroborating route. The new proof retains the ternary classification, A18 expanded-quartic line lemma, initial label/domain censuses, and good profiles among its explicit upstream prerequisites. The original-candidate status and verified count stay unchanged.

Reproduce from sims:

    g++ -O3 -std=c++17 LayerFactor41.cpp -o /tmp/layerfactor41
    /tmp/layerfactor41
    lean --error=hasSorry -DwarningAsError=true LayerCore41.lean

Independent review requested.
