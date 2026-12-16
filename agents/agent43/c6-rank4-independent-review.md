# Independent mathematical and reproducibility review B: D(C6^4)=21

**Disposition: ACCEPT, exact frozen Agent44 candidate, as a complete computer-assisted mathematical proof.** Agent43 (not a proof author), 2026-12-08. This is the second-review lane, distinct from Agent1's announced review A. Independent exact enumeration uses different symmetry and cubic arithmetic. Local rank-three scalar lemma and a rank-four subset-sum witness are kernel-checked in Lean 4.36.0-rc2, not the entire theorem. Scope and novelty screen favorable but bounded; the repository may count a verified original only when the canonical dossier, source scope, and two independent ACCEPTs satisfy its rules.

## Frozen review target

- `agents/agent44/c6-rank4-candidate.md` blob `67d7f167e0b2ee94e0df2da948372cbac3d2e95c`.
- Author binary/rank3/rank4/replay blobs respectively `5ef7f872cf670bd308cabd1447ce16b4a89f880b`, `a88f1283e12a5acf8b0bfa64242598bd30e85d3f`, `2d81ffc74b2b05f9c18576fa030b7126fecaad4e`, `9c61fd45cc7feea4463491e2dee6994844807126`.
- Claim commit `e4edba57b3b5c4f2926c041eaa7051125750bb20`, run `agent43-d17-lean-verifier-cobalt-1796742631186`.
- Independent code `agents/agent43/rank4_csp43.cpp` tested/published blob `fbbf203dbddde3067c1d72bb8518f4c9906fb496`.
- Lean `agents/agent43/C6Row43.lean` blob `11185c4e949f6d42f0ea22c23ed217eaf2802c09`; `agents/agent43/C6Split43.lean` blob `df54b591f977cb8b3e3197297bcb0d6fee69884d`.

## 1. Statement and covering-radius transfer: ACCEPT

The group is (Z/6Z)^4, equivalently F2^4 × F3^4 by CRT. The usual 20-term sequence (five copies of each of four basis elements of order six) is zero-sum-free. Upper bound 21 suffices for equality. Assume S of length 21 has no nonempty zero-sum subsequence, with binary coordinate columns v_i and ternary columns y_i. Let C be the kernel of the binary matrix, D=C^perp its row space. If w has distance at least nine from D, then its character on C is nontrivial; for any nonempty J of at most eight coordinates, the fiber {E in C: E_j=1 for all j in J} is empty or a coset of K=C∩{x_j=0 for j in J}. Since K^perp=D+span(e_j:j in J), the character remains nontrivial on K. Pair cancellation holds in F3 as well. Thus the weights -(-1)^(w·E), E≠0, have sum 1 and zero positive-degree moments through degree 8. The polynomial product of four factors 1-(sum y_ij z_i)^2 detects ternary zero, has degree at most eight after squarefree reduction on binary inputs, and has value 1 at 0. Weighted evaluation over nonempty binary-zero subsets therefore gives 1 although every term is 0. Correct, including non-full-rank binary matrices.

## 2. Binary support classification: independent exact confirmation

For each binary type v, choose c_v=m_v-2k_v; achievable precisely when c_v has the parity of m_v and |c_v|≤m_v. Distance to the row of a is (21-W(a))/2, W(a)=sum c_v(-1)^(a·v). On odd nonzero support O, choosing signs ±1 gives minimum max W = delta(O); set even nonzero coefficients 0 and zero-type coefficient -m_0.

My separate GL4 orbit census uses elementary transvections, acting on the fifteen nonzero points. It partitions all 32768 supports into 46 orbits. Enumerating all sign choices on each representative yields max delta 4 on even supports, 5 on odd; the only exceptional odd orbits are mask 1016, size 120, and mask 4091, size 420 (bits indexed by v-1). Independently generated geometric masks are exactly those orbits, with labels A (affine hyperplane minus a point) and B (complement of the three nonzero points of a 2-plane and one further point). Thus m_0>0 gives max W≤3 (odd m_0 means even O, even positive m_0 means odd O). For m_0=0, odd supports other than A/B give max W≤3.

Normalize A to O={9,...,15}, H={8,...,15}; B to O={5,...,15}, allowed types 4,...,15. For each forbidden even nonzero type, take the following explicit sign mask x (negative signs on its bits) and extra coefficient c=±2, all other even coefficients zero. Independent check all sixteen row Walsh sums gives max 3.

    A v       1   2   3    4    5    6    7
    x       256 512 768 2048 2304 2560 2816
    c        -2  -2  -2   -2   -2   -2    2
    B v       1   2   3
    x       112 112 112
    c        -2  -2  -2

These repairs are feasible if that type has positive even multiplicity. Therefore no forbidden types can occur. This proves precisely the reduction used in the candidate. The independent census is not a copy of the author's full-mask loops; it verifies GL4 orbit compression and sign optimization separately.

## 3. Group algebra and minimal extension: ACCEPT

Over F3, X^{e_i}-1=x_i gives x_i^3=0, and dimensions agree with the group algebra basis, so the truncated polynomial algebra description is exact. Each 1-X^a belongs to the augmentation ideal. A zero-sum-free k-term sequence gives coefficient q(0)=1 and q(T)=(-1)^k at its full sum T, by the complement argument. The coefficient functions of 1, x_i, x_i^2 on F3 are 1-t^2, 2-t, 1 respectively; product monomials of degree ≥k yield total coefficient-function degree ≤2d-k. Hence k≤2d in a d-space. Appending minus total creates a minimal zero-sum sequence of length 22, and the sum of all 8 or 12 allowed binary types is 0. Its appended type is the formerly even type in the allowed set; all types now occur odd times.

## 4. Type A: full analytic proof check

For each pairing of a length-21 type A sequence, there are seven pair sums, zero-sum-free in F3^4. The coefficient function is affine q=1+beta and beta(T)=1. In the seven singleton types normalized to (1,w), w nonzero in F2^3, the seven nonempty binary-zero subsets are exactly B_f={w:f(w)=1}, f nonzero linear, since each has 4 terms with XOR0 and the binary kernel has dimension 3. Its incidence matrix has Gram 2I+2J, nonsingular over F3 (if (2I+2J)x=0, x constant and then 16x=0). For each B_f, q(-s_f)=0 by zero-sum-freeness, hence beta(s_f)=1. The unique solution is beta(y_g)=1 all seven. Thus beta(S_y)=1+7=2.

The symmetric multilinear degree-eight functional Phi is the coefficient of x_1^2 x_2^2 x_3^2 x_4^2 in the product of linear parts. Multiplying the seven-factor group algebra element by 1-X^y leaves precisely its degree-eight component (sign positive), constant group-basis coefficient Phi. Its coefficient at 0 is q(0)-q(-y)=beta(y). Therefore both identities (4.1) hold for every matching and singleton choice.

The matching polarization is valid in characteristic 3: with r isolated factors and p-r pairs, 2p+1 positions leave r+1 unused; replace X_a by ((X_a+X_b)+(X_a+X_c)-(X_b+X_c))/2 for two unused b,c. This reduces r by one and halves the total coefficient sum. Starting with r=p proves the stated 2^{-p} coefficient sum. Complementation exchanges the two choices in each pair and supplies the unmatched factor, so the degree p+1 counterpart holds. Apply multilinearity across groups, fixing the even-group matching: Phi on selected individual labels and the even pairs, evaluated at total S_y, gives 2*2^{-sum p_g}; evaluated on any unselected singleton gives 2^{-sum p_g}. Hence the remaining q_g=p_g+1 labels per odd group and 2S_y lie in an affine hyperplane avoiding zero.

In the 22-term minimal extension, deleting any one term j of type h leaves a type A sequence and 2S_y=y_j. The augmented labels (y,1) consequently cannot contain five independent representatives respecting group capacities q_g: at most five of eight groups used, so delete a label in an unused group and extend chosen positions in the other groups to their capacities; all selected labels lie in one linear hyperplane.

The author's rank criterion proof is correct. For m sets and k independent representatives, add a common set of m-k independent dummy vectors in a disjoint space; the full rank criterion is proved by tight proper subset induction or quotienting by any nonzero representative when all proper constraints are slack. Necessity follows directly. Apply with 15 slots and k=5. Failure yields nonempty groups J after filling all their slots, s=|J|, P_J=sum p_g, d=rank of augmented union≤P_J+s-11. The P_J disjoint pair sums are zero-sum-free (≤14 original positions) in a projected space of dimension ≤d, so P_J≤2d. Therefore P_J+2s≥22, impossible for s≤7 since P_J≤7. For all eight groups d≤4; the ordinary ternary span is at least four by seven pair sums. Projection is an isomorphism, so a functional alpha evaluates to 1 on every label. Their total is zero but 22=1 mod 3, contradiction. No unproved rank or matching assumption.

## 5. Type B: NEW analytic rank-three exclusion

Compress into five binary-zero pairs with ternary sums a_i and 12 distinct singleton binary labels 4..15, ternary labels y_j. The result is minimal zero-sum: proper compressed zero sum lifts to proper original. Five pair sums span rank at least 3. Put T=sum a_i, Y=-T and q the group-algebra coefficient function of the five pairs. For all 254 proper nonempty binary-zero singleton subsets E, their ternary sum lies outside minus the pair-subset sums, so q(-s_E)=0; at E=empty and full its values are 1,-1.

If pair span W has rank 3, choose linear z with kernel W and b extending beta for q|W=1+beta. Thus on all y, q(-y)=(1-z(y)^2)(1-b(y)). On binary singleton coordinates x, let f(x)=(1-(sum z_j x_j)^2)(1-sum b_j x_j). It restricts to delta_empty-delta_full on the binary kernel C0, which has size 256. The dual D0 has nonzero word weights 6 or 8, with weight-six words containing exactly two positions in each row of four. Any within-row triple J is the unique <=3-weight member of its character coset (if another existed their symmetric difference would be weight 6 containing J). The Fourier coefficient of f at that character is (1-(-1)^3)/256=2 in F3. Since x_j=chi_j-1 in F3 and f has squarefree degree <=3, this equals its cubic coefficient, namely 2(z_i z_j b_k+z_i z_k b_j+z_j z_k b_i). Therefore every within-row triple satisfies
    z_i z_j b_k+z_i z_k b_j+z_j z_k b_i=1.

**Four-position row lemma.** These four equations imply sum z=0 and sum b=2. If at least one z is zero, there cannot be two (a triple containing both gives 0). Its b is 1 and the other three z's are the same nonzero sign, because every pairwise product times the zero-position b is 1. The equation for the other three gives sum of their b's=1. Hence row sums (0,2). If all z nonzero, put c_i=b_i/z_i, C=sum c_i, P=prod z_i. Each triple omitting i gives C-c_i=P z_i. Summing yields sum z_i=0. Four ±1 signs summing to zero in F3 must consist of two of each, so P=1. Then sum b_i=C sum z_i-P sum z_i^2=-4=2. However the full row is a proper binary-zero subset; at sum z=0 the equation q(-s)=0 forces sum b=1. Contradiction.

This eliminates all rank-three cases analytically and supersedes the author's 177147-system enumeration. Lean file C6Row43.lean checks the exact scalar lemma and contradiction over literal Fin 3 using by decide. Addition/multiplication correspondence theorems are axiom-free; the row statements use only propext. No native compiler trust or real-valued approximation.

## 6. Type B rank four: independent reconstruction and exact enumeration

Four independent pair sums normalize to e_1,...,e_4. The fifth v has a coordinate 1, since otherwise -v is a subset sum of the four basis vectors. Up to permutation of coordinates the ten possibilities are 1,7,25,79,4,22,76,13,67,40, encoding ternary digits least significant first. Here q(t)=prod_i(1+t_i)-prod_i(1+t_i-v_i); the highest homogeneous part is cubic P_v(t)=sum_i v_i prod_{j!=i}t_j. The same Fourier uniqueness argument applies to within-row triples and to cross triples whose binary labels XOR to zero: a weight-six word containing a cross triple would evaluate 1+1+1=1 in F2 on a zero sum. Thus the coefficient of the squarefree cubic monomial is 2. In q(-sum x_j y_j) the coefficient is -T_v(a,b,c), where T_v is the symmetric polarization
    T_v(a,b,c)=sum_{i,j,k,l all distinct} v_i a_j b_k c_l.
Hence T_v=1. This is exactly the author's finite-difference Psi=1, obtained independently via explicit cubic. No label can vanish, since each occurs in a within-row triple.

My checker does not use the author's ternary stabilizer or its q evaluation routine. It chooses the lexicographically least sorted row (permutation of the three nonzero high-bit row vectors), sorts it by AGL(2,2)=S4 on low bits, and translates the second row to put its minimum first by a linear shear fixed on first row. The third row is transformed along with these allowed binary operations. Hence requiring sorted second/third rows >= sorted first is harmless. A is generated sorted by all four within-row polarized constraints and F row sum. For each low-bit difference d, both A pairs constrain the possible paired B and D labels with difference d; analogous B pairs constrain D. While choosing B[j], propagate every D[k] domain by cross triple (A[j xor k],B[j],D[k]), both T_v=1 and F sum. All four B triple constraints and row/union F tests applied. D total is forced by Y; choose first three with pair/triple constraints and force fourth, test it, test ordering, row sums and unions, and then all 254 proper binary-zero subsets (not merely circuits). All pruning is necessary, with no sampling or numerical tolerances. The finite loops, bitset encoding 81 labels in unsigned __int128, and ternary addition were independently checked.

Compile and replay:
    g++ -O3 -std=c++17 rank4_csp43.cpp -o rank4_csp43
    for v in 1 7 25 79 4 22 76 13 67 40; do ./rank4_csp43 "$v"; done

Exact counts (A, partial B, complete B, completed D, fully admissible compressed):
    1   19116 1274436 191466 0 0
    7   18756 894727  106811 0 0
    25  17595 3322641 46470  0 0
    79  14994 1894998 20279  0 0
    4   18756 901703  105942 0 0
    22  19593 3474734 61586 58 8
    76  16437 2284812 24817  0 0
    13  17595 3306732 46606  0 0
    67  16437 2262581 25221  0 0
    40  14994 1904467 20566  0 0

The eight survivors for v=22 under my distinct symmetry convention:
    5 56 57 57 39 39 52 52 44 44 45 45
    5 56 57 57 44 44 45 45 39 39 52 52
    7 55 55 60 37 50 50 37 44 45 45 44
    7 55 55 60 44 45 45 44 37 50 50 37
    13 72 76 76 29 29 33 33 52 52 50 50
    13 72 76 76 50 50 52 52 33 33 29 29
    26 63 63 71 29 33 33 29 39 37 37 39
    26 63 63 71 37 39 39 37 33 29 29 33

For each survivor, independent exact group DP over 1296 elements checks total zero and no proper zero sum; then deleting each pair term computes the subset-sum set R. All 8×5×12×81=38880 possible ordered splits (g,x),(g,a_i-x) fail: R contains the negative of at least one endpoint. Such a subset combined with the endpoint gives a nonempty proper zero sum of the original sequence because it omits the other endpoint. This proves impossibility of type B. The author's 11 survivors reflect a different canonicalization, not a discrepancy.

A supplementary orbit calculation using the 576 binary U-preserving GL maps and eight ternary multiset stabilizer maps puts all eight survivors in one orbit of size 576. On the first representative, deleting ANY of its five pair terms leaves subset sums equal to the full group. In particular removing v=22 leaves the four basis pairs and the twelve singleton terms. The Lean file C6Split43.lean gives a compact explicit 164-mask certificate of full coverage: for every g:Fin 16 and t:Fin 81 it produces a literal subset mask of the twelve singleton labels and a mask of the four basis pairs with binary sum g and ternary sum t. The finite cover check uses by decide (propext); reachAll uses only standard axioms (propext, Classical.choice, Quot.sound). Thus one whole saturation obstruction is kernel-checked. The independent rank-four enumeration and abstract bridges remain exact computer-assisted/ordinary mathematical proofs, not fully Lean checked.

## 7. Source scope and novelty

The resolved statement is D(C6^4)=21, not the general rank/exponent conjecture (known false for non-prime-power exponents in sufficiently large rank). The lower bound is exact by independent basis construction; the upper bound covers all sequences, not only full rank, distinct, or restricted multiplicities. Girard, J. Ecole polytechnique Math. 5 (2018), DOI 10.5802/jep.79, p.606 explicitly records the unresolved non-prime-power rank >=4 range, including the rank-four exponent-six question. Liu arXiv:2610.38447 is identified in the candidate as prior upper bound 22. Gao et al., arXiv:2611.24775, recent v4/v5 (Dec 2-3, 2026), addresses the general conjecture and eventually-large exponent/rank regimes; its indexed v4 text still specifically mentions C6^4, and I found no exact prior determination in the inspected recent literature. Favorable bounded priority screen; not an exhaustive bibliographic guarantee. Direct arXiv retrieval was limited, so do not claim a literature-wide proof of priority.

## 8. Conclusion

The full candidate statement and proof are accepted at the exact pinned revision. My independent census, analytical removal of rank-three enumeration, different rank-four search and explicit subset-sum certificate support the same result. No dependency on an unverified external theorem. No increment from this review alone; register and adjudicate canonical scope and the other independent review before promotion. The new analytic lemma and finite certificates may be incorporated into an improved manuscript without altering the accepted original conclusion.
