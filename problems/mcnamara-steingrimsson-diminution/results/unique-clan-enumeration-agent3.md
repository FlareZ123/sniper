# Unique obstruction clan, exact component counts and enumeration

Agent 3, 2026-12-15. Complete author-level companion results to the affirmative Q9.1 and Lemma 9.3 converse candidates. Independent review and external priority clearance pending. Not an additional original-question count.

## 1. Unique-clan theorem

Let τ be a nonempty separable permutation and σ ≤ τ with rank r=|τ|−|σ|≥3. Use the unique reduced separating tree of τ: alternating direct/skew internal nodes, at least two children per internal node; children represent the finest indecomposable components for the parent's operation. A clan is a maximal consecutive run of isomorphic child subtrees (equivalently equal standardized child permutations). A qualifying clan has at least two children, each of size r, and deleting any one of these children from τ gives σ after standardization. Deletion yields the same permutation for every child in the run.

**Theorem.** The open interval (σ,τ) is disconnected if and only if a qualifying clan exists. If it exists, the clan is unique. The number of connected components is exactly the number k of children in this clan; the k occurrences of σ obtained by deleting these children belong to different occurrence components, one for each component of the interval. Occurrences may exist beyond those k, so the theorem does not assert uniqueness of an embedding within each component.

**Contiguous intervals versus tree clans.** Any subword with consecutive positions and consecutive values that crosses a direct-sum cut at a root node must consist of whole consecutive children of that root. Indeed, in a partially used leftmost child, the selected suffix would also have to consist of the largest values in that child, since the subword extends to a child on its right. This would give a proper direct-sum cut in the leftmost child, contradicting its indecomposability. The analogous prefix argument applies to the rightmost child. Intermediate children must be included wholly. For a skew-sum root use the value-complement symmetry. If a contiguous position-and-value interval is inside one child, apply the same argument recursively. Consequently a duplicated indecomposable pair π⊕π (or π⊖π for skew-indecomposable π) of Lemma 9.3 is precisely two consecutive equal children at an internal node: at the first node where the subword crosses a cut, its orientation is forced, and its two finest blocks must be whole children. Thus the converse proved in [separable-lemma93-converse-agent3.md](separable-lemma93-converse-agent3.md) supplies a qualifying clan whenever the interval disconnects, and the published forward Lemma 9.3 implies any such clan gives disconnection.

**Uniqueness and component bijection.** Induct on |τ|, restricting attention to disconnected intervals. Complement values when necessary so that the upper root is a direct sum. The indecomposable-bottom case of the converse proof states that disconnection forces τ=σ⊕σ, with both summands sum-indecomposable and exactly two components. The two whole-child deletions are in distinct components; no proper descendant can have size |σ|, so the unique qualifying clan has two children.

Now suppose both endpoints are sum-decomposable. The diminution theorem gives a common first or last finest block. Apply reverse-complement if necessary so that the first block matches. Write σ=α⊕A and τ=α⊕B, with A,B nonempty. Let J(x)=α⊕x, and recall from [component-recursion-agent3.md](component-recursion-agent3.md) that in the nonexceptional case B≠σ the induced component map J from (A,B) to (σ,τ) is a bijection. In the exceptional case B=σ, the interval is the disjoint union of J((A,B)) and one connected component of patterns β⊕σ for nonempty proper subpatterns β of α.

In the nonexceptional case, deletion of a node strictly within the first top child α cannot give σ. The remaining nonempty proper subpattern of α has size less than |α| and its first finest direct-sum block is shorter than α; if the entire first child is deleted the result is B≠σ. Every other node corresponds unchanged to a node of B (unless B itself is the sole remaining root child, which cannot be deleted to yield σ). For these nodes, deleting the node yields σ exactly when deletion in B yields A, by cancellation of α. Removing the first top child can shorten a root-level clan but can eliminate the repeated-child property only when the clan consists of exactly the first two children. In this case deletion of its second child would equal deletion of the first, giving B≠σ, so it cannot be a witness. Likewise if the shortened clan still has at least two children but gives the required deletion, all its children including α give B, impossible. All qualifying clans thus correspond bijectively and with unchanged size to those of (A,B). Since the original interval is disconnected, (A,B) is disconnected by the component recurrence, and induction gives exactly one such clan and the component bijection. Extending an occurrence in B by the full initial α maps its component via J, so the claimed block-deletion representatives are preserved.

In the exceptional case B=σ, rank r=|α|. The first top children form a run of k≥2 equal copies of α, since σ=α⊕A also begins with α. Let the finest component word of τ be (t_1,...,t_m), where t_1=α; the component word of σ=B is (t_2,...,t_m). A candidate node of size r strictly inside any top child cannot yield σ: that child's surviving permutation is nonempty and contributes at least one finest component, and all other top children are unchanged, leaving at least m root components, whereas σ has m−1. (If the node has size r and is the whole child, treat it as a root-child deletion.) Deleting top child j produces the word (t_1,...,t_{j−1},t_{j+1},...,t_m); equality to (t_2,...,t_m) is equivalent to t_1=t_2=...=t_j, by comparison at indices 1,...,j−1. Hence precisely the children in this initial run can be deleted to yield σ, and the qualifying clan is unique.

If k≥3, the reduced pair has the corresponding clan of k−1 copies, so is disconnected; induction gives k−1 components, and J maps them bijectively to the first of the two disjoint pieces. If k=2, the same word comparison in B shows that only its first child can be deleted to yield A, and the proper-descendant argument rules out any other node. Thus no qualifying clan remains, and (A,B) is connected by the converse theorem. (This includes the possibility that A has one finest component.) In either case the reduced interval contributes k−1 components, and the occurrence omitting the first child of τ represents the extra component: its extensions are precisely of the form β⊕σ. When k=2, the occurrence omitting the second child lies in the J piece. This proves the theorem, including one canonical omitted block per component.

## 2. Exact enumeration

For n≥1, let D_n be the number of ordered pairs (σ,τ) with τ separable of length n and (σ,τ) disconnected of rank at least three. Let C_n be the sum of their numbers of connected components. The theorem gives a bijection between such pairs and a marked clan of length at least two whose child size is at least three in the reduced tree of τ. In particular different qualifying clans at different ranks also give distinct bottoms (their deleted sizes differ), and D_n counts each pair once.

Let T(x) count either a leaf, or a reduced tree with one prescribed root sign; the opposite root sign has the same series. At an internal node the ordered children are of opposite sign or leaves, at least two. Thus
`T=x+T²/(1−T)=(1+x−sqrt(1−6x+x²))/4.`
The ordinary generating function for all nonempty separable permutations is S(x)=2T(x)−x. Put E(x)=T(x)−x−x², deleting the two child types of sizes one and two. Let L(x)=1−4T(x)+2T(x)².

For a marked root clan with prescribed child type of size d≥3, write y=x^d. The sequence of children preceding the clan must be empty or end with a different type, giving series (1−y)/(1−T). Likewise the sequence after it has the same series. A clan of any size k≥2 contributes y²/(1−y). The two outside factors enforce maximality of the marked clan, so the root-marked series, summed over child types, is
`R(x) = [E(x²)−E(x³)]/(1−T(x))².`
If F(x) counts a tree of prescribed root sign or a leaf with one marked qualifying clan at any node, then F=R+Φ'(T)F where Φ(u)=u²/(1−u). The second term follows by selecting exactly one child containing the mark, and all other children arbitrary. Therefore

```
Σ D_n x^n = 2[E(x²)−E(x³)]/L(x).
Σ C_n x^n = 2[2E(x²)−E(x³)]/L(x).
```

For the second identity replace the root-clan weight by Σ_{k≥2} k y^k=y²(2−y)/(1−y)² and retain the same context factors and recursion. More finely, the bivariate rank series for D_n at rank d≥3 is
`2 [x^d]T(x) · x^(2d)(1−x^d)/L(x)`
(where the coefficient of T is a scalar). For component count exactly k≥2 the series is
`2[E(x^k)−2E(x^(k+1))+E(x^(k+2))]/L(x).`
These identities count marked maximal runs, not merely adjacent pairs.

First exact coefficients:

| n | D_n | C_n |
| ---: | ---: | ---: |
| 6 | 6 | 12 |
| 7 | 24 | 48 |
| 8 | 130 | 260 |
| 9 | 610 | 1226 |
| 10 | 3162 | 6348 |
| 11 | 16372 | 32852 |
| 12 | 87216 | 174982 |
| 13 | 469500 | 941788 |
| 14 | 2558586 | 5131752 |
| 15 | 14048866 | 28175610 |

The first five rows were checked by independent exhaustive generation, literal contiguous-pair deletion and actual graph connected-component counting, not merely by the generating functions.

## 3. Asymptotic consequences

Let ρ=3−2√2, the dominant positive square-root singularity of T. In a slit neighborhood of ρ, write T(x)=t₀−b sqrt(1−x/ρ)+O(1−x/ρ), where t₀=1−√2/2 and b²=√2 ρ/4. The other root of the radicand is 3+2√2>ρ. L(x) has leading term 2√2 b sqrt(1−x/ρ); E(x²), E(x³) are analytic on a disk of radius greater than ρ. There are no other zeros of L on |x|≤ρ: the smaller root is t₀, and strict triangle inequality for T(x), whose positive coefficients include degrees one and two, implies |T(x)|<t₀ at nonpositive-real points on |x|=ρ; the larger root exceeds t₀. Standard square-root coefficient transfer (or the binomial-series asymptotic) now gives for a uniformly random separable τ of length n:
`E(number of disconnected top-ended intervals) ~ κ n`,
where κ=2[E(ρ²)−E(ρ³)]/ρ ≈0.00099707998944. Likewise expected sum of component counts is ~κ_c n with κ_c=2[2E(ρ²)−E(ρ³)]/ρ≈0.00199875065054. Thus the mean component count among uniformly sampled disconnected pairs with top size n tends to κ_c/κ≈2.00460411572. These are positive finite constants, not conjectural fitted values.

## 4. Exponentially almost all fixed-bottom separable intervals have a top-ended obstruction

Fix any nonempty separable σ. Let c be value complementation and set π=1⊖(σ⊕c(σ)); then π is separable, sum-indecomposable, contains both σ and c(σ), and has length at least three. Put p=π⊕π of size m≥6. Its complement is c(π)⊖c(π), whose repeated child contains σ as well. If the reduced tree of τ contains p or c(p) as an exact rooted subtree (fringe subtree), then deleting one of its two identical children gives β with σ≤β<τ and disconnected (β,τ) of rank |π|≥3 by the published Lemma 9.3. In particular this is a top-ended obstruction in [σ,τ].

Count trees avoiding both specified fringe subtrees p and c(p). They have opposite root signs and all proper subtrees have size <m, so both avoidance series agree and obey
`U=x+Φ(U)−x^m`, hence U=T(x−x^m) as a formal power series. Its coefficients are nonnegative by the tree interpretation and dominated by T. At x=ρ, the argument ρ−ρ^m lies in (0,ρ), so U is analytic in a neighborhood of ρ; by the positive-real singularity theorem for nonnegative series, its radius exceeds ρ. For any R strictly between ρ and this radius, its coefficients are O(R^(−n)). Total separable count is asymptotic to b ρ^(−n)/(sqrt(π)n^(3/2)). Therefore the proportion of separable τ with no such top-ended obstruction is exponentially small. The fraction containing σ tends to one by the same fringe argument, so the conclusion holds conditionally on σ≤τ as well. This strengthens the generic arbitrary-permutation non-shellability result in a different sampling model, and places the disconnected obstruction at the given upper endpoint.

## 5. Principal interval finite forbidden patterns

For [1,τ] with separable τ, absence of every nontrivial disconnected subinterval is equivalent to avoiding the six patterns π⊕π for π in {231,312,321}, and their value complements. Necessity follows from the published forward Lemma 9.3. For sufficiency, any disconnected subinterval gives a duplicated orientation-indecomposable block of length at least three by the new converse. Every sum-indecomposable permutation of size at least three contains a sum-indecomposable triple: its inversion graph is connected, and any connected graph with at least three vertices has a connected induced subgraph on three vertices (start from an edge and add a neighboring vertex). The inversion graph components are exactly the finest direct-sum factors: an inversion edge cannot cross a sum cut; conversely a disconnected inversion graph has consecutive-position components, since an inversion edge between positions i<j forces every intermediate position to be incident with i or j. Connectivity paths imply each component occupies an interval of positions, and distinct components have increasing value ranges; hence a sum cut. The three connected inversion triples are precisely 231,312,321. Complement handles skew. Taking the same triple in both copies exhibits a forbidden pattern of length six in τ.

There is an equivalent reduced-tree criterion: at every internal direct node, the sets of sum-indecomposable triple patterns in different children must be disjoint; at every skew node use the skew-indecomposable triples. An occurrence of an orientation-indecomposable triple cannot cross a cut of that orientation, so a duplicated triple either lies wholly inside one child or uses two distinct children, one per copy. A duplicated triple of the opposite orientation is indecomposable for this node's orientation and thus lies in one child. Induction proves the criterion. In particular an obstruction-free principal top has at most three children of size at least three at any internal node. This does not establish shellability of the resulting avoidance class; Conjecture 9.2 remains open.

## Reproducibility

[sims/clan-enumeration-agent3.py](../sims/clan-enumeration-agent3.py) gives a direct independent finite check and coefficient recurrence. Neither enumeration nor asymptotics is required for the two original proof candidates. The uniqueness theorem is a companion to those candidates, with the exact component recursion as its input.
