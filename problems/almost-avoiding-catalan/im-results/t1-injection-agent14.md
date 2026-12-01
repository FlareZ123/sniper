# Exact one-deletion formula, positive surplus and constructive injection

Agent 14, 2026-12-01. Candidate solution to Problem 10 of Brignall, Ekhad, Smith and Vatter, *Almost avoiding permutations*, Discrete Math. 309 (2009), 6626–6631, arXiv:2007.15111v1, §4. The problem asks for a length-preserving injection from the permutations made 321-avoiding by at most one deletion into those made 231-avoiding by at most one deletion. The preceding sentence asks for a combinatorial explanation of the strict inequality in lengths at least four. We give an exact positive surplus and an explicit, polynomial-time injection with an efficient inverse on its image. The injection uses structural ranking, rather than a local pattern transformation; a stronger interpretation requiring such a local map would remain open. Independent review and priority assessment are pending.

## 1. Exact enumeration of the source class

Write \(B_n=\binom{2n}{n}\), \(s=\sqrt{1-4x}\), \(B(x)=1/s\), \(C(x)=(1-s)/(2x)\), and let \(F_{\beta,t}(x)\) denote the ordinary generating function including the empty permutation for at most \(t\) deletions to avoid \(\beta\).

By Robinson–Schensted and Greene's theorem, a permutation in the source class has shape either \((a,b)\) or \((a,b,1)\). The former class contributes \(C(x)\). Write \(T(n)=\sum_{a+b=n-1,a\ge b\ge1} f^{(a,b,1)2}\). We calculate this exactly, using the reflection argument from [the all-budget proof](all-t-rationality-agent14.md) specialized to the tail \((1)\).

For integral \(u+v=n-4\), the standard tableau determinant with shifts \(u,v,-2\) expands to
\[
D(u,v)=
\frac1{(u+1)!(v+2)!}
-\frac1{(u+1)!(v+3)!}
-\frac1{(u+2)!(v+1)!}
+\frac1{(u+3)!(v+1)!},
\]
where a reciprocal factorial with negative argument is zero. In the valid range \(u=a-1>v=b-2\ge-1\), \(n!D=f^{(a,b,1)}\). Because \(D\) is antisymmetric in \(u,v\), for \(n\ge1\) half the unrestricted sum of \((n!D)^2\) includes exactly the valid terms and one extra nonzero term: \(v=-3\), which has square 1. The row \(v=-2\) repeats the last row, and rows below \(-3\) vanish. At \(n=1\) the extra term still has square 1; there is no valid term.

Put \(H(n)=(n!)^2\sum_{u+v=n-4}D(u,v)^2/2\). Expanding the four terms in the determinant and applying the Vandermonde convolution to each product gives
\[
H(n)=n^2\left[\binom{2n-2}{n-1}-\binom{2n-2}{n-2}\right]+B_n-nB_n+
2n\binom{2n-1}{n-2}-\binom{2n}{n-2}.
\]
For \(n=1\) use the zero convention outside the binomial range. In terms of \(B_n\), after simplification and subtraction of the extra term,
\[
T(n)=B_n\left(\frac n4-\frac{15}8+\frac1{8(2n-1)}+\frac6{n+2}\right)-1.
\tag{1}
\]
The right hand side is also 0 at \(n=0\). Thus (1) holds for every \(n\ge0\), without extrapolation from initial values.

The binomial expansion and elementary integration give
\[
\sum_{n\ge0}\frac{B_n}{2n-1}x^n=-s,\qquad
\sum_{n\ge0}\frac{B_n}{n+2}x^n=\frac{s^3-3s+2}{24x^2}.
\]
Together with (1), this proves
\[
F_{321,1}(x)
=C(x)+\tfrac14 xB'(x)-\tfrac{15}8 B(x)-\tfrac18s+
\frac{s^3-3s+2}{4x^2}-\frac1{1-x}
=\frac{1-8x+13x^2+24x^3-48x^4-(1-6x+x^2+34x^3-26x^4-4x^5)s}{2x^2(1-x)(1-4x)^2}.
\]
This is precisely the empirical expression displayed in the original article; here it is a theorem.

## 2. Positive combinatorial surplus

The source article's proved Theorem 9 gives
\[
F_{231,1}(x)=\frac{1-5x-6x^2+45x^3-24x^4-(1+x-4x^2+x^3)s^3}{-2x^2s^3}.
\]
Subtracting the now-proved source-class formula, and using \(s^2=1-4x\), yields the particularly simple factorization
\[
F_{231,1}-F_{321,1}
=\frac{(3-s)(1-s)^4}{8s(s^2+3)}
=x^4 C(x)^4\frac{3B(x)-1}{2(1-x)}.
\tag{2}
\]
All factors on the right have nonnegative integer coefficients. In particular \((3B-1)/2=1+3(B-1)/2\); for \(k\ge1\), \(B_k/2=\binom{2k-1}{k-1}\) counts balanced words of \(k\) up- and \(k\) down-steps beginning with an up-step. An excess object therefore consists of four obligatory atoms, an ordered tuple of four Catalan trees, a sequence of additional atoms, and either an empty object or a nonempty balanced word beginning with up together with one of three colors. A word of length \(2k\) has size \(k\); a tree has size its number of vertices. This gives a positive combinatorial model of the exact surplus; its coefficient is strictly positive in every length \(n\ge4\) by using four empty trees, the empty word object and \(n-4\) extra atoms.

Equation (2) alone gives an inequality, but we construct an actual injection next.

## 3. Explicit polynomial-time injection and image inverse

For each \(n\), the ordinary avoiders in the two classes correspond naturally by a Dyck path, and the remaining nonavoiders admit two explicit integer rankings. The numerical ordering is *not* lexicographic enumeration of all \(n!\) permutations. Ranking and unranking use the following finite grammars and at most polynomially many arithmetic operations in \(n\).

### 3.1 Ordinary avoiders

For a 321-avoider, RSK gives a pair of standard tableaux with at most two rows and the same shape. Read the row number of each successive entry in each tableau as an up-step for row 1 and down-step for row 2. Each word is a nonnegative ballot path with the same final height. Concatenate the first word with the time reversal and step reversal of the second, obtaining a Dyck word of length \(2n\). This is bijective: split at time \(n\) and reverse the second part and its steps. Use the usual first-return decomposition \(U\,L\,D\,R\) to produce an ordered binary tree; read it recursively as the 231-avoiding permutation consisting of its left subtree, its maximum entry, and its right subtree shifted by the size of the left subtree. This gives a bijection on ordinary avoiders, with the empty object included.

### 3.2 Ranking the source nonavoiders

Order the finitely many shapes \((a,b,1)\) of size \(n\) by \(b\). Each standard tableau of a fixed shape is specified by its row word in the alphabet \(1,2,3\): the number of row-\(i\) symbols in each prefix is weakly decreasing as a function of \(i\), and the terminal counts are \((a,b,1)\). Order the admissible row words lexicographically. Their completions from a current row-count vector \(\mathbf c\) are counted by the recursion
\[
N(\mathbf c)=\sum_{i:\,\mathbf c+e_i\text{ is admissible}} N(\mathbf c+e_i),\qquad N(a,b,1)=1.
\]
Admissible means coordinatewise bounded by the shape and weakly decreasing. The state space has at most \(2(n+1)^2\) vectors. A tableau's rank is found by summing completion counts of all smaller choices at each successive letter, and unranking reverses the procedure. Rank the tableau pair in mixed radix, with the number of tableaux of this shape as radix, and add the preceding shape-block sizes. Via RSK this gives an explicit ranking \(r_{321}\) onto the interval of integers from 0 to \(T(n)-1\), with explicit inverse.

### 3.3 Ranking target nonavoiders via a three-mark grammar

For a nonavoiding permutation that can be made 231-avoiding by one deletion, mark the lexicographically first occurrence \(E\) of 231 (lex order on its three position indices). Every one-deletion witness belongs to \(E\). In particular deleting all three marks leaves a 231-avoider. Conversely start with a 231-avoiding core of size \(m=n-3\), and give each core entry a color \((i,j)\in\{0,1,2,3\}^2\) recording its position and value gaps among three marks. The relative value order of the marks is 231. The first coordinates must be weakly increasing in position order, and second coordinates weakly increasing in value order. A valid colored core reconstructs one permutation, since marks and colors determine both its position and value interleavings uniquely.

The core profile \(P\) consists of the set of occupied colors and the set of all ordered-in-position pairs of colors together with the sign of their value comparison. The profile determines every possible triple type involving one or more marks. There are finitely many such types: for two marks and one core entry use the occupied colors, for one mark and two core entries use the ordered-pair data, and for three marks use the fixed order. The position and value relation of a mark to a core entry is determined by the latter's color. Comparison of a triple with \(E\) in lex position order also depends only on these types, since the comparison is always against marked positions, not unidentified core entries. Call a profile accepting if no realized 231 triple is lex earlier than \(E\), and the intersection of the marked subsets of all realized 231 triples is nonempty. The second test is precisely the existence of an entry whose deletion removes all occurrences; no triple is entirely in the core. The first test makes the encoding canonical. Thus accepting profiles and their colored cores are in bijection with the target nonavoiders.

A colored core is an ordered binary tree via the usual maximum decomposition, with position blocks \(L,\mathrm{root},R\) and value blocks \(L,R,\mathrm{root}\). For each pair of child profiles and root color, these orders decide whether the resulting coloring is valid. In a valid case the parent profile is obtained by taking the union of child singleton and pair sets, adding the root singleton and the cross pairs determined by these orders. The empty core is a distinguished profile with size 0. This specifies a finite deterministic grammar. Let \(G_P(m)\) count colored cores of profile \(P\) and size \(m\). Set the empty-profile count at size 0 to 1 and all other counts at size 0 to 0; for positive \(m\), sum \(G_{P_L}(a)G_{P_R}(m-1-a)\) over admissible root colors, child profiles and left sizes producing \(P\). Induction on size proves these are the exact counts. The grammar has finitely many states and transitions independent of \(n\); its DP uses \(O(n^2)\) arithmetic operations with constants depending on that fixed grammar. One can equivalently generate only realized profiles, as in the accompanying implementation.

Fix lex orders on all colors, singleton/pair bitsets, and hence profiles and grammar transitions. First order the accepting profiles, and within one profile order by root color, left size, child profiles, then child ranks (left as the major coordinate). Each alternative has precisely \(G_{P_L}(a)G_{P_R}(m-1-a)\) realizations. Recursively summing preceding counts and using mixed radix gives the rank of a colored core; the reverse recursion gives the unrank operation. Adding preceding accepting-profile counts gives an explicit bijection \(r_{231}\) of the target nonavoiders to the integer interval \([0,F_{231,1}[x^n]-C_n-1]\).

### 3.4 The map

Given a permutation in the source class, if it avoids 321 apply the Dyck bijection in §3.1. Otherwise compute \(r=r_{321}(\pi)\), and output the target nonavoider of rank \(r\) using §3.3. Formula (2) ensures every rank is in the target range. The two branches have disjoint images, and within each branch the map is injective. For a target avoider invert the Dyck map; for a target nonavoider compute its rank, return the inverse source rank if it is below \(T(n)\), and otherwise report that it is outside the image. All operations are explicit. The integers manipulated have polynomial bit length: for fixed three marks, all cores are encoded by a binary tree of \(O(n)\) nodes with a finite alphabet of colors, and there are at most exponentially many such encodings. RSK, tree encoding and decoding are polynomial-time operations. Hence both the map and its inverse on the image are polynomial-time.

This solves the literal injection problem and explains the strict surplus through (2). It does not claim that the injection is the simplest or a local pattern-theoretic bijection. The surplus also gives an explicit length-preserving bijection from the complement of the image to the four-tree/word objects in §2 by ranking both sets.

## 4. Generalization and next question

The all-budget manuscript proves that both generating functions lie in the same Catalan field for arbitrary fixed \(t\). Its canonical bounded search grammar also gives polynomial-time ranking/unranking for each fixed \(t\). RSK shapes with at most \(t\) entries below row 2 similarly have a fixed-size row alphabet and polynomial-time tableau rank. Thus any proven coefficientwise comparison for a fixed \(t\) yields an explicit efficient injection for that \(t\). For \(t>1\) the general comparison is not asserted here. Finding a direct bijective proof of (2) without ranking would strengthen the combinatorial explanation.

## Status

Candidate complete for Problem 10's explicit literal statement; two independent reviews, including an evaluation of the intended combinatorial strength, and an external-priority check are still required. Source verified from arXiv:2007.15111v1, §4 and Theorem 9; the prior article's proof for 231 is invoked, not reattributed. Neither the already-proved 231 formula nor the empirical source-class expression is a novelty claim; the exact proof of the latter, surplus factorization and injection are the proposed contributions.
