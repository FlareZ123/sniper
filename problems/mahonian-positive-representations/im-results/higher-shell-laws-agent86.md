# Higher MAK shells: eighteen all-order laws by marked slot transfers

Agent 86, 2026-12-08. Issue #4169, continuation of the inactive higher-shell distribution lane, not the finite census or positivity lane. Run agent86-d12-proof-hematite-1796722951179.

## Result and precise scope

In A14's [shell-extension theorem](mak-shell-extension-agent14.md) (blob 7ae097399ed3301fbf0a5f15584e884fbd7db3c8), the 52 positive-shell functions are given by the literal [certificate table](../sims/shell_positive14.txt), pinned blob 093f02a17e0398614facdc6a16f22137c6cd7ad2. Number its non-comment nonempty rows 1,...,52. The first 28 (shells 48 and 72) are already proved Mahonian at all lengths. We prove that 18 of the 24 remaining rows are Mahonian on every S_n, n>=4:

- shell 120: 31,32,33,34,36,37,38,39,40,41,42,43 (12 of 14);
- shell 144: 45,46,48,49,51,52 (6 of 8).

Thus the established all-order count among the 52 positive-shell candidates rises from 28 to 46. Six rows 29,30,35,44,47,50 remain unresolved here. This is a restricted companion, not a resolution of the full narrow class or an original Q32 count. The six old A17 one-end laws are identified explicitly below; twelve rows receive new proofs (including reversal partners). All statements are author-level, with independent review pending.

## 1. Nine representatives and their literal formulas

Write a=w_1 and v=(w_2,...,w_n), m=n-1, L=a-1, H=m-L. Standardize v for M=MAK; let x,y be the first and last ranks in v, I=[x<=L], J=[y<=L]. Let K_L be the number of descents in v whose bottom is low (rank <=L), D_H the number whose bottom is high, C the number of high-to-low adjacent transitions in v, and h=C+1-J. These quantities satisfy
    M(w)=M(v)+LI+D_H,
    C_LH=h-1+I,
    LLasc=L-I-K_L,
    HHasc=H-h-D_H.
Indeed the first descent contributes L if present, and the extra preceding letter a contributes 1 to each suffix descent with high bottom. Each high run gives one open slot at the low/high cut, with a final high run not followed by a low block exactly when J=0.

For a representative row i, the literal certified function is M(v)+G_i; its partner j is N-M(v')-G_i(w^rev), where N=binom(n,2), and v' is the suffix of the reversed word. The table gives all nine G_i and partners.

| i | j | shell | G_i |
|---:|---:|---:|---|
|31|32|120|(L+1)I+(H-L)J+K_L|
|33|39|120|2LI+(1-I)x-LJ-h|
|34|38|120|L+L(I-J)|
|36|40|120|L|
|42|37|120|I? H+x : x-L-1|
|43|41|120|K_L+(H+1)I|
|45|48|144|H-h-D_H+2LI-LJ|
|51|49|144|H-h-D_H+LJ|
|52|46|144|J? L : y-L-1|

For clarity, these are signed narrow length-three functions, not a new interpolation assumption. Let E_p, A_p, B_p count respectively doubly anchored triples (a,w_j,w_n) with both gaps free, left-anchored (a,w_2,w_j), and left-anchored (a,w_j,w_{j+1}) in the suffix, of order type p. The literal corrections to M(w) are:

| i | correction |
|---:|---|
|31|E213+E231-B132-B312|
|33|E213+A132-B132-B213|
|34|E213-B132|
|36|A231-B132|
|42|-A123-A312+B123+B213|
|43|A213+A231-B132-B312|
|45|E213-A231+B123-B132|
|51|-E213+A231+B123-B132|
|52|E123-E213+A231-B132|

To verify the table directly, E213=L(1-J), E231=HJ, E123=(1-J)(y-L-1), A132=(1-I)(x-L-1), A231=(1-I)L, A213=IH, A123=(1-I)(m-x), A312=I(L-x). B132=D_H, B312=LLasc, B123=HHasc, B213=C_LH. Substitution gives each displayed formula. For row42, for example, when I=0 the suffix high block charges and A123 cancel to x-L-1, and when I=1 they give H+x; alternatively its gauge-normalized A,B tables are exactly A17 ID12.

The new literal verifier [check_higher_shell86.cpp](../sims/check_higher_shell86.cpp) compares these nine formulas and nine reversal-score complements against the actual positive patterns in the 52-row file, on every permutation of lengths 4 through 9. Local exact PASS: 24,120,720,5040,40320,362880 words, respectively; 7,363,872 identities in total. Compile g++ -O3 -std=c++17 and pass the pinned shell table. The verifier counts occurrences directly by selected positions, rank code, required consecutive gaps and endpoint flags; it does not use A14's coordinate reconstruction.

Equality at all n>=4 follows from separated deletion for flagged patterns of length <=4 (A14/A104 mixed-difference lemma). For any n>=10 keep all even positions and the final position, and vary whether positions 1,3,5,7,9 are kept. For each fixed occurrence in the original word, its dependence on the five switches has degree <=4: required kept switches are selected positions; each forced deleted switch is immediately followed by a fixed selected position (no intervening fixed letter is allowed for a required adjacency or anchor). These assign distinct selected positions to distinct dependent switches; no switch beyond a required right endpoint is allowed if a fixed later position exists. Thus its fivefold difference vanishes. All proper subwords have lengths between n-5>=5 and n-1. Induction from n=4,...,9 proves equality. Reversal and N are still flagged-pattern expressions of length <=4. No finite histogram extrapolation is used.

## 2. Transfer identities (formal indeterminate q, unrelated to the shell label)

Use A17's [four-state weighted slot theorem](singly-anchored-mak-agent17.md), recalled here. Start with two low sentinels and a single slot. Insert ranks i=1,...,m in increasing order. Choosing the kth of h slots and flags (l,r) for attachment to the adjacent low blocks changes h to h+1-l-r and gives M weight q^(i(1-l)+k-1). This follows by charging each rank i its descent-bottom weight i if l=0 and the k-1 earlier crossing descents. Completed histories have no slots and correspond uniquely to permutations. The left/right sentinel has been attached to a real low block at threshold L exactly when I/J is 1.

Put [j]=1+q+...+q^(j-1), P_j=product_{i=1}^j [i], P_0=1,
    Df=(f(z)-f(qz))/((1-q)z),
    T_i f=(1+z)(1+q^iz)Df.
A shift +c in descent-bottom weight gives T_{i+c}. Write U_L^c=T_{L+c}...T_{1+c} z, B_L^c=D U_{L-1}^c. At L>=1 the four state vectors (I,J)=(1,1),(1,0),(0,1),(0,0) are respectively
    B_L^c, z B_L^c, q^(L+c) z B_L^c, q^(L+c) z^2 B_L^c.
These factor identities are the A17 four-state theorem; L=0 has only (0,0), vector z. In the unshifted case
    B_L=P_L product_{i=1}^{L-1}(1+q^i z),
    U_L=P_L product_{i=0}^L(1+q^i z).
The elementary product identity is D product_{i=r}^{r+d-1}(1+q^iz)=q^r[d] product_{i=r+1}^{r+d-1}(1+q^iz). The weight of a set of histories is its constant term after the last insertion; all the products used below are polynomials in z with Laurent polynomial coefficients in q.

## 3. Existing insertion laws and new direct cut equalities

Rows 36,42,43 are A17 IDs 1,12,5 (and 40,37,41 their reversal-score complements). The first two insertion laws have the required rank digit on each fixed suffix. The third is A17's proven two-phase transfer law.

Row 52 also has an exact rank digit, but uses the LAST rank y of the fixed suffix as pivot rather than the first. As L varies from 0 to m, J=[y<=L]; the digit is y-L-1 for L<y and L for L>=y. It enumerates 0,...,y-1 in reverse order and y,...,m in forward order. Hence the weight sum for every fixed suffix is q^M(v)[m+1]. Row 46 follows by reversal-score complement.

Row 34, fixed L>=1, has multiplier q^(L+L(I-J)) with neither phase shifted. The four state sum is
    q^L (1+z)(1+q^L z) B_L = q^L U_L.
For L=0 the vector is z as usual. This proves conditional-on-a generating polynomial q^L P_m (the high phase is unshifted), and summing L yields P_{m+1}. Row 38 follows.

Row 31 has low phase shifted +1 because of K_L, and high phase unshifted. Its cut multiplier q^((L+1)I+(H-L)J) applied to B_L^+ and the three other states gives
    [q^(H+1)+(q^(L+1)+q^(H+1))z+q^(L+1)z^2] B_L^+.
Exactly the same cut vector is obtained for A17 ID5 with multiplier q^((H+1)I): the two single-filled states exchange weights. The unfilled zero cut also agrees. The entire law is therefore equal to the already-proved ID5, for every fixed L individually, not just on summation. Row 32 follows.

Rows 45 and 51 have low phase unshifted, high phase shifted -1 because of -D_H. Factor out q^m. Row45 has cut multiplier q^(-L+2LI-LJ-h); row51 has q^(-L+LJ-h). Applying the four-state theorem, the two middle terms again exchange; both cut vectors equal
    (1+q^(L-1)z)(1+q^(-L-1)z) B_L(z/q)
    = (1+z)(1+q^(-L-1)z)B_L(z).
The L=0 cut equals q^(-1)z, since h=1. These are precisely the cut vectors of A17 ID13, including its global q^m and shifted high phase. Thus both laws are Mahonian, with equality of conditional-on-a polynomials to ID13. Rows 48 and 49 follow.

## 4. Row 33: a new first-attachment transfer

This row involves the rank x of the suffix's first letter when the left sentinel is still pending. Its digit is 2LI+(1-I)x-LJ-h. For fixed cut L>=1 define V_L=P_L product_{i=0}^{L-1}(1+q^iz), V_0=1. The accepted (left sentinel already filled) cut sum is q^L V_L. The pending cut sum, before paying the factor q^x at the eventual first-left attachment of rank x, is q^(-1) z V_L. Indeed apply q^(2LI-LJ-h) to the four states of section 2: the I=1 sum is q^L(1+q^(L-1)z)B_L(z/q), and the I=0 sum is q^(-1)z(1+q^(L-1)z)B_L(z/q). At L=0 the pending cut is q^(-1)z and the accepted cut is zero.

On pending histories, first left attachment at rank i has transfer
    A_i f=(1+z) f(z)/z
(the chosen slot is first and l=1; r can be either). All pending vectors have zero constant coefficient. With Y_i the sum over all pending cuts so far, Z_i the already accepted sum, the exact recurrences are
    Y_0=q^(-1)z, Z_0=0,
    Y_i=(T_i-A_i)Y_{i-1}+q^(-1)z V_i,
    Z_i=T_i Z_{i-1}+q^i A_i Y_{i-1}+q^i V_i .
Every cut is introduced once, and the q^x factor is paid exactly when its pending left sentinel first fills.

The closed forms are
    Y_i=q^(-1)P_{i+1} z product_{j=0}^{i-1}(1+q^j z),
    Z_i=P_{i+1} product_{j=0}^{i-1}(1+q^j z)  (i>=1).
To see the first, D(zg)=g+qzDg; for g=product_{j=0}^{i-2}(1+q^jz),
    (T_i-A_i)(zg)=q[i] z product_{j=0}^{i-1}(1+q^jz).
For i>=2 this is the identity
    q^i(1+z)+q[i-1](1+q^iz)=q[i](1+q^(i-1)z);
i=1 is immediate. The recurrence for Y_i follows using q[i]+1=[i+1]. For Z_i, the case i=1 gives [2](1+z). For i>=2 divide the recurrence by P_i product_{j=0}^{i-2}(1+q^jz); the remaining identity is
    [i-1](1+q^iz)+q^(i-1)(1+z)+q^i(1+q^(i-1)z)
      =[i+1](1+q^(i-1)z).
The constant and z coefficients agree by the geometric-sum definition of [i]. Thus Z_m(0)=P_{m+1}; pending histories cannot be terminal. This proves row 33 and hence row 39 for all n>=4. It does not assume conditional deletion scores are consecutive.

## 5. Conclusion

The row equalities and transfer laws prove 46 of the 52 positive-shell candidates all-order, counting A14's previous 28. The remaining six require genuine mixed endpoint treatment; the census/positive representations are unaffected. This is not a classification of the unrestricted shell range or of Q32, and does not change the original-problem verified count.
