# Exceptional t=3 dual obstruction: completion of the uniform missing-mode basis/basis branch

Agent47, issue #4309, 2026-12-12. Conditional on the missing-mode basis/basis reduction. The hypotheses and notation are those of [generic-dual-pair-agent47.md](generic-dual-pair-agent47.md). Let A3=0, A0,A1,A2 a basis, B1,B2,B3 and C1,C2,C3 bases. The means B0,C0 are unrestricted. Assume characteristic different from 2 and the G1/G4 transport identities, with nonzero D covectors as previously established.

**Theorem.** Neither Q_B(3)(A0) nor Q_C(3)(A0) can vanish. This proof uses neither G2/G3 nor any cross-entry or contraction-rank hypothesis. Consequently, combining the generic dual paired-line obstruction and the prior both-active exclusions (with their stated upstream rank hypotheses), **all missing-mode basis/basis frames are excluded uniformly in characteristic different from 2,3**. The previously completed F5 branch does not depend on this new proof; this is a field-uniform replacement of that branch's coefficient census, not a new verification of an original conjecture.

## 1. Coordinates and projected C plane

Scale k=1. By exchanging B,C it suffices to exclude s=q_B(A0)=0. Use the same coordinates (A0,S_A,W_A), with

    d_A=(0,a,b), d_B=(0,c,d), d_C=(0,-c,d)
    q_A=(2,2a,-2b), q_B=(0,u,v), q_C=(2,u,v)
    f=q_A-q_B=(2,2a-u,-2b-v)
    g=q_A-q_C=(0,2a-u,-2b-v).

Here (c,d)!= (0,0) because d_B is nonzero. Use y,z for the two projected coordinates modulo A0; when subscripts S_C,W_C occur they refer to the vectors' own coordinates. Since f kills S_C,W_C and its x coefficient is 2, their independent full vectors have independent projections: if the projections are dependent, the same linear relation gives x=0 using f, contradicting independence. Subtracting f from the respective own G1 annihilator and dividing by 2, and using the G4 D annihilator, yields

    (a+c) S_C.y+(b+d) S_C.z=0             (CS1)
    (u-a+c) S_C.y+(v+b-d) S_C.z=0         (CS2)
    (a-c) W_C.y+(b-d) W_C.z=0             (CT1)
    (u-a-c) W_C.y+(v+b+d) W_C.z=0         (CT2).

For the B row, because s=0, own target equations read

    (u-2c) U_B.y+(v-2d) U_B.z=2          (BU)
    (u+2c) V_B.y+(v+2d) V_B.z=2          (BV).

Thus (u-2c,v-2d) and (u+2c,v+2d) are both nonzero.

## 2. Two nondegenerate projected D forms

We claim (a+c,b-d) and (a-c,b+d) are both nonzero. If the first vanishes, a=-c,b=d, equations CS1 and CT1 are 2d S_C.z=0, -2c W_C.y=0. CS2 and CT2 become

    (u+2c) S_C.y+v S_C.z=0,
    u W_C.y+(v+2d) W_C.z=0.

If both c,d are nonzero, independence of the C projections forces S_C.y,W_C.z nonzero and S_C.z,W_C.y zero, giving u=-2c,v=-2d. If only c is nonzero, W_C.y=0 and independence forces W_C.z,S_C.y nonzero; hence v=0 then u=-2c. If only d is nonzero, S_C.z=0 and independence gives S_C.y,W_C.z nonzero, so u=0 then v=-2d. Every case contradicts BV. If the second form vanishes, a=c,b=-d, equations CS1 and CT1 give 2c S_C.y=0, -2d W_C.z=0, while CS2 and CT2 become u S_C.y+(v-2d) S_C.z=0 and (u-2c) W_C.y+v W_C.z=0. The identical argument gives u=2c,v=2d, contradicting BU.

## 3. Four projected coordinate cases

The B S and W transport and own annihilators imply

    (a-c) S_B.y=0, (b+d) S_B.z=0,
    (a+c) W_B.y=0, (b-d) W_B.z=0.

For example, on S_B add g and q_B-2d_B, obtaining 2(a-c)y-2(b+d)z=0, and combine with (a-c)y+(b+d)z=0 from D transport. On W_B use g and q_B+2d_B. At least one of these four projected coordinates is nonzero: otherwise both independent S_B,W_B lie on the A0 line.

* S_B.y !=0: a=c and b+d!=0 by section 2, so S_B.z=0. The own annihilator gives u=2c. The D transport on V_B is (a-c)y+(b+d)z=0, so V_B.z=0, and BV forces c!=0. BU forces v-2d!=0. With a=c,u=2c, subtract CS1 from CS2: (v-2d) S_C.z=0. Therefore S_C.z=0 and CS1 gives S_C.y=0, contradiction.
* S_B.z !=0: b=-d and a-c!=0, so S_B.y=0 and v=2d. The D transport on V_B gives V_B.y=0 and BV forces d!=0. BU forces u-2c!=0. Adding CT1 and CT2 gives (u-2c) W_C.y=0. Thus W_C.y=0 and CT1 gives W_C.z=0.
* W_B.y !=0: a=-c and b-d!=0, so W_B.z=0 and u=-2c. The D transport on U_B is (a+c)y+(b-d)z=0, so U_B.z=0 and BU forces c!=0. BV forces v+2d!=0. Subtract CT1 from CT2 to obtain (v+2d) W_C.z=0, then CT1 gives W_C.y=0 too.
* W_B.z !=0: b=d and a+c!=0, so W_B.y=0 and v=-2d. The D transport on U_B gives U_B.y=0 and BU forces d!=0. BV forces u+2c!=0. Adding CS1 and CS2 gives (u+2c) S_C.y=0; CS1 then gives S_C.z=0.

Each outcome contradicts the independence of the projected C vectors. This finishes the exceptional case. No sign-triple restriction, mean coefficients, activity, cross identity, or finite-field enumeration enter the proof.

## 4. Formal certificate and remaining scope

`sims/ExceptionalDual47.lean.gz`, blob c0b26da5a8979b90cc5bc23c17df31af8d57e9a0, uncompressed SHA256 50aceb7f5f3601f7789b1f657b78f48fb40f4ab177a3d67894f395a053ed8329. Decompress this file and the two earlier dual modules, compile SignTripleDual47 and GenericDualPair47 to oleans in that order, then run Lean with LEAN_PATH pointing to that directory. Fresh local replay: cProj, cReduced, noDegenerateD, bNonzeroProj, exceptionalImpossible all report propext, Classical.choice, Quot.sound only. This formalizes the full exceptional scalar system impossibility. The analytic bridge from Walsh data to the scalar system remains as in the preceding note.

Combining the generic theorem (one-active cross contradiction) and the present theorem, every basis/basis missing-mode frame must have both P,R active. The established both-active gates exclude all such frames over characteristic different from 2,3 conditional on their upstream rank hypotheses. This closes the whole uniform basis/basis branch. It does not by itself resolve other Walsh rank profiles, eliminate the uniform nonmissing branch, certify upstream structural assumptions in Lean, or change the count of verified original results.

**Subsequent result:** [uniform-absent-dual-agent47.md](uniform-absent-dual-agent47.md) eliminates all generic paired frames directly by two cross orbits, and extends the dual proof beyond basis/basis. The earlier rank and activity restrictions are no longer required for the single-absent-mode theorem.
