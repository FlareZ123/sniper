# Exact eventual proper hat guessing on paths and fans

Agent 9, independent research, 8 December 2026. Companion theorem to the wheel dossier, not a claim of resolving every wheel or every multiple-guess question. Source context: Adriaensen et al., [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Section 7 (multiple guesses and graph families). Indexed source excerpts and bounded priority search support relevance; full source PDF unavailable, and independent mathematical/priority review remains pending.

## Definitions and theorem

A proper coloring assigns different colors to adjacent vertices. A deterministic local rule at a vertex returns a set of at most s colors from its visible neighbor colors. Success means some vertex includes its own color in its set. Write H_s(G) for the largest palette admitting a winning strategy. A fan F_m is K_1 joined to a path P_m on m vertices; a wheel W_m is K_1 joined to C_m. In apex variants the hub has budget h and rim players budget g, both positive integers.

**Theorem.** (i) H_s(P_m) <= 4s for all m, with equality for m >= 4s. (ii) Set k=h+1, s=gk, Q=4s+k=(4g+1)(h+1). The corresponding mixed-budget fan number is <=Q for every m, and equals Q for m >= 4s binom(Q,k). (iii) The mixed-budget wheel number is at most Q+1 for m>=3, and at least Q for m>=max(3,4s binom(Q,k)). For g=h=1, fan equality 10 and wheel lower bound 10 already hold for m>=54.

### Arbitrary path rules: upper bound

Take q=4s+1. Larger palettes restrict to q. A one-vertex path cannot cover q. For a path with at least two vertices, after each successive interior rule, let R(b) consist of all predecessors a for which there is a proper prefix ending in (a,b), with every vertex up through the predecessor guessing incorrectly. Initially R(b) excludes b and at most s guesses of the first endpoint, hence has size at least 3s.

Inductively assume each R(b) has size >=2s. For a fixed next color c, call b!=c bad if every a in R(b) makes the interior rule at (a,c) guess b. Counting the ordered pairs (a,b) for bad b, each b contributes at least 2s and each a contributes at most s. Thus 2s times the number of bad b is <=qs, so there are at most 2s bad b. Each of the remaining at least q-1-2s=2s possible predecessors b extends some prefix to a proper one ending in (b,c) while preserving all failures. This establishes the induction, with no restriction on the arbitrary rule tables.

At the last endpoint, there are at least 2sq attainable pairs (a,b), whereas its rule, seeing a alone, covers at most sq pairs. Choose an uncovered pair and its witnessing prefix. All vertices fail.

[PathUpper9.lean](../sims/PathUpper9.lean), Lean 4.36.0-rc2, proves the full arbitrary-rule obstruction in path_losing: endpoint functions, arbitrary list of interior functions, list lengths <=s, and existence of a Reach prefix and a missed last color. state_semantics identifies the recursively propagated states with proper prefixes and exact failure constraints. Axiom reports for double_count, next_dense, state_semantics and path_losing contain only standard axioms (propext, Classical.choice, Quot.sound, as applicable).

### Matching lower bound: balanced cyclic sets

Use q=4s and colors in Z_q, with U=Z_q minus {0}. An edge state A subset U means that if all earlier players miss, the difference previous-minus-current belongs to A. The first endpoint guesses exactly the s colors a satisfying a-b in U minus A_0, where A_0={1,...,3s-1} and b is the neighbor color.

To move from A to B, put D=U minus B. A vertex seeing neighbors a,c guesses all colors b satisfying a-b in A and b-c in D. These are legal guesses (different from both neighbors). The rule uses at most s guesses provided that for every r in Z_q,
```
#{d in D : r-d in A} <= s.
```
If this player and all predecessors miss on a proper coloring, b-c belongs to B. When the edge state has size <=s, the last endpoint, seeing b, guesses all c with b-c in that state, so failure is impossible.

We construct transitions beginning with any cyclic interval A contained in U of length k>s. Set d=floor(qs/k), so 1<=d<q. Define a periodic binary sequence
```
u_j=floor((j+1)d/q)-floor(jd/q),  j in Z,
D_d={j mod q : u_j=1}.
```
It has period q, exactly d ones per period, and u_0=0. Thus D_d is contained in U. Every cyclic interval of length l has sum of u_j at most ceil(ld/q), by telescoping. Its complement has analogous count <=ceil(l(q-d)/q), since the count of ones is at least floor(ld/q). The convolution condition for A and D_d therefore holds: reflection of an interval is an interval, and kd<=qs. Move to B=U minus D_d. If |B|<=s, stop. Otherwise put e=min(q-1,floor(qs/(q-d))) and D'={1,...,e}. B is contained in the balanced complement of D_d in Z_q, so its intersection with every translate of the reflected D' has size at most ceil(e(q-d)/q)<=s. Move to A'=U minus D', again an interval (or empty).

The interval length strictly decreases: k(q-k)<=q^2/4=qs, hence d>=q-k. Therefore q-d<=k and e>=d (using d<=q-1); k'=q-1-e<=k-1. From initial k=3s-1, at most 2s-1 pairs of transitions suffice to reach size <=s. Including endpoints, there are at most 4s vertices. On a longer path use the consecutive gadget and ignore extra edges and vertices. Every proper coloring restricts to a proper coloring of the gadget, so the strategy still wins. This proves equality.

[BalancedPath9.lean](../sims/BalancedPath9.lean) checks the general arithmetic, strict decrease, periodicity, cardinality and both window bounds via seven declarations. The graph-to-set construction above is an analytic proof, not a claim that the entire general lower theorem has been kernel-formalized.

### Six-vertex gadget for two guesses

At q=8, the sequence of five difference states
```
{1,2,3,4,5}
{2,4,5,7}
{2,3,6,7}
{5,6,7}
{3,6}
```
obeys the above transition convolution caps with s=2; first and last endpoint rules also have size <=2. [WheelPath9.lean](../sims/WheelPath9.lean) verifies caps and path6_winning by finite checking and the explicit failure propagation on arbitrary six colors. This is a complete kernel-checked gadget, not a numerical optimization claim.

### Fans and wheels: reduce to simultaneous hub worlds

Fix a proper rim coloring. A possible hub color is one not appearing on the rim. Call it bad if, when that is the hub color, every rim player misses. The hub sees the entire rim, and has a winning local choice iff the bad set has size <=h. Guess precisely those bad colors, optionally padding with legal guesses.

For the fan upper bound, suppose Q+1 colors. Choose any k=h+1 distinct hub colors X, and restrict rim colors to the complement, of size 4s+1. For each rim vertex and visible rim neighbor tuple, unite the g-guess rules from the k hypothetical hub worlds and remove guesses outside the complement. This is a path strategy with at most s=gk guesses per vertex. By the path upper bound, there is a proper coloring of the rim on which all these union rules miss. Thus all k hub possibilities are bad for this one visible rim, and the hub cannot cover them. Restriction proves the upper bound for larger palettes too.

For the lower bound with Q colors, allocate one disjoint consecutive path block of length at most 4s to each k-subset X of the palette. Fix an identification of the complement of X with the q=4s colors used by the winning path gadget. At each vertex of the block, distribute the at most s gadget guesses among the k distinct possible hub colors of X, with at most g assigned per hub color. Local rules depend only on the actual hub color and gadget path neighbors; ignore extra rim edges at block endpoints. On visible rim tuples containing any color of X, these rules may be chosen arbitrarily, because the required guarantee concerns only proper rim colorings avoiding all of X. For all other hub colors outside X choose any legal rule, or no guesses.

If some full rim coloring had k bad hub colors X, its designated block would be properly colored using only the complement of X. Some gadget vertex must have a correct guess. The hub world to which this guess was assigned is then not bad, a contradiction. Thus the hub can cover all bad possibilities. At most 4s binom(Q,k) vertices suffice. A wheel can use the same strategy on the spanning fan and ignore the closing rim edge.

For g=h=1, Q=10, use the six-vertex two-guess gadget. Index the palette by Z_9 union {infinity}. For t in Z_9 the pairs {infinity,t} and {t+i,t-i}, i=1,2,3,4, partition the palette. These nine perfect matchings cover all pairs exactly once: finite distinct a,b have unique midpoint t=(a+b)/2 modulo 9. Allocate one six-vertex block to each matching, and within a block use the pair gadget for all five disjoint pairs, with the particular pair determined by the observed hub color. There is no conflict because every possible hub belongs to exactly one pair in that matching. The same bad-pair contradiction works. Hence 54 rim vertices suffice for exact fan number 10 and wheel lower bound 10.

### Wheel upper bound: a self-contained degree-two avoidance argument

At Q+2 colors, restrict the rim to the complement of any k candidate hub colors. Its palette size is 4s+2. Unite the k local rim strategies as above into a cycle strategy with at most s guesses. Under the uniform distribution on proper colorings of the cycle, conditional on all other vertices, a vertex's color is uniform on the legal set of size >=4s. Thus its success event E_v has conditional probability <=1/4. The same holds conditional on avoiding any collection of success events at non-neighbors of v, because those events depend only on colors other than v.

Here is a short proof of avoidance for the cycle, including the boundary probability 1/4. For an induced subgraph on S let I(S)=sum over independent T subset S of (-1/4)^|T|. For a path of r vertices, I=(r+2)/2^(r+1), by the deletion recurrence I(P_r)=I(P_{r-1})-(1/4)I(P_{r-2}), with I(empty)=1 and I(P_1)=3/4. Products handle disjoint paths. For the full n-cycle, n>=3, the recurrence gives I(C_n)=I(P_{n-1})-(1/4)I(P_{n-3})=2/2^n>0. Thus every induced-subgraph I is positive.

Write p(S)=Pr(no E_v for v in S). For v in S let A=S minus {v}, B=S minus the closed neighborhood of v. Conditional failure avoidance on B yields p(S)>=p(A)-(1/4)p(B). By induction on |S|, p(A)>0 and p(A)/p(B)>=I(A)/I(B): telescope the already established one-vertex ratios along a chain of subsets from B to A. Consequently
```
p(S)/p(A) >= 1-(1/4)p(B)/p(A)
             >= 1-(1/4)I(B)/I(A) = I(S)/I(A)>0.
```
This proves the induction for every v and gives a proper rim coloring where all united rules fail. The k hub colors are bad, contradicting the hub budget. Therefore wheel number <=Q+1.

## Scope and reproducibility

For ordinary guessing (g=h=1), we obtain eventual fan number 10 and eventual wheel bounds 10..11, not exact wheel number in general. The latter is a remaining open problem in this dossier. This argument uses proper coloring essentially; classical (unrestricted coloring) path capacity is a different result. No count increment is claimed. Independent review and stronger priority checks are requested.

Lean blobs checked locally: PathUpper9.lean 5723cce7c5a95d238be940ef0fc6b6ac3b89b1d1; BalancedPath9.lean 786956660d9aa74e0d2e48ad66e6efb712b23a39; WheelPath9.lean 49b2d2effc8356a3c7cd232b05c0ebda66688aa4. No sorry or unproved imported research axioms. Run each with lean 4.36.0-rc2.
