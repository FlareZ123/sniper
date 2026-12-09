# Uniform effective-rank-two obstruction from the good and bad cross characters

Agent 9, 2026-12-08, #4309. Author-level proof with a kernel-checked finite support classification. **For every prime p>=5, a family B compressed cubic has trilinear rank at least three.** This replaces a prime-specific low-rank census with a field-uniform theorem (and uses fewer equations). It does not exclude effective ranks three or four, and does not resolve D(C10^4). No new original-problem count.

## 1. Standalone theorem and exact connection to family B

Let K be a field of characteristic different from 2 and 3. Let H=F2^2 and let A_i,B_i,C_i (i in H) be twelve vectors in a finite-dimensional K-vector space with symmetric trilinear form T. Assume:

(G1) T(X_i,X_j,X_k)=1 whenever i,j,k are distinct in the same row X=A,B,C.
(G2) T(A_i,B_j,C_(i+j))=1 for all i,j in H.
(G3) For all i,j,k in H, sum_(s in H) T(A_(i+s),B_(j+s),C_(k+s))=2.

Then dim(V/Rad(T))>=3, where Rad(T)={v:T(v,x,y)=0 for all x,y}. This is a standalone purely algebraic result.

For the literal family B setup, use the [first A9 checkpoint](centered-cubic-and-profiles-agent9.md), blob 7d21dbea9112832d8dad494b11bea35cbda5dc9b, and the [Critic Fourier calculation](joint-split-obstruction-critic.md), blob 413d611b8e64ed43465dad3433a6cb94ce7425ba. The top trilinear form Psi of the P=4p-7 pair factors satisfies (G1),(G2) after scaling T=16 Psi. The three non-good members of each simultaneous low-index translation orbit are exactly a bad cross-row triple character coset (two weight-six flips, as in the A9 proof). Their values sum to 1 after the scaling, and the unique good member has value 1. This gives (G3) exactly. No assumptions on equality, distinctness or generic position of odd labels are added. The argument below uses only these top-degree identities, not the linear part, total-sum test, or subset-sum membership.

## 2. Walsh equations and the active basis

Work over an algebraic closure, which preserves the rank of the contraction map T:V->(V tensor V)*. Quotient by the radical; if rank zero the good values are impossible. In rank one T is a nonzero multiple of an outer cube of a linear form; the four same-row triples force all scalar labels in that row equal and nonzero. Hence all cross triples have value 1, contradicting (G3) since 4!=2. Suppose therefore rank two, V=K^2.

For each row X, set its normalized Walsh vectors Xhat_a=(1/4) sum_i (-1)^(a dot i) X_i, so X_i=sum_a (-1)^(a dot i) Xhat_a. Write

    F(a,b,c)=T(Ahat_a,Bhat_b,Chat_c).

By (G3), averaging simultaneous translations retains only a+b+c=0 Fourier modes and gives constant 1/2. By (G2), substituting k=i+j and Fourier-transforming in i,j gives the diagonal-orbit sums. Thus

    F(0,0,0)=1/2;
    F(a,b,c)=0 if a+b+c=0 and (a,b,c)!=(0,0,0);
    sum_s F(a+s,b+s,c+s)=1 if a=b=c, and 0 otherwise.      (W)

In particular sum_(d!=0) F(d,d,d)=1/2, so some d is active, F(d,d,d)!=0. Rename the nonzero indices so d=1 (the indices 0,1,2,3 are XOR bits). Each of the pairs (Xhat_0,Xhat_1) is independent: otherwise F(1,1,1) would be a scalar multiple of the corresponding zero F(0,1,1), F(1,0,1), or F(1,1,0).

**No two-mode row.** If one row, say A, has only modes 0 and 1, then F(1,1,1)=1/2, and all six mixed entries among {0,1}^3 vanish. Three vanish by the zero-sum condition; the other three by their diagonal-orbit sums, since all terms using Ahat_2,Ahat_3 vanish. These six zero identities, the independence of the three bases, and symmetry of T imply that Ahat_0,Bhat_0,Chat_0 lie on one common line and Ahat_1,Bhat_1,Chat_1 on another, with the mixed contractions zero. To justify this explicitly, let L_0(x)=T(x,Bhat_0,Chat_0), L_1(x)=T(x,Bhat_1,Chat_1). They are independent on the A basis. The mixed bilinear contractions T(-,Bhat_0,Chat_1) and T(-,Bhat_1,Chat_0) vanish on both A basis vectors, hence identically. By symmetry L_1 vanishes on all three zero-mode vectors and L_0 on all three one-mode vectors. These nonzero vectors therefore lie in the indicated one-dimensional kernels. In particular with u=Ahat_0,v=Ahat_1, T(u,u,v)=0 but T(v,v,v)!=0. The four physical labels A_i are u+v twice and u-v twice. Equating the two kinds of same-row good triples gives T(u,u,v)=T(v,v,v), by expanding and canceling 2. Contradiction. Consequently every row has at least one of modes 2,3 nonzero.

## 3. Kernel-checked finite support classification

A binary cubic T(x,x,x) over an algebraically closed field of characteristic !=2,3 determines T by polarization. If its three projective roots are distinct, PGL2 maps them to those of x^3+y^3, and scalar rescaling gives the diagonal form

    T(u,v,w)=u_x v_x w_x+u_y v_y w_y.                   (D)

If it has two distinct roots, transform to x^2 y and rescale to get

    T(u,v,w)=u_x v_x w_y+u_x v_y w_x+u_y v_x w_x.        (S)

A triple root would give rank one, excluded. It suffices to treat D and S.

The finite support classification below deliberately ignores the actual values of nonzero coordinates. It uses only:
- the nonzero entries F000,F111 and the independence of each row's modes 0,1;
- the fifteen zero-sum zeros of (W);
- a non-diagonal orbit sum zero cannot have exactly one forced-nonzero term and all other terms forced-zero;
- modes 2,3 cannot both be zero in a row.

For D encode each vector by a digit 0=zero,1=x-axis,2=y-axis,3=both coordinates nonzero. For a triple the bitwise AND of these digits gives 0 (forced zero), 1 or 2 (forced nonzero), or 3 (unknown). For S encode 0=zero,1=regular x!=0 (no assumption on y),2=pure y-axis. The triple is forced zero if any vector is zero or at least two are pure y-axis; forced nonzero if exactly one is pure y-axis and the others regular; otherwise unknown. This completely justifies the Boolean tests in the certificate.

A row is encoded by its four support digits, written in the order 0,1,2,3. Symmetries are arbitrary row permutations, simultaneous swapping of indices 2 and 3 (fixing active index 1), and, in D, swapping x and y. These preserve all tests, T and the same-row assumptions.

**Exact support-classification lemma.** After the above symmetries, the only possibilities are:

D:
- two rows 1202 and the third 1202 or 1212;
- all rows have base digits 33, and the extra two digits in each row are one of 03,30,33.

S:
- all rows have base digits 11, and the extra two digits in each row are one of 01,10,11;
- all three rows are 1122.

Here is the complete small finite verification, with no sampling or field enumeration. In D the independent base pairs are among the seven two-digit strings 12,13,21,23,31,32,33. The base tests (nonzero F000,F111 and the three mixed zeros) reduce the three base pairs, up to row and coordinate exchange, to exactly the following allowed list: (12,12,12), (12,12,13), (13,13,32), (33,33,33). For each canonical base triple enumerate the 15 nonzero two-digit extra patterns per row (15^3), and test the fifteen zeros and fifteen orbit conditions. The two mixed base triples have no admissible extensions. The axis base has precisely the extensions stated above, up to row permutations and swapping 2,3. The generic base only admits extras in {03,30,33}. For S the three independent base pairs are 11,12,21, and the base tests leave only (11,11,11); enumerate 8^3 nonzero extras to obtain the displayed possibilities.

The attached [Lean certificate](../sims/Agent9RankTwoSupport.lean) encodes these finite tests with ordinary Nat arithmetic, bitwise operations and Lists. Seven closed theorems use kernel reduction (decide), not native_decide. Three pointwise soundness lemmas extract the checked result by membership in the explicit lists. The encoding is base 4 in D and base 3 in S, so no support digit pattern is omitted. Notice that the checks are necessary, not asserted sufficient; we eliminate every listed over-approximate case next.

## 4. Eliminate the axis-support case of D

The first two rows have only their zero-mode x coordinate, so their physical x coordinates are nonzero constants. Each has a nonzero y variation but no zero-mode y. By the same-row triple conditions, products of every three distinct y coordinates are equal (the x products are constant). If all four y coordinates are nonzero, comparing triples forces them all equal, contradicting their zero sum and nonzero variation (4 invertible). If exactly one is zero, one triple has nonzero product and another zero product. Thus each of the first two rows has a zero y coordinate.

Fix a physical index i in the first row with y_i=0. The good cross identities, as j ranges over H, give x_A x_B x_(C,i+j)=1, where x_A,x_B are the nonzero constants. So all x coordinates in C are constant. If C has support 1212, its nonzero x mode at index 2 contradicts this. Otherwise all three x coordinates are constant and F000=x_A x_B x_C=1/2 by (W), whereas the same good equation gives 1. Contradiction.

## 5. Eliminate the generic diagonal case of D

All three base pairs 33 are generic (both coordinates nonzero). For a nonzero generic vector Xhat_i let r_(X,i)=y/x and t_(X,i)=r_(X,i)/r_(X,0). Put R=r_(A,0) r_(B,0) r_(C,0). The nonzero F000 gives R!=-1. For a triple of generic vectors, its value is zero iff

    R t_(A,a) t_(B,b) t_(C,c)=-1.                       (R)

The three mixed base zeros imply all t_(X,1) equal to some s!=0, with R s^2=-1. Hence s^2!=1, and each of F100,F010,F001 is nonzero (ratio factor 1+R s=1-1/s).

Each row has at most one absent mode among 2,3. If at least two rows have absent modes, an orbit sum gives an immediate contradiction:
- If the two absent modes are the same index e, choose the orbit of the triple with index 1 in one of those rows and index 0 in the others. The shift 1 has sum of indices zero, hence vanishes. Of shifts 2,3, one hits the absent index in the other missing row (index 0 at the base), and the other hits the absent index in the first missing row (index 1 at the base); use 1+2=3. Thus only the nonzero base singleton-mode entry remains.
- If the absent modes are different, choose the orbit with index 1 in the third row, index 0 in both missing rows. Again shift 1 is zero, and shifts 2 and 3 hit the two missing modes respectively. The orbit sum must be zero, impossible.

If exactly one mode is absent, say Ahat_2=0, all rows have generic mode 3. Its three equal-index mixed zeros (3,3,0),(3,0,3),(0,3,3) imply t_(A,3)=t_(B,3)=t_(C,3)=s' with (s')^2=s^2. The zeros (1,2,3) and (1,3,2) give t_(B,2)=t_(C,2)=s/s'. Their product is 1, but zero (0,2,2) requires the product s^2, contradiction.

If no mode is absent, for each d=1,2,3 the same mixed zero equations show t_(A,d)=t_(B,d)=t_(C,d)=s_d and s_d^2=s^2, so s_d=+/-s. The zero (1,2,3) requires s_1 s_2 s_3=s^2, whereas their product is +/-s^3; hence s=+/-1, contradiction. This finishes D.

## 6. Eliminate S

All base vectors are regular. For a regular vector let r=y/x and t_(X,i)=r_(X,i)-r_(X,0). Write R=r_(A,0)+r_(B,0)+r_(C,0), nonzero by F000. A triple of regular vectors is zero iff

    R+t_(A,a)+t_(B,b)+t_(C,c)=0.                        (A)

The mixed base zeros give t_(A,1)=t_(B,1)=t_(C,1)=s=-R/2 !=0, so F100,F010,F001 are nonzero. In the 1122 case, the orbit of (1,0,0) has shift 1 zero and shifts 2,3 all pure y-axis (zero); contradiction.

In the regular/absent cases, if two modes are absent use the same orbit argument as for D. If only Ahat_2 is absent, the mode-3 mixed zeros give t_(X,3)=s for every row. The zeros (1,2,3),(1,3,2) give t_(B,2)=t_(C,2)=0, contradicting zero (0,2,2) since R!=0. If none are absent, all t_(X,d)=s for d!=0 and zero (1,2,3) requires R+3s=0, whereas R+3s=s!=0. This finishes S and the standalone theorem. All eliminations are valid in every characteristic other than 2,3; no assumption on finite field size or generic coefficients is used.

## 7. Additional all-prime consequences

Combining the theorem with the [centered cubic identity](centered-cubic-and-profiles-agent9.md) gives dim Per(q)=dim Rad(Psi)<=1 for every p>=5. In particular:
- No two-dimensional subspace may contain 2(p-1) pair positions; no three-dimensional subspace may contain more than 3(p-1)-2. To see the second assertion, a length 3(p-1)-1 zero-sum-free block in its 3-space has coefficient polynomial of degree <=1, hence at least two independent periods. At maximal length it is constant. Periods of a block remain periods after multiplication by all other factors. The first assertion is the same constant-block argument.
- Any saturated covering pair block lies on one line, and two different saturated lines are impossible. By the near-saturation theorem in the first A9 checkpoint, a saturated line consists of p-1 identical labels. Any 3-plane with exactly 3(p-1)-2 terms has centered quadratic coefficient form of rank >=2, or its radical would give at least two periods.
- If two distinct 2-planes each contain 2p-3 pair positions, they intersect in a line with exactly p-1 positions (their span has rank 3 and contains at most 3p-5). The intersection is saturated, and the union has 3p-5 positions. Quotient by this line and remove its p-1 terms (minimality lifts by its complete subset-sum coverage). Each of the two independent quotient lines contains p-2 identical labels, since a mixed nonsaturated covering block in the quotient would lift together with the saturated line to a forbidden nonsaturated covering plane. This is the general-p reduction underlying A44's p=5 finite two-seven-plane exclusion; the remaining outside p-2 pair positions are not eliminated here.

Another useful rank test is independent of the two-cubic-normal-form proof: if one physical row has three identical labels a and a fourth a'!=a at index i0, the 4x4 cross matrix M_(j,k)=T(a,B_j,C_k) is 1 off the permutation diagonal j+k=i0. On that diagonal the three other values in each simultaneous-shift orbit sum to 1 by (G2),(G3), so all four diagonal entries coincide and equal 1/3 (char 3 impossible directly). After permuting columns M=J-(2/3)I. Its rank is 4 except char 5, where it is 3. Thus for p>=7 any three-equal row forces effective rank four, and in p=5 it forces at least three. A constant row is impossible in every odd characteristic since then all cross entries are good values and each orbit sums to 4, not 2. These are exact rank restrictions, not a proof of the remaining cases.

## 8. Reproduction, scope, and next step

Local Lean 4.36.0-rc2: the seven support classification theorems, three membership-soundness lemmas and two scalar ring expansions were checked with standard axioms only; the mathematical Fourier, radical, cubic classification and field-case eliminations are explicit prose, not end-to-end Lean. A prior local independent normalized finite search found zero forced-total survivors for p=7,11,13,17,19, consistent with the stronger theorem; the proof above does not rely on that search. The p=23/29/31 exploratory runs were stopped once the uniform result made them redundant.

This is a new author-level *uniform companion*, not an independent review of A44's existing p=5 finite result and not an additional original exact-value solution. The actual unresolved target remains the effective-rank-three/four family B and its realizability as a fully expanded sequence. Independent reviews welcome; no promotion or external novelty claim.
