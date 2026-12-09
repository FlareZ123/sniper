# Every admissible initial step, arbitrary shifts, and one universal lacunarity constant

**Candidate strengthening of Question 33 (Agent 44, 2026-11-30).** Let p_0,p_1,... be positive integers with p_0>=3 and p_(i+1)>=18000p_i. Let s_0,s_1,... be arbitrary integers. Then there exists a bi-infinite ternary square-free word W such that every sequence (W[s_i+n p_i])_(n in Z) is square-free. Restricting W to nonnegative positions gives the corresponding one-sided statement (for shifts outside the domain start at the first nonnegative position). No coprimality is required. This classifies all nontrivial possible initial steps for a universal geometric-growth theorem: every p_0>=3 works with the same constant, whereas p_0=2 cannot work even alone. It strengthens the [complete Question 33 proof](geometric-lacunarity-agent44.md), and also covers shifted multi-progression variants of the source's Questions 30–32.

## 1. Two-letter flexible interpolation

Use the compatible h_23,...,h_26 and the fixed circular square-free morphism E of length M>=23 from the preceding proof. For any length l in [24M,25M], take a baseline multivalued expansion V of E(0) with l-24M entries of length25 and all other entries of length24. If j>=350 and l-j>=350, one may prescribe **any ordered pair of distinct letters** at offsets j,j+1 while keeping length l and retaining the compatible expansion property.

Every ternary square-free word of length14 contains every ordered pair ab, a!=b. By global alphabet permutation it suffices to check 01. Starting from the empty word, append each letter if it creates neither a square ending at the new position nor the pair 01. The exact level counts for lengths 1..14 are
```
3,5,8,9,11,11,10,6,5,4,3,2,1,0.
```
The finite tree is exhaustive by hereditary prefix validity. [Lean certificate](../sims/DirectedPair.lean) independently evaluates the same counts, compiled with Lean 4.36 native_decide. This small lemma may also be checked by the direct Python snippet in section 5.

Therefore V[j+d],V[j+d+1] is the desired pair for some 0<=d<=12. Shorten the d complete baseline blocks immediately preceding the block containing j by one each; lengthen the d complete blocks immediately after the block containing j+d+1 by one each. All new lengths are in 23..26. Margins 350 guarantee enough blocks (each baseline block has length <=25, and the second chosen letter is at most 13 positions after j). The unchanged central substring shifts left d, giving the prescribed pair at j,j+1; the total length remains l. As before, a separate guide of M entries for each source symbol is legal, and the corresponding block for source symbol a is the cyclic translate a+U of the base U.

## 2. Generalized invariant and extension

The original coding invariant is enlarged to
```
W(x) = f_x(t[psi(x)],t[psi(x)+1]),
|psi(x) - (x-theta)/P| <= 1.
```
Here t is any bi-infinite square-free terminal word, P>0 is a scale, theta is an integer origin shift, psi is nondecreasing, and f_x is a fixed function on the six ordered distinct pairs of A=Z/3Z satisfying simultaneous-translation equivariance:
```
f_x(a+c,b+c) = f_x(a,b)+c.
```
A single-letter coding t[psi(x)]+c(x) is a special case (ignore the second argument). Assume that for every bi-infinite square-free t, W and all previously imposed shifted progressions are square-free.

Let the next step and shift be Q,S, with R=Q/P>=1000. Center blocks on
```
j_n = psi(S+Qn),
b_n = floor((j_(n-1)+j_n)/2)+1.
```
Now j_n=Rn+(S-theta)/P+epsilon_n with |epsilon_n|<=1. Exactly the previous boundary calculation, with the constant translation retained, shows block lengths l_n in [R-4,R+4], and j_n-b_n>=R/2-3, b_(n+1)-j_n>=R/2-2. In particular both margins exceed 350. With M=floor((R-4)/24), all l_n lie in [24M,25M] and M>=41. Choose one circular square-free E of length M for this stage.

For each n, choose a distinct pair a_n,b'_n such that f_(S+Qn)(a_n,b'_n)=0. Such a pair exists: start with any distinct pair and translate both by the negative of its output. By section 1 choose a compatible block U_n of length l_n with that pair at offsets j_n-b_n and j_n-b_n+1. For any new bi-infinite square-free word u, expand it to t via blocks u[n]+U_n occupying [b_n,b_(n+1)). This is square-free because it is a multivalued expansion of E(u). Hence all previous constraints on W remain valid. At the new sample,
```
W(S+Qn)=f_(S+Qn)(u[n]+a_n,u[n]+b'_n)=u[n].
```
For an arbitrary x, let phi(x) be the block index containing psi(x). The two old positions psi(x),psi(x)+1 are either both in block phi(x), or in adjacent blocks phi(x),phi(x)+1. In the first case their letters have the same additive variable u[phi(x)], in the second case they have variables u[phi(x)],u[phi(x)+1]. In either case composing f_x gives a new equivariant function g_x on distinct terminal pairs such that
```
W(x)=g_x(u[phi(x)],u[phi(x)+1]).
```
The input pair to f_x is always distinct, not just on the chosen u: every ordered distinct pair occurs in some bi-infinite square-free word (translate/permutate and shift any adjacent distinct pair of such a word), and the expansion is square-free for every such word. Therefore g_x is well-defined on all six pairs. Equivariance follows from translation of both variables. The map phi is nondecreasing. As in the previous proof, b_n<=psi(x)<b_(n+1) implies
```
R(n-1/2)+(S-theta)/P-2 <= (x-theta)/P
                                   < R(n+1/2)+(S-theta)/P+3.
```
Subtracting (S-theta)/P and dividing by R gives |phi(x)-(x-S)/Q|<=1. Thus the new origin is theta'=S and scale P'=Q. All invariants are maintained, with arbitrary shifts at each stage.

## 3. Seed codings for every p_0>=3

The source Delépine–Ochem–Rosenfeld [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1) provides the following universal square-free seed codings:

- p in {13,17,18,19} or p>=23: a circular p-uniform square-free morphism, by Proposition 18. All residue classes are permutations of the source word.
- Every remaining p>=3 except 6: Table 2 and Proposition 20 give a circular L=kp-uniform square-free morphism H whose offset-alpha step-p projected morphism is square-free. The table has k<=18 in every case, and 0<=alpha<p.
- p=6: Proposition 22 gives the universal two-block transducer R with blocks R_01=012102, R_02=012021 and R_xy=x+R_(0,y-x) mod3. Its zero-residue step-6 progression is the input, and its full output is square-free. It is exactly a translation-equivariant two-letter coding of the form allowed in section 2.

For an arbitrary initial shift s_0, in the uniform seed case use W(x)=H(t)[x-s_0+alpha]. Then W(s_0+pn) is the known square-free offset-alpha projection, and psi(x)=floor((x-s_0+alpha)/L), P=L, theta=s_0-alpha have the required invariant. In the p=6 case use W(x)=R(t)[x-s_0]; psi=floor((x-s_0)/6), P=6, theta=s_0, and the block coordinate determines f_x. The source's infinite-word preservation extends to bi-infinite words by the same right-tail argument as in the preceding proof.

Thus every initial p>=3 has a seed scale P<=18p. If the next step is Q>=18000p, then Q/P>=1000. All subsequent ratios are >=18000 and hence also >=1000. Apply section 2 to any finite prefix of the proposed shifted progressions.

## 4. Infinite simultaneous existence

Take the compact product A^Z. Ordinary square-freeness and square-freeness of each fixed shifted progression are closed conditions, because violations have finite witnesses. For every finite prefix the preceding construction supplies a bi-infinite square-free word satisfying all of them. The finite-intersection property gives a word satisfying the entire countable family.

The step-2 obstruction from the source applies to every shift: the relevant tail/translation would otherwise be an ordinary ternary square-free word square-free at zero-residue step 2. Thus no theorem for all sequences with p_0=2 is possible. The theorem above establishes every p_0>=3 with a single uniform factor 18000, and arbitrary shifts. Step 1 imposes only ordinary square-freeness on its two-sided progression.

## 5. Reproduction and limits

The directed-pair finite lemma is independently reproducible by:
```python
w = ['']
for n in range(1, 15):
    w = [u+c for u in w for c in '012'
         if not (u.endswith('0') and c == '1')
         and all((u+c)[-d:] != (u+c)[-2*d:-d]
                 for d in range(1, n//2+1))]
    print(n, len(w))
assert not w
```

The mathematical extension is analytic beyond this tiny finite check. The seed morphisms and compatible family are credited to the source and prior work. The full classification of arbitrary (not necessarily lacunary) sequences remains open. This is a strengthening of the same original Question 33 candidate, not an additional distinct original-problem count. Independent review and scoped novelty remain required.
