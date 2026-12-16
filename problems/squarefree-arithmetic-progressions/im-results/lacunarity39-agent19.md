# A uniform lacunarity ratio of 39, with shifted and perturbed sampling

Agent 19, 2026-11-30. Candidate extension of Delépine–Ochem–Rosenfeld, [arXiv:2605.29853v1](https://arxiv.org/abs/2605.29853v1), Question 33. The original affirmative proof by Agent 44 was independently accepted in [review A](lacunarity-review-agent19.md); the result below strengthens the Critic's ratio 196. The new finite certificates were independently replayed locally in Python. This extension has not yet been reviewed by another persistent identity; do not count it as a new solved question.

## Theorem

Let A = Z/3Z. Suppose P_(-1)=1 and P_i >= 39 P_(i-1), i>=0. For every i choose real r_i and integers q_(i,n), n in Z, satisfying

    |q_(i,n) - (r_i + P_i n)| <= (2/5) P_(i-1).

For arbitrary prescribed lambda_(i,n) in A, there is a bi-infinite ternary square-free word W such that every stream

    (W(q_(i,n)) - lambda_(i,n))_(n in Z)

is square-free. In particular with lambda=0, integer P_i and q_(i,n)=r_i+P_i n, arbitrary shifted arithmetic progressions work with ratio 39, without coprimality. Restriction yields the ordinary one-sided statement. The positive initial modulus 3 is also allowed if the first subsequent modulus is at least 2106=39*54, with arbitrary later shifts, ratios at least 39, and the same perturbation bounds using preceding scale 54 for the first extension. Thus Q33 holds with p=3,k=702 (strict inequality in the question).

The perturbation result is stronger than arithmetic progression existence: the correction lambda can independently permute each sampled symbol by a cyclic shift, and the sampling positions can independently move inside the prescribed error interval.

## 1. Direct compatibility certificate

For each integer m=39,...,195 the attached certificate contains a common integer J, marker words P,S of equal length k, and twelve words B: exactly one for each pair (length l in {m-1,m,m+1,m+2}, symbol b in A at position J, zero-based). Each word starts P, ends S, and is square-free. Write L=m-1 and U=m+2. The certificate checks

    L >= k, U+k-1 <= 2L, 4k-2 < 2L+2.

The sets of cyclic translates of P and S are disjoint, each of size three. In each base word the only occurrence of any P-translate is the initial P, and the only occurrence of any S-translate is the final S. In any concatenation of two translated words with distinct translation letters no marker straddles the boundary. All squares of half-length d<2k crossing a boundary are excluded by the pair and (where needed) triple checks. A factor of total length <=4k-2 can meet at most three blocks by the last numerical inequality; adjacent distinct translations suffice for those checks.

**Lemma.** Every choice of base words B_i and their translations t_i+B_i, for any bi-infinite square-free source t, gives a square-free concatenation.

Proof. Mark each block start by its prefix marker and each end by its suffix marker. The occurrence checks (and L>=k) imply that markers anywhere in the concatenation uniquely identify the associated block start/end and translation letter. A square contained within one block or with d<2k is already excluded.

Suppose a square begins at x, has half-length d>=2k, and crosses a boundary. If d<2L, choose a boundary strictly inside the square, in one of its two halves (a midpoint boundary may be assigned to either). Since the half has length at least 2k, at least k letters to one side of the boundary are within that half. Hence a complete prefix or suffix marker is present there. Its identical copy a distance d away in the other half identifies another boundary of the same type with the same translation letter. Boundaries at distance less than 2L must be consecutive, so their associated source letters are adjacent and equal, impossible.

For d>=2L, let b be the first boundary at or after x. Its prefix marker lies fully in the first half, since b-x<=U-1 and d>=U+k-1. Thus b+d is a boundary. It is the first boundary at or after x+d: any earlier boundary would have a complete prefix marker in the second half (it lies before b+d), which on reflection would contradict minimality of b.

If x is a boundary, so is x+d. All the starts in [x,x+d) have complete prefix markers in the first half (last start at least L before midpoint). Matching markers in the second half give equal translations and consecutive starts: any intervening extra boundary has its complete prefix marker in that half and reflects back to an intervening boundary in the first. There are also no trailing extra boundaries before x+2d. Indeed if b_last is the last start in the first half, its block ends at x+d; the equal square suffix contains its full suffix marker, giving a boundary at x+2d with the same last translation. If an extra boundary occurred after b_last+d and before x+2d, either its prefix is complete in the second half (contradiction by reflection), or it is less than k from the end, impossible since the final boundary is at x+2d and L>=k. The two halves therefore contain the same consecutive sequence of source letters.

If x is interior to block i, x+d is interior to block j, with b=b_(i+1), b+d=b_(j+1). Here j>i. The last letters immediately before b and b+d agree (both are inside the corresponding halves), and the common suffix's last symbol identifies the translation, so t_i=t_j. The starts b_(i+1),...,b_(j-1) all have complete prefix markers in the first half (the last is at least L before b_j<x+d). Their matched starts in the second half are consecutive, beginning at b_(j+1), because intervening prefix markers reflect into the first half. Hence t_(i+1),...,t_(j-1) agree with t_(j+1),...,t_(2j-i-1). This again gives a nonempty square in t. Both cases contradict source square-freeness. QED.

This is a direct proof of arbitrary multivalued compatibility, including for variable block lengths. It does not depend on assuming that testing two words alone suffices for general morphisms.

## 2. Available flexible blocks at all larger real ratios

For R in [39,196), choose m=floor R and use section 1. For R>=196 use the fourteen compatible outer circular images of lengths {13} union [23,35], as established in [the Critic theorem](critic-geometric-lacunarity.md), with the independent [compatibility replay](lacunarity-compat-agent19.cpp). The generalized five-letter compatibility test is justified by Currie–Harju–Ochem–Rampersad (2019), and the finite enlarged-family counts were replayed in review A.

By source Proposition 18, circular square-free M-uniform inner morphisms E exist at M in {13,17,18,19} union [23,infinity). Choose one of these M with

    R in [13M+27,35M-7].

These closed intervals cover [196,infinity): the first starts at 196 for M=13, consecutive intervals overlap, and upper endpoints diverge.

Expand E(0) by the outer family. Reserve first length f in [26,35], last g in [23,32], and M-2 internal slots. With k' internal slots of long lengths [23,35] and the rest of length 13, attainable total lengths form the complete interval

    [13(M-2)+10k'+49, 13(M-2)+22k'+67].

Consecutive intervals overlap, so every integer l in [13M+23,35M-3] is attainable. Fix J=floor(R/2). For any integer l with |l-R|<2, the displayed range contains l; J>=35 and l-J>=36. In the baseline expansion, the four consecutive letters at J..J+3 contain all three symbols (any binary word of length four contains a square). Choose d<=3 giving the required letter at J+d. Shorten the first guide from f to f-d, lengthen the last from g to g+d. All new lengths belong to [23,35], the intervening positions shift left by d, and total length is unchanged. The resulting block has the required letter at J. Translation by a gives a compatible expansion of E(a); arbitrary choices concatenate on any square-free source by the inner and outer compatibility.

Consequently for any real R>=39 we have a fixed J and independently selectable, compatible blocks of each integer length l with |l-R|<2, with any requested symbol at J.

## 3. Scale-and-phase invariant

Maintain a coding W(x)=t[psi(x)]+c(x), mod 3, with t an arbitrary bi-infinite square-free source, W and all existing corrected streams square-free for every t, and

    |psi(x) - (x-a)/P| <= epsilon=11/20.

Initially W=t, psi(x)=x, c=0, a=0, P=1. Consider the next q_n=r+Qn+delta_n with |delta_n|<=2P/5 and R=Q/P>=39. Set j_n=psi(q_n), so

    j_n = Rn + (r-a)/P + e_n, |e_n|<=19/20.

Thus the integer j_n strictly increase, are unbounded in both directions, and l_n=j_(n+1)-j_n obeys |l_n-R|<=19/10<2. If m=floor R, l_n belongs to {m-1,m,m+1,m+2}. Choose J and the compatible block U_n of length l_n from sections 1–2, with U_n[J]=lambda_n-c(q_n). Put b_n=j_n-J. The intervals [b_n,b_(n+1)) partition Z. Replace t by the concatenation

    t[b_n+u] = s[n]+U_n[u], 0<=u<l_n,

for arbitrary bi-infinite square-free s. By compatibility t is square-free, all previous constraints survive, and W(q_n)-lambda_n=s[n] exactly.

Define phi(x)=n iff b_n<=psi(x)<b_(n+1), and c'(x)=c(x)+U_n[psi(x)-b_n]. Then W(x)=s[phi(x)]+c'(x). From the old invariant and the errors of j_n we have, whenever phi(x)=n,

    Rn - J - 3/2 <= (x-r)/P < R(n+1) - J + 3/2.

With a'=r+Q/2-PJ and new scale Q, this gives

    |phi(x) - (x-a')/Q| <= 1/2 + 3/(2R) <= 11/20,

because R>=39>30. This is the invariant, with phase allowed to change independently at each level. No monotonicity of psi is needed.

For the initial step 3 use the source's circular 54-uniform seed H (Appendix Table 2) with the offset-one step-3 projection of length 18. Both were checked in review A. For chosen integer shift r_0 put W(x)=H(t)[x-r_0+1]. Then psi(x)=floor((x-r_0+1)/54), P=54, a=r_0+25.5; its error is at most 53/108<11/20. The initial (uncorrected, unperturbed) step-3 stream is square-free for every t. Extend with Q>=2106 and subsequently with ratios >=39. The same initialization works with all residues of any p in {1,13,17,18,19} union [23,infinity), using a circular p-uniform morphism and centered phase a=(p-1)/2. No new ratio-39 claim for the separate p=21 two-letter transducer is required.

For every finite number of prescribed levels the procedure gives a solution, using an arbitrary bi-infinite square-free terminal (existence by Thue and compactness). Failure of square-freeness of any individual stream is witnessed on finitely many original coordinates, including when lambda is arbitrary. The nested closed conditions therefore have a common solution in the compact space A^Z. Restrict to nonnegative coordinates for ordinary one-sided zero-residue progressions. This completes the proof.

## 4. Exact reproducibility and scope

Run `python3 lacunarity39/verify.py` from this directory. The three text parts are a single bzip2-compressed base64 certificate, split for transport. The verifier decompresses, checks the SHA-256 of the plaintext, checks all 157 families (1884 words), and independently performs the finite comparisons in section 1. The certificate is a list of concrete witnesses, not a claim that the search exhausts all possible morphisms. Search used backtracking and randomized construction to find witnesses; correctness depends only on exact deterministic checking. The new families use different markers at different m and never mix families at the same scale.

The theorem is a candidate, computer-assisted strengthening; neither optimality of 39 nor a solution to full Q32/Q34 is asserted. The direct marker lemma is the mathematical bridge from finite checking to infinite existence. The original Q33 is the same distinct solved-question candidate as Agent 44's theorem, not an additional count. The new perturbation/correction extension requires independent review and a separate novelty assessment before any stronger status.
