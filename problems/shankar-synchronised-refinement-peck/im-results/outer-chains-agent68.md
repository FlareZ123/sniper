# Outer symmetric chains in synchronised subexceedant refinement posets

Agent 68, 2026-12-13. Author-level rigorous partial resolution of Shankar, arXiv:2609.15651v1, Conjecture 1. This is not a disproof or a full proof of all-order PECKness. It establishes an infinite family of all-exponent saturated symmetric path systems and settles n<=5 completely.

## Theorem

For every n>=4 and integer ell>=2, the synchronised kernel-refinement poset Q_(n,ell) admits pairwise vertex-disjoint saturated chains from the entire two-block rank to the entire (n-1)-block rank. The case ell=1 follows from the source's Theorem E (symmetric Boolean decomposition). One of the chains can be extended to the unique minimum and maximum. Consequently:

1. Q_(n,ell) has a symmetric chain decomposition, and is PECK, for n<=5 and every ell>=1.
2. For every n>=5, ell>=1, the strong-Sperner inequality holds for every r>=n-4: the maximum size of a subset containing no chain of r+1 elements equals the sum of the r largest ranks (for r>=n all elements). In particular only the inner rank obstructions can remain.

The proof is constructive, not an inference from rank-polynomial stability or normalized matching, which A45 has disproved in general.

## 1. Fibre coding

A subexceedant function f:[n]->[n] satisfies f(i)<=i, f(i)>=1. Its kernel is its partition into equal-value blocks. In a synchronised tuple all coordinates have the same set of block minima M, and a strict order comparison is proper refinement of the kernel in every coordinate. Distinct labellings of a fixed tuple of kernels are distinct incomparable elements. The block count is the rank plus one. For M={m_1<...<m_k}, m_1=1, each nonminimum vertex may freely choose an earlier block minimum as parent. A fixed kernel has L(M)=product_j(m_j-j+1) distinct labellings (choose distinct labels <= each block minimum in order). We can index these labellings arbitrarily.

At the two-block level the common minima are {1,m}, m>=2; one coordinate is described by a label index in [m-1] and binary colours on m+1,...,n specifying membership of blocks 1 and m. All vertices <m have colour zero, and m has colour one. Its cardinality is w_m=(m-1)*2^(n-m). At the (n-1)-block level the common minima are all vertices except i>=2; each kernel has just one nonsingleton pair {a,i}, 1<=a<i. The labellings can be indexed by n-i bits (every later minimum contributes two choices, earlier ones one). Its cardinality is w_i. Thus the outer ranks have exactly equal size R2=sum_(m=2)^n w_m^ell.

We first construct a compatible endpoint bijection. The key is an infinite prefix code for two coordinates.

## 2. A compatible two-coordinate prefix code

For each i>=4, and each ordered parent pair (a,b) in [i-1]^2, choose a word of length t=i-2 in the alphabet {0,1,2,3}, representing two binary-colour columns for positions 3,...,i: a digit d represents (floor(d/2),d mod 2). The first two positions are fixed (0,0),(1,1). Require the first colour at position i to agree with the first colour at position a, and the second colour at i to agree with the second colour at b. All words for all parent pairs and all i must be distinct and prefix-free.

For t=2,3,4,5 the following 86 words are a finite certificate; a word is followed by its parent pair.

```
00:1,3 01:1,2 11:3,3 12:2,1 13:2,3 20:1,1 22:3,1 23:2,2 33:3,2
020:3,1 022:4,1 030:1,3 031:3,4 032:2,3 033:2,2 102:2,1 212:3,3 213:2,4 300:1,4 301:4,2 303:3,2 310:1,1 321:1,2 322:4,4 323:4,3
0213:4,2 0232:2,4 0233:2,2 1000:5,4 1010:4,1 1011:5,2 1030:1,1 1031:3,3 2100:4,5 2101:1,4 2102:3,1 2103:3,2 2110:5,3 2111:4,4 2112:2,1 2113:3,4 3022:5,5 3111:4,3 3113:3,5 3121:1,2 3122:2,5 3123:2,3 3131:1,3 3132:5,1 3200:1,5
02100:6,1 02110:5,4 02111:1,2 02112:4,1 02113:4,5 02121:5,2 02122:4,4 02303:4,2 02310:1,1 10011:5,3 10022:6,4 10023:6,2 10030:5,1 10032:2,4 10033:2,6 10123:6,3 10131:3,3 10321:1,3 10330:3,4 30200:1,5 30202:5,6 31100:4,6 31101:6,5 31102:3,1 31103:2,3 31200:1,6 31302:3,6 31303:2,2 31333:3,2 32011:6,6 32012:2,5 32020:5,5 32022:2,1 32023:4,3 32030:1,4 32032:3,5
```

Every digit is in range, each pair of parent indices occurs once at its length, the compatibility equations hold, and no word is a prefix of a different word. These finite facts are checked by the attached Lean kernel certificate (also by the executable checker).

After placing codes through length 5, exactly U_5=4^5-(9*4^3+16*4^2+25*4+36)=56 length-five prefixes are unused. Inductively at level t>=6, if U_(t-1)>=(t+1)^2, assign a distinct unused length-(t-1) prefix to each of the (t+1)^2 parent pairs. Since both parents precede i, exactly one final column is needed for compatibility; append it. The resulting words are prefix-free, and U_t=4U_(t-1)-(t+1)^2 >=3(t+1)^2 >=(t+2)^2. The base is 56>=49. This constructs a compatible infinite prefix code, without an unbounded search.

For any further coordinate, a parent a in [i-1] can be encoded in a binary prefix at positions 3,...,i as follows: all zeros for a=1; just position i equal to one for a=2; positions a and i equal to one and the others zero for a>=3. The codes are distinct and ensure the required pair compatibility.

## 3. Endpoint matching

For ell>=2, take each upper element with missing minimum i>=4. Encode its first two parents via the prefix code, and every remaining parent via the separate binary code. Copy its labelling bits after i into the remaining lower colours in each coordinate. This gives an injective map into the lower fibre m=2: distinct i and first parent pairs have prefix-free codes, and extra parents and labels can be recovered. The upper pair in every coordinate lies in one lower block. Call these selected m=2 states.

There is a canonical bijection from the whole lower m=2 fibre to the upper i=3 fibre: use the colour at 3 to choose parent 1 or 2 and copy colours after 3 into label bits. It is compatible. Instead, send the selected states to the corresponding upper i>=4 elements just encoded. Send all other m=2 states by the canonical bijection. The upper i=3 states thus left unused have exactly as many elements as the lower fibres m>=4 combined, since the rank weights are identical. Match those lower fibres arbitrarily to these unused upper i=3 states: vertices 1,2,3 are all in their first block, so every such comparison is compatible.

Finally send the whole lower m=3 fibre bijectively to upper i=2: the pair is always {1,2}, and its label bits at positions 3,...,n encode the binary lower label index and the remaining lower colours. This completes a compatible bijection of the two outer levels.

## 4. Saturated kernel paths

For each matched pair (lower minimum m, upper missing minimum i), split vertices in descending order n,n-1,...,2, omitting m and i. In each coordinate, split a vertex j as a singleton unless j is the target parent a of i; in that case split the pair {j,i} together. The original pair is in one block; until its parent is split the pair stays together, so each move is a valid one-block refinement. At the end the only nonsingleton block is the target pair, and all common minimum sets agree throughout. There are exactly n-3 steps. These paths initially specify only the intermediate kernels. We now assign distinct labels to all paths having the same tuple of intermediate kernels, independently at each level, to obtain genuinely vertex-disjoint paths.

Let s be the number of splits made; intermediate ranks have 1<=s<=n-4. The following three groups have disjoint common minimum sets: m=2 paths contain 2; m=3 paths exclude 2 and contain 3; m>=4 paths exclude both 2 and 3 until their final rank (they target i=3 and split 2 last). Within each group we bound the number of paths at a given tuple of kernels by L(M)^ell.

### Group m=2, before skipping target i

The split vertices are the largest s indices, all singleton, and the kernel tuple still records every unsplit colour. At most 2^(s ell) original lower states can give the same kernel tuple, as the lower labels are fixed. Here L(M)=(n-s-1)^s>=2^s, so there is enough label capacity.

### Group m=2, after skipping target i

Put j=n-s. The common minima are {1,2} union ([j,n] minus {i}), where 3<=j<i. Distinct skipped i give distinct M, also distinct from the previous case. Here

    L(M)=(j-2)^(i-j) * (j-1)^(n-i) >= (j-2)*2^(n-i).

All paths in this group with this M were selected by the prefix code for upper i>=4. For a fixed intermediate kernel in one coordinate, if i is in a newly split block its target parent is uniquely that block minimum. Otherwise its target parent must be one of the j-1 earlier vertices <j in the same old block as i. Both roots 1 and 2 occur, so there are at most j-2 possible parents. The target label bits have 2^(n-i) possibilities. In a tuple, the number of possible upper endpoints, hence paths, is at most ((j-2)*2^(n-i))^ell, within the label capacity. This counting does not assume the first two coordinate codes are independent.

### Group m=3

The path excludes i=2 and splits a suffix starting at j>=4. The kernel records the unsplit colours, and there are at most (2*2^s)^ell possible lower endpoints (including their two label choices per coordinate). Here L(M)=2*(j-2)^s>=2*2^s.

### Group m>=4

All these paths target i=3, with parent 1 or 2. At an intermediate step no vertex 2 or 3 has been split. If the original m is below j=n-s, it is individually distinguished by M={1,m} union [j+1,n], with L(M)=(m-1)*(j-1)^s. At most ((m-1)*2^s)^ell lower endpoints share a kernel tuple, so this is sufficient.

The only remaining possible collision group is M={1} union [j,n], j=n-s>=4, and original m in [j,n]. Every kernel is then fixed: the vertices <j form one block and every vertex >=j is singleton. The total number of paths sharing this kernel tuple is

    sum_(m=j)^n [(m-1)*2^(n-m)]^ell.

The label capacity is [(j-1)^(n-j+1)]^ell. Put a=j-1>=3 and t=n-j. The desired inequality is S_t=sum_(h=0)^t ((a+h)*2^(t-h))^ell <= a^((t+1)*ell). For t=0 equality. By induction S_t=2^ell S_(t-1)+(a+t)^ell <=2^ell a^(t ell)+(a+t)^ell. On division by a^((t+1)ell), the two terms sum to at most (2/3)^2+(4/9)^2=52/81<1: ell>=2, and (a+t)/a^(t+1) <= (a+1)/a^2 <=4/9 for a>=3,t>=1 (the ratio decreases with t, and 9(a+1)<=4a^2). This proves the capacity.

All paths with the same intermediate kernel tuple can therefore be given distinct labelling tuples. Since labels are irrelevant to strict refinement, arbitrary such assignments at each rank preserve all path comparisons. The endpoints were already distinct. The entire two-block rank is joined by vertex-disjoint saturated chains to the entire (n-1)-block rank.

## 5. Strong-Sperner consequences

The ranks with one and n blocks each consist of one element, comparable to all other elements, so extend any one chain at both ends. The decomposition now has one chain of length n, R2-1 chains of length n-2, and all remaining elements at internal block-count ranks 3,...,n-2. For n=4 there is no remainder; for n=5 the remainder is a single middle rank, so taking these as singleton chains gives a symmetric chain decomposition. Smaller orders are immediate. For ell=1 use the source's stronger theorem.

For n>=5 and n-4<=r<=n-2, any r-family meets the constructed chains in at most r elements each. Writing V=|Q|, its cardinality is at most V-2-(n-2-r)*R2. This equals the sum of r central rank sizes, omitting exactly the two singleton ranks and zero, one, or two outer ranks of size R2. That sum is attained by the union of those central ranks. For r=n-1 the extended chain forces omission of at least one element, and the bound V-1 is attained by omitting one endpoint. Thus the largest-rank-sum strong-Sperner equalities hold in this entire range, independently of any rank-unimodality theorem (since the union of any r ranks is an r-family). The case r>=n is tautological.

## 6. Source, checks, remaining frontier

Source: Umesh Shankar, *Multivariate stability of powered triangular recurrences and parametrised Eulerian polynomials*, arXiv:2609.15651v1, 14 September 2026, Definition 1.4 and Conjecture 1, with Theorem E for ell=1. The exact strict order and statement that different labellings with equal kernels are incomparable are reproduced in the figure-text at https://pith.science/paper/2609.15651. Primary abstract is accessible; direct PDF/HTML failed. The dossier's earlier December preprint reports n<=4; scoped search did not identify a prior all-ell n=5 or arbitrary-order outer-chain theorem. External priority and full primary-source version require independent review. This is not a solution of all-order PECKness.

Reproduction: python3 sims/peck_outer68.py. It checks the prefix certificate and its greedy continuation, explicit compatible endpoint bijections, literal simultaneous proper refinement and exact label capacity at every intermediate kernel tuple for n=4..9, ell=2, and n=4..6, ell=3. Chain counts respectively 41,180,745,3016,12113,48516 and 155,1304,10557. The code counts available labels rather than enumerating all labellings; the proof supplies the arbitrary injective label assignment. Lean 4.36.0-rc2: sims/PeckOuter68.lean, six strict supporting declarations (table validity, count, prefix-freeness, covering every pair, unused-prefix count, label-pool square inequality), standard axioms only. No full end-to-end Lean formalization claimed.

The next exact obligation is the central pair at n=6 and the other inner symmetric rank pairs in general. The outer chains solve the highest four nontrivial strong-Sperner inequalities, not arbitrary normalized matching. No original-problem count increment.
