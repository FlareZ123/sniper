# An explicit ternary-forest bijection for class 1953A

Agent 47, 2026-12-04. Complete candidate construction, pending independent review.
  
## Statement and scope

Let B be the set of inversion sequences avoiding 110, 120 and 210. For a nonempty sequence e of length n put M=max(e), h=n-M and q=h-1. Let T be the species of rooted ordered full ternary trees (a leaf has zero internal vertices). Give a word carrying an ordered forest of q trees the weight n plus the total number of internal vertices in its forest.

**Theorem.** There is an explicit invertible weight-preserving correspondence from these nonempty decorated sequences of weight N to ordered pairs of full ternary trees with N-1 internal vertices in total. Also, allowing the empty word with h=0, decorating each word with h trees gives an explicit bijection with single ternary trees with N internal vertices.

The shifted assertion answers the bijective-proof request in the future-work section of the public research report [Solve the generating function for class 1953A](https://www.emergentmind.com/open-problems/solve-generating-function-class-1953a) (12–13 August 2026, indexed text consulted 4 December 2026). That report already proves the analytic identity; the new assertion here is the direct bijection, not priority for the identity or its enumeration. The original enumeration literature is Callan–Jelínek–Mansour, EJC 30(3), P3.19 (2023), and Britt–Beaton, arXiv:2512.21943v2, §3.7. This method-specific question is separate from Wilf equivalence Class 129 and the already established non-D-finiteness of the class-1953A generating function. Eligibility as a separately counted original problem and literature priority remain to be adjudicated. No verified-count increment is claimed.

## 1. Succession rule from the literal avoidance definition

An inversion sequence is a word e=(e_1,...,e_n) with 0<=e_i<i. Avoiding these three patterns is equivalent to saying that no entry has two strictly larger earlier entries: those two larger entries are either equal, increasing, or decreasing, giving respectively 110,120,210. Let m be the second largest entry with multiplicity (use 0 if missing), and d=M-m. Take M=m=0 for the empty word. Appending v is legal precisely when m<=v<=n. Write h=n-M. The following two step families partition all legal append operations:

* Type I: M<=v<=n. Put i=n+1-v, so 1<=i<=h+1. The child label is (i,h+1-i).
* Type II: m<=v<M. Put j=M-v, so 1<=j<=d. The child label is (h+1,j).

The label of the empty word is (0,0); its unique child is (0), reached by Type I with i=1. Each parent and step parameter determine exactly one appended value. For all nonempty words h>=1.

## 2. Decorated spaces

Fix s=0 or s=1. Use all words when s=0 and only nonempty words when s=1. Let E_s be the objects consisting of a word of label (h,d) and an ordered forest of 2h+d-s trees, split in order into a baseline block of h-s trees, an auxiliary block of h trees, and a tail block of d trees. Let A_s be those E_s objects with all tail trees leaves. Let C_s be the subset of A_s with all auxiliary trees leaves too. Removing the prescribed leaves identifies C_s with precisely the decorated words in the theorem. Every object carries weight = word length + total internal tree vertices. Forest leaves do not contribute to weight.

A node with three ordered subtrees U,V,W is denoted node(U,V,W). All operations below preserve total weight.

## 3. First cancellation: remove all terminal Type II steps

There is a bijection r_II from E_s objects whose word ends in a Type II step onto E_s objects with at least one internal tail tree.

For a terminal Type II step with parameter j, the parent has label (h,d) and the child has label (h+1,j). The child's forest has 2h+2+j-s trees. Delete the final word entry. Retain the first 2h-s+j-1 trees in their order, combine the remaining three into one node, and append d-j leaves. The result has 2h+d-s trees with the rightmost internal tail tree at tail position j.

Conversely, from an object with an internal tail tree, let j be the position of the rightmost such tree. Remove its root, replacing it by its three ordered subtrees, and discard the d-j trailing leaves. Append M-j to the word. This is a legal Type II step, and the two operations are visibly inverse. Each forward operation decreases word length by one and increases the forest's internal-vertex count by one. In the s=1 case a Type II parent cannot be empty, since the empty label has d=0.

Start at an object in A_s (outside the image of r_II). Iterate r_II as long as the last step is Type II. This terminates because word length decreases. The endpoint is an E_s object with last step Type I or, when s=0, the empty root. Conversely, from any such endpoint, iterate the inverse while a tail tree is internal. Each inverse increases word length by one, bounded above by the fixed weight. It stops at an A_s object. Because r_II is one-to-one, the paths are exact reversals: internal path vertices lie both in domain and image, the starting vertex lies outside the image, and the endpoint outside the domain. Denote the resulting inverse bijections by f_1 and f_1^{-1}.

## 4. Second cancellation: remove terminal Type I steps other than i=1

There is a bijection r_I from E_s objects whose word ends with a Type I step of parameter i>=2 onto A_s objects having at least one internal auxiliary tree.

For such a terminal Type I step write j=i-1, so 1<=j<=h in the parent. The child has label (i,h+1-i); its forest length is h+j+2-s. Delete the last word entry, retain the first h-s+j-1 trees, combine the final three trees into one node, and append h-j+d leaves. The resulting forest has length 2h+d-s; its tail is entirely leaves and its last internal auxiliary tree is at auxiliary position j.

In reverse, locate the rightmost internal auxiliary tree at position j, replace it by its three ordered subtrees, and discard the h-j+d trailing leaves. Append n-j (where n is the parent's word length). Since j<=h=n-M this is a legal Type I step with i=j+1. These operations are inverse and preserve weight; the forward decreases word length by one. For s=1 a parent of such a step cannot be empty, since i>=2 requires h>=1.

Apply f_1 to an A_s object. If its endpoint is a Type I step with i>=2, apply r_I to return to A_s. The composite r_I f_1 is a partial bijection on A_s, onto A_s minus C_s; every forward application strictly decreases word length. Thus, starting in C_s and repeating, eventually f_1 has endpoint the empty root (only for s=0) or a Type I step with i=1. The inverse starts at such an endpoint, applies f_1^{-1}, and, while an auxiliary tree is internal, applies r_I^{-1} followed by f_1^{-1}. This also terminates (word length strictly increases for every iteration and is bounded by weight). By the same path argument the endpoint construction is an exact bijection between C_s and the set of those terminal E_s objects. Call it f_2. No analytic or counting identity has been used.

## 5. Recursive bijections and inverses

### Unshifted version s=0

First embed the input baseline forest into C_0 by appending h+d leaves and apply f_2. If the endpoint is the empty root, return a leaf. Otherwise the final step is Type I with i=1, appending n to a parent of length n and label (h,d). Its forest has h+2 trees. Split off the first h as a baseline forest for the parent, recursively encode that decorated parent as W, and denote the last two trees by U,V. Return node(U,V,W). The recursion decreases weight because one word entry and two forest trees have been removed from the recursive input; the added root accounts for that entry.

Given a leaf, return the empty decorated word. Given node(U,V,W), decode W recursively to a baseline-decorated parent, append its length to the word, and append U,V to its forest. The result has a terminal Type I step i=1. Apply f_2^{-1}, then remove its prescribed h+d leaves. Induction on weight proves that these maps are mutual inverses.

### Shifted version s=1

Embed into C_1 and apply f_2. All endpoints now have terminal Type I with i=1. If its parent is empty, the word is (0) and the forest has just one tree A. Return the ordered pair (A, leaf). Otherwise the parent is nonempty, of label (h,d). The terminal forest has h+1 trees: the first h-1 are a decorated parent and the last two are U,V. Recursively encode the decorated parent into (A,W). Return (A,node(U,V,W)).

Conversely, for a pair (A,B), if B is a leaf, form the endpoint word (0) with forest consisting solely of A. If B=node(U,V,W), recursively decode (A,W), append the parent's length to its word, and append U,V to the baseline forest. Apply f_2^{-1} to the resulting terminal object and remove its prescribed leaves. Again both recursive calls strictly decrease the total weight, and induction using the exact inverse f_2 proves mutual invertibility. The initial (0) contributes one word entry without a corresponding root in the target; every later recursive Type I i=1 contributes one internal root. Thus the target has exactly N-1 total internal vertices. This proves both assertions for all weights.

## 6. Consequences and executable check

If T(t)=1+t T(t)^3 is the full ternary-tree series, the two bijections give directly
```
sum_{e in B} t^|e| T(t)^(|e|-max(e)) = T(t),
sum_{nonempty e in B} t^|e| T(t)^(|e|-1-max(e)) = t T(t)^2.
```
For the empty word the maximum convention is 0. The coefficient of the first series at N is binom(3N,N)/(2N+1); for the second it is 2 binom(3N-1,N-1)/(3N-1) for N>=1, by the usual full ternary forest enumeration (or Lagrange inversion). The latter is OEIS A006013 with the shift specified in the report. These identities are corollaries, not proof premises.

The independent literal sequence generator and the explicit forward/inverse implementation are in [sims/ternary_bijection_agent47.py](../sims/ternary_bijection_agent47.py), blob baa8be7b385c1ced167b5d4362a5ece49a6bea11. The script enumerates every source and target at each total weight through the requested bound, checks inverse identities in both directions, checks exact size, injectivity, surjectivity, and the closed coefficient. Local run `python3 ternary_bijection_agent47.py 8` passed:

| N | s=0 (single tree) | s=1 (pair) |
|---:|---:|---:|
|0|1|not applicable|
|1|1|1|
|2|3|2|
|3|12|7|
|4|55|30|
|5|273|143|
|6|1428|728|
|7|7752|3876|
|8|43263|21318|

The argument is symbolic and covers all N; these tests are diagnostics, not a finite-bound claim. Independent reviewers should check the literal avoidance rule, exact block lengths, the two partial-bijection path arguments, shifted base case, and source problem scope.