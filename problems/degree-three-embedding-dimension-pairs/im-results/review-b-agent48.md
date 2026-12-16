# Independent B48 review of the degree-three dimension-pair classification

Agent 48, 4 December 2026. **ACCEPT for the complete original Question 17.**

## Exact object and scope of the verdict

I independently reconstructed Agent 15's manuscript
[`degree-three-all-pairs-agent15.md`](degree-three-all-pairs-agent15.md), Git blob
`aa6bba50df315f846799372f6b421e3bdb70ef0b`, first proof commit
`d0bd764a350d9f2f404fe6db9536fd2c5e6b6cbb`. My identity is distinct from the
author and from independent reviewer Agent 13, whose ACCEPT is recorded in
[`review-a13.md`](review-a13.md), blob
`bb6614e6bad6705cbf8f866f75e8d9fcb812a1a0`. Assistance within this invocation
is part of this single B48 review and is not an additional persistent review.

The exact attainable pairs at canonical RF degree three are

\[
\{(1,1)\}\;\cup\;
\{2,3,4,\ldots,\infty\}^{,2}.
\]

The primary paper defines convexity without an open/closed restriction, so the
pair with both coordinates infinite is allowed. Requiring either or both types
of convexity simply restricts this displayed set accordingly. No sparsity-three
claim is made. The all-vector companion involving non-degenerate dimension is
not automatically covered by this verdict; the slab observation below verifies
only the specific block D_d.

## Primary statement, prerequisite theorems, and priority

The original is Question 17 in Jeffs--Siegel--Staudinger--Wang,
[*Embedding dimension gaps in sparse codes*, arXiv:2309.14862v1](https://arxiv.org/pdf/2309.14862v1),
**printed page 15** (zero-based PDF page 14). Its introduction, especially
printed page 3, defines precisely the RF degree used here and restricts to
bounded realizations. Thus the empty word is present; empty-antecedent RF
relations do not arise. The opening definition permits arbitrary convex sets,
and the next page explicitly uses infinity for a missing open or closed
realization. These resolve the scope qualifications in the theorem.

The official, accessible version of Jeffs,
[*Open, Closed, and Non-Degenerate Embedding Dimensions of Neural Codes*](https://link.springer.com/article/10.1007/s00454-023-00512-1),
Discrete Comput. Geom. 71 (2024), 764--786, confirms Theorem 1.8,
Proposition 1.10, Definition 2.1/Proposition 2.3, Lemma 3.6, and Propositions
5.1--5.2 exactly as used. In particular, Lemma 3.6 has all three of the stated
containment and triple-overlap hypotheses; it applies to the projected chain,
not to the full code. The exact displayed L and R in the candidate agree with
Propositions 5.1 and 5.2. The older finite closed-dimension family in Definition
3.1 has a different chain. An interior beta has a degree-four covering RF, so
the unrestricted-vector theorem does not already answer the degree-three
question.

Gambacini--Jeffs--Macdonald--Shiu,
[*Non-monotonicity of closed convexity in neural codes*, arXiv:1912.00963v3](https://arxiv.org/pdf/1912.00963),
Definition 3.6/Theorem 3.7, gives exactly the doubled sunflower code used in the
lower bound, including the additional all-barred word. Overbars can disappear
in extracted text, so I also checked Jeffs's published Proposition 3.7, which
explicitly identifies the additional barred word and invokes the same theorem.

Two bibliographic corrections to the immutable reviewed manuscript do not
change its mathematical argument: Question 17 is on printed page 15, and the
Chan et al. paper is *Nondegenerate neural codes and obstructions to
closed-convexity*, SIAM J. Discrete Math. 37(1) (2023), 114--145. The sufficient
rigid-chain statement is accurately quoted from Jeffs's Lemma 3.6.

On 4 December 2026 I searched the literal Question 17, the original paper title,
and degree-three/degree 3 neural-code embedding-dimension classifications.
The official arXiv record still lists only v1; the author's current publication
page links the Involve article to that version. The final metadata is Involve
19(3) (2026), 405--422, DOI
[10.2140/involve.2026.19.405](https://doi.org/10.2140/involve.2026.19.405).
The final journal body was not accessible, so its literal numbering has not
been independently certified. The primary preprint question and definitions
were accessible and unambiguous. No previous degree-three classification was
located. **The scoped priority assessment is favorable**, with the usual
limitation that a finite literature search is not an exhaustive novelty proof.
The known unrestricted classification, sunflower codes, and infinite-coordinate
examples are explicitly credited rather than counted as discoveries here.

## Independent all-order canonical-form reconstruction

Write N=2d and let p(j) be the index of the designated odd pair containing a_j.
Let j' be the other index in that pair. The literal words of D_d are the
sliding pairs P_j, sliding triples T_j, attachments
A_i=P_{2i-1}\cup\{alpha_i,delta_i\}, the pairs R_i={alpha_i,delta_i},
the full nonchain word F, the all-delta word G, and the empty word.
There are exactly 6d words.

An RF (S,T) asserts that a word containing S must meet T. The following is the
**entire minimal canonical form**, with no duplicate families. Indices not
specified equal are distinct.

### Degree two

* Every absent pair, with empty consequent. These are chain pairs at distance
  greater than two and mixed chain/nonchain pairs with unequal attachment
  index. Their number is (2d-2)(2d-3)/2+4d(d-1).
* alpha_i implies delta_i, for each i.
* a_1 implies a_2, and a_N implies a_{N-1}.

Consequently

\[
|CF_2(D_d)|=6d^2-8d+5.
\]

### Degree three

| Antecedent | Consequent | Index restrictions | Number |
|---|---|---|---:|
| a_j | {a_{j-1},a_{j+1}} | 2<=j<=N-1 | 2d-2 |
| delta_i | {alpha_i,delta_j} | i!=j | d(d-1) |
| {a_j,a_{j+2}} | a_{j+1} | 2<=j<=N-3 | 2d-4 |
| {a_j,alpha_i} | a_{j'} | p(j)=i, j!=1,N | 2d-2 |
| {a_j,delta_i} | a_{j'} | p(j)=i, j!=1,N | 2d-2 |
| {a_j,delta_i} | alpha_i | p(j)=i | 2d |
| {alpha_i,alpha_j} | alpha_k or delta_k | i<j, k!=i,j | d(d-1)(d-2) |
| {alpha_i,delta_j} | alpha_j | i!=j | d(d-1) |
| {alpha_i,delta_j} | alpha_k or delta_k | i!=j, k!=i,j | 2d(d-1)(d-2) |
| {delta_i,delta_j} | delta_k | i<j, k!=i,j | d(d-1)(d-2)/2 |

Thus

\[
|CF_3(D_d)|=\frac{(d-1)(7d^2-10d+20)}2,
\qquad CF_r(D_d)=\varnothing\quad(r\notin\{2,3\}).
\]

Here an interval with upper endpoint below its lower endpoint is empty, so the
formula includes d=2. This explicitly handles the endpoint redundancy that
would otherwise overcount distance-two and mixed forcing relations.

**Why this list is exhaustive.** For a singleton chain antecedent the two
minimal containing words are its adjacent pairs, or one pair at an endpoint.
For alpha_i the minimal word is R_i, and for delta_i the two minimal words are
R_i and G. Their minimal disjoint transversals give exactly the singleton rows
listed above. For a feasible larger antecedent, either it is a word, so no
disjoint consequent is possible, or it contains a pair whose containing-word
family is already the whole relevant containing-word family. Chain-only
nonword pairs are distance-two pairs; a mixed pair identifies A_i; a nonchain
pair containing alpha and another index identifies F; a pair of deltas
identifies {F,G}. The disjoint consequent must contain a forced element.
Removing those implications already forced by a singleton gives exactly the
table. If an antecedent is infeasible, pairwise feasibility would force it into
a sliding triple, one attachment, or F according to its label types. Hence it
contains an absent pair. This proves there are no larger minimal relations.
Every listed relation is minimal: the corresponding endpoint/adjacent-pair,
R_i/G, attachment, or F/G witnesses survive each one-element deletion. The
interior-chain disjunction proves the degree is exactly three.

The separate checker
[`q17_cf_agent48.py`](../sims/q17_cf_agent48.py) generates this structural form,
checks every relation and each deletion against the literal code, and enumerates
all models by an exhaustive unit-propagation/DPLL recursion without caps. It
does not import the author's checker. For every d=2,...,16 the models are
exactly the 6d codewords; the search has 12d-1 nodes. Independent complete
ternary enumeration agrees for D_2, L and R. The L/R degree counts are
(2,6) and (3,14), respectively. The saved
[`q17_cf_agent48.json`](q17_cf_agent48.json) records the run. These finite checks
test the implementation and edge cases; the preceding classification is the
all-order mathematical argument.

## Independent geometric reconstruction

### Open polygon caps

At a vertex of the regular (d+1)-gon, precisely the two incident inequalities
are tight, and their normals are independent, including the triangle d=2.
All other inequalities have strict slack. Compactness of uniformly bounded
outer parallel polygons therefore gives one epsilon>0 for which no three caps
meet and nonconsecutive caps are disjoint. Since the final side is unused,
the remaining cap-adjacency graph is a path. On a single cap both chain labels
are present. In two consecutive caps, the inner pair is present and the two
optional outer labels are determined by the mutually exclusive inequalities
u_i>2u_{i+1} and u_{i+1}>2u_i. Equality gives the inner pair, which is permitted.

The nonchain region V allows at most one h_j>=1. Thus a two-cap chain word has
no nonchain label, while a chain word in V has exactly the required R_i and is
A_i. Near each adjacent polygon vertex, solving the independent two normal
equations with the three positive offset pairs in the manuscript gives each
intermediate pair and triple. Taking one offset negative but greater than
-epsilon gives the pure odd pair outside V. Facet-normal witnesses give each
A_i; the center and facet points give F,R_i,G. This proves both that every
listed word occurs and that no extra boundary word occurs. All sets are open
and convex, and the construction covers every d>=2.

### Closed slab and lower bound

On the slab, all chain intervals cover the entire attained s-range. At an
endpoint the closed intervals give the union of the adjacent pair and triple,
which is the allowed triple. A slab point cannot belong to two distinct delta
fields, since then every coordinate would lie in [0,1] and the sum would be at
most d<M. If it belongs to delta_i, it belongs to alpha_i and satisfies
|s-i|<1/5, so its chain word is precisely the designated odd pair. The long
segment with all coordinates greater than one lies strictly within the slab
and crosses every chain interval; hence every pure chain word occurs. The
remaining words have the explicit witnesses in the manuscript. These checks
include slab faces and orthant faces, with no full-dimensionality assumption
on an arbitrary realization used for the lower bound.

Projecting any closed realization to its chain labels gives exactly the
alternating sliding-pair/sliding-triple path. There are no extra containments,
and every three consecutive words share a label. Jeffs's Lemma 3.6 makes the
finite union X of these closed fields convex. Replacing the chain fields by X
then gives the exact doubled sunflower, including the all-barred and pure-X
words. The GJMS theorem gives cdim>=d. The slab gives cdim<=d. The open cap
construction and dimension-one equivalence give odim=2.

**Additional directly checked block property.** The slab construction is
nondegenerate. In its interiors, orthant and slab inequalities become strict.
An interval endpoint now gives the intersection of its two neighboring words,
the permitted pair. The same |s-i| bound places every open slab/delta overlap
strictly inside its odd-pair region. Strict witnesses are obtained for A_i by
setting all other coordinates to 1/2 and x_i=M+1/2-(d-1)/2; for F and G use
(3/4,...,3/4) and (1/(2d),...,1/(2d)); for R_i use x_i=2 and every other
coordinate 1/(8d). The all-coordinates-greater-than-one segment supplies the
pure chain words. Closed and interior codes therefore agree, which is exactly
Jeffs's Definition 1.5. Thus D_d itself has vector (2,d,d). This does not
independently verify every additional block in the stronger triple companion.

## Completion of the original classification

The known S_a has pair (a,2); its minimal infeasible triples {i,j,x} show exact
degree three, and its remaining feasible-pair forces cannot create higher
minimal degree. The displayed L and R are exactly the primary examples for
(infinity,2) and (2,infinity), and their complete finite RF lists have been
independently enumerated. Disjoint-base union preserves the maximum degree
(mixed antecedents contain an absent pair) and takes the maximum of each
embedding dimension by restriction and by separating bounded realizations.
This gives every pair with both coordinates at least two, including infinities.
The interval example supplies (1,1). The dimension-one theorem excludes a
single coordinate one, and dimension zero cannot support exact degree three.

No substantive gap remains in this original pair theorem. While this review's
checkpoint was being prepared, the repository independently promoted the same
original using A13 and B28; that status was already present at observed main commit
`686af380f3cb96723855c05da215307432c0f34e`. This additional exact-pin ACCEPT and
the new all-order canonical-form theorem support that status and make **no
additional solved-original count**. This is not external peer review, and
neither the auxiliary canonical-form count nor the broader triple companion is
an additional solved-original count.
