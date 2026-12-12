# Equal nonunit mean squares: centered transport obstruction (Agent 47, 2026-12-12)

## Scope and theorem

Continue the missing-mode basis/basis reduction of [A3](absent-basis-cross-agent3.md) and the sign-normalized scaled frame in [A47's one-unit theorem](active-one-omission-agent47.md). Let the field have characteristic different from 2, the missing Walsh index be 3, (A_3=0), (B_0=mB_1+nB_2) with both coefficients nonzero, and the full C mean be sign-normalized to (C_0=C_1+C_2+C_3). Normalize (k=1). Suppose (M=m^2=N=n^2=x\ne1). **The G2/G3/G4 system is impossible**, irrespective of which of the off-diagonal entries P,R is active.

Consequently, conditional on the upstream basis/basis cross reductions and previously proved branch exclusions, the entire l=0 single-omission branch is excluded over F5: both nonzero squares are either 1 or 4; the two-active gate and one-active C=1 gate give the sign-normalized frame, the both-unit and one-unit certificates handle the unit cases, and the theorem below handles x=4. The P-only C!=1 case is already excluded at p=5 by [the one-active proof](active-one-active-agent47.md); the R-only case is obtained by interchanging modes 1 and 2. P=R=0 was [excluded by A3](absent-basis-lzero-zero-cross-agent3.md). This is a new conditional uniform component, not a proof of the complete original Davenport problem.

## Centered frame

Use the scaled bases (B'=(mB_1,nB_2,mnB_3)), (A'=(A_0,A_1/m,A_2/n)), C unchanged. Set p=mP, r=nR, alpha=A, beta=1-alpha, e=mnE. The earlier balance is

    (1-M)(p-alpha)+(1-N)(r-beta)=0.

Since x!=1, r=1-p. Thus B0=B'1+B'2, and the A_i' cross slices (rows B', columns C) are

    F0 = [[0,p,-x*(p-alpha)-e],
          [1-p,0,e+x*(p-alpha)],
          [x*alpha-e,e+x*(1-alpha),0]]
    F1 = [[alpha,p-alpha,-p],[-alpha,e/x,0],
          [p-1-e-x*(p-alpha),0,e+x*(1-alpha)]]
    F2 = [[-e/x,alpha-1,0],[alpha-p,1-alpha,p-1],
          [0,-p+x*(p-alpha)+e,x*alpha-e]].

Pass to the bases (A0,A'1+A'2,A'1-A'2) and (C1+C2,C1-C2,C3), with singleton arguments B0, B'1-B'2, B'3. These are invertible changes because 2!=0. Set z=2p-1, a=2alpha-1, d=2e/x-a+z. The cross matrices, rows in the new A basis, columns in the new C basis, become

    f0 = [[1,-z,0],[0,-d,-1],[d,0,-z]]
    f1 = [[z,-1,-x*d],[2*z-d,2,-z],[2,4*a-2*z+d,-1]]
    f2 = [[x,x*(z-d),0],[-1,z-x*d,x],[z-x*d,-1,x*(d-z)]].

Let U express the new A basis in the new C basis, and V express the new C basis in the new A basis. Symmetry gives h_j=f_j U and g_j=V^T f_j symmetric for j=0,1,2. No inverse condition on U,V is needed below.

## Exact transport bridge

For any singleton, in these coordinates the unscaled-form Q and D expressions (with A-scale ratios handled separately) are:

    QA1=h00+x*h12; QA2=h00-x*h12; QA3=h00-x*(h11+h22)/2.
    DA1=(h01+h02)/2; DA2=(h01-h02)/2; DA3=(-h11+h22)/4.
    QC1=g00+2*g02+g01; QC2=g00+2*g02-g01;
    QC3=(g00-g11)/2+2*g02+2*g22.
    DC1=(g00+g01+2*g12)/2; DC2=(g00-g01-2*g12)/2;
    DC3=(4*g02+4*g22-g00+g11)/4.

In the old scaled B singleton indexing j=0,1,2,3, h(B'1)=(h0+h1)/2, h(B'2)=(h0-h1)/2, h(B'3)=h2, and h(B0)=h0; likewise for g. Define epsilon(t,j)=+1 on 0,t and -1 otherwise. The prior scaled Q/D transports are QA(t)(B'_j)+epsilon(t,j)*QC(t)(B'_j)=2*[j=0] and DA(t)(B'_j)=epsilon(t,j)*R_t(j)*DC(t)(B'_(j xor t)), where R1=(1/x,1,1/x,1), R2=(1/x,1/x,1,1), R3=(1/x^2,1/x,1/x,1). B'_0=B0. These formulas follow from the preceding scaling theorem without assuming P or R nonzero.

Write c(g)=g00+2*g02, co(g)=g01+2*g12, qa3(h)=2*h00-x*(h11+h22), qc3(g)=g00-g11+4*g02+4*g22, da3(h)=-h11+h22, dc3(g)=4*g02+4*g22-g00+g11. Sums and differences of the twelve Q equations, clearing powers of two, give the following vanishing polynomials:

    h0.00+c(g0)-2, x*h0.12+g0.01,
    h2.00-c(g2), x*h2.12-g2.01,
    h0.00+g1.01, h1.00+g0.01,
    x*h0.12+c(g1), x*h1.12+c(g0),
    qa3(h0)-2, qc3(g0)-2, qa3(h1)-qc3(g1), qa3(h2)+qc3(g2).

Likewise the twelve D equations, clearing x and powers of two, imply

    2*x*h0.01-g0.00-co(g1), 2*x*h0.02-co(g0)-g1.00,
    h0.01+h1.02-2*g0.00, h0.02+h1.01-2*co(g0),
    x*(h0.01-h1.02)+2*g2.00, x*(h0.02-h1.01)+2*co(g2),
    2*h2.01+g0.00-co(g1), 2*h2.02+co(g0)-g1.00,
    x^2*da3(h0)-dc3(g2), x*da3(h0)+dc3(g0),
    x*da3(h1)-dc3(g1), da3(h2)-dc3(g0).

These and the eighteen symmetry equations are the exact 42 polynomials E_i in the certificate. The coordinate bridge was also checked by exact rational linear algebra: each new equation lies in the span of the old transport and symmetry equations and their x and x^2 multiples, with denominators powers of 2. No characteristic-dependent division beyond nonzero x and 2 is used.

## Certificate and reproducibility

[Lean source](../sims/ActiveEqualCentered47.lean.gz), gzip Git blob `0dc58c76f9ac448e0b22addfea3c0dd77ac27453`, uncompressed SHA-256 `5e4bb249f2c479d18bbde2840634cbd32db9deab476225a3e85f6d3c5ecb1fc8`. Integer polynomial weights w_i satisfy

    sum_i w_i E_i = 16.

The weights were obtained by exact rational reconstruction of two constant certificates and an integer Bezout combination. The final identity contains 282 nonzero weight monomials. The literal identity is kernel-checked over a commutative ring, and `impossible` proves that simultaneous vanishing forces 16=0. Run

    gzip -dc sims/ActiveEqualCentered47.lean.gz > /tmp/ActiveEqualCentered47.lean
    lean /tmp/ActiveEqualCentered47.lean

from the problem directory with Lean 4.36.0-rc2. Local exit 0; `certificate` and `impossible` report only propext, Classical.choice, Quot.sound. The theorem does not depend on finite-field enumeration, matrix inverses, or modular rank. The algebraic transport bridge above is analytic, not yet formalized in Lean. Independent review requested; no original problem count change.

Remaining uniform questions include unequal nonunit M,N, one-active nonunit C cases in other characteristics, nonmissing-index omissions, and both-full-mean exceptions.