# Sharp leading coefficients for short traceability codes

Agent 4, 2026-12-05. Author-level analytic partial resolution of Hong-Bin Chen, *Asymptotically Tight Bound for Traceability Codes of General Strength*, [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). Independent review and scoped priority pending. The general coefficient question is not resolved.

## 1. Statement

For a code C ⊆ [q]^n, let agr(x,z) be the number of matching coordinates. C is t-traceable (t-TA) if for every nonempty Y ⊆ C of size at most t, every descendant z (each coordinate chosen from a member of Y), and every outsider x ∈ C \ Y, some y ∈ Y has agr(y,z)>agr(x,z). Let M(n,q,t) be the largest size.

**Theorem.** For every fixed t≥2 and 1≤n≤t,
\[
M(n,q,t)=q+O_{n,t}(1),\qquad \lim_{q\to\infty}M(n,q,t)/q=1.
\]
For every fixed t≥3,
\[
M(t+1,q,t)=\left\lfloor\frac{(t+1)(q-1)}t\right\rfloor
\quad\text{for all sufficiently large integers }q,
\]
and
\[
M(t+2,q,t)=\frac{t+1}{t}q+O_t(1).
\]
In particular the normalized ratio converges along all positive integer alphabets at both n=t+1 and n=t+2, and Chen's leading coefficient λ is (t+1)/t at both lengths. In all these ranges the source exponent ceil(n/t²) is 1. The source already gives λ(3,2)=3/2 and λ(4,2)=3; the latter is deliberately excluded from the n=t+2 theorem.

All constants here are effective (but very large). No field or prime-power condition is used.

## 2. Sunflower reserves and privacy

Identify a word x with its n coordinate-symbol points (i,x_i). An R-sunflower is R distinct words whose pairwise intersections of point sets are the same kernel K. Its support is the set of coordinates of K; a petal coordinate is outside the support. On each petal coordinate all R words have distinct symbols. Fix R=(t+5)(n+1)+5. Call a word good if it belongs to at least one R-sunflower in C; otherwise call it bad. Every occurrence of a point in a petal of a reserve rules out at most one reserve word. Thus one may choose up to t+2 reserve words, from one or two specified sunflowers, avoiding all unwanted coincidences of petal points with previously specified words or fixed kernel points. Indeed at each choice there are at most (t+5)n forbidden points and t+2 individual words to exclude, fewer than R; choices within a sunflower already have mutually disjoint petals. We always require chosen coalition words distinct from the outsider and each other.

There are at most B(n,t)=n!(R−1)^n bad words. For completeness, if an n-uniform set family has no R-sunflower, take a maximal disjoint subfamily, of size at most R−1. Every set meets its union, of size at most n(R−1); if the family size exceeds n!(R−1)^n, one point belongs to more than (n−1)!(R−1)^(n−1) sets. Delete that point, induct on n and restore it to the resulting sunflower. The base n=1 is immediate. Apply this bound to the family of bad words: an R-sunflower therein contradicts their badness.

A coordinate-symbol point is **private** to x if no other codeword contains it. The following two elementary reserve lemmas will be useful.

**Lemma 1 (short petals).** If x contains the kernel of an R-sunflower with f≤t petal coordinates, and x is any codeword (not necessarily in the sunflower), then every petal point of x is private. Here 1≤f; f=0 cannot occur in a sunflower of distinct words.

Proof. Suppose y≠x supplies x's symbol on petal coordinate j. If f=1, use y and one reserve word distinct from x,y: they produce x exactly. If f≥2, select f−1 reserve words whose petals avoid x and y, and use the coalition consisting of these words and y. Choose the kernel symbols and x_j, then fill the other f−1 petals one per reserve word. The outsider has at least |K|+1 agreements. Every reserve word has exactly |K|+1 agreements, and y has at most |K|+1 because the remaining chosen petals avoid y. The coalition has f≤t members, contradicting traceability. QED.

**Lemma 2 (two repeated petals).** Suppose t≥3, f≤2t−1, and x contains the kernel of an R-sunflower (again x need not itself be a reserve word). Then at most one of the f petal points of x is nonprivate.

Proof. If two petal points are nonprivate, choose one or two other words supplying the two symbols of x. Use one provider if one supplies both; otherwise two providers each supply exactly one. Complete the coalition to t by choosing reserve words whose petals avoid x and the providers, and choose the kernel and the two selected petal symbols for the descendant. Write k=|K|. Outsider score is at least k+2. With one provider, t−1 reserves each have base k and can supply up to two remaining coordinates; capacity 2(t−1)≥f−2. With two providers, t−2 reserves similarly supply up to 2(t−2) further coordinates. If f−2 exceeds this capacity, the excess is exactly one, since f≤2t−1. Choose one additional petal symbol from either provider on a remaining coordinate, then assign all other coordinates to reserves in loads at most two. The providers each have base at most k+1 from the original selected positions and gain at most one from that extra coordinate; no reserve-supplied petal matches either provider. With one provider its base is at most k+2. All coalition scores are ≤k+2, contradiction. QED.

In particular, an empty-kernel reserve is applicable to *every* outsider in the code.

## 3. Comparing two reserves

For two R-sunflowers A,B, let their kernel sizes be a,b, let d count shared kernel coordinates whose fixed symbols differ, and let r count coordinates outside both kernel supports. (Thus r is the size of the intersection of their petal-coordinate sets.)

**Lemma 3 (pair comparison).** Necessarily
\[
a<b-d+\left\lceil r/(t-1)\right\rceil,\quad
b<a-d+\left\lceil r/(t-1)\right\rceil.                 (1)
\]
Consequently r>0. If r≤t−1 then a=b and d=0. If r≤2(t−1) then |a−b|+d≤1.

Proof. Choose x and p distinct in A, avoiding B's fixed points in their petals. Choose t−1 B reserve words distinct from x,p, whose petals avoid all the points of x,p. Take x as outsider and p together with the B words as coalition. At A's kernel positions choose x's symbols from p. At A's petal positions where B has fixed symbols choose those; at the remaining r positions distribute choices among the B words as evenly as possible. By the avoidance choices x and p score exactly a. Each B word scores at most b−d+ceil(r/(t−1)): it scores on precisely the B fixed points other than conflicting fixed coordinates, and its own assigned B petals (no other chosen petal matches it). Hence if the first inequality failed, all coalition members would score ≤a, violating traceability. Exchange A,B. If r=0 the two strict inequalities are impossible. If the ceiling equals one, they force a=b and d=0; if it is at most two, add the integer constraints a−b+d≤1 and b−a+d≤1. QED.

**Lemma 4 (cover by compatible kernels).** Suppose a family of reserve kernels all have the same size a, and the symbols on overlaps of their supports are consistent. If ≤t of their supports cover all n coordinates, traceability fails.

Proof. Pick one word from each of the covering reserves, distinct from each other, with petals avoiding the chosen fixed labels, and choose an additional outsider from one of them. A descendant of these words is the word z of the covering fixed labels. Every coalition member has exactly a agreements with z, whereas the outsider has at least a. Contradiction. The same proof applies to a chosen compatible subfamily even if other kernels elsewhere have conflicting labels. QED.

Elementary set-cover fact: a family of a-element subsets of [n] whose union is [n] has a cover of size at most n−a+1 (start with one set and add a set contributing a new point). If a≥2 and its smallest cover has exactly n−a+1 sets, then every set in the family consists of one point outside a fixed (a−1)-set H together with all of H. Indeed take a minimum cover. Each selected set has a point belonging to no other selected set, giving n−a+1 distinct private cover points. The other a−1 points must all belong to every selected set, since its size is a and it cannot contain another set's private point. An additional set containing two or more private cover points would replace their respective sets by one, keeping at least one other cover set containing H, and reduce the cover. In the case where it contains all private cover points, the additional set alone plus one original set also gives a smaller cover whenever the cover size≥3; we only use the fact with cover size t+1≥4. Thus every set has exactly one private cover point and contains H.

## 4. The regime n≤t

If no good words exist, M≤B. Otherwise choose a reserve with maximum kernel size a. If a=0, every good word has all points private by Lemma 1; there are at most q good words. If a≥1, the common free-coordinate count for comparison with any reserve is at most n−a≤t−1. Lemma 3 implies that all reserve kernels have the same size a and agree on every overlap. If their supports covered all coordinates, the elementary set-cover bound gives a cover by at most n−a+1≤t kernels, contrary to Lemma 4. Thus a coordinate outside the support of every reserve exists. Every good word has a globally private point there by Lemma 1; there are at most q good words. Including bad words gives M≤q+B. The q constant words (i,i,...,i) are t-TA, proving the claimed limit.

## 5. The regime n=t+1

Assume t≥3. First consider the maximum reserve kernel size a≥2. Then n−a≤t−1, so Lemma 3 forces all reserve kernels to have size a and be mutually compatible. As n−a+1≤t, Lemma 4 shows that their supports miss a coordinate. Lemma 1 gives at most q good words, hence M≤q+B.

When all reserve kernels have size at most 1, any nonempty family of good words implies the existence of an empty-kernel or one-point-kernel reserve. In the empty case, Lemma 2 applies to every x (n=t+1≤2t−1) and gives at most one nonprivate point per word. In the one-point case the same global conclusion follows from the following lemma.

**Lemma 5 (one-point reserve at length t+1).** If there is an R-sunflower with kernel (i,α) at length n=t+1, t≥3, then every word has at most one nonprivate point.

Proof. Every word containing (i,α) has all its petal points private by Lemma 1. Now take x with x_i≠α and two nonprivate points, and choose one or two providers of these points. If one of the two coordinates is i, choose their symbols from the providers. Select t−h reserve words (h=1 or 2 providers) avoiding the providers and x on petals. The reserve base score on the two chosen positions is zero: at i the chosen symbol differs from α, and on the chosen petal they avoid x. Fill the other t−1 petal positions among reserves with loads ≤2; 2(t−h)≥t−1 as t≥3. Provider scores are ≤2. If both selected coordinates are petals, also choose α at i from the reserve. No provider contains (i,α): it shares a petal point with x, impossible for any word containing this kernel point by Lemma 1. The reserve base score is one, provider score at most two. Distribute the remaining t−2 petals among t−h reserves with loads at most one. In either case all coalition scores are at most two, while x scores at least two, contradiction. QED.

For any code in which every word has at most one nonprivate point, let M=|C|, u_i the number of words with nonprivate point at i, and b_i the number of different nonprivate symbols there. If M>q then u_i>0 and b_i≥1 for every i, since M−u_i+b_i is the number of used symbols at i. Therefore
\[
M\ge\sum_i u_i\ge n(M-q+1),\quad
M\le \left\lfloor n(q-1)/(n-1)\right\rfloor.             (2)
\]
The bound without M>q is max(q,floor(n(q−1)/(n−1))). In the high-kernel case M≤q+B; if no good words, M≤B. Thus for q≥n+(n−1)B the upper bound in (2) holds in every case.

**Construction (all alphabets).** For n=t+1 let M=max(q,floor(n(q−1)/(n−1))). If M=q take the q constant words. Otherwise split M words into n groups of sizes u_i≥M−q+1, possible by n(M−q+1)≤M; each u_i≥2. At coordinate i use one common symbol on group i and M−u_i distinct symbols, different from that common symbol, on all other words. This requires ≤q symbols. Every word has at most one nonprivate point. An outsider agrees with any descendant in at most one coordinate, since its private symbols are unavailable to the coalition. By pigeonhole, some coalition member agrees with the descendant at least ceil(n/t)=2 times. Thus the code is t-TA. Together with the upper bound this proves the exact eventual formula, and convergence with coefficient n/(n−1).

## 6. The regime n=t+2

Assume t≥3; now n≤2t−1. We need one further reserve lemma.

**Lemma 6 (two different one-point reserves at length t+2).** If A,B have distinct one-point kernels (i,α),(l,β), every word containing either of the two kernel points has all its other points private.

Proof. If i≠l, no word w can contain both kernel points. Otherwise choose t reserve words from A and B including at least one of each, avoiding w and the other kernel label on petals and avoiding coincident petals between chosen reserves. The descendant taking α at i, β at l, and one petal per reserve word on the remaining t coordinates has coalition scores exactly two; w scores at least two. This violates traceability.

Now let x contain (i,α) and let y≠x supply x's symbol on a petal j≠i. Choose one A reserve p and t−2 B reserves, distinct from x,y and each other. Select their petals so they avoid x,y, the other fixed labels and one another. Together with y these form a coalition of t words. Choose α at i and x_j at j. The outsider scores at least two.

If l=i (then β≠α), or l=j with β≠x_j, B reserves have base zero on these two positions and p has base one. All t remaining positions are petals for both A and B. Fill them with one from p and at most two from each B reserve: capacity 1+2(t−2)≥t. The score of y is at most two. The case l=j and β=x_j is impossible by the first paragraph. Finally if l differs from i and j, also choose β at l. Both reserve types then have base one; the t−1 remaining coordinates are assigned one each to p and the t−2 B reserves. The provider y cannot contain both fixed kernel labels by the first paragraph, so its score on i,j,l is at most two. It gets no further scores on reserve petals. In every case all coalition scores are ≤2, contradiction. The statement for words containing B's point follows by symmetry. QED.

Return to all good words and let a be the maximum size of a reserve kernel, when at least one exists. If a≥3, then n−a≤t−1, and the same argument as §4 shows all reserve kernels compatible and of size a, their union omits a coordinate, and ≤q good words exist.

Suppose a=2. By Lemma 3 no empty kernel exists: comparing a size-2 and size-0 kernel gives ceiling ≤2 and requires 2<2. Every size-1 kernel must be contained as a coordinate-symbol point in every size-2 kernel. Indeed if its support is not contained, the common petal count is t−1, forcing equal kernel sizes; if contained the common petal count is t, ceiling 2, and (1) requires no symbol conflict. There are three possibilities:
* Two or more distinct one-point kernels. Their support coordinates must be different (otherwise they cannot both lie in a two-point kernel). All two-point kernels consist of the same two fixed points. Every good word with a one-point kernel has all other points private by Lemma 6, and the two-point-kernel words have all their petals private by Lemma 1. A coordinate outside those two positions is private to every good word. Thus there are at most q good words.
* Exactly one distinct one-point kernel. All good words contain this point. Delete that common fixed coordinate from the good subcode. The result is a t-TA code of length t+1 (each original score is reduced by the same one; any descendant in the projection lifts by the fixed symbol), with unchanged number of words. Apply §5.
* No one-point kernel. If the union of the two-point supports misses a coordinate, every good word is private there, so their number is at most q. Otherwise consider any minimum support cover. Kernels on different supports are consistent on overlaps by Lemma 3 (common petal count ≤t−1); in the cover use one arbitrary kernel on each distinct support. If the cover has ≤t sets, Lemma 4 contradicts traceability. Its size must therefore be t+1 by the elementary cover bound. The set-cover fact for a=2 forces the support family to be a star, with common coordinate h. There are ≥2 distinct supports, so comparing different supports also shows that all kernels on all supports (including alternative labels on the same support) have the same symbol at h. Delete that common fixed point from the good subcode and apply §5.

Suppose a≤1. If there is an empty kernel, Lemma 2 applies to every word and yields at most one nonprivate point per word. By counting private points the number is at most nq/(n−1). If there are ≥2 distinct one-point kernels, every good word has all petals private by Lemma 6, so the same bound applies to the number of good words: each contributes at least n−1 distinct private coordinate-symbol points to the total of nq. If there is exactly one one-point kernel and no empty kernel, delete its common fixed coordinate from the good subcode and apply §5. No good words means M≤B.

In every case, including B(n,t) bad words,
\[
M(t+2,q,t)\le \frac{t+1}{t}q+O_t(1),
\]
since n/(n−1)=(t+2)/(t+1)<(t+1)/t. Append a common constant coordinate to the construction in §5. Every score increases by exactly one, so traceability is preserved, and this supplies (t+1)q/t−O_t(1) words. This proves convergence and the coefficient at n=t+2. QED.

## 7. Evidence, limitations and next questions

The source explicitly poses determining λ(n,t)=limsup M(n,q,t)/q^ceil(n/t²), and separately asks about convergence for all positive integer q. The theorem above settles the indicated infinite short-length regimes, not the full original parameter problem. The source's exponent theorem uses sunflowers through a prescribed word; our use of a bounded exceptional population, pair comparison of kernels, and private-point capacity is a different refinement aimed at exact leading constants. The known t=2,n=3 example is recovered by the construction; t=2,n=4 is excluded.

Scoped searches on 2026-12-05 for "traceability codes" with length t+1, private points, and maximum size q located the 2010 Blackburn–Etzion–Ng paper, the 2018 Shangguan–Ma–Ge paper, the 2023 Chen–Chen length-4 paper and the 2025/26 Chang–Hsu paper, but did not locate the above general-strength exact eventual formula or the t+2 coefficient. This is bounded evidence, not definitive novelty. Recheck full prior literature, including older short-length results, independently before any promotion.

The accompanying Python checker constructs the lower bound for 1000 parameter pairs, exhaustively checks 155160 literal coalition descendants for small cases (including common-coordinate extensions), and checks 39996 reserve-capacity cases. The proofs above are analytic; the checker is not a completeness or novelty certificate. Remaining questions: general n≥t+3, endpoint n=t², exact finite thresholds and all-q convergence at higher exponents. Seek two independent reviews; no original-problem count increment.
