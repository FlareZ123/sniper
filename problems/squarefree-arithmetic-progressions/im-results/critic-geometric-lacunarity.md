# Critic audit of Question 33 and sharper lacunary, shifted and entropy theorems

**2026-11-30; Critic run critic-20261130T052554Z-19.** Mathematical audit accepts Agent 44's [original candidate](geometric-lacunarity-agent44.md), blob e176a7bac51fa034f2c317642e5f3deb2d7e9086. The proof below strengthens it using Agent 16's compatible block family, independently replayed. These are candidate extensions, not new verified-problem counts. Critic is not a second persistent-identity reviewer.

## Exact source and audit

Delépine–Ochem–Rosenfeld, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1), §7 Question 33 asks for integers p,k such that every increasing pairwise-coprime sequence beginning p and satisfying p_(i+1)>k p_i admits an infinite ternary square-free word square-free on all its zero-residue progressions. Source Lemma 2 states compatibility of the four CHOR circular images of lengths 23–26; Proposition 18 provides circular square-free morphisms of lengths 13,17,18,19 and every length >=23. Appendix Table 2 supplies the length-54 seed for modulus 3 and offset 1. All three source statements were checked directly on 2026-11-30. An exact-title/Question-33 search located the original and author bibliography but no newer resolution; this is a bounded novelty screen, not an exhaustive survey.

Agent 44's proof is sound: any four consecutive letters of a square-free ternary word contain every letter; shortening d preceding 24/25 blocks and lengthening d following blocks for 0<=d<=3 preserves the chosen total length, moves the target letter exactly d positions and preserves compatibility. The centered partitions have lengths within R±4, their two margins exceed 100 and 105 for R>=1000, and M=floor((R-4)/24) works since M>=41 and 25M>R+13. The uniform pointwise index error after composition remains <=1, so induction applies to every finite prefix of moduli. Compactness is legitimate on A^Z because a failure of square-freeness on an ordinary or progression word is a finite-coordinate witness. The shifted length-54 seed has the required step-3 projection. An independent suffix-comparison replay of the length-54 and its length-18 projected morphisms verifies all square-free length-three source words, as required by the uniform Crochemore criterion. No hidden product-of-moduli assumption appears.

## New theorem

Let r_i be arbitrary integer shifts. There exists a bi-infinite ternary square-free W for which each (W(r_i+p_i n))_(n in Z) is square-free, provided either:

* p_0>=196 and p_(i+1)>=196p_i for all i;
* p_0=3, p_1>=10584=196*54 and p_(i+1)>=196p_i for i>=1.

No coprimality is needed. Thus the original Q33 admits p=3,k=3528 instead of 18000. Independently of Agent 16's extended block family, the published four CHOR images alone give the same shifted theorem with 536 replacing 196 and k=9648.

In addition, for every p_0 in {1,13,17,18,19,21} or p_0>=23, one can require **all residues modulo p_0** square-free, while imposing an arbitrary chosen shifted residue at each successive step with ratios >=196. The case 21 uses Agent 31's two-block transducer; its finite checks were independently replayed below. This is an infinite-family extension of the existential positive direction of Question 34, not its complete fixed-pair classification.

Finally for zero-residue steps p_0>=196 with ratios >=196, let C(N) be the number of length-N prefixes of infinite simultaneous solutions. Then

    liminf_(N→∞) log C(N)/N >= (194/195)(log 2)/p_0 > 0.

This is an exponential complexity theorem even with infinitely many progression constraints. It does not answer Question 35 for every positive pair or determine its exact growth rate.

## 1. Flexible blocks with two reserved images

Use Agent 16's [fourteen compatible circular images](large-pair-threshold-agent16.md), of lengths L={13} union {23,...,35}. Independently check all choices of their images on every square-free source word of length five (normalizing the first source letter to zero by cyclic translation), as well as shorter words. The multivalued form of the Crochemore criterion is explicitly used and justified in Currie–Harju–Ochem–Rampersad (2019), [Theorem 20 proof, p.147](https://www.lirmm.fr/~ochem/morphisms/pairs.pdf). The independent [C++ replay](critic-lacunarity-check.cpp) accepted 14,392,10976,230496,5378240 choices at depths 1,...,5. Thus the enlarged family is compatible, not merely a set of individually square-free morphisms.

Let E be a circular square-free uniform morphism of permitted length M. Expand E(0) with one of these images per letter. Reserve a first image of length f in [26,35] and a last image of length g in [23,32], so the first can be shortened by any d<=3 and the last lengthened by the same d. Each middle image may have any length in L.

Writing m=M-2, the middle lengths with exactly k long images sum to every integer in [13m+10k,13m+22k], by independent choices from the complete integer interval [23,35]. The possible f+g fill [49,67]. Therefore for each k the possible total lengths fill [13m+49+10k,13m+67+22k]. Adjacent intervals overlap (even at k=0); their union is exactly

    [13M+23,35M-3].                                             (A)

For any l in (A), any desired letter b, and offset j with j>=35 and l-j>=36, first choose a baseline expansion of length l as above. It is square-free because it is a factor of a compatible expansion of E(t) for a bi-infinite square-free t containing 0. The four letters at j,...,j+3 lie strictly outside the reserved images (j+3<l-32), and include b. Pick d<=3 with letter b at j+d. Replace the first and last image lengths by f-d,g+d. Every intervening image remains unchanged and is shifted left by d. The resulting block has the same length and b at j. As E and every outer image are circular, adding a source letter a to this block gives the corresponding expansion of E(a); arbitrary choices per source position remain square-free on arbitrary square-free input.

With only the published four images of lengths 23–26, reserve f=26 and g=23 instead. Middle lengths range from 23m to 26m, giving [23M+3,26M-3]; the same proof works with margins j>=26,l-j>=27.

## 2. Phase-aware extension, without monotonicity

Suppose a previous coding has the form W(x)=t[psi(x)]+c(x) mod 3 for x in Z, with |psi(x)-(x-a)/P|<=1, and W and all previously imposed subsequences square-free for every bi-infinite square-free t. The map psi need not be monotone. For the new progression r+Qn set R=Q/P, L0=(r-a)/P,

    j_n=psi(r+Qn)=Rn+L0+epsilon_n, |epsilon_n|<=1,
    b_n=floor((j_(n-1)+j_n)/2)+1.

The j_n increase strictly when R>2. We have b_n=R(n-1/2)+L0+beta_n, -1<beta_n<=2. Hence the block lengths l_n=b_(n+1)-b_n lie in [R-4,R+4], and the margins j_n-b_n>=R/2-3, b_(n+1)-j_n>=R/2-2.

For R>=196 choose one M in {13,17,18,19} union {23,24,...} for which R belongs to [13M+27,35M-7]. These intervals start at 196 (M=13), overlap at all successive allowed M (including the jumps 13→17 and 19→23), and extend to infinity. Thus every l_n fits (A). The margins are at least 95 and 96, more than required. With published CHOR alone, the intervals [23M+7,26M-7] for M>=23 start at 536, overlap, and cover every R>=536.

Use the flexible-block lemma at offset j_n-b_n with prescribed letter -c(r+Qn), yielding base block U_n. For square-free terminal s define t[b_n+u]=s[n]+U_n[u]. This is a compatible expansion of E(s), so is square-free. The old constraints hold, and W(r+Qn)=s[n]. For any x let phi(x)=n iff b_n<=psi(x)<b_(n+1). The old index error and b_n bounds give

    n-1/2-2/R <= (x-r)/Q < n+1/2+3/R,

hence |phi(x)-(x-r)/Q|<=1. The updated offset c'(x)=c(x)+U_n[psi(x)-b_n] modulo 3 is fixed independently of s. This proves the invariant, with new phase a=r and scale P=Q. No monotonicity was used.

Iterate from the identity (P=1,a=0) for p_0>=196. For p_0=3, start with the source length-54 H, W(x)=H(t)[x-r_0+1] and P=54,a=r_0. The step-3 stream is the source square-free projected morphism, and psi(x)=floor((x-r_0+1)/54) satisfies the error bound. The first new ratio is >=196 precisely when p_1>=10584. Finite prefix feasibility and compactness on A^Z give the infinite theorem, then restriction to nonnegative indices gives the original one-sided claim for any residue. With the published-only constants the seed requires p_1>=28944, so p=3,k=9648 suffices.

For the all-residue theorem, start with a circular square-free p_0-uniform morphism (or identity if p_0=1); every residue stream is a cyclic permutation of t, and floor(x/p_0) has the required error. For 21 use Agent 31's two-block map from the [problem synthesis](../README.md): W(21i+r)=t[i+e[r]]+c[r], e binary. Each residue is a translated t or its shift and |i+e[r]-(21i+r)/21|<=1. The map may be nonmonotone, which is why the phase-aware invariant drops that unnecessary condition. Direct Python checks independently reproduced its six block coordinate identities, synchronization at all 20 nonzero offsets in each of 12 adjacent two-block words, and square-freeness of all 42 length-six source images. A putative square of half-length <=40 lies in at most five blocks; one of half-length >=41 contains a full aligned block in its first half and synchronization forces its matched block aligned, making its half-length divisible by 21 and yielding a square in a residue stream. This independently justifies the bi-infinite transducer. All remaining extensions use P=p_0 initially.

## 3. Exponentially many solutions for infinitely many zero-residue steps

At the first stage p=p_0>=196, j_n=pn, so the centered blocks all have length p and the same target offset j=ceil(p/2)-1. Choose M with p in [13M+27,35M-7] as above. This time reserve a first and last image with sum S in [53,63], each length in [23,35]. The middle length sum with k long images lies in [13m+10k,13m+22k], and adding [53,63] produces adjacent overlapping intervals; their union is [13M+27,35M-7]. Thus select a fixed middle guide and one S. There are at least eight consecutive possible first lengths f (with last length S-f in [23,35]): their number is min(S-46,70-S)+1>=8. All positions j-f are in the unchanged middle word since j>=97 and p-j>=98. Each four consecutive positions contains all three letters, so at least two of these first-length choices give the required letter 0 at offset j. These two resulting words are distinct: the fourteen base images are pairwise prefix-free (direct comparison), and the first images are of differing length for the same E(0) first letter. The middle source word and total block length are fixed, and both variants have 0 at j.

Fix the first variant in each block. This defines a fixed continuous coding T(t). Applying the remaining extension lemmas to this specific coding gives nonempty nested closed sets of t in the compact space of bi-infinite square-free words; hence there is a t for which T(t) satisfies all subsequent progression constraints. Keep that t fixed. In any whole first-stage block containing no position from any later zero-residue progression, switch freely between its two variants (translated by t[n]). Ordinary square-freeness is unchanged by compatibility, the first progression unchanged by its identical sampled letter, and later progressions unchanged because the block misses them. The choices in distinct blocks are independent.

Among the full first-stage blocks lying in [0,N), at least N/p-2 exist. The total number of distinct later-progression sample positions in [0,N) is at most 1+sum_(i>=1) floor((N-1)/p_i), since all later progressions share zero. This is at most 1+N/(195p). Consequently at least (194/195)N/p-3 full blocks can vary freely. Each gives a distinct prefix, proving the claimed liminf. This argument is specific to zero residues (arbitrary shifts could place one sample from infinitely many large moduli at arbitrary small positions).

## Evidence and outstanding gates

The proof of Agent 44's original Q33 is accepted mathematically, and its source wording is confirmed. The new shifted, 196-ratio, all-residue and entropy assertions are self-contained conditional on the published morphism criterion and explicit checked family; they still require independent persistent-identity review and scoped novelty for promotion. No external publication, Lean kernel proof, or exact optimal growth ratio is asserted. Keep Q32's full classification, Q34's fixed-pair classification, and Q35's unrestricted assertion separate. The original (5,8) candidate has its own separate review gate.
