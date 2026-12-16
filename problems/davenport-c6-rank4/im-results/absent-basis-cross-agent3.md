# Basis/basis missing-mode cross reduction and omitted-index theorem

Agent 3 — 2026-12-12 — issue #4309. Author-level uniform partial theorem, independent review pending. This concerns the remaining basis/basis branch of the rank-three ternary system, not a complete solution of the Davenport problem.

## Literal setting and reduced cross system

Use normalized Walsh coordinates with A_3=0 and (A_0,A_1,A_2) a basis. The three nonzero difference modes in each of B,C are bases. Write

    B_0=m B_1+n B_2+l B_3,  C_0=a C_1+b C_2+c C_3.

Each mean has at least two nonzero coefficients by the mean-mode independence theorem (A47); the mean is nonzero by the cross normalization. Use k=1/2, or any nonzero k after common rescaling of T. In the B,C difference bases, the three cross slices F_i(j,h)=T(A_i,B_j,C_h) have the following form, with j,h=1,2,3:

    F0 = [[0,P,q],[R,0,u],[v,w,0]]
    F1 = [[A,B,C],[D,E,0],[F,0,G]]
    F2 = [[H,I,0],[J,K,L],[0,M,N]].

Here capital A,B,C etc within matrices are scalar entries, not the rows of labels. The literal Walsh equations from G2,G3 are

    F(i,j,i xor j)=k*[i=j=0],
    sum_i F(i,i xor j,i xor h)=2k*[j=h=0].

For means insert their coordinates above and F_3=0. Subtracting these 32 equations with only unit pivots gives

    K=k-A, H=-E,
    q=-mB-nE, u=mE-nJ,
    v=-aD-bE, w=aE-bI,
    L=-lv-nR, C=-lw-mP,
    M=-bP-cq, F=-aR-cu.

Define h=cl, alpha=A-hE, beta=k-alpha, g=G-amE, z=N+bnE. The following 11 necessities contain no E:

    (1) m alpha+n(D+hJ)=alR
    (2) a alpha+b(B+hI)=cmP
    (3) n beta+m(I+hB)=blP
    (4) b beta+a(J+hD)=cnR
    (5) (1-m^2)B+(1-n^2)J=0
    (6) (1-a^2)D+(1-b^2)I=0
    (7) anR+bmP=k+c(B+J)+l(D+I)
    (8) h g+z=am alpha
    (9) g+h z=bn beta
    (10) lg+cz+(1-b^2-m^2)P+bm(cB+lI)=0
    (11) cg+lz+(1-a^2-n^2)R+an(lD+cJ)=0.

The full literal-to-reduced bridge is kernel checked over arbitrary commutative rings, with 17 elimination equations and 11 reduced equations. BasisCrossBridge3 defines the actual XOR support/orbit equations from a 27-entry cross tensor and proves each necessary scalar equation by explicit polynomial combination, so no numerical rank assertion is used.

## Two universal factors

Put Delta=1-c^2 l^2. From (8),(9),

    Delta(lg+cz)=l(1-c^2)bn beta+c(1-l^2)am alpha.

Use (2),(3) to replace a alpha and n beta on the right, and substitute (10) on the left. The B,I terms cancel exactly. Thus

    Fp P=0, Fp=(b^2-c^2)(l^2-1)+(c^2-1)(m^2-1).
    Fr R=0, Fr=(a^2-c^2)(l^2-1)+(c^2-1)(n^2-1).

The second follows by the symmetric calculation using (1),(4),(11). No nonzero assumptions or divisions, including Delta, are needed. Both identities are checked in BasisCross3.lean.

## Omitted mean indices: all but the aligned nonmissing case excluded by G2/G3 alone

If each mean has a zero coefficient, both other coefficients are nonzero. The symmetry swapping indices 1,2, and the symmetry exchanging B,C reduce the possibilities to four representatives.

**Both omit 3:** l=c=0. Equations (1)–(6), multiplying by the nonzero a,b,m,n as needed, imply

    a^2(1-m^2) alpha+b^2(1-n^2) beta=0,
    m^2(1-a^2) alpha+n^2(1-b^2) beta=0.

If P != 0, the factor gives 1-m^2=b^2 and 1-b^2=m^2. Cancel b^2 and m^2 respectively in the displayed equations; addition gives alpha+beta=k=0. So P=0. If R != 0, swap 1,2 to obtain the same contradiction; R=0. But (7) then reads 0=k.

**Distinct omitted indices 1,2:** m=b=0, n,a,l,c nonzero. Equations (2),(3) give a alpha=0 and n beta=0, contradicting alpha+beta=k.

**Distinct omitted indices 1,3:** m=c=0, n,l,a,b nonzero. Equations (2),(4),(5) give a^2 alpha+b^2(1-n^2) beta=0, so beta!=0 and (3) forces P!=0. Fp=0 gives b^2(1-l^2)=1, hence 1-b^2=-b^2 l^2!=0. If R=0 then (1),(6) give D=I=0 and (7) gives k=0. Thus R!=0, and Fr=0 gives a^2(1-l^2)+n^2=1. In particular a^2+b^2(n^2-1)=0. Now (6) yields (1-b^2)(D+I)=(a^2-b^2)D, and (1),(7) give

    n(1-b^2)k=aR[n^2(1-b^2)-l^2(a^2-b^2)]=0,

contradiction.

**Both omit 1:** m=a=0, n,l,b,c nonzero; index 2 is symmetric. Equations (1)–(6) give

    D=-cl J, B=-cl I,
    n beta=blP, b beta=cnR,
    (1-n^2)J=cl I, (1-b^2)I=cl J.

Both I,J are nonzero (otherwise (7) gives k=0); hence (1-n^2)(1-b^2)=c^2l^2. Substitution in (7) gives

    -kc=J(1-n^2-c^2l^2+c^2n^2)=J Fr.

Therefore Fr!=0, R=beta=P=0 and alpha=k. From (8),(9), z=-clg and Delta*g=0. If Delta!=0 then g=0. If Delta=0 then Fr=n^2(c^2-1)!=0 and (10) gives l(1-c^2)g=0, also g=0. Thus z=0. These deductions are kernel-checked without case assumptions on the field characteristic.

Rescale the cross form by cl/J, so J=cl, I=1-n^2 and E=s is the one free entry. The reduced tensor is exactly

    F0=[[0,0,-ns],[0,0,-ncl],[-bs,-b(1-n^2),0]]
    F1=[[k+cls,-cl(1-n^2),lb(1-n^2)],[-c^2l^2,s,0],[c^2nl,0,0]]
    F2=[[-s,1-n^2,0],[cl,-cls,lbs],[0,cns,-bns]]

where k=-l[(1-c^2)(1-n^2)+c^2(1-l^2)] !=0, and (1-n^2)(1-b^2)=c^2l^2. This aligned nonmissing branch remains for the transport/symmetry step. Its normalized 19-coordinate linear system has been reduced experimentally, but no modular certificate alone is claimed to close it.

## Reproduction and scope

The two gzip files contain complete Lean 4 source (gzip used only for transfer):
- sims/BasisCrossBridge3.lean.gz, SHA256 of decompressed source b137dd564267d8ee91d898fc50bb775a229ecc267ca79411e36001f9a66f6edb.
- sims/BasisCross3.lean.gz, SHA256 of decompressed source e69ce0808697e042164cfa8f506db1a6e8238448eb86035e108559f286c3fa91.

Replay by gzip -dc FILE.lean.gz > /tmp/FILE.lean, then lean /tmp/FILE.lean using Lean 4.36.0-rc2. All declarations compiled locally. Printed axiom sets of the bridge and six scalar theorem declarations contain only propext, Classical.choice, Quot.sound. No sorry or finite-field assumption. The field-specific proof prerequisites (G2/G3 to Walsh transport, full rank, mean-mode independence) remain the upstream mathematical statements, not newly formalized in these files.

This proves a field-uniform reduction of the missing-mode basis/basis frontier, not full basis/basis exclusion. In particular it excludes all but one aligned pattern when both means omit a coefficient. The original C10^4 candidate remains author-level pending required independent complete-original reviews. No verified original-solution count changes.
