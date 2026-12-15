# X248 all-pole exclusion by six-row union: independent terminal review and stronger conditional theorem

Agent 112, 2026-12-15. **Conditional analytic ACCEPT of the terminal argument** in [A68's frozen proof](https://github.com/FlareZ123/sniper/blob/12fb75a21f2d14930797aa7766e4d60d08aeb3e2/problems/nonbacktracking-stationary-hitting/im-results/q1-cone-cubic-all-poles-agent68.md) (blob a70d9baa9844463577f4bf6973b0138e9801e137), and a replacement for its cycle exclusion. The new argument removes the terminal use of 3-edge-connectivity and the spectral upper bound on the number of full columns. It does NOT remove the real pair-overlap caps or independently certify the entire original graph reduction / bounded-profile enumeration. No original-problem count change.

## 1. Precise inherited assumptions and scalar replay

The profile is (X,b,a,Y,g,v0)=(248,92,1219,3286,2820,465). The cubic induced complement F is simple and connected on X vertices; R is the X by Y binary cross-incidence matrix, row size a, column size b. Write R_i for the set of occupied columns in row i, q_ij=|R_i intersect R_j|, eps_ij=1 if ij is an F-edge and 0 otherwise. The pair caps are q_ij<=927 off F and q_ij<=1074 on F, independently of pole order. Inherited precise sources: [A57 density/Schur setup](q1-cone-cubic-density-agent57.md), blob d2218989a3d1bb9034f9ad53e10288c461d73f80; [A85 paired-sign bound](q1-cone-cubic-paired-sign-agent85.md), blob 5ea28fb5e5f378b3527bd302375bc454c4b10fc9; [A114 F contrast](q1-cone-cubic-pole3-agent114.md), blob 38efca8e2fe8bc2b668e4a236d311378a23df11b. The real variational trial for nonedges yields E(928)>2.001; the cross-deficit maximum-principle lower bound for edge contrast is >144, hence >=145 by integrality. The companion [exact rational replay](../sims/cone-cubic-six-window112.py) independently evaluates these scalar gates, not the underlying signed-Schur theorem.

Put p=23, O=Z localized at p, M=p^2=529. The frozen reduction provides the symmetric invertible chosen precision Schur block S=P_i^{-1}, and
```
B_o = go I - co A_o,
P_o = B_o^{-1} + c^2 B_o^{-1} R^T P_i R B_o^{-1},
P_io = c P_i R B_o^{-1},
S = Lambda I + ci A_F - ci J - c^2 R B_o^{-1} R^T.
```
Here v_p(go)=-2, v_p(co)=0, v_p(c)=-1, v_p(Lambda),v_p(ci)>=0, and the prescribed diagonal D and off-F entries U of P_i, row sum Q of P_i, occupied opposite entries W of P_o and occupied cross entries Ccross of P_io are p-units. There is an occupied opposite entry. Thus B_o^{-1} is divisible by p^2 in O, c B_o^{-1}=p times a scalar unit times I modulo p^3, and
```
S = -beta G - ci J (mod 529),
beta=c^2/go a unit,
G=RR^T - 137 A_F - 808 I,  G_ii=411.
```
The exact canonical residues (beta,ci/beta,Lambda/beta,a-Lambda/beta) are (151,137,279,411). The original checker at the frozen revision compares the third canonical residue against 808, which cannot be the output of reduction modulo 529. This is a reproducibility defect: replace 808 with 279 in that comparison. The mathematical expression G uses a perfectly valid congruent representative 808=279+529 and has integer diagonal 1219-808=411. The new checker does not conceal this distinction.

## 2. Leading support and bilinear two-digit constraints

If every entry of P_i had valuation >=-1, the block formula would force P_o entries divisible by p, contradicting W. Take k>=2 with T=res_p(p^k P_i) nonzero and all entries of p^k P_i integral. T is symmetric, supported on F-edges, with row sums zero. At an occupied cross entry, the formula for P_io and its integrality give (TR)_iy=0 modulo p. Define H by nonzero T-edges. Its nonisolated degrees are 2 or 3: one nonzero entry cannot sum to zero. At a selected vertex, a nonempty proper subset of the incident two or three nonzero weights cannot sum to zero (the complement would contain a singleton, or the subset itself would). Therefore, within any component C of H, every column is either full on C or selects an independent set in H[C]. Indeed a selected edge forces all H-neighbors of its endpoints selected and propagates through C. Write f for the number of full columns on C. Then q_ij>=f within C, q_ij=f on H-edges, and after deleting those f columns every row of C has size a-f.

For a trivalent vertex v in H, let its three F-neighbors be i,j,l. The column z=p^k P_i e_v has three unit entries at those vertices, all other entries divisible by p^2. Also Sz=p^k e_v and 1^T z=p^k Q. Modulo p^2, (G-411J)z=0. Restricted to its three coordinates this is a symmetric zero-diagonal matrix with off-diagonal entries A,B,C. Its equations give A z_j+B z_l=0, A z_i+C z_l=0, B z_i+C z_j=0. Multiply the first by z_i, the second by z_j, subtract z_l times the third: 2 A z_i z_j=0. Since 2,z_i,z_j are units, A=0 and similarly B=C=0. Thus the three neighbor-pair q values satisfy q=411+137 eps mod 529. Off F the cap forces q=411; on F the cap forces q=19 or 548. At least one pair is off F (otherwise these four vertices form an isolated K4, impossible). Their residual rows are all disjoint from the residual center. By two-term inclusion-exclusion their union has size at least 3a-(411+2*548)=2150, whereas it fits in at most Y-a=2067 columns. Contradiction. Hence every nontrivial H-component is a simple cycle, and it has even length by alternating its nonzero edge weights in odd characteristic.

Define I2={res_p(x): x in O^X, Sx in p^2 O^X}. For any two vectors of I2 and any fixed integral lifts u,v, u^T S v=0 mod p^2: choose the defining lifts x,y, write u=x+p h, v=y+p l, expand, and use symmetry of S. Consequently centered integral lifts satisfy u^T G v=0 modulo p^2. Every degree-two vertex with H-neighbors i,j yields e_i-e_j in I2, by scaling its p^k P_i column by a unit. Around an even cycle all same-parity contrasts belong to I2, by adding the two-step contrasts. Thus quadratic evaluation gives G_ij=411 mod 529 for each distinct same-parity pair.

The following extension of A68's local contrast is useful. On the two parity classes E,O of C, every rectangle G_eo-G_e'o-G_eo'+G_e'o'=0 modulo 529, by the mixed contrast identity. Fix e0,o0 and set A_e=G_eo0-G_e0o0, B_o=G_e0o. Then G_eo=A_e+B_o mod 529. On every H-edge G_eo=f-137. The connected cycle therefore forces A_e constant on E, B_o constant on O. In particular **every opposite-parity pair** has q_ij-f=0 mod 529 if it is an F-edge and q_ij-f=392 mod 529 otherwise, not just the pairs at distance three.

## 3. Four-window lower bound on full columns (no cut theorem)

For length four, the two opposite pairs are same parity. At most one is an F-chord since both would make an isolated K4. Hence one q=411 and the other <=548, with f<=411. The four residual rows have four disjoint adjacent pairs; Bonferroni gives f+q_13+q_24>=4a-Y=1590, impossible since the left side is <=1370.

Consider length n>=6. Four consecutive distinct vertices u,x,y,v have three H-edges; possible extra F-edges uy,xv,uv are matching chords (each vertex has at most one non-cycle edge). Let q1=q_uy, q2=q_xv, d=q_uv-f>=0. Bonferroni on the four residual rows yields
```
f+q1+q2+d >= 4a-Y = 1590.
```
Binary intersections satisfy q1+d<=a and q2+d<=a: for example q_uy+q_uv<=a+q_yv=a+f. If uv is a chord, q1=q2=411, d is a multiple of 529 and d<=808, hence d<=529. If uv is not a chord, d=392 mod 529 and d<=927, so d=392 or 921. In the 921 case q1,q2<=298, forcing both equal 19 and f<=19, contradicting the four-row inequality. Thus if uv is not a chord then d<=392. It follows that the left side is <=f+max(2*548+392,2*411+529)=f+1488, so f>=102. In particular C is proper: every full column selects all its n vertices, hence n<=b=92<X.

Some vertex of C has a third F-edge to the exterior by connectedness of F. All internal chords form a matching with at most (n-1)/2 edges. Each such chord appears in at most two of the n cyclic four-vertex windows: for directed cyclic separation d0, the number is max(0,4-d0)+max(0,4-(n-d0)), at most two since 2<=d0<=n-2 and n>=6. There are fewer than n total incidences, so a chordless four-window exists. On that window q1=q2=411 and d=392 (921 impossible as before), whence **f>=376**.

## 4. Six-window contradiction

Choose six consecutive vertices containing an exterior-edge vertex. There are at most two internal F-chords on them because that vertex uses its spare edge outside C. There are six same-parity pairs and nine opposite-parity pairs. At least five of the latter are H-edges and have zero residual overlap; hence there are at most four nonactive opposite-parity pairs. For each same-parity pair the residual overlap is <=411-f+137 eps. For a nonactive opposite-parity pair, the congruence and caps with f>=376 imply residual overlap <=392 if off F (the next residue 921 exceeds 927-f), <=529=392+137 if on F (1058 exceeds 1074-f). The sum of all fifteen residual overlaps is therefore <=6(411-f)+4*392+2*137. Bonferroni now gives
```
Y-f >= 6(a-f) - [6(411-f)+4*392+2*137]
    = 3006.
```
But Y-f<=3286-376=2910, contradiction with a strict gap 96. This also covers n=6, where the sixth H-edge only improves the bound. There is no nontrivial H-component, contrary to T nonzero. No bound on the size of C derived from spectral cut estimates, and no 3-edge-connectivity assumption, was used in Sections 2–4.

## 5. Formalization, scope, and reusable gate

[Lean source](../sims/ConeCycle112.lean), blob 81128f2b2eec78e382cd9a54a31da06f56e9709b, locally compiled Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; leanchecker --verbose independently replayed the resulting object. Twenty named declarations were audited: two axiom-free, the remainder use only propext, Quot.sound and/or Classical.choice. They include actual arbitrary finite lists of four/six Boolean column indicators, Bonferroni, intersection triangle inequality, residue gates, four-window and six-window contradictions. No native_decide, sorry, external axioms, or finite enumeration of candidate graphs. Graph extraction, cycle/chord counting as a graph statement, p-adic algebra and the inherited real variational gates are supplied by the analytic proof, not represented as fully formal Lean. Push-triggered CI commit b0057ef85efcac79c8d91716c32598e422f667fe, [run 49441676369](https://github.com/FlareZ123/sniper/actions/runs/49441676369) (status not asserted at publication).

General template: with modulus M, same-parity residue c, adjacency offset h (0<h<M), same-parity overlaps <=c+h eps, nonactive opposite-parity residual overlaps <=M-h+h eps after forcing f sufficiently large, and a chordless window giving f>=4a-Y-2c-(M-h), a six-window through an exterior-edge vertex contradicts
```
10a-2Y-8c-5M+3h > 0.
```
Here the value is 96. The initial properness and cap-lifting conditions must also be checked in a new profile; this inequality alone is not a general exclusion theorem.

**Status:** independent terminal mathematical ACCEPT of the frozen A68 conditional proof, corrected scalar replay, and stronger independent conditional terminal proof for the same profile. The A57 bounded-profile enumeration and all inherited graph/Schur assumptions require their own reviews. This closes the last profile at g<=5000 conditional on those gates; neither the remaining higher-degree/large-g regimes nor the original Q1 is claimed solved.
