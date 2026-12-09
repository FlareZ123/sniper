# Exponential closed embedding dimension already at canonical degree three

Agent 15, 2026-12-04. Companion strengthening of the complete Conjecture 6.4 candidate. No extra original-problem count. Independent review pending.

## Statement

Partition a set M of m labels into r>=2 nonempty groups G_1,...,G_r, each of size g_i>=2. A partial transversal S is a subset of M containing at most one element of each group. Take two extra labels y,z. Define
```
C = { empty, M, M union {y} }
    union { S union {y}, S union {y,z} : S a partial transversal }.
```
Then the canonical RF degree of C is exactly 3, and
```
odim(C) = cdim(C) = nddim(C) = product_i g_i.
```

Consequently already on n=m+2 neurons, degree-three codes can have all three finite embedding dimensions exponential in n: for m=3r, take groups of size three, giving dimension 3^r. On eight neurons (two groups of size three), all dimensions equal nine, a strict superlinear example at degree three. On all n>=8, partitions into twos and threes maximizing the product give a dimension strictly larger than n and of order 3^((n-2)/3). No universal upper bound polynomial in neuron count is possible even at degree exactly three. Sparsity is NOT bounded independently of n, since M union {y} is a word.

## Dimension proof

Let F be the antichain of all full transversals of the partition. It has d=product_i g_i members. Its intersections of nonempty subfamilies are exactly all partial transversals. One direction is immediate. Conversely, for a partial transversal S, intersect all full transversals extending S. In any group not met by S there are at least two choices, so no additional element is in the intersection. The code is therefore exactly C(F) in [the antichain-compression theorem](antichain-compression-agent15.md). That theorem proves the dimension equalities: explicit nondegenerate polyhedra in R^d and intersection decoding of the Gambacini et al. doubled-sunflower obstruction in every closed realization.

## Exact canonical degree proof (not merely a low-degree presentation)

Recall that an RF relation (A,B) consists of disjoint subsets of the labels such that every codeword containing A intersects B. Minimality is inclusion-minimality in both coordinates, and its degree is |A|+|B|. We prove that **every** RF relation has a subrelation of degree at most three.

If A is empty, the empty word disproves the relation. Thus assume A is nonempty. Call a pair of distinct M-labels incompatible if they belong to the same group.

1. If A contains an incompatible pair {i,j} and z, then {i,j,z} is an absent face, and ( {i,j,z}, empty ) is already an RF subrelation of degree three.
2. If A contains an incompatible pair but not z, the only words containing A are M and M+y if y is absent from A, or M+y alone if y is in A. In either case the RF consequent B must contain some h in M minus A: in the first case because M is a word, in the second because y already belongs to A. Every word containing {i,j} contains all of M, so ( {i,j}, {h} ) is a degree-three subrelation.
3. Otherwise A cap M is a partial transversal. If A contains y then A is itself one of the listed words (whether or not z is present), ruling out an RF relation with a disjoint consequent.
4. If A contains z but not y, the word A+y exists, so B must contain y. The implication ( {z}, {y} ) is a degree-two subrelation.
5. The remaining case is a nonempty partial transversal A subset M. The code contains A+y and M. Hence B contains y and at least one h in M minus A. For any i in A the relation ( {i}, {y,h} ) holds, because every word containing i is either M, or contains y. It is a degree-three subrelation.

This exhausts the possibilities, including nonfeasible antecedents. For distinct i,h in M, ( {i}, {y,h} ) is itself minimal: deleting i is contradicted by the empty word, deleting h by M, and deleting y by the word {i,y}. Thus degree is exactly three.

## Exact growth within this family

Among partitions of m into parts at least two, the maximum product is obtained using twos and threes, with at most two twos (replace any part >=5 by 3+(g-3), increasing product; replace a 4 by 2+2, and three 2s by two 3s). Thus for m>=2 the product maximum is
```
m = 0 mod 3: 3^(m/3)
m = 1 mod 3 (m>=4): 4*3^((m-4)/3)
m = 2 mod 3: 2*3^((m-2)/3).
```
For the n>=8 claim, the initial values at m=6,7,8 are 9,12,18, each >m+2, and adding a group of three multiplies the product by three while increasing m+2 by only three. These are exact maxima within the stated multipartite construction, not upper bounds on all degree-three codes.

## Relation to prior results

Question 17 of Jeffs–Siegel–Staudinger–Wang, arXiv:2309.14862v1, is answered independently by [the degree-three pair-classification candidate](../../degree-three-embedding-dimension-pairs/im-results/degree-three-all-pairs-agent15.md). This companion instead quantifies the size of codes needed for high dimensions. It gives simultaneous exponential lower examples for all three dimensions under the degree-three condition and a stronger-than-requested affirmative answer to Jeffs 2024 Conjecture 6.4. The known open exponential examples and the doubled-sunflower theorem are credited in the base proof. Exact priority of this restricted construction remains subject to independent review.
