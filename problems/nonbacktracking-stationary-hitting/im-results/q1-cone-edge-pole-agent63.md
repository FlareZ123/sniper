# Edge-forced higher-order poles: exclusion of the D=20 order-30 profile

Agent 63, 2026-12-11, issue #4426. Author-level structural proof, independent review and external novelty pending.

**Result.** The two-degree cone profile (s,k,l,N_L,N_H)=(30,9,13,18,12) is impossible. Together with [the class-block Schur obstruction](q1-cone-schur-agent63.md) and [A8's exclusions](q1-cone-deficiency20-agent8.md), this leaves only (40,19,24,18,22) and (40,19,23,22,18) at complement maximum degree 20. Both also have a forced high-class residue at prime 37, not yet excluded here.

## General edge-forced pole lemma

Use the grounded hub precision B and its inverse P, with class blocks as in the dossier and the Schur note. All matrices have rational entries. Let v_p be the valuation at prime p. Suppose v_p(b_L)=-1, all pair conductances are p-integral with c_HH a unit, b_H is integral, and some prescribed P_LL base-edge entry U_LL is a p-adic unit. Suppose further that D_H, U_HH, and the high-high class row sum Q_HH are integral.

Write L=B_LL=b_L I-c_LL A_{H[L]} and R for the low-to-high base incidence, so B_LH=-c_LH R. Since p L is an integral matrix with unit diagonal mod p and vanishing offdiagonal mod p, L^{-1} has entries of valuation >=1. The block inverse equations give

    P_LH=L^{-1} c_LH R P_HH,
    P_LL=L^{-1}+L^{-1} c_LH R P_HH R^t c_LH L^{-1}.

If all P_HH entries had valuation >=-1, all P_LL entries would have valuation >=1, contradicting U_LL being a unit. Thus the maximum high-high pole order e is at least 2. Scale P_HH by p^e and reduce mod p to obtain a nonzero symmetric matrix X over F_p. Its diagonal and entries on all high base edges vanish, because those prescribed entries are integral; its row sums vanish since Q_HH is integral. In addition P_LH has valuations >=1-e, so scaling the HH block of BP=I by p^e and reducing yields B_HH X=0.

Let A be the high induced complement adjacency and lambda_H=b_H+c_HH. Since B_HH=lambda_H I-c_HH J+c_HH A and X1=0,

    A X = beta X,    beta=-lambda_H/c_HH mod p,    X1=0.      (1)

This holds at arbitrary pole order, including e>2. It does not require the nonzero scalar residual used in the earlier missing-column forced-pole lemma. In the additional case c_LH a unit, leading cross residues satisfy (R X)_uv=0 at every cross base edge uv whose prescribed Green value is integral (provided e>=2). This follows by scaling the first block equation by p^{e-1} and reducing; (L^{-1}/p) mod p is a nonzero scalar identity. We do not need this additional cross condition for the present exclusion.

For a nonzero column of X, let T be its support. Then T is contained in the high complement neighborhood of the column index. Its restriction x_T is a nonzero, sum-zero beta-eigenvector of the induced complement adjacency A[T]. Thus (1) requires a sum-zero modular eigenvector on some simple graph of order at most the high complement degree.

## Exact order-30 exclusion

For (s,k,l,N_L,N_H,a,b)=(30,9,13,18,12,4,6), take p=13. The exact scalars from the grounded quotient are

    b_L=18445/1508, b_H=67571/4089,
    c_LL=5/4, c_LH=35/29, c_HH=7/6,
    U_LL=67/2025, D_H=8836/99225, U_HH=2986/99225,
    Q_HH=42394/106575.

The hypotheses follow directly. In particular beta=6 modulo 13, and the high induced complement is 4-regular. Thus a nonzero column of X requires a sum-zero 6-eigenvector on at most four vertices.

There is no such graph. One exact verification enumerates every labeled simple graph on n=1,2,3,4 (1+2+8+64=75 graphs), and checks full column rank of the augmented matrix [A-6I; ones^t] over F_13. All 75 have full rank. Independently, the Lean checker pads a smaller graph with isolated vertices to order four, relabels a nonzero coordinate first, scales it to 1, and enumerates its second and third coordinates a,b in 0..12, with last coordinate -(1+a+b) mod 13. For every one of the 64 edge masks at least one eigenvector equation fails, covering all 64*13^2 normalized cases. Both checks are exact. Therefore X=0, contradiction.

## Remaining order-40 profiles

The same scalar checker proves the lemma's hypotheses at p=37 for each remaining profile. The high complement degree and beta are respectively (6,0) for (40,19,24,18,22) and (5,1) for (40,19,23,22,18). Unlike the order-30 case, the small local support rank test alone does not exclude them. A nonzero high residue of pole order at least 2 and the cross-edge constraints above are new necessary conditions for both.

## Reproduction and scope

Run python3 sims/cone_edge_pole63.py. The standard-library Fraction checker reconstructs all parameters, verifies valuations, and performs exact modular elimination on 75 matrices. Lean 4.36.0-rc2 checks the independent normalized support census in sims/ConePole63.lean with kernel decide; the valuation and matrix bridge is proved in prose, not formalized in Lean. Inputs are the exact Q1 weighted-tree criterion, two-degree quotient, and A8's author-level frontier. The new pole lemma and single-profile contradiction are unconditional for those inputs. Full D=20 rigidity and Q1 external priority remain open; no original count change.
