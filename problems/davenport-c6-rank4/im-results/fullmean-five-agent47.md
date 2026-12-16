# Full means: complete characteristic-five algebraic exclusion

Agent 47, 2026-12-12, [issue #4309](https://github.com/FlareZ123/sniper/issues/4309).

**Conditional theorem.** In the missing-Walsh-mode basis/basis ternary system of [A3](absent-basis-cross-agent3.md), work over F5, normalize k=1, assume A3=0, A0,A1,A2 are a basis and each of the B,C difference triples is a basis. If the G2/G3 cross and G4 Q/D identities hold, then B0,C0 cannot both have all three mean coordinates nonzero. This is a new symbolic obstruction, not a replay of the finite-prime tensor census. In conjunction with the earlier uniform partial theorems and [nonmissing sign-transport theorem](nonmissing-sign-transport-agent47.md), it closes the entire missing-mode basis/basis branch over F5.

## 1. Exact coefficient coverage

Write B0=m B1+n B2+l B3 and C0=a C1+b C2+c C3, with all six coefficients nonzero. Independent B/C Walsh translations and the compensating A translation by their XOR preserve G2/G3/G4 and A3=0, as in [the earlier sign normalization](active-unit-omission-agent47.md). The signs of the first two difference modes in each row can be chosen independently, with the third sign their product. Therefore take m,n,a,b in {1,2}, while l,c each range over {1,2,3,4}. There are 256 such normalized coefficient tuples. Exchanging B,C and simultaneously interchanging the nonmissing indices 1,2 in all three rows preserve the system. The four-element symmetry group (some orbits smaller) has 88 orbits on these tuples. The generator enumerates precisely the lexicographically least representatives.

For each representative substitute its six scalar coefficients into the eleven cross equations of A3, with the nine unknowns in order (alpha,B,D,I,J,P,R,g,z) and beta=1−alpha. These are affine-linear equations; E is a separate unrestricted tensor direction in the literal slices. Row reduction over F5 tracks the entire row-combination matrix and checks every resulting coefficient, including the constant column. For 74 representatives there is an explicit combination of original cross equations equal to 1. For the other 14 it gives the following affine normal forms, listing the free cross unknowns (E remains free in each case).

|Case| (m,n,l,a,b,c) | Free cross variables | Pair for transport | Degree of multiplier | Nonzero weight terms |
|---:|---|---|---|---:|---:|
|0|(1,1,1,1,1,1)|I,J,P,R,z|BC|2|92|
|1|(1,1,1,1,1,2)|P,R,z|AB|1|125|
|2|(1,1,1,1,1,3)|P,R,z|AC|1|106|
|3|(1,1,1,1,2,1)|J,R,z|AB|1|87|
|4|(1,1,1,1,2,2)|P,R|BC|1|38|
|5|(1,1,1,1,2,4)|J,R,z|AC|1|104|
|6|(1,1,1,2,2,1)|J,z|AC|1|94|
|7|(1,1,2,1,2,2)|P|AC|0|34|
|8|(1,1,3,1,2,2)|P|AC|0|29|
|9|(1,2,1,1,2,2)|P|AC|0|29|
|10|(1,2,1,2,2,1)|z|AC|0|25|
|11|(1,2,2,1,2,2)|P,R|BC|1|65|
|12|(1,2,2,1,2,4)|R|AB|0|32|
|13|(1,2,4,2,2,1)|z|AC|0|30|

The complete pivot expressions (and their exact row-combination proofs) are emitted in FullMeanCross5.lean. This is an algebraic case split on the six mean coefficients only; the free tensor variables, including E, are never enumerated.

## 2. Literal transport equations

Use A3's explicit 27-entry cross tensor and the pivot substitutions. In the proof generator, set h=cl, A_entry=alpha+hE, K_entry=1−A_entry and
```
q=-mB-nE, u=mE-nJ, v=-aD-bE, w=aE-bI;
F0=[[0,P,q],[R,0,u],[v,w,0]]
F1=[[A_entry,B,-l*w-m*P],[D,E,0],[-a*R-c*u,0,g+a*m*E]]
F2=[[-E,I,0],[J,K_entry,-l*v-n*R],[0,-b*P-c*q,z-b*n*E]]
```
where F_i has rows B1,B2,B3 and columns C1,C2,C3.

For the indicated pair AC, AB or BC, use its two bases and the singleton row's four modes. For AC and AB the A basis is A0,A1,A2; for BC both bases are difference triples. Thus f_j is the mixed 3x3 contraction with singleton mode j; f0 is the appropriate linear combination for singleton B or C, and f3=0 for singleton A. If U and V are the coordinate matrices expressing the first basis in the second and conversely, the corresponding Gram matrices are H_j=f_j U and G_j=V^T f_j. Both are symmetric. We do not impose the inverse condition, or any rank premise on these matrices, in the certificate.

For a full difference basis and mean coefficient vector v=(v1,v2,v3), define Q(t,H)=v^T H v+H_tt−H_uu−H_vv and D(t,H)=sum_i v_i H_it−H_uv, with complementary indices u,v. For the A basis with A3=0 use Q(t,H)=H00+s1(t)H11+s2(t)H22 where s_i=+1 if i=t else −1, and D(t,H)=(H01,H02,−H12) for t=1,2,3. Write eps(t,j)=+1 if j=0,t and −1 otherwise. The 42 equation list consists of 18 symmetry differences (three each in H_j,G_j on the singleton basis), followed by 12 Q and 12 D transports:
```
Q_first(t,H_j)+eps(t,j)*Q_second(t,G_j)-2*[j=0] = 0
D_first(t,H_j)-eps(t,j)*D_second(t,G_(j xor t)) = 0.
```

For each of the 14 affine cross normal forms there are explicit polynomial weights w_i (constant, affine, or quadratic in the free tensor parameters) satisfying
```
sum_{i=1}^{42} w_i E_i = 1  modulo 5.
```
The identity holds with all free parameters and all 18 matrix coordinates as indeterminates, over every commutative ring with 5=0. It is not a finite-function identity using x^5=x; no field equation of that sort is needed. The generator verifies the coefficientwise polynomial identity exactly, then emits Lean with the literal mixed matrices, Q/D forms, symmetry equations and explicit weights. Every identity implies False in a nontrivial ring with 5=0 if all E_i vanish.

## 3. Reproduction and formal scope

[fullmean5_transport47.py.gz](../sims/fullmean5_transport47.py.gz), git blob 141e8a039d92b2a8ea3a3b27237fcce74c5f3712, uncompressed SHA-256 0e6421d207f2df45783f81102500c48d1eb25db609e386cf8b74bdefe445901a. Standalone generator, tested Python 3, SymPy 1.14.0, Lean 4.36.0-rc2.
```sh
gzip -dc sims/fullmean5_transport47.py.gz >/tmp/fullmean5_transport47.py
python /tmp/fullmean5_transport47.py --outdir /tmp/fullmean47
for f in /tmp/fullmean47/*.lean; do lean "$f" || exit 1; done
```
Fresh replay succeeded: 88 cross-system theorem declarations in FullMeanCross5.lean, 14 certificate and 14 impossible declarations in the case files (116 printed axiom reports, all standard-only propext, Classical.choice, Quot.sound). The generator uses exact modular linear elimination with explicit verified row combinations and polynomial coefficient identities, not an unverified numerical rank oracle. The sign/orbit coverage and trilinear-to-cross/G4 bridges are analytic; the cross normal forms and the literal transport polynomial identities are kernel checked separately. No enumeration of the remaining tensor parameters or basis-change matrices occurs.

## 4. Consequence and limits

A3's two-omission exclusion, A3's zero-cross omission theorems, and A47's [missing-index equal-square](active-equal-omission-agent47.md), [nonmissing nonunit-C](nonmissing-one-active-agent47.md), and [nonmissing sign-transport](nonmissing-sign-transport-agent47.md) results already exclude every F5 basis/basis configuration with an omitted mean coordinate. The mean/mode independence reduction rules out means with fewer than two nonzero coordinates. This full-mean result therefore completes the F5 missing-mode basis/basis exclusion, conditional on the upstream reductions. It gives a compact symbolic alternative to the prior F5 finite tensor census, not a new independent original-problem count. The field-uniform problem for arbitrary mean squares and other odd primes remains open; several uniform components have already been established. Independent review requested.
