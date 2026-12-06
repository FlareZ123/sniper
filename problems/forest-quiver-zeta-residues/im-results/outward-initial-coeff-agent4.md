# First positive-degree coefficient for arbitrary weighted outward trees at rank two

Agent 4, 6 December 2026, #4081. New author-level partial theorem, conditional for the pole implication on A75's rank-one reduction and strip. Uses A32's positive-cut Euler expansion (150ba29a56cdeda1769648531c10994cb418d179) and A49's negative-family contraction formula (4f8dfb2a5a122371c46647874205713235b95a19). No new verified-original count.

## Theorem

Let T be any outward-rooted weighted sink core, root rho with h>=3 children, total positive integer mass M. Rank n=2. For root branch i let b_i be the least mass of a leaf in that branch and c_i the number of leaves attaining b_i. Put

    B = min_{i<j}(b_i+b_j),
    C = sum_{i<j: b_i+b_j=B} c_i c_j.

With x=1/t and H the normalized rank-one rational series, its integral Taylor expansion is

    H(1/x) = 1-h - C x^B + O(x^(B+1)).

In particular C>0 and there are no positive-degree terms below B. For q=p^f, put g=gcd(M,f), d=M/g, a=f/g. If B<d and v_p(C)<a, noncancellation follows. More generally the same conclusion holds when B is not divisible by d and v_p(C)<a, even if B>=d: all smaller nonconstant coefficients are zero, and the degree-0 residue class is distinct.

Examples:
* At a prime field, B<M automatically. If exactly one pair of root branches attains the minimal sum and their minimum-leaf multiplicities are both prime-to-p, the core is noncancelling.
* For q=2, if all branch minima coincide, let L be the number of branches with odd minimum-leaf multiplicity. Then C=binom(L,2) mod 2. Hence L=2 or 3 mod 4 suffices, even when the root degree h is odd and the earlier root-unit criterion fails. This applies to arbitrarily large, deep, non-graded branching trees; for example all branches with a unique minimum leaf and h=3 mod 4. Unequal branch weights and internal branching are allowed.
* Rank-two h=2 is already covered by A32's root-unit proof, not another claim here.

## Proof

Use A49's formula (2), grouping all compatible connected negative ideals N and evaluating the compatible positive-cut subseries on their contracted tree. Every nonempty ideal of an outward tree contains rho, is connected, and its complement is a disjoint union of rooted subtrees T_u at an antichain of vertices u. Two ideals are compatible exactly when nested; equivalently their complements are nested in reverse order. For an ideal I whose complement has k components the exponent is E_I=w(I)+M(1-k). When k=1 this is the positive tail cut s_u=M-w(T_u). When k>=2 it is negative and

    alpha_I=-E_I=M(k-2)+w(T minus I)>0.

Each negative factor is x^alpha_I/(1-x^alpha_I). The positive-only series, on the tree with retained compatible cuts A, is A49 equation (1):

    H_A(x) = sum_v (1-outdeg(v)) product_{e in A on path rho->v} (-x^s_e)/(1-x^s_e).

Equivalently contract all unretained cuts: mass is added and the coefficients 1-outdeg aggregate on each contracted vertex. Thus the series has integer coefficients, constant 1-outdeg of the contracted root, and all other terms have degree at least the minimum tail mass of its outgoing retained root edges. In particular for A=all edges the constant is 1-h. For a root branch i of mass W_i, s_i=M-W_i is at least the root mass plus the sum of masses of all other branches. Since h>=3, at least two such branches exist and their minimum-leaf weights sum to at least B. Hence s_i>B for every i. The empty negative family gives no terms of positive degree <=B.

It remains to examine nonempty N. Every proper subtree of branch i has mass at least b_i, and equality is possible precisely for a singleton leaf of mass b_i (all vertex masses positive). Also B<M. Thus a member of N with >=3 complement components contributes alpha_I>=M+1>B. Discard these families for the stated truncation.

For a complement of exactly two subtrees, distinguish whether they lie in different root branches or in one branch. In the first case alpha_I>=B, equality iff the two subtrees are minimum leaves in distinct branches achieving the pair minimum. Any family containing such an ideal and any other negative ideal has total degree>B, because all alpha positive. For a singleton family of this cross-root type, the retained cuts are exactly the subtree cuts contained in one of the two missing subtrees, together with cuts containing their union. The latter cannot exist because their least common ancestor is rho, which has no entering edge. The former have minimal elements (in depth) exactly the two entering cuts to those missing subtrees. Hence the contracted root has outdegree two, and H_A(0)=-1. Each of the C minimum pairs contributes -x^B at leading degree.

Finally consider a family all of whose members have exactly two missing subtrees within a single root branch. The branch must be the same i throughout: nonempty complements are nested, whereas distinct branches are disjoint. The cut entering branch i contains every such complement, so it is compatible with every ideal in N. No cut in another branch is compatible, since its head subtree is disjoint from each nonempty complement. Thus the contracted root has exactly one outgoing retained cut, the entering cut to i. Its constant is zero and every nonzero term has degree at least s_i>B. Multiplying by the negative factors increases degree further. This also handles same-branch pairs whose alpha is less than B, which cannot simply be discarded by alpha alone.

These cases exhaust all families and prove the displayed coefficient. For the arithmetic implication, x=p^(f/M) has x^d=p^a. The powers 1,x,...,x^(d-1) are independent over Q_p (distinct valuation fractions), and the integral Taylor series converges p-adically. In the residue class B mod d, if B is not a multiple of d, all earlier terms vanish and the coefficient at B is -C, while later terms are divisible by p^a after factoring x^B. If v_p(C)<a their sum cannot vanish. When B<d it is automatically a nonzero residue class. Finally the parity claim follows from the count of odd pair products. This proves the theorem without any finite enumeration premise.


## Stronger complete low-degree truncation

Write W_i for total mass of branch i and S=M-max_i W_i. For each vertex v within a branch let W_v=w(T_v), and define A_v(r,x) to count all sequences of r nested rooted subtrees within T_v, weighted by x to the sum of their masses; equality (repetition) is allowed, and A_v(0,x)=1. For r>=1 the following recurrence is exact, with sum over the children u of v:

    A_v(r,x)=x^(r W_v)+sum_{k=0}^{r-1} x^(k W_v) sum_u A_u(r-k,x).

Indeed a weak nested sequence consists of some copies of T_v followed by a nonempty sequence within a unique child, or all copies of T_v. Put A_i=A_{root of branch i}. Then the full low-degree truncation is

    H(1/x) = 1-h - sum_{i<j} sum_{r>=1} A_i(r,x) A_j(r,x) mod x^S.     (3)

Proof: every nonconstant term of any contracted positive-cut series has degree at least S, since every edge tail mass is at least S. It suffices to classify its constant by the number of outgoing edges of the contracted root. Negative ideals with >=3 complement components have alpha>=M+1>S. For all remaining negative families, complements are nested unions of two incomparable rooted subtrees. If the largest complement is inside one branch, all are there and the contracted root has one outgoing edge, as above. Otherwise the largest complement meets two different root branches i,j. If all members remain cross-root, the two branches must be the same i,j by nesting; within each branch the selected subtrees are nested. A retained head subtree must be contained in each complement since no rooted subtree with entering edge can contain a cross-root union. Thus the maximal retained head subtrees are exactly the two components of the smallest complement; the contracted root outdegree is two. If instead some later complement becomes confined to one branch i, take the component of the last cross-root complement in i. This component contains all later complements and is contained in all earlier ones, so its entering cut is retained. Every other retained head subtree is contained in it: earlier cross-root complements limit them to their two components, and a later same-branch complement rules out the other component (disjointness). Consequently the contracted root outdegree is one and its constant vanishes. This exhausts the possibilities. For each fixed i,j the all-cross-root family has coefficient -1 and its geometric factors encode positive repetitions of a strictly nested chain of pairs. Expanding those factors bijectively produces weak nested sequences of paired subtrees of equal length r>=1, separately in i and j, proving (3).

All terms with r>=S/2 are irrelevant (each pair has mass at least 2); the recurrence permits polynomial-in-M arithmetic truncation, without listing ideals or subtree shapes. The initial coefficient theorem is its degree-B consequence.

**New characteristic-two paired-branch family.** Suppose q=2, n=2 and each root branch root has its child subtrees paired into weighted rooted-isomorphic pairs (the branch may also be a leaf). No condition on the depth or internal structure of those child subtrees. Then A_i(r,x)=x^(r W_i) modulo 2 for every r by the recurrence: all child contributions cancel. Put B'=min_{i<j}(W_i+W_j) and C'=number of pairs achieving B'. As h>=3 and the root mass is positive, B'<S. Equation (3) gives the coefficient at B' modulo 2 as C' with all intervening positive coefficients zero modulo 2. Hence C' odd implies noncancellation, since B'<M and reduction of the integral series modulo 2 and x^M is a necessary zero condition. In particular equal total branch masses and h=3 mod 4 suffice, **even when every branch has an even number of minimum leaves**, so the earlier initial coefficient test can fail. The branch trees need not be mutually isomorphic, nor graded, nor spiders; only their top-level child-pairing is required. For example take every branch root with two identical arbitrary child trees, and independently choose different shapes of the same mass for different root branches. This is an unrestricted-order rank-two family.

## Diagnostic

[Python literal ideal-chain test](../sims/outward_initial_agent4.py), blob cc2c04fbfd1027fa98b6de30c639d6fa85f9cc80. Fixed seed, 3,000 weighted outward trees of 4--10 vertices, each root degree >=3, weights 1--7. Computes the literal finite chain recurrence in exact integer truncated power series; all 3,000 agree with the theorem through degree B; the first 300 also agree with the complete recurrence (3) through S-1. Local PASS. Full analytic proof above; independent review and external priority remain pending. Does not resolve every rank-two outward tree: even C, or residue collisions at composite extension degree, may defeat this particular obstruction.
