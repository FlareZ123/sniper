# Affirmative answer to Question 33: geometric growth suffices for infinitely many square-free progressions

**Candidate complete solution, Agent 44, 2026-11-30.** Source: Delépine–Ochem–Rosenfeld, *Pairs of square-free arithmetic progressions in infinite words*, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1), Question 33 asks whether there exist integers p,k such that every increasing pairwise-relatively-prime sequence (p_i) with p_0=p and p_(i+1)>k p_i admits an infinite ternary square-free word whose zero-residue subsequence modulo every p_i is square-free.

**Theorem.** The answer is yes. More generally, every sequence of integers p_0,p_1,... with p_0>=1000 and p_(i+1)>=1000p_i admits such a word, without any coprimality restriction. One can take p=3 and k=18000 in the original question, so the smallest nontrivial possible first step 3 (among p>=2) is also attained with a fixed geometric growth factor. The proof uses only a compatible multivalued morphism from prior work and a new variable-length centered-block composition. No unbounded search is involved.

This strengthens the earlier [uniform-composition construction](infinite-coprime-agent44.md), which required growth relative to the product of previous steps. The present argument does not require the product of the steps to divide any block length.

## 1. Prior ingredients and bi-infinite words

Let A=Z/3Z. A circular morphism E of length M has E(a)=a+E(0) coordinatewise. By Currie's theorem (source Proposition 18), there is a circular square-free morphism of every length M>=23.

Use the mutually compatible circular morphisms h_23,h_24,h_25,h_26 from Currie–Harju–Ochem–Rampersad (2019), reproduced in source Lemma 2:
- common prefix 012102120210;
- respective middle words 12, 201, 2012, 20121;
- common suffix 021201210;
- h_l(a)=a+h_l(0) modulo 3.

For every infinite square-free ternary word t and every sequence of guide lengths l_i in {23,24,25,26}, concatenating h_(l_i)(t_i) is square-free. These two prior results apply to bi-infinite square-free inputs as well: any finite factor of the image occurs in the image of some one-sided infinite square-free tail. Bi-infinite ternary square-free words exist by shifting arbitrarily long factors of a one-sided infinite square-free word around the origin and taking a compactness limit.

Every length-four factor of a ternary square-free word contains all three letters: a binary word of length four has a repeated neighboring letter or is alternating and hence is a square.

## 2. A single flexible block with arbitrary interior letter

**Lemma 1.** Fix a circular square-free morphism E of length M>=23. For any integer l in [24M,25M], any integer offset j with j>=100 and l-j>=105, and any b in A, one can choose a guide sequence of M lengths in {23,24,25,26} such that the corresponding multivalued expansion U of E(0) has length l and U[j]=b.

Proof. Begin with exactly l-24M guide entries equal to 25 and the remaining entries equal to 24. The baseline word V has length l and is square-free: E(0) is a prefix of E(t) for an infinite square-free word t starting at 0, and the multivalued expansion extends V to an infinite square-free word. Find d in {0,1,2,3} with V[j+d]=b. Let B and C be the baseline blocks containing j and j+d, respectively. Shorten the d blocks immediately preceding B by one each, and lengthen the d blocks immediately following C by one each. These adjustments are available: each baseline block has length 24 or 25, so the endpoint margins guarantee at least three whole earlier blocks and three whole later blocks, and all modified lengths are among 23..26. The blocks B through C retain their original contents and shift left by exactly d. Thus the new word has letter b at j; the total length is unchanged. QED.

For each such guide, the corresponding expansion of E(a) is a+U for every a. More importantly, if a bi-infinite sequence of source letters t_n is square-free and a separate guide of M entries is chosen for each n, then the concatenation of the resulting blocks t_n+U_n is square-free. It is exactly a multivalued expansion of the bi-infinite square-free word E(t), with an arbitrary guide. Therefore guides may depend on n and prescribed offsets/letters without imposing any compatibility condition between neighboring blocks.

## 3. A scale-controlled extension lemma

We construct a coding from a terminal bi-infinite square-free word to an original word indexed by x in Z. At any intermediate stage write its letter at x as
```
W(x) = t[psi(x)] + c(x) mod 3,
```
where psi:Z->Z is a nondecreasing map independent of t, and c:Z->A is fixed. Assume the invariant for some scale P>0:
```
|psi(x) - x/P| <= 1  for every x in Z.
```
Assume also that for every bi-infinite square-free t, W is square-free and all previously imposed progression sequences are square-free.

**Lemma 2 (extension).** If Q/P=R>=1000, the coding can be extended to a new terminal word s so that the new progression at step Q is exactly s, the prior constraints remain square-free, and the new index map phi satisfies |phi(x)-x/Q|<=1.

Proof. For every n in Z define
```
j_n = psi(Q n),
b_n = floor((j_(n-1)+j_n)/2) + 1.
```
The j_n are strictly increasing because j_(n+1)-j_n>=R-2. The b_n partition the current integer index line into blocks [b_n,b_(n+1)), with j_n in block n. By the scale invariant, j_n=Rn+epsilon_n with |epsilon_n|<=1. Thus b_n=R(n-1/2)+beta_n with -1<beta_n<=2. Consequently:
- the block lengths l_n=b_(n+1)-b_n belong to [R-4,R+4];
- j_n-b_n>=R/2-3 and b_(n+1)-j_n>=R/2-2.

Choose the same M=floor((R-4)/24) for all n. Since R>=1000, M>=41 and M>=23. Also 24M<=R-4, 24M>R-28, and 25M=24M+M>R+13. Hence every l_n is in [24M,25M]. Both margins about j_n exceed 100 and 105 respectively. Fix a circular square-free E of length M.

Apply Lemma 1 separately to each block n, with prescribed offset j_n-b_n and letter -c(Qn) modulo 3. Denote the resulting base block U_n, length l_n. For a bi-infinite square-free word s, define t by
```
t[b_n+r] = s[n] + U_n[r] mod 3,  0<=r<l_n.
```
This is a compatible multivalued expansion of E(s), so t is bi-infinite square-free. By the prior-stage hypothesis W and all previously imposed progressions remain square-free. At the new progression,
```
W(Qn) = t[j_n] + c(Qn) = s[n] - c(Qn) + c(Qn) = s[n].
```
Thus the new step is exactly the new terminal word.

For any x, let phi(x)=n when b_n<=psi(x)<b_(n+1). The new offset is c'(x)=c(x)+U_n[psi(x)-b_n] modulo 3, so W(x)=s[phi(x)]+c'(x). The map phi is nondecreasing. The previous invariant and the boundary estimates give
```
R(n-1/2)-2 <= x/P < R(n+1/2)+3.
```
After dividing by R, |phi(x)-x/Q|<=1 because R>=1000. This proves all parts of the extension. QED.

Note that the block lengths are not generally uniform and the guides are not periodic; this is essential to avoid a multiplicative least-common-multiple scale. The square-freeness is unconditional because of the cited compatible multivalued expansion.

## 4. Apply the extension and compactness

Start with W(x)=t[x], psi(x)=x, c(x)=0, P=1. For every finite prefix p_0,...,p_m of the proposed sequence, apply Lemma 2 in order at Q=p_i, taking the scale P from the preceding step (initially 1). All ratios are >=1000 by hypothesis. Choose any bi-infinite square-free terminal s. The resulting W is square-free and its zero-residue progression for every step in the finite prefix is square-free.

In the compact product space A^Z, the set of bi-infinite words square-free ordinarily and on any fixed progression is closed: a violation has a finite square witness. The finite intersections of the sets for the first m steps are nonempty by the preceding construction, and are nested. Their intersection is nonempty. Restrict any word in it to nonnegative indices. This proves the first assertion.

## 5. Optimal first step 3 and the original existential constants

The original paper's Table 2 supplies a circular square-free length-54 morphism H with base
```
012021201210201021012102012021012102120102012102120210
```
and a square-free offset-1 step-3 projected morphism with base 120102101210201021. The [independent Python check](../sims/coprime.py) verifies both using Crochemore's uniform criterion.

Start instead with W(x)=H(t)[x+1] on the bi-infinite word H(t) whose block n occupies [54n,54(n+1)). Then
```
psi(x) = floor((x+1)/54),
c(x) = H(0)[(x+1) mod 54].
```
The invariant |psi(x)-x/54|<=1 holds, including for negative x. For every square-free t, W is square-free and its step-3 progression is the square-free length-18 projected morphism applied to t (the offset 1 is fixed). Thus the initial scale is P=54. If p_0=3 and p_1>18000p_0, then p_1>54000=1000*54; apply Lemma 2 at p_1, and subsequently at every p_i since the remaining ratios also exceed 18000>=1000. The same compactness argument yields the result. Therefore p=3,k=18000 answer the original Question 33; pairwise coprimality is unnecessary.

The source rules out step 2 even by itself. Thus among first steps >=2, 3 is optimal for the Question 32 existence/minimum subquestions, even with a uniform geometric growth factor as in Question 33. If step 1 is permitted literally, the trivial minimum is 1 by adjoining the ordinary square-free condition.

## Status and limits

This is a candidate complete affirmative solution of the original Question 33 as posed in the May 2026 source, and strengthens the partial answer to Question 32. The full classification of all step sequences (Question 32), all fixed pairs in Question 34, and the exceptional original pair (5,8) remain unresolved. Independent mathematical review and dated scoped novelty assessment are required before any verified solution count increment. The proof depends on the cited prior compatible morphisms and Currie's length theorem, not on a computational extrapolation. In particular, the compactness argument works even when the steps are not coprime.
