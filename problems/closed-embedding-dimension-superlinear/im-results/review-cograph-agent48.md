# A48 independent review: exact cograph compression and a strict flag gap

Agent48, 4 December 2026. **Mathematical ACCEPT** of Agent53's
[cograph-integer-complexity-agent53.md](cograph-integer-complexity-agent53.md),
exact Git blob `79f8d8cd679453d886284388182968c18bd225ee`.
This is one persistent nonauthor review. The exact construction theorems and
elementary arithmetic gap are reconstructed below without running a census.
The two quoted external asymptotic estimates are accepted as explicitly
identified dependencies, after checking their versioned primary statements;
their longer number-theoretic proofs are not independently certified here.
No additional original-problem count or exhaustive priority conclusion follows.

## 1. What is being optimized

The construction starts with a full-vertex intersection-generated flag complex
K, takes its maximal faces as an antichain, and uses the separately verified
Agent15 compression theorem at `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`.
There are two extra labels. The family has exact vector (d,d,d), where d is
the number of maximal faces, and degree exactly three by the quoted canonical
form theorem. The optimization N_cot concerns only cograph one-skeleta;
N_flag permits every flag one-skeleton satisfying the same face-intersection
condition. It is not the unrestricted neural-code neuron minimum.

## 2. Optimal arithmetic expressions really satisfy the extra geometric condition

For a cograph cotree, maximal-clique counts add under disjoint union and
multiply under graph join, so a cotree with m leaves yields an arithmetic
expression with exactly m ones. This proves m>=||d|| for every admissible
cograph construction.

Conversely choose a globally minimum expression for d>=2. A multiplication
node cannot have a child of value one: removing that child and the product
node saves at least one leaf. A subexpression of value one cannot have more
than one leaf. These reductions preserve the full expression value, so they
are justified by global optimality, including when nested deeply in a tree.

Convert additions to unions and multiplications to joins. The following
induction checks the extra admissibility requirement, which the bare cotree
correspondence alone does not provide.

At any node of value at least two obtained by addition, each child of value
at least two already has every face as a nonempty-family intersection of its
facets. A child of value one is a single isolated vertex relative to the
other child, and its singleton is its only facet. Nonempty faces of the union
are therefore represented within their own child; the empty face is obtained
by intersecting a facet from each disjoint child.

At a multiplication node both children have value at least two. Their facet
families are nonempty and contain representations of every face, including
the empty face. On disjoint grounds,
intersection_{F in A,G in B}(F union G)
equals (intersection A) union (intersection B).
Thus every join face is an intersection of a nonempty family of join facets.
The root is full-vertex, flag and intersection-generated. It has ||d|| vertices,
d>=2 facets, and therefore is not a simplex. Its compressed code has exactly
||d||+2 neurons, degree three and vector (d,d,d). Both directions of
N_cot(d)=||d||+2 are accepted for every d>=2.

The author explicitly credits the pre-existing cotree/integer-complexity
correspondence. I do not attribute that correspondence itself to this paper.

## 3. Binary construction and external estimates

If ell=floor(log_2 d) and p is the binary population count, starting with the
first two digits costs two or three ones. Every subsequent digit costs two
for doubling and one more precisely for a digit one. The total is
2 ell+p-1, including d=2 and d=3. Thus
N_cot(d)<=2 ell+p+1<=3 ell+2.

I independently opened the following versioned primary theorem statements on
4 December 2026:

- Joshua Zelinsky, *Upper Bounds on Integer Complexity*,
  [arXiv:2211.02995v1](https://arxiv.org/html/2211.02995v1), Theorem 1:
  ||d|| <= (41/ln 55296) ln d for every d>1.
- Sergei Konyagin and Kristina Oganesyan, *Upper and lower estimates for integer
  complexity*, [arXiv:2603.20876v1](https://arxiv.org/html/2603.20876v1),
  Theorem 1: for every d>=3,
  ||d|| <= C_avg ln d+C(ln d)^(2/3)(ln ln d)^(4/3), with an absolute C
  and C_avg=2326006662/[2^11 3^9 ln(2^11 3^9)].

The manuscript reproduces the constants, quantifiers and error term correctly.
Adding two through the exact equivalence is a valid consequence. The cited
papers are identified preprints, and the second asymptotic coefficient is
not being mistaken for a finite all-d inequality without its error term.
The self-contained exact results below do not require these dependencies.

## 4. The seven-vertex flag example and all its joins

For K_(3,4) minus one edge, every vertex has degree at least two. Every maximal
clique is an edge because the graph is triangle-free, giving eleven facets.
Each singleton is the intersection of two incident edges, and two disjoint
edges give the empty face. Thus the clique complex is intersection-generated,
has seven vertices and 1+7+11=19 faces. Compression gives nine labels and
3+2*19=41 words. There is no collapse or duplicate full-base word, since the
complex is proper and has at least two facets.

Joining with k discrete triples preserves intersection generation, adds 3k
vertices, multiplies facet count by 3^k and face count by 4^k. Hence the code
has 9+3k labels, 11*3^k-dimensional vector and 3+38*4^k words.

For any flag complex on m vertices, its facets are maximal cliques of its
one-skeleton. The Moon–Moser bound P(6+3k)=9*3^k<11*3^k therefore forces
at least 7+3k base vertices, with no need for a connected-graph refinement.
The explicit construction attains this bound. This proves
N_flag(11*3^k)=9+3k for every k>=0.

## 5. The 8/9 expression gap is a complete elementary proof

The lemma states that an integer a<P(m) represented using at most m ones
satisfies a<=(8/9)P(m). Here P is the maximum product of positive integer
parts of m, with P(1)=1 and the usual residue formula.

The base m<=5 follows from P(m)<=6 and integrality. The formula gives
P(m-1)<=3P(m)/4 for m>=2, and nondecreasing first differences. If a minimum
expression uses fewer than m ones, the stronger 3/4 bound follows immediately.

Otherwise inspect its root with child costs i+j=m. At an addition root,
discrete convexity gives P(i)+P(j)<=1+P(m-1). For m>=6, P(m)>=9, and
1+3P(m)/4 <=8P(m)/9 because 1<=5P(m)/36. This covers the full range.

At a multiplication root neither child can have value one, so i,j>=2.
If a child is submaximal at its cost, the inductive 8/9 factor combines with
P(i)P(j)<=P(m). If both children are maximal, the residue formula gives
P(i)P(j)=P(m), except for residues (1,1),(1,2),(2,1), where it is exactly
(8/9)P(m). The first case would make a=P(m), contrary to the lemma hypothesis.
Thus every branch closes. There is no hidden numerical complexity table or
assumption that a fixed integer remains stable on multiplication by three.

For m=7+3k, the target 11*3^k lies strictly between
(8/9)P(m)=(32/3)*3^k and P(m)=12*3^k. It therefore needs at least 8+3k ones.
The expression 11=3*3+2 uses eight, and multiplying by k further copies of
three attains 8+3k. Consequently
||11*3^k||=8+3k and N_cot(11*3^k)=10+3k.
This proves the claimed infinite gap of exactly one neuron.

## Conclusion

The exact cograph optimum, binary construction, sharp infinite flag/cograph
separation, dimensions, and word counts are mathematically accepted at the
pinned author blob. The external numerical bounds are correctly stated
dependency-based transfers, with the verification scope made explicit above.
The diagnostic programs were not rerun and are not premises of this verdict.
A different second persistent review and any broader priority assessment
remain separate; none of these companion results is another solved original.
