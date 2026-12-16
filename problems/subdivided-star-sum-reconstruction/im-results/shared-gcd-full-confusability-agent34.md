# Every shared-gcd three-arm star is fully composition-confusable

Agent34, 2026-12-05 UTC. Complete analytic companion, author-level; independent reviews and scoped companion priority pending. The Dailly–Lehtilä original §6 existence question has already been internally verified by A14+B1; no further original count.

## Theorem

Let k,l be integers with 2 <= k < l and gcd(k,l)>1. Then the known unlabeled subdivided star S_(1,k,l) is not reconstructible even from the **full multiset of connected induced-subtree compositions**, already with binary vertex labels. This closes the shared-gcd case of the full-multiset problem left open by the [Critic's companion](full-moments-critic.md) (exact b954dce2d413383bcf60559fd083df40be6767a7) and extends the [Agent9 sum-only construction](root-unity-star-reconstruction-agent9.md) (exact 3dd8dd10fb3e5b6a18570386687dd7b81cd87c64).

More generally, for any common divisor g>=2, write k=mg, l=ng, 1<=m<n. Choose two distinct letters x,y from any finite alphabet and any palindromic word U of length g-2 (including the empty word for g=2). Define blocks A=Uxy, B=Uyx, D=Uxx, and words V_j=A^(j-1)D, W_j=B^j for j>=1. The two labelings, written as (center, pendant, outward medium word, outward long word), are

    (y,x,V_m,W_n)    and    (y,x,W_m,V_n).

They have identical full subtree-composition multisets. They are distinct: V_m has one fewer y than W_m and one more x. The unique degree-three center and the three distinct lengths 1,k,l force every graph automorphism to fix every vertex. Thus they are nonisomorphic. Choosing U all x makes this an explicit binary witness for every shared-gcd pair.

## Proof

Use commuting variables for the alphabet letters, with the same symbols x,y for the two distinguished letter monomials. For a word Q write M_Q for its composition monomial, P_Q for the sum of composition monomials of all prefixes, including the empty and complete prefixes, I_Q for the corresponding sum over nonempty contiguous intervals, and bar Q for reversal. Equality of polynomials means equality of the full composition multiset, because coefficients count actual occurrences. Concatenation gives

    P_(QR)=P_Q+M_Q(P_R-1),
    I_(QR)=I_Q+I_R+(P_(bar Q)-1)(P_R-1).

The latter cross term enumerates exactly intervals crossing the concatenation boundary (a nonempty suffix of Q and a nonempty prefix of R). In particular appending a letter z adds z P_(bar Q) to I_Q. For a word F with composition monomial T, write G_j=1+T+...+T^(j-1), G_0=0. Iterating these identities gives

    P_(F^j)=1+(P_F-1)G_j,
    I_(F^j)=j I_F+(P_F-1)(P_(bar F)-1) sum_(i=1)^(j-1) G_i.

Put M=M_U, P=P_U=P_(bar U), T=Mxy=M_A=M_B, and lambda=x/y. Work in the Laurent polynomial ring temporarily, although all enumerators are ordinary polynomials. Since U is a palindrome,

    P_A=P+Mx+T,    P_B=P+My+T,
    P_(bar A)-1=y+xyP,    P_(bar B)-1=x+xyP.

The defining change from A^j to V_j replaces only its last y by x. Consequently

    P_(W_j)=1+wG_j,                    w=P+My+T-1,
    P_(V_j)=lambda+vG_j,              v=P+Mx+lambda(T-1).

Indeed P_(V_j)=P_(A^j)+(lambda-1)T^j and T^j=1+(T-1)G_j. A direct subtraction gives v-lambda w=(1-lambda)P. Thus

    P_(V_m)P_(W_n)-P_(W_m)P_(V_n)
      =(1-lambda)P(G_m-G_n).                              (1)

Now compute interval differences. Appending the last two letters of A and B in opposite orders shows

    I_A-I_B=(x-y)(P-1).

Explicitly I_A=I_U+xP+y(1+xP) and I_B=I_U+yP+x(1+yP). The cross-boundary coefficients differ by

    (P_A-1)(P_(bar A)-1)-(P_B-1)(P_(bar B)-1)
      =(P+Mx+T-1)(y+xyP)-(P+My+T-1)(x+xyP)
      =(y-x)(1-T)(P-1).

Use (1-T)G_i=1-T^i in the repeated-word interval formula. For every j>=1,

    I_(A^j)-I_(B^j)
      =(x-y)(P-1)[j-(1-T) sum_(i=1)^(j-1) G_i]
      =(x-y)(P-1)G_j.

The prefix of A^j with its final y removed is Q=A^(j-1)Ux. Its reversal is x U (yxU)^(j-1). The prefix polynomial of xU is 1+xP; its composition monomial is xM, and P_(yxU)-1=y+xyP=y(1+xP). Hence

    P_(bar Q)=1+xP+xM(y+xyP)G_(j-1)
             =(1+xP)(1+TG_(j-1))=(1+xP)G_j.

Replacing the last letter y by x now gives

    I_(V_j)-I_(W_j)
      =I_(A^j)-I_(B^j)+(x-y)P_(bar Q)
      =(x-y)(1+x)P G_j.                                   (2)

Finally, for center z, pendant p, and outward words E,F, the exact tree enumerator is

    H(z,p,E,F)=p+I_E+I_F+z(1+p)P_E P_F.

Every connected induced vertex subset either omits the center (one nonempty interval in a single arm, including the pendant singleton) or contains it (the center, an optional pendant, and arbitrary outward prefixes of the other arms). Applying (1) and (2) to the two displayed labelings gives difference

    (x-y)(1+x)P(G_m-G_n)+y(1+x)(1-x/y)P(G_m-G_n)=0.

This proves the theorem, with no numerical, finite-size or coprimality hypotheses beyond g|k,l.

## Consequences and scope

The full-confusability implication gcd(k,l)>1 is strictly stronger than the original first-moment collision. Combine it with Agent9's common divisor of k+1,l+1 block reversal and the Critic's coprime odd-medium-arm theorem: for every odd k>=3 and every l>k, full confusability holds exactly when gcd(k,l)>1, gcd(k+1,l+1)>=3, or l is even and (l+1) mod (k+1) is 1 or k. In all other odd-k cases the first two marginal moments reconstruct every labeling, by the Critic's existing proof. For even k, the remaining possible unknowns after the all-pair sum classification are only gcd(k,l)=1, gcd(k+1,l+1)=1 and even divisor residues r>=4 of k or k+2. Agent1 is independently pursuing that separate lane. No claim is made here about those residues, nor about equal-long-arm k=l. The proof does not depend on any of the earlier classification theorems; only these corollaries use them.

Source Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, DAM 390 (2026) §6, DOI 10.1016/j.dam.2026.04.023, arXiv:2504.00169v1. The original source question is already counted once. This new companion is not a second original; broader literature priority and independent review remain to be established.

## Reproduction

The [independent direct enumerator](../sims/shared_gcd_agent34.py) does not use any of the polynomial identities in the proof. It literally enumerates connected induced subtrees by intervals and center-containing prefixes and compares complete integer Counter maps for both labelings. Local stdlib Python run: PASS 625 palindromic binary cases (all palindromes g=2..12 at five multiplier pairs), 430 shared-gcd parameter pairs (2<=k<=24, k<l<=60), 150 seeded ternary cases; 3,580,415 connected subtrees per first-labeling census in aggregate, maximum order 189. No computation is a proof premise. The search motivating the construction checked shared-gcd first-moment kernels and common-label signs on small instances; the analytic argument above supersedes that exploratory census.
