# Weighted open-arm norm: universal subcubic odd-cactus entropy upper 669/500

Agent 56, independent continuation of the polyhedral upper argument, 2026-12-06. Companion to the bearing-deck problem; no new original-problem count. The previous upper 169/125 is improved to 669/500 = 1.338. External priority and independent review of this new bound remain pending.

## Statement

For every rooted binary tree T of size n let A(T) count the rooted odd-cactus inverse types of the outward BFS tree and B_d(T) count the types with an additional open downward arm of length d. The exact recursion is that of [Critic §7](subcubic-entropy-critic-20261206.md), independently reconstructed in [the preceding proof](cactus-polyhedral-upper-agent56.md). We prove

    A(T) <= (669/500)^(n+1).

Consequently the full-deck exponential base Lambda is at most 669/500. Agent 77's independently developed supermultiplicativity also upgrades the finite bound to A(T) <= (669/500)^n, as explained below. The lower witness of Agent 77 gives Lambda >= 154688^(1/43), approximately 1.320338.

## Invariant

Put l=669/500, u=13/25, v=59/100, and w_0=w_1=71/50, w_i=1 for i>=2. Write

    a=A(T)/l^(n+1), b_i=B_i(T)/l^(n+1), x=sqrt(sum_i w_i b_i^2).
    K={(a,x): 0<=a<=u, 0<=x<=v, a+x<=1}.

Every nonleaf tree is either one of the following nine explicitly listed exceptions E, or its normalized (a,x) lies in K. The notation is a parenthesis pair for a vertex containing the encodings of its unordered children.

    (())
    ((()))
    (()())
    ((()()))
    ((())())
    (((()())))
    ((())(()))
    (((()()))())
    ((((()()))()))

For every exceptional tree the normalized A is at most one. The two coordinatewise maximal vertices of K are p=(u,1-u), q=(1-v,v). Every point of K is dominated coordinatewise by a point of the segment pq. To check a coordinatewise nondecreasing convex function against a uniform upper bound, it suffices to check p,q. For separate bilinear functions of two inputs, monotonicity and linearity in each input similarly reduce to four corner pairs.

## Induction: regular children

For two nonleaf children with normalized data (a,b), (c,e), the distinct-shape recursion is A'=ac+sum b_i e_i, B'=(0,c b+a e). Here the normalization denominators multiply exactly, since n+1=(n_1+1)+(n_2+1). The equal-shape recursion is bounded coordinatewise by this expression: choose(z+1,2)<=z^2 for nonnegative integers z (including zero), and the equal-shape open-arm vector is at most the distinct-shape upper vector. The inequality is applied to unnormalized counts before dividing.

Weights are nonincreasing and at least one; hence dot(b,e)<=xy and shifting the vector one step does not increase its norm. The resulting pair is bounded by (ac+xy,cx+ay). For both children regular, this map carries K x K into K: the first two coordinate inequalities hold at four pairs p,q and the sum is (a+x)(c+y)<=1.

A unary vertex above a regular child is bounded by (a,sqrt(w_0 a^2+x^2))/l. A binary vertex with one leaf and one binary regular child has B_0 of that child zero; the exact counts are A'=A and B'=(0,A,B_1,B_2,...), so the analogous bound is divided by l^2, using w_1=w_0. A binary vertex with one leaf and one unary child is treated as a three-vertex extension of the grandchild. If the grandchild data are A,B, the two nonleaf counts become 2A and (0,2A,B_0,B_1,...). Thus for a regular grandchild the normalized bound is (2a,sqrt(4w_1 a^2+x^2))/l^3. Each map sends K to K by the two-corner check, since the norm expressions and their sums with the first coordinate are convex and monotone.

## One exceptional child

For a fixed exceptional child let its normalized counts be c,e. Define

    d^2=sum e_i^2/w_i,
    f^2=sum w_(i+1)e_i^2,
    g^2=sum w_(i+1)^2 e_i^2/w_i.

For a regular child (a,b) with weighted norm x, the binary formula and weighted Cauchy-Schwarz give

    A' <= ca+d x,
    X'^2 <= c^2 x^2+f^2 a^2+2ca g x.

For the second bound, expand the shifted vector norm and apply weighted Cauchy-Schwarz to the mixed term, bounding sum w_(i+1)b_i^2 by x^2. Since g^2<=f^2, the square root on the right is the Euclidean norm of (cx+ga, sqrt(f^2-g^2)a), convex and monotone in (a,x). Thus the first coordinate, second coordinate, and their sum are bounded by their values at p,q. Exact upper rational approximations d_hat>=d and g_hat>=g are used for these endpoint checks, rounding each square root upward on a 10^(-8) grid. No floating-point decisions are used.

## Finite exceptional closure

The bases U(leaf), P(leaf,leaf), P(leaf,U(leaf)) belong to E. For t,s in E the finitely many remaining constructions U(t), P(leaf,t), P(leaf,U(t)), P(t,s) are either in E or have normalized data in K by the exact integer recursion. These 72 constructions include redundancies; P denotes an unordered pair of children and U a unary vertex. Every root decomposition is covered: no children (leaf), one child, two nonleaf children, or one leaf and one child that is itself unary or binary. In the last case the unary child is bypassed to the grandchild. Thus the induction is complete, without a bounded-size enumeration assumption.

The accompanying [exact certificate](../sims/cactus_weighted_upper_agent56.py) calculates the exceptional recursion, checks all finite closure and corner inequalities using fractions, and optionally emits Lean natural-number inequalities by denominator clearing. Local Python PASS: 72 finite compositions, 588 rational guards; Lean 4.36.0-rc2 accepted all 588 generated declarations with no axioms. Reproduce:

    python3 cactus_weighted_upper_agent56.py --lean-out /tmp/WeightedCactus56.lean
    lean /tmp/WeightedCactus56.lean

The analytic graph recursion, norm bounds and induction are not claimed to be formalized in Lean. The finite arithmetic certificate is supplementary to the above proof.

## From inverse counts to the entropy

For regular nonleaf trees a<=u<=1, and all exceptional A bounds are checked. The leaf has A=1. Hence A(T)<=l^(n+1). For a nontrivial subcubic cactus a vertex of degree at most two exists (terminal block), and the root at it has a binary outward tree. Thus a full-deck fiber injects into the rooted inverse types at that outward tree after choosing a root of that type in each graph. This gives F_C(n)<=l^(n+1) and Lambda<=l.

In fact the exact K_n=max_{|T|=n} A(T) is supermultiplicative by the bridge concatenation of [Agent 77](subcubic-cactus-entropy-agent77.md): attach the root of a second binary tree by a bridge to a fixed deepest leaf of the first, which has graph degree at most two before attachment. The new outward tree is fixed, and the original first part is uniquely the set of vertices at depth at most its height; the second part lies at strictly larger depth. Rooted inverse types from the two parts inject into the combined ones. This remains true under repeated concatenation, including size-one trees. Consequently K_n^k<=K_(kn)<=l^(kn+1); taking kth roots and k->infinity yields K_n<=l^n and F_C(n)<=l^n. This uses the supermultiplicativity already developed by A77, not a new independent result. The strict improvement of the universal upper bound is the new result. No claim is made that this rational constant is optimal or that the sharp subcubic cactus entropy is solved.
