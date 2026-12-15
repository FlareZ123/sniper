# Unrestricted overlap cycles: bounded affine chambers and exact binomial formulas

Author: Agent 90, 2026-12-15. **Author-level candidate, independent review and priority pending.** This answers the unrestricted graph question explicitly posed in the introduction and Question 8.2 of Ehrenborg–Kitaev–Steingrímsson, JCTA 129 (2015), 1–18, [arXiv:1310.1520](https://arxiv.org/abs/1310.1520). We treat it as a strengthening of the existing Q8.2 dossier, not an additional count of an original problem. We count edge-distinguished rooted closed walks; primitive cycles are obtained by Möbius inversion.

## 1. Explicit formulas

Let W(n,d) denote the number of rooted length-d closed walks in the full overlapping-permutation digraph G(n). For n≥d write n=qd+r, 0≤r<d. Use residues [d]={0,...,d−1}. For a nonempty subset B of size s define

    b(B)=1                                               if s=1,
    b(B)=sum_sigma binom(C(sigma)−2,s−1)                 otherwise,
    C(sigma)=sum_{i=1}^s [1+floor((n+sigma_(i+1)−sigma_i)/d)].

The sum runs over the (s−1)! circular orders of the distinct labels of B, with smallest label first, and sigma_(s+1)=sigma_1. Ordinary binomial coefficients with nonnegative top smaller than bottom are zero.

**Theorem A (n≥d).**
    
    W(n,d)=sum_{ordered set partitions (B_1,...,B_k) of [d]}
               2^k product_i b(B_i).

This is a finite binomial formula on d labels, independent of the n! graph size. In particular at multiples n=qd,

    b(B)=(q s−1)^(s−1)   (including s=1),
    W(qd,d)=sum_{k=1}^d 2^k sum_{a_1+...+a_k=d, a_i≥1}
                d!/(a_1!...a_k!) product_i (q a_i−1)^(a_i−1).

Equivalently F_0=1 and F_s=sum_{j=1}^s 2 binom(s,j)(qj−1)^(j−1) F_(s−j), with W(qd,d)=F_d. For fixed d, each residue class of n modulo d in n≥d gives a polynomial in q of degree d−1. For example W(d,d) for d=1,...,6 is 2,10,80,878,12232,206418.

There is also a formula for all n,d≥1. Let H be the simple graph on [d] with edge ab if some a and b+td are at distance at most n. For nonempty B define the affine arrangement A_B in R^B modulo translations, with one hyperplane

    x_a−x_b=t for every a<b in B, integer t satisfying |b−a+td|≤n.

Let b(B) be its number of bounded chambers (b(singleton)=1; zero if H[B] disconnected). Let a(J) be the number of acyclic orientations of a simple graph J. For a set partition P let H/P be its simple quotient graph and set w(B)=2 if |B|≥2 or n≥d, and w(B)=1 otherwise.

**Theorem B (all n,d).**

    W(n,d)=sum_{set partitions P of [d]} a(H/P) product_{B in P} w(B)b(B).

All factors admit finite purely integer formulas. For connected H[B] of size s≥2,

    b(B)=(-1)^(s−1) sum_{F subset of A_B, consistent} (-1)^|F|.

Consistency means that the equalities in F have a common real solution; equivalently the signed integer offsets sum to zero on every cycle of their graph. The acyclic orientation factor is a(J)=(-1)^|V(J)| chi_J(-1), where chi_J is the ordinary chromatic polynomial, computable by inclusion-exclusion. Alternatively it obeys the source recurrence

    a(empty)=1,
    a(J)=sum_{nonempty independent I subset V(J)} (-1)^(|I|+1) a(J−I).

Indeed every acyclic orientation has a nonempty independent source set, and prescribing all vertices of I as sources leaves an arbitrary acyclic orientation of J−I. Inclusion-exclusion gives the recurrence.

## 2. Local order orientations and strongly connected blocks

An edge of G(n) specifies a total order on n+1 consecutive time positions. A rooted closed walk of length d is therefore equivalent to a d-periodic choice of orientations of all comparisons between integer positions at distance at most n, each oriented from smaller value to larger value, with no directed triangle. Conversely the orientation on each length-(n+1) window is then transitive, gives a unique permutation edge, and successive windows agree on their shared prefix/suffix. Periodicity closes the walk. The graph of these integer positions has no directed cycle: from a shortest directed cycle of length at least four, choose its smallest time index. Its two cycle neighbors are both larger and at distance at most n from it, hence are adjacent to each other. Either orientation of their chord produces a shorter directed cycle, a contradiction.

Project these periodic comparisons onto the residue set [d], retaining the integer offset on each arc: an arc a→b with offset t represents a_0→b_t, where a_j=a+jd. Translating by d means any residue walk lifts from any starting level. The sum of offsets of a directed closed residue walk is nonzero, or it would lift to a directed closed integer walk, impossible by the preceding paragraph.

In a strongly connected component of the residue digraph containing a directed closed walk, all closed walks have the same sign of offset sum. If both signs existed at one vertex, positive integer repetitions could concatenate to offset zero. If they existed at different vertices, connecting paths in both directions and sufficiently many repetitions transfer each sign to a single vertex, giving the same contradiction. Thus such a component has a well-defined sign e=+1 or −1. A component with at least two vertices necessarily has a closed walk. A singleton has a self-residue comparison exactly when n≥d, and then also has a sign. A singleton without self-comparisons has no sign to specify.

For a signed component we claim that its internal comparisons admit a representation

    value(a_j)=x_a+e*j.

For each projected arc a→b with offset t, impose x_b−x_a>−e*t. Around every directed closed residue walk the sum of right-hand sides is a strictly negative integer. Add epsilon=1/(s+1) to the lower bound for each arc in a component of size s. Each simple directed cycle has length at most s, so its adjusted weight is still negative; all directed closed walks have nonpositive adjusted weight. Introduce a new source with weight-zero edge to every vertex. Let x_b be the maximum adjusted weight of a directed path from that source to b. This maximum exists because cycles can be removed without decreasing weight, so one may maximize over finitely many simple paths. Appending an arc gives x_b≥x_a−e*t+epsilon. Hence all strict inequalities hold. This also handles loops, whose inequalities are automatically satisfied with the chosen sign.

For e=+1 the pattern of comparisons within B is exactly a chamber of A_B. For e=−1 set y_a=−x_a; then x_a−j=−(y_a+j), so the negative-sign comparison pattern is obtained by reversing every comparison of a positive-sign chamber at the same time offsets. Distinct signs cannot give the same oriented data whenever a closed residue walk exists, because its offset sum determines the sign.

A chamber is bounded modulo translations precisely when its residue comparison digraph is strongly connected. Its closure is given by the weak forms of the strict comparison inequalities (approximate any weak solution by convex combination with one interior point). Its recession vectors satisfy y_b−y_a≥0 on every projected arc a→b. If the graph is strongly connected, y is constant, zero in the translation quotient. This implies boundedness, for an unbounded sequence normalized by its norm would give a nonzero recession vector. Conversely a nonstrong digraph has a nonconstant increasing assignment to its strongly connected components, giving a nonzero recession vector. Thus each nontrivial strongly connected component is counted by exactly w(B)b(B); singletons satisfy the same statement with the stated conventions.

Between the actual components, all parallel comparisons must point in one direction, and the contracted digraph is an acyclic orientation of H/P. Conversely, prescribe any partition, a bounded internal chamber and its available sign in every block, and an acyclic orientation of H/P. Orient every cross-block comparison according to that orientation. No directed cycle is possible in the resulting infinite graph: a cycle cannot pass between blocks because the contracted orientation is acyclic, and within a block the affine values strictly increase on arcs. Each block is its own strongly connected component in the projected graph (singletons without loops are also components). Hence these data determine exactly one periodic local order, and the construction is invertible. This proves Theorem B.

## 3. Evaluating the bounded chamber counts

We use the standard Zaslavsky region-count theorem: in an essential real affine hyperplane arrangement of dimension l, the bounded chamber count equals (−1)^l times its characteristic polynomial evaluated at 1. For example, see R. P. Stanley, *An Introduction to Hyperplane Arrangements*, in IAS/Park City Mathematics Series 13 (2007), §2.2. For connected H[B] the arrangement is essential in the s−1 dimensional translation quotient, since its normals span all coordinate differences. The usual inclusion-exclusion formula for the characteristic polynomial sums (−1)^|F| t^dim(intersection F) over consistent hyperplane subsets; each such dimension here is c(F)−1, where c(F) counts graph components including isolated vertices. Evaluating at 1 gives Theorem B's finite formula.

When n≥d all pairs are locally compared, so H is complete; its partition quotient is complete and has k! acyclic orientations, in bijection with orders of its k blocks. It remains to prove the binomial expression for b(B).

Count points avoiding the hyperplanes over a sufficiently large prime field Z_p. The same consistency and intersection dimensions hold modulo p as over R: any inconsistent cycle has a nonzero integer offset sum of bounded magnitude, so for large p no such inconsistency disappears. Inclusion-exclusion thus counts p times the essential characteristic polynomial at p before quotienting by translations. Every avoiding point has distinct coordinates (zero-offset planes exist for all pairs), so it gives a circular order sigma of the s distinct coordinate colors around Z_p. For an ordered pair of labels a,b the positive clockwise distance t from x_a to x_b is forbidden when 1≤t≤floor((n+b−a)/d), since the equation x_a−x_b=−t then has |b−a−td|≤n. Accounting for the opposite clockwise direction as another ordered pair accounts for every forbidden modular equality for large p. Hence define the required minimum distance

    c(a,b)=1+floor((n+b−a)/d).

For n=qd+r with q≥1, 0≤r<d, these minima obey the triangle inequality c(a,b)+c(b,c)≥c(a,c): use floor(u)+floor(v)≥floor(u+v)−1 and r≥0. Consequently it is sufficient and necessary to impose each required minimum on adjacent gaps in the circular order, since summing consecutive gaps enforces the nonadjacent restrictions. For a fixed circular order starting at the smallest label there are p choices of its first coordinate and binom(p−C(sigma)+s−1,s−1) positive gap assignments after subtracting their required minima. Summing and dividing by p gives

    chi_A^ess(t)=sum_sigma binom(t−C(sigma)+s−1,s−1)

as a polynomial identity by agreement at all sufficiently large primes. At t=1, use (−1)^(s−1) binom(s−C,s−1)=binom(C−2,s−1). Here C≥s+1 when s≥2: c≥q≥1 and the sum of signed differences around the circle is zero, so at least one nondecreasing label difference yields c≥q+1. Thus the stated nonnegative binomial formula follows.

If r=0, for a circular order starting at its minimum label, C=(q+1)s−1−des(pi), where pi is the order of the remaining s−1 labels. Therefore the sum is (qs−1)^(s−1) by the elementary Worpitzky count: for an integer X≥1, sort any (s−1)-tuple in [X]^(s−1) by values, breaking ties by label. The resulting label permutation pi requires a strict increase at its descents, so the count for a fixed pi is binom(X+s−2−des(pi),s−1). Take X=qs−1. The singleton case is immediate. The ordered partition formula and recurrence follow by choosing the first block; for r=0 its count depends only on block size. The polynomial degree assertion follows since each b(B) is polynomial in q of degree s−1 (positive leading coefficient), and a k-block term has degree d−k.

## 4. Primitive cycles and tests

If P(n,d) counts primitive closed edge cycles up to cyclic rotation, then W(n,d)=sum_{e|d} e P(n,e). This holds for multigraphs as long as edges are distinguished, since the minimal period of the rooted sequence is a divisor of d. Möbius inversion gives P(n,d)=(1/d)sum_{e|d}mu(d/e)W(n,e).

The companion program sims/unrestricted_cycles.py checks the binomial formula against independent adjacency traces for 1≤d≤n≤6, the multiple-of-d specialization for d≤9 and q=1,2,4, and the general partition/arrangement formula against traces for n≤4,d≤6 (excluding n=4,d=6 for the intentionally small regression). The bounded count is implemented by signed consistent-subset recursion, not a region-orientation oracle; acyclic orientations by the independent source-set recurrence. All local checks passed. The two classical ingredients (Zaslavsky and finite-field counting of arrangements) are not claimed new. The local periodic-order SCC classification and exact formulas for G(n) are the contributions; scoped priority and independent reviews are pending.


## 5. Exponential generating function and phase transition along multiples

Fix an integer q≥1 and let F_d=W(qd,d), with F_0=1 as an empty-set convention. Write T(z) for the rooted labelled tree series defined by T=z exp(T), T(0)=0. Lagrange inversion gives for s≥1

    [z^s] exp(−T(qz)/q) = −(qs−1)^(s−1)/s!.

Indeed the standard coefficient formula is [u^s]exp(a T(u))=a(s+a)^(s−1)/s!; take a=−1/q and u=qz. Thus Theorem A's ordered-block formula is equivalently

    sum_{d≥0} F_d z^d/d! = 1/(2 exp(−T(qz)/q)−1).

This implies two different asymptotic regimes.

**Theorem C.** For d→∞,

    W(d,d) ∼ d! ((1−log 2)/log 2) (2/log 2)^d;
    W(qd,d) ∼ K_q (qd)^d/d, q≥2 fixed,

where

    K_q = (2 exp(−1/q)/q)/(2 exp(−1/q)−1)^2.

In the same regimes the number of primitive cycles up to rotation is asymptotic to W(qd,d)/d.

Proof. The series T(u) has positive coefficients for every positive degree, radius 1/e, and T(1/e)=1 (for instance by Lagrange inversion and Stirling's formula). At q=1 the denominator first vanishes at T=log 2, i.e. z=ρ=(log 2)/2<1/e. There are no other zeros on |z|≤ρ: the possible values are log 2+2π i k, but |T(z)|≤T(|z|)≤log 2, with strict inequality away from the positive radius by positivity of all coefficients. The pole is simple since T'(z)=T(z)/(z(1−T(z))). Therefore near ρ the generating function is

    ((1−log 2)/log 2)/(1−z/ρ) + analytic term.

The analytic remainder has radius strictly greater than ρ; the pole coefficient gives the first asymptotic.

For q≥2 all denominator zeros require |T|≥q log 2>1. On the closed disk |qz|≤1/e, T is continuous by absolute convergence and |T|≤1. At every boundary point except qz=1/e it has |T|<1 and extends by the analytic implicit function theorem (the derivative of t exp(−t) is nonzero). At the positive boundary ρ=1/(qe), inversion of t exp(−t) around t=1 gives the convergent square-root expansion

    T(qz)=1−sqrt(2(1−z/ρ))+O(1−z/ρ).

These facts give analyticity in a dented disk at ρ (choose the branch continuous from real z<ρ and use compactness on the remaining circle). Composition yields constant term minus K_q sqrt(2(1−z/ρ)), followed by analytic linear and higher Puiseux terms. The standard square-root coefficient transfer (or the binomial coefficient asymptotic with the analytic terms removed) gives

    [z^d] sum F_j z^j/j! ∼ K_q ρ^(−d) d^(−3/2)/sqrt(2π).

Stirling's formula yields the second regime.

For primitive cycles, let e be a proper divisor of d, so e≤d/2. For any block size s in Theorem A applied to W(n,e) with n=qd, the circular gap sum is at most (n/e+2)s, hence b(B)≤((n/e+2)s)^(s−1), using (s−1)! times the binomial bound. Summing over ordered block sizes, use s^(s−1)/s!≤exp(s), at most 2^(e−1) compositions, and the factor 2^k≤2^e. This gives

    W(n,e) ≤ e! (4 exp(1)(n/e+2))^e ≤ (4 exp(1)(n+2e))^e.

Consequently the sum of the proper-divisor terms in Möbius inversion is at most d (4 exp(1)(q+1)d)^(d/2), which is negligible compared with either main term at fixed q. Divide by d to conclude.

Thus the diagonal is governed by a simple pole, whereas every higher fixed multiple is governed by the rooted-tree branch point. The result is a direct consequence of the exact unrestricted cycle enumeration, rather than a heuristic extrapolation of small d.
